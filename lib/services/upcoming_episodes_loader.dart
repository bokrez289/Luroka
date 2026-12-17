import 'dart:async';

import 'package:flutter/foundation.dart';

import '../media/media_item.dart';
import '../media/media_kind.dart';
import '../media/home_layout.dart';
import '../media/show_episode_state.dart';
import '../media/media_server_client.dart';
import '../media/title_copies.dart';
import '../models/catalog/catalog_item.dart';
import '../utils/external_ids.dart';
import '../utils/media_server_http_client.dart';
import 'catalog/cinemeta_catalog_source.dart';
import 'catalog/catalog_source.dart';
import 'catalog/tmdb_catalog_source.dart';
import 'jellyfin_client.dart';
import 'seerr/seerr_client.dart';

typedef UpcomingShowSchedule = ({ExternalIds ids, ShowSchedule schedule});

Iterable<String> upcomingExternalIdentityKeys(ExternalIds ids) sync* {
  if (ids.imdb case final imdb?) yield 'imdb:$imdb';
  if (ids.tmdb case final tmdb?) yield 'tmdb:$tmdb';
  if (ids.tvdb case final tvdb?) yield 'tvdb:$tvdb';
}

Iterable<String> upcomingIdentityKeys(MediaItem show, ExternalIds ids) sync* {
  yield* upcomingExternalIdentityKeys(ids);
  if (show.guid case final guid? when guid.startsWith('plex://show/')) yield guid;
  yield 'item:${show.globalKey}';
}

/// Profile-local schedule cache shared by Home and show details.
class HomeShowSchedules extends ChangeNotifier {
  final _schedules = <(MediaServerClient, String, String, Object?), ({UpcomingShowSchedule data, DateTime at})>{};
  final _watched = <(MediaServerClient, String, String), MediaItem>{};

  void rememberWatchHistory(MediaItem show, MediaServerClient client, {required bool watched}) {
    if (client.serverId.value != show.serverId || show.libraryGlobalKey == null) return;
    final key = (client, client.cacheServerId, show.id);
    if (!watched) {
      if (_watched.remove(key) != null) notifyListeners();
      return;
    }
    if (_watched.containsKey(key)) return;
    _watched[key] = show;
    if (_watched.length > 40) _watched.remove(_watched.keys.first);
    notifyListeners();
  }

  Iterable<MediaItem> watchedShows(MediaServerClient? Function(MediaItem) resolveClient) sync* {
    for (final entry in _watched.entries.toList().reversed) {
      final (client, scope, _) = entry.key;
      if (identical(resolveClient(entry.value), client) && client.cacheServerId == scope) yield entry.value;
    }
  }

  UpcomingShowSchedule? read(MediaItem show, MediaServerClient client, {Object? provider}) {
    if (client.serverId.value != show.serverId) return null;
    final scope = client.cacheServerId;
    final cutoff = DateTime.now().subtract(UpcomingEpisodesLoader.cacheLifetime);
    final entry = _schedules[(client, scope, show.id, provider)];
    if (entry != null && entry.at.isAfter(cutoff)) return entry.data;
    final ids = libraryItemExternalIds(show);
    if (!ids.hasAny) return null;
    for (final MapEntry(key: (owner, ownerScope, _, source), value: cached) in _schedules.entries) {
      if (identical(owner, client) &&
          ownerScope == scope &&
          identical(source, provider) &&
          cached.at.isAfter(cutoff) &&
          cached.data.ids.intersects(ids) &&
          !contradicts(cached.data.ids, ids)) {
        return cached.data;
      }
    }
    return null;
  }

