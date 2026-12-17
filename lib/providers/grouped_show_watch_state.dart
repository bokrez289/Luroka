import 'dart:async';

import 'package:flutter/foundation.dart';

import '../media/ids.dart';
import '../media/library_query.dart';
import '../media/media_item.dart';
import '../media/media_kind.dart';
import '../media/media_server_client.dart';
import '../media/show_watch_status.dart';
import '../media/title_copies.dart';
import '../services/kids_profile_service.dart';
import '../utils/global_key_utils.dart';
import '../utils/media_server_http_client.dart';
import '../utils/media_server_timeouts.dart';
import 'hidden_libraries_provider.dart';
import 'libraries_provider.dart';
import 'multi_server_provider.dart';
import 'watch_state_store.dart';

class _ShowWatchSnapshot {
  _ShowWatchSnapshot(this.copies, this.episodes, this.watermark)
    : keys = copies.map((item) => item.globalKey).toSet(),
      loadedAt = DateTime.now();

  final List<MediaItem> copies;
  final Set<String> keys;
  final List<List<MediaItem>>? episodes;
  final int watermark;
  final DateTime loadedAt;
  ShowWatchStatus? status;
  int watchRevision = -1;
}

/// One profile's shared background reads for grouped shows in Search and Favorites.
class GroupedShowWatchState extends ChangeNotifier {
  GroupedShowWatchState(this._servers, this._libraries, this._hidden, this._watchState) {
    _syncScope();
    _servers.addListener(_syncScope);
    _libraries.addListener(_syncScope);
    _hidden.addListener(_syncScope);
    _watchState.addListener(_watchChanged);
  }

  final MultiServerProvider _servers;
  final LibrariesProvider _libraries;
  final HiddenLibrariesProvider _hidden;
  final WatchStateStore _watchState;
  final _snapshots = <String, _ShowWatchSnapshot>{};
  final _loading = <String, AbortController>{};
  Map<String, String> _libraryServers = {};
  Set<String> _inventoryServers = {};
  Set<String> _hiddenKeys = {};
  Set<String> _hiddenServers = {};
  Set<String> _online = {};
  Map<String, (MediaServerClient?, String?)> _clients = {};
  bool _ready = false;
  Set<String>? _sourceSelection;
  bool _disposed = false;
  int _watchRevision = 0;

  void _syncScope() {
    final hidden = _hidden.hiddenLibraryKeys;
    final selection = _hidden.selectedSourceLibraries;
    final libraries = {
      for (final library in _libraries.libraries)
        if ((library.kind == MediaKind.show || library.defaultBrowseKinds.contains(MediaKind.show)) &&
            !hidden.contains(library.globalKey))
          library.globalKey: ?library.serverId,
    };
    final inventory = {for (final library in _libraries.sourceLibraries) ?library.serverId};
    final hiddenServers = {
      for (final key in hidden)
        if (parseGlobalKey(key) case final parsed?) parsed.serverId,
    };
    final online = _servers.onlineServerIds.toSet();
    final clients = {
      for (final id in _servers.expectedServerIds)
        id: switch (_servers.getClientForServer(ServerId(id))) {
          final client? => (client, client.cacheServerId),
          null => (null, null),
        },
    };
    if (mapEquals(libraries, _libraryServers) &&
        setEquals(inventory, _inventoryServers) &&
        setEquals(hidden, _hiddenKeys) &&
        setEquals(online, _online) &&
        mapEquals(clients, _clients) &&
        setEquals(selection, _sourceSelection) &&
        _ready == _hidden.isInitialized) {
      return;
    }
    _libraryServers = libraries;
    _inventoryServers = inventory;
    _hiddenKeys = hidden;
    _hiddenServers = hiddenServers;
    _online = online;
    _clients = clients;
    _sourceSelection = selection;
    _ready = _hidden.isInitialized;
    invalidate();
  }

  void _watchChanged() {
    _watchRevision++;
    notifyListeners();
  }

  void invalidate() {
    _snapshots.clear();
    for (final abort in _loading.values.toSet()) {
      abort.abort();
    }
    _loading.clear();
    if (!_disposed) notifyListeners();
  }

  bool _allows(MediaItem copy) =>
      copy.kind == MediaKind.show &&
      copy.serverId != null &&
      _clients.containsKey(copy.serverId) &&
      _hidden.allowsItem(copy) &&
      KidsProfileService.instance.allows(copy);

  Set<String> _uncoveredServers(List<MediaItem> copies) {
    if (KidsProfileService.instance.isActiveKids) return {};
    final coveredLibraries = copies.map((item) => item.libraryGlobalKey).toSet();
    final coveredServers = copies.map((item) => item.serverId).toSet();
    final uncovered = {
      for (final entry in _libraryServers.entries)
        if (!coveredLibraries.contains(entry.key)) entry.value,
    };
    if (_sourceSelection == null) {
      uncovered.addAll(_clients.keys.where((id) => !_inventoryServers.contains(id) && !coveredServers.contains(id)));
    }
    return uncovered;
  }

  _ShowWatchSnapshot? _snapshotFor(List<MediaItem> copies) {
    final now = DateTime.now();
    for (final copy in copies) {
      final snapshot = _snapshots[copy.globalKey];
      if (snapshot == null || now.difference(snapshot.loadedAt) >= const Duration(minutes: 2)) continue;
      if (copies.every((item) => snapshot.keys.contains(item.globalKey))) return snapshot;
    }
    return null;
  }

