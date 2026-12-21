import 'dart:async';
import '../media/ids.dart';

import '../media/media_hub.dart';
import '../media/media_backend.dart';
import '../media/media_item.dart';
import '../media/home_progress.dart';
import '../media/media_item_merge.dart';
import '../media/media_kind.dart';
import '../media/media_library.dart';
import '../media/media_person.dart';
import '../media/media_server_client.dart';
import '../media/search_hit.dart';
import '../media/title_copies.dart';
import '../exceptions/media_server_exceptions.dart';
import '../utils/app_logger.dart';
import '../utils/external_ids.dart';
import '../utils/global_key_utils.dart';
import '../utils/search_relevance.dart';
import '../utils/media_server_http_client.dart';
import '../utils/platform_detector.dart';
import '../utils/media_server_timeouts.dart';
import 'local_playback_history.dart';
import 'multi_server_manager.dart';
import 'plex_client.dart';
import 'jellyfin_client.dart';

/// A row a successful response actually returned, paired with the immutable
/// cache scope of the client that fetched it.
///
/// The scope cannot be recovered later: flattening and dedup lose which
/// client produced a row, and a user-scoped backend's public server id is
/// shared between users — so reconciling by public key could suppress a
/// different user's watch state.
typedef ObservedRow = ({MediaItem item, String? clientScope});
typedef OnDeckLibraryResult = ({String serverId, String libraryId, List<MediaItem> items, bool complete});

/// [observedItems] are the rows the successful responses actually returned,
/// *before* dedup or limiting. Continue Watching dedup can drop one server's
/// copy in favour of another's, and a dropped copy would otherwise leave that
/// key unreconciled even though its server did return it.
typedef OnDeckAggregationResult = ({
  List<MediaItem> items,
  List<ObservedRow> observedItems,
  Set<String> succeededServerIds,
  Set<String> cancelledServerIds,
  Set<String> failedServerIds,
});
typedef HubAggregationResult = ({
  List<MediaHub> hubs,
  List<ObservedRow> observedItems,
  Set<String> succeededServerIds,
  Set<String> cancelledServerIds,
  Set<String> failedServerIds,
});
typedef LibraryAggregationResult = ({
  List<MediaLibrary> libraries,
  Set<String> succeededServerIds,
  Set<String> cancelledServerIds,
  Set<String> failedServerIds,
});

/// `hits` is the ranked list of titles and people trimmed to the caller's
/// limit; `candidates` (titles) and `people` are the full post-hidden-filter,
/// pre-rank pools behind it, so a caller can re-rank a subset (one media kind,
/// or only people) without a kind ranked out of `hits` disappearing from its
/// own filter.
typedef SearchAggregationResult = ({
  List<SearchHit> hits,
  List<MediaItem> candidates,
  List<MediaPerson> people,
  Set<String> succeededServerIds,
  Set<String> cancelledServerIds,
  Set<String> failedServerIds,
});

/// One reverse-lookup wave over the active profile's expected servers. `items`
/// are the id-verified copies, deduped and ordered best-first; a server in
/// `failedServerIds` or `cancelledServerIds` contributed nothing and says
/// nothing about what it holds. `unqueriedServerIds` names expected servers
/// that are offline, have no client, or cannot execute this query. None of
/// these outcomes is evidence of absence.
typedef LibraryLookupResult = ({
  List<MediaItem> items,
  Set<String> succeededServerIds,
  Set<String> cancelledServerIds,
  Set<String> failedServerIds,
  Set<String> unqueriedServerIds,
});
typedef _FanOutResult<T> = ({
  List<T> items,
  Set<String> succeededServerIds,
  Set<String> cancelledServerIds,
  Set<String> failedServerIds,
  Set<String> unqueriedServerIds,
});

/// Whether [error] is a client-side abort (client teardown mid-request)
/// rather than a genuine server failure. Aggregation reports these servers
/// in `cancelledServerIds` so callers can tell a *disrupted* pass — whose
/// results say nothing about actual content — from a settled failure.
bool _isCancellation(Object error) => error is MediaServerHttpException && error.isCancellation;

Map<String, int> _searchKindCounts(Iterable<MediaItem> items) {
  final counts = <String, int>{};
  for (final item in items) {
    counts.update(item.kind.name, (count) => count + 1, ifAbsent: () => 1);
  }
  return counts;
}

/// Drop items belonging to a hidden library.
///
/// Items the backend could not attribute to a library ([MediaItem.libraryGlobalKey]
/// is null) are kept: Plex search and `/library/shared/all` return shared and
/// external rows that have no local section, and those are not something the
/// user hid.
List<MediaItem> _withoutHiddenLibraries(List<MediaItem> items, Set<String>? hiddenLibraryKeys) {
  if (hiddenLibraryKeys == null || hiddenLibraryKeys.isEmpty) return items;
  return items.where((item) {
    final libraryKey = item.libraryGlobalKey;
    return libraryKey == null || !hiddenLibraryKeys.contains(libraryKey);
  }).toList();
}

/// The server-local library ids [serverId] owns within [hiddenLibraryKeys],
/// which hold cross-server `serverId:libraryId` global keys. Backends that
/// cannot attribute a search hit to a library need these to scope the request.
Set<String> _hiddenLibraryIdsOn(String serverId, Set<String>? hiddenLibraryKeys) {
  if (hiddenLibraryKeys == null || hiddenLibraryKeys.isEmpty) return const {};
  final ids = <String>{};
  for (final key in hiddenLibraryKeys) {
    final parsed = parseGlobalKey(key);
    if (parsed != null && parsed.serverId == serverId) ids.add(parsed.ratingKey);
  }
  return ids;
}

/// Cross-server aggregation: fans calls out to every online client and
/// merges the results. Single-server operations now go through the
/// [MediaServerClient] interface directly (resolved via
/// [ProviderExtensions.tryGetMediaClientForServer] etc.), so this service
/// only owns the genuinely multi-server flows: home/discover hubs, on-deck,
/// search, and the global library list.
class DataAggregationService {
  final MultiServerManager _serverManager;

  DataAggregationService(this._serverManager);

  // Scope by the actual client object as well as target: an account switch or
  // reconnect cannot reuse another user's identity lookup. Weak keys allow
  // disconnected clients and their bounded caches to be collected.
  final Expando<Map<String, ExternalIds>> _progressIdentities = Expando();

  /// Online clients visible to the active profile, or the online clients in
  /// [serverIds]. A supplied set is already profile-scoped: delta refreshes
  /// fan out to newly-online visible servers, and catalog lookups to the
  /// profile's expected servers, which can come online a status emission
  /// before the visibility filter promotes them.
  Map<String, MediaServerClient> _clientsFor(Set<String>? serverIds) {
    if (serverIds == null) return _serverManager.visibleOnlineClients;
    final clients = _serverManager.onlineClients;
    return {
      for (final entry in clients.entries)
        if (serverIds.contains(entry.key)) entry.key: entry.value,
    };
  }

