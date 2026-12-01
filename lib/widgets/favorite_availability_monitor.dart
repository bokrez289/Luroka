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
import '../providers/hidden_libraries_provider.dart';
import '../providers/multi_server_provider.dart';
import '../screens/catalog_item_detail_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/video_player_screen.dart';
import '../services/catalog/catalog_library_matcher.dart';
import '../services/catalog/favorite_availability_state.dart';
import '../services/kids_profile_service.dart';
import '../services/storage_service.dart';
import '../utils/app_logger.dart';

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
  Timer? _timer;
  bool _checking = false;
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
    _storage.catalogFavoritesChanges.addListener(_changed);
    _hidden.addListener(_changed);
    _active.addListener(_changed);
    _onlineServers = _servers.onlineServerIds.toSet();
    _servers.addListener(_serversChanged);
    WidgetsBinding.instance.addObserver(this);
    _timer = Timer.periodic(const Duration(minutes: 5), (_) => _schedule());
    WidgetsBinding.instance.addPostFrameCallback((_) => _schedule());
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
    if (_checking || _dialogOpen) {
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
      final states = _storage.getFavoriteAvailability(profile);
      final favoriteKeys = {for (final favorite in favorites) favorite.identityKey};
      states.removeWhere((key, _) => !favoriteKeys.contains(key));
      final availableKeys = <String>{};
      for (final favorite in favorites) {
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
          final copies = result.items.where((item) => _servers.onlineServerIds.contains(item.serverId)).toList();
          if (copies.isNotEmpty) availableKeys.add(key);
          Set<String>? episodes;
          if (favorite.kind == MediaKind.show && copies.isNotEmpty && complete) {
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
        } catch (error) {
          appLogger.d('Favorite availability lookup failed', error: error);
        }
      }
      if (!current()) return;
      await _storage.saveFavoriteAvailability(profile, states, isCurrent: current);
      if (current()) await _showPending(favorites, states, availableKeys, current);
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
        await navigator.push<void>(
          MaterialPageRoute(
            builder: (_) => multiple ? const FavoritesScreen() : CatalogItemDetailScreen(item: favorite),
          ),
        );
        if (!current()) return;
      }
    }
  }

  @override
  void dispose() {
    _generation++;
    _timer?.cancel();
    if (_initialized) {
      _storage.catalogFavoritesChanges.removeListener(_changed);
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
