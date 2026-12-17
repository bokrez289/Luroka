import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../media/ids.dart';
import '../media/media_item.dart';
import '../media/media_kind.dart';
import '../media/media_server_client.dart';
import '../models/catalog/catalog_item.dart';
import '../models/seerr/seerr_media.dart';
import '../models/seerr/seerr_request.dart';
import '../models/seerr/seerr_session.dart';
import '../profiles/active_profile_provider.dart';
import '../services/catalog/catalog_library_matcher.dart';
import '../services/catalog/seerr_catalog_source.dart';
import '../services/kids_profile_service.dart';
import '../services/seerr/seerr_client.dart';
import '../services/seerr/seerr_exceptions.dart';
import '../services/storage_service.dart';
import '../utils/app_logger.dart';
import 'hidden_libraries_provider.dart';
import 'multi_server_provider.dart';
import 'seerr_account_provider.dart';

enum RequestProgress { pending, processing, declined, failed, needsAttention, availableInSeerr, partiallyAvailable }

typedef RequestPlayback = ({MediaItem item, MediaItem libraryTitle, int? versionIndex, String? versionId});
typedef RequestSlot = ({int? season, int? episode});
typedef ReadyRequest = ({SeerrRequestEntry entry, int? season, int? episode, RequestPlayback target});

class SeerrRequestEntry {
  const SeerrRequestEntry(
    this.request,
    this.title,
    this.progress,
    this.playable, {
    this.seasons = const {},
    this.episodePlayback = const {},
    this.playableSeasons = const {},
    this.libraryMatches,
  });

  final SeerrRequest request;
  final CatalogItem title;
  final RequestProgress progress;
  final Map<int, RequestProgress> seasons;
  // Null season denotes a movie. A show is never marked ready just because
  // another season is present in the library.
  final Map<int?, RequestPlayback> playable;
  final Map<RequestSlot, RequestPlayback> episodePlayback;
  final Map<int, MediaItem> playableSeasons;
  final List<MediaItem>? libraryMatches;

  Map<int, List<int>> get requestedEpisodes => {
    for (final season in request.seasons ?? const <SeerrRequestSeason>[]) season.seasonNumber: ?season.episodeNumbers,
  };

  Iterable<MapEntry<RequestSlot, RequestPlayback>> get targets sync* {
    for (final row in playable.entries) {
      yield MapEntry((season: row.key, episode: null), row.value);
    }
    yield* episodePlayback.entries;
  }

  String key(int? season, [int? episode]) =>
      '${request.id}:${title.ids.tmdb}:${request.is4k == true}:${season ?? 'movie'}${episode == null ? '' : ':$episode'}';
  String get archiveKey => 'archived:${key(null)}';
}

class SeerrRequestsProvider extends ChangeNotifier with WidgetsBindingObserver {
  SeerrRequestsProvider(
    this.profileId,
    this._account,
    this._active,
    this._servers,
    this._hidden,
    this._matcher,
    this._storage,
  ) {
    _account.addListener(_scopeChanged);
    _active.addListener(_scopeChanged);
    _hidden.addListener(_librariesChanged);
    _servers.addListener(_librariesChanged);
    WidgetsBinding.instance.addObserver(this);
    _timer = Timer.periodic(const Duration(minutes: 5), (_) => unawaited(refresh()));
    _scopeChanged();
  }

  final String? profileId;
  final SeerrAccountProvider _account;
  final ActiveProfileProvider _active;
  final MultiServerProvider _servers;
  final HiddenLibrariesProvider _hidden;
  final CatalogLibraryMatcher _matcher;
  final StorageService _storage;
  late final Timer _timer;
  SeerrClient? _client;
  SeerrCatalogSource? _source;
  List<SeerrRequestEntry> _entries = const [];
  Set<String> _marks = {};
  Set<String> _online = {};
  Set<String>? _selected;
  Set<String> _hiddenKeys = {};
  int _generation = 0;
  bool _disposed = false;
  bool _retry = false;
  bool _pendingScheduled = false;
  bool loading = false;
  Object? loadError;
  bool get failed => loadError != null;
  bool updating = false;