  /// Run [fetch] against every client in [clients] and concatenate the results
  /// in client order. A per-server failure is swallowed — logged with
  /// [failureMessage] and contributing nothing — so one bad server cannot sink
  /// the pass; that server is simply absent from `succeededServerIds` and lands
  /// in `failedServerIds`. A client-side abort is *not* a failure: it lands in
  /// `cancelledServerIds` and is logged at debug level. A null return means
  /// the backend could not execute this query and lands in `unqueriedServerIds`,
  /// not in the successful empty answers.
  Future<_FanOutResult<T>> _fanOut<T>(
    Map<String, MediaServerClient> clients, {
    required String Function(String serverId) failureMessage,
    required Future<List<T>?> Function(String serverId, MediaServerClient client) fetch,
  }) async {
    final cancelledServerIds = <String>{};
    final failedServerIds = <String>{};
    final futures = clients.entries.map((entry) async {
      try {
        return (serverId: entry.key, items: await fetch(entry.key, entry.value));
      } catch (e, stackTrace) {
        if (_isCancellation(e)) {
          cancelledServerIds.add(entry.key);
          appLogger.d('Cancelled (client abort): ${failureMessage(entry.key)}');
        } else {
          failedServerIds.add(entry.key);
          appLogger.e(failureMessage(entry.key), error: e, stackTrace: stackTrace);
        }
        return (serverId: null, items: <T>[]);
      }
    });
    final results = await Future.wait(futures);
    return (
      items: [for (final result in results) ...?result.items],
      succeededServerIds: {
        for (final result in results)
          if (result.serverId != null && result.items != null) result.serverId!,
      },
      cancelledServerIds: cancelledServerIds,
      failedServerIds: failedServerIds,
      unqueriedServerIds: {
        for (final result in results)
          if (result.serverId != null && result.items == null) result.serverId!,
      },
    );
  }

  /// Runs one server's leg of a fan-out under [deadline]. The legs' results
  /// are shown together, so without a bound one server that accepted the
  /// connection and then stopped answering would hold back every other
  /// server's results for its whole HTTP budget.
  ///
  /// [run] gets its own [AbortController], aborted with [parent] and on
  /// expiry. Expiry fails the leg as a timeout — a failure, not a
  /// cancellation, so [_fanOut] lists the server in `failedServerIds` — and
  /// drops whatever arrives later. A backend call that takes no abort keeps
  /// its request running to the HTTP layer's own budget.
  static Future<R> _withinServerDeadline<R>(
    Duration deadline, {
    required String operation,
    AbortController? parent,
    required Future<R> Function(AbortController abort) run,
  }) {
    final leg = AbortController();
    if (parent != null) unawaited(parent.trigger.then((_) => leg.abort()));
    return run(leg).timeout(
      deadline,
      onTimeout: () {
        leg.abort();
        throw MediaServerHttpException(
          type: MediaServerHttpErrorType.connectionTimeout,
          message: '$operation exceeded its ${deadline.inSeconds}s budget',
        );
      },
    );
  }

  /// Fetch libraries from all online clients regardless of backend, returning
  /// the merged neutral [MediaLibrary]s alongside the ids of the servers whose
  /// fetch actually succeeded. [serverIds] restricts the fan-out to those
  /// servers.
  ///
  /// A per-server `fetchLibraries()` failure is swallowed (that server simply
  /// contributes no libraries) so one unreachable server doesn't sink the whole
  /// list. [succeededServerIds] lets callers tell a *failed* fetch apart from a
  /// server that genuinely has no libraries — both contribute nothing, so
  /// conflating them would let a transient failure be cached as "loaded" and
  /// never retried. Servers whose fetch was aborted client-side land in
  /// `cancelledServerIds` — a disrupted pass, unlike a settled failure, must
  /// never be committed as authoritative.
  Future<LibraryAggregationResult> getMediaLibrariesFromAllServers({Set<String>? serverIds}) async {
    final clients = _clientsFor(serverIds);
    if (clients.isEmpty) {
      appLogger.w('No online servers available for fetching libraries (neutral)');
      return (
        libraries: const <MediaLibrary>[],
        succeededServerIds: const <String>{},
        cancelledServerIds: const <String>{},
        failedServerIds: const <String>{},
      );
    }
    final fetched = await _fanOut<MediaLibrary>(
      clients,
      failureMessage: (serverId) => 'Failed neutral library fetch from $serverId',
      fetch: (serverId, client) => _withinServerDeadline(
        MediaServerTimeouts.libraryListServerDeadline,
        operation: 'Library fetch on $serverId',
        run: (_) => client.fetchLibraries(),
      ),
    );
    return (
      libraries: fetched.items,
      succeededServerIds: fetched.succeededServerIds,
      cancelledServerIds: fetched.cancelledServerIds,
      failedServerIds: fetched.failedServerIds,
    );
  }

  /// Fetch "On Deck" (Continue Watching) from all servers and merge by recency.
  /// Items are tagged with server info by the underlying client. Returns
  /// neutral [MediaItem]s plus the ids of servers whose fetch succeeded.
  /// [serverIds] restricts the fan-out to those servers.
  Future<OnDeckAggregationResult> getOnDeckFromAllServers({
    int? limit,
    bool splitRows = false,
    bool Function(MediaItem)? includeProgress,
    Set<String>? hiddenLibraryKeys,
    Set<String>? selectedSourceLibraryKeys,
    Set<String>? serverIds,
    void Function(OnDeckLibraryResult result)? onPartialLibrary,
  }) async {
    var candidateLimit = limit;
    Set<String>? previousKeys;
    while (true) {
      final result = await _fetchOnDeckFromAllServers(
        limit: candidateLimit,
        splitRows: splitRows,
        includeProgress: includeProgress,
        hiddenLibraryKeys: hiddenLibraryKeys,
        selectedSourceLibraryKeys: selectedSourceLibraryKeys,
        serverIds: serverIds,
        onPartialLibrary: onPartialLibrary,
      );
      final keys = result.observedItems.map((row) => row.item.globalKey).toSet();
      final resumeCount = result.items.where((item) => !isHomeNextUp(item)).length;
      final nextCount = result.items.where(isHomeNextUp).length;
      final full =
          limit == null || (splitRows ? resumeCount >= limit && nextCount >= limit : result.items.length >= limit);
      final exhausted =
          candidateLimit == null ||
          (includeProgress == null && result.succeededServerIds.length == 1 && hasNativeEmbyHomeOrder(result.items)) ||
          result.observedItems.length < candidateLimit ||
          (previousKeys != null && keys.length == previousKeys.length && keys.containsAll(previousKeys));
      // Bound automatic Home work; "View All" requests the uncapped path.
      if (full ||
          exhausted ||
          candidateLimit >= 512 ||
          result.failedServerIds.isNotEmpty ||
          result.cancelledServerIds.isNotEmpty) {
        return (
          items: limitHomeProgressRows(result.items, limit, split: splitRows),
          observedItems: result.observedItems,
          succeededServerIds: result.succeededServerIds,
          cancelledServerIds: result.cancelledServerIds,
          failedServerIds: result.failedServerIds,
        );
      }
      previousKeys = keys;
      candidateLimit = (candidateLimit * 2).clamp(1, 512);
    }
  }