  ShowWatchStatus? statusFor(List<MediaItem> known) {
    final copies = known.where(_allows).toList();
    if (copies.isEmpty) return null;
    final snapshot = _snapshotFor(copies);
    if (snapshot != null) {
      if (snapshot.episodes == null) return const ShowWatchStatus();
      if (snapshot.copies.length == 1) return null;
      if (snapshot.watchRevision != _watchRevision) {
        snapshot.status = ShowWatchStatus.fromCopies(
          snapshot.episodes!,
          (episode) => _watchState.apply(episode, fetchedAtWatermark: snapshot.watermark),
        );
        snapshot.watchRevision = _watchRevision;
      }
      return snapshot.status;
    }
    return copies.length > 1 || _uncoveredServers(copies).isNotEmpty ? const ShowWatchStatus() : null;
  }

  List<MediaItem> withKnownCopies(List<MediaItem> known) {
    final copies = known.where(_allows).toList();
    final matched = _snapshotFor(copies)?.copies;
    if (matched == null) return known;
    final combined = {for (final item in known) item.globalKey: item};
    for (final item in matched.where(_allows)) {
      combined.putIfAbsent(item.globalKey, () => item);
    }
    return combined.values.toList();
  }

  /// Called lazily as tiles are built. Busy slots are retried by visible tiles
  /// after a completion, so an old query never leaves a queue behind it.
  void check(List<MediaItem> known) {
    if (!_ready || _disposed || _loading.values.toSet().length >= 2) return;
    final copies = known.where(_allows).toList();
    if (copies.isEmpty || copies.any((item) => _loading.containsKey(item.globalKey)) || _snapshotFor(copies) != null) {
      return;
    }
    final uncovered = _uncoveredServers(copies);
    if (copies.length < 2 && uncovered.isEmpty) return;
    final abort = AbortController();
    for (final copy in copies) {
      _loading[copy.globalKey] = abort;
    }
    unawaited(_load(copies, uncovered, abort));
  }

  Future<void> _load(List<MediaItem> known, Set<String> uncovered, AbortController abort) async {
    final copies = {for (final item in known) item.globalKey: item};
    final watermark = _watchState.observationWatermark;
    List<List<MediaItem>>? episodes;
    try {
      episodes = await (() async {
        if (uncovered.isNotEmpty) {
          final anchor = known.first;
          final guid = anchor.guid?.startsWith('plex://') == true ? anchor.guid : null;
          var ids = known.map(libraryItemExternalIds).reduce((a, b) => a.fillFrom(b));
          if (!ids.hasCatalogIds && guid == null) {
            final client = _clients[anchor.serverId]?.$1;
            if (client == null || !_online.contains(anchor.serverId)) return null;
            ids = await client.fetchExternalIds(anchor.id);
          }
          abort.throwIfAborted();
          if (!ids.hasCatalogIds && guid == null) return null;
          final result = await _servers.aggregationService.findByExternalIdsAcrossServers(
            ids,
            kind: MediaKind.show,
            titles: [if (anchor.displayTitle.isNotEmpty) anchor.displayTitle],
            year: anchor.year,
            plexGuid: guid,
            serverIds: uncovered,
          );
          abort.throwIfAborted();
          for (final match in result.items) {
            if (copies.containsKey(match.globalKey) || contradicts(ids, libraryItemExternalIds(match))) continue;
            var copy = match;
            if (copy.libraryId == null && (_sourceSelection != null || _hiddenServers.contains(copy.serverId))) {
              final client = _clients[copy.serverId]?.$1;
              if (client == null) return null;
              copy = await client.stampLibrary(copy);
              abort.throwIfAborted();
              if (copy.libraryId == null) return null;
            }
            if (_allows(copy)) copies[copy.globalKey] = copy;
          }
          if (!result.succeededServerIds.containsAll(uncovered)) return null;
        }
        if (copies.length == 1) return <List<MediaItem>>[];
        final all = <List<MediaItem>>[];
        for (final copy in copies.values) {
          final client = _clients[copy.serverId]?.$1;
          if (client == null || !_online.contains(copy.serverId)) return null;
          final leaves = await drainPages<MediaItem>(
            (start, size) async {
              final page = await client.fetchPlayableDescendantsPage(copy.id, start: start, size: size, abort: abort);
              if (page.items.isEmpty && start < page.totalCount) throw StateError('Incomplete episode list');
              return page;
            },
            pageSize: 100,
            abort: abort,
          );
          final rows = [
            for (final episode in leaves)
              if (episode.kind == MediaKind.episode) episode.copyWith(serverId: copy.serverId, grandparentId: copy.id),
          ];
          // A short result must not turn a watched subset into a series checkmark.
          if (rows.map((row) => row.id).toSet().length < (copy.leafWatchTotal ?? 0)) return null;
          all.add(rows);
        }
        return all;
      })().timeout(MediaServerTimeouts.libraryLookup);
    } catch (_) {
      // Partial responses are not proof that every available episode was watched.
    } finally {
      final current = !abort.isAborted && !_disposed;
      abort.abort();
      _loading.removeWhere((_, request) => identical(request, abort));
      if (current) {
        final snapshot = _ShowWatchSnapshot(copies.values.toList(), episodes, watermark);
        for (final key in copies.keys) {
          _snapshots[key] = snapshot;
          if (_snapshots.length > 96) _snapshots.remove(_snapshots.keys.first);
        }
        if (episodes != null) {
          _watchState.recordObservations(
            [
              for (final rows in episodes)
                for (final episode in rows) (item: episode, clientScope: _clients[episode.serverId]?.$2),
            ],
            watermark: watermark,
            epoch: _watchState.observationEpoch,
          );
        }
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _servers.removeListener(_syncScope);
    _libraries.removeListener(_syncScope);
    _hidden.removeListener(_syncScope);
    _watchState.removeListener(_watchChanged);
    invalidate();
    super.dispose();
  }
}
