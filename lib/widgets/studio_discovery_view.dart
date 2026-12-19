import 'dart:math' as math;

import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../services/settings_service.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../focus/focusable_button.dart';
import '../focus/locked_hub_controller.dart';
import '../i18n/strings.g.dart';
import '../media/media_hub.dart';
import '../media/media_item.dart';
import '../media/media_server_client.dart';
import '../media/studio_brands.dart';
import '../media/studio_discovery.dart';
import '../services/home_preview_controller.dart';
import 'app_icon.dart';
import 'hub_section.dart';
import 'library_overview_preview.dart';
import 'focusable_tab_chip.dart';
import 'tv_screen_insets.dart';
import 'tv_edge_menu.dart';
import 'tv_header.dart';
import '../utils/platform_detector.dart';
import 'poster_loading_placeholder.dart';
import 'touch_spotlight.dart';

class StudioTvHeader extends StatelessWidget {
  const StudioTvHeader({
    super.key,
    required this.name,
    required this.brand,
    required this.count,
    required this.backFocus,
    required this.onBack,
    required this.onNavigateDown,
    this.tabs,
    this.actions = const [],
    this.onNavigateRight,
    this.showCount = true,
  });

  final String name;
  final StudioBrand? brand;
  final String count;
  final FocusNode backFocus;
  final VoidCallback onBack;
  final VoidCallback onNavigateDown;
  final List<Widget>? tabs;
  final List<Widget> actions;
  final VoidCallback? onNavigateRight;
  final bool showCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fallback = Text(name, maxLines: 1, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700));
    final header = Padding(
      padding: EdgeInsets.symmetric(horizontal: tabs == null ? 20 : TvHeader.inset, vertical: 4),
      child: Row(
        children: [
          FocusableButton(
            focusNode: backFocus,
            autoScroll: false,
            onPressed: onBack,
            onNavigateLeft: () {
              if (TvEdgeMenuHost.open(context, current: 'studios')) return;
              if (PlatformDetector.isDesktopOS()) onBack();
            },
            onNavigateDown: onNavigateDown,
            onNavigateRight: onNavigateRight ?? onNavigateDown,
            child: IconButton(
              onPressed: onBack,
              tooltip: t.common.back,
              icon: const AppIcon(Symbols.arrow_back_rounded, size: 22),
            ),
          ),
          SizedBox(width: tabs == null ? 20 : 4),
          Flexible(
            fit: tabs == null ? FlexFit.tight : FlexFit.loose,
            flex: tabs == null ? 1 : 2,
            child: Align(
              widthFactor: tabs == null ? null : 1,
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: tabs == null ? 115 : 110,
                height: tabs == null ? 32 : 28,
                child: brand?.logoUrl == null
                    ? FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: fallback)
                    : CachedNetworkImage(
                        imageUrl: brand!.logoUrl!,
                        fit: BoxFit.contain,
                        alignment: Alignment.centerLeft,
                        color: theme.colorScheme.onSurface,
                        colorBlendMode: BlendMode.srcIn,
                        memCacheWidth: (160 * MediaQuery.devicePixelRatioOf(context)).round().clamp(160, 640),
                        fadeInDuration: Duration.zero,
                        placeholder: (_, _) =>
                            FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: fallback),
                        errorBuilder: (_, _, _) =>
                            FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: fallback),
                      ),
              ),
            ),
          ),
          if (tabs != null) ...[
            const SizedBox(height: 24, child: VerticalDivider(width: 16)),
            Expanded(
              flex: 7,
              child: Theme(
                data: theme.copyWith(
                  textTheme: theme.textTheme.copyWith(
                    labelLarge: theme.textTheme.labelLarge?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
                child: TabChipStrip(children: tabs!),
              ),
            ),
          ],
          if (showCount &&
              (tabs == null ||
                  MediaQuery.sizeOf(context).width > 750 && MediaQuery.textScalerOf(context).scale(14) < 20))
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * .34),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  t.studios.titleCount(count: count),
                  style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
              ),
            ),
          ...actions,
        ],
      ),
    );
    return tabs == null ? header : TvHeader(child: header);
  }
}

/// A studio's landing destination. Shelves share the app's locked D-pad rows,
/// including per-row focus memory, context menus and lazy horizontal artwork.
class StudioDiscoveryView extends StatefulWidget {
  const StudioDiscoveryView({
    super.key,
    required this.name,
    required this.brand,
    required this.items,
    this.total,
    required this.discovery,
    required this.loading,
    required this.failed,
    required this.preview,
    required this.resolveClient,
    required this.onSelect,
    this.onPlay,
    required this.onOpen,
    required this.onSearch,
    required this.onRefresh,
    required this.onOverview,
    required this.onBrowseAll,
    required this.onRetry,
    required this.onBack,
  });