  Future<OnDeckAggregationResult> _fetchOnDeckFromAllServers({
    int? limit,
    required bool splitRows,
    bool Function(MediaItem)? includeProgress,
    Set<String>? hiddenLibraryKeys,
    Set<String>? selectedSourceLibraryKeys,
    Set<String>? serverIds,
    void Function(OnDeckLibraryResult result)? onPartialLibrary,
  }) async {
    final clients = _clientsFor(serverIds);
    if (clients.isEmpty) {
      return (
        items: const <MediaItem>[],
        observedItems: const <ObservedRow>[],
        succeededServerIds: const <String>{},
        cancelledServerIds: const <String>{},
        failedServerIds: const <String>{},
      );
    }

    final observedRows = <ObservedRow>[];
    final partialFailures = <String>{};
    final fetched = await _fanOut<MediaItem>(
      clients,
      failureMessage: (serverId) => 'Failed on-deck fetch from $serverId',
      fetch: (serverId, client) async {
        final excludedIds = {..._hiddenLibraryIdsOn(serverId, hiddenLibraryKeys)};
        if (client is! JellyfinClient && selectedSourceLibraryKeys != null) {
          final selectedIds = _hiddenLibraryIdsOn(serverId, selectedSourceLibraryKeys);
          if (selectedIds.isEmpty) return <MediaItem>[];
          final libraries = await client.fetchLibraries();
          excludedIds.addAll(
            libraries.where((library) => !selectedIds.contains(library.id)).map((library) => library.id),
          );
        }
        final rows = client is JellyfinClient
            ? await client.fetchContinueWatchingByLibrary(
                includedLibraryIds: selectedSourceLibraryKeys == null
                    ? null
                    : _hiddenLibraryIdsOn(serverId, selectedSourceLibraryKeys),
                excludedLibraryIds: excludedIds,
                count: limit,
                splitRows: splitRows,
                onLibrary: (libraryId, items, complete) => onPartialLibrary?.call((
                  serverId: serverId,
                  libraryId: libraryId,
                  items: items,
                  complete: complete,
                )),
                onFailure: (_, _) => partialFailures.add(serverId),
              )
            : await client.fetchContinueWatching(count: limit, excludedLibraryIds: excludedIds);
        // Capture the scope here: after the fan-out flattens and dedup runs,
        // there is no way back to the client that produced a row.
        final scope = client.cacheServerId;
        observedRows.addAll([for (final row in rows) (item: row, clientScope: scope)]);
        return rows;
      },
    );
    // Filter out items from hidden libraries
    var filteredOnDeck = _withoutHiddenLibraries(fetched.items, hiddenLibraryKeys);
    if (includeProgress != null) filteredOnDeck = filteredOnDeck.where(includeProgress).toList();

    // Use the same backend-ranked ordering as the per-client merge. Library
    // ingestion dates are not viewing activity.
    filteredOnDeck = orderHomeProgress(filteredOnDeck);

    if (clients.length != 1 || !hasNativeEmbyHomeOrder(filteredOnDeck)) {
      filteredOnDeck = await _deduplicateContinueWatching(filteredOnDeck, splitRows: splitRows);
    }
    filteredOnDeck = filteredOnDeck.where(showHomeProgress).toList();

    final items = limitHomeProgressRows(filteredOnDeck, limit, split: splitRows);

    appLogger.i('Fetched ${items.length} on deck items from all servers');

    return (
      items: items,
      // Pre-dedup, pre-limit: a copy dropped by dedup or trimmed by the limit
      // was still authoritatively returned by its server.
      observedItems: observedRows,
      succeededServerIds: fetched.succeededServerIds,
      cancelledServerIds: fetched.cancelledServerIds,
      failedServerIds: {...fetched.failedServerIds, ...partialFailures},
    );
  }

  /// Merge an [existing] Continue Watching list with [fresh] rows from
  /// newly-online servers: same recency ordering and cross-server identity
  /// dedup as [getOnDeckFromAllServers], applied to the union.
  Future<List<MediaItem>> mergeContinueWatching(
    List<MediaItem> existing,
    List<MediaItem> fresh, {
    int? limit,
    bool splitRows = false,
  }) async {
    final combined = orderHomeProgress(
      {
        for (final item in existing) item.globalKey: item,
        for (final item in fresh) item.globalKey: item,
      }.values.toList(),
    );
    final deduped =
        (hasNativeEmbyHomeOrder(combined)
                ? combined
                : await _deduplicateContinueWatching(combined, splitRows: splitRows))
            .where(showHomeProgress)
            .toList();
    return limitHomeProgressRows(deduped, limit, split: splitRows);
  }

  Future<List<MediaItem>> _deduplicateContinueWatching(List<MediaItem> items, {required bool splitRows}) async {
    if (items.length < 2) return items;

    final bucketCounts = <String, int>{};
    for (final item in items) {
      final bucket = _continueWatchingTitleBucket(item);
      if (bucket == null) continue;
      bucketCounts[bucket] = (bucketCounts[bucket] ?? 0) + 1;
    }

    final duplicateBuckets = {
      for (final entry in bucketCounts.entries)
        if (entry.value > 1) entry.key,
    };
    if (duplicateBuckets.isEmpty) return items;

    final externalIdLoads = <String, Future<ExternalIds>>{};
    final identityKeysByIndex = <int, Set<String>>{};
    final identityKeyLoads = <Future<void>>[];
    for (var i = 0; i < items.length; i++) {
      if (!duplicateBuckets.contains(_continueWatchingTitleBucket(items[i]))) continue;
      final index = i;
      identityKeyLoads.add(
        _continueWatchingIdentityKeys(items[index], externalIdLoads).then((keys) => identityKeysByIndex[index] = keys),
      );
    }
    await Future.wait(identityKeyLoads);

    // Group duplicates instead of greedily dropping them: the first item to
    // claim an identity key anchors the group and holds its shelf slot;
    // later items sharing a claimed key join as members without claiming
    // their own keys (same transitive semantics as the old drop). Each slot
    // then shows the member the user most recently played on this device —
    // servers sync watch state across guid-linked siblings, so their
    // lastViewedAt ties and can't tell the 4K copy from the 1080p one
    //. Without local history the anchor (recency order) stands.
    final keyToGroup = <String, int>{};
    final groups = <List<MediaItem>>[];
    final groupSlots = <int, int>{};
    final result = <MediaItem>[];
    for (var i = 0; i < items.length; i++) {
      final item = items[i];
      if (!duplicateBuckets.contains(_continueWatchingTitleBucket(item))) {
        result.add(item);
        continue;
      }

      final identityKeys = identityKeysByIndex[i] ?? const <String>{};
      if (identityKeys.isEmpty) {
        result.add(item);
        continue;
      }

      var joined = false;
      final role = splitRows && isHomeNextUp(item) ? 'nextUp:' : '';
      for (final key in identityKeys) {
        final groupIndex = keyToGroup['$role$key'];
        if (groupIndex != null) {
          groups[groupIndex].add(item);
          joined = true;
          break;
        }
      }
      if (joined) continue;

      final groupIndex = groups.length;
      groups.add([item]);
      for (final key in identityKeys) {
        keyToGroup['$role$key'] = groupIndex;
      }
      groupSlots[result.length] = groupIndex;
      result.add(item);
    }

    if (groupSlots.isEmpty) return result;
    final lastPlayed = await LocalPlaybackHistory.snapshot();
    for (final slot in groupSlots.entries) {
      final members = groups[slot.value];
      if (members.length > 1) {
        result[slot.key] = _preferLocallyLastPlayed(members, lastPlayed);
      }
    }
    return result;
  }

