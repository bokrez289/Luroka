import '../widgets/back_exit_hint.dart';
import 'dart:async';
import '../services/kids_profile_service.dart';
import 'profile/kids_settings_screen.dart';
import '../media/ids.dart';
import '../media/home_layout.dart';
import '../media/media_kind.dart';
import '../media/media_library.dart';
import '../media/media_server_client.dart';
import '../navigation/main_screen_scope.dart';
import '../navigation/page_refresh_shortcut.dart';
import 'dart:io' show Platform, exit;

export '../navigation/main_screen_scope.dart'
    show MainScreenFocusScope, MainScreenScopeAspect, SideNavigationBleedBuilder;

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'
    show HardwareKeyboard, KeyDownEvent, KeyRepeatEvent, KeyUpEvent, LogicalKeyboardKey;
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';
import 'package:window_manager/window_manager.dart';
import '../i18n/strings.g.dart';
import '../services/app_exit_service.dart';
import '../services/tvos_system_navigation_service.dart';
import '../services/update_service.dart';
import '../utils/app_logger.dart';
import '../widgets/auth_error_banner.dart';
import '../widgets/app_icon.dart';
import '../widgets/tv_edge_menu.dart';
import '../widgets/tv_home_startup.dart';
import '../providers/discover_provider.dart';
import 'studios_screen.dart';
import '../utils/platform_detector.dart';
import '../utils/error_dialog.dart';
import '../utils/update_dialog.dart';
import '../utils/video_player_navigation.dart';
import '../mixins/mounted_set_state_mixin.dart';
import '../mixins/refreshable.dart';
import '../widgets/overlay_sheet.dart';
import '../mixins/tab_visibility_aware.dart';
import '../navigation/navigation_tabs.dart';
import '../navigation/profile_navigation_scope.dart';
import '../navigation/settings_shortcut.dart';
import '../profiles/active_profile_binder.dart';
import '../connection/connection_registry.dart';
import '../profiles/active_profile_provider.dart';
import '../profiles/plex_home_service.dart';
import '../profiles/profile_selection_policy.dart';
import '../providers/catalog_sources_provider.dart';
import '../providers/account_preferences_controller.dart';
import '../providers/download_provider.dart';
import '../providers/home_layout_provider.dart';
import '../providers/multi_server_provider.dart';
import '../providers/hidden_libraries_provider.dart';
import '../providers/libraries_provider.dart';
import '../providers/playback_state_provider.dart';
import '../providers/seerr_account_provider.dart';
import '../widgets/settings_builder.dart';
import '../widgets/tv_virtual_keyboard.dart';
import '../services/api_cache.dart';
import '../services/multi_server_manager.dart';
import '../services/offline_watch_sync_service.dart';
import '../services/settings_service.dart';
import '../providers/offline_mode_provider.dart';
import '../services/fullscreen_state_manager.dart';
import '../services/download_notification_navigation.dart';
import '../utils/desktop_window_padding.dart';
import '../utils/live_tv_deep_link.dart';
import '../watch_together/services/watch_deep_link.dart';
import '../widgets/music/mini_player.dart';
import '../widgets/optimized_media_image.dart';
import '../widgets/tv_poster_title.dart';
import '../utils/media_image_helper.dart';
import '../utils/provider_extensions.dart';
import '../services/music/music_playback_service.dart';
import '../utils/music_navigation.dart';
import '../widgets/navigation_label_fit.dart';
import '../widgets/mobile_navigation_rail.dart';
import '../widgets/side_navigation_rail.dart';
import '../widgets/tv_navigation_dock.dart';
import '../widgets/tv_header.dart';
import '../widgets/profile_menu.dart';
import '../widgets/tv_library_dropdown.dart';
import '../widgets/system_clock.dart';
import '../focus/focusable_wrapper.dart';
import '../watch_together/widgets/watch_together_dock_action.dart';
import '../profiles/profile_avatar.dart';
import '../widgets/tv_screen_insets.dart';
import '../focus/dpad_navigator.dart';
import '../focus/key_event_utils.dart';
import 'discover_screen.dart';
import 'explore_screen.dart';
import 'favorites_screen.dart';
import 'libraries/library_quick_picker_sheet.dart';
import 'libraries/libraries_screen.dart';
import 'libraries/kids_catalog_screen.dart';
import 'livetv/live_tv_screen.dart';
import 'search_screen.dart';
import 'seerr_requests_screen.dart';
import 'downloads/downloads_screen.dart';
import '../widgets/mobile_keyboard_scope.dart';
import '../widgets/mobile_shell_scaffold.dart';
import '../widgets/account_recovery_menu.dart';
import '../widgets/luroka_mobile_navigation.dart';
import 'settings/settings_screen.dart';
import 'settings/home_layout_screen.dart';
import 'settings/add_connection_screen.dart';
import 'offline_tv_recovery_screen.dart';
import 'profile/profile_switch_screen.dart';
import 'profile/family_settings_screen.dart';
import 'video_player_screen.dart';
import 'profile/profile_teardown.dart';
import '../services/system_shelf_service.dart';
import '../watch_together/watch_together.dart';
import 'settings/screen_time_screen.dart';

/// Provides access to the main screen's focus control.
// MainScreenFocusScope and SideNavigationBleedBuilder live in
// navigation/main_screen_scope.dart (re-exported above) so widgets like the
// browse rail can import the scope without an import cycle through this file.

/// Desktop embedders report every hardware key as a keyboard key, so a remote
/// (HDMI-CEC, IR receiver) Escape cannot be told apart from a keyboard Escape.
/// TV mode is the signal that the machine is remote-driven: there Escape stays
/// Back and keeps the double-Back exit behavior.
@visibleForTesting
bool shouldHandleDesktopRootEscape({
  required bool isDesktop,
  required bool isTV,
  required bool isPhysicalKeyboardEvent,
  required LogicalKeyboardKey logicalKey,
  required bool isCurrentRoute,
  required bool isHomeTab,
}) {
  return isDesktop &&
      !isTV &&
      isPhysicalKeyboardEvent &&
      logicalKey == LogicalKeyboardKey.escape &&
      isCurrentRoute &&
      isHomeTab;
}

/// Whether a lifecycle resume should recover a missing profile session.
/// A selected adult or kids session is retained across normal app switching;
/// fresh-launch selection belongs to the startup flow.
///
/// Mobile-only: on desktop `resumed` fires on every window focus gain
/// (alt-tab, click), which is far too frequent — the startup prompt is
/// sufficient there. Never during active video playback: waking the device
/// mid-stream must resume the stream, not stack the root-navigator picker
/// over the live player route, whose focus self-heal fights the picker for
/// the remote — the playback session already belongs to the profile
/// that started it. Likewise never during a live companion-remote session:
/// a phone driving another device backgrounds and sleeps constantly, and
/// the picker + PIN would bury a session that already belongs to the
/// profile that started it.
@visibleForTesting
bool shouldShowProfileSelectionOnResume({
  required bool resumedFromBackground,
  required bool isOffline,
  required bool alreadyShowingProfileSelection,
  required bool isMobilePlatform,
  required bool hasActiveVideoPlayback,
  required bool hasActiveCompanionRemoteSession,
  required bool hasActiveProfile,
}) {
  return resumedFromBackground &&
      !hasActiveProfile &&
      !isOffline &&
      !alreadyShowingProfileSelection &&
      isMobilePlatform &&
      !hasActiveVideoPlayback &&
      !hasActiveCompanionRemoteSession;
}

/// Latches whether the app has genuinely left the foreground since the last
/// `resumed`, and consumes that fact on the next resume so the "ask for a
/// profile prompt can recover a missing session once per backgrounding.
///
/// System overlays (Fire TV Alexa, notification shade, Control Center) only
/// produce `inactive -> resumed` — the app never left the foreground — so
/// they must not prompt. iOS returns from the background as
/// `hidden -> inactive -> resumed`, so inspecting only the immediately
/// previous state would miss a real return; latching the deepest state seen
/// handles both. The startup flow owns the cold open, so a first `resumed`
/// with no prior backgrounding does not prompt.
@visibleForTesting
class ProfileSelectionResumeGate {
  bool _wasBackgrounded = false;

  /// Whether a genuine backgrounding has been observed since the last resume.
  bool get wasBackgrounded => _wasBackgrounded;

  /// Feeds one lifecycle transition through the gate. Returns true exactly
  /// once per backgrounding: on the first `resumed` after the sequence
  /// reached `hidden`/`paused`/`detached`. Consuming resets the latch.
  bool consumePromptOn(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        final shouldPrompt = _wasBackgrounded;
        _wasBackgrounded = false;
        return shouldPrompt;
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        _wasBackgrounded = true;
        return false;
      case AppLifecycleState.inactive:
        return false;
    }
  }
}

/// Latches when the app leaves the foreground and, on the next `resumed`,
/// reports whether it stayed backgrounded long enough that on-screen content
/// should be refetched.
///
/// TV launchers resume the resident process rather than cold-starting it, so
/// "opening the app" hours later otherwise shows the in-memory grids from the
/// previous session. The [staleAfter] threshold keeps short interruptions
/// (app switch, notification shade, desktop alt-tab reaching `hidden`) from
/// refetching and resetting scroll/focus state, and `inactive`-only overlays
/// never latch at all — same shape as [ProfileSelectionResumeGate].
@visibleForTesting
class ContentRefreshResumeGate {
  ContentRefreshResumeGate({this.staleAfter = const Duration(minutes: 5), DateTime Function()? now})
    : _now = now ?? DateTime.now;

  /// Minimum time spent backgrounded before a resume triggers a refresh.
  final Duration staleAfter;
  final DateTime Function() _now;

  DateTime? _backgroundedAt;

  /// Feeds one lifecycle transition through the gate. Returns true exactly
  /// once per backgrounding: on the first `resumed` after the sequence
  /// reached `hidden`/`paused`/`detached` at least [staleAfter] ago. Keeps
  /// the *earliest* backgrounded timestamp, so `hidden -> paused` churn while
  /// backgrounded doesn't restart the clock.
  bool consumeRefreshOn(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        final backgroundedAt = _backgroundedAt;
        _backgroundedAt = null;
        return backgroundedAt != null && _now().difference(backgroundedAt) >= staleAfter;
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        _backgroundedAt ??= _now();
        return false;
      case AppLifecycleState.inactive:
        return false;
    }
  }
}

/// A quick second Back belongs to Search, before the restored tab can handle it.
class TvSearchBack {
  TvSearchBack({required this.active, required this.home});

  final bool Function() active;
  final VoidCallback home;
  Timer? _timer;
  bool _pressed = false;

  void arm() {
    cancel();
    _pressed = false;
    _timer = Timer(const Duration(milliseconds: 550), cancel);
    FocusManager.instance.addEarlyKeyEventHandler(_key);
  }

  KeyEventResult _key(KeyEvent event) {
    if (!active() || (event is KeyDownEvent && !event.logicalKey.isBackKey)) {
      cancel();
      return KeyEventResult.ignored;
    }
    if (event is KeyDownEvent) _pressed = true;
    return handleBackKeyAction(event, () {
      if (_pressed) consume();
    });
  }

  bool consume() {
    if (_timer == null || !active()) return false;
    cancel();
    home();
    return true;
  }

  void cancel() {
    if (_timer == null) return;
    _timer!.cancel();
    _timer = null;
    FocusManager.instance.removeEarlyKeyEventHandler(_key);
  }
}

@visibleForTesting
({double left, double width}) mainScreenSideNavigationContentLayout({
  required double viewportWidth,
  required double currentSideNavigationWidth,
  required double reservedSideNavigationWidth,
}) {
  return (
    left: currentSideNavigationWidth,
    width: (viewportWidth - reservedSideNavigationWidth).clamp(0.0, double.infinity).toDouble(),
  );
}

@visibleForTesting
bool shouldRetryActiveProfileBindAfterReconnect({
  required bool hasActiveProfile,
  required bool hasVisibleConnectedServers,
  required bool hasManagerOnlineServers,
  required bool hasKnownOfflineServers,
}) {
  // The user explicitly asked to reconnect. A known offline registration can
  // be a failed initial bind with stale credentials/endpoints, so a completed
  // reconnect sweep must also retry the active profile binding.
  return hasActiveProfile && !hasVisibleConnectedServers;
}

@visibleForTesting
bool shouldRenderMainScreenOffline({
  required bool providerOffline,
  required bool startupOfflineUntilConnected,
  required bool hasVisibleConnectedServers,
}) {
  return providerOffline || (startupOfflineUntilConnected && !hasVisibleConnectedServers);
}

@visibleForTesting
NavigationTabId? tabToRestoreAfterOffline({
  required bool autoSwitchedToDownloads,
  required bool isAppleTV,
  required NavigationTabId? previousOnlineTab,
}) {
  if (!autoSwitchedToDownloads && !isAppleTV) return null;
  return previousOnlineTab ?? NavigationTabId.discover;
}

@visibleForTesting
List<NavigationTab> mainScreenBottomNavigationTabs({
  required List<NavigationTab> visibleTabs,
  required bool isMobile,
  required bool isOffline,
  required NavigationTabId currentTab,
  bool isTablet = false,
  bool hasDownloads = false,
}) {
  if (!isMobile) return visibleTabs;
  if (isOffline) return visibleTabs;
  if (KidsProfileService.instance.useKidsTheme) {
    return [
      for (final tab in visibleTabs) ...[
        if (tab.id == NavigationTabId.search)
          NavigationTab(
            id: NavigationTabId.kidsWorlds,
            onlineOnly: true,
            icon: Icons.explore_rounded,
            getLabel: () => t.kidsUi.labelWorlds,
          ),
        if (tab.id != NavigationTabId.settings) tab,
      ],
    ];
  }
  if (KidsProfileService.instance.isActiveKids) return visibleTabs;
  const utilities = {NavigationTabId.settings, NavigationTabId.downloads, NavigationTabId.liveTv};
  final tabs = visibleTabs
      .where(
        (tab) =>
            !utilities.contains(tab.id) ||
            tab.id == currentTab ||
            (isTablet && hasDownloads && tab.id == NavigationTabId.downloads),
      )
      .toList();
  // Utility destinations opened by a startup preference/remote command remain
  // selected, without growing the phone bar beyond five destinations.
  for (final replaceable in [NavigationTabId.explore, NavigationTabId.favorites]) {
    if (tabs.length <= (isTablet && hasDownloads ? 6 : 5)) break;
    if (currentTab != replaceable) tabs.removeWhere((tab) => tab.id == replaceable);
  }
  return tabs;
}

@visibleForTesting
bool shouldPassTvosMenuToSystem({
  required bool isAppleTV,
  required bool isShowingProfileSelection,
  required bool isOverlaySheetOpen,
  required bool isRouteCurrent,
  required bool isSidebarFocused,
  required bool hasVisibleTabs,
  required bool isCurrentTabRoot,
}) {
  return isAppleTV &&
      isSidebarFocused &&
      !isShowingProfileSelection &&
      !isOverlaySheetOpen &&
      isRouteCurrent &&
      hasVisibleTabs &&
      isCurrentTabRoot;
}

@visibleForTesting
enum ProfileInvalidationAction { none, invalidateNow }

@visibleForTesting
ProfileInvalidationAction profileInvalidationAction({
  required String? previousProfileId,
  required String? currentProfileId,
  required bool wasBindingPreviously,
  required bool isBindingNow,
}) {
  // An active-id change remounts the whole session subtree
  // ([ProfileSessionScreen] keys on the id), recreating this screen and
  // every session-scoped provider — nothing to invalidate from here. The
  // app-global pieces (ApiCache volatile rows) are cleared at that remount
  // seam, where the unmount can't outrun the work.
  if (currentProfileId != previousProfileId) {
    return ProfileInvalidationAction.none;
  }
  if (wasBindingPreviously && !isBindingNow) {
    return ProfileInvalidationAction.invalidateNow;
  }
  return ProfileInvalidationAction.none;
}

