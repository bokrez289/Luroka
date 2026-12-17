import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../i18n/strings.g.dart';
import '../media/ids.dart';
import '../media/media_item.dart';
import '../media/media_kind.dart';
import '../models/catalog/catalog_item.dart';
import '../profiles/active_profile_provider.dart';
import '../providers/seerr_requests_provider.dart' show RequestPlayback;
import '../providers/hidden_libraries_provider.dart';
import '../providers/multi_server_provider.dart';
import '../utils/catalog_navigation_helper.dart';
import '../screens/favorites_screen.dart';
import '../screens/video_player_screen.dart';
import '../services/catalog/catalog_library_matcher.dart';
import '../services/catalog/favorite_availability_state.dart';
import '../services/kids_profile_service.dart';
import '../services/ready_to_watch_notifications.dart';
import '../services/storage_service.dart';
import '../utils/app_logger.dart';
import '../utils/platform_detector.dart';

typedef FavoriteReadyNotice = ({
  CatalogItem title,
  FavoriteAvailabilityState state,
  List<MediaItem> copies,
  bool complete,
  RequestPlayback? playback,
});

class TvFavoriteReadyNotices extends ValueNotifier<List<FavoriteReadyNotice>> {
  TvFavoriteReadyNotices() : super(const []);

  Future<void> Function(List<FavoriteReadyNotice>)? _acknowledge;

  Future<void> markOpened(List<FavoriteReadyNotice> rows) async => _acknowledge?.call(rows);
}

/// Checks only while this profile is active and the app is in the foreground.
class FavoriteAvailabilityMonitor extends StatefulWidget {
  const FavoriteAvailabilityMonitor({super.key, required this.profileId, required this.navigatorKey});

  final String? profileId;
  final GlobalKey<NavigatorState> navigatorKey;

  @override
  State<FavoriteAvailabilityMonitor> createState() => _FavoriteAvailabilityMonitorState();
}