  /// The duplicate-group member most recently played on this device (by item
  /// or series key), or the anchor — `members.first`, the group's most recent
  /// item by [MediaItem.recencySortKey] — when the local history has nothing
  /// newer to say.
  MediaItem _preferLocallyLastPlayed(List<MediaItem> members, Map<String, int> lastPlayed) {
    var winner = members.first;
    var winnerLastPlayedAt = 0;
    for (final member in members) {
      final itemTs = lastPlayed[member.globalKey] ?? 0;
      final seriesKey = member.seriesGlobalKey;
      final seriesTs = seriesKey != null ? (lastPlayed[seriesKey] ?? 0) : 0;
      final lastPlayedAt = itemTs > seriesTs ? itemTs : seriesTs;
      if (lastPlayedAt > winnerLastPlayedAt) {
        winner = member;
        winnerLastPlayedAt = lastPlayedAt;
      }
    }
    return winner;
  }

  String? _continueWatchingTitleBucket(MediaItem item) {
    final scope = _continueWatchingIdentityScope(item);
    if (scope == null) return null;

    final title = switch (item.kind) {
      MediaKind.episode || MediaKind.season => item.grandparentTitle ?? item.parentTitle ?? item.title,
      _ => item.title,
    };
    final normalized = title?.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
    if (normalized == null || normalized.isEmpty) return null;
    return '$scope:$normalized';
  }

  Future<Set<String>> _continueWatchingIdentityKeys(
    MediaItem item,
    Map<String, Future<ExternalIds>> externalIdLoads,
  ) async {
    final scope = _continueWatchingIdentityScope(item);
    if (scope == null) return const {};

    final keys = <String>{};
    final serverId = item.serverId;
    final targetId = _continueWatchingIdentityTargetId(item);
    final client = serverId == null ? null : _serverManager.getClient(ServerId(serverId));

    if (client != null && targetId != null && targetId.isNotEmpty) {
      try {
        final cacheKey = buildGlobalKey(ServerId(serverId!), targetId);
        final externalIds = await externalIdLoads.putIfAbsent(cacheKey, () async {
          final cache = _progressIdentities[client] ??= <String, ExternalIds>{};
          final cached = cache[targetId];
          if (cached != null) return cached;
          final abort = AbortController();
          try {
            final ids =
                await (client is JellyfinClient
                        ? client.fetchShelfExternalIds(targetId, abort)
                        : client.fetchExternalIds(targetId))
                    .timeout(const Duration(seconds: 3));
            final resolved = <String>{};
            _addExternalIdentityKeys(resolved, scope, ids);
            if (resolved.isNotEmpty) {
              if (cache.length >= 4096) cache.remove(cache.keys.first);
              cache[targetId] = ids;
            }
            return ids;
          } finally {
            abort.abort();
          }
        });
        _addExternalIdentityKeys(keys, scope, externalIds);
      } catch (e, stackTrace) {
        appLogger.d(
          'Failed to resolve Continue Watching identity for ${item.globalKey}',
          error: e,
          stackTrace: stackTrace,
        );
      }
    }

    final stableGuid = _stableMediaGuid(item.guid);
    if (stableGuid != null) {
      final guidScope = item.kind == MediaKind.episode ? 'episode' : scope;
      keys.add('$guidScope:guid:$stableGuid');
    }

    return keys;
  }

  String? _continueWatchingIdentityScope(MediaItem item) {
    return switch (item.kind) {
      MediaKind.episode || MediaKind.season || MediaKind.show => 'show',
      MediaKind.movie => 'movie',
      _ => null,
    };
  }

  String? _continueWatchingIdentityTargetId(MediaItem item) {
    return switch (item.kind) {
      MediaKind.episode => item.grandparentId,
      MediaKind.season => item.grandparentId ?? item.parentId,
      MediaKind.show || MediaKind.movie => item.id,
      _ => null,
    };
  }

  void _addExternalIdentityKeys(Set<String> keys, String scope, ExternalIds externalIds) {
    final imdb = externalIds.imdb?.trim().toLowerCase();
    if (imdb != null && imdb.isNotEmpty) keys.add('$scope:imdb:$imdb');
    final tmdb = externalIds.tmdb;
    if (tmdb != null) keys.add('$scope:tmdb:$tmdb');
    final tvdb = externalIds.tvdb;
    if (tvdb != null) keys.add('$scope:tvdb:$tvdb');
    final anidb = externalIds.anidb;
    if (anidb != null) keys.add('$scope:anidb:$anidb');
  }

  String? _stableMediaGuid(String? guid) {
    final value = guid?.trim();
    if (value == null || value.isEmpty) return null;
    if (!value.contains('://')) return null;
    if (value.contains('agents.none://')) return null;
    return value.toLowerCase();
  }