  final String name;
  final StudioBrand? brand;
  final List<MediaItem> items;
  final String? total;
  final StudioDiscovery discovery;
  final bool loading;
  final bool failed;
  final HomePreviewController preview;
  final MediaServerClient? Function(MediaItem) resolveClient;
  final ValueChanged<MediaItem> onSelect;
  final ValueChanged<MediaItem>? onPlay;
  final ValueChanged<MediaItem> onOpen;
  final VoidCallback onSearch;
  final ValueChanged<MediaItem> onRefresh;
  final VoidCallback onOverview;
  final VoidCallback onBrowseAll;
  final VoidCallback onRetry;
  final VoidCallback onBack;

  @override
  State<StudioDiscoveryView> createState() => _StudioDiscoveryViewState();
}

class _StudioDiscoveryViewState extends State<StudioDiscoveryView> {
  final _back = FocusNode(debugLabel: 'studio_landing_back');
  final _overview = FocusNode(debugLabel: 'studio_landing_overview');
  final _browse = FocusNode(debugLabel: 'studio_browse_all');
  final _search = FocusNode(debugLabel: 'studio_search');
  final _retry = FocusNode(debugLabel: 'studio_landing_retry');
  final _memory = HubFocusMemory();
  final _scroll = ScrollController();
  final _shelfKeys = <String, GlobalKey<HubSectionState>>{};
  bool _collapsed = false;
  String? _activeShelf;
  String? _mobileKey;

  List<MediaHub> get _hubs {
    final data = widget.discovery;
    return [
      if (data.continueWatching.isNotEmpty)
        MediaHub(id: 'studio_resume', title: t.discover.continueWatching, type: 'mixed', items: data.continueWatching),
      if (data.recentlyAdded.isNotEmpty)
        MediaHub(id: 'studio_recent', title: t.discover.recentlyAdded, type: 'mixed', items: data.recentlyAdded),
      if (data.topRated.isNotEmpty)
        MediaHub(id: 'studio_rated', title: t.studios.topRated, type: 'mixed', items: data.topRated),
      if (data.mostWatched.isNotEmpty)
        MediaHub(id: 'studio_watched', title: t.studios.mostWatched, type: 'mixed', items: data.mostWatched),
      if (data.featured != null &&
          data.recentlyAdded.isEmpty &&
          data.topRated.isEmpty &&
          data.continueWatching.isEmpty &&
          data.mostWatched.isEmpty)
        MediaHub(
          id: 'studio_titles',
          title: t.lurokaDiscovery.allTitles,
          type: 'mixed',
          items: widget.items.take(20).toList(),
        ),
    ];
  }