  SeerrClient? get _activeClient {
    final id = profileId;
    if (_disposed ||
        id == null ||
        _active.activeId != id ||
        _active.isBinding ||
        KidsProfileService.instance.isKids(id)) {
      return null;
    }
    return _account.catalogClientForProfile(id);
  }

  bool get connected => _client != null && identical(_client, _activeClient);

  bool get _foreground => WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
  Object? get connection => connected ? _client : null;
  List<SeerrRequestEntry> get entries => connected ? _entries : const [];

  Iterable<SeerrRequestEntry> requestsFor(MediaKind kind, int? tmdbId) => tmdbId == null
      ? const []
      : entries.where((entry) => entry.title.kind == kind && entry.title.ids.tmdb == tmdbId);

  RequestProgress? searchProgressFor(MediaKind kind, int? tmdbId) {
    final states = {
      for (final entry in requestsFor(kind, tmdbId))
        if (entry.seasons.isEmpty ||
            entry.progress == RequestProgress.declined ||
            entry.progress == RequestProgress.failed)
          entry.progress
        else
          ...entry.seasons.values,
    };
    // Surface unfinished requests before ready ones when seasons or qualities differ.
    return const [
      RequestProgress.pending,
      RequestProgress.processing,
      RequestProgress.partiallyAvailable,
      RequestProgress.availableInSeerr,
      RequestProgress.needsAttention,
      RequestProgress.failed,
      RequestProgress.declined,
    ].where(states.contains).firstOrNull;
  }

  bool allows(SeerrRequestEntry entry, SeerrRequestAction action) =>
      connected &&
      !failed &&
      _entries.contains(entry) &&
      _client!.canManageOwnRequest(entry.request, action, tv: entry.title.kind == MediaKind.show);

  Uri? webPage(SeerrRequestEntry? entry) {
    final client = _activeClient;
    if (!connected || client == null) return null;
    final base = Uri.tryParse(client.session.baseUrl);
    if (base == null ||
        !const {'http', 'https'}.contains(base.scheme) ||
        base.host.isEmpty ||
        base.userInfo.isNotEmpty ||
        base.hasQuery ||
        base.hasFragment) {
      return null;
    }
    final tmdb = entry?.title.ids.tmdb;
    final path = tmdb == null ? 'requests' : '${entry!.title.kind == MediaKind.show ? 'tv' : 'movie'}/$tmdb';
    return Uri.parse('${base.toString().replaceFirst(RegExp(r'/+$'), '')}/$path');
  }

  Future<Set<int>> editableSeasons(SeerrRequestEntry entry) async {
    final client = _client;
    final id = entry.title.ids.tmdb;
    if (client == null || id == null || !allows(entry, SeerrRequestAction.editSeasons)) return {};
    final details = await client.getTv(id);
    if (!connected || !identical(client, _client) || details.id != id) return {};
    final fourK = entry.request.is4k == true;
    final current = entry.seasons.keys.toSet();
    final taken = {
      for (final request in details.mediaInfo?.requests ?? const <SeerrRequest>[])
        if (request.id != entry.request.id &&
            (request.is4k == true) == fourK &&
            request.status != SeerrRequestStatus.declined &&
            request.status != SeerrRequestStatus.completed)
          for (final season in request.seasons ?? const <SeerrRequestSeason>[]) season.seasonNumber,
      for (final season in details.mediaInfo?.seasons ?? const <SeerrSeasonInfo>[])
        if (switch (fourK ? season.status4k(client.session.product) : season.status(client.session.product)) {
          SeerrMediaStatus.unknown || SeerrMediaStatus.deleted => false,
          _ => true,
        })
          season.seasonNumber,
    };
    return {
      ...current,
      for (final season in details.seasons ?? [])
        if (season.seasonNumber > 0 && !taken.contains(season.seasonNumber)) season.seasonNumber,
    };
  }