  /// Fetch recommendation hubs from all servers as neutral [MediaHub]s.
  /// When useGlobalHubs is true (default), rich-hub backends use their true
  /// home page hubs (Plex's promoted/global hub endpoint).
  /// Backends without rich home hubs fall back to per-library hubs so one
  /// capped "Latest" response cannot hide whole library types.
  /// [serverIds] restricts the fan-out (including the library prefetch) to
  /// those servers. Returns the ids of servers whose hub fetch succeeded so
  /// callers do not cache transient per-server failures as loaded.
  Future<HubAggregationResult> getHubsFromAllServers({
    int? limit,
    Set<String>? hiddenLibraryKeys,
    bool useGlobalHubs = true,
    bool includePlaybackHubs = true,
    Set<String>? serverIds,
    void Function(List<MediaHub> hubs)? onPartialHubs,
  }) async {
    final clients = _clientsFor(serverIds);
    if (clients.isEmpty) {
      appLogger.w('No online servers available for fetching hubs');
      return (
        hubs: const <MediaHub>[],
        observedItems: const <ObservedRow>[],
        succeededServerIds: const <String>{},
        cancelledServerIds: const <String>{},
        failedServerIds: const <String>{},
      );
    }

    // Home layout needs the library list for every client: fallback backends
    // build all their rows from per-library hubs, and rich-hub backends
    // (Plex) need it to detect visible music libraries, whose hubs the
    // global-hub endpoint excludes. One `fetchLibraries` per server, served
    // from the per-backend API cache when warm.
    final libraryFetch = useGlobalHubs ? await getMediaLibrariesFromAllServers(serverIds: serverIds) : null;
    final libraries = libraryFetch == null ? null : _groupLibrariesByServer(libraryFetch.libraries);
    final legSucceededServerIds = <String>{};
    final legFailedServerIds = <String>{if (libraryFetch != null) ...libraryFetch.failedServerIds};
    final legCancelledServerIds = <String>{if (libraryFetch != null) ...libraryFetch.cancelledServerIds};
    final globalDiagnosticsByServer = <String, HubFetchDiagnostics>{};
    final observedRows = <ObservedRow>[];
    final partialByServer = <String, List<MediaHub>>{};
    var acceptingPartial = true;
    void publishPartial(String serverId, MediaServerClient client, List<MediaHub> rows) {
      if (!acceptingPartial || onPartialHubs == null) return;
      var processed = _postProcessHubs(rows, serverId: ServerId(serverId), hiddenLibraryKeys: hiddenLibraryKeys);
      if (client.backend == MediaBackend.plex) {
        processed = [for (final hub in processed) _isRecentlyAddedHub(hub) ? _plexRecentShows(hub) : hub];
      }
      partialByServer[serverId] = processed;
      onPartialHubs([for (final id in clients.keys) ...?partialByServer[id]]);
    }

    final fetched = await _fanOut<MediaHub>(
      clients,
      failureMessage: (serverId) => 'Failed to fetch hubs from server $serverId',
      fetch: (serverId, client) async {
        final serverLibraries = libraries?[serverId];
        final shouldUseGlobalHubs = useGlobalHubs && client.capabilities.richHubs;
        final prefetchDegraded = legFailedServerIds.contains(serverId) || legCancelledServerIds.contains(serverId);
        final hubItemLimit = limit ?? defaultHubPreviewLimit;
        List<MediaHub> hubs;
        if (shouldUseGlobalHubs) {
          // Both legs are independent, so start them before awaiting either.
          // Spreading `..await a..await b` into one list literal evaluates
          // them in order, which serialised the music rows behind the global
          // hub round trip.
          final globalDiagnostics = HubFetchDiagnostics();
          globalDiagnosticsByServer[serverId] = globalDiagnostics;
          final globalFuture = client.fetchGlobalHubs(
            limit: hubItemLimit,
            includePlaybackHubs: includePlaybackHubs,
            diagnostics: globalDiagnostics,
          );
          // Plex's promoted/global hub endpoint never includes music
          // libraries — append their per-library hubs so music rows
          // reach home. A failed prefetch cannot establish that there
          // are no visible music libraries, so it is not a successful no-op.
          final musicFuture = prefetchDegraded
              ? null
              : _fetchLibraryHubsForClient(
                  client,
                  limit: hubItemLimit,
                  hiddenLibraryKeys: hiddenLibraryKeys,
                  includePlaybackHubs: includePlaybackHubs,
                  libraries: serverLibraries ?? const [],
                  kinds: client.backend == MediaBackend.plex
                      ? const {MediaKind.artist, MediaKind.movie, MediaKind.show}
                      : const {MediaKind.artist},
                  recentVideoOnly: client.backend == MediaBackend.plex,
                  onPartial: onPartialHubs == null ? null : (rows) => publishPartial(serverId, client, rows),
                );
          Object? globalError;
          StackTrace? globalStackTrace;
          List<MediaHub> globalHubs = const [];
          try {
            globalHubs = await globalFuture;
          } catch (error, stackTrace) {
            globalDiagnostics.recordFailure(error);
            globalError = error;
            globalStackTrace = stackTrace;
          }
          final music = musicFuture == null ? null : await musicFuture;
          if (globalHubs.isNotEmpty || (!globalDiagnostics.failed && !globalDiagnostics.cancelled)) {
            legSucceededServerIds.add(serverId);
          }
          if (music != null) {
            // The music append is optional: it must not vouch for the server
            // when the global leg failed or was cancelled (Plex records that
            // in diagnostics and returns [] instead of throwing), or a lone
            // music row would replace every cached movie/TV home row.
            if (music.succeeded && !globalDiagnostics.failed && !globalDiagnostics.cancelled) {
              legSucceededServerIds.add(serverId);
            }
            if (music.failed) legFailedServerIds.add(serverId);
            if (music.cancelled) legCancelledServerIds.add(serverId);
          }
          if (globalError != null) Error.throwWithStackTrace(globalError, globalStackTrace!);
          if (client.backend == MediaBackend.plex && music != null) {
            final covered = {
              for (final hub in music.hubs)
                if (_isRecentlyAddedHub(hub) && hub.libraryId != null) hub.libraryId!,
            };
            final retained = <MediaHub>[];
            for (final hub in globalHubs) {
              if (!_isRecentlyAddedHub(hub)) {
                retained.add(hub);
              } else if (hub.libraryId != null) {
                if (!covered.contains(hub.libraryId)) retained.add(hub);
              } else {
                final remaining = hub.items
                    .where((item) => item.libraryId == null || !covered.contains(item.libraryId))
                    .toList();
                if (remaining.isNotEmpty) retained.add(hub.copyWith(items: remaining, size: remaining.length));
              }
            }
            globalHubs = retained;
          }
          hubs = [...globalHubs, if (music != null) ...music.hubs];
        } else {
          // A fallback backend cannot run a hub leg without the libraries its
          // prefetch failed to discover.
          if (useGlobalHubs && prefetchDegraded) return const <MediaHub>[];
          final libraryHubs = await _fetchLibraryHubsForClient(
            client,
            limit: hubItemLimit,
            hiddenLibraryKeys: hiddenLibraryKeys,
            includePlaybackHubs: includePlaybackHubs,
            libraries: useGlobalHubs ? serverLibraries : null,
            onPartial: onPartialHubs == null ? null : (rows) => publishPartial(serverId, client, rows),
          );
          if (libraryHubs.succeeded || (!libraryHubs.failed && !libraryHubs.cancelled)) {
            legSucceededServerIds.add(serverId);
          }
          if (libraryHubs.failed) legFailedServerIds.add(serverId);
          if (libraryHubs.cancelled) legCancelledServerIds.add(serverId);
          hubs = libraryHubs.hubs;
        }
        var processed = _postProcessHubs(hubs, serverId: ServerId(serverId), hiddenLibraryKeys: hiddenLibraryKeys);
        if (client.backend == MediaBackend.plex) {
          processed = [for (final hub in processed) _isRecentlyAddedHub(hub) ? _plexRecentShows(hub) : hub];
        }
        final scope = client.cacheServerId;
        observedRows.addAll([
          for (final hub in processed)
            for (final item in hub.items) (item: item, clientScope: scope),
        ]);
        return processed;
      },
    );
    acceptingPartial = false;

    for (final entry in globalDiagnosticsByServer.entries) {
      if (entry.value.failed) legFailedServerIds.add(entry.key);
      if (entry.value.cancelled) legCancelledServerIds.add(entry.key);
    }

    return (
      // [limit] is the number of items per shelf, not a cap on the number of
      // libraries. Truncating the row list silently hid later libraries.
      hubs: fetched.items,
      // Pre-limit, so a row trimmed off the tail still counts as observed.
      observedItems: observedRows,
      succeededServerIds: legSucceededServerIds,
      cancelledServerIds: {...fetched.cancelledServerIds, ...legCancelledServerIds},
      failedServerIds: {...fetched.failedServerIds, ...legFailedServerIds},
    );
  }