class _FavoriteAvailabilityMonitorState extends State<FavoriteAvailabilityMonitor> with WidgetsBindingObserver {
  late final StorageService _storage;
  late final CatalogLibraryMatcher _matcher;
  late final MultiServerProvider _servers;
  late final HiddenLibrariesProvider _hidden;
  late final ActiveProfileProvider _active;
  TvFavoriteReadyNotices? _tvNotices;
  Listenable? _notificationPreference;
  Timer? _timer;
  bool _checking = false;
  bool _acknowledging = false;
  bool _again = false;
  bool _dialogOpen = false;
  bool _initialized = false;
  int _generation = 0;
  Set<String> _onlineServers = {};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    _storage = context.read<StorageService>();
    _matcher = context.read<CatalogLibraryMatcher>();
    _servers = context.read<MultiServerProvider>();
    _hidden = context.read<HiddenLibrariesProvider>();
    _active = context.read<ActiveProfileProvider>();
    if (PlatformDetector.isTV()) {
      _tvNotices = context.read<TvFavoriteReadyNotices?>();
      _tvNotices?._acknowledge = _acknowledgeTv;
    } else if (ReadyToWatchNotifications.supported) {
      _notificationPreference = ReadyToWatchNotifications.preference..addListener(_schedule);
    }
    _storage.catalogFavoritesChanges.addListener(_changed);
    _storage.availabilityRefresh.addListener(_schedule);
    _hidden.addListener(_changed);
    _active.addListener(_changed);
    _onlineServers = _servers.onlineServerIds.toSet();
    _servers.addListener(_serversChanged);
    WidgetsBinding.instance.addObserver(this);
    VideoPlayerScreenState.playbackActive.addListener(_playbackChanged);
    _timer = Timer.periodic(const Duration(minutes: 5), (_) => _schedule());
    WidgetsBinding.instance.addPostFrameCallback((_) => _schedule());
  }

  void _playbackChanged() {
    if (VideoPlayerScreenState.playbackActive.value) {
      _generation++;
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) => _schedule());
      WidgetsBinding.instance.ensureVisualUpdate();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _schedule();
    } else {
      _generation++;
    }
  }

  void _changed() {
    _generation++;
    _schedule();
  }

  void _serversChanged() {
    final online = _servers.onlineServerIds.toSet();
    if (setEquals(online, _onlineServers)) return;
    _onlineServers = online;
    _changed();
  }

  bool get _eligible {
    final profile = widget.profileId;
    return mounted &&
        profile != null &&
        _active.activeId == profile &&
        !_active.isBinding &&
        !KidsProfileService.instance.isKids(profile) &&
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed &&
        VideoPlayerScreenState.activeGlobalKey == null &&
        _servers.onlineServerIds.isNotEmpty;
  }

  void _schedule() {
    if (!_eligible) return;
    if (_checking || _dialogOpen || _acknowledging) {
      _again = true;
      return;
    }
    unawaited(_check());
  }

  Future<void> _check() async {
    final profile = widget.profileId;
    if (profile == null || !_eligible || _checking) return;
    final generation = _generation;
    bool current() => _eligible && generation == _generation;
    _checking = true;
    try {
      await _hidden.ensureInitialized();
      if (!current()) return;
      final favorites = _storage.getCatalogFavorites(profile);
      final watches = _storage
          .availabilityWatches(profile)
          .where((watch) => !favorites.any((item) => StorageService.sameCatalogFavorite(item, watch)))
          .toList();
      final states = _storage.getFavoriteAvailability(profile);
      final tracked = [...favorites, ...watches];
      final favoriteKeys = {for (final favorite in tracked) favorite.identityKey};
      states.removeWhere((key, _) => !favoriteKeys.contains(key));
      final availableKeys = <String>{};
      final tvRows = <FavoriteReadyNotice>[];
      for (final favorite in tracked) {
        if (!current()) return;
        try {
          final key = favorite.identityKey;
          _matcher.invalidateTitle(favorite);
          final result = await _matcher.match(favorite).timeout(const Duration(seconds: 15));
          if (!current()) return;
          final complete =
              result.failedServerIds.isEmpty &&
              result.cancelledServerIds.isEmpty &&
              result.unqueriedServerIds.isEmpty &&
              result.succeededServerIds.isNotEmpty;
          final copies = result.items
              .where((item) => _servers.onlineServerIds.contains(item.serverId) && _hidden.allowsItem(item))
              .toList();
          if (copies.isNotEmpty) availableKeys.add(key);
          Set<String>? episodes;
          if (favorite.kind == MediaKind.show && copies.isNotEmpty && complete && !watches.contains(favorite)) {
            episodes = await _episodeKeys(copies);
            if (!current()) return;
          }
          final observation = observeFavoriteAvailability(
            previous: states[key] ?? const FavoriteAvailabilityState(),
            found: copies.isNotEmpty,
            lookupComplete: complete,
            completeEpisodes: episodes,
          );
          states[key] = observation.state;
          final state = observation.state;
          if (_tvNotices != null && copies.isNotEmpty && (state.pendingAvailable || state.pendingEpisodes > 0)) {
            // An episode-count alert does not retain the episode IDs to start.
            final playback = state.pendingAvailable ? await _verifiedPlayback(copies, current) : null;
            if (!current()) return;
            tvRows.add((title: favorite, state: state, copies: copies, complete: complete, playback: playback));
          }
        } catch (error) {
          appLogger.d('Favorite availability lookup failed', error: error);
        }
      }
      if (!current()) return;
      await _storage.saveFavoriteAvailability(profile, states, isCurrent: current);
      if (!current()) return;
      if (PlatformDetector.isTV()) {
        _tvNotices?.value = tvRows;
      } else {
        for (final watch in watches) {
          if (!current()) return;
          await _showPending([watch], states, availableKeys, current);
        }
        if (!current()) return;
        if (ReadyToWatchNotifications.supported) {
          await _notifyPhone(profile, favorites, states, availableKeys, current);
        } else {
          await _showPending(favorites, states, availableKeys, current);
        }
      }
    } catch (error, stack) {
      appLogger.w('Favorite availability check failed', error: error, stackTrace: stack);
    } finally {
      _checking = false;
      if (_again) {
        _again = false;
        if (mounted) WidgetsBinding.instance.addPostFrameCallback((_) => _schedule());
      }
    }
  }

  Future<void> _notifyPhone(
    String profile,
    List<CatalogItem> favorites,
    Map<String, FavoriteAvailabilityState> states,
    Set<String> availableKeys,
    bool Function() current,
  ) async {
    if (!ReadyToWatchNotifications.enabled) return;
    final pending = favorites.where((favorite) {
      final state = states[favorite.identityKey];
      return availableKeys.contains(favorite.identityKey) &&
          state != null &&
          (state.pendingAvailable || state.pendingEpisodes > 0);
    }).toList();
    if (pending.isEmpty) return;
    final single = pending.length == 1 ? pending.single : null;
    final state = single == null ? null : states[single.identityKey]!;
    final body = state == null
        ? t.seerr.newReadyRequests(count: pending.length)
        : '${single!.title}\n${state.pendingAvailable ? t.favoriteAvailability.available : t.favoriteAvailability.newEpisodes(count: state.pendingEpisodes)}';
    final sent = await ReadyToWatchNotifications.show(
      profileId: profile,
      title: t.seerr.readyToWatch,
      body: body,
      destination: ReadyNotificationDestination.favorites,
      favoriteKey: single?.identityKey,
    );
    if (!sent || !current()) return;
    for (final favorite in pending) {
      final key = favorite.identityKey;
      states[key] = states[key]!.acknowledge(states[key]!.revision);
    }
    await _storage.saveFavoriteAvailability(profile, states, isCurrent: current);
  }

  Future<RequestPlayback?> _verifiedPlayback(List<MediaItem> copies, bool Function() current) async {
    for (final copy in copies) {
      if (!current()) return null;
      final client = _servers.getClientForServer(ServerId(copy.serverId!));
      if (client == null || client.isOfflineMode) continue;
      try {
        final item = copy.kind == MediaKind.show
            ? (await client
                      .fetchPlayableDescendantsPage(copy.id, start: 0, size: 25)
                      .timeout(const Duration(seconds: 5)))
                  .items
                  .where(
                    (item) =>
                        item.kind == MediaKind.episode &&
                        item.mediaVersions?.any((version) => version.isPlayable) == true,
                  )
                  .firstOrNull
            : await client.fetchItem(copy.id).timeout(const Duration(seconds: 5));
        if (item == null) continue;
        final versions = item.mediaVersions;
        final index = versions?.indexWhere((version) => version.isPlayable) ?? -1;
        if (index < 0) continue;
        return (
          item: item.copyWith(serverId: copy.serverId, serverName: copy.serverName, libraryId: copy.libraryId),
          libraryTitle: copy,
          versionIndex: index,
          versionId: versions![index].id,
        );
      } catch (error) {
        appLogger.d('Could not verify favorite playback', error: error);
      }
    }
    return null;
  }

  Future<void> _acknowledgeTv(List<FavoriteReadyNotice> rows) async {
    final notices = _tvNotices;
    if (!_eligible || notices == null || _acknowledging || rows.isEmpty) return;
    _acknowledging = true;
    final generation = ++_generation;
    final profile = widget.profileId!;
    bool current() => _eligible && generation == _generation;
    try {
      final revisions = {for (final row in rows) row.title.identityKey: row.state.revision};
      final states = _storage.getFavoriteAvailability(profile);
      for (final entry in revisions.entries) {
        if (states[entry.key] case final state?) states[entry.key] = state.acknowledge(entry.value);
      }
      await _storage.saveFavoriteAvailability(profile, states, isCurrent: current);
      if (current()) {
        notices.value = [
          for (final row in notices.value)
            if (revisions[row.title.identityKey] != row.state.revision) row,
        ];
      }
    } catch (error) {
      appLogger.d('Could not acknowledge favorite availability', error: error);
    } finally {
      _acknowledging = false;
      if (_again || generation != _generation) {
        _again = false;
        _schedule();
      }
    }
  }

  Future<Set<String>?> _episodeKeys(List<MediaItem> copies) async {
    final keys = <String>{};
    try {
      for (final show in copies) {
        if (show.serverId == null) return null;
        final client = _servers.getClientForServer(ServerId(show.serverId!));
        if (client == null) return null;
        final episodes = await client.fetchPlayableDescendants(show.id).timeout(const Duration(seconds: 15));
        for (final episode in episodes) {
          if (episode.kind != MediaKind.episode) continue;
          final season = episode.parentIndex;
          final number = episode.index;
          if (season == null || number == null) return null;
          keys.add('$season:$number');
        }
      }
      return keys;
    } catch (_) {
      return null;
    }
  }

  Future<void> _showPending(
    List<CatalogItem> favorites,
    Map<String, FavoriteAvailabilityState> states,
    Set<String> availableKeys,
    bool Function() current,
  ) async {
    final newlyAvailable = [
      for (final favorite in favorites)
        if (availableKeys.contains(favorite.identityKey) && states[favorite.identityKey]?.pendingAvailable == true)
          favorite,
    ];
    final groups = [
      if (newlyAvailable.isNotEmpty) newlyAvailable,
      for (final favorite in favorites)
        if (availableKeys.contains(favorite.identityKey))
          if (states[favorite.identityKey] case FavoriteAvailabilityState(
            pendingAvailable: false,
            pendingEpisodes: > 0,
          ))
            [favorite],
    ];
    for (final group in groups) {
      if (!current()) return;
      final favorite = group.first;
      final state = states[favorite.identityKey]!;
      final multiple = group.length > 1;
      final navigator = widget.navigatorKey.currentState;
      final dialogContext = navigator?.overlay?.context;
      if (!mounted || dialogContext == null || !dialogContext.mounted) return;
      _dialogOpen = true;
      bool? open;
      try {
        open = await showDialog<bool>(
          context: dialogContext,
          useRootNavigator: false,
          builder: (context) => AlertDialog(
            scrollable: true,
            title: Text(multiple ? t.favoriteAvailability.availableCount(count: group.length) : favorite.title),
            content: Text(
              multiple
                  ? group.map((item) => item.title).join('\n')
                  : state.pendingAvailable
                  ? t.favoriteAvailability.available
                  : t.favoriteAvailability.newEpisodes(count: state.pendingEpisodes),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context, false), child: Text(t.common.close)),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(multiple ? t.favoriteAvailability.viewFavorites : t.mediaMenu.viewDetails),
              ),
            ],
          ),
        );
      } finally {
        _dialogOpen = false;
      }
      if (!current()) return;
      for (final item in group) {
        final seen = states[item.identityKey]!;
        states[item.identityKey] = seen.acknowledge(seen.revision);
      }
      await _storage.saveFavoriteAvailability(widget.profileId!, states, isCurrent: current);
      if (!current()) return;
      if (open == true) {
        if (!mounted || !navigator!.mounted) return;
        if (multiple) {
          await navigator.push<void>(MaterialPageRoute(builder: (_) => const FavoritesScreen()));
        } else if (dialogContext.mounted) {
          await navigateToCatalogItem(dialogContext, favorite);
        }
        if (!current()) return;
      }
    }
  }

  @override
  void dispose() {
    _generation++;
    _timer?.cancel();
    _tvNotices?._acknowledge = null;
    _notificationPreference?.removeListener(_schedule);
    VideoPlayerScreenState.playbackActive.removeListener(_playbackChanged);
    if (_initialized) {
      _storage.catalogFavoritesChanges.removeListener(_changed);
      _storage.availabilityRefresh.removeListener(_schedule);
      _hidden.removeListener(_changed);
      _active.removeListener(_changed);
      _servers.removeListener(_serversChanged);
      WidgetsBinding.instance.removeObserver(this);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
