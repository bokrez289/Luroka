import 'dart:async';
import 'dart:math' as math;
import '../../../media/ids.dart';

import 'package:flutter/material.dart';
import '../../../widgets/tv_edge_menu.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../focus/hub_vertical_navigation.dart';
import '../../../focus/locked_hub_controller.dart';
import '../../../i18n/strings.g.dart';
import '../../../media/media_hub.dart';
import '../../../media/media_item.dart';
import '../../../media/media_item_types.dart';
import '../../../utils/media_navigation_helper.dart';
import '../../../widgets/touch_spotlight.dart';
import '../../../mixins/deletion_aware.dart';
import '../../../mixins/item_updatable.dart';
import '../../../mixins/watch_state_aware.dart';
import '../../../services/settings_service.dart';
import '../../../services/home_preview_controller.dart';
import '../../../utils/deletion_notifier.dart';
import '../../../utils/hub_icons.dart';
import '../../../utils/media_event_keys.dart';
import '../../../utils/platform_detector.dart';
import '../../../utils/provider_extensions.dart';
import '../../../utils/watch_state_notifier.dart';
import '../../../widgets/hub_section.dart';
import '../../../widgets/nested_tab_scrollbar.dart';
import '../../../widgets/settings_builder.dart';
import '../../../widgets/tv_browse_rail.dart';
import '../../../widgets/library_overview_preview.dart';
import '../../main_screen.dart';
import 'base_library_tab.dart';

/// Recommended tab for library screen
/// Shows library-specific hubs and recommendations, including dedicated Continue Watching
class LibraryRecommendedTab extends BaseLibraryTab<MediaHub> {
  const LibraryRecommendedTab({
    super.key,
    required super.library,
    super.onDataLoaded,
    super.isActive,
    super.suppressAutoFocus,
    super.onBack,
    super.onNavigateToChrome,
    super.onNavigateLibraryMenu,
  });

  @override
  State<LibraryRecommendedTab> createState() => _LibraryRecommendedTabState();
}