  void remember(
    MediaItem show,
    MediaServerClient client,
    UpcomingShowSchedule data, {
    Object? provider,
    bool details = false,
  }) {
    if (client.serverId.value != show.serverId || data.schedule.episodes.isEmpty) return;
    final previous = read(show, client, provider: provider);
    _schedules[(client, client.cacheServerId, show.id, provider)] = (data: data, at: DateTime.now());
    if (_schedules.length > 240) _schedules.remove(_schedules.keys.first);
    if (details &&
        (previous == null ||
            !listEquals(
              previous.schedule.episodes.map((e) => (e.key, e.released)).toList(),
              data.schedule.episodes.map((e) => (e.key, e.released)).toList(),
            ))) {
      notifyListeners();
    }
  }
}

Stream<List<CatalogItem>> upcomingWatchlistPages(CatalogSource source, {required bool Function() isCurrent}) async* {
  final seen = <String>{};
  for (var page = 1; isCurrent(); page++) {
    final CatalogPage result;
    try {
      result = await source.fetchRow(CatalogRowId.watchlist, page: page, limit: 25).timeout(const Duration(seconds: 8));
    } catch (_) {
      return;
    }
    if (!isCurrent()) return;
    final previous = seen.length;
    final shows = <CatalogItem>[];
    for (final item in result.items) {
      if (seen.add(item.identityKey) && item.kind == MediaKind.show && item.ids.canonicalKey != null) shows.add(item);
    }
    if (shows.isNotEmpty) yield shows;
    if (!result.hasMore || seen.length == previous) return;
  }
}

Future<UpcomingShowSchedule?> fetchUpcomingShowSchedule({
  required MediaItem show,
  required MediaServerClient client,
  required CinemetaCatalogSource source,
  required bool Function() isCurrent,
  bool Function(ExternalIds ids)? isHidden,
  TmdbCatalogSource? tmdb,
  SeerrClient? seerr,
  HomeShowSchedules? cache,
}) async {
  if (!isCurrent() || show.serverId == null || client.serverId.value != show.serverId) return null;
  final primary = cache?.read(show, client);
  final inline = libraryItemExternalIds(show);
  var ids = primary?.ids.fillFrom(inline) ?? inline;
  if (isHidden?.call(ids) == true) return null;
  final hasFallback = tmdb != null || seerr != null;
  final stepTimeout = hasFallback ? const Duration(milliseconds: 2500) : UpcomingEpisodesLoader.timeout;
  var fetchedIds = false;
  Future<void> readServerIds() async {
    if (fetchedIds || !isCurrent()) return;
    fetchedIds = true;
    final abort = AbortController();
    try {
      ids = ids.fillFrom(
        await (client is JellyfinClient
                ? client.fetchShelfExternalIds(show.id, abort)
                : client.fetchExternalIds(show.id))
            .timeout(stepTimeout),
      );
    } catch (_) {
      // Keep any IDs already present in the library row.
    } finally {
      abort.abort();
    }
  }

  if (ids.imdb == null) await readServerIds();
  if (!isCurrent() || isHidden?.call(ids) == true) return null;
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final imdb = ids.imdb;
  if (imdb != null) {
    try {
      final schedule = primary?.schedule ?? await source.fetchShowSchedule(imdb).timeout(stepTimeout);
      if (!isCurrent() || isHidden?.call(ids) == true) return null;
      if (primary == null) cache?.remember(show, client, (ids: ids, schedule: schedule));
      if (!hasFallback || schedule.episodes.any((episode) => episode.airsOnOrAfter(today))) {
        return (ids: ids, schedule: schedule);
      }
    } catch (_) {
      // Cinemeta may have no schedule for a valid library show.
    }
  }
  if (!isCurrent() || !hasFallback || isHidden?.call(ids) == true) return null;

  final provider = tmdb ?? seerr;
  if (cache?.read(show, client, provider: provider) case final known?) {
    if (isHidden?.call(known.ids) == true) return null;
    if (known.schedule.episodes.any((episode) => episode.airsOnOrAfter(today))) return known;
  }
  ScheduledEpisode? episode;
  var fetchingFallback = true;
  try {
    if (tmdb != null) {
      final next = await tmdb
          .fetchNextEpisode(ids, isCurrent: () => fetchingFallback && isCurrent() && isHidden?.call(ids) != true)
          .timeout(stepTimeout);
      if (next != null) {
        ids = ids.fillFrom(ExternalIds(tmdb: next.tmdbId));
        episode = next.episode;
      }
    } else if (seerr != null) {
      if (ids.tmdb == null) await readServerIds();
      final tmdbId = ids.tmdb;
      if (!isCurrent() || tmdbId == null || isHidden?.call(ids) == true) return null;
      episode = await seerr.fetchNextEpisode(tmdbId).timeout(stepTimeout);
    }
  } catch (_) {
    return null;
  } finally {
    fetchingFallback = false;
  }
  if (!isCurrent() || isHidden?.call(ids) == true || episode == null || !episode.airsOnOrAfter(today)) return null;
  final result = (ids: ids, schedule: ShowSchedule(episodes: [episode]));
  cache?.remember(show, client, result, provider: provider);
  return result;
}