/// The initial-profile prompt flow behind [_MainScreenState]'s post-frame
/// prompt and its late-profiles re-arm, extracted so the mid-await re-entry
/// race is testable without the full MainScreen tree.
///
/// [claimPrompt] must synchronously claim the "picker is up" guard and return
/// false when it is already claimed. The claim is taken before the first
/// await: the provider notifies mid-initialize (e.g. a fresh sign-in's slow
/// home-user fetch), and the listener's re-entrant call would otherwise stack
/// a second requireSelection picker on the root navigator. [releasePrompt]
/// clears the claim on every exit; on the push path that re-clear is
/// idempotent with [pushProfileSelection]'s own post-pop clear.
@visibleForTesting
Future<void> runInitialProfilePrompt({
  required ActiveProfileProvider activeProfile,
  required bool Function() claimPrompt,
  required void Function() releasePrompt,
  required bool Function() isMounted,
  required bool isOfflineMode,
  required Future<bool> Function() hasConnections,
  required Future<void> Function() settleSession,
  required Future<void> Function() pushProfileSelection,
  Future<SettingsService> Function() settings = SettingsService.getInstance,
}) async {
  if (!claimPrompt()) return;
  try {
    // The provider's initialize() is fire-and-forget from MultiProvider —
    // wait for it to settle so `active` and `profiles` reflect storage
    // before we decide whether to prompt.
    await activeProfile.initialize();
    if (!isMounted()) return;

    final settingsService = await settings();
    if (!isMounted()) return;

    // Connections but ZERO resolvable profiles (e.g. the home-user fetch
    // failed at sign-in): a session with nothing to select and no picker is
    // a dead end. Mirror the boot guard — prune orphans and route to auth
    // when nothing selectable remains.
    if (activeProfile.active == null && activeProfile.profiles.isEmpty) {
      // Offline, "unresolvable" may just be an unreachable plex.tv — don't
      // kick the user to auth over it.
      if (!isOfflineMode && await hasConnections() && isMounted()) {
        appLogger.w('MainScreen: connections exist but no profiles resolved — settling session');
        await settleSession();
      }
      return;
    }

    // Always prompt when there's no active profile but profiles exist
    // (fresh sign-in with multiple Plex Home users): otherwise the binder
    // has no profile to bind, and the user lands on an empty screen with
    // no way back to the picker.
    final hasNoActive = activeProfile.active == null && activeProfile.profiles.isNotEmpty;

    if (!hasNoActive && !activeProfile.requiresSelectionOnOpen(settingsService)) return;

    await pushProfileSelection();
  } finally {
    releasePrompt();
  }
}

class MainScreen extends StatefulWidget {
  final bool isOfflineMode;

  /// When `true`, the previous screen (typically [SetupScreen]) already
  /// resolved the launch profile prompt — skip the postFrame prompt that
  /// would otherwise re-fire it.
  final bool initialPromptHandled;

  final bool initialSession;