  /// Per-library hub fetch for a single client. Filters to visible libraries
  /// of [kinds] (movie/show/clip/artist by default — clip covers Jellyfin
  /// musicvideos/homevideos,; artist brings music rows to home) and
  /// concatenates the results. The rich-hub music append passes
  /// `{MediaKind.artist}` to fetch only what the global endpoint misses.
  ///
  /// `succeeded` stays false when no library leg was attempted. This prevents
  /// the optional rich-hub music append from masking a failed global leg; the
  /// fallback caller separately recognizes a clean zero-library result as an
  /// authoritative no-op.
  Future<({List<MediaHub> hubs, bool succeeded, bool failed, bool cancelled})> _fetchLibraryHubsForClient(
    MediaServerClient client, {
    required int limit,
    Set<String>? hiddenLibraryKeys,
    required bool includePlaybackHubs,
    List<MediaLibrary>? libraries,
    Set<MediaKind> kinds = const {MediaKind.movie, MediaKind.show, MediaKind.clip, MediaKind.artist},
    bool recentVideoOnly = false,
    void Function(List<MediaHub>)? onPartial,
  }) async {
    final libs = libraries ?? await client.fetchLibraries();
    final visible = libs.where((l) {
      if (!kinds.contains(l.kind)) return false;
      if (l.hidden) return false;
      if (hiddenLibraryKeys != null && hiddenLibraryKeys.contains(l.globalKey)) return false;
      return true;
    }).toList();

    // Sliding window rather than batches of three separated by a barrier: a
    // batch waits for its slowest member before the next one starts, so wall
    // time was the sum of per-batch maxima and one slow library stalled every
    // library queued behind it. Starting the next request the moment
    // any slot frees keeps the same peak concurrency with no head-of-line
    // blocking. Results are written back by index so hub order stays the
    // library order regardless of completion order.
    const concurrency = 3;
    final results = List<List<MediaHub>?>.filled(visible.length, null);
    // A live response (including an empty shelf) always beats a disk preview.
    final previews = <int, MediaHub>{};
    var finished = false;
    void publish() => onPartial?.call([
      for (final (i, rows) in results.indexed)
        if (rows != null) ...rows else ?previews[i],
    ]);
    if (PlatformDetector.isDesktopOS() && !includePlaybackHubs && onPartial != null && client is JellyfinClient) {
      unawaited(
        Future.wait([
          for (final library in visible)
            library.kind == MediaKind.artist
                ? Future<MediaHub?>.value()
                : client.cachedHomeRow(library.id, library.title, limit),
        ]).then((rows) {
          if (finished) return;
          for (final (i, row) in rows.indexed) {
            if (row != null && results[i] == null) previews[i] = row;
          }
          if (previews.isNotEmpty) publish();
        }),
      );
    }
    // Give the first movie and TV shelves a worker before additional
    // libraries of either kind. Keep the published library order intact.
    final queue = <int>{
      if (!includePlaybackHubs && client is JellyfinClient)
        for (final kind in [MediaKind.movie, MediaKind.show])
          ...[visible.indexWhere((library) => library.kind == kind)].where((i) => i >= 0),
      for (var i = 0; i < visible.length; i++) i,
    }.toList();
    var next = 0;
    var succeeded = false;
    var failed = false;
    var cancelled = false;

    Future<void> worker() async {
      while (true) {
        if (next >= queue.length) return;
        final index = queue[next++];
        final library = visible[index];
        final diagnostics = HubFetchDiagnostics();
        try {
          final hubs = await client.fetchLibraryHubs(
            library.id,
            libraryName: library.title,
            limit: limit,
            includePlaybackHubs: includePlaybackHubs,
            libraryKind: library.kind,
            diagnostics: diagnostics,
          );
          final selected = recentVideoOnly && library.kind != MediaKind.artist
              ? hubs.where(_isRecentlyAddedHub).toList()
              : hubs;
          if (recentVideoOnly && library.kind != MediaKind.artist && selected.isEmpty && client is PlexClient) {
            final recent = await client.fetchRecentLibraryHub(library.id, libraryName: library.title, limit: limit);
            if (recent != null) selected.add(recent);
          }
          results[index] = selected;
          if (selected.isNotEmpty) publish();
          if (hubs.isNotEmpty || (!diagnostics.failed && !diagnostics.cancelled)) succeeded = true;
        } catch (e, st) {
          if (_isCancellation(e)) {
            cancelled = true;
            appLogger.d('Cancelled library hub fetch for ${library.globalKey}');
          } else {
            failed = true;
            appLogger.e('Failed to fetch library hubs for ${library.globalKey}', error: e, stackTrace: st);
          }
        }
        if (diagnostics.failed) failed = true;
        if (diagnostics.cancelled) cancelled = true;
      }
    }

    await Future.wait([for (var i = 0; i < concurrency && i < visible.length; i++) worker()]);

    finished = true;
    return (hubs: [for (final list in results) ...?list], succeeded: succeeded, failed: failed, cancelled: cancelled);
  }

  static bool _isRecentlyAddedHub(MediaHub hub) {
    final key = '${hub.id} ${hub.identifier ?? ''}'.toLowerCase();
    return key.contains('recentlyadded') || RegExp(r'(^|[\s./_\-])recent(?:[\s./_\-]|$)').hasMatch(key);
  }

  static MediaHub _plexRecentShows(MediaHub hub) {
    final seen = <String>{};
    final items = <MediaItem>[];
    for (final item in hub.items) {
      final showId = item.kind == MediaKind.episode ? item.grandparentId : null;
      final display = showId == null || showId.isEmpty
          ? item
          : MediaItem.plex(
              id: showId,
              kind: MediaKind.show,
              title: item.grandparentTitle ?? item.title,
              thumbPath: item.grandparentThumbPath,
              artPath: item.grandparentArtPath,
              addedAt: item.addedAt,
              serverId: item.serverId,
              serverName: item.serverName,
              libraryId: item.libraryId,
              libraryTitle: item.libraryTitle,
            );
      if (seen.add(display.globalKey)) items.add(display);
    }
    return hub.copyWith(items: items);
  }