  Future<void> manage(SeerrRequestEntry entry, SeerrRequestAction action, {List<int> seasons = const []}) async {
    final client = _client;
    if (client == null || !connected) return;
    if (loading || updating || !allows(entry, action)) {
      throw const SeerrApiException('Request changed', statusCode: 409);
    }
    bool current() => connected && identical(client, _client);
    updating = true;
    notifyListeners();
    try {
      await client.manageOwnRequest(entry.request, action, seasons: seasons, isCurrent: current);
      if (current() && action == SeerrRequestAction.cancel) {
        _entries = _entries.where((row) => row.request.id != entry.request.id).toList(growable: false);
      }
    } finally {
      if (current()) {
        updating = false;
        // Even a timed-out write may have reached Seerr. Read, never replay.
        unawaited(refresh());
      }
    }
  }

  bool canPlay(RequestPlayback target) =>
      connected && _servers.onlineServerIds.contains(target.item.serverId) && _hidden.allowsItem(target.libraryTitle);

  MediaItem? singleLibraryTitle(SeerrRequestEntry entry) {
    if (!connected || !_entries.contains(entry) || entry.libraryMatches == null) return null;
    final libraries = entry.libraryMatches!.where(_hidden.allowsItem).map((item) => item.libraryGlobalKey).toSet();
    if (libraries.length != 1 || libraries.single == null) return null;
    return entry.targets.map((row) => row.value).where(canPlay).firstOrNull?.libraryTitle;
  }

  bool isArchived(SeerrRequestEntry entry) => _marks.contains(entry.archiveKey);

  bool canArchive(SeerrRequestEntry entry) {
    if (entry.progress == RequestProgress.declined || entry.progress == RequestProgress.failed) return true;
    if (entry.seasons.isEmpty) return entry.playable.containsKey(null);
    final requestedEpisodes = entry.requestedEpisodes;
    return entry.seasons.keys.every((season) {
      final episodes = requestedEpisodes[season];
      return episodes == null
          ? entry.playable.containsKey(season)
          : episodes.isNotEmpty &&
                episodes.every((episode) => entry.episodePlayback.containsKey((season: season, episode: episode)));
    });
  }

  bool isReadyCleared(SeerrRequestEntry entry, int? season, [int? episode]) =>
      _marks.contains('cleared:${entry.key(season, episode)}');

  Future<void> setReadyCleared(ReadyRequest row, {required bool cleared}) async {
    final key = row.entry.key(row.season, row.episode);
    final stillPlayable = entries.any(
      (entry) =>
          entry.key(row.season, row.episode) == key &&
          !isArchived(entry) &&
          entry.targets.any((slot) => slot.key == (season: row.season, episode: row.episode) && canPlay(slot.value)),
    );
    if (!stillPlayable) return;
    final marks = {'cleared:$key'};
    await _saveMarks(cleared ? marks : {}, remove: cleared ? {} : marks);
  }

  Future<void> setArchived(SeerrRequestEntry entry, bool archived) async {
    if (!_entries.contains(entry) || (archived && !canArchive(entry))) return;
    final keys = {entry.archiveKey};
    await _saveMarks(archived ? keys : {}, remove: archived ? {} : keys);
  }

  Future<void> archiveCompleted() => _saveMarks({
    for (final entry in entries)
      if (canArchive(entry)) entry.archiveKey,
  });

  Future<void> clearReady({bool restore = false}) async {
    final keys = {
      for (final entry in entries.where((entry) => !isArchived(entry)))
        for (final row in entry.targets)
          if (restore || canPlay(row.value)) 'cleared:${entry.key(row.key.season, row.key.episode)}',
    };
    await _saveMarks(restore ? {} : keys, remove: restore ? keys : {});
  }

  Iterable<ReadyRequest> get ready sync* {
    for (final entry in entries) {
      if (isArchived(entry)) continue;
      for (final row in entry.targets) {
        final (:season, :episode) = row.key;
        if (!isReadyCleared(entry, season, episode) && canPlay(row.value)) {
          yield (entry: entry, season: season, episode: episode, target: row.value);
        }
      }
    }
  }

  Iterable<ReadyRequest> get unopened =>
      ready.where((row) => !_marks.contains('opened:${row.entry.key(row.season, row.episode)}'));
  int get unopenedCount => unopened.length;
  List<ReadyRequest> get notices =>
      ready.where((row) => !_marks.contains('notified:${row.entry.key(row.season, row.episode)}')).toList();