class _UpcomingIdentities {
  final _copies = <String, String>{};
  final _groups = <String, ({MediaItem show, ExternalIds ids, String? plexGuid})>{};

  String? _plexGuid(MediaItem show) => show.guid?.startsWith('plex://show/') == true ? show.guid : null;

  String? _match(MediaItem show, ExternalIds ids, String? plexGuid) {
    final local = _copies[show.globalKey];
    if (local != null || (!ids.hasAny && plexGuid == null)) return local;
    for (final entry in _groups.entries) {
      final group = entry.value;
      if ((ids.intersects(group.ids) || (plexGuid != null && plexGuid == group.plexGuid)) &&
          !contradicts(ids, group.ids)) {
        return entry.key;
      }
    }
    return null;
  }

  bool matches(MediaItem show) => _match(show, libraryItemExternalIds(show), _plexGuid(show)) != null;

  MediaItem claim(MediaItem show) {
    final ids = libraryItemExternalIds(show);
    final plexGuid = _plexGuid(show);
    final key = _match(show, ids, plexGuid) ?? show.globalKey;
    final group = _groups[key];
    final first = group?.show ?? show;
    _copies[show.globalKey] = key;
    _groups[key] = (show: first, ids: group?.ids.fillFrom(ids) ?? ids, plexGuid: group?.plexGuid ?? plexGuid);
    return first;
  }
}

/// One bounded, cancellable-by-generation schedule pass. The caller supplies
/// profile-filtered shows and owns the server/metadata transport.
class UpcomingEpisodesLoader {
  UpcomingEpisodesLoader({required this.fetchSchedule, DateTime Function()? now}) : _now = now ?? DateTime.now;

  final Future<UpcomingShowSchedule?> Function(MediaItem show) fetchSchedule;
  final DateTime Function() _now;
  static const parallelShows = 4;
  static const timeout = Duration(seconds: 8);
  static const cacheLifetime = Duration(hours: 3);
  final Map<String, ({UpcomingShowSchedule result, DateTime fetchedAt})> _cache = {};
  int _generation = 0;
  List<MediaItem> Function()? _refreshRows;
  List<MediaItem> Function()? _loadingRows;
  int _watchRevision = 0;
  final _playedChanges = <String, Map<String, MediaItem>>{};

  /// Invalidates in-flight results. An already-started transport may finish,
  /// but no additional show is requested or published after cancellation.
  void cancel() {
    _generation++;
    _loadingRows = null;
  }

  void invalidateSchedules() {
    cancel();
    _cache.clear();
  }

  List<MediaItem>? refreshWatchState() {
    _watchRevision++;
    // Keep the displayed snapshot until the replacement pass finishes.
    return (_refreshRows ?? _loadingRows)?.call();
  }

