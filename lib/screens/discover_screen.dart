import '../../i18n/kids_labels.dart';
import 'dart:async';
import '../services/kids_profile_service.dart';
import 'profile/kids_settings_screen.dart';
import '../services/kids_home_shelves.dart';
import '../theme/kids_style.dart';
import '../media/ids.dart';
import '../utils/global_key_utils.dart';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter/material.dart';
import 'package:luroka/widgets/app_icon.dart';
import '../widgets/server_activities_button.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';
import '../focus/focusable_action_bar.dart';
import '../focus/locked_hub_controller.dart';

import '../media/media_item.dart';
import '../media/catalog_item_ref.dart';
import '../media/media_server_client.dart';
import '../media/media_hub.dart';
import '../media/media_kind.dart';
import '../media/media_backend.dart';
import '../media/home_layout.dart';
import '../media/home_catalog_rows.dart';
import '../media/home_progress.dart';
import '../media/library_query.dart';
import '../media/show_episode_state.dart';
import '../media/title_copies.dart';
import '../media/tonight_picks.dart';
import '../providers/seerr_requests_provider.dart';
import 'seerr_requests_screen.dart';
import '../media/media_library.dart';
import '../media/media_filter.dart';
import '../services/catalog/cinemeta_catalog_source.dart';
import '../services/catalog/catalog_library_matcher.dart';
import '../services/upcoming_episodes_loader.dart';
import '../services/plex_client.dart';
import '../models/catalog/catalog_item.dart' show CatalogSourceId;
import '../utils/media_image_helper.dart';
import '../widgets/system_clock.dart';
import '../providers/discover_provider.dart';
import '../providers/explore_provider.dart';
import '../providers/trending_spotlight_provider.dart';
import '../providers/home_layout_provider.dart';
import '../providers/home_favorites_snapshot.dart';
import '../providers/home_taste_provider.dart';
import '../providers/catalog_sources_provider.dart';
import '../providers/libraries_provider.dart';
import '../providers/watch_state_store.dart';
import '../providers/studios_provider.dart';
import '../providers/hidden_libraries_provider.dart';
import '../providers/multi_server_provider.dart';
import '../widgets/home_dashboard.dart';
import '../widgets/app_menu.dart';
import '../widgets/dialog_action_button.dart';
import '../widgets/optimized_media_image.dart';
import '../widgets/tv_surface.dart';
import '../utils/dialogs.dart';
import '../widgets/profile_menu.dart';
import '../widgets/profile_switching_overlay.dart';
import 'profile/profile_switch_screen.dart';
import 'downloads/downloads_screen.dart';
import 'livetv/live_tv_screen.dart';
import 'settings/screen_time_screen.dart';
import 'settings/source_libraries_screen.dart';
import 'profile/profile_teardown.dart';
import '../profiles/active_profile_provider.dart';
import '../profiles/profile.dart';
import '../profiles/profile_activation.dart';
import '../profiles/profile_avatar.dart';
import '../services/settings_service.dart';
import '../widgets/settings_builder.dart';
import '../mixins/refreshable.dart';
import '../mixins/tab_visibility_aware.dart';
import '../i18n/strings.g.dart';
import '../utils/app_logger.dart';
import '../utils/external_ids.dart';
import '../utils/media_navigation_helper.dart';
import '../utils/media_server_http_client.dart' show AbortController;
import '../utils/provider_extensions.dart';
import '../utils/error_dialog.dart';
import '../utils/video_player_navigation.dart';
import '../utils/watch_state_notifier.dart';
import '../utils/platform_detector.dart';
import 'main_screen.dart';
import '../navigation/settings_shortcut.dart';
import '../navigation/main_screen_scope.dart' show HomeScrollToTop;
import '../watch_together/watch_together.dart';
import 'settings/home_layout_screen.dart';
import 'profile/family_settings_screen.dart';
import 'studios_screen.dart';
import 'tonight_picks_screen.dart';
import 'video_player_screen.dart' show VideoPlayerScreenState;

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key, this.onKidsBrowse, this.worldsShell});
  final Widget Function(BuildContext, Widget)? worldsShell;
  final ValueChanged<MediaKind>? onKidsBrowse;

  @override
  State<DiscoverScreen> createState() => DiscoverScreenState();
}