  @override
  void initState() {
    super.initState();
    for (final node in [_back, _overview, _browse, _search]) {
      node.addListener(_expandPreviewForControls);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && PlatformDetector.isTV()) _overview.requestFocus();
    });
  }

  void _expandPreviewForControls() {
    if (mounted && _collapsed && [_back, _overview, _browse, _search].any((node) => node.hasFocus)) {
      setState(() {
        _collapsed = false;
        _activeShelf = null;
      });
    }
  }

  @override
  void didUpdateWidget(StudioDiscoveryView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A late page or playback refresh can remove a shelf (notably Resume).
    // Restore a reachable row rather than leaving focus on a disposed node.
    if (_activeShelf != null && !_hubs.any((hub) => hub.id == _activeShelf)) {
      _activeShelf = null;
      _collapsed = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focusShelf(0);
      });
    }
  }

  void _focusShelf(int index) {
    final hubs = _hubs;
    if (index < 0 || index >= hubs.length) {
      _focusBrowse();
      return;
    }
    _activeShelf = hubs[index].id;
    if (!_collapsed) setState(() => _collapsed = true);
    _shelfKeys[hubs[index].id]?.currentState?.requestFocusFromMemory();
  }

  void _focusHeader(FocusNode target) {
    if (_collapsed) setState(() => _collapsed = false);
    _activeShelf = null;
    target.requestFocus();
    if (_scroll.hasClients) {
      if (MediaQuery.disableAnimationsOf(context)) {
        _scroll.jumpTo(0);
      } else {
        _scroll.animateTo(0, duration: const Duration(milliseconds: 200), curve: Curves.easeOutCubic);
      }
    }
  }

  void _focusOverview() => _focusHeader(_overview);
  void _focusBrowse() => _focusHeader(_browse);

  @override
  void dispose() {
    for (final node in [_back, _overview, _browse, _retry, _search]) {
      node.dispose();
    }
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (PlatformDetector.isMobile(context)) return _buildMobile(context);
    final theme = Theme.of(context);
    final hubs = _hubs;
    void enter() {
      if (hubs.isNotEmpty) {
        _focusShelf(0);
      } else if (widget.failed) {
        _retry.requestFocus();
      }
    }

    return TvScreenInsets(
      child: SafeArea(
        child: LayoutBuilder(
          builder: (context, bounds) {
            final reducedMotion = MediaQuery.disableAnimationsOf(context);
            final heroHeight = (bounds.maxHeight * (_collapsed ? .36 : .45)).clamp(125.0, 410.0);
            final shelfChrome = 96.0 + MediaQuery.textScalerOf(context).scale(22) * 1.6;
            final posterHeight = math.max(
              48.0,
              math.min(bounds.maxHeight * .45, bounds.maxHeight - heroHeight - shelfChrome),
            );
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                StudioTvHeader(
                  name: widget.name,
                  brand: widget.brand,
                  count: widget.total ?? '${widget.items.length}',
                  backFocus: _back,
                  onBack: widget.onBack,
                  onNavigateDown: enter,
                  onNavigateRight: _focusOverview,
                  tabs: [
                    FocusableTabChip(
                      editorial: true,
                      label: t.libraryPolish.overview,
                      isSelected: true,
                      focusNode: _overview,
                      onSelect: enter,
                      onNavigateDown: enter,
                      onNavigateLeft: _back.requestFocus,
                      onNavigateRight: _focusBrowse,
                    ),
                    FocusableTabChip(
                      editorial: true,
                      label: t.studios.browseAll,
                      isSelected: false,
                      focusNode: _browse,
                      onSelect: widget.onBrowseAll,
                      onNavigateDown: enter,
                      onNavigateLeft: _focusOverview,
                      onNavigateRight: _search.requestFocus,
                    ),
                  ],
                  actions: [
                    FocusableButton(
                      focusNode: _search,
                      onPressed: widget.onSearch,
                      onNavigateDown: enter,
                      onNavigateLeft: _focusBrowse,
                      autoScroll: false,
                      child: IconButton(
                        tooltip: t.common.search,
                        onPressed: widget.onSearch,
                        icon: const Icon(Symbols.search_rounded),
                      ),
                    ),
                  ],
                ),
                AnimatedContainer(
                  key: const ValueKey('studio_landing_hero'),
                  height: heroHeight,
                  duration: reducedMotion ? Duration.zero : const Duration(milliseconds: 240),
                  curve: Curves.easeOutCubic,
                  onEnd: () {
                    if (mounted && _activeShelf != null) {
                      _shelfKeys[_activeShelf]?.currentState?.requestFocusFromMemory();
                    }
                  },
                  child: ValueListenableBuilder<HomePreview?>(
                    valueListenable: widget.preview,
                    builder: (context, preview, _) {
                      if (preview == null) return const SizedBox.shrink();
                      return LibraryOverviewPreview(
                        item: preview.item,
                        artwork: preview.artwork,
                        client: widget.resolveClient(preview.artwork),
                        hideSpoilers: SettingsService.instance.read(SettingsService.hideSpoilers),
                      );
                    },
                  ),
                ),
                SizedBox(height: 2, child: widget.loading ? const LinearProgressIndicator(minHeight: 2) : null),
                Expanded(
                  child: SingleChildScrollView(
                    key: const PageStorageKey('studio_discovery_shelves'),
                    controller: _scroll,
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final (index, hub) in hubs.indexed)
                          HubSection(
                            sizePref: SettingsService.studioPosterSize,
                            key: _shelfKeys.putIfAbsent(hub.id, () => GlobalKey<HubSectionState>()),
                            hub: hub,
                            focusMemory: _memory,
                            icon: Symbols.movie_rounded,
                            showHeaderIcon: false,
                            cinemaArtwork: true,
                            maxPosterHeight: posterHeight,
                            onItemTap: widget.onOpen,
                            onRefresh: widget.onRefresh,
                            onFocusedItemChanged: (item) {
                              _activeShelf = hub.id;
                              if (!_collapsed) setState(() => _collapsed = true);
                              widget.onSelect(item);
                            },
                            onVerticalNavigation: (up) {
                              if (up && index == 0) {
                                _focusOverview();
                              } else if (!up && index == hubs.length - 1) {
                                if (widget.failed) _retry.requestFocus();
                              } else {
                                _focusShelf(index + (up ? -1 : 1));
                              }
                              return true;
                            },
                            onNavigateToSidebar: () {
                              if (TvEdgeMenuHost.open(context, current: 'studios')) return;
                              if (PlatformDetector.isDesktopOS()) {
                                widget.onBack();
                              } else {
                                _focusOverview();
                              }
                            },
                            onNavigateUp: _focusOverview,
                            onBack: _focusOverview,
                          ),
                        if (widget.failed)
                          Center(
                            child: FocusableButton(
                              focusNode: _retry,
                              onPressed: widget.onRetry,
                              onNavigateUp: () => hubs.isEmpty ? _focusBrowse() : _focusShelf(hubs.length - 1),
                              child: TextButton(onPressed: widget.onRetry, child: Text(t.studios.retry)),
                            ),
                          ),
                        if (hubs.isEmpty && !widget.loading && !widget.failed)
                          Padding(padding: const EdgeInsets.all(28), child: Text(t.studios.empty)),
                        if (hubs.isEmpty && widget.loading)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                            child: Row(
                              children: List.generate(
                                5,
                                (index) => Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(right: 16),
                                    child: AspectRatio(
                                      aspectRatio: 2 / 3,
                                      child: DecoratedBox(
                                        decoration: BoxDecoration(
                                          color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildMobile(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
    final picks = widget.items;
    var index = picks.indexWhere((item) => item.globalKey == _mobileKey);
    if (picks.isNotEmpty && index < 0) {
      index = math.Random().nextInt(picks.length);
      final item = picks[index];
      _mobileKey = item.globalKey;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _mobileKey == item.globalKey && widget.items.contains(item)) widget.onSelect(item);
      });
    }
    final featured = picks.isEmpty ? null : picks[index];
    return SafeArea(
      child: CustomScrollView(
        key: const PageStorageKey('mobile_studio_landing'),
        controller: _scroll,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: StudioTvHeader(
              name: widget.name,
              brand: widget.brand,
              count: widget.total ?? '${widget.items.length}',
              actions: [
                IconButton(
                  tooltip: t.common.search,
                  onPressed: widget.onSearch,
                  icon: const Icon(Icons.search_rounded),
                ),
              ],
              backFocus: _back,
              onBack: widget.onBack,
              onNavigateDown: _focusBrowse,
            ),
          ),
          if (featured != null)
            SliverToBoxAdapter(
              child: SizedBox(
                key: const ValueKey('studio_landing_hero'),
                height: (MediaQuery.sizeOf(context).width * .58).clamp(210.0, 345.0) + (scale - 1).clamp(0, 2) * 100 +
                    (picks.length > 1 ? 18 : 0),
                child: ValueListenableBuilder<HomePreview?>(
                  valueListenable: widget.preview,
                  builder: (context, preview, _) {
                    final client = widget.resolveClient(featured);
                    return TouchSpotlightCarousel(
                      active: true,
                      index: index,
                      count: picks.length,
                      onChanged: (next) {
                        if (next >= picks.length) return;
                        final item = picks[next];
                        setState(() => _mobileKey = item.globalKey);
                        widget.onSelect(item);
                      },
                      child: TouchSpotlight(
                        item: preview?.item.globalKey == featured.globalKey ? preview!.item : featured,
                        artwork: preview?.artwork.globalKey == featured.globalKey ? preview!.artwork : featured,
                        client: client,
                        onDetails: () => widget.onOpen(featured),
                        onPlay: client == null || widget.onPlay == null ? null : () => widget.onPlay!(featured),
                      ),
                    );
                  },
                ),
              ),
            ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: SegmentedButton<bool>(
                key: const ValueKey('mobile_studio_browse_all'),
                segments: [
                  ButtonSegment(value: true, label: Text(t.studios.browseAll)),
                  ButtonSegment(value: false, label: Text(t.libraryPolish.overview)),
                ],
                selected: const {false},
                onSelectionChanged: (_) => widget.onBrowseAll(),
              ),
            ),
          ),
          if (widget.loading && widget.items.isNotEmpty)
            const SliverToBoxAdapter(child: LinearProgressIndicator(minHeight: 2)),
          if (widget.loading && widget.items.isEmpty) const PosterLoadingSliver(),
          SliverList.builder(
            itemCount: _hubs.length,
            itemBuilder: (context, index) {
              final hub = _hubs[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: HubSection(
                  sizePref: SettingsService.studioPosterSize,
                  key: _shelfKeys.putIfAbsent(hub.id, () => GlobalKey<HubSectionState>()),
                  hub: hub,
                  focusMemory: _memory,
                  icon: Symbols.movie_rounded,
                  showHeaderIcon: false,
                  streamingHome: true,
                  onItemTap: widget.onOpen,
                  onRefresh: widget.onRefresh,
                  onFocusedItemChanged: widget.onSelect,
                ),
              );
            },
          ),
          if (widget.failed)
            SliverToBoxAdapter(
              child: Center(
                child: TextButton(onPressed: widget.onRetry, child: Text(t.studios.retry)),
              ),
            ),
          if (!widget.loading && widget.items.isEmpty && !widget.failed)
            SliverFillRemaining(hasScrollBody: false, child: Center(child: Text(t.studios.empty))),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}