  void rememberEpisodeChange(MediaItem episode) {
    final series = episode.seriesGlobalKey;
    if (series == null || episode.parentIndex == null || episode.index == null) return;
    _playedChanges.putIfAbsent(series, () => {})[episode.globalKey] = episode;
  }

  Future<List<MediaItem>> load({
    required bool enabled,
    required Iterable<MediaItem> shows,
    Future<List<MediaItem>>? remainingShows,
    Stream<List<MediaItem>>? earlyShows,
    void Function(List<MediaItem> items)? onProgress,
    bool Function(MediaItem show, ExternalIds ids)? isHidden,
    Future<List<MediaItem>> Function(MediaItem show, List<ScheduledEpisode> episodes)? readLibraryEpisodes,
    MediaItem Function(MediaItem)? applyWatchState,
  }) async {
    final generation = ++_generation;
    if (!enabled) return const [];
    final unique = <String, MediaItem>{};
    final candidates = <MediaItem>[];
    final identities = _UpcomingIdentities();
    final aliases = <String, String>{};
    final cards = <(String, String), List<MediaItem>>{};
    bool hidden(MediaItem show, [ExternalIds? ids]) =>
        isHidden?.call(show, ids ?? libraryItemExternalIds(show)) == true;
    void addShows(Iterable<MediaItem> items) {
      for (final show in items) {
        if (show.kind != MediaKind.show || show.serverId == null || show.id.isEmpty) continue;
        final representative = identities.claim(show);
        aliases[show.globalKey] = representative.globalKey;
        if (hidden(show) || hidden(representative)) continue;
        if (_playedChanges.containsKey(show.globalKey)) cards.clear();
        if (unique.containsKey(representative.globalKey)) continue;
        unique[representative.globalKey] = representative;
        candidates.add(representative);
      }
    }

    addShows(shows);
    final schedules = <String, UpcomingShowSchedule>{};
    final libraryEpisodes = <String, List<MediaItem>>{};
    var preferred = candidates;
    var next = 0;
    var watchRevision = _watchRevision;

    List<MediaItem> orderedRows() {
      if (watchRevision != _watchRevision) {
        watchRevision = _watchRevision;
        cards.clear();
      }
      final seen = <ExternalIds>[];
      final rows = <MediaItem>[];
      final releases = <(String, String?, int?), List<({int index, ExternalIds ids, int? year})>>{};
      final seenCopies = <String>{};
      for (final show in preferred) {
        final key = aliases[show.globalKey] ?? show.globalKey;
        if (!seenCopies.add(key)) continue;
        final schedule = schedules[key];
        if (schedule == null || hidden(show, schedule.ids)) continue;
        // Different schedule providers may return disjoint IDs for the same library series.
        final identity = schedule.ids.fillFrom(libraryItemExternalIds(show));
        if (seen.any((ids) => identity.intersects(ids) && !contradicts(identity, ids))) continue;
        final episodes = cards.putIfAbsent((show.globalKey, key), () {
          final known = {
            for (final episode in libraryEpisodes[key] ?? const <MediaItem>[]) episode.globalKey: episode,
            for (final entry in _playedChanges.entries)
              if ((aliases[entry.key] ?? entry.key) == key) ...entry.value,
          };
          final watched = {
            for (final episode in known.values)
              if ((applyWatchState?.call(episode) ?? episode).isWatched) (episode.parentIndex, episode.index),
          };
          return _upcomingEpisodes(show, unique[key]!, schedule, watched: watched);
        });
        if (episodes.isEmpty) continue;
        seen.add(identity);
        final title = foldTitle(show.title ?? '');
        for (final card in episodes) {
          // Copies may have disjoint catalog IDs. Match the release day and season, never the title alone.
          final matches = releases.putIfAbsent((title, card.originallyAvailableAt, card.parentIndex), () => []);
          final match = matches.indexWhere((entry) {
            if (title.isEmpty || contradicts(identity, entry.ids)) return false;
            if (show.year != null && entry.year != null) return show.year == entry.year;
            return rows[entry.index].index == card.index;
          });
          if (match < 0) {
            matches.add((index: rows.length, ids: identity, year: show.year));
            rows.add(card);
            continue;
          }
          final (:index, :ids, :year) = matches[match];
          matches[match] = (index: index, ids: ids.fillFrom(identity), year: year ?? show.year);
          final first = rows[index];
          final combinedKeys = <String>{
            ...first.raw!['upcomingIdentityKeys'] as List<String>,
            ...card.raw!['upcomingIdentityKeys'] as List<String>,
          };
          final combined = <String, ScheduledEpisode>{};
          for (final copy in [first, card]) {
            final batch = copy.raw!['upcomingEpisodes'] as List<ScheduledEpisode>?;
            if (batch != null) {
              for (final episode in batch) {
                combined[episode.key] = episode;
              }
            } else {
              final episode = ScheduledEpisode(season: copy.parentIndex!, number: copy.index!,
                  released: DateTime.parse(copy.originallyAvailableAt!), title: copy.title);
              combined[episode.key] = episode;
            }
          }
          rows[index] = first.copyWith(
            title: combined.length > 1 ? null : first.title,
            raw: {
              ...first.raw!,
              'upcomingIdentityKeys': combinedKeys.toList(),
              if (combined.length > 1) 'upcomingEpisodes': List<ScheduledEpisode>.unmodifiable(combined.values),
            },
          );
        }
      }
      rows.sort((a, b) {
        final date = a.originallyAvailableAt!.compareTo(b.originallyAvailableAt!);
        return date == 0 ? a.globalKey.compareTo(b.globalKey) : date;
      });
      return List.unmodifiable(rows);
    }

    _loadingRows = orderedRows;

    var changed = Completer<void>();
    var collecting = remainingShows != null;
    void wakeWorkers() {
      changed.complete();
      changed = Completer<void>();
    }

    final subscription = earlyShows?.listen((items) {
      if (generation != _generation || !collecting) return;
      addShows(items);
      wakeWorkers();
    });
    final pending = remainingShows
        ?.then((items) {
          if (generation != _generation) return;
          addShows(items);
          // Speculative lookups must not change which library copy wins.
          preferred = [
            for (final item in items)
              if (aliases.containsKey(item.globalKey)) item,
            ...unique.values,
          ];
          if (schedules.isNotEmpty) onProgress?.call(orderedRows());
        })
        .whenComplete(() {
          collecting = false;
          wakeWorkers();
        });

    Future<void> worker() async {
      while (generation == _generation) {
        while (generation == _generation && next >= candidates.length && collecting) {
          await changed.future;
        }
        if (generation != _generation || next >= candidates.length) return;
        final show = candidates[next++];
        if (hidden(show)) continue;
        try {
          final cached = _cache[show.globalKey];
          final cacheValid = cached != null && _now().difference(cached.fetchedAt) < cacheLifetime;
          final result = cacheValid ? cached.result : await fetchSchedule(show).timeout(timeout);
          if (generation != _generation) return;
          if (result == null || hidden(show, result.ids)) continue;
          if (!cacheValid) {
            _cache[show.globalKey] = (result: result, fetchedAt: _now());
            if (_cache.length > 120) _cache.remove(_cache.keys.first);
          }
          final now = _now().toLocal();
          final today = DateTime(now.year, now.month, now.day);
          final upcoming = result.schedule.episodes.where((episode) => episode.airsOnOrAfter(today)).toList();
          if (upcoming.isEmpty) continue;
          if (readLibraryEpisodes != null) {
            libraryEpisodes[show.globalKey] = await readLibraryEpisodes(show, upcoming);
            if (generation != _generation) return;
          }
          schedules[show.globalKey] = result;
          onProgress?.call(orderedRows());
        } catch (_) {
          // An unavailable show must not block other scheduled shows.
        }
      }
    }

    final workers = pending != null ? parallelShows : candidates.length.clamp(0, parallelShows);
    try {
      await Future.wait([?pending, ...List.generate(workers, (_) => worker())]);
    } finally {
      unawaited(subscription?.cancel());
      if (generation == _generation) _loadingRows = null;
    }
    if (generation != _generation) return const [];
    _refreshRows = orderedRows;
    return orderedRows();
  }