class DiscoverScreenState extends State<DiscoverScreen>
    with Refreshable, ManualRefreshable, FullRefreshable, TabVisibilityAware, FocusableTab, WidgetsBindingObserver
    implements HomeScrollToTop {
  /// Data + refresh policy live in [DiscoverProvider]; this state keeps only
  /// UI concerns (focus, spotlight hand-off). The proxy getters keep
  /// the build code reading naturally.
  late final DiscoverProvider _discover;
  TrendingSpotlightProvider? _trending;
  HomeFavoritesSnapshot? _favoriteSnapshot;
  HomeTasteProvider? _homeTaste;
  CatalogSourcesProvider? _catalogSources;
  WatchStateStore? _watchState;
  int? _lastTasteWatchRevision;
  Timer? _personalSpotlightTimer;
  Timer? _upcomingTimer;
  CinemetaCatalogSource? _upcomingSource;
  HomeShowSchedules? _showSchedules;
  UpcomingEpisodesLoader? _upcomingLoader;
  late final StreamSubscription<WatchStateEvent> _upcomingWatchSubscription;
  List<MediaItem> _upcoming = const [];
  List<MediaItem>? _pendingUpcomingResults;
  Set<String> _pendingUpcomingHides = const {};
  Set<String> _hiddenUpcomingKeys = const {};
  int _upcomingGeneration = 0;
  static const _upcomingRefreshInterval = UpcomingEpisodesLoader.cacheLifetime;
  Timer? _upcomingExpiry;
  DateTime? _upcomingLoadedAt;
  bool _upcomingNeedsRefresh = false;
  ({DateTime at, List<MediaItem> favorites, List<MediaItem> watched})? _upcomingCandidates;
  bool _upcomingInFlight = false;
  Future<void>? _waitingForHomeBeforeUpcoming;
  UpcomingEpisodesSource? _lastUpcomingChoice;
  Object? _upcomingScope;
  Object? _homeCatalogScope;
  DateTime? _homeCatalogLoadedAt;
  int _homeCatalogGeneration = 0;
  List<MediaHub> _homeCatalogRows = const [];
  KidsHomeShelves? _kidsShelves;
  Object? _kidsShelfScope;
  (String, int?, String?, int?)? _kidsShelfIdentity;
  DateTime? _kidsShelfLoadedAt;
  AbortController? _kidsShelfAbort;
  bool _refreshingParentPicks = false;
  Future<void>? _waitingForHomeBeforePersonalSpotlight;
  bool _appForeground = true;
  Object? _filteredFavoritesKey;
  List<MediaItem> _filteredFavorites = const [];
  late final HomeLayoutProvider? _homeLayout;
  late final ActiveProfileProvider? _activeProfile;
  late final StudiosProvider? _studios;
  late final HiddenLibrariesProvider? _hiddenLibraries;
  late final MultiServerProvider _multiServer;
  final HomeLayout _defaultHomeLayout = HomeLayout();
  int _seenLoadGeneration = 0;

  List<MediaItem> get _onDeck {
    final layout = _homeLayout?.layout ?? _defaultHomeLayout;
    final items = layout.hiddenProgress.isEmpty
        ? _discover.onDeck
        : _discover.onDeck.where((item) => !layout.isProgressHidden(item)).toList();
    final hideContinue = layout.hidden.contains(homeContinueWatchingKey);
    if (!layout.splitContinueWatching) return hideContinue ? const [] : items;
    final hideNext = layout.hidden.contains(homeNextUpKey);
    if (!hideContinue && !hideNext) return items;
    return items.where((item) => isHomeNextUp(item) ? !hideNext : !hideContinue).toList();
  }

  List<MediaHub> get _hubs => _discover.hubs;
  bool get _hasMoreContinueWatching => _discover.hasMoreContinueWatching;
  bool get _isLoading => _discover.isLoading;
  bool get _areHubsLoading => _discover.areHubsLoading;
  String? get _errorMessage => _discover.errorMessage == null ? null : t.errors.unableToLoad(context: t.discover.title);

  bool _switchingProfile = false;
  bool _isTabVisible = true;

  bool _initialLoadComplete = false;
  bool _pendingDashboardContentFocus = false;

  /// Primary focus when the content claim was armed; see [_railClaimAbandoned].
  FocusNode? _railClaimFocusOrigin;

  final _dashboardKey = GlobalKey<HomeDashboardState>();
  final _hubFocusMemory = HubFocusMemory();

  final _actionBarKey = GlobalKey<FocusableActionBarState>();
  final _serverActivitiesButtonKey = GlobalKey<ServerActivitiesButtonState>();
  final _userMenuKey = GlobalKey<AppMenuButtonState<String>>();
  final _mobileHomeMenuKey = GlobalKey<AppMenuButtonState<String>>();

  /// Backend-neutral hero client lookup. Returns the actual
  /// [MediaServerClient] for the item's server (Plex or Jellyfin) so
  /// [MediaImageHelper] uses the right transcoder for sized URLs.
  MediaServerClient? _getMediaClientForItem(MediaItem? item) {
    final serverId = item?.serverId;
    if (serverId == null) {
      return context.tryGetMediaClientForServer(null);
    }
    return context.tryGetMediaClientForServer(ServerId(serverId));
  }

  // Preserve list identity on unrelated rebuilds so the Fire Stick's rail can
  // retain its fast path and focus memory after presentation edits.
  List<MediaHub>? _rowsCache;
  Object? _rowsCacheKey;

  List<MediaHub> get _rows {
    final layout = _homeLayout?.layout ?? _defaultHomeLayout;
    final online = _multiServer.onlineServerIds;
    final hidden = _hiddenLibraries?.hiddenLibraryKeys ?? const <String>{};
    final binding = context.read<ActiveProfileProvider?>()?.isBinding ?? false;
    final key = (
      _discover.onDeck,
      _hubs,
      _hasMoreContinueWatching,
      _discover.hasMoreNextUp,
      layout,
      Object.hashAllUnordered(online),
      Object.hashAllUnordered(hidden),
      binding,
      t.discover.continueWatching,
      t.discover.nextUp,
      t.homeLayout.pinnedCollections,
      _studios?.groups,
      _studios?.hasMore,
      _studios?.failed,
      t.studios.title,
      _upcoming,
      _pendingUpcomingHides,
      _homeCatalogRows,
    );
    if (_rowsCache != null && key == _rowsCacheKey) return _rowsCache!;
    _rowsCacheKey = key;
    final pins = binding
        ? <MediaItem>[]
        : layout.pins
              .where((pin) => online.contains(pin.serverId) && !hidden.contains('${pin.serverId}:${pin.libraryId}'))
              .toList();
    final owner = _homeLayout;
    final extras = (_homeCatalogRows, _upcoming);
    if (owner != null && !KidsProfileService.instance.isActiveKids && owner.previewExtras.value != extras) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted &&
            identical(owner, _homeLayout) &&
            !owner.isDisposed &&
            !KidsProfileService.instance.isActiveKids) {
          owner.previewExtras.value = (_homeCatalogRows, _upcoming);
        }
      });
    }
    final arranged = layout.presented(
      buildHomeRows(
        hubs: [
          ..._hubs,
          ..._homeCatalogRows,
          if (!KidsProfileService.instance.isActiveKids && !binding) ...layout.mixes(_hubs, _discover.onDeck),
        ],
        onDeck: _discover.onDeck.where((item) => !layout.isProgressHidden(item)).toList(),
        pins: pins,
        continueWatchingTitle: t.discover.continueWatching,
        pinnedTitle: t.homeLayout.pinnedCollections,
        hasMoreContinueWatching: _hasMoreContinueWatching,
        splitContinueWatching: layout.splitContinueWatching,
        hasMoreNextUp: _discover.hasMoreNextUp,
        nextUpTitle: t.discover.nextUp,
        studios: [
          ...layout.arrangeStudios(_studios?.groups ?? const [], (group) => group.key).map((group) => group.homeItem),
          if (_studios?.hasMore == true || _studios?.failed == true)
            MediaItem(
              id: 'studio-directory',
              backend: MediaBackend.plex,
              kind: MediaKind.collection,
              title: t.activityStats.showMore,
              raw: const {'customStudio': 'studio-directory'},
            ),
        ],
        studiosTitle: t.studios.title,
        upcomingEpisodes: layout.upcomingEpisodesEnabled
            ? layout.visibleUpcoming(_upcoming, pendingHides: _pendingUpcomingHides)
            : const [],
        upcomingTitle: t.homeLayout.upcomingEpisodes,
      ),
    );
    if (KidsProfileService.instance.isActiveKids) {
      // Kids Home needs media rows only. Studio facets otherwise spend server
      // time at startup and cannot appear in the children's shelves.
      return _rowsCache = KidsProfileService.instance.filterHubs(arranged.where((row) => row.id != homeStudiosId));
    }
    return _rowsCache = arranged;
  }

  void _focusTopActions() {
    if (PlatformDetector.isTV() && !PlatformDetector.isDesktopOS()) {
      _navigateToSidebar();
      return;
    }
    if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
    final actionBar = _actionBarKey.currentState;
    if (actionBar != null) {
      actionBar.requestFocusOnFirst();
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !(ModalRoute.of(context)?.isCurrent ?? false)) return;
      _actionBarKey.currentState?.requestFocusOnFirst();
    });
  }

  void _focusContentFromAppBar() {
    _dashboardKey.currentState?.requestContentFocus(fromDock: true);
  }

  // TV only: the dashboard hosts its own content focus. A focus request stays
  // armed while the dashboard has no hubs to focus (empty first load), so rows
  // landing later still receive it. It must not outlive the user's own
  // navigation: hubs arriving minutes later would yank the remote off a
  // sidebar item the user has since moved to.
  //
  // Where focus *sits* cannot tell those apart — MainScreen hands a tab over
  // while focus is still on the sidebar item that selected it, and that
  // request is as live as one made from a bare scope. What distinguishes a
  // stale claim is that focus *moved* after the request was armed and now
  // rests on a control off this screen. A bare scope — MainScreen's content
  // scope before any child has focus — is "nowhere yet", not a destination.
  bool get _railClaimAbandoned {
    final node = FocusManager.instance.primaryFocus;
    if (identical(node, _railClaimFocusOrigin)) return false;
    final focusContext = node?.context;
    if (node == null || node is FocusScopeNode || focusContext == null) return false;
    return !identical(focusContext.findAncestorStateOfType<DiscoverScreenState>(), this);
  }

  void _applyPendingTvBrowseRailFocus() {
    if (!_pendingDashboardContentFocus) return;
    if (_railClaimAbandoned) {
      _pendingDashboardContentFocus = false;
      return;
    }
    _focusDashboardContentWhenReady();
  }

  void _focusDashboardContentWhenReady({bool immediate = false}) {
    if (!PlatformDetector.isTV()) return;
    if (!_isTabVisible || !(ModalRoute.of(context)?.isCurrent ?? false)) {
      _pendingDashboardContentFocus = false;
      return;
    }

    _pendingDashboardContentFocus = true;
    _railClaimFocusOrigin = FocusManager.instance.primaryFocus;
    void claimDashboard() {
      if (!mounted ||
          !_pendingDashboardContentFocus ||
          _railClaimAbandoned ||
          !_isTabVisible ||
          !(ModalRoute.of(context)?.isCurrent ?? false)) {
        return;
      }
      if (_dashboardKey.currentState?.requestContentFocus(fromDock: true) == true) _pendingDashboardContentFocus = false;
    }

    if (immediate) claimDashboard();
    WidgetsBinding.instance.addPostFrameCallback((_) => claimDashboard());
  }

  void _navigateToSidebar() {
    MainScreenFocusScope.focusSidebarOf(context);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    FocusManager.instance.addListener(_flushUpcomingResults);
    _upcomingWatchSubscription = WatchStateNotifier().stream.listen(_onUpcomingWatchEvent);
    _homeLayout = context.read<HomeLayoutProvider?>();
    _hiddenUpcomingKeys = _homeLayout?.layout.hiddenUpcomingKeys ?? const {};
    _activeProfile = context.read<ActiveProfileProvider?>();
    _activeProfile?.addListener(_onHomeLayoutChanged);
    _studios = context.read<StudiosProvider?>();
    _studios?.addListener(_onStudiosChanged);
    _hiddenLibraries = context.read<HiddenLibrariesProvider?>();
    _multiServer = context.read<MultiServerProvider>();
    _homeLayout?.addListener(_onHomeLayoutChanged);
    _hiddenLibraries?.addListener(_onHomeLayoutChanged);
    _multiServer.addOnlineServersListener(_onHomeServersChanged);
    _discover = context.read<DiscoverProvider>();
    _discover.setHiddenHomeProgress(_homeLayout?.layout.hiddenProgress ?? const {});
    _discover.setSplitHomeProgress(_homeLayout?.layout.splitContinueWatching ?? false);
    _seenLoadGeneration = _discover.loadGeneration;
    _discover.addListener(_onDiscoverChanged);
    _favoriteSnapshot = context.read<HomeFavoritesSnapshot?>();
    _homeTaste = context.read<HomeTasteProvider?>();
    _catalogSources = context.read<CatalogSourcesProvider?>();
    _catalogSources?.addListener(_onCatalogSourcesChanged);
    _showSchedules = context.read<HomeShowSchedules?>();
    _showSchedules?.addListener(_onDetailScheduleChanged);
    _watchState = context.read<WatchStateStore?>();
    _lastTasteWatchRevision = _watchState?.observationWatermark;
    _watchState?.addListener(_onFavoriteWatchStateChanged);
    _trending = context.read<TrendingSpotlightProvider?>();
    _trending?.addListener(_onHomeLayoutChanged);
    _trending?.updateLibraryItems(_hubs.expand((hub) => hub.items));
    _trending?.ensureFresh();
    unawaited(_discover.load());
    _scheduleUpcoming();
    _scheduleHomeCatalog();
    _scheduleKidsShelves();
    unawaited(_refreshParentPicks());
  }

  Future<void>? _waitingForHomeBeforeStudios;

  bool _canLoadPersonalSpotlight() {
    if (!mounted ||
        !_isTabVisible ||
        !_appForeground ||
        _isLoading ||
        _areHubsLoading ||
        KidsProfileService.instance.isActiveKids ||
        _homeLayout?.profileId == null ||
        _homeLayout?.layout.spotlightSource != HomeSpotlightSource.forYou ||
        !SettingsService.instance.read(SettingsService.showHeroSection) ||
        VideoPlayerScreenState.activeGlobalKey != null ||
        !(ModalRoute.of(context)?.isCurrent ?? true)) {
      return false;
    }
    final active = context.read<ActiveProfileProvider>();
    return !active.isBinding && active.activeId == _homeLayout!.profileId;
  }

  void _onFavoriteWatchStateChanged() {
    if (!mounted || _homeLayout?.layout.spotlightSource != HomeSpotlightSource.forYou) return;
    final revision = _watchState?.observationWatermark;
    if (revision != _lastTasteWatchRevision) {
      _lastTasteWatchRevision = revision;
      _homeTaste?.invalidate();
      _schedulePersonalSpotlight();
    }
    if (_favoriteSnapshot?.items.isEmpty ?? true) return;
    _filteredFavoritesKey = null;
    setState(() {});
  }

  void _schedulePersonalSpotlight() {
    if (!_canLoadPersonalSpotlight()) {
      _personalSpotlightTimer?.cancel();
      _personalSpotlightTimer = null;
      _favoriteSnapshot?.cancelBackground();
      _homeTaste?.cancelPending();
      return;
    }
    final homeLoad = _discover.activeLoad;
    if (homeLoad != null) {
      if (!identical(_waitingForHomeBeforePersonalSpotlight, homeLoad)) {
        _waitingForHomeBeforePersonalSpotlight = homeLoad;
        void resume() {
          if (identical(_waitingForHomeBeforePersonalSpotlight, homeLoad)) {
            _waitingForHomeBeforePersonalSpotlight = null;
          }
          if (mounted) _schedulePersonalSpotlight();
        }

        unawaited(homeLoad.then((_) => resume(), onError: (Object error, StackTrace stack) => resume()));
      }
      return;
    }
    if (_personalSpotlightTimer != null) return;
    _personalSpotlightTimer = Timer(const Duration(seconds: 2), () {
      _personalSpotlightTimer = null;
      if (!_canLoadPersonalSpotlight() || _discover.activeLoad != null) return;
      final hasGenres =
          _onDeck.any((item) => item.genres?.isNotEmpty == true) ||
          _rows.any((row) => row.items.any((item) => item.genres?.isNotEmpty == true));
      if (hasGenres) {
        unawaited(_homeTaste?.ensureFresh(canRun: () => _canLoadPersonalSpotlight() && _discover.activeLoad == null));
      }
      final snapshot = _favoriteSnapshot;
      if (snapshot == null) return;
      final hidden = _hiddenLibraries;
      final online = _multiServer.onlineServerIds.toSet();
      final libraries = context.read<LibrariesProvider>().libraries;
      final targets = <HomeFavoriteLibrary>[
        for (final library in libraries)
          if (library.serverId != null &&
              online.contains(library.serverId) &&
              !(hidden?.hiddenLibraryKeys.contains(library.globalKey) ?? false))
            if (_multiServer.getClientForServer(ServerId(library.serverId!)) case final client?)
              (library: library, client: client),
      ];
      final plex = _catalogSources?.connectedSources.where((source) => source.id == CatalogSourceId.plex).firstOrNull;
      final libraryKeys = {for (final target in targets) target.library.globalKey};
      final clientScopes = {for (final target in targets) target.library.globalKey: target.client.cacheServerId};
      bool current() {
        if (!_canLoadPersonalSpotlight() || _discover.activeLoad != null) return false;
        final nowOnline = _multiServer.onlineServerIds.toSet();
        final nowHidden = _hiddenLibraries?.hiddenLibraryKeys ?? const <String>{};
        final currentKeys = {
          for (final library in context.read<LibrariesProvider>().libraries)
            if (library.serverId != null &&
                nowOnline.contains(library.serverId) &&
                !nowHidden.contains(library.globalKey))
              if (_multiServer.getClientForServer(ServerId(library.serverId!)) != null) library.globalKey,
        };
        if (libraryKeys.length != currentKeys.length || !libraryKeys.containsAll(currentKeys)) return false;
        for (final target in targets) {
          if (!identical(_multiServer.getClientForServer(ServerId(target.library.serverId!)), target.client)) {
            return false;
          }
          if (target.client.cacheServerId != clientScopes[target.library.globalKey]) return false;
        }
        return identical(
          plex,
          _catalogSources?.connectedSources.where((source) => source.id == CatalogSourceId.plex).firstOrNull,
        );
      }

      unawaited(snapshot.ensureBackground(libraries: targets, plexWatchlist: plex, canRun: current));
    });
  }

  List<MediaItem> _spotlightFavorites(BuildContext context) {
    if (_homeLayout?.layout.spotlightSource != HomeSpotlightSource.forYou) return const [];
    final snapshot = context.watch<HomeFavoritesSnapshot?>()?.items ?? const <MediaItem>[];
    final hidden = _hiddenLibraries;
    final online = _multiServer.onlineServerIds.toSet();
    final key = (
      snapshot,
      _watchState?.observationWatermark,
      hidden?.isInitialized,
      Object.hashAllUnordered(hidden?.hiddenLibraryKeys ?? const <String>{}),
      Object.hashAllUnordered(hidden?.selectedSourceLibraries ?? const <String>{}),
      hidden?.hasSourceSelection,
      Object.hashAllUnordered(online),
    );
    if (_filteredFavoritesKey == key) return _filteredFavorites;
    _filteredFavoritesKey = key;
    return _filteredFavorites = [
      for (final item in snapshot)
        if (item.isCatalogItem ||
            (hidden?.isInitialized != false &&
                online.contains(item.serverId) &&
                (hidden?.allowsItem(item) ?? true) &&
                KidsProfileService.instance.allows(item)))
          item.isCatalogItem ? item : (_watchState?.apply(item) ?? item),
    ];
  }

  bool get _showsHomeStudios {
    final studioRow = MediaHub(id: homeStudiosId, title: t.studios.title, type: 'studio', items: const []);
    return !KidsProfileService.instance.isActiveKids &&
        !(_homeLayout?.layout ?? _defaultHomeLayout).isHidden(studioRow);
  }

  void _onStudiosChanged() {
    if (mounted) setState(() {});
  }

  void _startStudiosWhenHomeReady() {
    final studios = _studios;
    if (!mounted || studios == null) return;
    if (!_showsHomeStudios) {
      studios.stopDiscovery();
      return;
    }
    if (!_isTabVisible || !_appForeground || !(ModalRoute.of(context)?.isCurrent ?? true)) return;
    // Let Home get its first content before Studio discovery competes for bandwidth.
    if (_onDeck.isNotEmpty || _hubs.any((hub) => hub.items.isNotEmpty)) {
      studios.ensureLoaded();
      return;
    }
    final homeLoad = _discover.activeLoad;
    if (homeLoad != null) {
      if (!identical(_waitingForHomeBeforeStudios, homeLoad)) {
        _waitingForHomeBeforeStudios = homeLoad;
        void resumeStudios() {
          if (identical(_waitingForHomeBeforeStudios, homeLoad)) _waitingForHomeBeforeStudios = null;
          if (mounted) _startStudiosWhenHomeReady();
        }

        unawaited(homeLoad.then((_) => resumeStudios(), onError: (Object error, StackTrace stack) => resumeStudios()));
      }
      return;
    }
    if (!_isLoading && !_areHubsLoading) studios.ensureLoaded();
  }

  void _onHomeServersChanged(Set<String> _) {
    _onHomeLayoutChanged();
  }

  void _onCatalogSourcesChanged() {
    if (!mounted) return;
    _schedulePersonalSpotlight();
    _scheduleUpcoming();
    _scheduleHomeCatalog();
    unawaited(_refreshParentPicks());
  }

  List<MediaHub> get _currentKidsRows {
    final kids = KidsProfileService.instance;
    final id = kids.activeId;
    final shelves = _kidsShelves;
    if (id == null ||
        !kids.isActiveKids ||
        id != _activeProfile?.activeId ||
        _activeProfile?.isBinding == true ||
        shelves == null) {
      return const [];
    }
    final shared = kids.mdblistFor(id);
    final favorites = kids.favoriteKeys(id).toSet();
    final replay = kids.replayKeys(id).toSet();
    return [
          MediaHub(
            id: 'kids.replay',
            title: t.kids.watchAgain,
            type: 'mixed',
            items: shelves.replay.where((item) => replay.contains(item.globalKey)).toList(),
          ),
          MediaHub(
            id: 'kids.favorites',
            title: t.kids.myFavorites,
            type: 'mixed',
            items: shelves.favorites.where((item) => favorites.contains(item.globalKey)).toList(),
          ),
          for (final entry in shelves.collections.entries)
            MediaHub(
              id: 'kids.collection.${entry.key}',
              title: kidsLabel(entry.key),
              type: 'mixed',
              items: entry.value.where((item) => kids.collectionKeys(id, entry.key).contains(item.globalKey)).toList(),
            ),
          if (shared != null || kids.sentKeys(id).isNotEmpty || kids.learningKeys(id).isNotEmpty)
            MediaHub(
              id: 'kids.parentPicks',
              title: shared?.shelf.name ?? t.kidsUi.labelParentPicks,
              type: 'mixed',
              items: shelves.parentPicks,
            ),
          MediaHub(
            id: 'kids.newEpisodes',
            title: t.kids.newEpisodesOfMyShows,
            type: 'episode',
            items: shelves.episodes
                .where((item) => favorites.contains(item.seriesGlobalKey) && !replay.contains(item.globalKey))
                .toList(),
          ),
        ]
        .map(
          (row) => row.copyWith(
            items: kids.filter(
              row.items.where(
                (item) =>
                    _multiServer.onlineServerIds.contains(item.serverId) && _hiddenLibraries?.allowsItem(item) != false,
              ),
            ),
          ),
        )
        .where((row) => row.items.isNotEmpty)
        .toList();
  }

  void _scheduleKidsShelves({bool refresh = false}) {
    final kids = KidsProfileService.instance;
    final child = kids.activeId;
    final active = _activeProfile;
    final generation = active?.identityMutationGeneration;
    if (child == null || active == null || active.activeId != child || active.isBinding || !kids.isActiveKids) {
      _kidsShelfAbort?.abort();
      _kidsShelfScope = null;
      _kidsShelfIdentity = null;
      _kidsShelves = null;
      return;
    }
    final shared = kids.mdblistFor(child);
    final identity = (child, generation, shared?.shelf.id, shared?.updatedAt);
    final scope = (
      identity,
      Object.hashAll([
        for (final name in KidsProfileService.collections) Object.hashAll(kids.collectionKeys(child, name)),
        ...kids.learningKeys(child),
        ...kids.sentKeys(child),
        ...kids.hiddenKeys(child),
        ...kids.favoriteKeys(child),
      ]),
      Object.hashAll(kids.replayKeys(child)),
      Object.hashAllUnordered(_multiServer.onlineServerIds),
      kids.librariesFor(child) == null ? null : Object.hashAllUnordered(kids.librariesFor(child)!),
      Object.hashAllUnordered(_hiddenLibraries?.hiddenLibraryKeys ?? const <String>{}),
      Object.hashAllUnordered(_hiddenLibraries?.selectedSourceLibraries ?? const <String>{}),
      _hiddenLibraries?.hasSourceSelection,
      kids.ageFor(child),
      kids.animationOnlyFor(child),
      kids.allowUnratedFor(child),
      kids.approvedOnlyFor(child),
    );
    final loadedAt = _kidsShelfLoadedAt;
    final fresh = loadedAt != null && DateTime.now().difference(loadedAt) < const Duration(minutes: 5);
    if (_kidsShelfScope == scope && (!refresh || fresh)) return;
    if (_kidsShelfIdentity != identity) _kidsShelves = null;
    _kidsShelfIdentity = identity;
    _kidsShelfScope = scope;
    _kidsShelfAbort?.abort();
    final abort = _kidsShelfAbort = AbortController();
    _kidsShelfLoadedAt = DateTime.now();
    bool current() =>
        mounted &&
        identical(abort, _kidsShelfAbort) &&
        !abort.isAborted &&
        active.activeId == child &&
        !active.isBinding &&
        active.identityMutationGeneration == generation;
    void publish(KidsHomeShelves shelves) {
      if (current()) setState(() => _kidsShelves = shelves);
    }

    unawaited(
      loadKidsHomeShelves(
        child: child,
        servers: _multiServer,
        hidden: _hiddenLibraries,
        matcher: context.read<CatalogLibraryMatcher?>(),
        abort: abort,
        current: current,
        onPartial: _kidsShelves == null ? publish : null,
      ).then(
        publish,
        onError: (Object error, StackTrace stack) {
          if (current()) appLogger.d('Could not refresh Kids Home shelves', error: error, stackTrace: stack);
        },
      ),
    );
  }

  Future<void> _refreshParentPicks({bool force = false}) async {
    final active = _activeProfile;
    final parent = active?.activeId;
    final source = _catalogSources?.mdblistSource;
    final kids = KidsProfileService.instance;
    final generation = active?.identityMutationGeneration;
    if (_refreshingParentPicks || parent == null || source == null || !kids.hasKids) return;
    bool current() =>
        mounted &&
        _appForeground &&
        _isTabVisible &&
        active?.activeId == parent &&
        active?.isBinding != true &&
        active?.identityMutationGeneration == generation &&
        kids.activeId == parent &&
        identical(_catalogSources?.mdblistSource, source);
    if (!current()) return;
    _refreshingParentPicks = true;
    try {
      for (final child in kids.childrenOf(parent).toList()) {
        if (!current()) return;
        final saved = kids.mdblistFor(child);
        if (saved == null) continue;
        final age = DateTime.now().difference(DateTime.fromMillisecondsSinceEpoch(saved.updatedAt));
        if (!force && age < const Duration(hours: 12)) continue;
        bool unchanged() {
          final latest = kids.mdblistFor(child);
          return current() &&
              kids.parentFor(child) == parent &&
              latest?.updatedAt == saved.updatedAt &&
              latest?.shelf.id == saved.shelf.id;
        }

        try {
          final items = await source.fetchKidsShelf(saved.shelf, current: unchanged);
          if (unchanged()) await kids.setMdblistShelf(child, parent, saved.shelf, items);
        } catch (error) {
          appLogger.d('Could not refresh a parent-picked MDBList shelf', error: error);
        }
      }
    } finally {
      _refreshingParentPicks = false;
    }
  }

  void _onHomeLayoutChanged() {
    if (!mounted) return;
    _discover.setHiddenHomeProgress(_homeLayout?.layout.hiddenProgress ?? const {});
    _discover.setSplitHomeProgress(_homeLayout?.layout.splitContinueWatching ?? false);
    final hiddenUpcomingKeys = _homeLayout?.layout.hiddenUpcomingKeys ?? const <String>{};
    if (!setEquals(hiddenUpcomingKeys, _hiddenUpcomingKeys)) {
      final restored = !_hiddenUpcomingKeys.every(hiddenUpcomingKeys.contains);
      _hiddenUpcomingKeys = hiddenUpcomingKeys;
      _upcoming = _upcoming.where(_isVisibleUpcomingItem).toList();
      _pendingUpcomingResults = _pendingUpcomingResults?.where(_isVisibleUpcomingItem).toList();
      if (restored) {
        _upcomingGeneration++;
        _upcomingLoader?.cancel();
        _upcomingNeedsRefresh = true;
        // A hidden Plex Watchlist entry may have skipped library matching.
        _upcomingCandidates = null;
      }
    }
    _scheduleUpcoming();
    _scheduleHomeCatalog();
    _scheduleKidsShelves();
    if (_homeLayout?.layout.spotlightSource == HomeSpotlightSource.forYou &&
        _lastTasteWatchRevision != _watchState?.observationWatermark) {
      _lastTasteWatchRevision = _watchState?.observationWatermark;
      _homeTaste?.invalidate();
    }
    setState(() {});
    _startStudiosWhenHomeReady();
    _schedulePersonalSpotlight();
    _applyPendingTvBrowseRailFocus();
  }

  void _scheduleHomeCatalog() {
    final source = _catalogSources?.discoverySource;
    final mdblist = _catalogSources?.mdblistSource;
    final layout = _homeLayout?.layout;
    final active = _activeProfile;
    final allowed =
        (source != null || mdblist != null) &&
        layout != null &&
        _homeLayout?.profileId != null &&
        active?.activeId == _homeLayout?.profileId &&
        active?.isBinding != true &&
        !KidsProfileService.instance.isActiveKids;
    final identityGeneration = active?.identityMutationGeneration;
    final scope = (
      active?.activeId,
      _homeLayout?.profileId,
      identityGeneration,
      allowed ? source : null,
      allowed ? mdblist : null,
      allowed
          ? Object.hashAll(layout.mdblistShelves.where((shelf) => shelf.home).map((shelf) => (shelf.id, shelf.name)))
          : 0,
      allowed ? Object.hashAllUnordered(layout.shown) : 0,
      allowed ? Object.hashAllUnordered(layout.hidden) : 0,
      Object.hashAllUnordered(_multiServer.onlineServerIds),
      Object.hashAllUnordered(_hiddenLibraries?.hiddenLibraryKeys ?? const <String>{}),
      Object.hashAllUnordered(_hiddenLibraries?.selectedSourceLibraries ?? const <String>{}),
      _hiddenLibraries?.hasSourceSelection,
    );
    if (_homeCatalogScope == scope) return;
    _homeCatalogScope = scope;
    _homeCatalogLoadedAt = null;
    final generation = ++_homeCatalogGeneration;
    if (_homeCatalogRows.isNotEmpty) {
      _homeCatalogRows = const [];
      if (mounted) setState(() {});
    }
    if (!allowed) return;
    bool current() =>
        mounted && generation == _homeCatalogGeneration && active?.identityMutationGeneration == identityGeneration;
    unawaited(
      loadHomeCatalogRows(source, layout, mdblist: mdblist, current: current).then((rows) async {
        if (!mounted || !current()) return;
        _homeCatalogLoadedAt = DateTime.now();
        setState(() => _homeCatalogRows = rows);
        final explore = context.read<ExploreProvider?>();
        if (rows.isEmpty || explore == null || _multiServer.onlineServerIds.isEmpty) return;
        final matched = await explore.matchHomeCatalogRows(rows, current: current);
        if (current()) setState(() => _homeCatalogRows = matched);
      }),
    );
  }

  void _refreshMdblistHomeIfStale() {
    final loadedAt = _homeCatalogLoadedAt;
    if (!_isTabVisible ||
        loadedAt == null ||
        _catalogSources?.mdblistSource == null ||
        _homeLayout?.layout.mdblistShelves.any((shelf) => shelf.home) != true ||
        DateTime.now().difference(loadedAt) < ExploreProvider.staleAfter) {
      return;
    }
    _homeCatalogScope = null;
    _scheduleHomeCatalog();
  }

  Future<List<MediaItem>> _loadAllMdblistHomeItems(MediaHub hub) async {
    final source = _catalogSources?.mdblistSource;
    if (source == null) return const [];
    final generation = _homeCatalogGeneration;
    final id = hub.id.substring('home.mdblist:'.length);
    final items = <MediaItem>[];
    bool current() =>
        mounted && generation == _homeCatalogGeneration && identical(_catalogSources?.mdblistSource, source);
    for (var page = 1; page <= ExploreProvider.viewAllMaxPages && current(); page++) {
      final result = await source.fetchList(id, page: page, limit: ExploreProvider.viewAllPageLimit);
      items.addAll(result.items.map((item) => item.toMediaItem()));
      if (!result.hasMore) break;
    }
    if (!mounted || !current()) return const [];
    final explore = context.read<ExploreProvider?>();
    if (explore == null) return items;
    final matched = await explore.matchHomeCatalogRows([hub.copyWith(items: items)], current: current);
    return current() ? matched.single.items : const [];
  }

  void _onDetailScheduleChanged() {
    _upcomingGeneration++;
    _upcomingNeedsRefresh = true;
    _upcomingLoader?.invalidateSchedules();
    _scheduleUpcoming();
  }

  void _scheduleUpcoming() {
    final layout = _homeLayout?.layout;
    final active = _activeProfile;
    final upcomingHidden =
        layout?.isHidden(const MediaHub(id: homeUpcomingEpisodesId, title: '', type: 'episode', items: [])) ?? true;
    if (!mounted ||
        layout?.upcomingEpisodesEnabled != true ||
        KidsProfileService.instance.isActiveKids ||
        upcomingHidden ||
        _homeLayout?.profileId == null ||
        active?.activeId != _homeLayout?.profileId ||
        active?.isBinding == true) {
      _upcomingTimer?.cancel();
      _upcomingTimer = null;
      _upcomingExpiry?.cancel();
      _upcomingExpiry = null;
      _upcomingGeneration++;
      _upcomingLoader?.cancel();
      _upcomingLoader = null;
      _upcomingLoadedAt = null;
      _upcomingCandidates = null;
      _pendingUpcomingResults = null;
      if (_upcoming.isNotEmpty) _upcoming = const [];
      return;
    }
    final scope = (
      _homeLayout?.profileId,
      active?.identityMutationGeneration,
      Object.hashAllUnordered(_multiServer.onlineServerIds),
      Object.hashAllUnordered(_hiddenLibraries?.hiddenLibraryKeys ?? const <String>{}),
      Object.hashAllUnordered(_hiddenLibraries?.selectedSourceLibraries ?? const <String>{}),
      _hiddenLibraries?.hasSourceSelection,
      layout?.upcomingEpisodesSource != UpcomingEpisodesSource.previouslyWatched
          ? _catalogSources?.connectedSources.where((source) => source.id == CatalogSourceId.plex).firstOrNull
          : null,
      _catalogSources?.tmdbSource,
      _catalogSources?.tmdbSource == null ? _catalogSources?.seerrSource : null,
    );
    if (_upcomingScope != scope) {
      _upcomingScope = scope;
      _upcomingGeneration++;
      _upcomingLoader?.cancel();
      _upcomingLoader = null;
      _upcomingLoadedAt = null;
      _upcomingCandidates = null;
      _pendingUpcomingResults = null;
      _upcoming = const [];
    }
    if (_lastUpcomingChoice != layout!.upcomingEpisodesSource) {
      _lastUpcomingChoice = layout.upcomingEpisodesSource;
      _upcomingLoadedAt = null;
      _upcomingCandidates = null;
      _upcomingGeneration++;
      _upcomingLoader?.cancel();
      _upcomingLoader = null;
      _pendingUpcomingResults = null;
      _upcoming = const [];
    }
    if (!_isTabVisible || !_appForeground) {
      _upcomingTimer?.cancel();
      _upcomingTimer = null;
      _upcomingExpiry?.cancel();
      _upcomingExpiry = null;
      if (!_appForeground && _upcomingInFlight) {
        _upcomingGeneration++;
        _upcomingLoader?.cancel();
      }
      return;
    }
    if (_upcomingLoadedAt case final loadedAt? when !_upcomingNeedsRefresh) {
      final remaining = _upcomingRefreshInterval - DateTime.now().difference(loadedAt);
      if (remaining > Duration.zero) {
        _upcomingExpiry ??= Timer(remaining, () {
          _upcomingExpiry = null;
          if (mounted) _scheduleUpcoming();
        });
        return;
      }
    }
    _upcomingExpiry?.cancel();
    _upcomingExpiry = null;
    final homeLoad = _discover.activeLoad;
    if (homeLoad != null) {
      if (!identical(_waitingForHomeBeforeUpcoming, homeLoad)) {
        _waitingForHomeBeforeUpcoming = homeLoad;
        void resume() {
          if (identical(_waitingForHomeBeforeUpcoming, homeLoad)) _waitingForHomeBeforeUpcoming = null;
          if (mounted) _scheduleUpcoming();
        }

        unawaited(homeLoad.then((_) => resume(), onError: (Object error, StackTrace stack) => resume()));
      }
      return;
    }
    if (_upcomingInFlight || _upcomingTimer != null || _discover.isLoading || _areHubsLoading) {
      return;
    }
    _upcomingTimer = Timer(const Duration(milliseconds: 150), () {
      _upcomingTimer = null;
      _upcomingInFlight = true;
      unawaited(
        _loadUpcoming().whenComplete(() {
          _upcomingInFlight = false;
          if (mounted) _scheduleUpcoming();
        }),
      );
    });
  }

  Future<void> _loadUpcoming() async {
    final layout = _homeLayout?.layout;
    if (!mounted ||
        layout?.upcomingEpisodesEnabled != true ||
        !_isTabVisible ||
        !_appForeground ||
        KidsProfileService.instance.isActiveKids) {
      return;
    }
    final active = _activeProfile;
    final librariesProvider = context.read<LibrariesProvider>();
    final matcher = context.read<CatalogLibraryMatcher?>();
    final identityGeneration = active?.identityMutationGeneration;
    final owner = _homeLayout?.profileId;
    final choice = layout!.upcomingEpisodesSource;
    final generation = ++_upcomingGeneration;
    final replaceSnapshot = _upcomingLoadedAt != null;
    bool current() =>
        mounted &&
        generation == _upcomingGeneration &&
        _appForeground &&
        !KidsProfileService.instance.isActiveKids &&
        _homeLayout?.profileId == owner &&
        _homeLayout?.layout.upcomingEpisodesEnabled == true &&
        _homeLayout?.layout.upcomingEpisodesSource == choice &&
        !(_homeLayout?.layout.isHidden(
              const MediaHub(id: homeUpcomingEpisodesId, title: '', type: 'episode', items: []),
            ) ??
            true) &&
        active?.activeId == owner &&
        active?.identityMutationGeneration == identityGeneration &&
        active?.isBinding != true;
    final favoriteBatches = <List<MediaItem>>[];
    final watchedBatches = <List<MediaItem>>[];
    final recentWatchedEpisodes = <String, int>{};
    final now = DateTime.now();
    final includeFavorites = choice != UpcomingEpisodesSource.previouslyWatched;
    final includeWatched = choice != UpcomingEpisodesSource.favorites;
    final hidden = _hiddenLibraries;
    if (hidden != null) await hidden.ensureInitialized();
    if (!current()) return;
    if (includeWatched) {
      bool allowed(MediaItem item) =>
          _multiServer.onlineServerIds.contains(item.serverId) && (hidden?.allowsItem(item) ?? true);
      watchedBatches.add(
        upcomingShowCandidates(
          source: UpcomingEpisodesSource.previouslyWatched,
          favorites: const [],
          watched: [
            ...?_showSchedules?.watchedShows(_getMediaClientForItem).where(allowed),
            ..._discover.onDeck.where(allowed),
            // A caught-up series may disappear from Continue Watching and some
            // servers omit rolled-up watch history on the series itself.
            for (final hub in _discover.hubs)
              for (final item in hub.items.where(allowed))
                if (item.kind == MediaKind.episode && upcomingHasWatchHistory(_watchState?.apply(item) ?? item)) item,
          ],
        ),
      );
    }
    final earlyShows = StreamController<List<MediaItem>>();
    void startSchedules(List<MediaItem> candidates, {required bool favorites}) {
      if (!current()) return;
      final eligible = choice == UpcomingEpisodesSource.watchedFavorites
          ? upcomingShowCandidates(
              source: choice,
              favorites: favorites ? candidates.map((item) => _watchState?.apply(item) ?? item) : const [],
              watched: watchedBatches.expand((batch) => batch),
            )
          : candidates;
      if (eligible.isNotEmpty) earlyShows.add(eligible);
    }

    if (watchedBatches.isNotEmpty) startSchedules(watchedBatches.first, favorites: false);
    Future<List<List<MediaItem>>> fetchCandidateBatches(List<Future<List<MediaItem>> Function()> tasks) async {
      final batches = List<List<MediaItem>>.filled(tasks.length, const []);
      var next = 0;
      Future<void> worker() async {
        while (current() && next < tasks.length) {
          final index = next++;
          batches[index] = await tasks[index]();
        }
      }

      await Future.wait(List.generate(tasks.length.clamp(0, 3), (_) => worker()));
      return batches;
    }

    Future<List<MediaItem>> fetchLibraryCandidates(
      MediaLibrary library,
      MediaServerClient client, {
      required bool favorites,
      required MediaKind kind,
      bool byAirDate = false,
    }) async {
      final abort = AbortController();
      final candidates = <String, MediaItem>{};
      final pageSize = kind == MediaKind.episode ? 192 : 90;
      final query = LibraryQuery(
        kind: kind,
        limit: pageSize,
        sort: favorites ? null : LibrarySort(field: byAirDate ? 'originallyAvailableAt' : 'lastViewedAt'),
        includeMovieIdentity: kind == MediaKind.show,
        filters: [
          if (favorites) const LibraryFilter(field: MediaFilterField.favorite, values: ['1']),
          if (!favorites)
            const LibraryFilter(field: MediaFilterField.unwatched, values: ['1'], op: LibraryFilterOperator.isNot),
        ],
      );
      try {
        var offset = 0;
        final seenRows = <String>{};
        while (current()) {
          final page = await client
              .fetchLibraryPagedContent(
                library.id,
                libraryKind: library.kind,
                abort: abort,
                query: query.copyWith(offset: offset),
              )
              .timeout(const Duration(seconds: 15));
          if (!current()) return const [];
          final previousCount = seenRows.length;
          seenRows.addAll(page.items.map((item) => item.id));
          if (seenRows.length == previousCount) break;
          final fromLibrary = <MediaItem>[];
          for (final item in page.items) {
            if (item.kind != kind ||
                (item.serverId != null && item.serverId != library.serverId) ||
                (item.libraryId != null && item.libraryId != library.id) ||
                (!favorites &&
                    _watchState?.patchForItem(item) != null &&
                    !upcomingHasWatchHistory(_watchState!.apply(item)))) {
              continue;
            }
            fromLibrary.add(
              item.copyWith(
                serverId: library.serverId,
                serverName: library.serverName,
                libraryId: library.id,
                libraryTitle: library.title,
              ),
            );
            if (kind == MediaKind.episode && item.grandparentId != null) {
              final airDate = DateTime.tryParse(item.originallyAvailableAt ?? '');
              final played = item.lastViewedAt ?? 0;
              final aired = airDate == null || airDate.isAfter(now) ? 0 : airDate.millisecondsSinceEpoch ~/ 1000;
              final recent = played > aired ? played : aired;
              final key = buildGlobalKey(ServerId(library.serverId!), item.grandparentId!);
              if (recent > (recentWatchedEpisodes[key] ?? 0)) recentWatchedEpisodes[key] = recent;
            }
          }
          final shows = kind == MediaKind.episode
              ? upcomingShowCandidates(
                  source: UpcomingEpisodesSource.previouslyWatched,
                  favorites: const [],
                  watched: fromLibrary,
                )
              : fromLibrary;
          final newShows = [
            for (final show in shows)
              if (!candidates.containsKey(show.globalKey)) show,
          ];
          for (final show in newShows) {
            candidates[show.globalKey] = show;
          }
          startSchedules(newShows, favorites: favorites);
          offset += page.items.length;
          // History covers all played episodes; the air-date query only seeds recent releases.
          if (byAirDate || offset >= page.totalCount) break;
        }
      } catch (error) {
        appLogger.w(
          'Upcoming library lookup failed for ${kind.name} (${query.sort?.field ?? 'favorites'})',
          error: error,
        );
      } finally {
        abort.abort();
      }
      appLogger.d(
        'Upcoming library ${kind.name} (${query.sort?.field ?? 'favorites'}): ${candidates.length} candidates',
      );
      return candidates.values.toList();
    }

    // Match Watchlist entries back to the profile's visible library copies.
    Future<List<List<MediaItem>>> fetchPlexFavorites() async {
      if (!includeFavorites || !current() || matcher == null) return const [];
      final plex = _catalogSources?.connectedSources.where((s) => s.id == CatalogSourceId.plex).firstOrNull;
      if (plex == null) return const [];
      final batches = <List<MediaItem>>[];
      await for (final entries in upcomingWatchlistPages(plex, isCurrent: current)) {
        batches.addAll(
          await fetchCandidateBatches([
            for (final entry in entries)
              () async {
                final ids = ExternalIds(imdb: entry.ids.imdb, tmdb: entry.ids.tmdb, tvdb: entry.ids.tvdb);
                if (upcomingExternalIdentityKeys(ids).any(_hiddenUpcomingKeys.contains)) return const <MediaItem>[];
                try {
                  final matches = await matcher.match(entry).timeout(const Duration(seconds: 8));
                  if (!current()) return const <MediaItem>[];
                  final items = matches.items
                      .where(
                        (item) =>
                            item.kind == MediaKind.show &&
                            _multiServer.onlineServerIds.contains(item.serverId) &&
                            (hidden?.allowsItem(item) ?? true),
                      )
                      .toList();
                  startSchedules(items, favorites: true);
                  return items;
                } catch (_) {
                  return const <MediaItem>[];
                }
              },
          ]),
        );
      }
      return batches;
    }

    Future<List<MediaItem>> collectShows() async {
      Future<void> collectLibraries() async {
        if (librariesProvider.sourceLibraries.isEmpty && _multiServer.onlineServerIds.isNotEmpty) {
          await librariesProvider.loadLibraries();
        }
        if (!current()) return;
        final libraries = librariesProvider.libraries.where(
          (library) =>
              (library.kind == MediaKind.show || library.defaultBrowseKinds.contains(MediaKind.show)) &&
              library.serverId != null &&
              !(hidden?.hiddenLibraryKeys.contains(library.globalKey) ?? false) &&
              (!(hidden?.hasSourceSelection ?? false) ||
                  hidden!.selectedSourceLibraries!.contains(library.globalKey)) &&
              _multiServer.onlineServerIds.contains(library.serverId),
        );
        final lookups =
            <({MediaLibrary library, MediaServerClient client, bool favorites, MediaKind kind, bool byAirDate})>[];
        for (final library in libraries) {
          final client = _multiServer.getClientForServer(ServerId(library.serverId!));
          if (client == null) continue;
          if (includeFavorites && client.capabilities.userFavorites) {
            lookups.add((library: library, client: client, favorites: true, kind: MediaKind.show, byAirDate: false));
          }
          if (includeWatched) {
            lookups.add((
              library: library,
              client: client,
              favorites: false,
              kind: MediaKind.episode,
              byAirDate: false,
            ));
            // A recent episode also matters when its play timestamp is stale or missing.
            lookups.add((library: library, client: client, favorites: false, kind: MediaKind.episode, byAirDate: true));
            lookups.add((library: library, client: client, favorites: false, kind: MediaKind.show, byAirDate: false));
          }
        }
        final batches = await fetchCandidateBatches([
          for (final (:library, :client, :favorites, :kind, :byAirDate) in lookups)
            () => fetchLibraryCandidates(library, client, favorites: favorites, kind: kind, byAirDate: byAirDate),
        ]);
        for (final (index, batch) in batches.indexed) {
          (lookups[index].favorites ? favoriteBatches : watchedBatches).add(batch);
        }
      }

      final cached = _upcomingCandidates;
      if (cached != null && now.difference(cached.at) < _upcomingRefreshInterval) {
        favoriteBatches.add(cached.favorites);
        watchedBatches.add(cached.watched);
      } else {
        final localHistoryBatches = watchedBatches.length;
        List<List<MediaItem>> plexFavoriteBatches = const [];
        await Future.wait<void>([
          collectLibraries(),
          fetchPlexFavorites().then((batches) {
            plexFavoriteBatches = batches;
          }),
        ]);
        if (!current()) return const [];
        favoriteBatches.addAll(plexFavoriteBatches);
        _upcomingCandidates = (
          at: now,
          favorites: interleaveUpcomingLibraries(favoriteBatches),
          watched: interleaveUpcomingLibraries(
            watchedBatches.skip(localHistoryBatches).toList(),
            recency: recentWatchedEpisodes,
          ),
        );
      }
      final favorites = interleaveUpcomingLibraries(favoriteBatches);
      final watched = interleaveUpcomingLibraries(watchedBatches, recency: recentWatchedEpisodes);
      appLogger.d('Upcoming Episodes: ${favorites.length} favorite shows, ${watched.length} watched shows');
      return choice == UpcomingEpisodesSource.watchedFavorites
          ? upcomingShowCandidates(
              source: choice,
              favorites: favorites.map((item) => _watchState?.apply(item) ?? item),
              watched: watched,
            )
          : interleaveUpcomingLibraries([if (includeFavorites) favorites, if (includeWatched) watched]);
    }

    final remainingShows = collectShows();
    final source = _upcomingSource ??= CinemetaCatalogSource();
    final tmdb = _catalogSources?.tmdbSource;
    final seerr = tmdb == null ? _catalogSources?.seerrSource?.client : null;
    final loader = _upcomingLoader ??= UpcomingEpisodesLoader(
      fetchSchedule: (show) async {
        if (!mounted || _homeLayout?.layout.upcomingEpisodesEnabled != true || show.serverId == null) return null;
        final client = _multiServer.getClientForServer(ServerId(show.serverId!));
        if (client == null) return null;
        final token = _upcomingGeneration;
        var activeRequest = true;
        try {
          final result = await fetchUpcomingShowSchedule(
            show: show,
            client: client,
            source: source,
            tmdb: tmdb,
            seerr: seerr,
            cache: _showSchedules,
            isHidden: (ids) => _isUpcomingShowHidden(show, ids),
            isCurrent: () =>
                activeRequest &&
                mounted &&
                token == _upcomingGeneration &&
                _homeLayout?.layout.upcomingEpisodesEnabled == true &&
                identical(client, _multiServer.getClientForServer(ServerId(show.serverId!))),
          ).timeout(UpcomingEpisodesLoader.timeout - const Duration(milliseconds: 100));
          if (debugLoggingEnabled) {
            final now = DateTime.now();
            final today = DateTime(now.year, now.month, now.day);
            final upcoming = result?.schedule.episodes.any((episode) => episode.airsOnOrAfter(today)) ?? false;
            appLogger.d(
              'Upcoming schedule for ${show.displayTitle}: ${result == null
                  ? 'unavailable'
                  : upcoming
                  ? 'dated'
                  : 'no upcoming date'}',
            );
          }
          return result;
        } finally {
          activeRequest = false;
        }
      },
    );
    final List<MediaItem> results;
    try {
      results = await loader.load(
        enabled: true,
        shows: const [],
        earlyShows: earlyShows.stream,
        remainingShows: remainingShows,
        isHidden: _isUpcomingShowHidden,
        readLibraryEpisodes: (show, episodes) {
          final ids = libraryItemExternalIds(show);
          return _readUpcomingLibraryEpisodes(show, episodes, () => current() && !_isUpcomingShowHidden(show, ids));
        },
        applyWatchState: _watchState?.apply,
        onProgress: (items) {
          if (!replaceSnapshot && current()) _publishUpcomingResults(items);
        },
      );
    } finally {
      unawaited(earlyShows.close());
    }
    if (!current()) return;
    appLogger.d('Upcoming Episodes: ${results.length} release groups');
    _upcomingLoadedAt = DateTime.now();
    _upcomingNeedsRefresh = false;
    _publishUpcomingResults(results);
  }

  Future<List<MediaItem>> _readUpcomingLibraryEpisodes(
    MediaItem show,
    List<ScheduledEpisode> episodes,
    bool Function() current,
  ) async {
    final client = _getMediaClientForItem(show);
    if (client == null) return const [];
    final wanted = {for (final episode in episodes) (episode.season, episode.number)};
    final found = <MediaItem>[];
    final abort = AbortController();
    final deadline = Timer(const Duration(seconds: 5), abort.abort);
    try {
      var offset = 0;
      while (current() && !abort.isAborted) {
        final page = await client.fetchPlayableDescendantsPage(show.id, start: offset, size: 200, abort: abort);
        if (!current() || !identical(client, _getMediaClientForItem(show))) return const [];
        for (final item in page.items) {
          if (item.kind != MediaKind.episode ||
              item.grandparentId != show.id ||
              (item.serverId != null && item.serverId != show.serverId) ||
              (item.libraryId != null && show.libraryId != null && item.libraryId != show.libraryId)) {
            continue;
          }
          final season = item.parentIndex;
          final number = item.index;
          if (season != null && number != null && wanted.contains((season, number))) {
            found.add(item.copyWith(serverId: show.serverId, libraryId: item.libraryId ?? show.libraryId));
          }
        }
        offset += page.items.length;
        if (page.items.isEmpty || offset >= page.totalCount) break;
      }
    } catch (error) {
      appLogger.d('Upcoming episode watch state unavailable', error: error);
    } finally {
      deadline.cancel();
      abort.abort();
    }
    return found;
  }

  void _onUpcomingWatchEvent(WatchStateEvent event) {
    final loader = _upcomingLoader;
    if (loader == null ||
        _homeLayout?.layout.upcomingEpisodesEnabled != true ||
        _activeProfile?.activeId != _homeLayout?.profileId ||
        _activeProfile?.isBinding == true ||
        KidsProfileService.instance.isActiveKids ||
        (event.changeType != WatchStateChangeType.watched && event.changeType != WatchStateChangeType.unwatched)) {
      return;
    }
    final client = _multiServer.getClientForServer(event.serverId);
    if (client == null || (event.cacheServerId != null && client.cacheServerId != event.cacheServerId)) return;
    final episode = event.episode;
    final episodeChanged = episode != null && (_hiddenLibraries?.allowsItem(episode) ?? true);
    if (episodeChanged) {
      loader.rememberEpisodeChange(episode.withWatchedFlag(event.isNowWatched == true));
    }
    final rows = loader.refreshWatchState();
    if (rows != null) _publishUpcomingResults(rows, holdWhileViewing: !(episodeChanged && PlatformDetector.isTV()));
  }

  void _publishUpcomingResults(List<MediaItem> items, {bool holdWhileViewing = true}) {
    _pendingUpcomingResults = items.where(_isVisibleUpcomingItem).toList();
    _flushUpcomingResults(holdWhileViewing: holdWhileViewing);
  }

  bool _isUpcomingShowHidden(MediaItem show, ExternalIds ids) =>
      _hiddenUpcomingKeys.isNotEmpty && upcomingIdentityKeys(show, ids).any(_hiddenUpcomingKeys.contains);

  bool _isVisibleUpcomingItem(MediaItem item) {
    final keys = item.raw?['upcomingIdentityKeys'];
    return !_hiddenUpcomingKeys.contains(item.raw?['upcomingShowKey']) &&
        !(keys is List<String> && keys.any(_hiddenUpcomingKeys.contains));
  }

  void _flushUpcomingResults({bool holdWhileViewing = true}) {
    final pending = _pendingUpcomingResults;
    if (pending == null || !mounted) return;
    if (holdWhileViewing &&
        _isTabVisible &&
        _appForeground &&
        _dashboardKey.currentState?.shouldHoldUpcomingResults == true) {
      return;
    }
    _pendingUpcomingResults = null;
    setState(() => _upcoming = pending);
  }

  void _openHomeLayout() => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const HomeLayoutScreen()));

  Future<void> _hideUpcoming(MediaItem item) async {
    final key = item.raw?['upcomingShowKey'];
    final provider = _homeLayout;
    if (key is! String || provider == null) return;
    final show = item.raw?['upcomingShow'];
    if (show is! MediaItem) return;
    final title = show.displayTitle;
    final client = _getMediaClientForItem(show);
    final hide = await showScopedDialog<bool>(
      context: context,
      tvLayout: TvSurfaceLayout.compact,
      builder: (dialog) => AlertDialog(
        scrollable: true,
        title: Text(t.homeLayout.hideUpcoming),
        content: Row(
          children: [
            if (show.thumbPath != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: OptimizedMediaImage(
                  client: client,
                  imagePath: show.thumbPath,
                  width: 64,
                  height: 96,
                  imageType: ImageType.poster,
                ),
              ),
              const SizedBox(width: 16),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(title, style: Theme.of(dialog).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(t.homeLayout.upcomingRestoreHint, style: Theme.of(dialog).textTheme.bodyMedium),
                ],
              ),
            ),
          ],
        ),
        actions: [
          DialogActionButton(label: t.common.cancel, onPressed: () => Navigator.pop(dialog, false)),
          DialogActionButton(
            autofocus: true,
            isPrimary: true,
            label: t.homeLayout.hideUpcoming,
            icon: const Icon(Symbols.visibility_off_rounded),
            onPressed: () => Navigator.pop(dialog, true),
          ),
        ],
      ),
    );
    if (hide != true || !mounted || _pendingUpcomingHides.contains(key)) return;
    setState(() => _pendingUpcomingHides = {..._pendingUpcomingHides, key});
    try {
      final keys = item.raw?['upcomingIdentityKeys'];
      await provider.setUpcomingHidden(key, title: title, identityKeys: keys is List<String> ? keys : const []);
    } catch (_) {
      if (mounted) showErrorDialogNow(context, t.homeLayout.saveFailed);
    } finally {
      if (mounted) setState(() => _pendingUpcomingHides = {..._pendingUpcomingHides}..remove(key));
    }
  }

  /// Mirror provider changes into this state's UI concerns: rebuild and apply
  /// pending content focus.
  /// Everything the build reads from the provider (list identities — the
  /// provider replaces lists on change — plus the scalar flags). Notifies
  /// that leave this unchanged (e.g. a watch-state-driven Continue Watching
  /// refresh that found nothing new) skip the setState so the whole screen —
  /// dashboard included — is not rebuilt for nothing.
  (List<MediaItem>, List<MediaHub>, bool, bool, bool, String?) get _renderSignature =>
      (_onDeck, _hubs, _hasMoreContinueWatching, _isLoading, _areHubsLoading, _discover.errorMessage);

  (List<MediaItem>, List<MediaHub>, bool, bool, bool, String?)? _seenRenderSignature;

  void _onDiscoverChanged() {
    if (!mounted) return;
    _scheduleKidsShelves();
    _scheduleUpcoming();
    _trending?.updateLibraryItems(_hubs.expand((hub) => hub.items));
    final generation = _discover.loadGeneration;
    final isNewLoad = generation != _seenLoadGeneration;
    _seenLoadGeneration = generation;
    final signature = _renderSignature;
    final renderChanged = isNewLoad || signature != _seenRenderSignature;
    _seenRenderSignature = signature;

    if (renderChanged) {
      setState(() {});
    }
    _startStudiosWhenHomeReady();
    _schedulePersonalSpotlight();
    _applyPendingTvBrowseRailFocus();

    // On initial load, focus content so the user doesn't start on the toolbar
    if (!_initialLoadComplete) {
      if (PlatformDetector.isTV() && (_onDeck.isNotEmpty || _hubs.isNotEmpty)) {
        _initialLoadComplete = true;
        // A late first playable row must not re-arm an already abandoned
        // content claim after the user has moved to another destination.
        if (_railClaimAbandoned) return;
        _focusDashboardContentWhenReady();
      }
    }
  }

  @override
  void dispose() {
    unawaited(_upcomingWatchSubscription.cancel());
    FocusManager.instance.removeListener(_flushUpcomingResults);
    _kidsShelfAbort?.abort();
    _upcomingGeneration++;
    _upcomingTimer?.cancel();
    _upcomingExpiry?.cancel();
    _upcomingLoader?.cancel();
    _upcomingSource?.dispose();
    _personalSpotlightTimer?.cancel();
    _favoriteSnapshot?.cancelBackground();
    _homeTaste?.cancelPending();
    _catalogSources?.removeListener(_onCatalogSourcesChanged);
    _showSchedules?.removeListener(_onDetailScheduleChanged);
    _watchState?.removeListener(_onFavoriteWatchStateChanged);
    _studios?.removeListener(_onStudiosChanged);
    _homeLayout?.removeListener(_onHomeLayoutChanged);
    _activeProfile?.removeListener(_onHomeLayoutChanged);
    _hiddenLibraries?.removeListener(_onHomeLayoutChanged);
    _multiServer.removeOnlineServersListener(_onHomeServersChanged);
    _discover.removeListener(_onDiscoverChanged);
    _trending?.removeListener(_onHomeLayoutChanged);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _appForeground = state == AppLifecycleState.resumed;
    if (!_appForeground) {
      _scheduleUpcoming();
      _flushUpcomingResults();
      _personalSpotlightTimer?.cancel();
      _personalSpotlightTimer = null;
      _favoriteSnapshot?.cancelBackground();
      _homeTaste?.cancelPending();
    }
    if (state == AppLifecycleState.resumed) {
      _scheduleKidsShelves(refresh: true);
      unawaited(_refreshParentPicks());
      _scheduleUpcoming();
      _refreshMdblistHomeIfStale();
      // Stale hubs refetch on every resume — cheap timestamp check, and a
      // desktop window-focus gain after hours away should refresh too.
      final startedFullPass = _discover.refreshIfStale();
      // Refresh continue watching on mobile only
      // (on desktop, "resumed" fires on every window focus gain)
      if (!startedFullPass && (Platform.isIOS || Platform.isAndroid)) {
        unawaited(_discover.refreshContinueWatching(coalesce: true));
      }
      _schedulePersonalSpotlight();
      _startStudiosWhenHomeReady();
    }
  }

  @override
  void onTabHidden() {
    _isTabVisible = false;
    _scheduleUpcoming();
    _flushUpcomingResults();
    _personalSpotlightTimer?.cancel();
    _personalSpotlightTimer = null;
    _favoriteSnapshot?.cancelBackground();
    _homeTaste?.cancelPending();
    _dashboardKey.currentState?.setPreviewActive(false);
    _pendingDashboardContentFocus = false;
  }

  @override
  void onTabShown() => _showHome(resetShelves: true);

  void onRouteShown() => _showHome(resetShelves: false);

  void _showHome({required bool resetShelves}) {
    _isTabVisible = true;
    _scheduleKidsShelves(refresh: true);
    unawaited(_refreshParentPicks());
    _scheduleUpcoming();
    _refreshMdblistHomeIfStale();
    _dashboardKey.currentState?.setPreviewActive(true);
    if (PlatformDetector.isMobile(context)) _dashboardKey.currentState?.resetMobileShelves();
    if (resetShelves && PlatformDetector.isTV()) _dashboardKey.currentState?.resetTvShelves();
    _discover.refreshIfStale();
    _trending?.ensureFresh();
    _startStudiosWhenHomeReady();
    _schedulePersonalSpotlight();
  }

  @override
  void scrollHomeToTop() => _dashboardKey.currentState?.scrollToTop();
  void openKidsWorlds() => _dashboardKey.currentState?.openKidsWorlds();

  bool focusStudio(String key) => _dashboardKey.currentState?.focusStudio(key) ?? false;

  @override
  void focusActiveTabIfReady() {
    if (!PlatformDetector.isTV()) {
      _dashboardKey.currentState?.requestContentFocus();
      return;
    }
    _focusDashboardContentWhenReady();
  }

  @override
  void manualRefresh() => unawaited(_refreshFromToolbar());

  Future<void> _refreshFromToolbar() async {
    _kidsShelfLoadedAt = null;
    _scheduleKidsShelves(refresh: true);
    unawaited(_refreshParentPicks(force: true));
    if (_showsHomeStudios) _studios?.refresh();
    _homeTaste?.invalidate();
    _homeCatalogScope = null;
    _scheduleHomeCatalog();
    final homeRefresh = _discover.refreshNow();
    await _trending?.refresh(force: true);
    final outcome = await homeRefresh;
    if (!mounted) return;
    switch (outcome) {
      case DiscoverRefreshOutcome.failed:
        await showErrorDialog(context, t.errors.unableToLoad(context: t.discover.title));
      case DiscoverRefreshOutcome.degraded:
        appLogger.w('Discover refresh completed with partial server failures');
      case DiscoverRefreshOutcome.cancelled:
      case DiscoverRefreshOutcome.refreshed:
        break;
    }
  }

  // Public method to refresh content (for normal navigation)
  @override
  void refresh() {
    _scheduleKidsShelves(refresh: true);
    unawaited(_refreshParentPicks());
    _trending?.ensureFresh();
    // A stale-resume refresh must also refetch the home hubs; otherwise new
    // server-side media never appears until a restart. When fresh,
    // only Continue Watching refetches — one on-deck call, zero hub calls.
    if (_discover.refreshIfStale()) return;
    unawaited(_discover.refreshContinueWatching(coalesce: true));
  }

  // Public method to fully reload all content (for profile switches)
  @override
  void fullRefresh() {
    unawaited(_discover.load());
  }

  @override
  void primeRefresh() {
    // `initState` already fired `load()`. On cold start that pass is still
    // running when the online-entry hook primes the tab, and asking again only
    // queues an identical trailing pass — the whole home fan-out twice.
    // When nothing is in flight (reconnect-from-offline, a first pass that
    // gave up because no server was online yet, or one skipped because the
    // profile was still binding) a real refresh is still owed.
    if (_discover.isLoadInFlight) return;
    fullRefresh();
  }

  /// Whether the loaded hubs span more than one connected server.
  bool _hubsSpanMultipleServers() {
    final serverIds = _hubs.where((hub) => hub.serverId != null).map((hub) => hub.serverId).toSet();
    return serverIds.length > 1;
  }

  Future<void> _handleLogout() async {
    await confirmAndLogoutAllProfiles(context);
  }

  void _handleSwitchProfile(BuildContext context) {
    Navigator.of(
      context,
      rootNavigator: true,
    ).push(MaterialPageRoute(builder: (context) => const ProfileSwitchScreen()));
  }

  void _handleOpenSettings(BuildContext context) {
    final mainScope = MainScreenFocusScope.of(context, listen: false);
    if (mainScope != null) {
      mainScope.openSettings?.call();
      return;
    }

    Navigator.push(context, buildSettingsRoute());
  }

  /// Build the [FocusableAction] wrapping the user menu.
  /// Pulls live state from [ActiveProfileProvider]; d-pad and tap paths share
  /// the same menu entries.
  FocusableAction _buildUserMenuAction(BuildContext context) {
    final activeProvider = context.watch<ActiveProfileProvider>();
    final active = activeProvider.active;

    return FocusableAction(
      debugLabel: 'HomeProfile',
      onPressed: _switchingProfile ? null : () => _userMenuKey.currentState?.showButtonMenu(focusFirstItem: true),
      child: AppMenuButton<String>(
        key: _userMenuKey,
        enabled: !_switchingProfile,
        icon: active != null
            ? ProfileAvatar(profile: active, size: 32, avatarUrl: activeProvider.avatarUrlFor(active.id))
            : AppIcon(
                Symbols.account_circle_rounded,
                fill: 1,
                size: 32,
                color: Theme.of(context).colorScheme.onSurface,
              ),
        tooltip: t.profiles.sectionTitle,
        adaptiveSheet: true,
        anchorAlignment: AppMenuAnchorAlignment.end,
        onSelected: (value) => unawaited(_handleUserMenuAction(context, value)),
        entriesBuilder: (context) => buildProfileMenuEntries(
          provider: activeProvider,
          isKids: KidsProfileService.instance.isActiveKids,
          showDownloads: PlatformDetector.isMobile(context),
          showLiveTv:
              PlatformDetector.isMobile(context) &&
              _multiServer.hasLiveTv &&
              SettingsService.instance.read(SettingsService.showLiveTvTab),
          showWatchTogether: true,
          showCustomizeHome: _homeLayout?.profileId != null,
          showDirectProfiles: !PlatformDetector.isMobile(context),
        ),
      ),
    );
  }

  Future<void> _handleUserMenuAction(BuildContext context, String value) async {
    if (_switchingProfile) return;
    if (value == 'together') {
      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const WatchTogetherScreen()));
      return;
    }
    if (value == 'activity') {
      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ScreenTimeScreen()));
      return;
    }
    if (value == 'sources') {
      final id = context.read<ActiveProfileProvider>().activeId;
      if (id != null) {
        await Navigator.of(context).push(MaterialPageRoute(builder: (_) => SourceLibrariesScreen(profileId: id)));
      }
      return;
    }
    if (value == 'downloads') {
      await Navigator.of(context).push(DownloadsScreen.route());
      return;
    }
    if (value == 'live_tv') {
      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const LiveTvScreen()));
      return;
    }
    if (value == 'logout') {
      unawaited(_handleLogout());
      return;
    }
    if (value == 'remove_current_profile') {
      await confirmAndRemoveCurrentProfile(context);
      return;
    }
    if (value == 'switch_profile') {
      _handleSwitchProfile(context);
      return;
    }
    if (value == 'manage_profiles') {
      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const FamilySettingsScreen()));
      return;
    }
    if (value == 'customize_home') {
      _openHomeLayout();
      return;
    }
    if (value == 'settings') {
      _handleOpenSettings(context);
      return;
    }
    if (value.startsWith('profile:')) {
      final id = value.substring('profile:'.length);
      final active = context.read<ActiveProfileProvider>();
      final target = active.profiles.where((p) => p.id == id).firstOrNull;
      if (target == null) return;
      await _switchProfileFromMenu(target);
    }
  }

  Future<void> _switchProfileFromMenu(Profile profile) async {
    if (_switchingProfile) return;
    setState(() => _switchingProfile = true);
    try {
      await switchProfileFromUi(context, profile);
    } finally {
      if (mounted) {
        setState(() => _switchingProfile = false);
      }
    }
  }

  Widget _buildOverlaidAppBar() {
    if (PlatformDetector.isTV() && !PlatformDetector.isDesktopOS()) return const SizedBox.shrink();
    final kids = KidsProfileService.instance;
    if (kids.useKidsTheme && PlatformDetector.isMobile(context)) {
      if (PlatformDetector.isLandscapeTablet(context)) return const SizedBox.shrink();
      return const KidsProfileMenu();
    }
    if (KidsProfileService.instance.isActiveKids) {
      return FocusableActionBar(
        key: _actionBarKey,
        onNavigateDown: _focusContentFromAppBar,
        actions: [_buildUserMenuAction(context)],
      );
    }
    if (PlatformDetector.isMobile(context)) {
      return Row(
        children: [
          Expanded(child: Text(t.common.home, style: Theme.of(context).textTheme.titleLarge)),
          Consumer<WatchTogetherProvider>(
            builder: (context, watchTogether, _) => FocusableActionBar(
              key: _actionBarKey,
              onNavigateDown: _focusContentFromAppBar,
              actions: [
                FocusableAction(
                  debugLabel: 'MobileHomeMore',
                  onPressed: () => _mobileHomeMenuKey.currentState?.showButtonMenu(focusFirstItem: true),
                  child: AppMenuButton<String>(
                    key: _mobileHomeMenuKey,
                    icon: const AppIcon(Symbols.more_horiz_rounded),
                    tooltip: t.titlePage.more,
                    adaptiveSheet: true,
                    onSelected: (value) => unawaited(_handleMobileHomeAction(value)),
                    entriesBuilder: (_) => [
                      if (_homeLayout?.profileId != null)
                        AppMenuItem(
                          value: 'layout',
                          icon: Symbols.dashboard_customize_rounded,
                          label: t.homeLayout.title,
                        ),
                      const AppMenuDivider(),
                      AppMenuItem(value: 'refresh', icon: Symbols.refresh_rounded, label: t.common.refresh),
                    ],
                  ),
                ),
                if (watchTogether.isInSession)
                  FocusableAction(
                    debugLabel: 'MobileHomeWatchTogether',
                    onPressed: () => unawaited(_handleUserMenuAction(context, 'together')),
                    child: IconButton(
                      key: const ValueKey('mobile_home_watch_together'),
                      tooltip: t.watchTogether.title,
                      onPressed: () => unawaited(_handleUserMenuAction(context, 'together')),
                      icon: AppIcon(
                        watchTogether.isReconnecting ? Symbols.sync_rounded : Symbols.group_rounded,
                        fill: 1,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                _buildUserMenuAction(context),
              ],
            ),
          ),
        ],
      );
    }
    final colorScheme = Theme.of(context).colorScheme;
    final foregroundColor = colorScheme.onSurface;
    final bar = Row(
      children: [
        const Spacer(),
        // TV only: a fullscreen leanback app hides the system clock, while a
        // phone status bar and a desktop menu bar already show one.
        if (PlatformDetector.isTV()) ...[
          SystemClock(
            style: Theme.of(context).textTheme.titleMedium?.copyWith(color: foregroundColor, fontWeight: .w500),
          ),
          const SizedBox(width: 12),
        ],
        Consumer<WatchTogetherProvider>(
          builder: (context, watchTogether, _) {
            void openWatchTogether() =>
                Navigator.push(context, MaterialPageRoute(builder: (_) => const WatchTogetherScreen()));
            return FocusableActionBar(
              key: _actionBarKey,
              onNavigateLeft: _navigateToSidebar,
              onNavigateDown: _focusContentFromAppBar,
              onNavigateUp: _navigateToSidebar,
              actions: [
                FocusableAction(icon: Symbols.refresh_rounded, iconColor: foregroundColor, onPressed: manualRefresh),
                if (_homeLayout?.profileId != null)
                  FocusableAction(
                    onPressed: _openHomeLayout,
                    child: IconButton(
                      icon: AppIcon(Symbols.dashboard_customize_rounded, color: foregroundColor),
                      tooltip: t.homeLayout.title,
                      onPressed: _openHomeLayout,
                    ),
                  ),
                // Watch Together
                FocusableAction(
                  onPressed: openWatchTogether,
                  child: Stack(
                    children: [
                      IconButton(
                        icon: AppIcon(
                          Symbols.group_rounded,
                          fill: watchTogether.isInSession ? 1 : 0,
                          color: watchTogether.isInSession ? colorScheme.primary : foregroundColor,
                        ),
                        onPressed: openWatchTogether,
                        tooltip: t.watchTogether.title,
                      ),
                      if (watchTogether.isInSession && watchTogether.participantCount > 1)
                        Positioned(
                          top: 6,
                          right: 6,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                            decoration: BoxDecoration(
                              color: colorScheme.primary,
                              borderRadius: const BorderRadius.all(Radius.circular(8)),
                            ),
                            child: Text(
                              '${watchTogether.participantCount}',
                              style: TextStyle(color: colorScheme.onPrimary, fontSize: 10, fontWeight: .bold),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                // Server Tasks — Plex-only (`/activities` API has no
                // Jellyfin equivalent), hide the button entirely on
                // Jellyfin-only profiles so the chrome doesn't show
                // a permanently empty popover.
                if (PlatformDetector.isDesktop(context) &&
                    context.select<MultiServerProvider, bool>((p) => p.hasOnlinePlexServers))
                  FocusableAction(
                    onPressed: () => _serverActivitiesButtonKey.currentState?.togglePanel(),
                    child: ServerActivitiesButton(key: _serverActivitiesButtonKey),
                  ),
                // User menu — profiles + sign out
                _buildUserMenuAction(context),
              ],
            );
          },
        ),
      ],
    );
    return bar;
  }

  @override
  Widget build(BuildContext context) {
    return SettingsBuilder(
      prefs: const [
        SettingsService.showServerNameOnHubs,
        SettingsService.showHeroSection,
        SettingsService.homeHeroSize,
        SettingsService.homePosterSize,
        SettingsService.fireStickMode,
        SettingsService.visualEffects,
        SettingsService.hideSpoilers,
        SettingsService.libraryDensity,
        SettingsService.episodePosterMode,
        SettingsService.homeEpisodeThumbnails,
      ],
      builder: (context) => _buildContent(context),
    );
  }

  Widget _buildContent(BuildContext context) {
    final content = _buildHomeContent(context);
    return PlatformDetector.isMobile(context)
        ? RefreshIndicator(onRefresh: _refreshFromToolbar, child: content)
        : content;
  }

  Future<void> _handleMobileHomeAction(String value) async {
    switch (value) {
      case 'studios':
        await Navigator.of(context).push(studioRoute(context));
      case 'refresh':
        await _refreshFromToolbar();
      case 'layout':
        _openHomeLayout();
    }
  }

  Widget _buildHomeContent(BuildContext context) => _buildDashboard(context);

  // Retained for compatibility with the existing picker code; no Home entry opens it.
  // ignore: unused_element
  void _openTonight() {
    final owner = _homeLayout?.profileId;
    if (owner == null ||
        _activeProfile?.activeId != owner ||
        _activeProfile?.isBinding == true ||
        KidsProfileService.instance.isActiveKids) {
      return;
    }
    final libraries = context.read<LibrariesProvider>();
    bool current() =>
        mounted &&
        _activeProfile?.activeId == owner &&
        _activeProfile?.isBinding != true &&
        !KidsProfileService.instance.isActiveKids;
    bool visible(MediaItem item) =>
        current() &&
        _multiServer.onlineServerIds.contains(item.serverId) &&
        (_hiddenLibraries?.allowsItem(item) ?? true);
    final genresByLibrary = <String, Map<String, ({String title, String value})>>{};
    unawaited(
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (pickerContext) => TonightPicksScreen(
            isCurrent: current,
            visible: visible,
            resolveClient: (item) => current() ? _getMediaClientForItem(item) : null,
            onDetails: (item) => navigateToMediaItemDetails(pickerContext, item, onRefresh: _discover.updateItem),
            onPlay: (item) async {
              final refresh = await navigateToVideoPlayer(
                pickerContext,
                metadata: item,
                isLaunchCurrent: () => pickerContext.mounted && visible(item),
              );
              if (refresh == true && current()) await _discover.updateItem(item);
            },
            loadGenres: () async {
              final sources = await _tonightLibraries(libraries, current);
              final names = <String, String>{};
              var failed = false;
              for (var start = 0; start < sources.length && current(); start += 3) {
                await Future.wait(
                  sources.skip(start).take(3).map((library) async {
                    final client = _multiServer.getClientForServer(ServerId(library.serverId!));
                    if (client == null || client.isOfflineMode) return;
                    try {
                      final facets = genresByLibrary[library.globalKey] ?? await _tonightGenres(client, library);
                      if (!current()) return;
                      genresByLibrary[library.globalKey] = facets;
                      for (final entry in facets.entries) {
                        names.putIfAbsent(entry.key, () => entry.value.title);
                      }
                    } catch (e) {
                      failed = true;
                      appLogger.d('Tonight genre lookup failed', error: e);
                    }
                  }),
                );
              }
              if (failed && names.isEmpty) throw StateError('Genre lookup failed');
              return names;
            },
            load: (abort, genres) => _loadTonight(libraries, current, abort, genres, genresByLibrary),
          ),
        ),
      ),
    );
  }

  Future<List<MediaLibrary>> _tonightLibraries(LibrariesProvider libraries, bool Function() current) async {
    await _hiddenLibraries?.ensureInitialized();
    if (!current()) return [];
    if (libraries.sourceLibraries.isEmpty) await libraries.loadLibraries();
    if (!current()) return [];
    final selected = _hiddenLibraries?.selectedSourceLibraries;
    final hidden = _hiddenLibraries?.hiddenLibraryKeys ?? const <String>{};
    final online = _multiServer.onlineServerIds.toSet();
    return libraries.sourceLibraries
        .where(
          (library) =>
              !library.hidden &&
              !library.isShared &&
              online.contains(library.serverId) &&
              !hidden.contains(library.globalKey) &&
              (selected?.contains(library.globalKey) ?? true) &&
              (library.kind == MediaKind.movie ||
                  library.defaultBrowseKinds.contains(MediaKind.movie) ||
                  (library.kind == MediaKind.unknown && library.defaultBrowseKinds.isEmpty)),
        )
        .toList();
  }

  Future<Map<String, ({String title, String value})>> _tonightGenres(
    MediaServerClient client,
    MediaLibrary library,
  ) async {
    final values = client is PlexClient
        ? await client.getFilterValues('/library/sections/${Uri.encodeComponent(library.id)}/genre?type=1')
        : (await client.fetchLibraryFiltersWithValues(
                library.id,
                libraryKind: MediaKind.movie,
              )).cachedValues[MediaFilterField.genre] ??
              const <MediaFilterValue>[];
    return {
      for (final option in values)
        if (option.title.trim().isNotEmpty && option.key.isNotEmpty)
          tonightGenreKey(option.title): (
            title: option.title.trim(),
            value: client is PlexClient ? libraryFilterValueId(option.key, MediaFilterField.genre) : option.key,
          ),
    };
  }

  Future<({List<MediaItem> items, bool incomplete})> _loadTonight(
    LibrariesProvider libraries,
    bool Function() current,
    AbortController abort,
    Set<String> genres,
    Map<String, Map<String, ({String title, String value})>> genresByLibrary,
  ) async {
    final sources = await _tonightLibraries(libraries, current);
    final items = <MediaItem>[];
    var incomplete = libraries.errorMessage != null;
    // shortcut: sample one random page per library to keep the picker quick on TV;
    // add targeted paging if people need exhaustive results for narrow filters.
    const query = LibraryQuery(
      kind: MediaKind.movie,
      includeMovieIdentity: true,
      sort: LibrarySort(field: 'random', direction: LibrarySortDirection.ascending),
      filters: [
        LibraryFilter(field: MediaFilterField.unwatched, values: ['1']),
      ],
      limit: 100,
    );
    for (var start = 0; start < sources.length && current() && !abort.isAborted; start += 3) {
      await Future.wait(
        sources.skip(start).take(3).map((library) async {
          final client = _multiServer.getClientForServer(ServerId(library.serverId!));
          if (client == null || client.isOfflineMode) {
            incomplete = true;
            return;
          }
          try {
            var facets = genresByLibrary[library.globalKey];
            if (genres.isNotEmpty && facets == null) {
              try {
                facets = await _tonightGenres(client, library);
                if (!current() || abort.isAborted) return;
                genresByLibrary[library.globalKey] = facets;
              } catch (e) {
                if (!current() || abort.isAborted) return;
                // Try an unfiltered page and verify its genres locally.
                appLogger.d('Tonight genre lookup failed', error: e);
              }
            }
            final genreValues = {for (final genre in genres) ?facets?[genre]?.value};
            if (genres.isNotEmpty && facets != null && genreValues.isEmpty) return;
            final page = await client.fetchLibraryPagedContent(
              library.id,
              query: genreValues.isEmpty
                  ? query
                  : query.copyWith(
                      filters: [
                        ...query.filters,
                        LibraryFilter(field: MediaFilterField.genre, values: genreValues.toList()),
                      ],
                    ),
              abort: abort,
            );
            if (!current() || abort.isAborted) return;
            incomplete |= page.totalCount > page.items.length;
            items.addAll(
              page.items
                  .where((item) => item.kind == MediaKind.movie)
                  .map(
                    (item) => item.copyWith(
                      serverId: library.serverId,
                      serverName: library.serverName,
                      libraryId: item.libraryId ?? library.id,
                    ),
                  ),
            );
          } catch (e) {
            if (!abort.isAborted) {
              incomplete = true;
              appLogger.d('Tonight movie lookup failed', error: e);
            }
          }
        }),
      );
    }
    return (items: items..shuffle(), incomplete: incomplete);
  }

  Widget _buildDashboard(BuildContext context) => Stack(
    children: [
      Positioned.fill(
        child: HomeDashboard(
          key: _dashboardKey,
          kidsStyle: KidsProfileService.instance.useKidsTheme
              ? KidsStyle(maxAge: KidsProfileService.instance.ageFor(KidsProfileService.instance.activeId!))
              : null,
          kidsName: context.read<ActiveProfileProvider>().active?.displayName,
          onKidsBrowse: widget.onKidsBrowse,
          worldsShell: widget.worldsShell,
          onReadyRequests:
              context.select<SeerrRequestsProvider?, bool>((requests) => requests?.ready.isNotEmpty ?? false)
              ? () => openSeerrRequests(context, readyOnly: true)
              : null,
          newReadyRequests: context.select<SeerrRequestsProvider?, int>((requests) => requests?.unopenedCount ?? 0),
          active: _isTabVisible,
          rows: KidsProfileService.instance.isActiveKids ? [..._currentKidsRows, ..._rows] : _rows,
          onKidsReplay: (item) {
            final kids = KidsProfileService.instance;
            final owner = kids.activeId;
            final generation = _activeProfile?.identityMutationGeneration;
            bool current() =>
                mounted &&
                kids.isActiveKids &&
                kids.activeId == owner &&
                _activeProfile?.activeId == owner &&
                _activeProfile?.identityMutationGeneration == generation &&
                _activeProfile?.isBinding != true &&
                kids.allows(item);
            if (!current()) return;
            unawaited(
              navigateToVideoPlayer(
                context,
                metadata: item.copyWith(viewOffsetMs: 0),
                initialPosition: Duration.zero,
                resolveWatchState: false,
                explicitStartPolicy: true,
                isLaunchCurrent: current,
              ),
            );
          },
          onStudioTap: _openStudio,
          lookupStudio: (key, abort) => _studios?.previewStudio(key, abort) ?? Future.value(const []),
          onStudioFocus: (item) {
            final key = item.raw?['customStudio'];
            if (key is String) _studios?.warmStudio(key);
          },
          onDeck: _onDeck,
          onUpcomingLongPress: _hideUpcoming,
          onUpcomingViewChanged: _flushUpcomingResults,
          onlineServerIds: _multiServer.onlineServerIds.toSet(),
          favoriteSnapshot: _spotlightFavorites(context),
          viewingSignals:
              (_homeLayout?.layout.spotlightSource == HomeSpotlightSource.forYou &&
                  !KidsProfileService.instance.isActiveKids)
              ? context.watch<HomeTasteProvider?>()?.signals ?? const []
              : const [],
          spotlightSource: _homeLayout?.layout.spotlightSource ?? HomeSpotlightSource.trending,
          trendingItems: _trending?.items ?? const [],
          featureLoading:
              (_homeLayout?.layout.spotlightSource ?? HomeSpotlightSource.trending) == HomeSpotlightSource.trending &&
              (_trending?.loading ?? false),
          weeklyTrends: _trending?.usesWeeklyTrends ?? false,
          toolbar: _buildOverlaidAppBar(),
          showToolbar: !PlatformDetector.isTV() || PlatformDetector.isDesktopOS(),
          tvDockHeight: PlatformDetector.isTV() && !PlatformDetector.isDesktopOS() ? 64 : 0,
          focusMemory: _hubFocusMemory,
          resolveClient: _getMediaClientForItem,
          onPlay: (item) async {
            if (item.raw?['upcomingShow'] case final MediaItem show) {
              await navigateToMediaItemDetails(context, show, onRefresh: _discover.updateItem);
              return;
            }
            if (item.kind == MediaKind.show) {
              await _playFeaturedShow(item);
              if (mounted) {
                _homeTaste?.invalidate();
                _schedulePersonalSpotlight();
              }
              return;
            }
            final refresh = await navigateToVideoPlayer(context, metadata: item);
            if (mounted && refresh == true) await _discover.updateItem(item);
            if (mounted) {
              _homeTaste?.invalidate();
              _schedulePersonalSpotlight();
            }
          },
          onDetails: (item) => item.raw?['upcomingShow'] is MediaItem
              ? navigateToMediaItemDetails(
                  context,
                  item.raw!['upcomingShow'] as MediaItem,
                  onRefresh: _discover.updateItem,
                )
              : item.kind == MediaKind.collection || item.kind.isMusic
              ? navigateToMediaItem(context, item, onRefresh: _discover.updateItem)
              : navigateToMediaItemDetails(context, item, onRefresh: _discover.updateItem),
          onResume: (item) async {
            await navigateToMediaItem(context, item, playDirectly: true, onRefresh: _discover.updateItem);
            if (mounted) {
              _homeTaste?.invalidate();
              _schedulePersonalSpotlight();
            }
          },
          onSidebar: _navigateToSidebar,
          onToolbar: _focusTopActions,
          onRefresh: _discover.updateItem,
          onRemoveFromContinueWatching: _discover.refreshContinueWatching,
          loadMoreItems: (hub) => hub.id == homeContinueWatchingId
              ? () async {
                  final items = await _discover.loadAllContinueWatching();
                  final visible = items.where((item) => !(_homeLayout?.layout.isProgressHidden(item) ?? false));
                  return (_homeLayout?.layout.splitContinueWatching ?? false)
                      ? visible.where((item) => !isHomeNextUp(item)).toList()
                      : visible.toList();
                }
              : hub.id == homeNextUpId
              ? () async => (await _discover.loadAllContinueWatching())
                    .where((item) => isHomeNextUp(item) && !(_homeLayout?.layout.isProgressHidden(item) ?? false))
                    .toList()
              : hub.id == homePinnedCollectionsId
              ? () async => hub.items
              : hub.id.startsWith('home.mdblist:')
              ? () => _loadAllMdblistHomeItems(hub)
              : null,
          loading: _isLoading || _areHubsLoading,
          errorMessage: _errorMessage,
          onRetry: () => unawaited(_discover.load()),
          onPersonalize: _homeLayout?.profileId == null ? null : _openHomeLayout,
          showFeature: SettingsService.instance.read(SettingsService.showHeroSection),
          showServerName:
              SettingsService.instance.read(SettingsService.showServerNameOnHubs) || _hubsSpanMultipleServers(),
        ),
      ),
      if (_switchingProfile) const ProfileSwitchingOverlay(),
    ],
  );

  Future<void> _openStudio(MediaItem item) async {
    final key = item.raw?['customStudio'];
    if (key is! String || (key != 'studio-directory' && _studios?.group(key) == null)) return;
    await Navigator.of(context).push(studioRoute(context, studioKey: key == 'studio-directory' ? null : key));
    if (!mounted || !PlatformDetector.isTV()) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _isTabVisible && ModalRoute.isCurrentOf(context) == true) focusStudio(key);
    });
  }

  bool _startingKidsShow = false;
  Future<void> _playFeaturedShow(MediaItem show) async {
    if (_startingKidsShow) return;
    _startingKidsShow = true;
    final owner = KidsProfileService.instance.activeId;
    try {
      await playFeaturedVideo(context, show, resolveClient: () => _getMediaClientForItem(show));
    } catch (error, stack) {
      appLogger.w('Could not start featured show', error: error, stackTrace: stack);
      if (mounted && owner == KidsProfileService.instance.activeId) {
        await showErrorDialog(
          context,
          KidsProfileService.instance.isActiveKids ? t.kids.blocked : t.messages.noEpisodesFoundGeneral,
        );
      }
    } finally {
      _startingKidsShow = false;
    }
  }
}