  Future<void> markReady({required bool opened, required Iterable<String> keys}) async {
    final marks = {
      for (final key in keys) 'notified:$key',
      if (opened)
        for (final key in keys) 'opened:$key',
    };
    await _saveMarks(marks);
  }

  Future<void> _saveMarks(Set<String> marks, {Set<String> remove = const {}}) async {
    final client = _client;
    final id = profileId;
    if (!connected || client == null || id == null) return;
    if (_marks.containsAll(marks) && !_marks.any(remove.contains)) return;
    bool current() => connected && identical(client, _client);
    _marks
      ..addAll(marks)
      ..removeAll(remove);
    notifyListeners();
    try {
      await _storage.addSeerrRequestMarks(id, _accountKey(client), marks, remove: remove, isCurrent: current);
    } catch (error) {
      appLogger.d('Could not save Seerr request acknowledgements', error: error);
    }
  }

  String _accountKey(SeerrClient client) =>
      sha256.convert(utf8.encode('${client.session.baseUrl}\n${client.session.userId}')).toString();

  void _scopeChanged() {
    final client = _activeClient;
    if (identical(client, _client)) return;
    _generation++;
    _client = client;
    _source = client == null ? null : SeerrCatalogSource(client);
    _entries = const [];
    _marks = client == null ? {} : _storage.getSeerrRequestMarks(profileId!, _accountKey(client));
    loading = updating = _retry = false;
    loadError = null;
    _schedule();
  }

  void _librariesChanged() {
    final online = _servers.onlineServerIds.toSet();
    final selected = _hidden.selectedSourceLibraries;
    final hidden = _hidden.hiddenLibraryKeys;
    if (setEquals(online, _online) && setEquals(selected, _selected) && setEquals(hidden, _hiddenKeys)) return;
    _online = online;
    _selected = selected?.toSet();
    _hiddenKeys = hidden.toSet();
    if (connected) _schedule();
  }

  void _schedule() {
    if (_pendingScheduled || _disposed) return;
    _pendingScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _pendingScheduled = false;
      if (_disposed) return;
      notifyListeners();
      unawaited(refresh());
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _schedule();
  }

  Future<void> refresh() async {
    final client = _client;
    final source = _source;
    if (!connected || !_foreground || updating || client == null || source == null) return;
    if (loading) {
      _retry = true;
      return;
    }
    final generation = _generation;
    bool current() => connected && _foreground && generation == _generation;
    loading = true;
    loadError = null;
    notifyListeners();
    try {
      await _hidden.ensureInitialized();
      const limit = 25;
      final entries = <int, SeerrRequestEntry>{};
      var offset = 0;
      final initial = _entries.isEmpty;
      while (current()) {
        final page = await client.getMyRequests(offset: offset, limit: limit);
        for (var start = 0; start < page.items.length && current(); start += 4) {
          final batch = await Future.wait(
            page.items.skip(start).take(4).map((row) => _resolve(source, client, row.request, row.tv, current)),
          );
          if (!current()) return;
          for (final entry in batch.nonNulls) {
            entries[entry.request.id] = entry;
          }
        }
        if (initial && current() && entries.isNotEmpty) {
          _entries = entries.values.toList(growable: false);
          notifyListeners();
        }
        offset += page.received;
        if (page.received == 0 || (page.total != null ? offset >= page.total! : page.received < limit)) break;
      }
      if (current()) _entries = entries.values.toList(growable: false);
    } catch (error) {
      if (current()) {
        loadError = error;
        appLogger.d('Seerr requests could not be refreshed', error: error);
      }
    } finally {
      if (!_disposed && generation == _generation) {
        loading = false;
        notifyListeners();
        if (_retry) {
          _retry = false;
          _schedule();
        }
      }
    }
  }