  List<MediaItem> _upcomingEpisodes(
    MediaItem show,
    MediaItem checkedShow,
    UpcomingShowSchedule result, {
    required Set<(int?, int?)> watched,
  }) {
    final schedule = result.schedule;
    final ids = result.ids;
    final key = ids.imdb != null ? 'imdb:${ids.imdb}' : ids.tmdb != null ? 'tmdb:${ids.tmdb}' : 'item:${show.globalKey}';
    final identityKeys = {
      ...upcomingIdentityKeys(show, ids.fillFrom(libraryItemExternalIds(show))),
      if (checkedShow.globalKey != show.globalKey)
        ...upcomingIdentityKeys(checkedShow, libraryItemExternalIds(checkedShow)),
    }.toList(growable: false);
    final now = _now().toLocal();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final future = schedule.episodes
        .where((episode) => episode.airsOnOrAfter(today) && !watched.contains((episode.season, episode.number)))
        .toList()
      ..sort((a, b) {
        final date = a.released.compareTo(b.released);
        if (date != 0) return date;
        final season = a.season.compareTo(b.season);
        return season != 0 ? season : a.number.compareTo(b.number);
      });
    if (future.isEmpty) return const [];
    final firstDate = future.first.released.toLocal();
    final firstDay = DateTime(firstDate.year, firstDate.month, firstDate.day);
    // Keep tomorrow's episodes even when the show also has a release today.
    final lastDay = firstDay.isAfter(tomorrow) ? firstDay : tomorrow;
    final end = DateTime(lastDay.year, lastDay.month, lastDay.day + 1);
    final seenEpisodes = <String>{};
    final byDay = <DateTime, List<ScheduledEpisode>>{};
    for (final episode in future.takeWhile((episode) => episode.released.toLocal().isBefore(end))) {
      if (!seenEpisodes.add(episode.key)) continue;
      final date = episode.released.toLocal();
      byDay.putIfAbsent(DateTime(date.year, date.month, date.day), () => []).add(episode);
    }
    return [
      for (final entry in byDay.entries)
        if (entry.value.first case final episode)
          MediaItem(
            id: 'upcoming:${show.id}:${entry.key.toIso8601String().substring(0, 10)}',
            backend: show.backend,
            kind: MediaKind.episode,
            title: entry.value.length == 1 ? episode.title : null,
            parentId: show.id,
            serverId: show.serverId,
            serverName: show.serverName,
            libraryId: show.libraryId,
            libraryTitle: show.libraryTitle,
            thumbPath: show.thumbPath,
            raw: {
              'upcomingShow': show,
              'upcomingShowKey': key,
              'upcomingIdentityKeys': identityKeys,
              if (entry.value.length > 1) 'upcomingEpisodes': List<ScheduledEpisode>.unmodifiable(entry.value),
            },
          ).copyWith(
            parentIndex: episode.season,
            index: episode.number,
            grandparentTitle: show.displayTitle,
            grandparentThumbPath: show.thumbPath,
            grandparentArtPath: show.artPath,
            originallyAvailableAt: entry.key.toIso8601String(),
          ),
    ];
  }
}