  /// Filter hidden-library items and drop empty hubs.
  List<MediaHub> _postProcessHubs(List<MediaHub> hubs, {required ServerId serverId, Set<String>? hiddenLibraryKeys}) {
    var filtered = hubs;
    if (hiddenLibraryKeys != null && hiddenLibraryKeys.isNotEmpty) {
      filtered = filtered
          .map((hub) {
            final filteredItems = hub.items.where((item) {
              final libraryId = item.libraryId;
              if (libraryId == null) return true;
              final globalKey = buildGlobalKey(ServerId(serverId), libraryId);
              return !hiddenLibraryKeys.contains(globalKey);
            }).toList();
            if (filteredItems.isEmpty) return null;
            return hub.copyWith(items: filteredItems, size: filteredItems.length);
          })
          .whereType<MediaHub>()
          .toList();
    }
    return filtered;
  }

  /// Search across all online servers (Plex + Jellyfin) for titles and
  /// people. Per-server outcomes distinguish authoritative empty results from
  /// failed or cancelled legs; they describe the title search only. The
  /// people search on each server is best-effort, like Plex's supplemental
  /// category legs: a failure there costs that server's people, never its
  /// titles or its place in `succeededServerIds`.
  ///
  /// [hiddenLibraryKeys] excludes results the user has hidden, matching every
  /// other aggregated surface. Backends whose search rows carry no library id
  /// cannot be filtered here; they must scope the search server-side instead.
  /// People always span libraries, so each backend drops hidden-only people
  /// itself.
  ///
  /// Each server's titles and people run under their own
  /// [MediaServerTimeouts.searchServerDeadline]: a server that stops
  /// answering fails on its own instead of holding back everyone's results.
  Future<SearchAggregationResult> searchAcrossServers(
    String query, {
    int? limit,
    Set<String>? hiddenLibraryKeys,
    Set<String>? selectedSourceLibraries,
    AbortController? abort,
    void Function(SearchAggregationResult result)? onProgress,
  }) async {
    if (query.trim().isEmpty) return _emptySearchResult;

    abort?.throwIfAborted();
    final clients = Map<String, MediaServerClient>.of(_serverManager.visibleOnlineClients);
    if (selectedSourceLibraries != null) {
      final selectedServers = {
        for (final key in selectedSourceLibraries)
          if (parseGlobalKey(key) case final parsed?) parsed.serverId,
      };
      clients.removeWhere((id, _) => !selectedServers.contains(id));
    }
    if (clients.isEmpty) return _emptySearchResult;

    final resultLimit = limit ?? defaultMediaSearchLimit;
    final fetchLimit = resultLimit < defaultMediaSearchLimit ? defaultMediaSearchLimit : resultLimit;

    final partialTitles = <String, List<MediaItem>>{};
    final partialPeople = <String, List<MediaPerson>>{};
    final partialSucceeded = <String>{};
    void publish() {
      if (onProgress == null || abort?.isAborted == true) return;
      final candidates = _withoutHiddenLibraries([for (final rows in partialTitles.values) ...rows], hiddenLibraryKeys)
          .where((item) => selectedSourceLibraries == null || selectedSourceLibraries.contains(item.libraryGlobalKey))
          .toList();
      final people = [for (final rows in partialPeople.values) ...rows];
      onProgress((
        hits: rankSearchHits(
          [for (final item in candidates) MediaSearchHit(item), for (final person in people) PersonSearchHit(person)],
          query,
          limit: resultLimit,
        ),
        candidates: candidates,
        people: people,
        succeededServerIds: Set.of(partialSucceeded),
        cancelledServerIds: <String>{},
        failedServerIds: <String>{},
      ));
    }

    final fetched = await _fanOut<SearchHit>(
      clients,
      failureMessage: (serverId) => 'Search failed on $serverId',
      fetch: (serverId, client) async {
        final stopwatch = Stopwatch()..start();
        final excludedLibraryIds = _hiddenLibraryIdsOn(serverId, hiddenLibraryKeys);
        // Started first so both legs overlap. It never throws, so a failing
        // title leg can leave it behind without an unhandled error, and its own
        // deadline means a stalled people search costs this server its people,
        // never its titles.
        final peopleFuture = _searchPeopleBestEffort(
          serverId,
          client,
          query,
          abort: abort,
          excludedLibraryIds: excludedLibraryIds,
          deadline: onProgress == null ? MediaServerTimeouts.searchServerDeadline : const Duration(seconds: 3),
        );
        final primary = await _withinServerDeadline(
          MediaServerTimeouts.searchServerDeadline,
          operation: 'Search on $serverId',
          parent: abort,
          run: (legAbort) =>
              client.searchItems(query, limit: fetchLimit, abort: legAbort, excludedLibraryIds: excludedLibraryIds),
        );
        final items = List<MediaItem>.of(primary);
        final supplement =
            client is PlexClient &&
            [MediaKind.movie, MediaKind.show, MediaKind.episode].any((kind) => !items.any((item) => item.kind == kind));
        final hubIds = <String>{};
        final checkEpisodeLibrary = client is PlexClient && excludedLibraryIds.isNotEmpty;
        bool needsLibrary(MediaItem item) =>
            item.libraryId == null &&
            (selectedSourceLibraries != null ||
                checkEpisodeLibrary && (item.kind == MediaKind.episode || hubIds.contains(item.id)));
        bool visibleItem(MediaItem item) =>
            !needsLibrary(item) &&
            (selectedSourceLibraries == null || selectedSourceLibraries.contains(item.libraryGlobalKey));
        if (selectedSourceLibraries != null || supplement || checkEpisodeLibrary) {
          // Show known matches while the search hubs and missing section ids resolve.
          final ready = items.where(visibleItem).toList();
          if (ready.isNotEmpty) {
            partialTitles[serverId] = ready;
            partialSucceeded.add(serverId);
            publish();
          }
        }
        if (supplement) {
          try {
            final extra = await _withinServerDeadline(
              const Duration(seconds: 3),
              operation: 'Search hubs on $serverId',
              parent: abort,
              run: (legAbort) => client.searchTitleHubs(query, limit: fetchLimit, abort: legAbort),
            );
            final known = {for (final item in primary) item.id};
            for (final item in extra) {
              if (known.contains(item.id)) continue;
              hubIds.add(item.id);
              items.add(item);
            }
          } catch (e) {
            abort?.throwIfAborted();
            appLogger.w('Plex search hubs unavailable; keeping title matches', error: e);
          }
        }
        if (selectedSourceLibraries != null || checkEpisodeLibrary) {
          final missing = [
            for (var i = 0; i < items.length; i++)
              if (needsLibrary(items[i])) i,
          ];
          var next = 0;
          Future<void> stampWorker() async {
            while (next < missing.length) {
              abort?.throwIfAborted();
              final index = missing[next++];
              try {
                items[index] = await client.stampLibrary(items[index]);
              } catch (_) {
                abort?.throwIfAborted();
                // An unresolved library is still filtered out below.
              }
            }
          }

          await Future.wait(List.generate(missing.length.clamp(0, 6), (_) => stampWorker()));
        }
        final visibleItems = items.where(visibleItem).toList();
        partialTitles[serverId] = visibleItems;
        partialSucceeded.add(serverId);
        publish(); // Titles no longer wait for cast verification or another server.
        final people = await peopleFuture;
        partialPeople[serverId] = people;
        publish();
        appLogger.i(
          'Search completed on $serverId in ${stopwatch.elapsedMilliseconds}ms: '
          '${items.length} results ${_searchKindCounts(items)}, ${people.length} people',
        );
        return [
          for (final item in visibleItems) MediaSearchHit(item),
          for (final person in people) PersonSearchHit(person),
        ];
      },
    );
    abort?.throwIfAborted();

    final titles = <MediaItem>[];
    final people = <MediaPerson>[];
    for (final hit in fetched.items) {
      switch (hit) {
        case MediaSearchHit(:final item):
          titles.add(item);
        case PersonSearchHit(:final person):
          people.add(person);
      }
    }
    // Before ranking, so hidden results cannot spend the `resultLimit` budget
    // and silently shrink what the user sees.
    final visible = _withoutHiddenLibraries(titles, hiddenLibraryKeys);
    // Titles first: equal scores keep input order, so a tie goes to the title.
    final hits = rankSearchHits(
      [for (final item in visible) MediaSearchHit(item), for (final person in people) PersonSearchHit(person)],
      query,
      limit: resultLimit,
    );

    appLogger.i(
      'Search aggregation completed: ${hits.length} results '
      '(${fetched.succeededServerIds.length} succeeded, ${fetched.cancelledServerIds.length} cancelled, '
      '${fetched.failedServerIds.length} failed) ${_searchKindCounts(visible)}, ${people.length} people',
    );

    return (
      hits: hits,
      candidates: visible,
      people: people,
      succeededServerIds: fetched.succeededServerIds,
      cancelledServerIds: fetched.cancelledServerIds,
      failedServerIds: fetched.failedServerIds,
    );
  }