  Future<SeerrRequestEntry?> _resolve(
    SeerrCatalogSource source,
    SeerrClient client,
    SeerrRequest request,
    bool tv,
    bool Function() current,
  ) async {
    final tmdb = request.media?.tmdbId;
    if (tmdb == null || tmdb <= 0 || !current()) return null;
    final kind = tv ? MediaKind.show : MediaKind.movie;
    final fourK = request.is4k == true;
    final previous = _entries.where((entry) => entry.request.id == request.id).firstOrNull;
    var title = previous?.title;
    var media = request.media;
    final status = mediaStatus(media, client.session.product, fourK);
    final checkSeasons = tv && (status == SeerrMediaStatus.available || status == SeerrMediaStatus.partiallyAvailable);
    if (title == null || checkSeasons) {
      try {
        final details = await source.requestTitle(kind, tmdb);
        if (details.item.ids.tmdb == tmdb) {
          if (details.item.title.trim().isNotEmpty) title = details.item;
          media = details.media ?? media;
        }
      } catch (error) {
        if (current()) appLogger.d('Seerr request title lookup failed', error: error);
      }
    }
    if (!current()) return null;
    title ??= CatalogItem(
      source: CatalogSourceId.seerr,
      kind: kind,
      title: '',
      ids: CatalogItemIds(tmdb: tmdb),
    );
    final available = mediaStatus(media, client.session.product, fourK);
    final seasonInfo = {for (final row in media?.seasons ?? const <SeerrSeasonInfo>[]) row.seasonNumber: row};
    final progressBySeason = <int, RequestProgress>{};
    final exact = <int, Set<int>>{};
    final exactSeasons = <int>{};
    for (final season in request.seasons ?? const <SeerrRequestSeason>[]) {
      final info = seasonInfo[season.seasonNumber];
      final status = fourK ? info?.status4k(client.session.product) : info?.status(client.session.product);
      final requestStatus = season.status ?? request.status;
      final availability = status ?? (available == SeerrMediaStatus.available ? available : null);
      if (season.episodeNumbers case final episodes?) {
        exactSeasons.add(season.seasonNumber);
        progressBySeason[season.seasonNumber] = _progress(
          requestStatus,
          availability == SeerrMediaStatus.partiallyAvailable ? null : availability,
        );
        if ((requestStatus == SeerrRequestStatus.approved || requestStatus == SeerrRequestStatus.completed) &&
            request.status != SeerrRequestStatus.declined &&
            request.status != SeerrRequestStatus.failed) {
          exact[season.seasonNumber] = episodes.where((number) => number > 0).toSet();
        }
      } else {
        progressBySeason[season.seasonNumber] = _progress(requestStatus, availability);
      }
    }
    final progress = _progress(request.status, tv && !progressBySeason.values.any(_canVerify) ? null : available);
    final missing = <RequestSlot>{
      if (!tv && _canVerify(progress)) (season: null, episode: null),
      for (final MapEntry(key: season, value: status) in progressBySeason.entries)
        if (_canVerify(status) && !exactSeasons.contains(season)) (season: season, episode: null),
      for (final row in exact.entries)
        for (final episode in row.value) (season: row.key, episode: episode),
    };
    final playable = <int?, RequestPlayback>{};
    final episodePlayback = <RequestSlot, RequestPlayback>{};
    final playableSeasons = <int, MediaItem>{};
    List<MediaItem>? libraryMatches;
    if (missing.isNotEmpty && _servers.onlineServerIds.isNotEmpty) {
      try {
        _matcher.invalidateTitle(title);
        final matches = await _matcher.match(title).timeout(const Duration(seconds: 15));
        if (matches.failedServerIds.isEmpty &&
            matches.cancelledServerIds.isEmpty &&
            matches.unqueriedServerIds.isEmpty) {
          libraryMatches = matches.items;
        }
        for (final copy in matches.items) {
          if (!current() || missing.isEmpty) break;
          final id = copy.serverId;
          if (id == null || !_servers.onlineServerIds.contains(id) || !_hidden.allowsItem(copy)) continue;
          final server = _servers.getClientForServer(ServerId(id));
          if (server == null || server.isOfflineMode) continue;
          try {
            if (!tv) {
              final item = await server.fetchItem(copy.id);
              final target = item == null ? null : _playback(item, copy, fourK);
              if (target != null) {
                playable[null] = target;
                break;
              }
              continue;
            }
            final children = await server.fetchChildren(copy.id);
            for (final season in children.where(
              (item) => item.kind == MediaKind.season && missing.any((slot) => slot.season == item.index),
            )) {
              if (!current()) break;
              final wanted = missing.where((slot) => slot.season == season.index).map((slot) => slot.episode).toSet();
              final found = await _seasonPlayback(server, copy, season.id, wanted, fourK, current);
              for (final row in found.entries) {
                final slot = (season: season.index, episode: row.key);
                missing.remove(slot);
                if (row.key == null) {
                  playable[season.index] = row.value;
                  playableSeasons[season.index!] = season.copyWith(
                    serverId: copy.serverId,
                    serverName: copy.serverName,
                    libraryId: copy.libraryId,
                  );
                } else {
                  episodePlayback[slot] = row.value;
                }
              }
            }
          } catch (error) {
            if (current()) appLogger.d('Could not verify a library copy of a Seerr request', error: error);
          }
        }
      } catch (error) {
        if (current()) appLogger.d('Could not verify local Seerr request availability', error: error);
      }
    }
    return SeerrRequestEntry(
      request,
      title,
      progress,
      playable,
      seasons: progressBySeason,
      episodePlayback: episodePlayback,
      playableSeasons: playableSeasons,
      libraryMatches: libraryMatches,
    );
  }