  const MainScreen({
    super.key,
    this.isOfflineMode = false,
    this.initialPromptHandled = false,
    this.initialSession = false,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with RouteAware, WindowListener, WidgetsBindingObserver, MountedSetStateMixin {
  NavigationTabId _currentTab = NavigationTabId.discover;
  NavigationTabId? _searchOrigin;
  TvSearchBack? _searchBack;
  String? _selectedLibraryGlobalKey;
  Future<void>? _desktopExitFuture;

  /// Whether the app is in offline mode (no server connection)
  bool _isOffline = false;

  /// Computed index — searches the same _getVisibleTabs() that _buildScreens iterates,
  /// so _screens[_currentIndex] is always the widget for _currentTab.
  int get _currentIndex {
    final tabs = _getVisibleTabs(_isOffline);
    final idx = tabs.indexWhere((t) => t.id == _currentTab);
    return (idx >= 0 ? idx : 0).clamp(0, _screens.length - 1);
  }

  /// Last selected online tab (restored when coming back online after an offline fallback)
  NavigationTabId? _lastOnlineTabId;

  /// A preferred startup section (e.g. Live TV) that wasn't visible yet at cold
  /// start because servers bind asynchronously. Applied once it becomes
  /// available (see [_handleServerCapabilitiesChanged]); cleared on any
  /// explicit selection.
  NavigationTabId? _pendingStartupTab;

  /// Whether we auto-switched to Downloads because the previous tab was unavailable offline
  bool _autoSwitchedToDownloads = false;

  OfflineModeProvider? _offlineModeProvider;
  MultiServerProvider? _multiServerProvider;
  CatalogSourcesProvider? _catalogSourcesProvider;
  final _dockProfileFocus = FocusNode(debugLabel: 'tv_profile_menu');
  final _libraryMenuFocus = FocusNode(debugLabel: 'tv_library_menu');
  final _dockSearchFocus = FocusNode(debugLabel: 'tv_search');
  final _dockReadyFocus = FocusNode(debugLabel: 'tv_ready_to_watch');
  final _dockWatchTogetherFocus = FocusNode(debugLabel: 'tv_watch_together');
  final _dockMusicFocus = FocusNode(debugLabel: 'tv_now_playing');
  ValueListenable<bool>? _showExploreTabListenable;
  ValueListenable<bool>? _showLiveTvListenable;
  RouteObserver<PageRoute<dynamic>>? _profileRouteObserver;
  bool _lastHasLiveTv = false;
  bool _lastHasExplore = false;
  bool _lastHasFavorites = false;

  /// Whether a reconnection attempt is in progress
  bool _isReconnecting = false;

  /// Startup routed here explicitly offline. Keep the offline shell until a
  /// visible server actually connects; provider warmup can be optimistic when
  /// failed Plex servers have no live client yet.
  bool _offlineUntilConnected = false;

  /// Prevents double-pushing the profile selection screen
  bool _isShowingProfileSelection = false;

  /// Latches a genuine backgrounding so "ask for a profile on open" fires
  /// exactly once on the next resume, while transient focus losses
  /// (`inactive`, e.g. the Fire TV Alexa overlay) never prompt.
  final _profileSelectionResumeGate = ProfileSelectionResumeGate();

  /// Latches a genuine backgrounding and, on resume, reports whether the app
  /// was gone long enough that the content tabs should refetch.
  final _contentRefreshResumeGate = ContentRefreshResumeGate();

  late List<Widget> _screens;

  /// Tabs selected at least once in the current MainScreen lifetime. Unvisited
  /// slots stay as zero-size placeholders; selected tabs remain in the
  /// IndexedStack so their scroll, focus, and screen state are retained.
  final Set<NavigationTabId> _mountedTabs = {};

  /// One [GlobalKey] per tab, so a tab's live [State] can be reached from
  /// anywhere in this class via [_onScreen]. Deliberately untyped: every
  /// consumer discards the concrete `State<X>` type and pattern-matches on a
  /// capability mixin (Refreshable, FocusableTab, …) instead.
  final Map<NavigationTabId, GlobalKey> _screenKeys = {for (final id in NavigationTabId.values) id: GlobalKey()};
  final GlobalKey<SideNavigationRailState> _sideNavKey = GlobalKey();
  final _tvDockKey = GlobalKey<TvNavigationDockState>();
  final _homeStartup = GlobalKey<TvHomeStartupState>();
  final _exploreActions = GlobalKey<ExploreTvActionsState>();
  NavigatorState? _edgeNavigator;
  bool _edgeOpen = false;

  /// Measures the mobile navigation area (bottom bar or landscape rail) for
  /// the music mini-player.
  final GlobalKey _navBarKey = GlobalKey();
  MiniPlayerInsetController? _miniPlayerInsets;

  // Focus management for sidebar/content switching
  final FocusScopeNode _sidebarFocusScope = FocusScopeNode(debugLabel: 'Sidebar');
  final FocusScopeNode _contentFocusScope = FocusScopeNode(debugLabel: 'Content');
  bool _isSidebarFocused = false;
  // Hover/touch rail expansion is an M3E modal overlay: the rail draws over
  // the content, so this only drives the scrim behind it — never the
  // content offset. Docked expansion (always-open, D-pad focus) displaces
  // content instead and reports no floating panel.
  bool _isSidebarFloatingPanel = false;
  bool _isOverlaySheetOpen = false;

  /// The binder is now owned by a top-level [Provider] (see main.dart) so
  /// the splash can await its first settle before navigating here. We just
  /// observe its [ActiveProfileProvider.isBinding] state for the once-only
  /// priming below.
  PlexHomeService? _plexHomeService;
  ActiveProfileProvider? _activeProfileForListener;
  String? _lastSeenProfileId;
  // Tracks ActiveProfileProvider.isBinding from the previous notification
  // so we can detect a binding-just-settled transition for the *same*
  // active profile id (e.g. after a borrow/remove rebind). Without this
  // we only invalidate on id change and the libraries sidebar keeps
  // stale entries until the user switches profiles.
  bool _wasBindingPrev = false;
  bool _hadProfiles = false;

  /// Subscription to MultiServerManager status changes. Held for the
  /// MainScreen lifetime (cancelled in dispose) so queued downloads resume
  /// whenever a server comes online — first connect after launch or a later
  /// reconnect (legacy main.dart used to do the launch half from SetupScreen
  /// before navigating).
  StreamSubscription<Map<String, bool>>? _serverStatusSub;

  /// Online-server snapshot covered by the last queued-download resume. A
  /// server missing from the latest snapshot drops out of the set, so a
  /// disconnect/reconnect surfaces it as newly online again and triggers a
  /// fresh resume for rows the queue drain skipped while it was away.
  final Set<String> _resumeCoveredServerIds = {};
  Timer? _collectionRefreshTimer;

  /// Listener that fires when [ActiveProfileBinder] settles (Plex *and*
  /// Jellyfin both bound). Drives the once-per-launch priming of
  /// LibrariesProvider + watch sync + tab fullRefresh — wiring this off
  /// the first online-server emission instead would prime before
  /// Jellyfin gets added, leaving its libraries out of the navbar.
  VoidCallback? _bindingSettleListener;
  bool _startupServicesPrimed = false;
  Timer? _startupSettleTimeout;

  /// Hard ceiling on how long we wait for [ActiveProfileBinder] to settle
  /// before priming libraries, watch sync, and downloads anyway. The binder
  /// always calls `markBindingFinished` in its `finally`, but this is a
  /// defence in depth against a transient bug or hung HTTP path keeping
  /// `isBinding` true. Discover never fetches while the binder runs (the
  /// clients may still carry the previous profile's token,), so a
  /// fallback prime that fires mid-bind leaves the settle prime armed.
  static const _startupSettleFallback = Duration(seconds: 15);

  final _exitHint = BackExitHint();
  bool _downloadNotificationReady = false;

  void _scheduleDownloadNotification() {
    if (!_downloadNotificationReady || downloadNotificationNavigation.pending == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_openDownloadNotification()));
    WidgetsBinding.instance.scheduleFrame();
  }

  Future<void> _openDownloadNotification() async {
    final target = downloadNotificationNavigation.pending;
    final serial = downloadNotificationNavigation.serial;
    if (!mounted || !_downloadNotificationReady || _isShowingProfileSelection || target == null) return;
    final active = context.read<ActiveProfileProvider>();
    final owner = active.activeId;
    if (owner == null) return;
    final downloads = context.read<DownloadProvider>();
    if (!await downloads.ensureProfileScopeReady() ||
        !mounted ||
        active.activeId != owner ||
        downloadNotificationNavigation.pending != target ||
        downloadNotificationNavigation.serial != serial ||
        _isShowingProfileSelection) {
      return;
    }
    final visible = downloads.downloads.containsKey(target) && downloads.metadata.containsKey(target);
    downloadNotificationNavigation.consume(target, serial);
    Navigator.of(context).popUntil((route) => route.isFirst);
    if (PlatformDetector.isMobile(context)) {
      unawaited(Navigator.of(context).push(DownloadsScreen.route(notificationTarget: visible ? target : null)));
      return;
    }
    _selectTab(NavigationTabId.downloads);
    if (!visible || _currentTab != NavigationTabId.downloads) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || active.activeId != owner || _currentTab != NavigationTabId.downloads) return;
      final screen = _screenKeys[NavigationTabId.downloads]?.currentState;
      if (screen is DownloadsScreenState) screen.revealDownload(target);
    });
  }

  @override
  void initState() {
    super.initState();
    profileNavigationRegistry.attachHome(_showProfileHome);
    downloadNotificationNavigation.addListener(_scheduleDownloadNotification);
    _isOffline = widget.isOfflineMode;
    _offlineUntilConnected = widget.isOfflineMode;

    WidgetsBinding.instance.addObserver(this);
    _contentFocusScope.addListener(_syncSidebarFocusWithContent);

    if (PlatformDetector.isDesktopOS()) {
      windowManager.addListener(this);
      windowManager.setPreventClose(true);
    }

    // Synchronize capability-gated tabs with the provider before building
    // screens so _buildScreens and the tab getters agree from the start.
    try {
      final multiServer = context.read<MultiServerProvider>();
      _lastHasLiveTv = multiServer.hasLiveTv && _showLiveTvSetting;
      _lastHasFavorites = multiServer.hasUserFavorites;
    } catch (_) {
      _lastHasLiveTv = false;
      _lastHasFavorites = false;
    }
    try {
      _lastHasExplore = context.read<CatalogSourcesProvider>().hasAnySource && _showExploreTabSetting;
    } catch (_) {
      _lastHasExplore = false;
    }
    // Re-evaluate Explore tab visibility when the appearance toggle flips
    // mid-session; the catalog-sources listener covers source changes.
    _showExploreTabListenable = SettingsService.instanceOrNull?.listenable(SettingsService.showExploreTab);
    _showExploreTabListenable?.addListener(_handleCatalogSourcesChanged);
    _showLiveTvListenable = SettingsService.instanceOrNull?.listenable(SettingsService.showLiveTvTab);
    _showLiveTvListenable?.addListener(_handleServerCapabilitiesChanged);
    _currentTab = _defaultTabForMode(_isOffline);
    _lastOnlineTabId = _isOffline ? null : NavigationTabId.discover;
    _autoSwitchedToDownloads = _isOffline && _currentTab == NavigationTabId.downloads;
    // If the preferred startup section isn't visible yet (e.g. Live TV before
    // servers finish binding), remember it and switch once it becomes available.
    final preferredStartup = SettingsService.instanceOrNull?.read(SettingsService.startupSection);
    _pendingStartupTab = (!_isOffline && preferredStartup != null && preferredStartup != _currentTab)
        ? preferredStartup
        : null;
    _mountedTabs.add(_currentTab);
    _screens = _buildScreens(_isOffline);

    // Warm the TV keyboard's text-layout caches off the first real open
    // (measured ~315ms first-open frame on low-end boxes, mostly cold font
    // shaping). Delayed past the startup burst; no-op off TV.
    if (PlatformDetector.isTV()) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(const Duration(seconds: 3), () {
          if (mounted) warmUpTvVirtualKeyboardText(context);
        });
      });
    }

    // Set up Watch Together callbacks immediately (must be synchronous to catch early messages)
    if (!_isOffline) {
      _setupWatchTogetherCallback();
      _setupSystemShelfDeepLink();
    }

    // Wire profile binder + tracker bootstrap (skip in offline mode)
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;

      final activeProfile = context.read<ActiveProfileProvider>();
      _activeProfileForListener = activeProfile;
      _lastSeenProfileId = activeProfile.activeId;
      // Prime the late-profiles edge alongside _lastSeenProfileId so the
      // "!_hadProfiles && hasProfilesNow" check in _onActiveProfileChanged
      // fires only on a genuine empty -> non-empty transition, not on the
      // first notification of a session that started with profiles.
      _hadProfiles = activeProfile.profiles.isNotEmpty;
      activeProfile.addListener(_onActiveProfileChanged);
      _plexHomeService = context.read<PlexHomeService>();
      // `start()` is the live/network entry point: it installs the connection
      // watch, the refresh timer and an initial `_refreshAll()`. The root app
      // state already hydrated it when it created the service, so an offline launch
      // keeps its cached Plex Home users without reaching the network.
      // `_handleOfflineStatusChanged` starts it if we come online later.
      if (!_isOffline) unawaited(_plexHomeService!.start());
      final manager = context.read<MultiServerProvider>().serverManager;
      // Read the binder so the Provider's `lazy: false` create has fired for
      // sure. `start()` is idempotent; SetupScreen normally started it already,
      // and the offline shell needs it running too so a server that connects
      // later brings the app online.
      final binder = context.read<ActiveProfileBinder>();
      binder.start();
      _runStartupOnFirstOnlineServer(manager);

      if (!_isOffline) {
        // The active user's playback preferences; profile identity is managed
        // by ActiveProfileProvider + ActiveProfileBinder.
        await context.read<AccountPreferencesController>().ensureActiveLoaded();
        if (!mounted) return;

        // Ensure first login (or any unset profile state) requires explicit selection.
        await _promptForInitialProfileSelection();
        if (!mounted) return;
      }

      _downloadNotificationReady = true;
      _scheduleDownloadNotification();

      // Focus content initially (replaces autofocus which caused focus stealing issues)
      // Skip if profile selection is on top — it manages its own focus.
      if (!_isSidebarFocused && !_isShowingProfileSelection) {
        _contentFocusScope.requestFocus();
      }

      _updateTvosMenuPassthrough();

      // Check for updates on startup
      unawaited(_checkForUpdatesOnStartup());
    });
  }

  /// Run startup tasks that depend on having at least one online server:
  /// initialize and load the libraries provider, kick off the initial
  /// watch-state sync, and resume any queued downloads. The legacy
  /// [SetupScreen] path used to do all this before navigating to
  /// MainScreen; with the binder taking over for the connect, we hook
  /// into [ActiveProfileProvider.isBinding] (for the once-only priming,
  /// which must wait for *all* connections — Plex *and* Jellyfin — to
  /// land so the navbar shows libraries from both backends) and
  /// [MultiServerManager.statusStream] (for download resume, which
  /// re-fires whenever a server comes online that the last resume didn't
  /// cover, so rows skipped while their server was offline get drained).
  /// The priming fires at most once per MainScreen lifetime.
  void _runStartupOnFirstOnlineServer(MultiServerManager manager) {
    if (_isOffline) return;

    final activeProfile = context.read<ActiveProfileProvider>();

    void primeServicesOnBindingSettle({bool fromTimeout = false}) {
      if (_startupServicesPrimed || !mounted) return;
      // Wait for the binder to finish — `_rebind` only flips `isBinding`
      // false after both `_bindPlexHome` AND `_bindJoinRows` (where
      // Jellyfin gets added) complete. Priming on the first Plex status
      // emit instead would load libraries before Jellyfin is registered.
      //
      // The `fromTimeout` escape hatch lets the [_startupSettleTimeout]
      // bypass this gate if the binder has somehow not flipped the flag
      // within [_startupSettleFallback]. Logs a warning so the silent
      // path is still surfaced in diagnostics.
      if (activeProfile.isBinding && !fromTimeout) return;
      if (fromTimeout) {
        appLogger.w(
          'ActiveProfileBinder still binding after ${_startupSettleFallback.inSeconds}s '
          '— priming services anyway; the settle will prime again.',
        );
      }
      // Set the guard before the await so re-entrant listener fires can't
      // race a second prime. A fallback prime while the binder still runs is
      // provisional: the real settle must prime again with the rebound
      // clients.
      _startupServicesPrimed = !activeProfile.isBinding;
      _startupSettleTimeout?.cancel();
      _startupSettleTimeout = null;

      unawaited(_primeOnlineServices(manager));
    }

    void tryDownloadResume() {
      // Wait for any online client before firing the resume — the download
      // pipeline is backend-neutral (resumeQueuedDownloads accepts a
      // MediaServerClient and per-item resolution picks up the right
      // backend), so a Jellyfin-only setup can resume too.
      final onlineClients = manager.onlineClients;
      _resumeQueuedDownloadsForServers(onlineClients.keys.toSet(), onlineClients.values.firstOrNull);
    }

    // Listen for binding-settle so the once-only priming runs after both
    // Plex and Jellyfin are wired up.
    _bindingSettleListener = () => primeServicesOnBindingSettle();
    activeProfile.addListener(_bindingSettleListener!);

    // Defence in depth: prime libraries, watch sync, and downloads after a
    // hard ceiling so a hung bind path can't hold them back indefinitely.
    _startupSettleTimeout?.cancel();
    _startupSettleTimeout = Timer(_startupSettleFallback, () {
      primeServicesOnBindingSettle(fromTimeout: true);
    });

    // Fast paths: binder may have already settled / first server may
    // already be online (binder finished before this microtask).
    primeServicesOnBindingSettle();
    tryDownloadResume();

    // Held for the MainScreen lifetime (cancelled in dispose): every status
    // change re-checks the resume so a server that connects late — or drops
    // and reconnects — re-drives the queue for rows skipped while offline.
    _serverStatusSub = manager.statusStream.listen((_) => tryDownloadResume());
  }

  /// Shared online-entry hook for cold startup and reconnect-from-offline.
  /// It mirrors `_invalidateAllScreens`: libraries load before tab refreshes
  /// so screens don't initialize against an empty provider and remain blank.
  Future<void> _primeOnlineServices(MultiServerManager manager) async {
    if (manager.onlineServerIds.isNotEmpty) {
      if (!mounted) return;
      final mp = context.read<MultiServerProvider>();
      if (mp.hasConnectedServers) {
        final lp = context.read<LibrariesProvider>();
        lp.initialize(mp.aggregationService);
        await lp.loadLibraries();
        if (!mounted) return;
        context.read<OfflineWatchSyncService>().onServersConnected();
        unawaited(context.read<DownloadProvider>().refreshMetadataFromCache());
        _resumeQueuedDownloadsForServers(
          mp.onlineServerIds.toSet(),
          mp.onlineServerIds.map((id) => mp.getClientForServer(ServerId(id))).nonNulls.firstOrNull,
        );
      }
    }

    if (!mounted) return;
    _primeContentTabs();
  }

  /// Resume queued downloads for servers the last resume didn't cover,
  /// shared by the startup status-stream path and [_primeOnlineServices] —
  /// each caller resolves its own view of online server ids plus a candidate
  /// client (unfiltered manager view vs the visibility-filtered provider)
  /// and hands them here. Replacing (not accumulating) the covered snapshot
  /// means a disconnected server drops out and its reconnect counts as newly
  /// online again. No-op while nothing new is online or no client resolves;
  /// per-item client resolution inside the drain picks the right server.
  /// The newly online servers also refresh their downloads' collection
  /// membership.
  void _resumeQueuedDownloadsForServers(Set<String> onlineServerIds, MediaServerClient? onlineClient) {
    final newlyOnline = onlineServerIds.difference(_resumeCoveredServerIds);
    if (!mounted || newlyOnline.isEmpty || onlineClient == null) {
      // Drop servers that went offline so their reconnect counts as newly
      // online, but never mark servers covered that no resume actually saw —
      // a null client here would otherwise swallow their trigger for good.
      _resumeCoveredServerIds.retainAll(onlineServerIds);
      return;
    }
    _resumeCoveredServerIds
      ..clear()
      ..addAll(onlineServerIds);
    final downloadProvider = context.read<DownloadProvider>();
    unawaited(
      downloadProvider.ensureInitialized().then((_) {
        if (!mounted) return;
        downloadProvider.resumeQueuedDownloads(onlineClient);
        // Collection membership can enumerate every BoxSet on Emby. Leave
        // the initial connection to interactive Home requests and transfers.
        _collectionRefreshTimer ??= Timer(const Duration(minutes: 1), () {
          _collectionRefreshTimer = null;
          if (!mounted || _isOffline || _activeProfileForListener?.isBinding == true) return;
          final servers = context.read<MultiServerProvider>();
          unawaited(
            context.read<DownloadProvider>().syncDownloadCollections(servers.serverManager, servers.onlineServerIds),
          );
        });
      }),
    );
  }

  void _onActiveProfileChanged() {
    final activeProfile = _activeProfileForListener;
    if (activeProfile == null) return;
    final id = activeProfile.activeId;
    final isBindingNow = activeProfile.isBinding;
    final action = profileInvalidationAction(
      previousProfileId: _lastSeenProfileId,
      currentProfileId: id,
      wasBindingPreviously: _wasBindingPrev,
      isBindingNow: isBindingNow,
    );
    _lastSeenProfileId = id;
    _wasBindingPrev = isBindingNow;

    // Re-arm the initial-profile prompt when profiles arrive late (e.g. a
    // slow home-user fetch landing after the empty first snapshot) while
    // nothing is active — otherwise the one-shot post-frame prompt has
    // already passed and the user is stuck in a session with no picker.
    final hasProfilesNow = activeProfile.profiles.isNotEmpty;
    if (!_hadProfiles && hasProfilesNow && id == null && !_isShowingProfileSelection) {
      unawaited(_promptForInitialProfileSelection());
    }
    _hadProfiles = hasProfilesNow;

    // Same active id, but a rebind cycle for that profile just settled
    // (true → false transition). Fires after borrow / connection-removal
    // flows trigger ActiveProfileBinder.rebindIfActive, so the libraries
    // sidebar reflects the new server set without an app restart.
    if (action == ProfileInvalidationAction.invalidateNow) {
      unawaited(_invalidateAllScreens());
    }
  }

  Future<void> _promptForInitialProfileSelection() async {
    if (!mounted || _isShowingProfileSelection) return;
    if (widget.initialPromptHandled) return;

    final activeProfile = context.read<ActiveProfileProvider>();
    final connections = context.read<ConnectionRegistry>();
    await runInitialProfilePrompt(
      activeProfile: activeProfile,
      claimPrompt: () {
        if (_isShowingProfileSelection) return false;
        _isShowingProfileSelection = true;
        return true;
      },
      releasePrompt: () => _isShowingProfileSelection = false,
      isMounted: () => mounted,
      isOfflineMode: widget.isOfflineMode,
      hasConnections: () async => (await connections.list()).isNotEmpty,
      settleSession: () => settleSessionAfterRemoval(SessionTeardownScope.of(context)),
      pushProfileSelection: _pushProfileSelection,
    );
  }

  /// Push the picker in "must choose" mode, suppressing the tvOS menu-button
  /// passthrough for as long as it is up.
  Future<void> _pushProfileSelection() async {
    _isShowingProfileSelection = true;
    _setTvosMenuPassthrough(false);
    await Navigator.of(
      context,
      rootNavigator: true,
    ).push(MaterialPageRoute(builder: (context) => const ProfileSwitchScreen(requireSelection: true)));
    if (!mounted) return;
    _isShowingProfileSelection = false;
    _scheduleDownloadNotification();
    _updateTvosMenuPassthrough();
  }

  Future<void> _checkForUpdatesOnStartup() async {
    if (!mounted) return;

    final settingsService = await SettingsService.getInstance();
    if (!settingsService.read(SettingsService.autoCheckUpdatesOnStartup)) return;

    // Native updater (Sparkle/WinSparkle) handles everything — skip Flutter dialog
    if (UpdateService.useNativeUpdater) {
      await UpdateService.checkForUpdatesNative(inBackground: true);
      return;
    }

    try {
      final updateInfo = await UpdateService.checkForUpdatesOnStartup();

      if (updateInfo != null &&
          updateInfo['hasUpdate'] == true &&
          mounted &&
          ModalRoute.of(context)?.isCurrent == true &&
          WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed) {
        await _showUpdateDialog(updateInfo);
      }
    } catch (e) {
      appLogger.e('Error checking for updates', error: e);
    }
  }

  Future<void> _showUpdateDialog(Map<String, dynamic> updateInfo) => showUpdateAvailableDialog(
    context,
    updateInfo,
    title: t.update.available,
    dismissLabel: t.common.later,
    showSkipVersion: true,
  );

  /// Lets the Watch Together room open its file when no player is open.
  void _setupWatchTogetherCallback() {
    try {
      final watchTogether = context.read<WatchTogetherProvider>();
      _watchTogether = watchTogether;
      watchTogether.navigatorOpener = _navigateToWatchTogetherMedia;
    } catch (e) {
      appLogger.w('Could not set up Watch Together callback', error: e);
    }
  }

  /// Set up launcher shelf deep link handling for Android TV and tvOS taps.
  void _setupSystemShelfDeepLink() {
    if (!Platform.isAndroid && !PlatformDetector.isAppleTV()) return;

    final systemShelf = SystemShelfService();

    // Listen for deep links when app is already running (warm start)
    systemShelf.onShelfItemTap = (contentId) {
      appLogger.d('System shelf tap: $contentId');
      _handleShelfContentId(contentId);
    };
    _systemShelfTapCallback = systemShelf.onShelfItemTap;

    // Check for pending deep link from cold start
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final contentId = await systemShelf.getInitialDeepLink();
      if (contentId != null && mounted) {
        appLogger.d('System shelf initial deep link: $contentId');
        unawaited(_handleShelfContentId(contentId));
      }
    });
  }

  /// Handle a launcher shelf content ID by fetching metadata and starting playback.
  Future<void> _handleShelfContentId(String contentId) async {
    if (!mounted) return;

    // `luroka://live?..` links arrive through the same channel as shelf IDs.
    final liveLink = LiveTvDeepLink.tryParse(contentId);
    if (liveLink != null) {
      try {
        await liveLink.launch(context, context.read<MultiServerProvider>());
      } catch (e) {
        appLogger.e('Live TV deep link failed', error: e);
      }
      return;
    }

    // `luroka://watch?code=..` invites open the room straight away.
    final watchLink = WatchTogetherDeepLink.tryParse(contentId);
    if (watchLink != null) {
      if (!mounted) return;
      await Navigator.of(
        context,
      ).push(MaterialPageRoute<void>(builder: (_) => WatchTogetherScreen(initialCode: watchLink.code)));
      return;
    }

    final parsed = SystemShelfService.parseContentId(contentId);
    if (parsed == null) {
      appLogger.w('System shelf: invalid content ID: $contentId');
      return;
    }

    final (serverId, ratingKey) = parsed;

    try {
      final multiServer = context.read<MultiServerProvider>();
      final client = multiServer.getClientForServer(serverId);

      if (client == null) {
        appLogger.w('System shelf: server $serverId not available');
        return;
      }

      final metadata = await client.fetchItem(ratingKey);

      if (metadata == null || !mounted) return;

      unawaited(navigateToVideoPlayer(context, metadata: metadata));
    } catch (e) {
      appLogger.e('System shelf: failed to navigate to media', error: e);
    }
  }

  /// Opens the Watch Together room's file in a new player. Returns whether
  /// navigation started.
  Future<bool> _navigateToWatchTogetherMedia(WatchCopy copy) async {
    if (!mounted) return false;
    try {
      return await navigateToWatchTogetherPlayback(context, copy);
    } catch (e) {
      appLogger.e('WatchTogether: Failed to navigate to media', error: e);
      return false;
    }
  }

  WatchTogetherProvider? _watchTogether;
  DownloadProvider? _navigationDownloadProvider;
  bool _hasKidsDownloads = false;
  ValueChanged<String>? _systemShelfTapCallback;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final downloads = context.read<DownloadProvider>();
    if (downloads != _navigationDownloadProvider) {
      _navigationDownloadProvider?.removeListener(_handleKidsDownloadsChanged);
      KidsProfileService.instance.removeListener(_handleKidsDownloadsChanged);
      _navigationDownloadProvider = downloads;
      downloads.addListener(_handleKidsDownloadsChanged);
      KidsProfileService.instance.addListener(_handleKidsDownloadsChanged);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _handleKidsDownloadsChanged();
      });
    }

    // Listen for offline/online transitions to refresh navigation & screens.
    // If the provider already observed a failed bind before this listener
    // attached, mirror that missed state after build.
    final provider = context.read<OfflineModeProvider?>();
    if (provider != null && provider != _offlineModeProvider) {
      _offlineModeProvider?.removeListener(_handleOfflineStatusChanged);
      _offlineModeProvider = provider;
      _offlineModeProvider!.addListener(_handleOfflineStatusChanged);
      if (!widget.isOfflineMode && !_isOffline && provider.isOffline) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _handleOfflineStatusChanged();
        });
      }
    }

    // Listen for Live TV / DVR availability changes
    final multiServer = context.read<MultiServerProvider>();
    if (multiServer != _multiServerProvider) {
      _multiServerProvider?.removeListener(_handleServerCapabilitiesChanged);
      _multiServerProvider = multiServer;
      _multiServerProvider!.addListener(_handleServerCapabilitiesChanged);
    }

    // Listen for catalog sources (Explore tab) appearing/disappearing when a
    // provider like Trakt is connected or disconnected mid-session.
    final catalogSources = context.read<CatalogSourcesProvider>();
    if (catalogSources != _catalogSourcesProvider) {
      _catalogSourcesProvider?.removeListener(_handleCatalogSourcesChanged);
      _catalogSourcesProvider = catalogSources;
      _catalogSourcesProvider!.addListener(_handleCatalogSourcesChanged);
    }

    _miniPlayerInsets = context.read<MiniPlayerInsetController?>();

    final scopedRouteObserver = ProfileNavigationScope.of(context).routeObserver;
    if (scopedRouteObserver != _profileRouteObserver) {
      _profileRouteObserver?.unsubscribe(this);
      _profileRouteObserver = scopedRouteObserver;
      final route = ModalRoute.of(context);
      if (route is PageRoute<dynamic>) {
        scopedRouteObserver.subscribe(this, route);
      }
    }
  }

  @override
  void dispose() {
    _searchBack?.cancel();
    _collectionRefreshTimer?.cancel();
    profileNavigationRegistry.detachHome(_showProfileHome);
    final edge = _edgeNavigator;
    if (edge != null) TvEdgeMenuHost.detach(edge, _requestEdgeMenu);
    downloadNotificationNavigation.removeListener(_scheduleDownloadNotification);
    _dockProfileFocus.dispose();
    _libraryMenuFocus.dispose();
    _exitHint.clear();
    _dockSearchFocus.dispose();
    _dockReadyFocus.dispose();
    _dockWatchTogetherFocus.dispose();
    _dockMusicFocus.dispose();
    if (_watchTogether?.navigatorOpener == _navigateToWatchTogetherMedia) _watchTogether?.navigatorOpener = null;
    WidgetsBinding.instance.removeObserver(this);
    _profileRouteObserver?.unsubscribe(this);
    if (PlatformDetector.isDesktopOS()) {
      windowManager.removeListener(this);
      windowManager.setPreventClose(false);
    }
    _offlineModeProvider?.removeListener(_handleOfflineStatusChanged);
    _multiServerProvider?.removeListener(_handleServerCapabilitiesChanged);
    _catalogSourcesProvider?.removeListener(_handleCatalogSourcesChanged);
    _navigationDownloadProvider?.removeListener(_handleKidsDownloadsChanged);
    KidsProfileService.instance.removeListener(_handleKidsDownloadsChanged);
    _showExploreTabListenable?.removeListener(_handleCatalogSourcesChanged);
    _showLiveTvListenable?.removeListener(_handleServerCapabilitiesChanged);
    if (_bindingSettleListener != null) {
      _activeProfileForListener?.removeListener(_bindingSettleListener!);
    }
    _activeProfileForListener?.removeListener(_onActiveProfileChanged);
    _serverStatusSub?.cancel();
    _startupSettleTimeout?.cancel();
    _startupSettleTimeout = null;
    _sidebarFocusScope.dispose();
    _contentFocusScope.removeListener(_syncSidebarFocusWithContent);
    _contentFocusScope.dispose();
    _setTvosMenuPassthrough(false);

    final shelfCallback = _systemShelfTapCallback;
    final systemShelf = SystemShelfService();
    if (shelfCallback != null && identical(systemShelf.onShelfItemTap, shelfCallback)) {
      systemShelf.onShelfItemTap = null;
    }

    super.dispose();
  }

  @override
  void onWindowClose() => _requestDesktopExit();

  /// Quits through the root exit observer so exit teardown runs. Shared by the
  /// window close button and the confirmed root Back; overlapping
  /// requests join the one in flight.
  void _requestDesktopExit() {
    unawaited(
      _desktopExitFuture ??= _exitDesktopGracefully().whenComplete(() {
        _desktopExitFuture = null;
      }),
    );
  }

  /// The root exit observer owns the shutdown deadline. Do not time out its
  /// dispatch here or interpret a canceled close as permission to force exit.
  Future<void> _exitDesktopGracefully() async {
    try {
      await AppExitService.requestGracefulExit();
    } catch (e, st) {
      appLogger.w('Graceful window close failed; destroying window', error: e, stackTrace: st);
      try {
        await windowManager.destroy().timeout(const Duration(seconds: 3));
      } catch (fallbackError, fallbackStack) {
        appLogger.e('Window destruction failed; forcing exit', error: fallbackError, stackTrace: fallbackStack);
        exit(1);
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) _exitHint.clear();
    // Always consume: the gates latch backgrounding on every lifecycle event.
    final resumedFromBackground = _profileSelectionResumeGate.consumePromptOn(state);
    final refreshStaleContent = _contentRefreshResumeGate.consumeRefreshOn(state);
    // Seerr authority is independent of media-server reachability and stale
    // content. A grant must recover hidden Request actions on any real resume.
    if (resumedFromBackground && mounted) {
      unawaited(context.read<SeerrAccountProvider?>()?.refreshUser());
    }
    if (shouldShowProfileSelectionOnResume(
      resumedFromBackground: resumedFromBackground,
      isOffline: _isOffline,
      alreadyShowingProfileSelection: _isShowingProfileSelection,
      isMobilePlatform: Platform.isAndroid || Platform.isIOS,
      hasActiveProfile: context.read<ActiveProfileProvider>().active != null,
      hasActiveVideoPlayback: VideoPlayerScreenState.activeGlobalKey != null,
      // Short-circuit on resumedFromBackground: the provider is lazy and
      // otherwise unused on phones, so an unconditional read would create it
      // on the first lifecycle event for users who never open the remote.
      // isInSession, not isConnected: on resume the held reconnect cycle
      // means the session is typically still `reconnecting`.
      hasActiveCompanionRemoteSession: false,
    )) {
      _showProfileSelectionOnResume();
    }
    if (refreshStaleContent) _refreshContentAfterStaleResume();
  }

  /// Refetch the content tabs after the app resumes from a long backgrounding.
  ///
  /// TV launchers resume the resident process rather than cold-starting it, so
  /// without this the tabs keep showing the in-memory content from the previous
  /// session — the Libraries grid could sit hours stale until the user switched
  /// libraries. Goes through [Refreshable.refresh], each screen's
  /// non-destructive refetch: Discover refreshes Continue Watching in place
  /// (plus a full hub pass when the hub list has gone stale,), Libraries
  /// refetches the selected library's loaded tabs, Search re-runs a non-empty
  /// query. Skipped while playback is up — nothing content-stale is on screen
  /// and the playback path must stay quiet.
  void _refreshContentAfterStaleResume() {
    if (_isOffline || !_startupServicesPrimed || !mounted) return;
    if (VideoPlayerScreenState.activeGlobalKey != null) return;
    if (!context.read<MultiServerProvider>().hasConnectedServers) return;
    appLogger.d('Refreshing content tabs after stale resume');
    unawaited(context.read<LibrariesProvider>().refresh());
    for (final tab in _contentTabs) {
      _onScreen<Refreshable>(tab, (screen) => screen.refresh());
    }
    if (_tvCinema &&
        _usesTopDock &&
        _currentTab == NavigationTabId.discover &&
        ModalRoute.isCurrentOf(context) == true) {
      final home = context.read<DiscoverProvider>();
      final load = home.activeLoad;
      if (!home.hasFreshHome && load != null) _homeStartup.currentState?.waitForRefresh(load);
    }
  }

  Future<void> _showProfileSelectionOnResume() async {
    final settingsService = await SettingsService.getInstance();
    if (!mounted) return;

    final activeProfile = context.read<ActiveProfileProvider>();
    // A resume is not a fresh launch. In particular, having children must not
    // force the picker over an already selected adult or kids session.
    if (activeProfile.active != null || !activeProfile.requiresSelectionOnOpen(settingsService)) return;

    await _pushProfileSelection();
  }

  /// IndexedStack that disables tickers for offscreen children to prevent
  /// animation controllers on non-visible tabs from scheduling frames.
  Widget _buildTickerAwareStack(BuildContext context) {
    final showRecovery =
        !_isOffline &&
        !KidsProfileService.instance.isActiveKids &&
        !context.select<MultiServerProvider, bool>((p) => p.hasConnectedServers) &&
        !context.select<ActiveProfileProvider, bool>((p) => p.isBinding);
    return Column(
      children: [
        if (showRecovery)
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerHigh,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(t.mobileFixes.connectionRecoveryHint, style: Theme.of(context).textTheme.bodySmall),
                    ),
                    AccountRecoveryMenu(onConnectionAdded: _triggerReconnect),
                  ],
                ),
              ),
            ),
          ),
        const AuthErrorBanner(),
        Expanded(
          child: IndexedStack(
            index: _currentIndex,
            clipBehavior: Clip.none,
            children: [
              for (var i = 0; i < _screens.length; i++)
                ExcludeFocus(
                  excluding: i != _currentIndex,
                  child: TickerMode(enabled: i == _currentIndex, child: _screens[i]),
                ),
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _buildScreens(bool offline) {
    return [for (final tab in _getVisibleTabs(offline)) _buildScreenSlot(tab.id)];
  }

  Widget _buildScreenSlot(NavigationTabId tab) {
    if (!_mountedTabs.contains(tab)) return const SizedBox.shrink();

    return switch (tab) {
      NavigationTabId.discover => DiscoverScreen(
        key: _screenKeys[tab],
        worldsShell: _worldsShell,
        onKidsBrowse: (kind) =>
            _selectTab(kind == MediaKind.movie ? NavigationTabId.kidsMovies : NavigationTabId.kidsShows),
      ),
      NavigationTabId.favorites => FavoritesScreen(
        key: _screenKeys[tab],
        onHome: _tvCinema ? _returnFromCinema : null,
        onSidebar: _tvCinema && !_usesTopDock ? _focusSidebar : null,
        utilities: _tvCinema ? _cinemaUtilities(tab) : null,
        onUtilities: _focusFirstDockUtility,
      ),
      NavigationTabId.explore => ExploreScreen(
        key: _screenKeys[tab],
        dockActions: _tvCinema && _usesTopDock ? _exploreActions : null,
      ),
      NavigationTabId.libraries => LibrariesScreen(
        key: _screenKeys[tab],
        onHome: _tvCinema ? _returnFromCinema : null,
        onSidebar: _tvCinema && !_usesTopDock ? _focusSidebar : null,
        menuFocus: _libraryMenuFocus,
        onUtilities: _focusFirstDockUtility,
        utilities: _cinemaUtilities(tab),
        onLibraryOrderChanged: _onLibraryOrderChanged,
        onLibrarySelected: _handleLibrariesScreenSelected,
      ),
      NavigationTabId.liveTv => LiveTvScreen(key: _screenKeys[tab]),
      NavigationTabId.search => SearchScreen(key: _screenKeys[tab], onBack: _handleSearchBack),
      NavigationTabId.downloads => DownloadsScreen(
        key: _screenKeys[tab],
        offline: _isOffline,
        reconnecting: _isReconnecting,
        onReconnect: _triggerReconnect,
        onAddServer: _addServerFromOffline,
      ),
      NavigationTabId.settings => SettingsScreen(key: _screenKeys[tab]),
      NavigationTabId.kidsMovies => KidsCatalogScreen(key: _screenKeys[tab], kind: MediaKind.movie),
      NavigationTabId.kidsShows => KidsCatalogScreen(key: _screenKeys[tab], kind: MediaKind.show),
      NavigationTabId.kidsWorlds => const SizedBox.shrink(),
    };
  }

  /// Normalize tab ID when switching between offline/online modes.
  /// Preserves the current tab if it exists in the new mode, otherwise defaults to first tab.
  NavigationTabId _normalizeTabForMode(NavigationTabId currentTab, bool isOffline) {
    final tabs = _getVisibleTabs(isOffline);
    if (tabs.any((t) => t.id == currentTab)) return currentTab;
    return _defaultTabForMode(isOffline);
  }

  NavigationTabId _defaultTabForMode(bool isOffline) => NavigationTab.resolveDefaultTab(
    isOffline: isOffline,
    hasLiveTv: _hasLiveTv,
    hasExplore: _lastHasExplore,
    hasFavorites: _lastHasFavorites,
    preferredStartup: SettingsService.instanceOrNull?.read(SettingsService.startupSection),
  );

  void _triggerReconnect() {
    if (_isReconnecting) return;
    setState(() {
      _isReconnecting = true;
      _screens = _buildScreens(_isOffline);
    });

    final multiServerProvider = context.read<MultiServerProvider>();
    final serverManager = multiServerProvider.serverManager;
    final activeProfile = context.read<ActiveProfileProvider>();
    final binder = context.read<ActiveProfileBinder>();
    unawaited(() async {
      try {
        binder.start();
        // Health check first so stale "online" servers get marked offline before
        // we snapshot the offline list for reconnection.
        await serverManager.checkServerHealth();
        await serverManager.reconnectOfflineServers(forceRediscovery: true);
        if (!mounted) return;
        if (shouldRetryActiveProfileBindAfterReconnect(
          hasActiveProfile: activeProfile.active != null,
          hasVisibleConnectedServers: multiServerProvider.hasConnectedServers,
          hasManagerOnlineServers: serverManager.onlineServerIds.isNotEmpty,
          hasKnownOfflineServers: serverManager.offlineServerIds.isNotEmpty,
        )) {
          await binder.rebindActive();
        }
        if (!mounted) return;
        if (multiServerProvider.hasConnectedServers) {
          _offlineUntilConnected = false;
          _handleOfflineStatusChanged();
        } else {
          // Without this a failed press looks ignored.
          await showGlobalErrorDialog(t.errors.connectionFailed);
        }
      } finally {
        setStateIfMounted(() {
          _isReconnecting = false;
          _screens = _buildScreens(_isOffline);
        });
      }
    }());
  }

  Future<void> _addServerFromOffline() async {
    if (KidsProfileService.instance.isActiveKids || _isReconnecting) return;
    final profile = context.read<ActiveProfileProvider>().active;
    if (profile == null) return;
    final added = await Navigator.of(
      context,
    ).push<bool>(MaterialPageRoute(builder: (_) => AddConnectionScreen(targetProfile: profile)));
    if (mounted && added == true && _isOffline) _triggerReconnect();
  }

  /// Rebuilds navigation after a tab's availability flipped: _currentTab may
  /// need normalizing, and passthrough depends on it being the first tab.
  void _handleTabAvailabilityChanged() {
    final previousTab = _currentTab;
    final nextTab = _normalizeTabForMode(previousTab, _isOffline);
    final restoreContentFocus = previousTab != nextTab && _contentFocusScope.hasFocus;
    setState(() {
      _currentTab = nextTab;
      _mountedTabs.add(nextTab);
      _screens = _buildScreens(_isOffline);
    });
    _updateTvosMenuPassthrough();

    if (restoreContentFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _currentTab != nextTab) return;
        _onScreen<FocusableTab>(nextTab, (screen) => screen.focusActiveTabIfReady());
      });
    }
  }

  void _handleServerCapabilitiesChanged() {
    final hasLiveTv = (_multiServerProvider?.hasLiveTv ?? false) && _showLiveTvSetting;
    final hasFavorites = _multiServerProvider?.hasUserFavorites ?? false;
    if (hasLiveTv == _lastHasLiveTv && hasFavorites == _lastHasFavorites) return;
    _lastHasLiveTv = hasLiveTv;
    _lastHasFavorites = hasFavorites;

    _handleTabAvailabilityChanged();

    // A preferred startup section that was deferred until its server came
    // online just became available — switch to it via _selectTab so it gets
    // the usual visibility and focus handling. _selectTab clears
    // _pendingStartupTab.
    final pending = _pendingStartupTab;
    if (pending != null && _getVisibleTabs(_isOffline).any((t) => t.id == pending)) {
      _selectTab(pending);
    }
  }

  void _handleKidsDownloadsChanged() {
    final hasDownloads = _navigationDownloadProvider?.hasAccessibleKidsDownloads ?? false;
    if (hasDownloads == _hasKidsDownloads) return;
    _hasKidsDownloads = hasDownloads;
    if (mounted && KidsProfileService.instance.isActiveKids && !_isOffline) {
      _handleTabAvailabilityChanged();
    }
  }

  bool get _showExploreTabSetting => SettingsService.instanceOrNull?.read(SettingsService.showExploreTab) ?? true;
  bool get _showLiveTvSetting => SettingsService.instanceOrNull?.read(SettingsService.showLiveTvTab) ?? true;

  void _handleCatalogSourcesChanged() {
    final hasExplore = (_catalogSourcesProvider?.hasAnySource ?? false) && _showExploreTabSetting;
    if (hasExplore == _lastHasExplore) return;
    _lastHasExplore = hasExplore;

    _handleTabAvailabilityChanged();
  }

  void _handleOfflineStatusChanged() {
    final hasVisibleConnectedServers = context.read<MultiServerProvider>().hasConnectedServers;
    if (hasVisibleConnectedServers) _offlineUntilConnected = false;
    final providerOffline = _offlineModeProvider?.isOffline ?? false;
    final newOffline = shouldRenderMainScreenOffline(
      providerOffline: providerOffline,
      startupOfflineUntilConnected: _offlineUntilConnected,
      hasVisibleConnectedServers: hasVisibleConnectedServers,
    );

    if (newOffline == _isOffline) return;

    final previousTab = _currentTab;
    final wasOffline = _isOffline;
    final restoreContentFocus = _contentFocusScope.hasFocus;
    setState(() {
      _isReconnecting = false;
      _isOffline = newOffline;
      _selectedLibraryGlobalKey = _isOffline ? null : _selectedLibraryGlobalKey;

      if (_isOffline) {
        // Remember the online tab so we can restore it when reconnecting.
        if (!wasOffline) {
          _lastOnlineTabId = previousTab;
        }

        final normalizedTab = _normalizeTabForMode(_currentTab, _isOffline);
        _currentTab = normalizedTab;

        // Track if we auto-switched to Downloads because the previous tab was unavailable.
        _autoSwitchedToDownloads =
            previousTab != NavigationTabId.downloads && normalizedTab == NavigationTabId.downloads;
      } else {
        // Coming back online: restore the last online tab if we forced a switch to Downloads.
        final restoredTab = tabToRestoreAfterOffline(
          autoSwitchedToDownloads: _autoSwitchedToDownloads,
          isAppleTV: PlatformDetector.isAppleTV(),
          previousOnlineTab: _lastOnlineTabId,
        );
        if (restoredTab != null) {
          _currentTab = _normalizeTabForMode(restoredTab, _isOffline);
        } else {
          _currentTab = _normalizeTabForMode(_currentTab, _isOffline);
        }
        _autoSwitchedToDownloads = false;
      }
      _mountedTabs.add(_currentTab);
      _screens = _buildScreens(_isOffline);
    });
    final currentTab = _currentTab;
    if (previousTab != currentTab && restoreContentFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _currentTab != currentTab) return;
        _onScreen<FocusableTab>(currentTab, (screen) => screen.focusActiveTabIfReady());
      });
    }
    _updateTvosMenuPassthrough();

    // Refresh sidebar focus after rebuilding navigation. Not when the content
    // held focus: it keeps it (or has it restored above), and pulling it into
    // the rail would leave _isSidebarFocused false with the rail focused.
    if (!restoreContentFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _focusNavigationItem();
      });
    }

    // Ensure profile settings are warmed when coming back online
    if (!_isOffline) {
      // A launch that started offline skipped PlexHomeService's live/network
      // side, so pick it up now that we have a network. `start()` is idempotent,
      // so repeated offline/online transitions are free.
      final plexHome = _plexHomeService ??= context.read<PlexHomeService>();
      unawaited(plexHome.start());
      unawaited(() async {
        final mp = context.read<MultiServerProvider>();
        final binder = context.read<ActiveProfileBinder>();
        binder.start();
        if (!mp.hasConnectedServers && context.read<ActiveProfileProvider>().active != null) {
          await binder.rebindActive();
          if (!mounted) return;
        }
        await context.read<AccountPreferencesController>().ensureActiveLoaded();
        if (!mounted) return;
        await _primeOnlineServices(mp.serverManager);
      }());
    }
  }

  void _focusSidebar() {
    if (_usesTopDock) {
      if (_inTvFavorites) {
        _onScreen<FocusableTab>(_currentTab, (screen) => screen.focusActiveTabIfReady());
        return;
      }
      if (_inTvLibrary) {
        _libraryMenuFocus.requestFocus();
        return;
      }
    }
    if (PlatformDetector.isTV() && !PlatformDetector.isDesktopOS() && _currentTab == NavigationTabId.settings) {
      if (_tvCinema) return _returnToTvHome();
      _selectTab(NavigationTabId.discover);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focusSidebar();
      });
      return;
    }
    // Capture target before requestFocus() auto-focuses a sidebar descendant
    // and overwrites lastFocusedKey (e.g. to the Libraries toggle button).
    final targetKey = _sideNavKey.currentState?.lastFocusedKey;
    setState(() => _isSidebarFocused = true);
    _updateTvosMenuPassthrough();
    _sidebarFocusScope.requestFocus();
    // Focus the active item after the focus scope has focus
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_usesTopDock) {
        _tvDockKey.currentState?.focusActiveItem();
      } else {
        _sideNavKey.currentState?.focusActiveItem(targetKey: targetKey);
      }
    });
  }

  void _focusNavigationItem({bool home = false}) {
    if (_usesTopDock) {
      if (!home && _currentTab == NavigationTabId.search && !_isOffline && !KidsProfileService.instance.isActiveKids) {
        _dockSearchFocus.requestFocus();
      } else if (!home &&
          (_currentTab == NavigationTabId.settings || _currentTab == NavigationTabId.downloads) &&
          !KidsProfileService.instance.isActiveKids) {
        _dockProfileFocus.requestFocus();
      } else {
        _tvDockKey.currentState?.focusActiveItem(home: home);
      }
    } else if (home) {
      _sideNavKey.currentState?.focusHomeItem();
    } else {
      _sideNavKey.currentState?.focusActiveItem();
    }
  }

  bool get _showDockSearch => !_isOffline && !KidsProfileService.instance.isActiveKids;
  bool get _showDockMusic => context.read<MusicPlaybackService?>()?.currentTrack != null;

  void _focusFirstDockUtility() {
    if (_showDockMusic) {
      _dockMusicFocus.requestFocus();
    } else if (context.read<WatchTogetherProvider>().isInSession) {
      _dockWatchTogetherFocus.requestFocus();
    } else if (_showDockSearch) {
      _dockSearchFocus.requestFocus();
    } else {
      _dockProfileFocus.requestFocus();
    }
  }

  void _focusLeftOfDockSearch() {
    if (context.read<WatchTogetherProvider>().isInSession) {
      _dockWatchTogetherFocus.requestFocus();
    } else {
      if (_showDockMusic) {
        _dockMusicFocus.requestFocus();
      } else {
        _focusBeforeUtilities();
      }
    }
  }

  void _focusLeftOfDockProfile() {
    if (_showDockSearch) {
      _dockSearchFocus.requestFocus();
    } else if (context.read<WatchTogetherProvider>().isInSession) {
      _dockWatchTogetherFocus.requestFocus();
    } else {
      if (_showDockMusic) {
        _dockMusicFocus.requestFocus();
      } else {
        _focusBeforeUtilities();
      }
    }
  }

  void _openWatchTogetherRoom() {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const WatchTogetherScreen()));
  }

  void _focusContent({bool restorePreviousFocus = true}) {
    // Down from the Home dock enters Spotlight, not a remembered shelf behind it.
    if (_usesTopDock &&
        _tvCinema &&
        _currentTab == NavigationTabId.discover &&
        !KidsProfileService.instance.isActiveKids &&
        SettingsService.instance.read(SettingsService.showHeroSection)) {
      restorePreviousFocus = false;
    }
    setState(() => _isSidebarFocused = false);
    _updateTvosMenuPassthrough();
    if (restorePreviousFocus) {
      _contentFocusScope.requestFocus();
    }
    // Only programmatically focus if the scope didn't auto-restore a child.
    // This preserves the user's focus position when returning from sidebar.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (restorePreviousFocus && _contentFocusScope.focusedChild != null) return;
      _onScreen<FocusableTab>(_currentTab, (screen) => screen.focusActiveTabIfReady());
    });
  }

  /// _isSidebarFocused is hand-toggled; if anything moves real focus into the
  /// content scope without going through _focusContent (e.g. a deferred
  /// focusActiveTabIfReady), collapse the rail to match reality.
  void _syncSidebarFocusWithContent() {
    if (!mounted || !_isSidebarFocused || !_contentFocusScope.hasFocus) return;
    setState(() => _isSidebarFocused = false);
    _updateTvosMenuPassthrough();
  }

  void _handleOverlaySheetOpenChanged(bool open) {
    if (_isOverlaySheetOpen == open) return;
    _isOverlaySheetOpen = open;
    _updateTvosMenuPassthrough();
  }

  double _sideNavigationWidth(BuildContext context, {required bool alwaysExpanded}) {
    final isExpanded = alwaysExpanded || _isSidebarFocused;
    return isExpanded
        ? SideNavigationRailState.expandedWidth
        : SideNavigationRailState.collapsedWidthForContext(context);
  }

  bool get _shouldPassTvosMenuToSystem {
    final tabs = _getVisibleTabs(_isOffline);
    return shouldPassTvosMenuToSystem(
      isAppleTV: PlatformDetector.isAppleTV(),
      isShowingProfileSelection: _isShowingProfileSelection,
      isOverlaySheetOpen: _isOverlaySheetOpen,
      isRouteCurrent: ModalRoute.of(context)?.isCurrent == true,
      isSidebarFocused: _isSidebarFocused,
      hasVisibleTabs: tabs.isNotEmpty,
      isCurrentTabRoot: tabs.isNotEmpty && _currentTab == tabs.first.id,
    );
  }

  void _setTvosMenuPassthrough(bool enabled) {
    if (!PlatformDetector.isAppleTV()) return;
    unawaited(TvosSystemNavigationService.setMenuPassthroughEnabled(enabled));
  }

  void _updateTvosMenuPassthrough() {
    if (!mounted) return;
    _setTvosMenuPassthrough(_shouldPassTvosMenuToSystem);
  }

  /// Suppress stray back events after a child route pops.
  /// On Android TV the platform popRoute can arrive before the key events,
  /// so BackKeySuppressorObserver misses them and they leak into _handleBackKey.
  bool _suppressBackAfterPop = false;

  KeyEventResult _handleMainBack() {
    final tabs = _getVisibleTabs(_isOffline);
    if (tabs.isEmpty) return KeyEventResult.handled;

    final homeTab = tabs.first.id;
    if (_currentTab != homeTab) {
      if (_usesTopDock && _tvCinema && homeTab == NavigationTabId.discover) {
        _returnToTvHome();
        return KeyEventResult.handled;
      }
      _selectTab(homeTab);
      // Keep the focus ring in step with the new selection; the sidebar scope
      // already has focus, so no post-frame deferral is needed.
      _focusNavigationItem(home: true);
      return KeyEventResult.handled;
    }

    // The tvOS engine normally passes root Menu presses through to UIKit. If a
    // stale event still reaches Flutter, avoid showing an exit prompt that
    // cannot be honored app-side. Log it: a Menu swallowed here with the
    // picker up or focus off this route is how read as a dead remote.
    if (PlatformDetector.isAppleTV()) {
      appLogger.d(
        'tvOS Menu reached MainScreen at the home root: '
        'passthrough=$_shouldPassTvosMenuToSystem picker=$_isShowingProfileSelection '
        'focus=${FocusManager.instance.primaryFocus?.debugLabel}',
      );
      return KeyEventResult.handled;
    }

    _confirmRootExit();
    return KeyEventResult.handled;
  }

  void _showProfileHome() {
    if (!mounted) return;
    final tabs = _getVisibleTabs(_isOffline);
    if (tabs.isNotEmpty) _selectTab(tabs.first.id);
  }

  void _confirmRootExit() {
    if (!_exitHint.confirm(context, t.common.exitHint, countdown: true)) return;
    if (PlatformDetector.isDesktopOS()) {
      _requestDesktopExit();
    } else {
      unawaited(AppExitService.requestExit());
    }
  }

  KeyEventResult _handleMainBackKeyAction(KeyEvent event) {
    if (!event.logicalKey.isBackKey) return KeyEventResult.ignored;

    if (BackKeyUpSuppressor.consumeIfSuppressed(event)) {
      return KeyEventResult.handled;
    }

    // AppleTV: KeyDown does the work, KeyUp is consumed silently. See the
    // matching comment in handleBackKeyAction for why the suppressor pattern
    // doesn't fit here.
    if (PlatformDetector.isAppleTV() && event is KeyDownEvent) {
      final result = _handleMainBack();
      if (result == KeyEventResult.handled) {
        BackKeyCoordinator.markHandled();
      }
      return result;
    }
    if (PlatformDetector.isAppleTV() && event is KeyUpEvent) {
      return KeyEventResult.handled;
    }

    if (event is KeyUpEvent) {
      final result = _handleMainBack();
      if (result == KeyEventResult.handled) {
        BackKeyCoordinator.markHandled();
      }
      return result;
    }
    if (event is KeyDownEvent || event is KeyRepeatEvent) {
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  KeyEventResult _handleBackKey(KeyEvent event) {
    if (ModalRoute.of(context)?.isCurrent != true) {
      return KeyEventResult.ignored;
    }

    if (_suppressBackAfterPop && event.logicalKey.isBackKey) {
      if (event is KeyUpEvent) _suppressBackAfterPop = false;
      return KeyEventResult.handled;
    }

    if (_usesTopDock && (_inCinema || _inTvSearch)) return handleBackKeyAction(event, _handleCinemaBack);
    if (!_isSidebarFocused) {
      // Content focused → move to sidebar
      return handleBackKeyAction(event, _focusSidebar);
    }

    return _handleMainBackKeyAction(event);
  }

  /// F11 toggles OS fullscreen from anywhere in the main UI. The in-player
  /// hotkey (default `f`) only works while the player is mounted; this is
  /// the escape hatch when fullscreen persists after the player closes.
  KeyEventResult _handleFullscreenShortcut(KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (event.logicalKey != LogicalKeyboardKey.f11) return KeyEventResult.ignored;
    if (!PlatformDetector.isDesktopOS()) return KeyEventResult.ignored;

    unawaited(FullscreenStateManager().toggleFullscreen());
    return KeyEventResult.handled;
  }

  /// Desktop physical-keyboard Escape at root Home is reserved for leaving
  /// window fullscreen; it never opens the exit dialog, so an Escape
  /// aimed at fullscreen can't close the app. In TV mode Escape is the
  /// remote's Back and keeps the exit-dialog path, as do gamepad B,
  /// companion-remote back, and system back. On macOS this also keeps player
  /// Escape away from native fullscreen, which is window state shared by
  /// every route.
  KeyEventResult _handleDesktopRootEscape(KeyEvent event) {
    final tabs = _getVisibleTabs(_isOffline);
    final shouldHandle = shouldHandleDesktopRootEscape(
      isDesktop: PlatformDetector.isDesktopOS(),
      // A desktop in TV layout is still a physical keyboard: Escape keeps
      // its leave-fullscreen meaning instead of becoming remote Back.
      isTV: PlatformDetector.isTV() && !PlatformDetector.isDesktopOS(),
      isPhysicalKeyboardEvent: event.isPhysicalKeyboardEvent,
      logicalKey: event.logicalKey,
      isCurrentRoute: ModalRoute.of(context)?.isCurrent == true,
      isHomeTab: tabs.isNotEmpty && _currentTab == tabs.first.id,
    );
    if (!shouldHandle) return KeyEventResult.ignored;

    if (event is KeyUpEvent) {
      BackKeyCoordinator.markHandled();
      unawaited(FullscreenStateManager().exitFullscreenIfActive());
    }
    return event is KeyDownEvent || event is KeyRepeatEvent || event is KeyUpEvent
        ? KeyEventResult.handled
        : KeyEventResult.ignored;
  }

  KeyEventResult _handlePageRefreshShortcut(KeyEvent event) {
    return dispatchPageRefreshShortcut(event, _screenKeys[_currentTab]?.currentState);
  }

  /// Handle Cmd+F (macOS) / Ctrl+F (Windows/Linux) to navigate to search.
  KeyEventResult _handleSearchShortcut(KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (event.logicalKey != LogicalKeyboardKey.keyF) return KeyEventResult.ignored;

    final isMetaPressed = HardwareKeyboard.instance.isMetaPressed;
    final isControlPressed = HardwareKeyboard.instance.isControlPressed;

    final isMacShortcut = Platform.isMacOS && isMetaPressed && !isControlPressed;
    final isOtherShortcut = !Platform.isMacOS && isControlPressed && !isMetaPressed;

    if (!isMacShortcut && !isOtherShortcut) return KeyEventResult.ignored;
    if (_isOffline) return KeyEventResult.handled;

    _selectTab(NavigationTabId.search);
    if (_isSidebarFocused) _focusContent();
    // Schedule focus after the frame so the search screen is visible in the IndexedStack
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _onScreen<SearchInputFocusable>(NavigationTabId.search, (screen) => screen.focusSearchInput());
    });
    return KeyEventResult.handled;
  }

  /// Handle Cmd+, (macOS) / Ctrl+, (Windows/Linux) to open settings.
  /// Only sees the chord while this route has focus; [SettingsShortcut] above
  /// the profile navigator covers pushed content routes.
  KeyEventResult _handleSettingsShortcut(KeyEvent event) {
    if (!isSettingsShortcut(event)) return KeyEventResult.ignored;
    _openSettings();
    return KeyEventResult.handled;
  }

  @override
  void didPush() {
    // Called when this route has been pushed (initial navigation)
    if (_currentTab == NavigationTabId.discover) {
      _onDiscoverBecameVisible();
    }
  }

  @override
  void didPushNext() {
    _exitHint.clear();
    _setTvosMenuPassthrough(false);
    // A pushed detail route covers the bottom bar — drop the mini-player to
    // the true (safe-area) bottom while it's hidden.
    _miniPlayerInsets?.setNavBarSuspended(true);
    // Called when a child route is pushed on top (e.g., video player)
    if (_currentTab == NavigationTabId.discover) {
      _onScreen<TabVisibilityAware>(NavigationTabId.discover, (screen) => screen.onTabHidden());
    }
  }

  @override
  void didPopNext() {
    // Suppress stray back key events from the pop that just returned us here
    _suppressBackAfterPop = true;
    // Auto-clear after 2 frames in case no back event arrives
    WidgetsBinding.instance.addPostFrameCallback((_) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _suppressBackAfterPop = false;
      });
    });

    // Called when returning to this route from a child route (e.g., from video player)
    _updateTvosMenuPassthrough();
    _miniPlayerInsets?.setNavBarSuspended(false);
    if (_currentTab == NavigationTabId.discover) {
      _onScreen<DiscoverScreenState>(NavigationTabId.discover, (screen) => screen.onRouteShown());
      _onDiscoverBecameVisible();
    }
  }

  void _onDiscoverBecameVisible() {
    appLogger.d('Navigated to home');
    // Refresh content when returning to discover page
    _onScreen<Refreshable>(NavigationTabId.discover, (screen) => screen.refresh());
  }

  void _onLibraryOrderChanged() {
    // Refresh side navigation when library order changes
    _sideNavKey.currentState?.reloadLibraries();
  }

  /// Invalidate cached data across screens after a profile switch.
  /// The [ActiveProfileBinder] has already pushed fresh per-server tokens
  /// into [MultiServerManager], so this just clears UI caches and refreshes
  /// the visible screens.
  Future<void> _invalidateAllScreens() async {
    appLogger.d('Invalidating screen data after profile switch');

    final multiServerProvider = context.read<MultiServerProvider>();
    final hiddenLibrariesProvider = context.read<HiddenLibrariesProvider>();
    final librariesProvider = context.read<LibrariesProvider>();
    final playbackStateProvider = context.read<PlaybackStateProvider>();

    // Drop volatile API cache rows before screens kick off their refetch.
    // Pinned rows back offline downloads and must survive profile switches.
    try {
      await ApiCache.clearRegisteredVolatile();
    } catch (e, st) {
      appLogger.w('Failed to clear ApiCache on profile switch', error: e, stackTrace: st);
    }

    await hiddenLibrariesProvider.refresh();
    if (!mounted) return;

    librariesProvider.clear();

    if (multiServerProvider.serverManager.serverIds.isNotEmpty) {
      if (!mounted) return;
      context.read<OfflineWatchSyncService>().onServersConnected();
      // Profile switches re-bind connections — give DownloadProvider a chance
      // to repopulate metadata that the per-backend caches now resolve.
      unawaited(context.read<DownloadProvider>().refreshMetadataFromCache());
      librariesProvider.initialize(multiServerProvider.aggregationService);
      await librariesProvider.refresh();
    }

    playbackStateProvider.clearShuffle();

    _fullRefreshContentTabs();
  }

  void _openKidsWorlds() {
    if (_isOffline || !KidsProfileService.instance.isActiveKids) return;
    if (_currentTab != NavigationTabId.discover) _selectTab(NavigationTabId.discover);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _currentTab == NavigationTabId.discover && KidsProfileService.instance.isActiveKids) {
        _onScreen<DiscoverScreenState>(_currentTab, (screen) => screen.openKidsWorlds());
      }
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  void _selectTab(NavigationTabId tab, {bool focusSearchInput = true}) {
    _exitHint.clear();
    if (tab == NavigationTabId.kidsWorlds) return _openKidsWorlds();
    if (KidsProfileService.instance.isActiveKids && tab == NavigationTabId.settings) {
      unawaited(Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const KidsSettingsScreen())));
      return;
    }
    // Guard: ignore if tab isn't available in current mode
    if (!_getVisibleTabs(_isOffline).any((t) => t.id == tab)) return;

    final previousTab = _currentTab;
    if (previousTab != tab) {
      _searchBack?.cancel();
      _searchOrigin = _usesTopDock && tab == NavigationTabId.search ? previousTab : null;
    }
    if (previousTab != tab && PlatformDetector.isMobile(context)) FocusScope.of(context).unfocus();
    final wasMounted = _mountedTabs.contains(tab);
    setState(() {
      _currentTab = tab;
      if (!wasMounted) {
        _mountedTabs.add(tab);
        _screens = _buildScreens(_isOffline);
      }
      // An explicit selection cancels any deferred startup-section switch.
      _pendingStartupTab = null;
      if (!_isOffline) {
        _lastOnlineTabId = tab;
      } else if (previousTab != tab) {
        // User made an explicit offline selection, so don't auto-restore later.
        _autoSwitchedToDownloads = false;
      }
    });
    _updateTvosMenuPassthrough();

    if (previousTab != tab) {
      // The previous tab is necessarily mounted because it was current.
      _onScreen<TabVisibilityAware>(previousTab, (screen) => screen.onTabHidden());
    }

    void notifySelectedScreen() {
      if (previousTab != tab) {
        _onScreen<TabVisibilityAware>(tab, (screen) => screen.onTabShown());
        // Back-to-home keeps the sidebar focused (chain: content → sidebar →
        // home → exit); stealing focus here left _isSidebarFocused stuck true
        // while real focus sat on a content card.
        // A companion-remote search (focusSearchInput: false) must NOT focus the
        // search input, since focusing it auto-opens the on-screen keyboard; the
        // query submit focuses results instead.
        if (!_isSidebarFocused && (tab != NavigationTabId.search || focusSearchInput)) {
          _onScreen<FocusableTab>(tab, (screen) => screen.focusActiveTabIfReady());
        }
      }

      // Discover: always refresh content (even on re-selection)
      if (!_isOffline && tab == NavigationTabId.discover) {
        _onDiscoverBecameVisible();
      }
    }

    if (wasMounted) {
      notifySelectedScreen();
    } else {
      // A promoted slot does not have a State until this setState has built.
      // Imperative visibility/focus work must wait rather than silently miss.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _currentTab != tab) return;
        notifySelectedScreen();
      });
    }

    // Focus search input after rebuild so IndexedStack has made it visible.
    // Skipped for a companion-remote search (focusSearchInput: false), whose
    // submit runs the search and focuses results without opening the keyboard.
    if (tab == NavigationTabId.search && focusSearchInput) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _currentTab == NavigationTabId.search) {
          _onScreen<SearchInputFocusable>(NavigationTabId.search, (screen) => screen.focusSearchInput());
        }
      });
    }
  }

  /// Handle library selection from side navigation rail
  void _selectLibrary(String libraryGlobalKey) {
    if (!_getVisibleTabs(_isOffline).any((tab) => tab.id == NavigationTabId.libraries)) return;

    _selectedLibraryGlobalKey = libraryGlobalKey;
    _selectTab(NavigationTabId.libraries);
    // A first visit promotes LibrariesScreen in _selectTab. Wait for its State
    // before applying the requested library and focus; neither action may drop.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _onScreen<LibraryLoadable>(NavigationTabId.libraries, (screen) => screen.loadLibraryByKey(libraryGlobalKey));
      _onScreen<FocusableTab>(NavigationTabId.libraries, (screen) => screen.focusActiveTabIfReady());
    });
  }

  void _openSettings() {
    if (PlatformDetector.shouldUseSideNavigation(context)) {
      _selectTab(NavigationTabId.settings);
      _focusContent(restorePreviousFocus: false);
      return;
    }

    Navigator.push(context, buildSettingsRoute());
  }

  void _handleLibrariesScreenSelected(String libraryGlobalKey) {
    if (_selectedLibraryGlobalKey == libraryGlobalKey) return;
    setState(() => _selectedLibraryGlobalKey = libraryGlobalKey);
  }

  void _showLibraryQuickPicker(BuildContext context) {
    if (_isOffline) return;
    if (PlatformDetector.isTV()) {
      unawaited(_showTvLibraryDropdown(context));
      return;
    }

    final controller = OverlaySheetController.of(context);
    final groupByServer = SettingsService.instanceOrNull?.read(SettingsService.groupLibrariesByServer) ?? false;

    controller
        .show<String>(
          showDragHandle: !PlatformDetector.isTV(),
          alignment: PlatformDetector.isTV() ? Alignment.center : Alignment.bottomCenter,
          builder: (sheetContext) {
            return Consumer2<LibrariesProvider, HiddenLibrariesProvider>(
              builder: (context, librariesProvider, hiddenLibrariesProvider, _) {
                if (!hiddenLibrariesProvider.isInitialized) {
                  return LibraryQuickPickerSheet(
                    libraries: const [],
                    selectedLibraryKey: _selectedLibraryGlobalKey,
                    isLoading: true,
                    groupByServer: groupByServer,
                    emptyMessage: t.libraries.noLibrariesFound,
                    onSelected: (libraryGlobalKey) => controller.close(libraryGlobalKey),
                  );
                }

                final allLibraries = librariesProvider.libraries;
                final hiddenKeys = hiddenLibrariesProvider.hiddenLibraryKeys;
                final visibleLibraries = allLibraries
                    .where((library) => !hiddenKeys.contains(library.globalKey))
                    .toList();
                final emptyMessage = allLibraries.isEmpty
                    ? t.libraries.noLibrariesFound
                    : t.libraries.allLibrariesHidden;

                return LibraryQuickPickerSheet(
                  libraries: visibleLibraries,
                  selectedLibraryKey: _selectedLibraryGlobalKey,
                  isLoading: librariesProvider.isLoading,
                  groupByServer: groupByServer,
                  emptyMessage: emptyMessage,
                  onSelected: (libraryGlobalKey) => controller.close(libraryGlobalKey),
                );
              },
            );
          },
        )
        .then((libraryGlobalKey) {
          if (!mounted || libraryGlobalKey == null) return;
          _selectLibrary(libraryGlobalKey);
        });
  }

  Future<void> _showTvLibraryDropdown(BuildContext context) async {
    final size = MediaQuery.sizeOf(context);
    final anchor = _tvDockKey.currentState?.libraryAnchorRect() ?? Rect.fromLTWH(size.width / 3, 0, 100, 56);
    final layout = context.read<HomeLayoutProvider?>()?.layout.tvLibraryLayout ?? TvLibraryLayout.quickMenu;
    final selected = await showGeneralDialog<String>(
      context: context,
      useRootNavigator: false,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black.withValues(alpha: .32),
      transitionDuration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 160),
      pageBuilder: (dialogContext, _, _) => Consumer2<LibrariesProvider, HiddenLibrariesProvider>(
        builder: (context, libraries, hidden, _) {
          final visible = hidden.isInitialized
              ? libraries.libraries.where((library) => !hidden.hiddenLibraryKeys.contains(library.globalKey)).toList()
              : <MediaLibrary>[];
          return TvLibraryDropdown(
            anchor: anchor,
            layout: layout,
            libraries: visible,
            selectedKey: _selectedLibraryGlobalKey,
            loading: libraries.isLoading || !hidden.isInitialized,
            emptyMessage: libraries.libraries.isEmpty ? t.libraries.noLibrariesFound : t.libraries.allLibrariesHidden,
            onSelected: (key) => Navigator.of(dialogContext).pop(key),
            onClose: () => Navigator.of(dialogContext).pop(),
          );
        },
      ),
      transitionBuilder: (_, animation, _, child) => FadeTransition(opacity: animation, child: child),
    );
    if (!mounted) return;
    if (selected != null) {
      _selectLibrary(selected);
      _focusContent(restorePreviousFocus: false);
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _tvDockKey.currentState?.focusLibraries();
      });
    }
  }

  /// Whether the Live TV tab is currently visible
  /// Use the synchronized value so screens list and nav bar always agree.
  /// Updated by _handleServerCapabilitiesChanged when the provider notifies.
  bool get _hasLiveTv => _lastHasLiveTv;

  List<NavigationTab> _getVisibleTabs(bool isOffline) {
    return NavigationTab.getVisibleTabs(
      isOffline: isOffline,
      hasLiveTv: _hasLiveTv,
      hasExplore: _lastHasExplore,
      hasFavorites: _lastHasFavorites,
      hasKidsDownloads: _hasKidsDownloads,
    );
  }

  Widget _worldsShell(BuildContext context, Widget overview) {
    if (!mounted || _isOffline || !PlatformDetector.isMobile(context) || !KidsProfileService.instance.useKidsTheme) {
      return overview;
    }
    final tabs = _getBottomNavigationTabs(context);
    void select(NavigationTabId tab) {
      if (tab == NavigationTabId.kidsWorlds || !mounted || ModalRoute.isCurrentOf(context) != true) return;
      Navigator.of(context).pop();
      _selectTab(tab);
    }

    final landscape = PlatformDetector.shouldUseLandscapeNavigationRail(context);
    return MobileShellScaffold(
      body: landscape
          ? Row(
              children: [
                MobileNavigationRail(
                  tabs: tabs,
                  selectedTab: NavigationTabId.kidsWorlds,
                  showLabels: true,
                  profile: PlatformDetector.isLandscapeTablet(context) ? const KidsProfileMenu() : null,
                  onDestinationSelected: select,
                ),
                Expanded(child: overview),
              ],
            )
          : overview,
      bottomNavigationBar: landscape
          ? null
          : LurokaMobileNavigation(tabs: tabs, selected: NavigationTabId.kidsWorlds, onSelected: select),
    );
  }

  List<NavigationTab> _getBottomNavigationTabs(BuildContext context) {
    final tablet = PlatformDetector.isMobile(context) && MediaQuery.sizeOf(context).shortestSide >= 600;
    final hasDownloads =
        tablet &&
        !KidsProfileService.instance.isActiveKids &&
        context.select<DownloadProvider, bool>((provider) => provider.hasVisibleDownloads);
    return mainScreenBottomNavigationTabs(
      visibleTabs: _getVisibleTabs(_isOffline),
      isMobile: PlatformDetector.isMobile(context),
      isOffline: _isOffline,
      currentTab: _currentTab,
      isTablet: tablet,
      hasDownloads: hasDownloads,
    );
  }

  /// Invoke [fn] on a mounted tab's current [State] when it implements the
  /// capability [T]. Passive broadcasts deliberately tolerate an unvisited
  /// tab; imperative actions select it first and defer until after its build.
  void _onScreen<T>(NavigationTabId tab, void Function(T state) fn) {
    if (_screenKeys[tab]?.currentState case final T state) fn(state);
  }

  /// Full-refresh mounted primary content tabs after profile invalidation.
  /// Unvisited tabs have no stale UI state and initialize against the rebound
  /// providers when they are first selected.
  void _fullRefreshContentTabs() {
    for (final tab in _contentTabs) {
      _onScreen<FullRefreshable>(tab, (screen) => screen.fullRefresh());
    }
  }

  /// Online-entry variant used by [_primeOnlineServices]. Only mounted tabs
  /// need priming: an unvisited tab performs its initial load when selected,
  /// and mounting it here would restore the startup work this lazy stack avoids.
  void _primeContentTabs() {
    for (final tab in _contentTabs) {
      _onScreen<FullRefreshable>(tab, (screen) => screen.primeRefresh());
    }
  }

  static const _contentTabs = [
    NavigationTabId.discover,
    NavigationTabId.favorites,
    NavigationTabId.libraries,
    NavigationTabId.search,
    NavigationTabId.kidsMovies,
    NavigationTabId.kidsShows,
  ];

  Widget _buildBottomNavigationBar(BuildContext context, {required bool hideLabels}) {
    final showLabels = KidsProfileService.instance.isActiveKids || !hideLabels;
    final tabs = _getBottomNavigationTabs(context);
    final selectedIndex = tabs.indexWhere((tab) => tab.id == _currentTab);
    if (PlatformDetector.isMobile(context)) {
      return LurokaMobileNavigation(
        tabs: tabs,
        selected: _currentTab,
        onSelected: _selectTab,
        onDestinationDoubleTap: (tab) {
          if (_currentTab != tab) _selectTab(tab);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted || _currentTab != tab) return;
            if (tab == NavigationTabId.discover) {
              _onScreen<HomeScrollToTop>(tab, (screen) => screen.scrollHomeToTop());
            } else {
              _onScreen<MobileScrollToTop>(tab, (screen) => screen.scrollToTop());
            }
          });
        },
        showLabels: showLabels,
        onLibrariesLongPress: _isOffline ? null : () => _showLibraryQuickPicker(context),
      );
    }
    final navigationBar = NavigationBar(
      selectedIndex: selectedIndex >= 0 ? selectedIndex : 0,
      onDestinationSelected: (i) {
        if (i >= 0 && i < tabs.length) _selectTab(tabs[i].id);
      },
      labelBehavior: showLabels
          ? NavigationDestinationLabelBehavior.alwaysShow
          : NavigationDestinationLabelBehavior.alwaysHide,
      destinations: tabs.map((tab) => tab.toDestination()).toList(),
    );

    final librariesIndex = tabs.indexWhere((tab) => tab.id == NavigationTabId.libraries);
    if (tabs.isEmpty) return navigationBar;

    return LayoutBuilder(
      builder: (context, constraints) {
        if (!constraints.hasBoundedWidth) return navigationBar;

        // A destination gets an equal share of the bar and spends all of it on
        // the label, so that share is what the labels have to fit into.
        final itemWidth = constraints.maxWidth / tabs.length;
        final bar = !showLabels
            ? navigationBar
            : NavigationLabelScale(
                labels: [for (final tab in tabs) tab.getLabel()],
                labelWidth: itemWidth,
                style: navigationBarLabelStyle(context),
                child: navigationBar,
              );
        if (librariesIndex < 0) return bar;

        final isRtl = Directionality.of(context) == TextDirection.rtl;
        final left = isRtl ? constraints.maxWidth - (itemWidth * (librariesIndex + 1)) : itemWidth * librariesIndex;

        return Stack(
          children: [
            bar,
            Positioned(
              left: left,
              top: 0,
              bottom: 0,
              width: itemWidth,
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                excludeFromSemantics: true,
                onLongPress: () {
                  Feedback.forLongPress(context);
                  _showLibraryQuickPicker(context);
                },
                child: const SizedBox.expand(),
              ),
            ),
          ],
        );
      },
    );
  }

  /// Report the mobile navigation area's rendered extent to the mini-player
  /// inset controller after this frame: the bottom bar's height in portrait,
  /// the leading rail's width in landscape (the bar mixes NavigationBar,
  /// optional offline banner, and label modes — measuring beats re-deriving).
  void _scheduleNavBarMeasure({required bool rail}) {
    final controller = _miniPlayerInsets;
    if (controller == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final box = _navBarKey.currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) return;
      controller.setNavInsets(bottom: rail ? 0 : box.size.height, start: rail ? box.size.width : 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    final useSideNav = PlatformDetector.shouldUseSideNavigation(context);

    return _buildContent(context, useSideNav);
  }

  Widget _buildContent(BuildContext context, bool useSideNav) {
    if (_usesTopDock) {
      return TvEdgeMenuRegion(
        child: TvHomeStartup(
          key: _homeStartup,
          initialSession: widget.initialSession && _pendingStartupTab == null,
          enabled: _tvCinema && !_isOffline && _currentTab == NavigationTabId.discover,
          child: _buildTvShell(context),
        ),
      );
    }
    if (useSideNav) {
      return SettingValueBuilder<bool>(
        pref: SettingsService.alwaysKeepSidebarOpen,
        builder: (context, alwaysExpanded, _) {
          final targetContentOffset = _sideNavigationWidth(context, alwaysExpanded: alwaysExpanded);
          final reservedContentOffset = alwaysExpanded
              ? SideNavigationRailState.expandedWidth
              : SideNavigationRailState.collapsedWidthForContext(context);

          return OverlaySheetHost(
            onOpenChanged: _handleOverlaySheetOpenChanged,
            // canPop:false blocks the system route-pop (matching the old inert
            // PopScope). The dpad/key back chain (content → top tabs → sidebar →
            // home) is owned entirely by the key path below; there is NO
            // onSystemBack because a pure popRoute must not short-circuit that
            // chain to home. The host still closes an open sheet on system back.
            canPop: false,
            child: Focus(
              onKeyEvent: (node, event) {
                final rootEscapeResult = _handleDesktopRootEscape(event);
                if (rootEscapeResult == KeyEventResult.handled) return rootEscapeResult;
                final fullscreenResult = _handleFullscreenShortcut(event);
                if (fullscreenResult == KeyEventResult.handled) return fullscreenResult;
                final refreshResult = _handlePageRefreshShortcut(event);
                if (refreshResult == KeyEventResult.handled) return refreshResult;
                final searchResult = _handleSearchShortcut(event);
                if (searchResult == KeyEventResult.handled) return searchResult;
                final settingsResult = _handleSettingsShortcut(event);
                if (settingsResult == KeyEventResult.handled) return settingsResult;
                return _handleBackKey(event);
              },
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final viewportWidth = constraints.maxWidth;
                  // Layout from the tween END value: deriving it from the
                  // animated value changed MainScreenFocusScope every tick
                  // of the sidebar expansion, rebuilding every dependent
                  // (the whole TV content tree) per frame. The slide is a
                  // paint-only translate on the content below instead.
                  final contentLayout = mainScreenSideNavigationContentLayout(
                    viewportWidth: viewportWidth,
                    currentSideNavigationWidth: targetContentOffset,
                    reservedSideNavigationWidth: reservedContentOffset,
                  );
                  return MainScreenFocusScope(
                    focusSidebar: _focusSidebar,
                    sideNavigationWidth: targetContentOffset,
                    reservedSideNavigationWidth: reservedContentOffset,
                    foregroundLeft: contentLayout.left,
                    foregroundWidth: contentLayout.width,
                    viewportWidth: viewportWidth,
                    selectLibrary: _selectLibrary,
                    openSettings: _openSettings,
                    child: SideNavigationScope(
                      child: Stack(
                        clipBehavior: Clip.hardEdge,
                        children: [
                          Positioned.fill(child: ColoredBox(color: Theme.of(context).scaffoldBackgroundColor)),
                          Positioned(
                            top: 0,
                            bottom: 0,
                            left: contentLayout.left,
                            width: contentLayout.width,
                            child: TweenAnimationBuilder<double>(
                              duration: SideNavigationRailState.expandDuration,
                              curve: SideNavigationRailState.expandCurve,
                              tween: Tween<double>(end: targetContentOffset),
                              child: FocusScope(
                                node: _contentFocusScope,
                                // No autofocus - we control focus programmatically to prevent
                                // autofocus from stealing focus back after setState() rebuilds
                                child: _buildTickerAwareStack(context),
                              ),
                              // Duration/curve must stay in sync with
                              // SideNavigationBleedBuilder and the rail's width
                              // animation so all three track tick for tick.
                              builder: (context, contentLeftPadding, contentChild) {
                                return Transform.translate(
                                  offset: Offset(contentLeftPadding - targetContentOffset, 0),
                                  child: contentChild!,
                                );
                              },
                            ),
                          ),
                          // Scrim behind the modal (hover/touch) rail
                          // overlay; purely visual so content stays
                          // interactive and hover-out still collapses.
                          Positioned.fill(
                            child: IgnorePointer(
                              child: AnimatedOpacity(
                                opacity: _isSidebarFloatingPanel ? 1.0 : 0.0,
                                duration: SideNavigationRailState.expandDuration,
                                curve: SideNavigationRailState.expandCurve,
                                child: const ColoredBox(color: Color(0x66000000)),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 0,
                            bottom: 0,
                            left: 0,
                            child: FocusScope(
                              node: _sidebarFocusScope,
                              child: SideNavigationRail(
                                key: _sideNavKey,
                                selectedTab: _currentTab,
                                selectedLibraryKey: _selectedLibraryGlobalKey,
                                isOfflineMode: _isOffline,
                                isSidebarFocused: _isSidebarFocused,
                                alwaysExpanded: alwaysExpanded,
                                isReconnecting: _isReconnecting,
                                onDestinationSelected: (tab) {
                                  final restorePreviousFocus = tab == _currentTab;
                                  _selectTab(tab);
                                  _focusContent(restorePreviousFocus: restorePreviousFocus);
                                },
                                onLibrarySelected: (key) {
                                  _selectLibrary(key);
                                  _focusContent(restorePreviousFocus: false);
                                },
                                onNavigateToContent: _focusContent,
                                onFloatingPanelChanged: (floating) {
                                  if (_isSidebarFloatingPanel == floating) return;
                                  setState(() => _isSidebarFloatingPanel = floating);
                                },
                                onReconnect: _triggerReconnect,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      );
    }

    return OverlaySheetHost(
      onOpenChanged: _handleOverlaySheetOpenChanged,
      // Host owns sheet + system back; onSystemBack mirrors the old PopScope
      // (go to home tab, then press-back-twice to exit).
      canPop: false,
      onSystemBack: () {
        if (BackKeyCoordinator.consumeIfHandled()) return;
        _handleMainBack();
      },
      child: ScaffoldMessenger(
        key: ProfileNavigationScope.of(context).mainScaffoldMessengerKey,
        child: PlatformDetector.shouldUseLandscapeNavigationRail(context)
            ? _buildLandscapeShell(context)
            : _buildPortraitShell(context),
      ),
    );
  }

  /// The TV top dock is for actual TV devices. Desktop keeps the TV pages but
  /// frames them with the side navigation rail instead (kids mode on desktop
  /// still uses its dock layout).
  bool get _usesTopDock =>
      (PlatformDetector.isTV() && !PlatformDetector.isDesktopOS()) ||
      (KidsProfileService.instance.isActiveKids && PlatformDetector.shouldUseSideNavigation(context));

  bool get _tvCinema => PlatformDetector.isTV() && !KidsProfileService.instance.isActiveKids;
  bool get _inTvLibrary => _tvCinema && _currentTab == NavigationTabId.libraries;
  bool get _inTvFavorites => _tvCinema && _currentTab == NavigationTabId.favorites;
  bool get _inTvExplore => _tvCinema && _usesTopDock && _currentTab == NavigationTabId.explore;
  bool get _inCinema => _inTvLibrary || _inTvFavorites;
  bool get _inTvSearch => _currentTab == NavigationTabId.search && _usesTopDock;

  Widget _cinemaUtilities(NavigationTabId tab) => Builder(
    builder: (context) => TickerMode.valuesOf(context).enabled && _currentTab == tab && _inCinema
        ? _buildTvDockUtilities(context, cinema: true)
        : const SizedBox.shrink(),
  );

  void _handleSearchBack() {
    if (!_usesTopDock) return _focusSidebar();
    if (!_inTvSearch) return;
    final origin = _searchOrigin;
    _selectTab(
      origin != null && _getVisibleTabs(_isOffline).any((tab) => tab.id == origin) ? origin : NavigationTabId.discover,
    );
    _focusContent(restorePreviousFocus: false);
    _armSearchBack();
  }

  void _armSearchBack([ModalRoute<dynamic>? origin]) {
    final shell = ModalRoute.of(context);
    final target = origin ?? shell;
    _searchBack?.cancel();
    _searchBack = TvSearchBack(
      active: () => mounted && !_isOverlaySheetOpen && target?.isCurrent == true && shell?.isActive == true,
      home: () {
        if (target != shell) Navigator.of(context).popUntil((route) => route == shell || route.isFirst);
        if (_tvCinema && _usesTopDock) return _returnToTvHome(origin: target?.settings);
        if (_currentTab != NavigationTabId.discover) {
          _selectTab(NavigationTabId.discover);
          _focusContent(restorePreviousFocus: false);
        }
      },
    )..arm();
  }

  void _handleCinemaBack() {
    if (_inTvSearch) return _handleSearchBack();
    if (_inTvFavorites) _onScreen<FavoritesScreenState>(_currentTab, (screen) => screen.handleCinemaBack());
    if (_inTvLibrary) _onScreen<LibrariesScreenState>(_currentTab, (screen) => screen.handleCinemaBack());
  }

  void _returnFromCinema() {
    if (!_inCinema) return;
    if (!_usesTopDock) {
      _selectTab(NavigationTabId.discover);
      _focusContent(restorePreviousFocus: false);
      return;
    }
    _returnToTvHome();
  }

  void _returnToTvHome({RouteSettings? origin}) {
    final previous = _currentTab;
    final studio = origin?.name == 'studios' ? origin?.arguments : null;
    if (previous == NavigationTabId.discover && studio == null) return;
    // Keep Home from claiming the first shelf while its dock is being remounted.
    setState(() => _isSidebarFocused = true);
    if (previous != NavigationTabId.discover) _selectTab(NavigationTabId.discover);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted ||
          !_tvCinema ||
          _currentTab != NavigationTabId.discover ||
          ModalRoute.isCurrentOf(context) != true) {
        return;
      }
      final home = _screenKeys[NavigationTabId.discover]?.currentState;
      if (studio is String && home is DiscoverScreenState && home.focusStudio(studio)) return;
      if (previous == NavigationTabId.search && _showDockSearch) {
        _dockSearchFocus.requestFocus();
      } else if (previous == NavigationTabId.settings || previous == NavigationTabId.downloads) {
        _dockProfileFocus.requestFocus();
      } else {
        _tvDockKey.currentState?.focusActiveItem(target: previous);
      }
    });
  }

  void _focusBeforeUtilities() {
    if (_inTvFavorites) {
      _onScreen<FavoritesScreenState>(_currentTab, (screen) => screen.focusBeforeUtilities());
    } else if (_inTvLibrary) {
      _libraryMenuFocus.requestFocus();
    } else if (_inTvExplore) {
      _exploreActions.currentState?.focusLast();
    } else {
      _tvDockKey.currentState?.focusLastItem();
    }
  }

  void _openDockSearch() {
    _selectTab(NavigationTabId.search);
    _focusContent(restorePreviousFocus: false);
  }

  Widget _buildTvDockUtilities(BuildContext context, {bool cinema = false}) {
    final profile = context.watch<ActiveProfileProvider>();
    final watchTogether = context.watch<WatchTogetherProvider>();
    final music = context.watch<MusicPlaybackService?>();
    final active = profile.active;
    final colors = Theme.of(context).colorScheme;
    final (hasReady: showReady, unread: readyCount) = _showDockSearch && PlatformDetector.isTV() && !profile.isBinding
        ? tvReadyNoticeSummary(context)
        : (hasReady: false, unread: 0);
    if (!showReady && _dockReadyFocus.hasFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && ModalRoute.isCurrentOf(context) == true && _dockReadyFocus.context == null) {
          _dockProfileFocus.requestFocus();
        }
      });
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_inTvExplore)
          Material(
            type: MaterialType.transparency,
            child: ExploreTvActions(
              key: _exploreActions,
              onBrowseAll: () =>
                  _onScreen<ExploreScreenState>(NavigationTabId.explore, (screen) => screen.browseActiveShelf()),
              onLeft: () => _tvDockKey.currentState?.focusLastItem(),
              onRight: _focusFirstDockUtility,
              onDown: () => _focusContent(restorePreviousFocus: false),
            ),
          ),
        if (music?.currentTrack case final track?)
          FocusableWrapper(
            key: const ValueKey('tv-now-playing-entry'),
            focusNode: _dockMusicFocus,
            disableScale: true,
            borderRadius: 20,
            semanticLabel: '${t.music.nowPlaying}: ${track.displayTitle}',
            onSelect: () => unawaited(openNowPlaying(context)),
            onNavigateLeft: _focusBeforeUtilities,
            onNavigateRight: watchTogether.isInSession
                ? _dockWatchTogetherFocus.requestFocus
                : _showDockSearch
                ? _dockSearchFocus.requestFocus
                : _dockProfileFocus.requestFocus,
            onNavigateDown: _tvCinema && _currentTab == NavigationTabId.discover
                ? _focusContent
                : () => unawaited(openNowPlaying(context)),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(5, 5, 9, 5),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: OptimizedMediaImage(
                      client: context.getMediaClientForItemOrNull(track),
                      imagePath: track.thumbPath,
                      imageType: ImageType.square,
                      width: 29,
                      height: 29,
                      fallbackIcon: Symbols.music_note_rounded,
                    ),
                  ),
                  const SizedBox(width: 7),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width < 800 ? 66 : 106),
                    child: TvPosterTitle(
                      title: Text(
                        track.displayTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (watchTogether.isInSession)
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: WatchTogetherDockAction(
              focusNode: _dockWatchTogetherFocus,
              color: colors.primary,
              onPressed: _openWatchTogetherRoom,
              onNavigateDown: _tvCinema && _currentTab == NavigationTabId.discover ? _focusContent : null,
              onNavigateLeft: _showDockMusic ? _dockMusicFocus.requestFocus : _focusBeforeUtilities,
              onNavigateRight: _showDockSearch ? _dockSearchFocus.requestFocus : _dockProfileFocus.requestFocus,
            ),
          ),
        if (!_isOffline && !KidsProfileService.instance.isActiveKids)
          FocusableWrapper(
            focusNode: _dockSearchFocus,
            disableScale: true,
            borderRadius: 20,
            semanticLabel: t.common.search,
            onSelect: _openDockSearch,
            onNavigateDown: _focusContent,
            onNavigateLeft: _focusLeftOfDockSearch,
            onNavigateRight: showReady ? _dockReadyFocus.requestFocus : _dockProfileFocus.requestFocus,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Icon(Symbols.search_rounded, color: colors.onSurface),
            ),
          ),
        if (showReady)
          FocusableWrapper(
            key: const ValueKey('tv-ready-to-watch-entry'),
            focusNode: _dockReadyFocus,
            disableScale: true,
            borderRadius: 20,
            semanticLabel: t.seerr.readyToWatch,
            semanticValue: readyCount == 0 ? null : t.seerr.newReadyRequests(count: readyCount),
            onSelect: () async {
              await openTvReadyNotices(context);
              if (context.mounted && ModalRoute.isCurrentOf(context) == true && _dockReadyFocus.context == null) {
                _dockProfileFocus.requestFocus();
              }
            },
            onNavigateLeft: _dockSearchFocus.requestFocus,
            onNavigateRight: _dockProfileFocus.requestFocus,
            onNavigateDown: _focusContent,
            child: TvReadyNoticeIcon(count: readyCount, visible: ModalRoute.isCurrentOf(context) == true),
          ),
        FocusableWrapper(
          focusNode: _dockProfileFocus,
          disableScale: true,
          borderRadius: 20,
          semanticLabel: active?.displayName ?? t.profiles.sectionTitle,
          onSelect: () => _openDockProfile(context),
          onNavigateLeft: showReady ? _dockReadyFocus.requestFocus : _focusLeftOfDockProfile,
          onNavigateRight: () {},
          onNavigateDown: _focusContent,
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: active == null
                ? const Icon(Icons.person_rounded, size: 26)
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (KidsProfileService.instance.isActiveKids && MediaQuery.sizeOf(context).width >= 850)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 120),
                            child: Text(
                              t.kids.welcome(name: active.displayName),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ProfileAvatar(profile: active, size: 28, avatarUrl: profile.avatarUrlFor(active.id)),
                    ],
                  ),
          ),
        ),
        if (!cinema || MediaQuery.sizeOf(context).width >= 900 && MediaQuery.textScalerOf(context).scale(14) <= 18) ...[
          const SizedBox(width: 12),
          SystemClock(
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: colors.onSurface),
          ),
        ],
      ],
    );
  }

  Future<void> _openDockProfile(BuildContext context) async {
    final profile = context.read<ActiveProfileProvider>();
    final owner = profile.active?.id;
    final anchor = _dockProfileFocus.context?.findRenderObject();
    if (anchor is! RenderBox || !anchor.hasSize) return;
    final onHome = _currentTab == NavigationTabId.discover && !_isOffline;
    final choice = await showTvProfileMenu(
      context,
      provider: profile,
      anchor: anchor.localToGlobal(Offset.zero) & anchor.size,
      showDownloads: !PlatformDetector.isAppleTV(),
      showWatchTogether: !_isOffline,
      showCustomizeHome: onHome && context.read<HomeLayoutProvider?>()?.profileId != null,
      showRefreshHome: onHome,
    );
    if (!context.mounted || owner != profile.active?.id || profile.isBinding) return;
    switch (choice) {
      case 'switch_profile':
        await Navigator.of(
          context,
          rootNavigator: true,
        ).push(MaterialPageRoute<void>(builder: (_) => const ProfileSwitchScreen()));
      case 'manage_profiles':
        await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const FamilySettingsScreen()));
      case 'activity':
        await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ScreenTimeScreen()));
      case 'downloads':
        _selectTab(NavigationTabId.downloads);
        _focusContent(restorePreviousFocus: false);
      case 'settings':
        if (KidsProfileService.instance.isActiveKids) {
          await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const KidsSettingsScreen()));
          return;
        }
        _selectTab(NavigationTabId.settings);
        _focusContent(restorePreviousFocus: false);
      case 'customize_home':
        await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const HomeLayoutScreen()));
      case 'refresh_home':
        _onScreen<ManualRefreshable>(NavigationTabId.discover, (screen) => screen.manualRefresh());
      case 'together':
        await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const WatchTogetherScreen()));
      case 'logout':
        await confirmAndLogoutAllProfiles(context);
      case 'remove_current_profile':
        await confirmAndRemoveCurrentProfile(context);
    }
  }

  bool _requestEdgeMenu(BuildContext origin, String? current) {
    if (_edgeOpen) return true;
    if (!mounted || !_usesTopDock || _isOverlaySheetOpen || ModalRoute.of(origin)?.isCurrent != true) {
      return false;
    }
    unawaited(_openEdgeMenu(origin, current));
    return true;
  }

  Future<void> _openRoutedSearch(BuildContext origin) async {
    final originRoute = ModalRoute.of(origin);
    final shellRoute = ModalRoute.of(context);
    if (!mounted ||
        originRoute?.isCurrent != true ||
        shellRoute?.isActive != true ||
        !_getVisibleTabs(_isOffline).any((tab) => tab.id == NavigationTabId.search)) {
      return;
    }
    final profile = context.read<ActiveProfileProvider>();
    final owner = profile.committedIdentityGeneration;
    final previous = FocusManager.instance.primaryFocus;
    await Navigator.of(origin).push(
      MaterialPageRoute<void>(
        builder: (context) => TvEdgeMenuRegion(
          current: NavigationTabId.search.name,
          child: SearchScreen(onBack: () => unawaited(Navigator.of(context).maybePop())),
        ),
      ),
    );
    if (!mounted || !originRoute!.isCurrent || owner != profile.committedIdentityGeneration) return;
    if (previous?.context?.mounted == true && previous!.canRequestFocus) previous.requestFocus();
    _armSearchBack(originRoute);
  }

  Future<void> _openEdgeMenu(BuildContext origin, String? current) async {
    _edgeOpen = true;
    final previous = FocusManager.instance.primaryFocus;
    final shellRoute = ModalRoute.of(context);
    final originRoute = ModalRoute.of(origin);
    final navigator = Navigator.of(origin);
    final profile = context.read<ActiveProfileProvider>();
    final owner = profile.committedIdentityGeneration;
    try {
      final kids = KidsProfileService.instance.isActiveKids;
      final tabs = _getVisibleTabs(_isOffline);
      final hidden = context.read<HiddenLibrariesProvider>();
      final libraries = !_isOffline && !kids && hidden.isInitialized
          ? context
                .read<LibrariesProvider>()
                .libraries
                .where((l) => !hidden.hiddenLibraryKeys.contains(l.globalKey))
                .toList()
          : <MediaLibrary>[];
      final active =
          current ??
          (_currentTab == NavigationTabId.libraries && libraries.any((l) => l.globalKey == _selectedLibraryGlobalKey)
              ? 'library:$_selectedLibraryGlobalKey'
              : _currentTab.name);
      final choice = await showGeneralDialog<String>(
        context: origin,
        useRootNavigator: false,
        barrierDismissible: true,
        barrierLabel: MaterialLocalizations.of(origin).modalBarrierDismissLabel,
        barrierColor: Colors.black38,
        transitionDuration: const Duration(milliseconds: 160),
        transitionBuilder: (_, animation, _, child) => SlideTransition(
          position: Tween(begin: const Offset(-.28, 0), end: Offset.zero).animate(animation),
          child: child,
        ),
        pageBuilder: (dialog, _, _) => TvEdgeMenu(
          current: active,
          libraryLabel: t.navigation.libraries,
          profileAvatar: profile.active == null
              ? null
              : ProfileAvatar(profile: profile.active!, size: 30, avatarUrl: profile.avatarUrlFor(profile.active!.id)),
          entries: [
            (id: 'profile', label: profile.active?.displayName ?? t.profiles.sectionTitle, icon: Icons.account_circle),
            for (final tab in tabs.where((tab) => tab.id != NavigationTabId.settings)) ...[
              (
                id: tab.id.name,
                label: tab.id == NavigationTabId.libraries ? t.tvEdgeMenu.allLibraries : tab.getLabel(),
                icon: tab.icon,
              ),
              if (tab.id == NavigationTabId.discover && !kids && !_isOffline)
                (id: 'studios', label: t.studios.title, icon: Icons.movie_filter_outlined),
            ],
            if (!kids && !_isOffline) (id: 'together', label: t.watchTogether.title, icon: Icons.groups_outlined),
            if (!kids) (id: 'settings', label: t.common.settings, icon: Icons.settings),
          ],
          libraryEntries: [
            for (final l in libraries)
              (
                id: 'library:${l.globalKey}',
                label: libraries.any((other) => other.globalKey != l.globalKey && other.title == l.title)
                    ? '${l.title} · ${l.serverName ?? l.serverId}'
                    : l.title,
                icon: Icons.video_library_outlined,
              ),
          ],
          onChoose: (id) => Navigator.pop(dialog, id),
          onClose: () => Navigator.pop(dialog),
        ),
      );
      if (!mounted || owner != profile.committedIdentityGeneration) return;
      if (choice == null || choice == active) {
        if (previous?.context?.mounted == true && previous!.canRequestFocus) previous.requestFocus();
        return;
      }
      if (shellRoute == null || !shellRoute.isActive) return;
      // Keep pushed screens (including Studio Browse All) alive beneath global Search.
      if (choice == NavigationTabId.search.name && originRoute != null && originRoute != shellRoute) {
        _edgeOpen = false;
        if (!origin.mounted) return;
        await _openRoutedSearch(origin);
        return;
      }
      navigator.popUntil((route) => route == shellRoute || route.isFirst);
      if (choice == 'profile') {
        await _openDockProfile(context);
      } else if (choice == 'studios' || choice == 'together') {
        // Release the guard before entering another browse route.
        _edgeOpen = false;
        unawaited(
          navigator.push<void>(
            choice == 'studios' ? studioRoute(context) : MaterialPageRoute(builder: (_) => const WatchTogetherScreen()),
          ),
        );
      } else if (choice.startsWith('library:')) {
        _selectLibrary(choice.substring(8));
      } else if (_tvCinema && choice == NavigationTabId.discover.name) {
        _returnToTvHome(origin: originRoute?.settings);
      } else {
        _selectTab(NavigationTabId.values.byName(choice));
        _focusContent(restorePreviousFocus: false);
      }
    } finally {
      _edgeOpen = false;
    }
  }

  Widget _buildTvShell(BuildContext context) {
    final navigator = Navigator.of(context);
    if (_edgeNavigator != navigator) {
      if (_edgeNavigator != null) TvEdgeMenuHost.detach(_edgeNavigator!, _requestEdgeMenu);
      _edgeNavigator = navigator;
      TvEdgeMenuHost.attach(navigator, _requestEdgeMenu, search: (origin) => unawaited(_openRoutedSearch(origin)));
    }
    return OverlaySheetHost(
      onOpenChanged: _handleOverlaySheetOpenChanged,
      canPop: false,
      onSystemBack: () {
        if (BackKeyCoordinator.consumeIfHandled() || _searchBack?.consume() == true) return;
        if (_inCinema || _inTvSearch) return _handleCinemaBack();
        if (_inTvExplore) {
          if (_isSidebarFocused) {
            _returnToTvHome();
          } else {
            _focusSidebar();
          }
        }
      },
      child: Focus(
        onKeyEvent: (node, event) {
          for (final handler in [
            _handleFullscreenShortcut,
            _handlePageRefreshShortcut,
            _handleSearchShortcut,
            _handleSettingsShortcut,
          ]) {
            final result = handler(event);
            if (result == KeyEventResult.handled) return result;
          }
          return _handleBackKey(event);
        },
        child: TvScreenInsets(
          child: LayoutBuilder(
            builder: (context, constraints) => MainScreenFocusScope(
              focusSidebar: _focusSidebar,
              sideNavigationWidth: 0,
              reservedSideNavigationWidth: 0,
              foregroundLeft: 0,
              foregroundWidth: constraints.maxWidth,
              viewportWidth: constraints.maxWidth,
              selectLibrary: _selectLibrary,
              openSettings: _openSettings,
              onSearchClosed: _armSearchBack,
              child: ColoredBox(
                color: Theme.of(context).scaffoldBackgroundColor,
                child: SafeArea(
                  bottom: true,
                  child: _isOffline && PlatformDetector.isAppleTV()
                      ? FocusScope(
                          node: _contentFocusScope,
                          child: OfflineTvRecoveryScreen(
                            reconnecting: _isReconnecting,
                            onReconnect: _triggerReconnect,
                            onAddServer: KidsProfileService.instance.isActiveKids ? null : _addServerFromOffline,
                            onSwitchProfile: KidsProfileService.instance.isActiveKids
                                ? () => Navigator.of(
                                    context,
                                    rootNavigator: true,
                                  ).push<void>(MaterialPageRoute(builder: (_) => const ProfileSwitchScreen()))
                                : null,
                          ),
                        )
                      : Stack(
                          children: [
                            Positioned.fill(
                              top: _currentTab == NavigationTabId.settings || _inCinema || _inTvExplore
                                  ? 0
                                  : TvHeader.height,
                              child: FocusScope(node: _contentFocusScope, child: _buildTickerAwareStack(context)),
                            ),
                            if (_currentTab != NavigationTabId.settings && !_inCinema)
                              Positioned(
                                top: 0,
                                left: 0,
                                right: 0,
                                height: TvHeader.height,
                                child: FocusScope(
                                  node: _sidebarFocusScope,
                                  child: TvNavigationDock(
                                    key: _tvDockKey,
                                    tabs: KidsProfileService.instance.isActiveKids
                                        ? _getVisibleTabs(
                                            _isOffline,
                                          ).where((tab) => tab.id != NavigationTabId.settings).toList()
                                        : _getVisibleTabs(_isOffline)
                                              .where(
                                                (tab) =>
                                                    tab.id != NavigationTabId.downloads &&
                                                    tab.id != NavigationTabId.settings &&
                                                    tab.id != NavigationTabId.search,
                                              )
                                              .toList(),
                                    selected: _currentTab,
                                    onWorlds: KidsProfileService.instance.useKidsTheme && !_isOffline
                                        ? _openKidsWorlds
                                        : null,
                                    onFocusWithin: (focused) {
                                      if (focused && !_isSidebarFocused) {
                                        setState(() => _isSidebarFocused = true);
                                        _updateTvosMenuPassthrough();
                                      }
                                    },
                                    onContent: _focusContent,
                                    onNavigateToTrailing: _inTvExplore
                                        ? () => _exploreActions.currentState?.focusFirst()
                                        : _focusFirstDockUtility,
                                    trailing: _buildTvDockUtilities(context, cinema: _inTvExplore),
                                    onSelected: (tab) {
                                      if (_tvCinema && tab == NavigationTabId.discover) return _returnToTvHome();
                                      _selectTab(tab);
                                      _focusContent(restorePreviousFocus: false);
                                    },
                                    onLibraryPicker: _isOffline ? null : () => _showLibraryQuickPicker(context),
                                  ),
                                ),
                              ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Mobile landscape: the bottom bar's destinations on a leading rail, the
  /// content beside it. The rail absorbs the leading system inset itself, so
  /// the content must not indent for it a second time.
  Widget _buildLandscapeShell(BuildContext context) {
    final keyboardVisible = MediaQuery.viewInsetsOf(context).bottom > 0;
    return MobileShellScaffold(
      body: Builder(
        builder: (context) {
          final isRtl = Directionality.of(context) == TextDirection.rtl;
          return Row(
            children: [
              if (!keyboardVisible)
                SettingValueBuilder<bool>(
                  pref: SettingsService.showNavBarLabels,
                  builder: (context, showNavBarLabels, _) {
                    _scheduleNavBarMeasure(rail: true);
                    return MobileNavigationRail(
                      key: _navBarKey,
                      profile:
                          !_isOffline &&
                              PlatformDetector.isLandscapeTablet(context) &&
                              KidsProfileService.instance.useKidsTheme
                          ? const KidsProfileMenu()
                          : null,
                      tabs: _getBottomNavigationTabs(context),
                      selectedTab: _currentTab,
                      showLabels: showNavBarLabels || KidsProfileService.instance.isActiveKids,
                      onDestinationSelected: (tab) {
                        if (tab == NavigationTabId.discover && _currentTab == tab) {
                          _onScreen<HomeScrollToTop>(tab, (screen) => screen.scrollHomeToTop());
                        } else {
                          _selectTab(tab);
                        }
                      },
                      onLibrariesLongPress: () => _showLibraryQuickPicker(context),
                      isOffline: _isOffline,
                      isReconnecting: _isReconnecting,
                      onReconnect: _triggerReconnect,
                    );
                  },
                ),
              Expanded(
                child: MediaQuery.removePadding(
                  context: context,
                  removeLeft: !isRtl,
                  removeRight: isRtl,
                  child: MobileKeyboardScope(visible: keyboardVisible, child: _buildTickerAwareStack(context)),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPortraitShell(BuildContext context) {
    return MobileShellScaffold(
      body: _buildTickerAwareStack(context),
      bottomNavigationBar: Column(
        key: _navBarKey,
        mainAxisSize: .min,
        children: [
          // Reconnect bar when offline
          if (_isOffline && _currentTab != NavigationTabId.downloads)
            Material(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              child: InkWell(
                onTap: _isReconnecting ? null : _triggerReconnect,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(
                    mainAxisAlignment: .center,
                    children: [
                      if (_isReconnecting)
                        SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        )
                      else
                        AppIcon(Symbols.wifi_rounded, size: 18, color: Theme.of(context).colorScheme.primary),
                      const SizedBox(width: 8),
                      Text(
                        t.common.reconnect,
                        style: TextStyle(fontSize: 14, fontWeight: .w500, color: Theme.of(context).colorScheme.primary),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          SettingValueBuilder<bool>(
            pref: SettingsService.showNavBarLabels,
            builder: (context, showNavBarLabels, _) {
              final hideLabels = !showNavBarLabels;
              // Re-measure whenever the bar's composition can change:
              // this builder reruns on label toggles AND on every
              // MainScreen rebuild (offline bar appearing/disappearing).
              _scheduleNavBarMeasure(rail: false);
              return NavigationBarTheme(
                data: NavigationBarTheme.of(context).copyWith(height: hideLabels ? 56 : null),
                child: _buildBottomNavigationBar(context, hideLabels: hideLabels),
              );
            },
          ),
        ],
      ),
    );
  }
}
