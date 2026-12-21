import 'dart:math' as math;
import 'dart:async';
import 'dart:ui' show ImageFilter;

import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderAbstractViewport, ScrollCacheExtent;
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

import '../focus/focusable_button.dart';
import '../focus/focusable_wrapper.dart';
import '../focus/input_mode_tracker.dart';
import '../focus/locked_hub_controller.dart';
import '../i18n/strings.g.dart';
import '../media/home_layout.dart';
import '../media/home_spotlight.dart';
import '../media/home_taste.dart';
import '../media/media_hub.dart';
import '../media/movie_copy_groups.dart';
import '../screens/libraries/tv_library_posters.dart';
import 'movie_copy_picker.dart';
import '../media/media_item.dart';
import '../media/media_item_types.dart';
import '../media/media_kind.dart';
import '../media/media_rating.dart';
import '../models/catalog/catalog_item.dart';
import '../providers/catalog_sources_provider.dart';
import '../providers/home_layout_provider.dart';
import '../services/catalog/cinemeta_catalog_source.dart';
import '../media/media_server_client.dart';
import '../screens/libraries/state_messages.dart';
import '../services/device_performance.dart';
import '../services/home_preview_controller.dart';
import '../media/studio_brands.dart';
import '../utils/media_server_http_client.dart' show AbortController;
import '../services/settings_service.dart';
import '../services/kids_profile_service.dart';
import '../utils/content_utils.dart';
import '../utils/formatters.dart';
import '../utils/hub_icons.dart';
import '../utils/media_quality_labels.dart';
import '../utils/media_image_helper.dart';
import '../utils/platform_detector.dart';
import 'app_icon.dart';
import 'cycling_media_backdrop.dart';
import 'hub_section.dart';
import 'luroka_mark.dart';
import 'media_card.dart' show formatUpcomingDate;
import 'optimized_media_image.dart';
import 'backdrop_scrim.dart';
import 'studio_card.dart';
import 'mobile_studios_shelf.dart';
import 'media_rating_badge.dart';
import 'poster_loading_placeholder.dart';
import 'tv_home_startup.dart';
import 'mobile_home_carousel.dart';
import 'tv_poster_title.dart';
import 'settings_builder.dart';
import '../theme/kids_style.dart';
import 'kids/kids_movie_shelf.dart';
import 'kids/kids_sky.dart';
import 'kids/kids_feature.dart';

List<MediaRatingSource> _homePreviewRatings(MediaItem item) {
  final ratings = mediaRatingsFor(item);
  return [
    ?posterRatingFor(item, ratings: ratings),
    ...ratings.where(
      (rating) => const {'rottenTomatoes', 'rottenTomatoesCritic', 'rottenTomatoesAudience'}.contains(rating.source),
    ),
  ];
}

/// Artwork-led Home. On TV the billboard scrolls away to give lazy shelves
/// the full viewport; handheld layouts retain their compact preview.
class HomeDashboard extends StatefulWidget {
  const HomeDashboard({
    super.key,
    required this.rows,
    required this.onDeck,
    required this.toolbar,
    required this.focusMemory,
    required this.resolveClient,
    required this.onPlay,
    required this.onDetails,
    required this.onResume,
    required this.onSidebar,
    required this.onToolbar,
    required this.onRefresh,
    required this.onRemoveFromContinueWatching,
    required this.loadMoreItems,
    this.loading = false,
    this.errorMessage,
    this.onRetry,
    this.onPersonalize,
    this.onReadyRequests,
    this.newReadyRequests = 0,
    this.showFeature = true,
    this.showServerName = false,
    this.active = true,
    this.onStudioTap,
    this.onUpcomingLongPress,
    this.onUpcomingViewChanged,
    this.onStudioFocus,
    this.lookupStudio,
    this.onFocusedItem,
    this.emptySubtitle,
    this.showToolbar = true,
    this.trendingItems = const [],
    this.favoriteSnapshot = const [],
    this.viewingSignals = const [],
    this.onlineServerIds,
    this.weeklyTrends = true,
    this.featureLoading = false,
    this.spotlightSource = HomeSpotlightSource.trending,
    this.kidsStyle,
    this.kidsName,
    this.onKidsBrowse,
    this.worldsShell,
    this.onKidsReplay,
    this.previewScrollController,
    this.previewEpisodeThumbnails,
    this.previewPosterDetails,
    this.previewLivingSpotlight,
    this.previewSpotlightStyle,
    this.previewNextUpLandscape,
    this.tvDockHeight = 0,
  });

  final List<MediaHub> rows;
  final List<MediaItem> onDeck;
  final Widget toolbar;
  final HubFocusMemory focusMemory;
  final MediaServerClient? Function(MediaItem item) resolveClient;
  final ValueChanged<MediaItem> onPlay;
  final ValueChanged<MediaItem> onDetails;
  final ValueChanged<MediaItem> onResume;
  final VoidCallback onSidebar;
  final VoidCallback onToolbar;
  final void Function(MediaItem item) onRefresh;
  final VoidCallback onRemoveFromContinueWatching;
  final Future<List<MediaItem>> Function()? Function(MediaHub hub) loadMoreItems;
  final bool loading;
  final String? errorMessage;
  final VoidCallback? onRetry;
  final VoidCallback? onPersonalize;
  final VoidCallback? onReadyRequests;
  final int newReadyRequests;
  final bool showFeature;
  final bool showServerName;
  final bool active;
  final ValueChanged<MediaItem>? onStudioTap;
  final ValueChanged<MediaItem>? onUpcomingLongPress;
  final VoidCallback? onUpcomingViewChanged;
  final ValueChanged<MediaItem>? onStudioFocus;
  final Future<List<MediaItem>> Function(String, AbortController)? lookupStudio;
  final ValueChanged<MediaItem>? onFocusedItem;
  final String? emptySubtitle;
  final bool showToolbar;
  final List<MediaItem> trendingItems;
  final List<MediaItem> favoriteSnapshot;
  final List<HomeViewingSignal> viewingSignals;
  final Set<String>? onlineServerIds;
  final bool weeklyTrends;
  final bool featureLoading;
  final HomeSpotlightSource spotlightSource;
  final KidsStyle? kidsStyle;
  final ValueChanged<MediaItem>? onKidsReplay;
  final String? kidsName;
  final ValueChanged<MediaKind>? onKidsBrowse;
  final Widget Function(BuildContext, Widget)? worldsShell;

  /// Read-only settings previews can drive scrolling from the remote overlay.
  final ScrollController? previewScrollController;
  final bool? previewEpisodeThumbnails;
  final bool? previewPosterDetails;
  final bool? previewLivingSpotlight;
  final TvSpotlightStyle? previewSpotlightStyle;
  final bool? previewNextUpLandscape;
  final double tvDockHeight;

  @override
  State<HomeDashboard> createState() => HomeDashboardState();
}