class _LibraryRecommendedTabState extends BaseLibraryTabState<MediaHub, LibraryRecommendedTab>
    with ItemUpdatable, WatchStateAware, DeletionAware, DeletionMirrorsWatchState {
  /// Navigation belongs to the rendered hub snapshot, never an in-flight load.
  final Map<String, GlobalKey<HubSectionState>> _hubKeysByIdentity = {};
  final _tvBrowseRailKey = GlobalKey<TvBrowseRailState>();
  late final _spotlight = HomePreviewController(
    includeShowMetadata: true,
    includeMovieLogo: true,
    preferBackdrops: true,
    resolveClient: (item) =>
        context.tryGetMediaClientForServer(serverIdOrNull(item.serverId ?? widget.library.serverId)),
    canFetch: () =>
        mounted && widget.isActive && TickerMode.valuesOf(context).enabled && ModalRoute.isCurrentOf(context) != false,
  );
  HubFocusMemory _hubFocusMemory = HubFocusMemory();
  String? _featuredKey;
  bool _overviewVisible = false;

  void _setSpotlightItem(MediaItem item) => _spotlight.select(item, rowTitle: widget.library.title);
  @override
  void initState() {
    super.initState();
    SettingsService.instanceOrNull?.listenable(SettingsService.homeShelfItemCount).addListener(_shelfSizeChanged);
  }

  void _shelfSizeChanged() {
    if (mounted) unawaited(loadItems());
  }

  @override
  void didUpdateWidget(LibraryRecommendedTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isActive != widget.isActive) _spotlight.setActive(widget.isActive);
    if (oldWidget.library.globalKey != widget.library.globalKey) {
      _spotlight.clear();
      _featuredKey = null;
      _overviewVisible = false;
      _hubKeysByIdentity.clear();
      _hubFocusMemory = HubFocusMemory();
    }
  }

  @override
  void dispose() {
    SettingsService.instanceOrNull?.listenable(SettingsService.homeShelfItemCount).removeListener(_shelfSizeChanged);
    _spotlight.dispose();
    super.dispose();
  }

  @override
  String? get watchStateServerId => widget.library.serverId;

  /// Every item on screen, across all hubs.
  Iterable<MediaItem> get _visibleItems => items.expand((hub) => hub.items);

  @override
  bool get hasFocusableContent => _visibleItems.isNotEmpty;

  // Deletion mirrors these via DeletionMirrorsWatchState: each visible item
  // plus its parents, so deleting a season/show also matches the episodes it
  // contains here.
  @override
  Set<String>? get watchedIds => hierarchicalEventIds(_visibleItems);

  @override
  Set<String>? get watchedGlobalKeys =>
      hierarchicalEventGlobalKeys(_visibleItems, fallbackServerId: widget.library.serverId);

  @override
  void updateItemInLists(String sourceGlobalKey, MediaItem updatedItem) {
    // Update the item in any hub that contains it. MediaHub items are
    // immutable lists; rebuild the affected hub in-place.
    for (var i = 0; i < items.length; i++) {
      final hub = items[i];
      final itemIndex = hub.items.indexWhere((item) => item.globalKey == sourceGlobalKey);
      if (itemIndex != -1) {
        final newItems = List<MediaItem>.from(hub.items);
        newItems[itemIndex] = updatedItem;
        items[i] = hub.copyWith(items: newItems);
      }
    }
  }

  @override
  void onWatchStateChanged(WatchStateEvent event) {
    if (event.changeType == WatchStateChangeType.progressUpdate) return;

    if (event.changeType == WatchStateChangeType.removedFromContinueWatching) {
      _removeContinueWatchingItem(event.itemId);
      unawaited(loadItems());
      return;
    }

    final affectedIds = {event.itemId, ...event.parentChain};
    final refreshItems = <String, MediaItem>{};
    for (final hub in items) {
      for (final item in hub.items) {
        if (affectedIds.contains(item.id)) {
          refreshItems[item.globalKey] = item;
        }
      }
    }
    for (final item in refreshItems.values) {
      unawaited(updateItem(item));
    }
  }

  void _removeContinueWatchingItem(String itemId) {
    _removeItemsFromHubs(hubMatches: _isContinueWatchingHub, itemMatches: (item) => item.id == itemId);
  }

  @override
  void onDeletionEvent(DeletionEvent event) {
    // This tab is server-backed: a download-only deletion leaves the server
    // item in place, so it must not evict anything here.
    if (event.isDownloadOnly) return;

    // Eviction is immediate for both origins. Push reconciliation belongs to
    // the coarse library event and its visibility/playback-aware pacer.
    _removeItemsFromHubs(
      hubMatches: (_) => true,
      itemMatches: (item) =>
          item.id == event.itemId || item.parentId == event.itemId || item.grandparentId == event.itemId,
    );
    if (event.origin == DeletionOrigin.local) {
      unawaited(loadItems());
    }
  }

  void _removeItemsFromHubs({
    required bool Function(MediaHub) hubMatches,
    required bool Function(MediaItem) itemMatches,
  }) {
    setState(() {
      for (var i = 0; i < items.length; i++) {
        final hub = items[i];
        if (!hubMatches(hub)) continue;
        final newItems = hub.items.where((item) => !itemMatches(item)).toList();
        if (newItems.length != hub.items.length) {
          items[i] = hub.copyWith(items: newItems, size: newItems.length);
        }
      }
      items.removeWhere((hub) => hub.items.isEmpty);
    });
  }

  @override
  IconData get emptyIcon => Symbols.recommend_rounded;

  @override
  String get emptyMessage => t.libraries.noRecommendations;

  @override
  String get errorContext => t.libraries.tabs.recommended;

  /// Detects Continue Watching hubs by hub identifier.
  /// Section-specific CW hubs use identifiers like "movie.inprogress.1".
  static bool _isContinueWatchingHub(MediaHub hub) => hub.isContinueWatchingHub;

  static bool _usesContinueWatchingAction(MediaHub hub) => hub.usesContinueWatchingAction;

  @override
  Future<void> loadItems() => runLoadTransaction(_loadRecommendedHubs);

  Future<List<MediaHub>> _loadRecommendedHubs() async {
    // Backend-aware fetch: Plex hits /hubs/sections, Jellyfin synthesises
    // Continue Watching + Next Up + Recently Added.
    final client = context.tryGetMediaClientForServer(serverIdOrNull(widget.library.serverId));
    final hubs = client == null
        ? <MediaHub>[]
        : List.of(
            await client.fetchLibraryHubs(
              widget.library.id,
              libraryName: widget.library.title,
              limit: (SettingsService.instanceOrNull?.read(SettingsService.homeShelfItemCount) ?? 16).clamp(16, 48),
              libraryKind: widget.library.kind,
            ),
          );
    hubs.removeWhere((hub) => hub.items.isEmpty);

    // Move Continue Watching hub to the front if present
    final cwIndex = hubs.indexWhere(_isContinueWatchingHub);
    if (cwIndex > 0) {
      final cwHub = hubs.removeAt(cwIndex);
      hubs.insert(0, cwHub);
    }

    return hubs;
  }

  List<GlobalKey<HubSectionState>> _keysForHubs(List<MediaHub> hubs) {
    final occurrences = <String, int>{};
    final liveIdentities = <String>{};
    final keys = <GlobalKey<HubSectionState>>[];
    for (final hub in hubs) {
      var identity = '${hub.serverId ?? ''}:${hub.identifier ?? hub.id}';
      final occurrence = occurrences.update(identity, (n) => n + 1, ifAbsent: () => 0);
      if (occurrence > 0) identity = '$identity#$occurrence';
      liveIdentities.add(identity);
      keys.add(_hubKeysByIdentity.putIfAbsent(identity, GlobalKey<HubSectionState>.new));
    }
    _hubKeysByIdentity.removeWhere((identity, _) => !liveIdentities.contains(identity));
    return keys;
  }

  bool _handleVerticalNavigation(List<GlobalKey<HubSectionState>> keys, int hubIndex, bool isUp) {
    return navigateVerticalHubRows(
      hubCount: keys.length,
      hubIndex: hubIndex,
      isUp: isUp,
      propagateTopBoundary: true,
      requestFocus: (targetIndex) {
        keys[targetIndex].currentState?.requestFocusFromMemory();
      },
    );
  }

  /// Focus the first item in the first hub (for tab activation)
  @override
  void focusFirstItem() {
    if (PlatformDetector.isTV()) {
      final rail = _tvBrowseRailKey.currentState;
      if (rail != null) return rail.requestFocus();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final rail = _tvBrowseRailKey.currentState;
        if (rail != null) {
          rail.requestFocus();
        } else {
          focusEmptyState();
        }
      });
      return;
    }
    if (items.isNotEmpty) {
      _keysForHubs(items).first.currentState?.requestFocusAt(0);
    }
  }

  void _navigateToSidebar() {
    if (TvEdgeMenuHost.open(context)) return;
    if (widget.onNavigateLibraryMenu case final callback?) {
      callback();
      return;
    }
    MainScreenFocusScope.focusSidebarOf(context);
  }

  // Extra top padding for focus decoration (scale + border extends beyond item bounds)
  static const double _focusDecorationPadding = 8.0;

  @override
  Widget buildContent(List<MediaHub> items) {
    final hubKeys = _keysForHubs(items);

    if (PlatformDetector.isTV()) {
      return SettingsBuilder(
        prefs: const [
          SettingsService.hideSpoilers,
          SettingsService.libraryDensity,
          SettingsService.episodePosterMode,
          SettingsService.posterDetails,
          SettingsService.gridSpacing,
        ],
        builder: (context) => _buildTvContent(items),
      );
    }

    final mobile = PlatformDetector.isMobile(context);
    final seen = <String>{};
    final picks = mobile
        ? _visibleItems
              .where(
                (item) =>
                    (item.isMovie || item.isShow || item.isEpisode) && seen.add(item.seriesGlobalKey ?? item.globalKey),
              )
              .toList()
        : const <MediaItem>[];
    final visible = widget.isActive && TickerMode.valuesOf(context).enabled;
    var index = picks.indexWhere((item) => item.globalKey == _featuredKey);
    if (index >= 0 && visible && !_overviewVisible) index = (index + 1) % picks.length;
    _overviewVisible = visible;
    if (index < 0) index = picks.length > 1 ? math.Random().nextInt(picks.length) : 0;
    final featured = picks.isEmpty ? null : picks[index];
    _featuredKey = featured?.globalKey;
    if (featured != null && visible && _spotlight.value?.item.globalKey != featured.globalKey) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.isActive && _featuredKey == featured.globalKey && _visibleItems.contains(featured)) {
          _setSpotlightItem(featured);
        }
      });
    }
    return NestedTabScrollbar(
      child: CustomScrollView(
        // Allow focus decoration to render outside scroll bounds
        clipBehavior: Clip.none,
        slivers: [
          SliverOverlapInjector(handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context)),
          if (featured != null)
            SliverToBoxAdapter(
              child: SizedBox(
                height:
                    (MediaQuery.sizeOf(context).width * .58).clamp(210.0, 340.0) +
                    (MediaQuery.textScalerOf(context).scale(14) - 14).clamp(0, 24) * 5 +
                    (picks.length > 1 ? 18 : 0),
                child: ValueListenableBuilder<HomePreview?>(
                  valueListenable: _spotlight,
                  builder: (context, preview, _) {
                    final current = preview?.item.globalKey == featured.globalKey ? preview : null;
                    final art = current?.artwork.globalKey == featured.globalKey ? current?.artwork : featured;
                    final server = serverIdOrNull(featured.serverId ?? widget.library.serverId);
                    final client = context.tryGetMediaClientForServer(server);
                    return TouchSpotlightCarousel(
                      key: ValueKey(widget.library.globalKey),
                      index: index,
                      count: picks.length,
                      active: visible,
                      onChanged: (next) {
                        final item = picks[next];
                        if (!_visibleItems.contains(item)) return;
                        setState(() => _featuredKey = item.globalKey);
                        _setSpotlightItem(item);
                      },
                      child: TouchSpotlight(
                        item: current?.item ?? featured,
                        artwork: art,
                        client: client,
                        onDetails: () => navigateToMediaItemDetails(context, featured, onRefresh: updateItem),
                        onPlay: client == null
                            ? null
                            : () => playFeaturedVideo(
                                context,
                                featured,
                                resolveClient: () => context.tryGetMediaClientForServer(server),
                                onRefresh: updateItem,
                              ),
                      ),
                    );
                  },
                ),
              ),
            ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(0, _focusDecorationPadding, 0, 8),
            sliver: SliverList.builder(
              itemCount: items.length,
              findChildIndexCallback: (key) {
                final index = hubKeys.indexOf(key as GlobalKey<HubSectionState>);
                return index < 0 ? null : index;
              },
              itemBuilder: (context, index) {
                final hub = items[index];
                final isContinueWatching = _isContinueWatchingHub(hub);
                final usesContinueWatchingAction = _usesContinueWatchingAction(hub);

                return HubSection(
                  key: hubKeys[index],
                  hub: hub,
                  focusMemory: _hubFocusMemory,
                  icon: hubIconFor(hub),
                  showHeaderIcon: !mobile,
                  inset: mobile,
                  isInContinueWatching: isContinueWatching,
                  usesContinueWatchingAction: usesContinueWatchingAction,
                  onRefresh: updateItem,
                  onRemoveFromContinueWatching: isContinueWatching ? _refreshContinueWatching : null,
                  onVerticalNavigation: (isUp) => _handleVerticalNavigation(hubKeys, index, isUp),
                  onBack: widget.onBack,
                  onNavigateUp: index == 0 ? (widget.onNavigateToChrome ?? widget.onBack) : null,
                  onNavigateToSidebar: _navigateToSidebar,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTvContent(List<MediaHub> items) {
    final tvHubs = items.where((hub) => hub.items.isNotEmpty).toList();
    return LayoutBuilder(
      builder: (context, bounds) {
        final previewHeight = (bounds.maxHeight * .46).clamp(125.0, 390.0);
        final availableHeight = (bounds.maxHeight - previewHeight).clamp(0.0, double.infinity);
        final settings = SettingsService.instance;
        final screenSize = MediaQuery.sizeOf(context);
        final scale = TvBrowseRailLayout.scaleForSize(screenSize);
        final width = (bounds.maxWidth - TvBrowseRailLayout.horizontalInsetForScale(scale)).clamp(1.0, double.infinity);
        double requiredHeight(double posterScale) {
          final railHeight = TvBrowseRailLayout.maxActiveRailHeight(
            hubs: tvHubs,
            availableWidth: width,
            density: settings.read(SettingsService.libraryDensity),
            episodePosterMode: settings.read(SettingsService.episodePosterMode),
            scale: scale,
            fullCardLayout: true,
            gridSpacing: settings.read(SettingsService.gridSpacing),
            tallPosterScale: posterScale,
            widePosterScale: posterScale,
          );
          return TvBrowseRailLayout.railTopPaddingForScale(scale) +
              TvBrowseRailLayout.viewportHeightFor(
                hubCount: tvHubs.length,
                scale: scale,
                sectionHeight: TvBrowseRailLayout.hubSectionHeightFor(scale: scale, activeRailHeight: railHeight),
              ) +
              TvBrowseRailLayout.railBottomPaddingForScale(scale);
        }

        // Fit the largest row within the actual space below the preview, not
        // the full screen height (the library chrome has already consumed it).
        var lower = 0.25, upper = 1.1;
        for (var i = 0; i < 12; i++) {
          final middle = (lower + upper) / 2;
          if (requiredHeight(middle) <= availableHeight) {
            lower = middle;
          } else {
            upper = middle;
          }
        }
        return Column(
          children: [
            SizedBox(
              height: previewHeight,
              child: ValueListenableBuilder<HomePreview?>(
                valueListenable: _spotlight,
                builder: (context, preview, _) {
                  final selected = preview?.item;
                  final item = selected != null && _visibleItems.any((e) => e.globalKey == selected.globalKey)
                      ? selected
                      : _visibleItems.firstOrNull;
                  return item == null
                      ? const SizedBox.shrink()
                      : LibraryOverviewPreview(
                          item: item,
                          artwork: item == selected ? preview?.artwork : null,
                          client: context.tryGetMediaClientForServer(
                            serverIdOrNull(item.serverId ?? widget.library.serverId),
                          ),
                          hideSpoilers: SettingsService.instance.read(SettingsService.hideSpoilers),
                        );
                },
              ),
            ),
            Expanded(
              child: tvHubs.isEmpty
                  ? const SizedBox.shrink()
                  : TvBrowseRail(
                      key: _tvBrowseRailKey,
                      hubs: tvHubs,
                      sectionHeading: (hub) => SizedBox(
                        height: TvBrowseRailLayout.hubStripHeightForScale(scale),
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Text(
                            hub.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: (21 * scale).clamp(16, 29),
                              height: 1.05,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      cinemaArtworkForHub: (_) => true,
                      fullCardLayoutOverride: true,
                      libraryPosterCaptions: SettingsService.instance.read(SettingsService.posterDetails),
                      focusMemory: _hubFocusMemory,
                      iconForHub: (hub, _) =>
                          hub.title.toLowerCase().contains('next up') ? Symbols.playlist_play_rounded : hubIconFor(hub),
                      onFocusedItemChanged: _setSpotlightItem,
                      onRefresh: updateItem,
                      onRemoveFromContinueWatching: _refreshContinueWatching,
                      isContinueWatchingHub: _isContinueWatchingHub,
                      usesContinueWatchingAction: _usesContinueWatchingAction,
                      onNavigateUp: widget.onNavigateToChrome ?? widget.onBack,
                      onNavigateToSidebar: _navigateToSidebar,
                      onBack: widget.onBack,
                      tallPosterScale: lower,
                      widePosterScale: lower,
                    ),
            ),
          ],
        );
      },
    );
  }

  /// Refresh the Continue Watching section
  void _refreshContinueWatching() {
    // Reload all data to refresh the continue watching section
    loadItems();
  }
}