  static bool _canVerify(RequestProgress status) =>
      status == RequestProgress.availableInSeerr || status == RequestProgress.partiallyAvailable;

  static RequestProgress _progress(SeerrRequestStatus request, SeerrMediaStatus? media) => switch (request) {
    SeerrRequestStatus.declined => RequestProgress.declined,
    SeerrRequestStatus.failed => RequestProgress.failed,
    _ when media == SeerrMediaStatus.available => RequestProgress.availableInSeerr,
    _ when media == SeerrMediaStatus.partiallyAvailable => RequestProgress.partiallyAvailable,
    SeerrRequestStatus.pending => RequestProgress.pending,
    _ when media == SeerrMediaStatus.deleted || media == SeerrMediaStatus.blocklisted => RequestProgress.needsAttention,
    _ => RequestProgress.processing,
  };

  Future<Map<int?, RequestPlayback>> _seasonPlayback(
    MediaServerClient server,
    MediaItem show,
    String seasonId,
    Set<int?> wanted,
    bool fourK,
    bool Function() current,
  ) async {
    var offset = 0;
    final targets = <int?, RequestPlayback>{};
    final wholeSeason = wanted.contains(null);
    const size = 25;
    while (current() && targets.length < wanted.length) {
      final page = await server.fetchPlayableDescendantsPage(seasonId, start: offset, size: size);
      for (final episode in page.items.where((item) => item.kind == MediaKind.episode)) {
        if (!current()) return targets;
        final number = wholeSeason ? null : episode.index;
        if (!wanted.contains(number) || targets.containsKey(number)) continue;
        final item = fourK && episode.mediaVersions == null ? await server.fetchItem(episode.id) : episode;
        final target = item == null ? null : _playback(item, show, fourK);
        if (target != null) {
          targets[number] = target;
          if (targets.length == wanted.length) return targets;
        }
      }
      offset += page.items.length;
      if (page.items.isEmpty || offset >= page.totalCount) break;
    }
    return targets;
  }

  static SeerrMediaStatus? mediaStatus(SeerrMediaInfo? info, SeerrProduct product, bool fourK) =>
      fourK ? info?.status4k(product) : info?.status(product);

  RequestPlayback? _playback(MediaItem item, MediaItem root, bool fourK) {
    final versions = item.mediaVersions;
    final index = versions?.indexWhere(
      (version) =>
          version.isPlayable && (!fourK || (version.width ?? 0) >= 3800 || (version.resolutionHeight ?? 0) >= 2160),
    );
    if (index == -1 || (fourK && index == null)) return null;
    return (
      item: item.copyWith(serverId: root.serverId, serverName: root.serverName, libraryId: root.libraryId),
      libraryTitle: root,
      versionIndex: index,
      versionId: index == null ? null : versions![index].id,
    );
  }

  @override
  void dispose() {
    _disposed = true;
    _timer.cancel();
    _account.removeListener(_scopeChanged);
    _active.removeListener(_scopeChanged);
    _servers.removeListener(_librariesChanged);
    _hidden.removeListener(_librariesChanged);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