  static const SearchAggregationResult _emptySearchResult = (
    hits: <SearchHit>[],
    candidates: <MediaItem>[],
    people: <MediaPerson>[],
    succeededServerIds: <String>{},
    cancelledServerIds: <String>{},
    failedServerIds: <String>{},
  );

  /// One server's people for [query], or none when that request fails, is
  /// cancelled, or misses [MediaServerTimeouts.searchServerDeadline]. Never
  /// throws: the title leg alone decides the server's outcome, and a user
  /// abort still surfaces through the caller's `throwIfAborted`.
  Future<List<MediaPerson>> _searchPeopleBestEffort(
    String serverId,
    MediaServerClient client,
    String query, {
    AbortController? abort,
    required Set<String> excludedLibraryIds,
    Duration deadline = MediaServerTimeouts.searchServerDeadline,
  }) async {
    try {
      return await _withinServerDeadline(
        deadline,
        operation: 'People search on $serverId',
        parent: abort,
        run: (legAbort) => client.searchPeople(query, abort: legAbort, excludedLibraryIds: excludedLibraryIds),
      );
    } catch (e, stackTrace) {
      if (_isCancellation(e)) {
        appLogger.d('People search cancelled on $serverId');
      } else {
        appLogger.w('People search failed on $serverId; keeping title results', error: e, stackTrace: stackTrace);
      }
      return const [];
    }
  }

  /// Reverse external-id lookup within the explicit active-profile [serverIds]
  /// snapshot (see [MediaServerClient.findByExternalIds]). Expected offline or
  /// clientless servers must be included, not just visible or online servers.
  ///
  /// Every server contributes every copy it holds, not one apiece: the same
  /// movie routinely sits in a 4K library and an HD library on one server
  ///. Results are deduped by global key and ordered best-first with
  /// [compareLibraryCopies] so the chooser is stable across repeated passes.
  ///
  /// A failed or cancelled request supplies no negative membership evidence.
  /// Expected servers without an online client and backends that cannot
  /// execute the supplied query land in `unqueriedServerIds`. Registrations
  /// outside [serverIds] are neither queried nor included in any accounting set.
  /// Callers retain earlier verified copies independently of wave completeness.
  Future<LibraryLookupResult> findByExternalIdsAcrossServers(
    ExternalIds ids, {
    required MediaKind kind,
    required Set<String> serverIds,
    List<String> titles = const [],
    int? year,
    String? plexGuid,
    ExternalSeasonRef? season,
  }) async {
    final clients = _clientsFor(serverIds);
    final unqueriedServerIds = serverIds.difference(clients.keys.toSet());
    if (clients.isEmpty) {
      return (
        items: const <MediaItem>[],
        succeededServerIds: const <String>{},
        cancelledServerIds: const <String>{},
        failedServerIds: const <String>{},
        unqueriedServerIds: unqueriedServerIds,
      );
    }

    final fetched = await _fanOut<MediaItem>(
      clients,
      failureMessage: (serverId) => 'External-id lookup failed on $serverId',
      fetch: (_, client) =>
          client.findByExternalIds(ids, kind: kind, titles: titles, year: year, plexGuid: plexGuid, season: season),
    );
    unqueriedServerIds.addAll(fetched.unqueriedServerIds);
    return (
      items: mergeLibraryCopies(const [], fetched.items),
      succeededServerIds: fetched.succeededServerIds,
      cancelledServerIds: fetched.cancelledServerIds,
      failedServerIds: fetched.failedServerIds,
      unqueriedServerIds: unqueriedServerIds,
    );
  }

  /// Every copy of [query] (a movie, or an episode by its show and numbers) on
  /// the active profile's online servers, each with its versions. One
  /// composed lookup per server ([TitleCopiesLookup.findTitleCopies]) under
  /// one deadline; a server that fails, times out or is cancelled contributes
  /// nothing and lands in its accounting set, so the others still answer.
  Future<LibraryLookupResult> findTitleCopiesAcrossServers(TitleQuery query, {AbortController? abort}) async {
    abort?.throwIfAborted();
    final clients = _serverManager.visibleOnlineClients;
    final fetched = await _fanOut<MediaItem>(
      clients,
      failureMessage: (serverId) => 'Title copy lookup failed on $serverId',
      fetch: (serverId, client) => _withinServerDeadline(
        MediaServerTimeouts.libraryLookup,
        operation: 'Title copy lookup on $serverId',
        parent: abort,
        run: (legAbort) => client.findTitleCopies(query, abort: legAbort),
      ),
    );
    return (
      items: mergeLibraryCopies(const [], fetched.items),
      succeededServerIds: fetched.succeededServerIds,
      cancelledServerIds: fetched.cancelledServerIds,
      failedServerIds: fetched.failedServerIds,
      unqueriedServerIds: fetched.unqueriedServerIds,
    );
  }

  /// Group libraries by server (internal aggregation helper).
  Map<String, List<MediaLibrary>> _groupLibrariesByServer(List<MediaLibrary> libraries) {
    final grouped = <String, List<MediaLibrary>>{};

    for (final library in libraries) {
      final serverId = library.serverId;
      if (serverId != null) {
        grouped.putIfAbsent(serverId, () => []).add(library);
      }
    }

    return grouped;
  }
}