/// Give each visible library a turn before taking another show from the same
/// library, while keeping the overall discovery pass bounded.
List<MediaItem> interleaveUpcomingLibraries(List<List<MediaItem>> libraries, {Map<String, int> recency = const {}}) {
  final result = <MediaItem>[];
  final seen = <String>{};
  final identities = _UpcomingIdentities();
  final groupRecency = <String, int>{};
  // Episode history can provide a series id before a show row supplies its catalog ids.
  final identified = {
    for (final items in libraries)
      for (final item in items)
        if (libraryItemExternalIds(item).hasAny || item.guid?.startsWith('plex://show/') == true) item.globalKey: item,
  };
  final length = libraries.fold(0, (length, items) => items.length > length ? items.length : length);
  for (var index = 0; index < length; index++) {
    for (final library in libraries) {
      if (index >= library.length) continue;
      final item = identified[library[index].globalKey] ?? library[index];
      final key = identities.claim(item).globalKey;
      if (seen.add(key)) result.add(item);
      final date = recency[item.globalKey] ?? 0;
      if (date > (groupRecency[key] ?? 0)) groupRecency[key] = date;
    }
  }
  if (groupRecency.isNotEmpty) {
    final order = {for (final (index, item) in result.indexed) item.globalKey: index};
    result.sort((a, b) {
      final byDate = (groupRecency[b.globalKey] ?? 0).compareTo(groupRecency[a.globalKey] ?? 0);
      return byDate != 0 ? byDate : order[a.globalKey]!.compareTo(order[b.globalKey]!);
    });
  }
  return List.unmodifiable(result);
}