class HomeDashboardState extends State<HomeDashboard> with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  final _kidsShelfKey = GlobalKey<KidsMovieShelfState>();
  final _mobileStudiosKey = GlobalKey<MobileStudiosShelfState>();
  late final _scroll = widget.previewScrollController ?? ScrollController();
  final _play = FocusNode(debugLabel: 'dashboard_play');
  final _rail = FocusNode(debugLabel: 'spotlight_rail');
  final _details = FocusNode(debugLabel: 'dashboard_details');
  final _previousFeature = FocusNode(debugLabel: 'home_previous_feature');
  final _nextFeature = FocusNode(debugLabel: 'home_next_feature');
  static const _readyRequestsId = 'home.seerr-ready';
  final _readyRequestsFocus = FocusNode(debugLabel: 'home_seerr_ready');
  // Kids home filter chips (in-progress): 0.3, one focus node per chip.
  // TEMP declarations so the tree compiles — the feature's own wiring is
  // being written separately.
  int _kidsFilter = 0;
  final List<FocusNode> _kidsChoices = List.generate(4, (i) => FocusNode(debugLabel: 'kids_filter_$i'));
  int _featureIndex = 0;
  bool _automaticChange = false;
  late final _reveal = AnimationController(vsync: this, value: 1);
  Timer? _featureWarmTimer;
  (String, Size, TvSpotlightStyle)? _warmTarget;
  (String, Color)? _spotlightTint;
  final Map<String, GlobalKey<HubSectionState>> _hubKeys = {};
  late final HomePreviewController _preview;
  late final HomePreviewController _browsePreview;
  Timer? _warmTimer;
  int _warming = 0;
  int _previousColumn = 0;
  bool _browsing = false;
  List<String> _rowIds = [];
  List<MediaHub> _rows = [];
  final Map<String, List<MediaItem>> _continueCopies = {};
  bool _choosingCopy = false;
  Timer? _rotationTimer;
  bool _appActive = true;
  bool _routeCurrent = true;
  bool _homeFocused = false;
  bool _mobileHeroVisible = true;
  double _mobileHeroExtent = 400;
  bool _upcomingViewCheckQueued = false;
  bool _shelfCheckQueued = false;

  // Restoring a covered route can change the scroll offset or shelf height
  // after focus is back. Anchor the idle viewport to the actual focused row.
  void _checkTvShelfAfterLayout() {
    if (_shelfCheckQueued || !_browsing || !_homeFocused || !_routeCurrent || !widget.active) return;
    _shelfCheckQueued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _shelfCheckQueued = false;
      if (!mounted || !_browsing || !_routeCurrent || !widget.active || !_scroll.hasClients) return;
      final shelf = _hubKeys[_lastRow]?.currentState;
      if (shelf == null || !shelf.hasFocus || shelf.widget.hub.id == homeStudiosId) return;
      if (InputModeTracker.currentMode != InputMode.keyboard) return;
      final position = _scroll.position;
      if (!position.hasContentDimensions || position.isScrollingNotifier.value) return;
      final row = shelf.context.findRenderObject();
      if (row is! RenderBox || !row.attached || !row.hasSize) return;
      final top = RenderAbstractViewport.maybeOf(row)?.getOffsetToReveal(row, 0).offset;
      if (top == null) return;
      final target = top.clamp(position.minScrollExtent, position.maxScrollExtent);
      if ((target - position.pixels).abs() > 1) position.jumpTo(target);
    });
  }

  void _scrollChanged() {
    if (PlatformDetector.isTV()) {
      _checkTvShelfAfterLayout();
      // A late shelf reveal can scroll past Spotlight even after focus reaches the toolbar.
      if (widget.previewScrollController == null &&
          !_browsing &&
          widget.showFeature &&
          _scroll.offset > 0 &&
          InputModeTracker.currentMode == InputMode.keyboard) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && !_browsing && _scroll.hasClients && _scroll.offset > 0) _scroll.jumpTo(0);
        });
      }
      return;
    }
    _checkUpcomingViewAfterLayout();
    final visible = !_scroll.hasClients || _scroll.offset < _mobileHeroExtent - 80;
    if (visible != _mobileHeroVisible && mounted) setState(() => _mobileHeroVisible = visible);
  }

  void _checkUpcomingViewAfterLayout() {
    if (_upcomingViewCheckQueued || widget.onUpcomingViewChanged == null) return;
    _upcomingViewCheckQueued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _upcomingViewCheckQueued = false;
      if (mounted) widget.onUpcomingViewChanged?.call();
    });
  }

  late final Listenable _rotationPreferences;

  void _scheduleRotation({bool afterInteraction = false}) {
    _rotationTimer?.cancel();
    if (!mounted ||
        !PlatformDetector.isTV() ||
        widget.kidsStyle != null ||
        !_previewActive ||
        !_appActive ||
        !_routeCurrent ||
        _browsing ||
        !widget.showFeature ||
        !SettingsService.instance.read(SettingsService.homeSpotlightAutoRotate) ||
        _features.length < 2) {
      return;
    }
    final interval = SettingsService.instance.read(SettingsService.homeSpotlightInterval).clamp(10, 60);
    _rotationTimer = Timer(Duration(seconds: afterInteraction ? math.max(25, interval) : interval), () {
      if (!mounted ||
          !_previewActive ||
          !_appActive ||
          _browsing ||
          _choosingCopy ||
          !(ModalRoute.of(context)?.isCurrent ?? true)) {
        return;
      }
      if (_useRail && _details.hasFocus) {
        _scheduleRotation(afterInteraction: true);
        return;
      }
      _changeFeature(1, automatic: true);
    });
  }

  void _rotationPreferenceChanged() => _scheduleRotation();
  void _phoneSpotlightSizeChanged() {
    if (mounted) setState(() {});
  }

  void _noteInteraction() => _scheduleRotation(afterInteraction: true);

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final active = state == AppLifecycleState.resumed;
    if (PlatformDetector.isTV() && _appActive != active) {
      setState(() => _appActive = active);
    } else {
      _appActive = active;
    }
    _scheduleRotation(afterInteraction: true);
  }

  List<MediaItem> _groupContinueItems(List<MediaItem> items) {
    final grouped = MovieCopyGroups(items);
    for (final item in grouped.items) {
      _continueCopies[item.globalKey] = grouped.copiesFor(item);
    }
    return grouped.items;
  }

  Future<void> _resumeCopy(MediaItem item) async {
    if (_choosingCopy) return;
    _choosingCopy = true;
    try {
      final selected = await chooseMovieCopy(context, _continueCopies[item.globalKey] ?? [item]);
      if (!mounted || !_previewActive || selected == null || !(ModalRoute.of(context)?.isCurrent ?? false)) return;
      if (!(_continueCopies[item.globalKey] ?? [item]).any((copy) => copy.globalKey == selected.globalKey)) return;
      widget.onResume(selected);
    } finally {
      _choosingCopy = false;
    }
  }

  Future<List<MediaItem>> Function()? _loadMore(MediaHub row) {
    // The destination owns its grouping, so all real copies must reach it.
    return widget.loadMoreItems(row);
  }

  String? _lastRow;
  int _focusGeneration = 0;
  bool _previewActive = true;

  bool get shouldHoldUpcomingResults {
    if (!widget.active || !_routeCurrent) return false;
    final index = _rows.indexWhere((row) => row.id == homeUpcomingEpisodesId);
    if (index < 0) return false;
    final shelf = _hubKeys[_rowIds[index]];
    if (!PlatformDetector.isMobile(context)) return shelf?.currentState?.hasFocus ?? false;
    if (!_scroll.hasClients) return false;
    final row = shelf?.currentContext?.findRenderObject();
    if (row is! RenderBox || !row.attached || !row.hasSize) return false;
    final viewport = RenderAbstractViewport.maybeOf(row);
    final position = _scroll.position;
    if (viewport == null || !position.hasContentDimensions) return false;
    final top = viewport.getOffsetToReveal(row, 0).offset;
    final bottom = viewport.getOffsetToReveal(row, 1).offset + position.viewportDimension;
    return top < position.pixels + position.viewportDimension && bottom > position.pixels;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scroll.addListener(_scrollChanged);
    _rotationPreferences = Listenable.merge([
      SettingsService.instance.listenable(SettingsService.homeSpotlightAutoRotate),
      SettingsService.instance.listenable(SettingsService.homeSpotlightInterval),
    ])..addListener(_rotationPreferenceChanged);
    SettingsService.instance.listenable(SettingsService.phoneSpotlightSize).addListener(_phoneSpotlightSizeChanged);
    SettingsService.instance
        .listenable(SettingsService.phoneCinematicSpotlight)
        .addListener(_phoneSpotlightSizeChanged);
    _preview = HomePreviewController(
      resolveClient: (item) => widget.resolveClient(item),
      canFetch: () => mounted && _previewActive && (ModalRoute.of(context)?.isCurrent ?? false),
      includeShowMetadata: true,
      preferBackdrops: PlatformDetector.isTV(),
      includeMovieLogo: PlatformDetector.isTV(),
      lookupImdb: _lookupHomeImdb,
    );
    _browsePreview = HomePreviewController(
      resolveClient: (item) => widget.resolveClient(item),
      canFetch: () => mounted && _previewActive && _browsing && (ModalRoute.of(context)?.isCurrent ?? false),
      includeShowMetadata: true,
      includeMovieLogo: true,
      preferBackdrops: true,
      lookupImdb: _lookupHomeImdb,
      lookupCatalogBackdrop: _lookupCatalogBackdrop,
      lookupStudio: (key, abort) => widget.lookupStudio?.call(key, abort) ?? Future.value(const []),
    );
    _browsing = PlatformDetector.isTV() && !widget.showFeature;
    setPreviewActive(widget.active);
    _syncRows();
    _syncPreview();
    if (_browsing) _selectFirstBrowseItem();
    _scheduleRotation();
  }

  Future<MediaRatingSource?> _lookupHomeImdb(
    MediaItem item,
    MediaServerClient? client,
    bool Function() isCurrent,
  ) async {
    if (!mounted || !isCurrent() || KidsProfileService.instance.isActiveKids) return null;
    final sources = context.read<CatalogSourcesProvider?>();
    if (sources == null) return null;
    final ratings = sources.posterRatings;
    return ratings.imdb(
      item,
      client,
      () =>
          mounted &&
          isCurrent() &&
          !KidsProfileService.instance.isActiveKids &&
          identical(ratings, sources.posterRatings),
    );
  }

  Future<String?> _lookupCatalogBackdrop(
    MediaServerClient client,
    String id,
    MediaKind kind,
    bool Function() isCurrent,
  ) async {
    if (!mounted || !isCurrent() || KidsProfileService.instance.isActiveKids) return null;
    final source = context
        .read<CatalogSourcesProvider?>()
        ?.connectedSources
        .whereType<CinemetaCatalogSource>()
        .firstOrNull;
    if (source == null) return null;
    try {
      final ids = await client.fetchExternalIds(id).timeout(const Duration(seconds: 4));
      final imdb = ids.imdb;
      if (!mounted || !isCurrent() || imdb == null || !RegExp(r'^tt\d+$').hasMatch(imdb)) return null;
      final item = await source
          .enrichPreview(
            CatalogItem(
              source: source.id,
              kind: kind,
              title: '',
              ids: CatalogItemIds(imdb: imdb),
            ),
          )
          .timeout(const Duration(seconds: 8));
      if (!mounted || !isCurrent() || item.backdropUrl == null) return null;
      final artwork = Uri.tryParse(item.backdropUrl!);
      return artwork?.scheme == 'https' && artwork?.host == 'images.metahub.space' ? artwork.toString() : null;
    } catch (_) {
      return null;
    }
  }

  @override
  void didUpdateWidget(covariant HomeDashboard oldWidget) {
    super.didUpdateWidget(oldWidget);
    final previousKey = _preview.value?.item.globalKey;
    if (oldWidget.active != widget.active) setPreviewActive(widget.active);
    if (!identical(oldWidget.rows, widget.rows) ||
        (oldWidget.onReadyRequests == null) != (widget.onReadyRequests == null)) {
      _syncRows();
    }
    if (PlatformDetector.isTV() && !widget.showFeature && (oldWidget.showFeature || _browsePreview.value == null)) {
      _browsing = true;
      _browsePreview.setActive(_previewActive);
      _selectFirstBrowseItem();
    }
    if (!identical(oldWidget.rows, widget.rows) ||
        !identical(oldWidget.onDeck, widget.onDeck) ||
        !identical(oldWidget.trendingItems, widget.trendingItems) ||
        !identical(oldWidget.favoriteSnapshot, widget.favoriteSnapshot) ||
        !identical(oldWidget.viewingSignals, widget.viewingSignals) ||
        !setEquals(oldWidget.onlineServerIds, widget.onlineServerIds) ||
        oldWidget.spotlightSource != widget.spotlightSource ||
        oldWidget.showFeature != widget.showFeature ||
        oldWidget.featureLoading != widget.featureLoading) {
      if (oldWidget.spotlightSource != widget.spotlightSource) {
        _featureIndex = 0;
      } else if (previousKey != null) {
        final index = _features.indexWhere((feature) => feature.$1.globalKey == previousKey);
        if (index >= 0) _featureIndex = index;
      }
      final restoreFeature = _rail.hasFocus || (oldWidget.featureLoading && _details.hasFocus);
      _syncPreview();
      if (restoreFeature && !_browsing && widget.showFeature) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || _browsing || !_routeCurrent || _featureFocus.hasFocus) return;
          final current = FocusManager.instance.primaryFocus;
          if (current == null || current is FocusScopeNode || current == _details) _featureFocus.requestFocus();
        });
      }
      _scheduleRotation();
    }
  }

  /// Hidden tabs keep their current picture but perform no preview work.
  void setPreviewActive(bool active) {
    _previewActive = active;
    _preview.setActive(active);
    _browsePreview.setActive(active && _browsing);
    _scheduleRotation(afterInteraction: true);
  }

  void resetMobileShelves() {
    if (PlatformDetector.isTV()) return;
    _mobileStudiosKey.currentState?.resetHorizontalScroll();
    for (final key in _hubKeys.values) {
      key.currentState?.resetHorizontalScroll();
    }
  }

  void resetTvShelves() {
    if (!PlatformDetector.isTV()) return;
    _focusGeneration++;
    widget.focusMemory.clear();
    for (final key in _hubKeys.values) {
      key.currentState?.resetHorizontalScroll();
    }
    setState(() {
      _lastRow = null;
      _browsing = !widget.showFeature;
    });
    _browsePreview.setActive(_previewActive && _browsing);
    final generation = _focusGeneration;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && generation == _focusGeneration && _scroll.hasClients) _scroll.jumpTo(0);
    });
    if (!widget.showFeature) _selectFirstBrowseItem();
  }

  void _selectFirstBrowseItem() {
    for (final row in _rows) {
      if (row.items.isEmpty) continue;
      final item = row.items.first;
      _browsePreview.select(
        item.id == 'studio-directory' ? item.copyWith(summary: t.studios.description) : item,
        rowTitle: row.title,
        usesContinueWatchingAction: row.usesContinueWatchingAction,
      );
      break;
    }
  }

  void scrollToTop() {
    if (widget.kidsStyle != null) {
      _kidsShelfKey.currentState?.scrollToTop();
      return;
    }
    if (!_scroll.hasClients) return;
    unawaited(_scroll.animateTo(0, duration: const Duration(milliseconds: 280), curve: Curves.easeOutCubic));
  }

  void _syncRows() {
    final previousIndex = _rowIds.indexOf(_lastRow ?? '');
    _continueCopies.clear();
    final kids = KidsProfileService.instance;
    final safeRows = kids.isActiveKids ? kids.filterHubs(widget.rows) : widget.rows;
    _rows = [
      for (final row in safeRows)
        if (row.isContinueWatchingHub || row.id == homeContinueWatchingId)
          row.copyWith(items: _groupContinueItems(row.items))
        else
          row,
    ];
    if (widget.onReadyRequests != null && !kids.isActiveKids) {
      final resume = _rows.indexWhere((row) => row.id == homeContinueWatchingId || row.isContinueWatchingHub);
      _rows.insert(resume + 1, const MediaHub(id: _readyRequestsId, title: '', type: 'action', items: []));
    }
    final occurrences = <String, int>{};
    _rowIds = [];
    for (final row in _rows) {
      final base = homeRowKey(row);
      final occurrence = occurrences.update(base, (n) => n + 1, ifAbsent: () => 0);
      _rowIds.add('$base#$occurrence');
    }
    _hubKeys.removeWhere((key, _) => !_rowIds.contains(key));
    for (final key in _rowIds) {
      _hubKeys.putIfAbsent(key, GlobalKey<HubSectionState>.new);
    }
    if (_lastRow != null && !_rowIds.contains(_lastRow)) {
      _lastRow = null;
      _browsing = PlatformDetector.isTV() && !widget.showFeature;
      _browsePreview.clear();
      _browsePreview.setActive(_previewActive && _browsing);
    } else if (_browsing && previousIndex >= 0 && previousIndex != _rowIds.indexOf(_lastRow!)) {
      // A server refresh can insert shelves above the focused row without changing focus.
      _hubKeys[_lastRow]?.currentState?.revealFocusedHub();
    }
  }

  void _syncPreview() {
    if (!widget.showFeature) {
      _preview.clear();
      return;
    }
    final billboard = _curatedBillboard();
    if (billboard == null) {
      _preview.clear();
      return;
    }
    _select(billboard.$1, billboard.$2);
  }

  /// Pick one stable, curated title for the billboard instead of mirroring
  /// shelf focus. Continue Watching is skipped so the hero never repeats the
  /// first row, and Studios are skipped because their tiles open browsers
  /// rather than playable media. If only those rows exist, fall back to the
  /// first row with content.
  (MediaItem, MediaHub)? _curatedBillboard() {
    if (widget.spotlightSource == HomeSpotlightSource.trending &&
        widget.featureLoading &&
        widget.trendingItems.isEmpty) {
      return null;
    }
    final features = _features;
    if (features.isNotEmpty) {
      _featureIndex = _featureIndex.clamp(0, features.length - 1);
      return features[_featureIndex];
    }
    MediaHub? fallback;
    for (final row in _rows) {
      if (row.items.isEmpty) continue;
      final eligible = widget.spotlightSource == HomeSpotlightSource.trending || widget.onlineServerIds == null
          ? row.items
          : row.items.where((item) => widget.onlineServerIds!.contains(item.serverId)).toList();
      if (eligible.isEmpty) continue;
      fallback ??= row;
      if (row.isContinueWatchingHub || row.id == homeContinueWatchingId || row.id == homeStudiosId) {
        continue;
      }
      return (eligible.first, row);
    }
    if (fallback == null) return null;
    final item = widget.spotlightSource == HomeSpotlightSource.trending || widget.onlineServerIds == null
        ? fallback.items.first
        : fallback.items.firstWhere((item) => widget.onlineServerIds!.contains(item.serverId));
    return (item, fallback);
  }

  void _select(MediaItem item, MediaHub row) {
    if (row.id == homeStudiosId && widget.active) widget.onStudioFocus?.call(item);
    if (!widget.showFeature) return;
    _preview.select(
      row.id == homeStudiosId ? item.copyWith(summary: t.studios.description) : item,
      rowTitle: row.title,
      usesContinueWatchingAction: row.usesContinueWatchingAction,
    );
  }

  Object? _featuresCacheKey;
  List<(MediaItem, MediaHub)>? _featuresCache;
  HomeSpotlightSource? _featuresCacheSource;
  int? _featuresCacheDay;

  List<(MediaItem, MediaHub)> get _features {
    final today = DateTime.now();
    final day = today.year * 10000 + today.month * 100 + today.day;
    final key = (
      _rows,
      widget.onDeck,
      widget.trendingItems,
      widget.spotlightSource,
      widget.weeklyTrends,
      widget.featureLoading,
      widget.favoriteSnapshot,
      widget.viewingSignals,
      widget.onlineServerIds == null ? null : Object.hashAllUnordered(widget.onlineServerIds!),
      KidsProfileService.instance.isActiveKids,
      day,
    );
    if (key == _featuresCacheKey && _featuresCache != null) return _featuresCache!;
    _featuresCacheKey = key;
    final fresh = _buildFeatures();
    final previous = _featuresCache;
    if (widget.spotlightSource != HomeSpotlightSource.trending &&
        _featuresCacheSource == widget.spotlightSource &&
        _featuresCacheDay == day &&
        previous != null) {
      final remaining = {for (final entry in fresh) entry.$1.globalKey: entry};
      _featuresCache = [
        for (final old in previous)
          if (remaining.containsKey(old.$1.globalKey)) remaining.remove(old.$1.globalKey)!,
        ...remaining.values,
      ];
    } else {
      _featuresCache = fresh;
    }
    _featuresCacheSource = widget.spotlightSource;
    _featuresCacheDay = day;
    return _featuresCache!;
  }

  List<(MediaItem, MediaHub)> _buildFeatures() {
    if (widget.spotlightSource != HomeSpotlightSource.trending && !KidsProfileService.instance.isActiveKids) {
      final visibleKeys = {
        for (final row in _rows)
          for (final item in row.items) item.globalKey,
      };
      final selected = selectPersonalSpotlight(
        source: widget.spotlightSource,
        visibleRows: _rows,
        onDeck: widget.onDeck,
        trending: widget.trendingItems.where((item) => visibleKeys.contains(item.globalKey)).toList(),
        favoritesSnapshot: widget.favoriteSnapshot,
        viewingSignals: widget.viewingSignals,
        onlineServerIds: widget.onlineServerIds,
        continueTitle: t.discover.continueWatching,
        nextTitle: t.homeLayout.spotlightNextUp,
        favoritesTitle: t.homeLayout.spotlightFavorites,
        recentTitle: t.discover.recentlyAdded,
        trendingTitle: widget.weeklyTrends ? t.lurokaDiscovery.weeklyLibrary : t.lurokaDiscovery.popularLibrary,
        inspiredTitle: t.homeLayout.spotlightInspired,
      );
      if (selected.isNotEmpty) return selected;
    }
    if (widget.spotlightSource == HomeSpotlightSource.trending &&
        widget.featureLoading &&
        widget.trendingItems.isEmpty) {
      return const [];
    }
    if (widget.spotlightSource == HomeSpotlightSource.trending &&
        widget.trendingItems.isNotEmpty &&
        !KidsProfileService.instance.isActiveKids) {
      final row = MediaHub(
        id: 'luroka:weekly',
        title: !PlatformDetector.isTV()
            ? (widget.weeklyTrends ? t.mobileUi.weeklyLibrary : t.mobileUi.popularLibrary)
            : widget.weeklyTrends
            ? t.lurokaDiscovery.weeklyLibrary
            : t.lurokaDiscovery.popularLibrary,
        type: 'mixed',
        items: widget.trendingItems,
        size: widget.trendingItems.length,
        more: false,
      );
      return [for (final item in widget.trendingItems) (item, row)];
    }
    final seen = <String>{};
    final result = <(MediaItem, MediaHub)>[];
    for (final row in _rows) {
      if (row.isContinueWatchingHub || row.id == homeContinueWatchingId || row.id == homeStudiosId) continue;
      for (final item in row.items.take(3)) {
        if (item.kind != MediaKind.movie && item.kind != MediaKind.show) continue;
        if (!KidsProfileService.instance.allows(item)) continue;
        if (widget.spotlightSource != HomeSpotlightSource.trending &&
            widget.onlineServerIds != null &&
            !widget.onlineServerIds!.contains(item.serverId)) {
          continue;
        }
        if (seen.add(item.globalKey)) result.add((item, row));
        if (result.length == 8) return result;
      }
    }
    return result;
  }

  void _changeFeature(int delta, {bool automatic = false}) {
    final features = _features;
    if (features.length < 2) return;
    setState(() {
      _automaticChange = automatic;
      _featureIndex = (_featureIndex + delta) % features.length;
    });
    final duration = _spotlightMotion(context, 460, 680);
    if (duration == Duration.zero) {
      _reveal.value = 1;
    } else {
      _reveal.duration = duration;
      _reveal.forward(from: 0);
    }
    _syncPreview();
    _scheduleRotation(afterInteraction: !automatic);
  }

  void openKidsWorlds() => _kidsShelfKey.currentState?.openWorlds();

  bool requestContentFocus({bool fromDock = false}) {
    if (_kidsShelfKey.currentState != null) {
      _kidsShelfKey.currentState!.requestContentFocus();
      return true;
    }
    if (PlatformDetector.isTV() &&
        widget.showFeature &&
        ((fromDock && _preview.value != null) || (widget.featureLoading && _preview.value == null && !_browsing)) &&
        !KidsProfileService.instance.isActiveKids) {
      _top();
      return true;
    }
    final lastIndex = _rowIds.indexOf(_lastRow ?? '');
    if (lastIndex >= 0 &&
        (_hubKeys[_lastRow]?.currentState != null ||
            (_readyRequestsFocus.context != null && _rows[lastIndex].id == _readyRequestsId))) {
      _focusRow(lastIndex, restore: true);
      return true;
    }
    if (_rowIds.isEmpty && !(PlatformDetector.isTV() && widget.showFeature && _preview.value != null)) return false;
    if ((PlatformDetector.isTV() || widget.kidsStyle != null) && widget.showFeature && _preview.value != null) {
      _top();
      return true;
    }
    _focusRow(0);
    return true;
  }

  void _sidebar() {
    _focusGeneration++;
    widget.onSidebar();
  }

  bool focusStudio(String studioKey) {
    final index = _rows.indexWhere((row) => row.id == homeStudiosId);
    if (index < 0 || !_rows[index].items.any((item) => item.raw?['customStudio'] == studioKey)) return false;
    _focusRow(index, studioKey: studioKey);
    return true;
  }

  void _focusRow(int index, {String? studioKey, bool restore = false}) {
    _rotationTimer?.cancel();
    if (index < 0 || index >= _rowIds.length) return;
    if (PlatformDetector.isTV() && !_browsing) {
      final generation = ++_focusGeneration;
      final origin = FocusManager.instance.primaryFocus;
      setState(() => _browsing = true);
      _browsePreview.setActive(_previewActive);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final focus = FocusManager.instance.primaryFocus;
        if (mounted &&
            _browsing &&
            generation == _focusGeneration &&
            (focus == null || focus == origin || focus is FocusScopeNode)) {
          _focusRow(index, studioKey: studioKey, restore: restore);
        }
      });
      return;
    }
    final key = _rowIds[index];
    final direction = _lastRow == null || index >= _rowIds.indexOf(_lastRow!) ? 1 : -1;
    final generation = ++_focusGeneration;
    final origin = FocusManager.instance.primaryFocus;
    void request(int attempt) {
      if (!mounted || generation != _focusGeneration || !(ModalRoute.of(context)?.isCurrent ?? false)) return;
      if (attempt > 0 && FocusManager.instance.primaryFocus != origin) return;
      if (index >= _rows.length || _rowIds[index] != key) return;
      if (_rows[index].id == _readyRequestsId && _readyRequestsFocus.context != null) {
        if (_browsing && _lastRow != key) setState(() => _lastRow = key);
        _readyRequestsFocus.requestFocus();
        return;
      }
      final state = _hubKeys[key]?.currentState;
      if (state != null) {
        if (!_browsing) _lastRow = key;
        if (studioKey != null) {
          final tile = _rows[index].items.indexWhere((item) => item.raw?['customStudio'] == studioKey);
          state.requestFocusAt(math.max(0, tile));
        } else if (PlatformDetector.isTV() && !(restore && _rows[index].id == homeStudiosId)) {
          state.requestFocusAt(0);
        } else {
          state.requestFocusFromMemory();
        }
        return;
      }
      if (attempt >= (studioKey == null ? 3 : _rows.length * 2) || !_scroll.hasClients) return;
      final position = _scroll.position;
      if (studioKey != null && attempt == 0 && _lastRow == null && position.pixels > 0) {
        _scroll.jumpTo(0);
        WidgetsBinding.instance.addPostFrameCallback((_) => request(attempt + 1));
        return;
      }
      final offset = index == 0 ? 0.0 : position.pixels + direction * position.viewportDimension * 0.7;
      _scroll.jumpTo(offset.clamp(0.0, position.maxScrollExtent));
      WidgetsBinding.instance.addPostFrameCallback((_) => request(attempt + 1));
    }

    request(0);
  }

  void _returnToShelf() => _focusRow(math.max(0, _rowIds.indexOf(_lastRow ?? '')));

  Widget _readyRequestsRow(int index) {
    final theme = Theme.of(context);
    final open = widget.onReadyRequests;
    final key = _rowIds[index];
    return Padding(
      key: ValueKey(_rowIds[index]),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Focus(
        canRequestFocus: false,
        onFocusChange: (focused) {
          if (focused && mounted) _lastRow = key;
        },
        child: FocusableButton(
          focusNode: _readyRequestsFocus,
          borderRadius: 12,
          onPressed: open,
          onNavigateUp: index == 0 ? _top : () => _focusRow(index - 1),
          onNavigateDown: index + 1 < _rows.length ? () => _focusRow(index + 1) : null,
          onNavigateLeft: _sidebar,
          onBack: _sidebar,
          child: Material(
            color: theme.colorScheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(12),
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              onTap: open,
              leading: AppIcon(Symbols.play_circle_rounded, color: theme.colorScheme.primary),
              title: Text(t.seerr.readyToWatch, style: theme.textTheme.titleMedium),
              subtitle: Text(
                widget.newReadyRequests > 0
                    ? t.seerr.newReadyRequests(count: widget.newReadyRequests)
                    : t.seerr.myRequests,
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
            ),
          ),
        ),
      ),
    );
  }

  void _top() {
    _focusGeneration++;
    if (!widget.showFeature) {
      widget.onToolbar();
      return;
    }
    if (_browsing) {
      setState(() => _browsing = false);
      _scheduleRotation(afterInteraction: true);
      _browsePreview.setActive(false);
      // The billboard is inserted on the next frame. Reset after that layout,
      // since resetting against the old shelf-only slivers can leave Flutter
      // preserving the shelf's old scroll anchor above the new billboard.
      final generation = _focusGeneration;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted ||
            _browsing ||
            generation != _focusGeneration ||
            (_preview.value == null && !widget.featureLoading)) {
          return;
        }
        if (_scroll.hasClients) _scroll.jumpTo(0);
        _featureFocus.requestFocus();
      });
      if (_preview.value != null || widget.featureLoading) return;
    }
    if (widget.showFeature && (_preview.value != null || widget.featureLoading)) {
      if ((PlatformDetector.isTV() || PlatformDetector.isMobile(context) || widget.kidsStyle != null) &&
          _scroll.hasClients) {
        final duration = widget.kidsStyle == null
            ? DevicePerformance.reducedDuration(const Duration(milliseconds: 240))
            : KidsStyle.motion(context, 240);
        if (duration == Duration.zero) {
          _scroll.jumpTo(0);
        } else {
          _scroll.animateTo(0, duration: duration, curve: Curves.easeOutCubic);
        }
      }
      if (_featureFocus.context != null) {
        _featureFocus.requestFocus();
      } else {
        final generation = _focusGeneration;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && !_browsing && generation == _focusGeneration) _featureFocus.requestFocus();
        });
      }
    } else {
      widget.onToolbar();
    }
  }

  @override
  void dispose() {
    _focusGeneration++;
    _rotationTimer?.cancel();
    _rotationPreferences.removeListener(_rotationPreferenceChanged);
    SettingsService.instance.listenable(SettingsService.phoneSpotlightSize).removeListener(_phoneSpotlightSizeChanged);
    SettingsService.instance
        .listenable(SettingsService.phoneCinematicSpotlight)
        .removeListener(_phoneSpotlightSizeChanged);
    WidgetsBinding.instance.removeObserver(this);
    _preview.dispose();
    _browsePreview.dispose();
    _warmTimer?.cancel();
    _featureWarmTimer?.cancel();
    _reveal.dispose();
    _scroll.removeListener(_scrollChanged);
    if (widget.previewScrollController == null) _scroll.dispose();
    _play.dispose();
    _rail.dispose();
    _details.dispose();
    _previousFeature.dispose();
    _readyRequestsFocus.dispose();
    _nextFeature.dispose();
    for (final node in _kidsChoices) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.kidsStyle != null) {
      return KidsMovieShelf(
        key: _kidsShelfKey,
        rows: widget.rows,
        onDeck: widget.onDeck,
        name: widget.kidsName ?? '',
        onBrowse: widget.onKidsBrowse,
        worldsShell: widget.worldsShell,
        onReplay: widget.onKidsReplay,
        toolbar: widget.toolbar,
        showToolbar: widget.showToolbar,
        resolveClient: widget.resolveClient,
        onPlay: widget.onPlay,
        onDetails: widget.onDetails,
        onResume: widget.onResume,
        onSidebar: widget.onSidebar,
        onToolbar: widget.onToolbar,
        loading: widget.loading,
        error: widget.errorMessage,
        onRetry: widget.onRetry,
      );
    }
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final tv = PlatformDetector.isTV();
    final base = theme.scaffoldBackgroundColor;
    final hideSpoilers = SettingsService.instance.read(SettingsService.hideSpoilers);
    final current = ModalRoute.isCurrentOf(context) ?? true;
    if (_routeCurrent != current) {
      _routeCurrent = current;
      if (tv) {
        _scheduleRotation(afterInteraction: true);
      } else if (current && PlatformDetector.isMobile(context)) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && (ModalRoute.isCurrentOf(context) ?? true)) resetMobileShelves();
        });
      }
    }
    if (tv) {
      return Listener(
        onPointerDown: (_) => _noteInteraction(),
        child: Focus(
          canRequestFocus: false,
          onFocusChange: (focused) => setState(() => _homeFocused = focused),
          onKeyEvent: (_, event) {
            _noteInteraction();
            return KeyEventResult.ignored;
          },
          child: SettingsBuilder(
            prefs: const [
              SettingsService.homePosterSize,
              SettingsService.gridSpacing,
              SettingsService.posterDetails,
              SettingsService.tvLivingSpotlight,
              SettingsService.tvSpotlightStyle,
              SettingsService.focusGlow,
              SettingsService.homeEpisodeThumbnails,
              SettingsService.tvNextUpLandscape,
            ],
            builder: (context) => Provider<PosterClientResolver>.value(
              value: widget.resolveClient,
              child: _buildTvHome(context, base, hideSpoilers),
            ),
          ),
        ),
      );
    }
    if (PlatformDetector.isMobile(context)) return _buildMobileHome(context, base, hideSpoilers);
    return Material(
      color: base,
      child: LayoutBuilder(
        builder: (context, viewport) => Stack(
          key: const ValueKey('custom_home_dashboard'),
          fit: StackFit.expand,
          children: [
            ExcludeSemantics(
              child: IgnorePointer(
                child: ValueListenableBuilder<HomePreview?>(
                  valueListenable: _preview,
                  builder: (context, preview, _) => _CinematicBackdrop(
                    item: preview?.artwork,
                    client: preview == null ? null : widget.resolveClient(preview.artwork),
                    size: viewport.biggest,
                    base: base,
                    hideSpoilers: hideSpoilers,
                  ),
                ),
              ),
            ),
            SafeArea(
              bottom: false,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final inset = tv
                      ? 42.0
                      : constraints.maxWidth >= 700
                      ? 28.0
                      : 16.0;
                  final toolbarHeight = widget.showToolbar ? (tv ? 44.0 : 56.0) : 0.0;
                  final textScale = MediaQuery.textScalerOf(context).scale(16) / 16;
                  final hasPreview = widget.showFeature && _rows.any((row) => row.items.isNotEmpty);
                  final previewHeight = math.min(
                    (constraints.maxHeight * (tv ? 0.33 : 0.40)).clamp(140.0, tv ? 360.0 : 400.0) +
                        math.max(0, textScale - 1) * 100,
                    math.max(100.0, constraints.maxHeight - toolbarHeight - 170),
                  );
                  final shelfViewport = constraints.maxHeight - toolbarHeight - (hasPreview ? previewHeight : 0);
                  final maxPosterHeight = tv
                      ? math.max(60.0, (shelfViewport - (MediaQuery.textScalerOf(context).scale(26) * 1.3 + 70)) * 0.82)
                      : null;
                  return Column(
                    children: [
                      if (widget.showToolbar)
                        SizedBox(
                          height: toolbarHeight,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: inset),
                            child: Row(
                              children: [
                                if (!tv && constraints.maxWidth >= 600) ...[
                                  Text(
                                    t.dashboard.cinemaHome,
                                    style: theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 2,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Container(
                                    width: 6,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: colors.brightness == Brightness.dark
                                          ? Theme.of(context).colorScheme.primary
                                          : const Color(0xff256657),
                                    ),
                                  ),
                                ],
                                Expanded(child: ExcludeFocusTraversal(child: widget.toolbar)),
                              ],
                            ),
                          ),
                        ),
                      if (hasPreview)
                        SizedBox(
                          height: previewHeight,
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(inset, 4, inset, 18),
                            child: ValueListenableBuilder<HomePreview?>(
                              valueListenable: _preview,
                              builder: (context, preview, _) => preview == null
                                  ? const SizedBox.shrink()
                                  : _previewDetails(
                                      context,
                                      preview,
                                      previewHeight - 22,
                                      constraints.maxWidth - inset * 2,
                                      hideSpoilers,
                                    ),
                            ),
                          ),
                        ),
                      Expanded(
                        child: CustomScrollView(
                          controller: _scroll,
                          scrollCacheExtent: ScrollCacheExtent.pixels(tv ? 700 : 400),
                          slivers: [
                            if (widget.loading)
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: inset),
                                  child: const LinearProgressIndicator(minHeight: 2),
                                ),
                              ),
                            if (widget.errorMessage != null)
                              SliverToBoxAdapter(
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(minHeight: 180),
                                  child: ErrorStateWidget(message: widget.errorMessage!, onRetry: widget.onRetry),
                                ),
                              ),
                            if (!widget.loading && _rows.isEmpty && widget.errorMessage == null)
                              SliverToBoxAdapter(
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(minHeight: 260),
                                  child: StateMessageWidget(
                                    message: t.discover.noContentAvailable,
                                    subtitle: widget.emptySubtitle ?? t.homeLayout.emptyHint,
                                    icon: Symbols.video_library_rounded,
                                    actionLabel: widget.onPersonalize == null ? null : t.homeLayout.title,
                                    onAction: widget.onPersonalize,
                                  ),
                                ),
                              ),
                            SliverPadding(
                              padding: EdgeInsets.symmetric(horizontal: inset),
                              sliver: SliverList.builder(
                                itemCount: _rows.length,
                                findChildIndexCallback: (key) {
                                  if (key is! ValueKey<String>) return null;
                                  final index = _rowIds.indexOf(key.value);
                                  return index < 0 ? null : index;
                                },
                                itemBuilder: (context, index) {
                                  final row = _rows[index];
                                  if (row.id == _readyRequestsId) return _readyRequestsRow(index);
                                  return Padding(
                                    key: ValueKey(_rowIds[index]),
                                    padding: const EdgeInsets.only(top: 2, bottom: 12),
                                    child: HubSection(
                                      key: _hubKeys[_rowIds[index]],
                                      hub: row,
                                      focusMemory: widget.focusMemory,
                                      icon: hubIconFor(row),
                                      showHeaderIcon: false,
                                      inset: true,
                                      cardSizing: tv ? HubCardSizing.shelf : HubCardSizing.grid,
                                      cinemaArtwork: tv && row.id != homeStudiosId,
                                      maxPosterHeight: maxPosterHeight,
                                      focusScrollAlignment: 0.03,
                                      episodePosterModeOverride:
                                          (row.usesContinueWatchingAction ||
                                              row.id == homeContinueWatchingId ||
                                              row.id == homeNextUpId)
                                          ? (SettingsService.instance.read(SettingsService.homeEpisodeThumbnails)
                                                ? EpisodePosterMode.episodeThumbnail
                                                : EpisodePosterMode.seriesPoster)
                                          : EpisodePosterMode.seriesPoster,
                                      homeOptions: tv
                                          ? null
                                          : context.watch<HomeLayoutProvider?>()?.layout.optionsFor(row),
                                      forceWideCards: row.id == homeStudiosId,
                                      cardBuilder: row.id != homeStudiosId
                                          ? null
                                          : (item, width, height) => StudioCard(
                                              item: item,
                                              width: width,
                                              height: height,
                                              client: widget.resolveClient(item),
                                              imagePath: item.thumbPath,
                                              preferServerArt:
                                                  context.read<HomeLayoutProvider?>()?.layout.optionsFor(row).style ==
                                                  HomeCardStyle.posters,
                                              onTap: () => widget.onStudioTap?.call(item),
                                            ),
                                      onItemTap: row.id == homeStudiosId
                                          ? widget.onStudioTap
                                          : row.isContinueWatchingHub || row.id == homeContinueWatchingId
                                          ? _resumeCopy
                                          : null,
                                      onItemLongPress: row.id == homeUpcomingEpisodesId
                                          ? widget.onUpcomingLongPress
                                          : row.id == homeStudiosId
                                          ? (_) {}
                                          : null,
                                      showServerName: widget.showServerName,
                                      onRefresh: widget.onRefresh,
                                      isInContinueWatching: row.isContinueWatchingHub || row.id == homeNextUpId,
                                      usesContinueWatchingAction: row.usesContinueWatchingAction,
                                      onRemoveFromContinueWatching: widget.onRemoveFromContinueWatching,
                                      loadMoreItems: _loadMore(row),
                                      previewOnHover: true,
                                      onFocusedItemChanged: (item) {
                                        _lastRow = _rowIds[index];
                                        if (row.id == homeStudiosId) widget.onStudioFocus?.call(item);
                                        widget.onFocusedItem?.call(item);
                                      },
                                      onVerticalNavigation: (up) {
                                        if (up && index == 0) {
                                          _top();
                                        } else {
                                          _focusRow(index + (up ? -1 : 1));
                                        }
                                        return true;
                                      },
                                      onNavigateUp: index == 0 ? _top : null,
                                      onNavigateToSidebar: _sidebar,
                                      onBack: _sidebar,
                                    ),
                                  );
                                },
                              ),
                            ),
                            SliverToBoxAdapter(child: SizedBox(height: 24 + MediaQuery.paddingOf(context).bottom)),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileHome(BuildContext context, Color base, bool hideSpoilers) => Material(
    color: base,
    child: SafeArea(
      bottom: false,
      child: LayoutBuilder(
        builder: (context, bounds) {
          _checkUpcomingViewAfterLayout();
          const inset = 16.0;
          final features = _features;
          final hasPreview = widget.showFeature && features.isNotEmpty;
          final toolbarHeight = widget.showToolbar ? 56.0 : 0.0;
          final previewHeight = hasPreview
              ? MobileHomeCarousel.heightFor(
                  context,
                  bounds.maxWidth,
                  availableHeight: bounds.maxHeight - toolbarHeight,
                )
              : 0.0;
          final headerHeight = toolbarHeight + previewHeight;
          _mobileHeroExtent = headerHeight;
          return CustomScrollView(
            key: const PageStorageKey('mobile_home_scroll'),
            controller: _scroll,
            physics: const AlwaysScrollableScrollPhysics(),
            scrollCacheExtent: const ScrollCacheExtent.pixels(400),
            slivers: [
              SliverToBoxAdapter(
                child: SizedBox(
                  key: const ValueKey('mobile_home_header'),
                  height: headerHeight,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Column(
                        children: [
                          if (widget.showToolbar)
                            SizedBox(
                              height: toolbarHeight,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: inset),
                                child: widget.toolbar,
                              ),
                            ),
                          if (hasPreview)
                            SizedBox(
                              height: previewHeight,
                              child: MobileHomeCarousel(
                                key: ValueKey(
                                  SettingsService.instanceOrNull?.read(SettingsService.phoneCinematicSpotlight),
                                ),
                                items: [for (final feature in features) feature.$1],
                                label: features.first.$2.title,
                                labelFor: (item) =>
                                    features
                                        .where((feature) => feature.$1.globalKey == item.globalKey)
                                        .firstOrNull
                                        ?.$2
                                        .title ??
                                    features.first.$2.title,
                                resolveClient: widget.resolveClient,
                                onPlay: (item) {
                                  final feature = features
                                      .where((entry) => entry.$1.globalKey == item.globalKey)
                                      .firstOrNull;
                                  if (feature?.$2.usesContinueWatchingAction == true) {
                                    _resumeCopy(item);
                                  } else {
                                    widget.onPlay(item);
                                  }
                                },
                                onDetails: widget.onDetails,
                                active: _previewActive && _mobileHeroVisible,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (widget.loading && _rows.isNotEmpty)
                const SliverToBoxAdapter(child: LinearProgressIndicator(minHeight: 2)),
              if (widget.loading && _rows.isEmpty)
                const PosterLoadingSliver()
              else if (widget.errorMessage != null && _rows.isEmpty)
                SliverFillRemaining(
                  child: ErrorStateWidget(message: widget.errorMessage!, onRetry: widget.onRetry),
                )
              else if (_rows.isEmpty)
                SliverFillRemaining(
                  child: StateMessageWidget(
                    message: t.discover.noContentAvailable,
                    subtitle: widget.emptySubtitle ?? t.homeLayout.emptyHint,
                    icon: Symbols.video_library_rounded,
                    actionLabel: widget.onPersonalize == null ? null : t.homeLayout.title,
                    onAction: widget.onPersonalize,
                  ),
                ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: inset),
                sliver: SliverList.builder(
                  itemCount: _rows.length,
                  findChildIndexCallback: (key) {
                    if (key is! ValueKey<String>) return null;
                    final index = _rowIds.indexOf(key.value);
                    return index < 0 ? null : index;
                  },
                  itemBuilder: (context, index) {
                    final row = _rows[index];
                    if (row.id == _readyRequestsId) return _readyRequestsRow(index);
                    if (row.id == homeStudiosId) {
                      return Padding(
                        key: ValueKey(_rowIds[index]),
                        padding: const EdgeInsets.only(bottom: 14),
                        child: MobileStudiosShelf(
                          key: _mobileStudiosKey,
                          items: row.items,
                          onTap: (item) => widget.onStudioTap?.call(item),
                          resolveClient: widget.resolveClient,
                        ),
                      );
                    }
                    return Padding(
                      key: ValueKey(_rowIds[index]),
                      padding: const EdgeInsets.only(top: 4, bottom: 14),
                      child: HubSection(
                        key: _hubKeys[_rowIds[index]],
                        hub: row,
                        focusMemory: widget.focusMemory,
                        icon: hubIconFor(row),
                        showHeaderIcon: false,
                        inset: true,
                        streamingHome: true,
                        compactHomeHeader: true,
                        episodePosterModeOverride:
                            (row.usesContinueWatchingAction ||
                                row.id == homeContinueWatchingId ||
                                row.id == homeNextUpId)
                            ? (SettingsService.instance.read(SettingsService.homeEpisodeThumbnails)
                                  ? EpisodePosterMode.episodeThumbnail
                                  : EpisodePosterMode.seriesPoster)
                            : EpisodePosterMode.seriesPoster,
                        homeOptions: context.watch<HomeLayoutProvider?>()?.layout.optionsFor(row),
                        forceWideCards: row.id == homeStudiosId,
                        cardBuilder: row.id != homeStudiosId
                            ? null
                            : (item, width, height) => StudioCard(
                                item: item,
                                width: width,
                                height: height,
                                client: widget.resolveClient(item),
                                imagePath: item.thumbPath,
                                preferServerArt:
                                    context.read<HomeLayoutProvider?>()?.layout.optionsFor(row).style ==
                                    HomeCardStyle.posters,
                                onTap: () => widget.onStudioTap?.call(item),
                              ),
                        onItemTap: row.id == homeStudiosId
                            ? widget.onStudioTap
                            : row.isContinueWatchingHub || row.id == homeContinueWatchingId
                            ? _resumeCopy
                            : null,
                        onItemLongPress: row.id == homeUpcomingEpisodesId
                            ? widget.onUpcomingLongPress
                            : row.id == homeStudiosId
                            ? (_) {}
                            : null,
                        showServerName: widget.showServerName,
                        onRefresh: widget.onRefresh,
                        isInContinueWatching: row.isContinueWatchingHub || row.id == homeNextUpId,
                        usesContinueWatchingAction: row.usesContinueWatchingAction,
                        onRemoveFromContinueWatching: widget.onRemoveFromContinueWatching,
                        loadMoreItems: _loadMore(row),
                        onFocusedItemChanged: (item) {
                          _lastRow = _rowIds[index];
                          if (row.id == homeStudiosId) widget.onStudioFocus?.call(item);
                          widget.onFocusedItem?.call(item);
                        },
                        onVerticalNavigation: (up) {
                          if (up && index == 0) {
                            _top();
                          } else {
                            _focusRow(index + (up ? -1 : 1));
                          }
                          return true;
                        },
                        onNavigateUp: index == 0 ? _top : null,
                        onNavigateToSidebar: _sidebar,
                        onBack: _sidebar,
                      ),
                    );
                  },
                ),
              ),
              SliverToBoxAdapter(child: SizedBox(height: 24 + MediaQuery.paddingOf(context).bottom)),
            ],
          );
        },
      ),
    ),
  );

  Widget _buildKidsChoices(BuildContext context, KidsStyle style) {
    final labels = [t.kidsHome.everything, t.kids.movies, t.kids.shows, t.kidsHome.keepWatching];
    const icons = [Icons.auto_awesome_rounded, Icons.movie_rounded, Icons.tv_rounded, Icons.play_circle_rounded];
    return LayoutBuilder(
      builder: (context, bounds) => Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          for (var i = 0; i < 4; i++)
            SizedBox(
              width: ((bounds.maxWidth - 30) / 4).clamp(60, 190),
              child: Semantics(
                selected: _kidsFilter == i,
                child: FocusableButton(
                  focusNode: _kidsChoices[i],
                  borderRadius: 18,
                  focusColor: Colors.white,
                  onNavigateLeft: i == 0 ? _sidebar : _kidsChoices[i - 1].requestFocus,
                  onNavigateRight: i < 3 ? _kidsChoices[i + 1].requestFocus : null,
                  onNavigateDown: () {
                    if (_preview.value != null) {
                      _top();
                    } else if (_rows.isNotEmpty) {
                      _focusRow(0);
                    }
                  },
                  onNavigateUp: widget.onToolbar,
                  onPressed: () => _chooseKidsFilter(i),
                  child: FilledButton(
                    key: ValueKey('kids-home-filter-$i'),
                    style: FilledButton.styleFrom(
                      backgroundColor: _kidsFilter == i ? style.accent : style.surface,
                      foregroundColor: _kidsFilter == i ? style.background : Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                    ),
                    onPressed: () => _chooseKidsFilter(i),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icons[i], size: 28),
                        const SizedBox(height: 6),
                        Text(
                          labels[i],
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _chooseKidsFilter(int value) {
    if (_kidsFilter == value) return;
    setState(() {
      _kidsFilter = value;
      _featureIndex = 0;
      _syncRows();
      _syncPreview();
    });
  }

  // Retained temporarily for comparison with the previous kids composition.
  // ignore: unused_element
  Widget _buildKidsHome(BuildContext context, KidsStyle style, {required double availableHeight}) {
    final tv = PlatformDetector.isTV();
    final mobile = PlatformDetector.isMobile(context);
    final features = _features;
    final textScale = MediaQuery.textScalerOf(context).scale(16) / 16;
    final carouselHeight = MobileHomeCarousel.heightFor(
      context,
      MediaQuery.sizeOf(context).width,
      availableHeight: availableHeight - MediaQuery.paddingOf(context).top - 212 * textScale,
      kids: true,
    );
    if (mobile) _mobileHeroExtent = carouselHeight + 250 + math.max(0, textScale - 1) * 80;
    final inset = tv ? 36.0 : 20.0;
    return Material(
      color: style.background,
      child: KidsSky(
        style: style,
        child: SafeArea(
          bottom: false,
          child: CustomScrollView(
            key: const ValueKey('kids-cinema-home'),
            controller: _scroll,
            physics: const AlwaysScrollableScrollPhysics(),
            scrollCacheExtent: ScrollCacheExtent.pixels(tv ? 600 : 240),
            slivers: [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(inset, mobile ? 8 : 20, inset, mobile ? 12 : 20),
                sliver: SliverToBoxAdapter(
                  child: KidsEntrance(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                                decoration: BoxDecoration(
                                  color: style.violet.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(color: style.violet.withValues(alpha: 0.28)),
                                ),
                                child: Text(
                                  t.kids.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(color: style.teal, fontWeight: FontWeight.w800, letterSpacing: 1.1),
                                ),
                              ),
                            ),
                            const Spacer(),
                            if (widget.showToolbar)
                              SizedBox(width: 60, height: 48, child: ExcludeFocusTraversal(child: widget.toolbar)),
                          ],
                        ),
                        if (!mobile) const SizedBox(height: 8),
                        if (!mobile)
                          Text(
                            style.isOlder ? t.kids.homeSubtitleOlder : t.kids.homeSubtitle,
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: const Color(0xffc3cde8)),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(inset, 0, inset, 20),
                sliver: SliverToBoxAdapter(child: _buildKidsChoices(context, style)),
              ),
              if (mobile && widget.showFeature && features.isNotEmpty)
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: carouselHeight,
                    child: MobileHomeCarousel(
                      key: const ValueKey('kids_mobile_carousel'),
                      items: [for (final feature in features) feature.$1],
                      label: style.isOlder ? t.kids.featuredOlder : t.kids.featured,
                      kidsStyle: style,
                      active: _previewActive && _mobileHeroVisible,
                      resolveClient: widget.resolveClient,
                      onPlay: widget.onPlay,
                      onDetails: widget.onDetails,
                    ),
                  ),
                )
              else if (!mobile && widget.showFeature)
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(inset, 0, inset, 28),
                  sliver: SliverToBoxAdapter(
                    child: ValueListenableBuilder<HomePreview?>(
                      valueListenable: _preview,
                      builder: (context, preview, _) => preview == null
                          ? const SizedBox.shrink()
                          : KidsFeature(
                              item: preview.item,
                              style: style,
                              client: widget.resolveClient(preview.artwork),
                              playFocus: _play,
                              detailsFocus: _details,
                              onDown: () => _focusRow(0),
                              onUp: _kidsChoices[_kidsFilter].requestFocus,
                              onSidebar: _sidebar,
                              onPlay: () => preview.usesContinueWatchingAction
                                  ? _resumeCopy(preview.item)
                                  : widget.onPlay(preview.item),
                              onDetails: () => widget.onDetails(preview.item),
                            ),
                    ),
                  ),
                ),
              if (mobile && widget.loading && _rows.isEmpty)
                const PosterLoadingSliver()
              else if (widget.loading)
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: inset),
                  sliver: const SliverToBoxAdapter(child: LinearProgressIndicator(minHeight: 3)),
                ),
              if (widget.errorMessage != null)
                SliverToBoxAdapter(
                  child: ErrorStateWidget(message: widget.errorMessage!, onRetry: widget.onRetry),
                ),
              if (!widget.loading && _rows.isEmpty && widget.errorMessage == null)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: StateMessageWidget(
                    message: t.discover.noContentAvailable,
                    subtitle: _kidsFilter == 0 ? t.kids.emptyHint : t.kidsHome.emptyFilter,
                    icon: Symbols.auto_awesome_rounded,
                  ),
                ),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: inset),
                sliver: SliverList.builder(
                  itemCount: _rows.length,
                  findChildIndexCallback: (key) {
                    if (key is! ValueKey<String>) return null;
                    final index = _rowIds.indexOf(key.value);
                    return index < 0 ? null : index;
                  },
                  itemBuilder: (context, index) {
                    final row = _rows[index];
                    final continuing = row.isContinueWatchingHub || row.id == homeContinueWatchingId;
                    final title = !style.isOlder && continuing ? t.kids.continueAdventure : row.title;
                    final display = MediaHub(
                      id: row.id,
                      identifier: row.identifier,
                      title: title,
                      type: row.type,
                      items: row.items,
                      more: row.more,
                      size: row.size,
                      libraryId: row.libraryId,
                      serverId: row.serverId,
                      serverName: row.serverName,
                    );
                    return Padding(
                      key: ValueKey(_rowIds[index]),
                      padding: const EdgeInsets.only(bottom: 24),
                      child: HubSection(
                        key: _hubKeys[_rowIds[index]],
                        hub: display,
                        focusMemory: widget.focusMemory,
                        icon: continuing ? Symbols.play_circle_rounded : Symbols.auto_awesome_rounded,
                        showHeaderIcon: !style.isOlder,
                        inset: true,
                        streamingHome: mobile,
                        isInContinueWatching: continuing || row.id == homeNextUpId,
                        usesContinueWatchingAction: row.usesContinueWatchingAction,
                        onItemTap: row.id == homeNextUpId
                            ? null
                            : continuing
                            ? _resumeCopy
                            : widget.onDetails,
                        onRefresh: widget.onRefresh,
                        onRemoveFromContinueWatching: widget.onRemoveFromContinueWatching,
                        loadMoreItems: _loadMore(row),
                        episodePosterModeOverride: EpisodePosterMode.episodeThumbnail,
                        onFocusedItemChanged: (_) => _lastRow = _rowIds[index],
                        onVerticalNavigation: (up) {
                          if (up && index == 0) {
                            _top();
                          } else {
                            _focusRow(index + (up ? -1 : 1));
                          }
                          return true;
                        },
                        onNavigateUp: index == 0 ? _top : null,
                        onNavigateToSidebar: _sidebar,
                        onBack: _sidebar,
                      ),
                    );
                  },
                ),
              ),
              SliverToBoxAdapter(child: SizedBox(height: 32 + MediaQuery.paddingOf(context).bottom)),
            ],
          ),
        ),
      ),
    );
  }

  void _warmNeighbors(int row, MediaItem selected, Size size) {
    _warmTimer?.cancel();
    final items = _rows[row].items;
    final column = items.indexWhere((item) => identical(item, selected));
    if (column < 0) return;
    final previousRow = _rowIds.indexOf(_lastRow ?? '');
    final nextColumn = column + (previousRow == row && column < _previousColumn ? -1 : 1);
    final nextRow = row + (previousRow > row ? -1 : 1);
    _previousColumn = column;
    _warmTimer = Timer(const Duration(milliseconds: 160), () {
      if (!mounted ||
          !_appActive ||
          !_previewActive ||
          !_browsing ||
          !_homeFocused ||
          !_routeCurrent ||
          row >= _rows.length ||
          !identical(items, _rows[row].items)) {
        return;
      }
      for (final item in [
        if (nextColumn >= 0) items.elementAtOrNull(nextColumn),
        if (nextRow >= 0) _rows.elementAtOrNull(nextRow)?.items.firstOrNull,
      ]) {
        if (item != null) _warmArtwork(item, size, ImageType.art);
      }
    });
  }

  void _warmArtwork(MediaItem item, Size size, ImageType type) {
    if (_warming >= 2 || item.serverId == null || !KidsProfileService.instance.allows(item)) return;
    // Never speculate on an episode still or an external fallback.
    final path = (item.isEpisode ? item.resolvedGrandparentBackdropPaths : item.heroBackdropPaths).firstOrNull;
    if (path == null || path.isEmpty) return;
    final uri = Uri.tryParse(path);
    if (uri == null || (uri.hasScheme && !uri.queryParameters.containsKey('api_key'))) return;
    final client = widget.resolveClient(item);
    if (client == null || client.serverId != item.serverId) return;
    final image = OptimizedMediaImage(client: client, imagePath: path, imageType: type);
    final (_, provider) = image.resolveNetworkImage(context, size.width, size.height);
    if (provider == null) return;
    _warming++;
    unawaited(precacheImage(provider, context, onError: (_, _) {}).whenComplete(() => _warming--));
  }

  void _warmSpotlight(Size size) {
    if (DevicePerformance.isReduced || !_previewActive || _features.length < 2 || _featureIndex >= _features.length) {
      return;
    }
    final target = (_features[_featureIndex].$1.globalKey, size, _style);
    if (target == _warmTarget) return;
    _warmTarget = target;
    _featureWarmTimer?.cancel();
    _featureWarmTimer = Timer(const Duration(milliseconds: 360), () {
      if (!mounted || !_appActive || !_previewActive || _browsing || !_routeCurrent || !widget.showFeature) return;
      final items = _features;
      if (items.length < 2 || items.elementAtOrNull(_featureIndex)?.$1.globalKey != target.$1) return;
      for (final step in [1, if (items.length > 2) -1]) {
        _warmArtwork(items[(_featureIndex + step) % items.length].$1, size, ImageType.featureArt);
      }
    });
  }

  Duration _spotlightMotion(BuildContext context, int manual, int automatic) =>
      MediaQuery.disableAnimationsOf(context) || MediaQuery.accessibleNavigationOf(context)
      ? Duration.zero
      : DevicePerformance.reducedDuration(Duration(milliseconds: _automaticChange ? automatic : manual));

  TvSpotlightStyle get _style =>
      widget.previewSpotlightStyle ?? SettingsService.instance.read(SettingsService.tvSpotlightStyle);
  bool get _useRail =>
      _style != TvSpotlightStyle.classic &&
      _features.isNotEmpty &&
      (_features.length > 1 || _style == TvSpotlightStyle.expand);
  // A detached FocusNode can retain its old context after switching styles.
  FocusNode get _featureFocus {
    if (!PlatformDetector.isTV() || widget.kidsStyle != null) return _play;
    return _useRail && _rail.parent != null ? _rail : _details;
  }

  bool get _living =>
      _style == TvSpotlightStyle.classic &&
      (widget.previewLivingSpotlight ?? SettingsService.instance.read(SettingsService.tvLivingSpotlight));

  bool _wideProgress(MediaHub row) {
    final style = context.read<HomeLayoutProvider?>()?.layout.optionsFor(row).style;
    if (style == HomeCardStyle.posters) return false;
    if (style == HomeCardStyle.landscape) return true;
    if (row.id == homeContinueWatchingId || row.isContinueWatchingHub) {
      return widget.previewEpisodeThumbnails ?? SettingsService.instance.read(SettingsService.homeEpisodeThumbnails);
    }
    return (row.id == homeNextUpId || row.usesContinueWatchingAction) &&
        (widget.previewNextUpLandscape ?? SettingsService.instance.read(SettingsService.tvNextUpLandscape));
  }

  Widget _buildTvHome(BuildContext context, Color base, bool hideSpoilers) {
    return Material(
      color: base,
      child: LayoutBuilder(
        builder: (context, viewport) {
          final scale = (viewport.maxWidth / 1280).clamp(0.75, 2.0);
          final inset = 48.0 * scale;
          final hasPreview = widget.showFeature && !_browsing && (_preview.value != null || widget.featureLoading);
          context.read<TvHomeStartupState?>()?.homeFrame(
            ready:
                widget.errorMessage != null ||
                (_rows.any((row) => row.items.isNotEmpty) ? !hasPreview || _preview.value != null : !widget.loading),
          );
          final heroFraction = switch (SettingsService.instance.read(SettingsService.homeHeroSize)) {
            HomeHeroSize.compact => 0.44,
            HomeHeroSize.small => 0.64,
            HomeHeroSize.medium => 0.70,
            HomeHeroSize.large => 0.84,
          };
          final textScaler = MediaQuery.textScalerOf(context);
          final settings = SettingsService.instance;
          final layout = context.watch<HomeLayoutProvider?>()?.layout;
          final density = settings.read(SettingsService.homePosterSize).clamp(1, 5);
          final gap = math.max(4.0, settings.read(SettingsService.gridSpacing).gridGap);
          final posterDetails = widget.previewPosterDetails ?? settings.read<bool>(SettingsService.posterDetails);
          final focusedRow = _rowIds.indexOf(_lastRow ?? '');
          final current = focusedRow >= 0 ? _rows[focusedRow] : _rows.firstOrNull;
          final studioPreview = current?.id == homeStudiosId;
          final singleShelf = _browsing && !studioPreview;
          if (singleShelf) _checkTvShelfAfterLayout();
          final showShelfCue = (hasPreview || singleShelf) && _rows.length > 1;
          final cueFontSize = ((posterDetails ? 14 : 15) * scale).clamp(posterDetails ? 11.0 : 12.0, 18.0);
          final cueSpace = _rows.length > 1 ? textScaler.scale(cueFontSize) * 1.25 + 8 : 0.0;
          final cueHeight = showShelfCue ? cueSpace : 0.0;
          final compactCue = showShelfCue && posterDetails;
          final bottomMargin = compactCue
              ? math.max(6.0, viewport.maxHeight * .012)
              : singleShelf || showShelfCue
              ? viewport.maxHeight * (showShelfCue ? .025 : .015)
              : 0.0;
          final headingHeight = textScaler.scale((MediaQuery.sizeOf(context).width / 68).clamp(14.0, 20.0)) * 1.4 + 16;
          double progressHeight() {
            final width = HubSection.tvProgressWidth(viewport.maxWidth - 2 * inset, gap, density);
            return (width - 6) * 9 / 16 +
                (posterDetails ? 8 : HubSection.tvProgressCaptionHeight(textScaler)) +
                headingHeight +
                9;
          }

          final wideFirst = hasPreview && _rows.isNotEmpty && _wideProgress(_rows.first);
          final heroTarget = math.max(280.0, viewport.maxHeight * heroFraction);
          // Reserve the first landscape row, including its captions and focus outline.
          final rowSpace = (wideFirst ? progressHeight() + 5 : headingHeight + 172 * scale) + 14 * scale;
          final heroHeight = hasPreview && _rows.isNotEmpty
              ? math.min(
                  heroTarget,
                  math.max(viewport.maxHeight * .42, viewport.maxHeight - cueHeight - bottomMargin - rowSpace),
                )
              : heroTarget;
          final standardDescriptionHeight = viewport.maxHeight * .49;
          var descriptionHeight = studioPreview ? standardDescriptionHeight * .85 : standardDescriptionHeight;
          if (singleShelf) {
            final available = viewport.maxHeight - bottomMargin - cueHeight;
            if (current != null && _wideProgress(current)) {
              // Let the preview absorb spare space instead of leaving a gap below short landscape cards.
              descriptionHeight = (available - progressHeight() - 12 * scale).clamp(
                viewport.maxHeight * .30,
                viewport.maxHeight * .58,
              );
            } else {
              final adjustment = (3 - density) * .035;
              descriptionHeight = math
                  .min(
                    standardDescriptionHeight + adjustment * viewport.maxHeight,
                    available - headingHeight - 22 - 92 * scale,
                  )
                  .clamp(viewport.maxHeight * .25, viewport.maxHeight * .55);
            }
          }
          final dark = Theme.of(context).brightness == Brightness.dark;
          // Fade through the row heading and the tops of the cards without moving focus targets.
          final shelfOverlap = (dark ? 122 : 76) * scale;
          final spotlightHeight = heroHeight + widget.tvDockHeight + shelfOverlap;
          if (hasPreview && _style != TvSpotlightStyle.expand) _warmSpotlight(Size(viewport.maxWidth, spotlightHeight));
          final artworkSize = Size(viewport.maxWidth * .66, descriptionHeight + shelfOverlap);
          final shelfHeight = viewport.maxHeight - (_browsing ? descriptionHeight : 0);
          final shelfViewport = shelfHeight - cueHeight - bottomMargin;
          final firstShelfHeight = math.max(0.0, shelfViewport - heroHeight - (widget.loading ? 2 : 0));
          final nextIndex = hasPreview ? 1 : focusedRow + 1;
          final nextRow = showShelfCue && nextIndex > 0 ? _rows.elementAtOrNull(nextIndex) : null;
          final desktopToolbar = PlatformDetector.isDesktopOS() && widget.showToolbar;
          final content = Column(
            children: [
              if (_browsing)
                SizedBox(
                  key: const ValueKey('home_browse_description'),
                  height: descriptionHeight,
                  child: _browseDescription(
                    context,
                    viewport.maxWidth,
                    descriptionHeight,
                    artworkSize,
                    inset,
                    hideSpoilers,
                  ),
                ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(top: desktopToolbar && !hasPreview && !_browsing ? 52 * scale : 0),
                  child: CustomScrollView(
                    key: const ValueKey('custom_home_dashboard'),
                    controller: _scroll,
                    clipBehavior: hasPreview && widget.tvDockHeight > 0 ? Clip.none : Clip.hardEdge,
                    paintOrder: SliverPaintOrder.lastIsTop,
                    scrollCacheExtent: ScrollCacheExtent.pixels(viewport.maxHeight),
                    slivers: [
                      if (hasPreview)
                        SliverToBoxAdapter(
                          child: SizedBox(
                            key: const ValueKey('home_feature_billboard'),
                            height: heroHeight,
                            child: ValueListenableBuilder<HomePreview?>(
                              valueListenable: _preview,
                              builder: (context, preview, _) => Stack(
                                fit: StackFit.expand,
                                clipBehavior: Clip.none,
                                children: [
                                  if (preview == null && widget.featureLoading)
                                    Center(
                                      child: FocusableButton(
                                        key: const ValueKey('home_feature_loading'),
                                        focusNode: _details,
                                        onPressed: () {},
                                        onNavigateUp: widget.onToolbar,
                                        onNavigateDown: _rowIds.isEmpty ? null : () => _focusRow(0),
                                        onNavigateLeft: _sidebar,
                                        onBack: _sidebar,
                                        child: const SizedBox(
                                          width: 28,
                                          height: 28,
                                          child: Icon(Symbols.auto_awesome_rounded),
                                        ),
                                      ),
                                    ),
                                  if (preview != null && _useRail && _style == TvSpotlightStyle.expand) ...[
                                    if (!DevicePerformance.isReduced)
                                      Positioned(
                                        top: -widget.tvDockHeight,
                                        left: 0,
                                        right: 0,
                                        height: spotlightHeight,
                                        child: IgnorePointer(
                                          child: ExcludeSemantics(
                                            child: ClipRect(
                                              child: ImageFiltered(
                                                imageFilter: ImageFilter.blur(sigmaX: 18 * scale, sigmaY: 18 * scale),
                                                child: _CinematicBackdrop(
                                                  key: const ValueKey('expand-ambient'),
                                                  item: preview.artwork,
                                                  client: widget.resolveClient(preview.artwork),
                                                  size: Size(viewport.maxWidth, spotlightHeight) * .32,
                                                  base: base,
                                                  hideSpoilers: hideSpoilers,
                                                  billboard: true,
                                                  ambient: true,
                                                  fade: _spotlightMotion(context, 510, 650),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    Positioned(
                                      top: (widget.showToolbar ? 60 : 4) * scale,
                                      bottom: 0,
                                      left: inset,
                                      right: inset,
                                      child: _spotlightRail(context, preview, scale, hideSpoilers, expand: true),
                                    ),
                                  ] else ...[
                                    Positioned(
                                      top: -widget.tvDockHeight,
                                      left: 0,
                                      right: 0,
                                      height: spotlightHeight,
                                      child: ExcludeSemantics(
                                        child: IgnorePointer(
                                          child: _CinematicBackdrop(
                                            item: preview?.artwork,
                                            client: preview == null ? null : widget.resolveClient(preview.artwork),
                                            size: Size(viewport.maxWidth, spotlightHeight),
                                            base: base,
                                            hideSpoilers: hideSpoilers,
                                            billboard: true,
                                            fade: _spotlightMotion(context, 510, 650),
                                            living: _living,
                                            zoomIn: _featureIndex.isEven,
                                            animateLiving:
                                                _living &&
                                                _previewActive &&
                                                _routeCurrent &&
                                                _appActive &&
                                                !DevicePerformance.isReduced,
                                          ),
                                        ),
                                      ),
                                    ),
                                    if (preview != null)
                                      Positioned(
                                        left: inset,
                                        right: inset,
                                        top: (widget.showToolbar ? 60 : 8) * scale,
                                        bottom: (_living && _features.length > 1 ? 46 : 6) * scale,
                                        child: _previewDetails(
                                          context,
                                          preview,
                                          heroHeight - (widget.showToolbar ? 96 : 52) * scale,
                                          viewport.maxWidth - inset * 2,
                                          hideSpoilers,
                                        ),
                                      ),
                                    if (preview != null && _useRail)
                                      Positioned(
                                        right: inset,
                                        bottom: 10 * scale,
                                        width: (viewport.maxWidth - 2 * inset) * .49,
                                        height: math.min(117 * scale, heroHeight * .39),
                                        child: _spotlightRail(context, preview, scale, hideSpoilers, expand: false),
                                      )
                                    else if (_features.length > 1)
                                      Positioned(
                                        left: _living ? inset : null,
                                        right: inset,
                                        bottom: (_living ? 2 : 24) * scale,
                                        child: Center(child: _featureControls(context, scale)),
                                      ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                      if (widget.loading) const SliverToBoxAdapter(child: LinearProgressIndicator(minHeight: 2)),
                      if (widget.errorMessage != null)
                        SliverToBoxAdapter(
                          child: ErrorStateWidget(message: widget.errorMessage!, onRetry: widget.onRetry),
                        ),
                      if (!widget.loading && _rows.isEmpty && widget.errorMessage == null)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: StateMessageWidget(
                            message: t.discover.noContentAvailable,
                            subtitle: widget.emptySubtitle ?? t.homeLayout.emptyHint,
                            icon: Symbols.video_library_rounded,
                            actionLabel: widget.onPersonalize == null ? null : t.homeLayout.title,
                            onAction: widget.onPersonalize,
                          ),
                        ),
                      SliverPadding(
                        padding: EdgeInsets.symmetric(horizontal: inset),
                        sliver: SliverList.builder(
                          itemCount: _rows.length,
                          findChildIndexCallback: (key) {
                            if (key is! ValueKey<String>) return null;
                            final index = _rowIds.indexOf(key.value);
                            return index < 0 ? null : index;
                          },
                          itemBuilder: (context, index) {
                            final row = _rows[index];
                            final underSpotlight = hasPreview && index == 0;
                            if (row.id == _readyRequestsId) {
                              return ConstrainedBox(
                                key: ValueKey(_rowIds[index]),
                                constraints: BoxConstraints(
                                  minHeight: underSpotlight
                                      ? firstShelfHeight
                                      : singleShelf
                                      ? shelfViewport
                                      : 0,
                                ),
                                child: Align(alignment: Alignment.topCenter, child: _readyRequestsRow(index)),
                              );
                            }
                            final studio = row.id == homeStudiosId;
                            final continuing = row.isContinueWatchingHub || row.id == homeContinueWatchingId;
                            final wide = _wideProgress(row);
                            return ConstrainedBox(
                              key: ValueKey(_rowIds[index]),
                              constraints: underSpotlight
                                  ? BoxConstraints.tightFor(height: firstShelfHeight)
                                  : singleShelf && !studio
                                  ? BoxConstraints.tightFor(height: shelfViewport)
                                  : const BoxConstraints(),
                              child: Padding(
                                padding: EdgeInsets.only(
                                  top: (_browsing ? 2 : 8) * scale,
                                  bottom: (_browsing ? 2 : 6) * scale,
                                ),
                                child: HubSection(
                                  key: _hubKeys[_rowIds[index]],
                                  hub: row,
                                  focusMemory: widget.focusMemory,
                                  icon: hubIconFor(row),
                                  showHeaderIcon: false,
                                  compactHomeHeader: true,
                                  inset: true,
                                  cinemaArtwork: !studio,
                                  homeOptions: layout?.optionsFor(row),
                                  forceWideCards: studio || wide,
                                  spotlightShelf: underSpotlight,
                                  streamingHome: true,
                                  posterDetailsOverride: widget.previewPosterDetails,
                                  maxPosterHeight: math.min(
                                    math.max(340 * scale, viewport.maxHeight * .47),
                                    math.max(
                                      90,
                                      (singleShelf && !studio
                                              ? viewport.maxHeight - standardDescriptionHeight
                                              : shelfHeight) -
                                          (_browsing ? 84 : 120) * scale +
                                          (compactCue && !studio && !wide ? viewport.maxHeight * .013 : 0) -
                                          math.max(0, textScaler.scale(26) - 26) * 1.3,
                                    ),
                                  ),
                                  focusScrollAlignment: _browsing ? 0 : 0.12,
                                  episodePosterModeOverride: wide
                                      ? EpisodePosterMode.episodeThumbnail
                                      : EpisodePosterMode.seriesPoster,
                                  cardBuilder: !studio
                                      ? null
                                      : (item, width, height) => StudioCard(
                                          item: item,
                                          width: width,
                                          height: height,
                                          client: widget.resolveClient(item),
                                          imagePath: item.thumbPath,
                                          preferServerArt: layout?.optionsFor(row).style == HomeCardStyle.posters,
                                          onTap: () => widget.onStudioTap?.call(item),
                                        ),
                                  onItemTap: studio
                                      ? widget.onStudioTap
                                      : continuing
                                      ? _resumeCopy
                                      : null,
                                  onItemLongPress: row.id == homeUpcomingEpisodesId
                                      ? widget.onUpcomingLongPress
                                      : studio
                                      ? (_) {}
                                      : null,
                                  showServerName: widget.showServerName,
                                  onRefresh: widget.onRefresh,
                                  isInContinueWatching: continuing || row.id == homeNextUpId,
                                  usesContinueWatchingAction: row.usesContinueWatchingAction,
                                  onRemoveFromContinueWatching: widget.onRemoveFromContinueWatching,
                                  loadMoreItems: _loadMore(row),
                                  previewOnHover: true,
                                  onFocusedItemChanged: (item) {
                                    final rowId = _rowIds[index];
                                    _warmNeighbors(index, item, artworkSize);
                                    if (_lastRow != rowId) setState(() => _lastRow = rowId);
                                    _browsePreview.select(
                                      item.id == 'studio-directory'
                                          ? item.copyWith(summary: t.studios.description)
                                          : item,
                                      rowTitle: row.title,
                                      usesContinueWatchingAction: row.usesContinueWatchingAction,
                                    );
                                    widget.onFocusedItem?.call(item);
                                  },
                                  onVerticalNavigation: (up) {
                                    if (up && index == 0) {
                                      _top();
                                    } else {
                                      _focusRow(index + (up ? -1 : 1));
                                    }
                                    return true;
                                  },
                                  onNavigateUp: index == 0 ? _top : null,
                                  onNavigateToSidebar: _sidebar,
                                  onBack: _sidebar,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      if (!PlatformDetector.isDesktopOS())
                        SliverToBoxAdapter(child: SizedBox(height: viewport.maxHeight * 0.35)),
                    ],
                  ),
                ),
              ),
              if (showShelfCue)
                SizedBox(
                  height: cueHeight,
                  child: nextRow == null
                      ? null
                      : MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => _focusRow(nextIndex),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: inset),
                              child: Row(
                                key: const ValueKey('home_next_shelf_cue'),
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    size: cueFontSize * 1.4,
                                    color: Theme.of(context).colorScheme.primary,
                                  ),
                                  const SizedBox(width: 6),
                                  Opacity(opacity: .6, child: LurokaMark(size: cueFontSize * 1.15)),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      nextRow.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: cueFontSize,
                                        fontWeight: FontWeight.w600,
                                        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .8),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                ),
              if (bottomMargin > 0) SizedBox(height: bottomMargin),
            ],
          );
          if (!desktopToolbar) return content;
          return Stack(
            fit: StackFit.expand,
            children: [
              content,
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 52 * scale,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: inset),
                  child: ExcludeFocusTraversal(child: widget.toolbar),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _browseDescription(
    BuildContext context,
    double width,
    double height,
    Size artworkSize,
    double inset,
    bool hideSpoilers,
  ) {
    final theme = Theme.of(context);
    final scale = (width / 1280).clamp(0.75, 2.0);
    final artworkWidth = artworkSize.width;
    final artworkHeight = artworkSize.height;
    final synopsisLines = height >= 260 * MediaQuery.textScalerOf(context).scale(scale) ? 4 : 3;
    return ValueListenableBuilder<HomePreview?>(
      valueListenable: _browsePreview,
      builder: (context, preview, _) {
        if (preview == null) return const SizedBox.expand();
        if (preview.item.raw?['customStudio'] case final String key when key != 'studio-directory') {
          return _studioBrowsePreview(context, preview, key, width, height, inset, scale);
        }
        final item = preview.item;
        final artwork = preview.artwork;
        final hidden = hideSpoilers && item.shouldHideSpoiler;
        final title = item.isEpisode
            ? item.grandparentTitle ?? (hidden ? t.dashboard.episodeFallback : item.displayTitle)
            : item.displayTitle;
        final episodeTitle = item.isEpisode && !hidden ? tvPreviewEpisodeTitle(item, title) : null;
        final show = item.raw?['upcomingShow'];
        final airDate = show is MediaItem ? DateTime.tryParse(item.originallyAvailableAt ?? '') : null;
        final summary = (show is MediaItem && show.summary?.trim().isNotEmpty == true ? show.summary : item.summary)
            ?.trim();
        final logo = item.isMovie && !hidden ? item.clearLogoPath?.trim() : null;
        final synopsis = hidden
            ? t.dashboard.spoilerHidden
            : summary?.isNotEmpty == true
            ? summary
            : preview.usesContinueWatchingAction
            ? null
            : t.dashboard.synopsisUnavailable;
        final duration = item.durationMs;
        final offset = item.viewOffsetMs ?? 0;
        final remainingMs = duration != null && duration > 0 && offset >= 0 && offset < duration
            ? duration - offset
            : null;
        final finishTime = preview.usesContinueWatchingAction && remainingMs != null
            ? t.videoControls.endsAt(
                time: MaterialLocalizations.of(context).formatTimeOfDay(
                  TimeOfDay.fromDateTime(DateTime.now().add(Duration(milliseconds: remainingMs))),
                  alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
                ),
              )
            : null;
        final batchSize = upcomingEpisodeBatch(item).length;
        final episodeRange = batchSize > 1 ? formatUpcomingEpisodeLabel(item) : null;
        final episodeCount = batchSize > 1 ? t.explore.episodeCount(n: batchSize) : null;
        final metadata = [
          if (item.isEpisode)
            episodeRange ?? t.dashboard.episodeLabel(season: item.parentIndex ?? '–', episode: item.index ?? '–'),
          if (episodeCount != episodeRange) ?episodeCount,
          if (item.year != null) '${item.year}',
          if (item.contentRating?.isNotEmpty == true) formatContentRating(item.contentRating!),
          if ((item.durationMs ?? 0) > 0 && item.kind != MediaKind.show) formatDurationTextual(item.durationMs!),
          ?finishTime,
        ].join('  ·  ');
        final titleText = ScrollingTitle(
          key: ValueKey(item.globalKey),
          scrollKey: const ValueKey('home_browse_title_scroll'),
          enabled: _homeFocused && _previewActive && _appActive,
          repeat: true,
          title: Text(
            title,
            key: const ValueKey('home_browse_title'),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontSize: 32 * scale,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.6,
            ),
          ),
        );
        return Stack(
          fit: StackFit.expand,
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: artworkHeight,
              child: ExcludeSemantics(
                child: IgnorePointer(
                  child: _CinematicBackdrop(
                    item: artwork,
                    client: widget.resolveClient(artwork),
                    size: Size(artworkWidth, artworkHeight),
                    base: theme.scaffoldBackgroundColor,
                    hideSpoilers: hideSpoilers,
                    browseScene: true,
                    onBrowseArtworkUnavailable: _browsePreview.loadBackdropAlternatives,
                  ),
                ),
              ),
            ),
            Positioned(
              left: inset,
              top: (PlatformDetector.isDesktopOS() && widget.showToolbar ? 60 : 12) * scale,
              bottom: 10 * scale,
              width: width * 0.65,
              child: Align(
                alignment: Alignment.centerLeft,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: width * 0.65,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (logo == null || logo.isEmpty)
                          titleText
                        else
                          Semantics(
                            label: title,
                            excludeSemantics: true,
                            child: ClearLogoImage(
                              client: widget.resolveClient(item),
                              logoPath: logo,
                              width: 350 * scale,
                              height: 64 * scale,
                              fallbackWidth: width * .65,
                              logoToneTarget: theme.colorScheme.onSurface,
                              showFallbackWhileLoading: true,
                              fallbackBuilder: (_) => Align(alignment: Alignment.centerLeft, child: titleText),
                            ),
                          ),
                        if (episodeTitle != null) ...[
                          SizedBox(height: 4 * scale),
                          Text(
                            episodeTitle,
                            key: const ValueKey('home_browse_episode_title'),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontSize: 16 * scale,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                        if (metadata.isNotEmpty || _homePreviewRatings(item).isNotEmpty) ...[
                          SizedBox(height: 6 * scale),
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 12 * scale,
                            runSpacing: 4 * scale,
                            children: [
                              if (airDate != null)
                                Text(
                                  formatUpcomingDate(context, airDate),
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontSize: 16 * scale,
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              if (metadata.isNotEmpty)
                                Text(
                                  metadata,
                                  key: const ValueKey('home_browse_metadata'),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontSize: 16 * scale,
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              if (_homePreviewRatings(item).isNotEmpty)
                                InlineRatingBadges(
                                  key: const ValueKey('home_browse_ratings'),
                                  ratings: _homePreviewRatings(item),
                                  textStyle: theme.textTheme.bodyMedium?.copyWith(fontSize: 16 * scale),
                                ),
                            ],
                          ),
                        ],
                        if (item.genres?.isNotEmpty == true || item.directors?.isNotEmpty == true) ...[
                          SizedBox(height: 7 * scale),
                          Wrap(
                            spacing: 16 * scale,
                            runSpacing: 4 * scale,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              if (item.genres?.isNotEmpty == true)
                                Text(
                                  item.genres!.where((g) => g.trim().isNotEmpty).take(2).join('   ·   '),
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    fontSize: 15 * scale,
                                    fontWeight: FontWeight.w600,
                                  ),
                                )
                              else
                                for (final genre
                                    in (item.genres ?? const <String>[]).where((g) => g.trim().isNotEmpty).take(2))
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 8 * scale, vertical: 3 * scale),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: theme.colorScheme.outline.withValues(alpha: .6)),
                                      borderRadius: BorderRadius.circular(6 * scale),
                                    ),
                                    child: Text(
                                      genre,
                                      style: theme.textTheme.labelSmall?.copyWith(fontSize: 13 * scale),
                                    ),
                                  ),
                              if (item.directors?.any((name) => name.trim().isNotEmpty) == true)
                                Text(
                                  '${t.discover.director}: ${item.directors!.where((name) => name.trim().isNotEmpty).take(2).join(', ')}',
                                  key: const ValueKey('home_browse_director'),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.labelSmall?.copyWith(fontSize: 13 * scale),
                                ),
                            ],
                          ),
                        ],
                        if (synopsis != null) ...[
                          SizedBox(height: 10 * scale),
                          SizedBox(
                            width: width * .46,
                            child: ScrollingTitle(
                              key: ValueKey((item.globalKey, preview.rowTitle)),
                              vertical: true,
                              enabled: _homeFocused && _previewActive && _appActive && !hidden,
                              scrollKey: const ValueKey('home_browse_synopsis_scroll'),
                              title: Text(
                                synopsis,
                                key: const ValueKey('home_browse_summary'),
                                maxLines: synopsisLines,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodyLarge?.copyWith(fontSize: 18 * scale, height: 1.4),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _studioBrowsePreview(
    BuildContext context,
    HomePreview preview,
    String key,
    double width,
    double height,
    double inset,
    double scale,
  ) {
    final theme = Theme.of(context);
    final base = theme.scaffoldBackgroundColor;
    final brand = studioBrandForKey(key);
    final tint = brand == null ? theme.colorScheme.primary : Color(brand.tint);
    final posters = preview.studioTitles.take(3).toList();
    const fan = [0.0, -1.0, 1.0];
    final posterHeight = math.min(height * .94, width * .25);
    final posterWidth = posterHeight * 2 / 3;
    final stackWidth = posterWidth * 2.64;
    final stackHeight = posterHeight * 1.06;
    final fade = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : DevicePerformance.reducedDuration(const Duration(milliseconds: 200));
    final leadPoster = posters.firstOrNull;
    final sampleProvider = leadPoster == null
        ? null
        : OptimizedMediaImage.poster(
            client: widget.resolveClient(leadPoster),
            imagePath: leadPoster.thumbPath,
          ).resolveNetworkImage(context, posterWidth, posterHeight).$2;
    final title = Text(
      preview.item.displayTitle,
      key: const ValueKey('home_browse_title'),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: theme.textTheme.headlineMedium?.copyWith(fontSize: 32 * scale, fontWeight: FontWeight.w700),
    );
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: ArtworkSampler(
              provider: sampleProvider,
              sampleColors: true,
              builder: (_, _, sample) => CustomPaint(
                key: const ValueKey('home_studio_ambient_wash'),
                painter: _StudioAmbientWash(base, tint, sample),
              ),
            ),
          ),
        ),
        if (posters.isNotEmpty)
          Positioned(
            right: width * .08,
            top: 0,
            bottom: 0,
            width: width * .54,
            child: ExcludeSemantics(
              child: IgnorePointer(
                child: Center(
                  child: TweenAnimationBuilder<double>(
                    key: ValueKey((key, posters.map((item) => (item.globalKey, item.thumbPath)).join('|'))),
                    tween: Tween(begin: fade == Duration.zero ? 1 : 0, end: 1),
                    duration: fade,
                    curve: Curves.easeOut,
                    builder: (_, opacity, child) => Opacity(opacity: opacity, child: child),
                    child: SizedBox(
                      key: const ValueKey('home_studio_poster_stack'),
                      width: stackWidth,
                      height: stackHeight,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          // Paint the upright cover last so the two outer covers stay behind it.
                          for (final (index, item) in posters.indexed.toList().reversed)
                            Positioned(
                              left: (stackWidth - posterWidth) / 2 + posterWidth * .70 * fan[index],
                              top: stackHeight * (index == 0 ? .005 : .045),
                              width: posterWidth,
                              height: posterHeight,
                              child: Transform.rotate(
                                angle: .12 * fan[index],
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(9),
                                    boxShadow: const [
                                      BoxShadow(color: Colors.black45, blurRadius: 12, offset: Offset(0, 4)),
                                    ],
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(9),
                                    child: OptimizedMediaImage.poster(
                                      client: widget.resolveClient(item),
                                      imagePath: item.thumbPath,
                                      width: posterWidth,
                                      height: posterHeight,
                                      placeholder: (_, _) => const SizedBox.expand(),
                                      errorWidget: (_, _, _) => const SizedBox.expand(),
                                      fadeInDuration: fade,
                                    ),
                                  ),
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
        Positioned(
          left: inset,
          top: 0,
          bottom: 0,
          width: width * .47,
          child: Align(
            alignment: Alignment.centerLeft,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: width * .47,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (brand?.key == 'disney-plus')
                      Image.asset(
                        'assets/disney-plus.png',
                        width: width * .17,
                        height: height * .44,
                        color: theme.colorScheme.onSurface,
                        alignment: Alignment.centerLeft,
                        semanticLabel: preview.item.displayTitle,
                      )
                    else if (brand?.logoUrl ?? preview.item.thumbPath case final logo?)
                      Semantics(
                        label: preview.item.displayTitle,
                        excludeSemantics: true,
                        child: ColorFiltered(
                          colorFilter: ColorFilter.mode(theme.colorScheme.onSurface, BlendMode.srcIn),
                          child: ClearLogoImage(
                            client: widget.resolveClient(preview.item),
                            logoPath: logo,
                            width: width * .19,
                            fallbackWidth: width * .38,
                            height: height * .42,
                            fadeInDuration: Duration.zero,
                            showFallbackWhileLoading: true,
                            fallbackBuilder: (_) => Align(alignment: Alignment.centerLeft, child: title),
                          ),
                        ),
                      )
                    else
                      title,
                    SizedBox(height: 12 * scale),
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8 * scale, vertical: 4 * scale),
                          decoration: BoxDecoration(
                            border: Border.all(color: theme.colorScheme.onSurface.withValues(alpha: .35)),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(t.common.ok, style: theme.textTheme.labelMedium?.copyWith(fontSize: 13 * scale)),
                        ),
                        SizedBox(width: 8 * scale),
                        Flexible(
                          child: Text(
                            t.studios.exploreStudio(name: preview.item.displayTitle),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium?.copyWith(fontSize: 15 * scale),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _spotlightRail(
    BuildContext context,
    HomePreview preview,
    double scale,
    bool hideSpoilers, {
    required bool expand,
  }) {
    final features = _features;
    final count = math.min(4, features.length);
    final index = _featureIndex.clamp(0, features.length - 1);
    // Keep a look-ahead card until the last title.
    final first = (index - 2).clamp(0, features.length - count);
    final motion = _spotlightMotion(context, expand ? 350 : 300, 540);
    final colors = Theme.of(context).colorScheme;
    final position = '${index + 1} / ${features.length}';
    final glow = !DevicePerformance.isReduced && SettingsService.instance.read(SettingsService.focusGlow);
    final tint = _spotlightTint?.$1 == preview.item.globalKey ? _spotlightTint!.$2 : colors.primary;
    final light = Theme.of(context).brightness == Brightness.light;
    final base = light ? Colors.white : const Color(0xff080e18);
    final gap = (expand ? 16 : 12) * scale;
    return Column(
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, bounds) {
              final pad = 7 * scale;
              final available = bounds.maxWidth - 2 * pad - gap * (count - 1);
              final height = math.max(1.0, bounds.maxHeight - 2 * pad);
              final narrow = expand ? available * .125 : math.min(available / (count + .3), height * 16 / 9 / 1.3);
              final wide = expand ? available - narrow * (count - 1) : narrow * 1.3;
              if (expand) _warmSpotlight(Size(wide, height));
              final offset = math.max(0.0, available - wide - narrow * (count - 1));
              double start(int i) => pad + (i - first) * (narrow + gap) + (i > index ? wide - narrow : 0);
              Widget tile(int i) {
                final selected = i == index;
                final item = features[i].$1;
                final art = selected && preview.artwork.globalKey == item.globalKey ? preview.artwork : item;
                final portrait = expand && !selected;
                final poster = art.isEpisode ? art.grandparentThumbPath ?? art.parentThumbPath : art.thumbPath;
                final paths = art.isEpisode
                    ? <String>[
                        if (portrait) ?poster,
                        ...?art.grandparentBackdropPaths,
                        ?art.grandparentArtPath,
                        ?art.grandparentThumbPath,
                        ?art.parentThumbPath,
                      ]
                    : <String>[
                        if (portrait) ?poster,
                        ...art.heroArtCandidates(containerAspectRatio: 16 / 9),
                        ?art.artPath,
                        ?art.thumbPath,
                      ];
                final title = item.isEpisode ? item.grandparentTitle ?? t.dashboard.episodeFallback : item.displayTitle;
                final width = selected ? wide : narrow;
                final cardHeight = expand ? height * (selected ? 1 : .90) : width * 9 / 16;
                final margin = (height - cardHeight) / 2;
                return AnimatedPositionedDirectional(
                  key: ValueKey('spotlight-card-$i'),
                  duration: motion,
                  curve: _automaticChange ? Curves.easeInOutCubic : Curves.easeOutCubic,
                  start: start(i),
                  top: pad + margin,
                  bottom: pad + margin,
                  width: width,
                  child: ExcludeSemantics(
                    excluding: i < first || i >= first + count,
                    child: GestureDetector(
                      onTap: () => selected ? widget.onDetails(preview.item) : _changeFeature(i - index),
                      child: AnimatedContainer(
                        duration: motion,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: colors.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular((expand ? 12 : 7) * scale),
                          border: selected
                              ? Border.all(
                                  color: _rail.hasFocus ? colors.primary : colors.onSurface.withValues(alpha: .6),
                                  width: (expand ? 2 : 2.5) * scale,
                                  strokeAlign: BorderSide.strokeAlignOutside,
                                )
                              : null,
                          boxShadow: selected && glow
                              ? [BoxShadow(color: tint.withValues(alpha: .48), blurRadius: 16 * scale)]
                              : null,
                        ),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CyclingMediaBackdrop(
                              key: ValueKey((art.globalKey, hideSpoilers)),
                              mediaKey: art.globalKey,
                              imagePaths: paths,
                              client: widget.resolveClient(art),
                              active: false,
                              width: expand ? width : wide,
                              height: expand ? cardHeight : wide * 9 / 16,
                              fallbackColor: colors.surfaceContainerHigh,
                              imageType: selected && expand ? ImageType.featureArt : ImageType.art,
                              avoidBlankBand: !portrait && !DevicePerformance.isReduced,
                              onArtworkSample: !glow
                                  ? null
                                  : (sample) {
                                      if (sample == null ||
                                          !selected ||
                                          _preview.value?.item.globalKey != item.globalKey) {
                                        return;
                                      }
                                      final next = (item.globalKey, sample.tint);
                                      if (_spotlightTint != next) setState(() => _spotlightTint = next);
                                    },
                              fadeDuration: _spotlightMotion(context, 300, 510),
                              alignment: selected && expand ? Alignment.centerRight : const Alignment(0, -.32),
                            ),
                            if (expand && selected)
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: AlignmentDirectional.centerStart,
                                    end: AlignmentDirectional.centerEnd,
                                    colors: [base, base.withValues(alpha: .82), base.withValues(alpha: .04)],
                                    stops: const [0, .29, .86],
                                  ),
                                ),
                              )
                            else if ((portrait && (poster == null || poster.isEmpty)) || (!expand && paths.isEmpty))
                              DecoratedBox(
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [Colors.transparent, Colors.black87],
                                    stops: [.45, 1],
                                  ),
                                ),
                                child: Align(
                                  alignment: AlignmentDirectional.bottomStart,
                                  child: Padding(
                                    padding: EdgeInsets.all(9 * scale),
                                    child: Text(
                                      title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15 * scale,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }

              return Stack(
                fit: StackFit.expand,
                children: [
                  FocusableWrapper(
                    focusNode: _rail,
                    disableScale: true,
                    delegateFocusBorder: true,
                    autoScroll: false,
                    onFocusChange: (_) => setState(() {}),
                    onSelect: () => widget.onDetails(preview.item),
                    onNavigateLeft: () => _changeFeature(-1),
                    onNavigateRight: () => _changeFeature(1),
                    onNavigateUp: widget.onToolbar,
                    onNavigateDown: _details.requestFocus,
                    onBack: _sidebar,
                    child: Padding(
                      padding: EdgeInsetsDirectional.only(start: offset),
                      child: Semantics(
                        label:
                            '${preview.item.isEpisode ? preview.item.grandparentTitle ?? t.dashboard.episodeFallback : preview.item.displayTitle}, $position',
                        child: Stack(
                          key: ValueKey(expand ? 'spotlight-expand' : 'spotlight-flow'),
                          children: [
                            for (int i = math.max(0, first - 1); i < math.min(features.length, first + count + 1); i++)
                              tile(i),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (expand)
                    PositionedDirectional(
                      start: start(index) + gap,
                      width: wide - gap * 2,
                      top: pad + 6 * scale,
                      bottom: pad + 6 * scale,
                      child: _previewDetails(context, preview, height, wide - gap * 2, hideSpoilers, expanded: true),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _featureControls(BuildContext context, double scale) {
    final colors = Theme.of(context).colorScheme;
    final living = _living;
    return SizedBox(
      height: 40 * scale,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FocusableButton(
              focusNode: _previousFeature,
              autoScroll: false,
              onPressed: () => _changeFeature(-1),
              onNavigateLeft: _details.requestFocus,
              onNavigateRight: _nextFeature.requestFocus,
              onNavigateUp: widget.onToolbar,
              onNavigateDown: _returnToShelf,
              onBack: _sidebar,
              child: IconButton(
                tooltip: t.dashboard.previousFeature,
                onPressed: () => _changeFeature(-1),
                icon: const Icon(Icons.chevron_left_rounded),
              ),
            ),
            Semantics(
              label: '${_featureIndex + 1} / ${_features.length}',
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var i = 0; i < _features.length; i++)
                    AnimatedContainer(
                      key: ValueKey('spotlight-indicator-$i'),
                      duration: MediaQuery.disableAnimationsOf(context) || MediaQuery.accessibleNavigationOf(context)
                          ? Duration.zero
                          : DevicePerformance.reducedDuration(const Duration(milliseconds: 220)),
                      margin: EdgeInsets.symmetric(horizontal: living ? 7 : 4),
                      width: living ? (i == _featureIndex ? 13 : 8) : (i == _featureIndex ? 48 : 22),
                      height: living ? (i == _featureIndex ? 13 : 8) : 5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: i == _featureIndex ? colors.primary : colors.onSurface.withValues(alpha: .65),
                      ),
                    ),
                ],
              ),
            ),
            FocusableButton(
              focusNode: _nextFeature,
              autoScroll: false,
              onPressed: () => _changeFeature(1),
              onNavigateLeft: _previousFeature.requestFocus,
              onNavigateRight: () {},
              onNavigateUp: widget.onToolbar,
              onNavigateDown: _returnToShelf,
              onBack: _sidebar,
              child: IconButton(
                tooltip: t.dashboard.nextFeature,
                onPressed: () => _changeFeature(1),
                icon: const Icon(Icons.chevron_right_rounded),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _previewDetails(
    BuildContext context,
    HomePreview preview,
    double height,
    double width,
    bool hideSpoilers, {
    bool expanded = false,
  }) {
    final item = preview.item;
    final colors = Theme.of(context).colorScheme;
    final tv = PlatformDetector.isTV();
    final living = tv && _living;
    final compact = height < 290;
    final minimal = height < (expanded ? 115 : 170);
    final uiScale = tv ? (width / (expanded ? 640 : 1184)).clamp(0.75, 2.0) : 1.0;
    final infoWidth = tv
        ? width *
              (expanded
                  ? .63
                  : living
                  ? .72
                  : .48)
        : width >= 800
        ? math.min(width * 0.62, 760.0)
        : width;
    final hidden = hideSpoilers && item.shouldHideSpoiler;
    final title = item.isEpisode
        ? item.grandparentTitle?.trim().isNotEmpty == true
              ? item.grandparentTitle!
              : hidden
              ? t.dashboard.episodeFallback
              : item.displayTitle
        : item.displayTitle;
    final synopsis = hidden
        ? t.dashboard.spoilerHidden
        : item.summary?.trim().isNotEmpty == true
        ? item.summary!
        : t.dashboard.synopsisUnavailable;
    final playable =
        !tv &&
        const {MediaKind.movie, MediaKind.episode, MediaKind.clip, MediaKind.show}.contains(item.kind) &&
        (item.kind != MediaKind.show ||
            (item.serverId != null &&
                item.raw?['customStudio'] == null &&
                (_browsing ||
                    widget.spotlightSource == HomeSpotlightSource.trending ||
                    preview.usesContinueWatchingAction)));
    final episode = item.isEpisode
        ? t.dashboard.episodeLabel(season: item.parentIndex ?? '–', episode: item.index ?? '–')
        : null;
    final episodeTitle = hidden || episode == null
        ? null
        : tv
        ? tvPreviewEpisodeTitle(item, title)
        : item.title?.isNotEmpty == true && item.title != item.grandparentTitle
        ? item.title
        : null;
    final metadata = [
      if (item.year != null) '${item.year}',
      if (item.contentRating?.isNotEmpty == true) formatContentRating(item.contentRating!),
      if (item.durationMs != null && item.durationMs! > 0 && item.kind != MediaKind.show)
        formatDurationTextual(item.durationMs!),
      if (item.genres?.isNotEmpty == true) item.genres!.take(2).join(' / '),
      if (!tv) ...buildMediaQualityLabels(item),
    ].join('  ·  ');
    final remaining = item.durationMs != null && item.hasActiveProgress
        ? math.max(1, ((item.durationMs! - item.viewOffsetMs! + 59999) ~/ 60000))
        : null;
    final finishTime = preview.usesContinueWatchingAction && remaining != null
        ? t.videoControls.endsAt(
            time: MaterialLocalizations.of(context).formatTimeOfDay(
              TimeOfDay.fromDateTime(DateTime.now().add(Duration(minutes: remaining))),
              alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
            ),
          )
        : null;
    void activate() {
      if (item.raw?['customStudio'] != null) {
        widget.onStudioTap?.call(item);
      } else if (!playable) {
        widget.onDetails(item);
      } else if (preview.usesContinueWatchingAction) {
        _resumeCopy(item);
      } else {
        widget.onPlay(item);
      }
    }

    final primaryLabel = !playable
        ? t.mediaMenu.viewDetails
        : (item.hasActiveProgress ||
              (preview.usesContinueWatchingAction && (item.viewOffsetMs ?? 0) > 0 && item.durationMs == null))
        ? t.common.resume
        : t.common.play;
    final smallActions = infoWidth < 420;
    final details = Align(
      alignment: living
          ? Alignment.bottomCenter
          : tv
          ? Alignment.centerLeft
          : Alignment.bottomLeft,
      child: SizedBox(
        width: infoWidth,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: living
              ? Alignment.bottomCenter
              : tv
              ? Alignment.centerLeft
              : Alignment.bottomLeft,
          child: SizedBox(
            width: infoWidth,
            child: Column(
              key: const ValueKey('home_live_details'),
              crossAxisAlignment: living ? CrossAxisAlignment.center : CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!minimal &&
                    !expanded &&
                    (!tv ||
                        (!living &&
                            (preview.rowTitle == t.homeLayout.spotlightInspired ||
                                preview.rowTitle == t.lurokaDiscovery.weeklyLibrary ||
                                preview.rowTitle == t.lurokaDiscovery.popularLibrary)))) ...[
                  Text(
                    tv && widget.spotlightSource == HomeSpotlightSource.trending && widget.trendingItems.isEmpty
                        ? t.dashboard.featured
                        : preview.rowTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: colors.onSurface.withValues(alpha: 0.7),
                      fontSize: tv ? 13 * uiScale : 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.6,
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                ClearLogoImage(
                  fadeInDuration: tv ? _spotlightMotion(context, 200, 320) : const Duration(milliseconds: 300),
                  client: widget.resolveClient(item),
                  logoPath: item.clearLogoPath,
                  width: math.min(
                    infoWidth,
                    tv
                        ? 440 * uiScale
                        : compact
                        ? 320.0
                        : 410.0,
                  ),
                  fallbackWidth: infoWidth,
                  height: tv
                      ? math.max(
                          MediaQuery.textScalerOf(context).scale(34 * uiScale) * 2.4 + 4,
                          (!expanded && item.clearLogoPath?.isNotEmpty == true ? 130 : 76) * uiScale,
                        )
                      : minimal
                      ? 32
                      : compact
                      ? 52
                      : 76,
                  alignment: living ? Alignment.center : Alignment.centerLeft,
                  showFallbackWhileLoading: tv,
                  logoToneTarget: colors.onSurface,
                  fallbackBuilder: (context) {
                    final heading = Text(
                      title,
                      key: const ValueKey('home_preview_title'),
                      textAlign: living ? TextAlign.center : TextAlign.start,
                      maxLines: !tv && compact ? 1 : 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: colors.onSurface,
                        fontSize: tv
                            ? 34 * uiScale
                            : minimal
                            ? 24
                            : compact
                            ? 32
                            : 42,
                        fontWeight: tv ? FontWeight.w700 : FontWeight.w800,
                        height: tv ? 1.2 : 1.05,
                        letterSpacing: -0.8,
                      ),
                    );
                    return tv
                        ? Align(
                            alignment: living ? Alignment.bottomCenter : Alignment.bottomLeft,
                            child: ScrollingTitle(
                              key: ValueKey(item.globalKey),
                              enabled: _homeFocused && _previewActive && _appActive,
                              repeat: true,
                              title: heading,
                            ),
                          )
                        : heading;
                  },
                ),
                if (episode != null && !minimal) ...[
                  const SizedBox(height: 6),
                  Text(
                    [episode, ?episodeTitle].join(' — '),
                    key: const ValueKey('home_preview_episode'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: colors.onSurface,
                      fontSize: tv ? 19 * uiScale : 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Wrap(
                  alignment: living ? WrapAlignment.center : WrapAlignment.start,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 10 * uiScale,
                  runSpacing: 4,
                  children: [
                    Text(
                      [
                        if (minimal && episode != null) episode,
                        metadata,
                        if (remaining != null)
                          remaining < 60
                              ? t.dashboard.timeLeft(minutes: remaining)
                              : t.dashboard.timeLeftHours(hours: remaining ~/ 60, minutes: remaining % 60),
                        if (!tv) ?finishTime,
                      ].where((value) => value.isNotEmpty).join('  ·  '),
                      key: const ValueKey('home_preview_metadata'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: colors.onSurface.withValues(alpha: 0.78),
                        fontSize: tv ? 18 * uiScale : 12,
                      ),
                    ),
                    if (tv && !living && _homePreviewRatings(item).isNotEmpty)
                      InlineRatingBadges(
                        ratings: _homePreviewRatings(item),
                        textStyle: TextStyle(fontSize: 18 * uiScale, color: colors.onSurface),
                      ),
                  ],
                ),
                if (!minimal && !living) ...[
                  const SizedBox(height: 10),
                  if (!tv && mediaRatingsFor(item).isNotEmpty) ...[
                    InlineRatingBadges(
                      ratings: mediaRatingsFor(item),
                      textStyle: TextStyle(fontSize: 12, color: colors.onSurface),
                    ),
                    const SizedBox(height: 10),
                  ],
                  if (!tv && item.directors?.any((name) => name.trim().isNotEmpty) == true) ...[
                    Text(
                      '${t.discover.director}: ${item.directors!.where((name) => name.trim().isNotEmpty).take(2).join(', ')}',
                      key: const ValueKey('home_preview_director'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: colors.onSurface.withValues(alpha: 0.78),
                        fontSize: tv ? 16 * uiScale : 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  if (tv)
                    TvSynopsis(
                      synopsis,
                      key: ValueKey(item.globalKey),
                      enabled: _previewActive && _appActive,
                      textKey: const ValueKey('home_preview_summary'),
                      maxLines: expanded ? 2 : 3,
                      style: TextStyle(
                        color: colors.onSurface.withValues(alpha: .85),
                        fontSize: 20 * uiScale,
                        height: 1.35,
                      ),
                    )
                  else
                    _WordBoundedSynopsis(
                      synopsis,
                      textKey: const ValueKey('home_preview_summary'),
                      maxLines: compact ? 3 : 5,
                      style: TextStyle(color: colors.onSurface.withValues(alpha: 0.85), fontSize: 14, height: 1.35),
                    ),
                ],
                SizedBox(height: tv && !living ? 22 : 14),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FocusableButton(
                        focusNode: tv ? _details : _play,
                        borderRadius: tv ? 48 : 8,
                        onPressed: activate,
                        autoScroll: false,
                        onNavigateUp: tv && _useRail ? _rail.requestFocus : widget.onToolbar,
                        onNavigateDown: _returnToShelf,
                        onNavigateLeft: tv && _useRail ? _rail.requestFocus : _sidebar,
                        onNavigateRight: playable
                            ? _details.requestFocus
                            : tv && _useRail
                            ? _rail.requestFocus
                            : tv && _features.length > 1
                            ? _previousFeature.requestFocus
                            : _returnToShelf,
                        onBack: _sidebar,
                        child: tv
                            ? IconButton.filled(
                                tooltip: t.mediaMenu.viewDetails,
                                onPressed: activate,
                                iconSize: 28 * uiScale,
                                style: IconButton.styleFrom(
                                  backgroundColor: colors.onSurface,
                                  foregroundColor: colors.surface,
                                  padding: EdgeInsets.all(10 * uiScale),
                                ),
                                icon: const AppIcon(Symbols.info_rounded),
                              )
                            : FilledButton.icon(
                                onPressed: activate,
                                style: FilledButton.styleFrom(
                                  tapTargetSize: tv ? MaterialTapTargetSize.shrinkWrap : null,
                                  backgroundColor: colors.onSurface,
                                  foregroundColor: colors.surface,
                                  textStyle: TextStyle(
                                    fontFamily: Theme.of(context).textTheme.labelLarge?.fontFamily,
                                    fontSize: 16 * uiScale,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  padding: EdgeInsets.symmetric(horizontal: smallActions ? 16 : 24, vertical: 12),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(living ? 32 : 8)),
                                ),
                                icon: AppIcon(
                                  playable ? Symbols.play_arrow_rounded : Symbols.info_rounded,
                                  fill: 1,
                                  size: 20,
                                ),
                                label: Text(primaryLabel),
                              ),
                      ),
                      if (playable) ...[
                        const SizedBox(width: 12),
                        FocusableButton(
                          focusNode: _details,
                          unfocusedOpacity: tv ? .92 : .6,
                          borderRadius: living ? 32 : 8,
                          onPressed: () => widget.onDetails(item),
                          autoScroll: false,
                          onNavigateUp: tv && _useRail ? _rail.requestFocus : widget.onToolbar,
                          onNavigateDown: _returnToShelf,
                          onNavigateLeft: _play.requestFocus,
                          onNavigateRight: tv && _useRail
                              ? _rail.requestFocus
                              : tv && _features.length > 1
                              ? _previousFeature.requestFocus
                              : _returnToShelf,
                          onBack: _sidebar,
                          child: smallActions
                              ? IconButton.filledTonal(
                                  onPressed: () => widget.onDetails(item),
                                  tooltip: t.mediaMenu.viewDetails,
                                  icon: const AppIcon(Symbols.info_rounded),
                                )
                              : OutlinedButton.icon(
                                  onPressed: () => widget.onDetails(item),
                                  style: OutlinedButton.styleFrom(
                                    tapTargetSize: tv ? MaterialTapTargetSize.shrinkWrap : null,
                                    foregroundColor: colors.onSurface,
                                    side: tv ? BorderSide(color: colors.onSurface.withValues(alpha: .52)) : null,
                                    backgroundColor: tv ? colors.surface.withValues(alpha: .42) : null,
                                    textStyle: TextStyle(
                                      fontFamily: Theme.of(context).textTheme.labelLarge?.fontFamily,
                                      fontSize: 16 * uiScale,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(living ? 32 : 8)),
                                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                  ),
                                  icon: const AppIcon(Symbols.info_rounded, size: 18),
                                  label: Text(t.mediaMenu.viewDetails),
                                ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (!tv) return details;
    // Keep the live buttons mounted through the transition so their FocusNodes never move.
    return AnimatedBuilder(
      animation: _reveal,
      child: details,
      builder: (context, child) {
        final value = Interval(expanded ? .46 : .34, 1, curve: Curves.easeOutCubic).transform(_reveal.value);
        return Transform.translate(
          offset: Offset(0, (1 - value) * 9 * uiScale),
          child: Opacity(opacity: value, child: child),
        );
      },
    );
  }
}

class _StudioAmbientWash extends CustomPainter {
  const _StudioAmbientWash(this.base, this.brand, this.sample);

  final Color base;
  final Color brand;
  final BackdropArtworkSample? sample;

  @override
  void paint(Canvas canvas, Size size) {
    final dark = base.computeLuminance() < .35;
    void glow(Color color, double opacity, double x, double y, double radiusX, double radiusY) {
      canvas.save();
      canvas.translate(size.width * x, size.height * y);
      canvas.scale(size.width * radiusX, size.height * radiusY);
      const bounds = Rect.fromLTRB(-1, -1, 1, 1);
      final gradient = RadialGradient(
        radius: .5,
        colors: [
          color.withValues(alpha: opacity),
          color.withValues(alpha: 0),
        ],
      );
      canvas.drawRect(bounds, Paint()..shader = gradient.createShader(bounds));
      canvas.restore();
    }

    glow(brand, dark ? .32 : .15, .26, .51, .65, .56);
    if (sample case final art? when art.chroma > .08) {
      glow(Color.lerp(art.upperTint, brand, .18)!, dark ? .43 : .22, .51, .44, .36, .44);
      glow(Color.lerp(art.lowerTint, const Color(0xff3999bd), .29)!, dark ? .50 : .24, .79, .57, .36, .40);
    }
  }

  @override
  bool shouldRepaint(_StudioAmbientWash oldDelegate) =>
      base != oldDelegate.base || brand != oldDelegate.brand || sample != oldDelegate.sample;
}

class _WordBoundedSynopsis extends StatelessWidget {
  const _WordBoundedSynopsis(this.text, {this.style, required this.textKey, this.maxLines = 3});
  final String text;
  final TextStyle? style;
  final Key textKey;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, bounds) {
        final painter = TextPainter(
          text: TextSpan(text: text, style: DefaultTextStyle.of(context).style.merge(style)),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
          maxLines: maxLines,
          ellipsis: '…',
        )..layout(maxWidth: bounds.maxWidth);
        var displayed = text;
        if (painter.didExceedMaxLines) {
          final lines = painter.computeLineMetrics();
          final last = lines.last;
          final offset = painter
              .getPositionForOffset(Offset(bounds.maxWidth - 12, last.baseline))
              .offset
              .clamp(0, text.length);
          final prefix = text.substring(0, offset);
          final boundary = prefix.lastIndexOf(RegExp(r'\s'));
          if (boundary > 0) displayed = '${prefix.substring(0, boundary).trimRight()}…';
        }
        painter.dispose();
        return Text(displayed, key: textKey, maxLines: maxLines, overflow: TextOverflow.ellipsis, style: style);
      },
    );
  }
}

/// Only settled artwork fades. The shared image-paint crossfade keeps the old
/// picture until the new one decodes; focus controls never transition twice.
class _CinematicBackdrop extends StatefulWidget {
  const _CinematicBackdrop({
    super.key,
    required this.item,
    required this.client,
    required this.size,
    required this.base,
    required this.hideSpoilers,
    this.billboard = false,
    this.ambient = false,
    this.fade,
    this.living = false,
    this.animateLiving = false,
    this.zoomIn = true,
    this.browseScene = false,
    this.onBrowseArtworkUnavailable,
  });
  final MediaItem? item;
  final MediaServerClient? client;
  final Size size;
  final Color base;
  final bool hideSpoilers;
  final bool billboard;
  final bool ambient;
  final Duration? fade;
  final bool living;
  final bool animateLiving;
  final bool zoomIn;
  final bool browseScene;
  final ValueChanged<MediaItem>? onBrowseArtworkUnavailable;

  @override
  State<_CinematicBackdrop> createState() => _CinematicBackdropState();
}

class _CinematicBackdropState extends State<_CinematicBackdrop> {
  BackdropArtworkSample? _artworkSample;

  void _updateArtworkSample(BackdropArtworkSample? sample) {
    if (_artworkSample != sample) setState(() => _artworkSample = sample);
  }

  @override
  Widget build(BuildContext context) {
    final _CinematicBackdrop(:billboard, :browseScene, :size, :base, :hideSpoilers, :client, item: media) = widget;
    final tvBrowse = widget.onBrowseArtworkUnavailable != null;
    final sample = browseScene ? _artworkSample : null;
    final light = Theme.of(context).brightness == Brightness.light;
    final darkBrowse = browseScene && !light;
    final tint = sample != null
        ? Color.lerp(base, Color.lerp(light ? Colors.white : Colors.black, sample.tint, .34), darkBrowse ? .30 : .86)!
        : base;
    final textEdge = darkBrowse ? Color.lerp(base, tint, .28)! : tint;
    final shelfTint = Color.lerp(base, tint, .42)!;
    final artworkReveal = sample == null
        ? 0.0
        : math.max(
            ((sample.chroma - .08) / .25).clamp(0.0, 1.0),
            ((.42 - sample.brightness) / .34).clamp(0.0, 1.0) * .5,
          );
    final protectedEpisode = media != null && media.isEpisode;
    final paths = media == null
        ? const <String>[]
        : tvBrowse
        ? protectedEpisode
              ? media.resolvedGrandparentBackdropPaths
              : [...media.resolvedBackdropPaths, ...media.resolvedGrandparentBackdropPaths]
        : protectedEpisode
        ? <String>[
            ...?media.grandparentBackdropPaths,
            ?media.grandparentArtPath,
            ?media.grandparentThumbPath,
            ?media.parentThumbPath,
          ]
        : <String>[
            ...media.heroArtCandidates(containerAspectRatio: size.width / math.max(1, size.height)),
            ?media.artPath,
            ?media.thumbPath,
          ];
    final artwork = CyclingMediaBackdrop(
      key: ValueKey(hideSpoilers),
      imageType: billboard && !widget.ambient ? ImageType.featureArt : ImageType.art,
      mediaKey: media?.globalKey,
      imagePaths: paths,
      client: client,
      active: false,
      width: size.width,
      height: size.height,
      alignment: Alignment.topRight,
      fallbackColor: base,
      landscapeOnly: tvBrowse,
      avoidBlankBand: billboard && !DevicePerformance.isReduced,
      fadePreviousTitle: billboard,
      onArtworkUnavailable: tvBrowse && media != null ? () => widget.onBrowseArtworkUnavailable!(media) : null,
      onArtworkSample: browseScene ? _updateArtworkSample : null,
      fadeDuration: hideSpoilers && protectedEpisode
          ? Duration.zero
          : widget.fade ?? DevicePerformance.reducedDuration(Duration(milliseconds: tvBrowse ? 120 : 240)),
    );
    if (widget.ambient) {
      return Stack(
        fit: StackFit.expand,
        children: [
          artwork,
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [base.withValues(alpha: .74), base.withValues(alpha: .54), base],
                stops: const [0, .46, .96],
              ),
            ),
          ),
        ],
      );
    }
    if (billboard) {
      final moving =
          widget.animateLiving &&
          !MediaQuery.disableAnimationsOf(context) &&
          !MediaQuery.accessibleNavigationOf(context);
      return Stack(
        key: ValueKey(widget.living ? 'living-spotlight' : 'immersive-cinema'),
        fit: StackFit.expand,
        children: [
          if (moving)
            ClipRect(
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: widget.zoomIn ? 1.0 : 1.045, end: widget.zoomIn ? 1.045 : 1.0),
                duration: const Duration(seconds: 15),
                curve: Curves.easeInOut,
                builder: (_, zoom, child) => Transform.scale(scale: zoom, child: child),
                child: artwork,
              ),
            )
          else
            artwork,
          if (!widget.living)
            BackdropScrim(
              gradient: LinearGradient(
                colors: [
                  base.withValues(alpha: .94),
                  base.withValues(alpha: .81),
                  base.withValues(alpha: .14),
                  base.withValues(alpha: .02),
                ],
                stops: const [0, .28, .65, 1],
              ),
            ),
          BackdropScrim(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                base.withValues(alpha: .91),
                base.withValues(alpha: widget.living ? .20 : .07),
                base.withValues(alpha: widget.living ? .76 : .10),
                base,
              ],
              stops: widget.living ? const [0, .21, .6, 1] : const [0, .25, .58, 1],
            ),
          ),
        ],
      );
    }
    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(color: darkBrowse ? base : tint),
        if (browseScene) Positioned(top: 0, bottom: 0, right: 0, width: size.width, child: artwork) else artwork,
        BackdropScrim(
          gradient: LinearGradient(
            colors: [
              textEdge,
              tint.withValues(alpha: browseScene ? 1 : 0.97),
              tint.withValues(alpha: browseScene ? (darkBrowse ? 0.86 : 0.94) : 0.45),
              if (browseScene) tint.withValues(alpha: 0.69),
              if (browseScene) tint.withValues(alpha: 0.10 - 0.08 * artworkReveal),
              tint.withValues(alpha: browseScene ? 0 : 0.05),
            ],
            stops: browseScene ? const [0, .35, .56, .64, .77, .91] : const [0, 0.25, 0.65, 1],
          ),
        ),
        BackdropScrim(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              tint.withValues(alpha: browseScene ? 0.10 - 0.06 * artworkReveal : 0.45),
              tint.withValues(alpha: browseScene ? 0.02 : 0.05),
              tint.withValues(alpha: browseScene ? 0.14 - 0.10 * artworkReveal : 0.88),
              if (darkBrowse) shelfTint.withValues(alpha: .74),
              base,
            ],
            stops: darkBrowse
                ? const [0, .38, .59, .83, 1]
                : browseScene
                ? const [0, 0.38, 0.79, 1]
                : const [0, 0.38, 0.65, 1],
          ),
        ),
      ],
    );
  }
}