/// Build candidate identities only from the chosen profile-scoped source.
/// In-progress episode rows refer to the series through grandparentId; never
/// infer a series identity from an unrelated library or a title match.
List<MediaItem> upcomingShowCandidates({
  required UpcomingEpisodesSource source,
  required Iterable<MediaItem> favorites,
  required Iterable<MediaItem> watched,
}) {
  if (source == UpcomingEpisodesSource.watchedFavorites) {
    final watchedShows = upcomingShowCandidates(
      source: UpcomingEpisodesSource.previouslyWatched,
      favorites: const [],
      watched: watched,
    );
    final watchedIdentities = _UpcomingIdentities();
    for (final item in watchedShows) {
      watchedIdentities.claim(item);
    }
    return upcomingShowCandidates(
      source: UpcomingEpisodesSource.favorites,
      favorites: favorites.where(
        (item) => upcomingHasWatchHistory(item) || (item.serverId != null && watchedIdentities.matches(item)),
      ),
      watched: const [],
    );
  }
  final input = switch (source) {
    UpcomingEpisodesSource.favorites => favorites,
    UpcomingEpisodesSource.previouslyWatched => watched,
    UpcomingEpisodesSource.both => [...favorites, ...watched],
    UpcomingEpisodesSource.watchedFavorites => throw StateError('Handled above'),
  };
  final result = <String, MediaItem>{};
  final identities = _UpcomingIdentities();
  for (final item in input) {
    MediaItem? show;
    if (item.kind == MediaKind.show) {
      show = item;
    } else if (source != UpcomingEpisodesSource.favorites &&
        item.kind == MediaKind.episode &&
        item.grandparentId != null &&
        item.grandparentId!.isNotEmpty &&
        item.serverId != null) {
      show = MediaItem(
        id: item.grandparentId!,
        backend: item.backend,
        kind: MediaKind.show,
        title: item.grandparentTitle,
        thumbPath: item.grandparentThumbPath,
        artPath: item.grandparentArtPath,
        serverId: item.serverId,
        serverName: item.serverName,
        libraryId: item.libraryId,
        libraryTitle: item.libraryTitle,
      );
    }
    if (show?.serverId == null) continue;
    final representative = identities.claim(show!);
    result.putIfAbsent(representative.globalKey, () => representative);
  }
  return List.unmodifiable(result.values);
}

bool upcomingHasWatchHistory(MediaItem item) =>
    (item.lastViewedAt ?? 0) > 0 ||
    (item.viewedLeafCount ?? 0) > 0 ||
    (item.viewCount ?? 0) > 0 ||
    item.hasActiveProgress;
