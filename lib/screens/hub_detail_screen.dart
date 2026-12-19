import 'dart:async';
import '../media/catalog_item_ref.dart';
import '../media/ids.dart';

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';
import '../providers/explore_provider.dart';
import '../media/library_query.dart';
import '../media/media_hub.dart';
import '../media/recent_series.dart';
import '../media/media_item.dart';
import '../media/media_kind.dart';
import '../media/movie_copy_groups.dart';
import '../widgets/movie_copy_picker.dart';
import '../utils/media_navigation_helper.dart';
import '../media/media_server_client.dart';
import '../media/media_sort.dart';
import '../services/settings_service.dart';
import '../services/kids_profile_service.dart';
import '../widgets/settings_builder.dart';
import '../widgets/touch_poster_options.dart';
import '../widgets/system_bottom_inset.dart';
import '../utils/app_logger.dart';
import '../utils/continuation_pagination_coordinator.dart';
import '../utils/error_message_utils.dart';
import '../utils/platform_detector.dart';
import '../utils/media_server_http_client.dart';
import '../utils/plex_library_section_utils.dart';
import '../utils/provider_extensions.dart';
import '../widgets/focusable_media_card.dart';
import '../widgets/media_card_sliver_layout.dart';
import '../widgets/desktop_app_bar.dart';
import '../widgets/loading_indicator_box.dart';
import '../widgets/overlay_sheet.dart';
import '../focus/focusable_action_bar.dart';
import '../focus/key_event_utils.dart';
import '../mixins/grid_focus_node_mixin.dart';
import '../mixins/paginated_item_loader.dart';
import 'libraries/sort_bottom_sheet.dart';
import 'libraries/content_state_builder.dart';
import '../mixins/refreshable.dart';
import '../i18n/strings.g.dart';
import 'focusable_detail_screen_mixin.dart';

/// Screen to display full content of a recommendation hub
class HubDetailScreen extends StatefulWidget {
  final MediaHub hub;
  final Pref<int> sizePref;
  final Future<List<MediaItem>> Function()? loadItems;
  final bool isInContinueWatching;
  final bool usesContinueWatchingAction;
  final VoidCallback? onRemoveFromContinueWatching;

  const HubDetailScreen({
    super.key,
    required this.hub,
    this.sizePref = SettingsService.libraryDensity,
    this.loadItems,
    this.isInContinueWatching = false,
    bool? usesContinueWatchingAction,
    this.onRemoveFromContinueWatching,
  }) : usesContinueWatchingAction = usesContinueWatchingAction ?? isInContinueWatching;

  @override
  State<HubDetailScreen> createState() => _HubDetailScreenState();
}

class _HubDetailScreenState extends State<HubDetailScreen>
    with Refreshable, GridFocusNodeMixin, FocusableDetailScreenMixin, PaginatedItemLoader<MediaItem, HubDetailScreen> {
  static const int _pageSize = 200;

  List<MediaItem> _items = [];
  MovieCopyGroups _copies = MovieCopyGroups(const []);
  bool _choosingCopy = false;
  final _recentBatches = <(MediaServerClient, String, int?), Future<List<MediaItem>>>{};

  Future<List<MediaItem>> _latestBatch(LatestEpisodeAddedClient client, MediaItem show) async {
    final rows = await client.fetchRecentlyAddedEpisodes(show.id, limit: 24);
    final episodes = rows.where((e) => e.kind == MediaKind.episode && e.grandparentId == show.id);
    return latestEpisodeRelease(episodes);
  }

  List<MediaItem> _groupMovies(List<MediaItem> items) {
    final key = '${widget.hub.id} ${widget.hub.identifier ?? ''}'.toLowerCase();
    if (!widget.usesContinueWatchingAction && key.contains('recent')) {
      if (SettingsService.instance.read(SettingsService.groupRecentEpisodes)) return groupRecentSeries(items);
      return [
        for (final item in items)
          if (item.kind == MediaKind.episode) item.copyWith(raw: {...?item.raw, 'recentEpisodes': [item]}) else item,
      ];
    }
    if (!widget.isInContinueWatching) return List.of(items);
    _copies = MovieCopyGroups(items);
    return _copies.items;
  }

  Future<void> _openCopy(MediaItem item) async {
    if (_choosingCopy) return;
    _choosingCopy = true;
    try {
      final selected = await chooseMovieCopy(context, _copies.copiesFor(item));
      if (!mounted || selected == null || !(ModalRoute.of(context)?.isCurrent ?? false)) return;
      if (!_copies.copiesFor(item).any((copy) => copy.globalKey == selected.globalKey)) return;
      await navigateToMediaItem(context, selected, playDirectly: widget.usesContinueWatchingAction);
    } finally {
      _choosingCopy = false;
    }
  }

  List<MediaItem> _filteredItems = [];
  List<MediaSort> _sortOptions = [];
  MediaSort? _selectedSort;
  bool _isSortDescending = false;
  String? _mdblistId;
  bool _isLoading = false;
  String? _errorMessage;
  bool _replaceContinuationItems = false;
  bool _usesPaginatedLoader = false;

  late final ContinuationPaginationCoordinator<MediaItem> _continuation = ContinuationPaginationCoordinator<MediaItem>(
    loadPage: _fetchContinuationPage,
    onPage: _applyContinuationPage,
    onStateChanged: _handleContinuationStateChanged,
    onError: (error, stackTrace) =>
        appLogger.w('Failed to finish loading hub content', error: error, stackTrace: stackTrace),
  );

  /// Key for getting a context below OverlaySheetHost
  final GlobalKey _overlayChildKey = GlobalKey();
  final FocusNode _continuationRetryFocusNode = FocusNode(debugLabel: 'hub_continuation_retry');

  @override
  bool get hasItems => _filteredItems.isNotEmpty;

  @override
  List<FocusableAction> getAppBarActions() {
    return [
      FocusableAction(icon: Symbols.swap_vert_rounded, tooltip: t.libraries.sort, onPressed: _showSortBottomSheet),
      if ((PlatformDetector.isTV() || PlatformDetector.isMobile(context)) && !KidsProfileService.instance.isActiveKids)
        FocusableAction(icon: Symbols.more_horiz_rounded, tooltip: t.titlePage.more,
          onPressed: () => showPosterLayout(context, widget.sizePref)),
    ];
  }

  FocusNode _focusNodeForIndex(int index) => focusNodeForIndex(
    index,
    firstItemFocusNode,
    prefix: 'hub_detail_item',
    itemIdentity: _filteredItems[index].globalKey,
  );

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_maybeLoadNextHubPage);
    _items = widget.hub.items;
    _filteredItems = _groupMovies(widget.hub.items);
    if (widget.hub.id.startsWith('explore:mdblist:')) {
      _mdblistId = context.read<ExploreProvider?>()?.mdblistIdForHub(widget.hub.id);
    }
    _loadSorts();
    if (widget.hub.more) {
      _loadMoreItems();
    }
    autoFocusFirstItemAfterLoad();
  }

  @override
  void dispose() {
    scrollController.removeListener(_maybeLoadNextHubPage);
    disposePagination();
    _continuation.dispose();
    _continuationRetryFocusNode.dispose();
    disposeFocusResources();
    super.dispose();
  }

  Future<void> _loadSorts() async {
    List<MediaSort> sorts = const [];
    try {
      // Hub ids can have various formats:
      // - /hubs/sections/1/.. (Plex)
      // - /library/sections/1/all?.. (Plex)
      // - /hubs/home/recentlyAdded?type=2&sectionID=1 (Plex home hubs — id in query)
      // - home.recent / library.<id>.continue (Jellyfin synthesized)
      // - continue_watching / explore:… (aggregated and catalog rows; no server)
      // Only a Plex library-scoped key names a section whose sort options can
      // be fetched; every other shape falls back to the default sorts by design.
      final hubKey = widget.hub.id;
      final sectionId = plexLibrarySectionIdFromString(hubKey);
      final serverId = widget.hub.serverId;
      if (sectionId == null) {
        appLogger.d('Hub $hubKey has no library section; using default sort options');
      } else if (serverId == null) {
        appLogger.w('Hub $hubKey names section $sectionId but has no serverId; using default sort options');
      } else {
        final client = context.tryGetMediaClientForServer(ServerId(serverId));
        sorts = client == null ? const <MediaSort>[] : await client.fetchSortOptions('$sectionId');
        appLogger.d('Loaded ${sorts.length} sorts for section $sectionId');
      }
    } catch (e, stackTrace) {
      appLogger.e('Failed to load sorts', error: e, stackTrace: stackTrace);
    }
    if (!mounted) return;
    // Sorting runs client-side over the loaded items, so offer only the
    // section sorts it can honor instead of ones that would silently fall
    // back to title order.
    final supported = [
      for (final sort in sorts)
        if (_comparatorFor(sort.key) != null) sort,
    ];
    setState(() {
      _sortOptions = supported.isNotEmpty ? supported : _getDefaultSortOptions();
      if (_mdblistId case final id?) {
        final saved = context.read<ExploreProvider>().homeLayout?.mdblistSort(id);
        _selectedSort = _sortOptions.where((option) => option.key == saved?.key).firstOrNull;
        _isSortDescending = saved?.descending ?? false;
      }
    });
  }

  /// Catalog hubs (Explore View All) hold synthesized items with no library
  /// timestamps, so a Date Added sort would silently no-op — offer only the
  /// fields those items carry.
  bool get _isCatalogHub => widget.hub.items.firstOrNull?.isCatalogItem ?? false;

  List<MediaSort> _getDefaultSortOptions() {
    return [
      MediaSort(key: 'titleSort', title: t.hubDetail.title, defaultDirection: 'asc'),
      MediaSort(key: 'year', descKey: 'year:desc', title: t.hubDetail.releaseYear, defaultDirection: 'desc'),
      if (!_isCatalogHub)
        MediaSort(key: 'addedAt', descKey: 'addedAt:desc', title: t.hubDetail.dateAdded, defaultDirection: 'desc'),
      MediaSort(key: 'rating', descKey: 'rating:desc', title: t.hubDetail.rating, defaultDirection: 'desc'),
    ];
  }

  /// Orders items by the field a sort [key] names — the default sorts' keys
  /// and the Plex section sort keys alike — or null for a key naming nothing
  /// the items carry (Plex's resolution, bitrate, random or latest-episode
  /// sorts), which [_loadSorts] leaves out of the options.
  static Comparator<MediaItem>? _comparatorFor(String key) {
    Comparator<MediaItem> by(Comparable<Object> Function(MediaItem item) value) =>
        (a, b) => value(a).compareTo(value(b));
    return switch (key) {
      'titleSort' || 'title' => by((item) => (item.titleSort ?? item.title ?? '').toLowerCase()),
      'addedAt' => by((item) => item.addedAt ?? 0),
      'year' => by((item) => item.year ?? 0),
      // ISO dates order lexically; an undated item sorts by its year.
      'originallyAvailableAt' => by((item) => item.originallyAvailableAt ?? '${item.year ?? ''}'),
      'rating' => by((item) => item.rating ?? 0),
      'userRating' => by((item) => item.userRating ?? 0),
      'contentRating' => by((item) => item.contentRating ?? ''),
      'duration' => by((item) => item.durationMs ?? 0),
      'viewOffset' => by((item) => item.viewOffsetMs ?? 0),
      'viewCount' => by((item) => item.viewCount ?? 0),
      'lastViewedAt' => by((item) => item.lastViewedAt ?? 0),
      'unviewedLeafCount' => by((item) => item.unwatchedCount ?? 0),
      _ => null,
    };
  }

  void _applySort() {
    setState(() {
      _filteredItems = _groupMovies(_items);

      final selectedSort = _selectedSort;
      if (selectedSort != null && _mdblistId == null) {
        final compare = _comparatorFor(selectedSort.key) ?? _comparatorFor('titleSort')!;
        _filteredItems.sort((a, b) => _isSortDescending ? compare(b, a) : compare(a, b));
      }
    });
    _remapFocusToFocusedItem();
  }

  void _showSortBottomSheet() {
    final overlayContext = _overlayChildKey.currentContext ?? context;
    MediaSort? pendingSort = _selectedSort;
    bool pendingDescending = _isSortDescending;
    bool pendingCleared = false;
    OverlaySheetController.of(overlayContext)
        .show(
          builder: (context) => SortBottomSheet(
            sortOptions: _sortOptions,
            selectedSort: _selectedSort,
            isSortDescending: _isSortDescending,
            onSortChanged: (sort, descending) {
              pendingSort = sort;
              pendingDescending = descending;
              pendingCleared = false;
            },
            onClear: () {
              pendingSort = null;
              pendingDescending = false;
              pendingCleared = true;
            },
          ),
        )
        .then((_) {
          if (!mounted) return;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            if (pendingCleared || pendingSort?.key != _selectedSort?.key || pendingDescending != _isSortDescending) {
              _selectedSort = pendingSort;
              _isSortDescending = pendingDescending;
              if (_mdblistId != null) {
                unawaited(_loadMoreItems(sortChanged: true));
              } else {
                _applySort();
              }
            }
          });
        });
  }

  bool _shouldUsePaginatedLoader(MediaServerClient client) =>
      client.backend.usesMediaBrowserApi && widget.hub.id.endsWith('.recent');

  @override
  Future<LibraryPage<MediaItem>> fetchPage(int start, int size, AbortController? abort) async {
    final serverId = widget.hub.serverId;
    final client = serverId == null ? null : context.tryGetMediaClientForServer(ServerId(serverId));
    if (client == null) throw StateError('No media client available for paginated hub');
    return client.fetchMoreHubItemsPage(widget.hub.id, start: start, size: size, abort: abort);
  }

  @override
  void onPageLoaded(int start, List<MediaItem> items) {
    if (!_usesPaginatedLoader || start == 0 || !mounted) return;
    _replaceItems(List.of(_items)..addAll(items));
    _scheduleNextHubPageCheck();
  }

  @override
  void onPaginationStateChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _loadMoreItems({bool sortChanged = false}) async {
    if (_isLoading && !sortChanged) return;

    final serverId = widget.hub.serverId;
    var loader = widget.loadItems;
    if (_mdblistId case final id?) {
      final explore = context.read<ExploreProvider>();
      final key = _selectedSort?.key;
      final sort = key == null ? null : (key: key, descending: _isSortDescending);
      if (sortChanged || sort != explore.homeLayout?.mdblistSort(id)) {
        loader = () => explore.sortMdblist(id, sort);
      }
    }
    if (loader == null && serverId == null) {
      appLogger.w('Hub has no serverId; cannot load more items for ${widget.hub.id}');
      return;
    }

    final client = serverId == null ? null : context.tryGetMediaClientForServer(ServerId(serverId));
    final usesCustomLoader = loader != null;
    _usesPaginatedLoader = !usesCustomLoader && client != null && _shouldUsePaginatedLoader(client);

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      if (_usesPaginatedLoader) resetPaginationState();
    });

    try {
      List<MediaItem> items = const [];
      var totalCount = 0;
      var loadedCount = 0;
      var initialPageApplied = true;
      final applied = await _continuation.runNewGeneration(() async {
        if (_usesPaginatedLoader) {
          final result = await loadInitialPageWithStatus(_pageSize);
          initialPageApplied = result.applied;
          if (!result.applied) return;
          items = result.page.items;
          totalCount = result.page.totalCount;
          loadedCount = result.page.items.length;
        } else if (loader == null) {
          final page = client == null
              ? const LibraryPage<MediaItem>(items: [], totalCount: 0)
              : await client.fetchMoreHubItemsPage(widget.hub.id, start: 0, size: _pageSize);
          items = _applySectionFilter(page.items);
          totalCount = page.totalCount;
          loadedCount = page.items.length;
        } else {
          items = _applySectionFilter(await loader());
          totalCount = items.length;
          loadedCount = items.length;
        }
      });

      if (!mounted || !applied || !initialPageApplied) return;
      setState(() {
        _items = List.of(items);
        _filteredItems = List.of(items);
        _isLoading = false;
      });

      _applySort();
      if (!usesCustomLoader && !_usesPaginatedLoader && client != null && loadedCount < totalCount) {
        _replaceContinuationItems = !client.backend.usesMediaBrowserApi;
        if (_replaceContinuationItems) {
          _continuation.setContinuation(startIndex: 0, totalCount: 1);
        } else {
          _continuation.setContinuation(startIndex: loadedCount, totalCount: totalCount);
        }
        unawaited(_continuation.loadRemaining());
      } else if (_usesPaginatedLoader && loadedCount < totalCount) {
        _scheduleNextHubPageCheck();
      }

      appLogger.d('Loaded ${items.length} items for hub: ${widget.hub.title}');
    } catch (e, stackTrace) {
      final message = localizedLoadErrorMessage(e, stackTrace, context: widget.hub.title);
      if (!mounted) return;
      setState(() {
        _errorMessage = message;
        _isLoading = false;
      });
    }
  }

  Future<ContinuationPage<MediaItem>> _fetchContinuationPage(int startIndex) async {
    final serverId = widget.hub.serverId;
    final client = serverId == null ? null : context.tryGetMediaClientForServer(ServerId(serverId));
    if (client == null) throw StateError('No media client available for hub continuation');

    if (_replaceContinuationItems) {
      final items = _applySectionFilter(await client.fetchMoreHubItems(widget.hub.id));
      if (items.isEmpty && _items.isNotEmpty) {
        throw StateError('Hub continuation returned no items');
      }
      return ContinuationPage(items: items, totalCount: 1, consumedCount: 1);
    }

    final page = await client.fetchMoreHubItemsPage(widget.hub.id, start: startIndex, size: _pageSize);
    return ContinuationPage(
      items: _applySectionFilter(page.items),
      totalCount: page.totalCount,
      consumedCount: page.items.length,
    );
  }

  void _applyContinuationPage(ContinuationPage<MediaItem> page) {
    if (!mounted) return;
    _replaceItems(_replaceContinuationItems ? List.of(page.items) : (List.of(_items)..addAll(page.items)));
  }

  /// Swap in the merged item list and re-derive the sorted view from it.
  void _replaceItems(List<MediaItem> items) {
    setState(() {
      _items = items;
      _filteredItems = List.of(_items);
    });
    _applySort();
  }

  void _scheduleNextHubPageCheck() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _maybeLoadNextHubPage();
    });
  }

  /// Whether the offset-paged loader has another page to request.
  bool get _canRequestNextHubPage =>
      _usesPaginatedLoader && loadedItems.length < totalSize && !isPaginationLoading && paginationError == null;

  void _maybeLoadNextHubPage() {
    if (!_canRequestNextHubPage || !scrollController.hasClients) return;
    final position = scrollController.position;
    if (position.extentAfter <= position.viewportDimension) {
      _requestNextHubPage();
    }
  }

  void _requestNextHubPage() {
    if (!_canRequestNextHubPage) return;
    ensureIndexLoaded(loadedItems.length, pageSize: _pageSize);
  }

  void _handleGridItemFocusChange(int index, bool hasFocus, {required bool isLastRow}) {
    trackGridItemFocus(index, hasFocus);
    if (hasFocus && isLastRow) _requestNextHubPage();
  }

  /// Reconcile all realized items, including references captured under a cover.
  void _remapFocusToFocusedItem() {
    final indices = <String, int>{for (var i = 0; i < _filteredItems.length; i++) _filteredItems[i].globalKey: i};
    reconcileGridFocusNodes(indices);
  }

  void _handleContinuationStateChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _retryHubContinuation() {
    if (_usesPaginatedLoader) {
      ensureIndexLoaded(loadedItems.length, pageSize: _pageSize);
    } else {
      unawaited(_continuation.retry());
    }
  }

  List<MediaItem> _applySectionFilter(List<MediaItem> items) {
    final sectionFilter = int.tryParse(widget.hub.libraryId ?? '');
    if (sectionFilter == null) return items;
    return items.where((item) => int.tryParse(item.libraryId ?? '') == sectionFilter).toList();
  }

  Future<void> _handleItemRefresh(MediaItem source) async {
    final serverId = source.serverId;
    if (serverId == null) return;

    try {
      final updated = await context.tryGetMediaClientForServer(ServerId(serverId))?.fetchItem(source.id);
      if (updated == null || !mounted) return;
      setState(() {
        final currentItemIndex = _items.indexWhere((item) => item.globalKey == source.globalKey);
        if (currentItemIndex != -1) _items[currentItemIndex] = updated;
        final currentFilteredIndex = _filteredItems.indexWhere((item) => item.globalKey == source.globalKey);
        if (currentFilteredIndex != -1) _filteredItems[currentFilteredIndex] = updated;
      });
      if (_selectedSort != null) _applySort();
    } catch (e) {
      appLogger.d('Item refresh skipped for: ${source.globalKey}', error: e);
    }
  }

  void _handleRemoveFromContinueWatching() {
    widget.onRemoveFromContinueWatching?.call();
    unawaited(_loadMoreItems());
  }

  Object? get _pageLoadError => _usesPaginatedLoader ? paginationError : _continuation.error;
  bool get _isLoadingPage => _usesPaginatedLoader ? isPaginationLoading : _continuation.isLoading;

  @override
  void refresh() {
    _recentBatches.clear();
    _loadMoreItems();
  }

  Widget _heading(BuildContext context) {
    final title = widget.hub.title;
    if (!PlatformDetector.isMobile(context) || !widget.hub.isRecentlyAddedHub) return Text(title);
    // The library name can precede or follow the label, depending on locale.
    final parts = t.discover.recentlyAddedIn(library: '\uFFFC').split('\uFFFC');
    if (parts.length != 2 || !title.startsWith(parts.first) || !title.endsWith(parts.last) ||
        title.length <= parts.first.length + parts.last.length) {
      return Text(title);
    }
    final library = title.substring(parts.first.length, title.length - parts.last.length);
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width - 140),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.discover.recentlyAdded, maxLines: 1, overflow: TextOverflow.ellipsis),
            Text(library, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PrimaryScrollController(
      controller: scrollController,
      child: OverlaySheetHost(
        // Host owns sheet + system back: a back with a sheet open closes it;
        // otherwise focus the app bar first, then pop (handleBackNavigation).
        // canPop preserves the iOS interactive swipe-back.
        canPop: PlatformDetector.isHandheldIOS(context),
        onSystemBack: () {
          if (BackKeyCoordinator.consumeIfHandled()) return;
          if (handleBackNavigation() && mounted) Navigator.pop(context);
        },
        child: Scaffold(
          key: _overlayChildKey,
          body: CustomScrollView(
            primary: true,
            clipBehavior: Clip.none,
            slivers: [
              CustomAppBar(
                title: _heading(context),
                pinned: true,
                actions: buildFocusableAppBarActions(),
                onBackPressed: popFromAppBar,
              ),
              if (_errorMessage != null)
                SliverErrorState(message: _errorMessage!, onRetry: _loadMoreItems)
              else if (_filteredItems.isEmpty && _isLoading)
                LoadingIndicatorBox.sliver
              else if (_filteredItems.isEmpty)
                SliverFillRemaining(child: Center(child: Text(t.hubDetail.noItemsFound)))
              else
                SettingsBuilder(
                  prefs: [
                    SettingsService.viewMode,
                    SettingsService.episodePosterMode,
                    widget.sizePref,
                    SettingsService.tvFullCardLayout,
                    SettingsService.posterDetails,
                  ],
                  builder: (context) {
                    final svc = SettingsService.instance;
                    final viewMode = svc.read(SettingsService.viewMode);
                    final episodePosterMode = PlatformDetector.isMobile(context) && !widget.isInContinueWatching
                        ? EpisodePosterMode.seriesPoster
                        : svc.read(SettingsService.episodePosterMode);
                    final libraryDensity = svc.read(widget.sizePref);
                    final touchPosters = PlatformDetector.isMobile(context) && !widget.usesContinueWatchingAction &&
                        !KidsProfileService.instance.isActiveKids &&
                        _filteredItems.every((item) => item.kind == MediaKind.movie || item.kind == MediaKind.show ||
                            item.kind == MediaKind.episode && item.raw?['recentEpisodes'] != null);
                    final captions = (PlatformDetector.isTV() || touchPosters) && svc.read(SettingsService.posterDetails);
                    final fullCardLayout = touchPosters || captions ||
                        PlatformDetector.isTV() && svc.read(SettingsService.tvFullCardLayout);

                    final hasEpisodes = _filteredItems.any((item) => item.usesWideAspectRatio(episodePosterMode));
                    final hasNonEpisodes = _filteredItems.any((item) => !item.usesWideAspectRatio(episodePosterMode));

                    final isMixedHub = hasEpisodes && hasNonEpisodes;

                    final isEpisodeOnlyHub = hasEpisodes && !hasNonEpisodes;

                    final useWideLayout =
                        episodePosterMode == EpisodePosterMode.episodeThumbnail && (isEpisodeOnlyHub || isMixedHub);

                    final isSquareHub =
                        _filteredItems.isNotEmpty &&
                        _filteredItems.every((item) => item.cardShape(episodePosterMode) == CardShape.square);

                    return MediaCardSliverLayout(
                      viewMode: viewMode,
                      itemCount: _filteredItems.length,
                      findChildIndexCallback: (key) {
                        final id = (key as ValueKey<String>).value;
                        final index = _filteredItems.indexWhere((item) => item.globalKey == id);
                        return index < 0 ? null : index;
                      },
                      density: libraryDensity,
                      padding: const EdgeInsets.all(8),
                      useWideAspectRatio: useWideLayout,
                      fullBleedImage: fullCardLayout,
                      shape: isSquareHub ? CardShape.square : null,
                      itemBuilder: (context, position) {
                        final index = position.index;
                        final item = _filteredItems[index];
                        final focusNode = _focusNodeForIndex(index);

                        Widget card(MediaItem item) => FocusableMediaCard(
                          onTap: widget.isInContinueWatching ? () => unawaited(_openCopy(item)) : null,
                          // Keyed by item, not by slot: a re-sort must move
                          // the element with its item instead of silently
                          // updating it with a different one. Aggregated
                          // hubs mix servers, so the id alone can collide.
                          key: Key(item.globalKey),
                          focusNode: focusNode,
                          item: item,
                          disableScale: position.disableScale,
                          onRefresh: _handleItemRefresh,
                          onRemoveFromContinueWatching: widget.isInContinueWatching
                              ? _handleRemoveFromContinueWatching
                              : null,
                          isInContinueWatching: widget.isInContinueWatching,
                          usesContinueWatchingAction: widget.usesContinueWatchingAction,
                          onNavigateUp: position.isFirstRow ? navigateToAppBar : null,
                          onNavigateDown:
                              _pageLoadError != null && position.index >= position.itemCount - position.columnCount
                              ? _continuationRetryFocusNode.requestFocus
                              : null,
                          onNavigateLeft: position.isGrid && position.isFirstColumn ? () {} : null,
                          onBack: handleBackFromContent,
                          onFocusChange: (hasFocus) => _handleGridItemFocusChange(
                            index,
                            hasFocus,
                            isLastRow: position.index >= position.itemCount - position.columnCount,
                          ),
                          mixedHubContext: isMixedHub,
                          episodePosterModeOverride: episodePosterMode,
                          fullBleedImage: fullCardLayout && position.isGrid,
                          showPosterDetails: captions && position.isGrid,
                          discoveryPoster: touchPosters && widget.hub.id.startsWith('explore:'),
                        );
                        if (!position.isGrid || !widget.hub.isRecentlyAddedHub || item.kind != MediaKind.show ||
                            item.raw?['recentEpisodes'] != null || item.serverId == null) {
                          return card(item);
                        }
                        final client = context.tryGetMediaClientForServer(ServerId(item.serverId!));
                        if (client == null || client is! LatestEpisodeAddedClient) return card(item);
                        return FutureBuilder<List<MediaItem>>(
                          key: Key(item.globalKey),
                          future: _recentBatches.putIfAbsent((client, item.id, item.addedAt),
                              () => _latestBatch(client as LatestEpisodeAddedClient, item)),
                          builder: (_, snapshot) => card(snapshot.hasData
                              ? item.copyWith(raw: {...?item.raw, 'recentEpisodes': snapshot.data!})
                              : item),
                        );
                      },
                    );
                  },
                ),
              if (_filteredItems.isNotEmpty && (_isLoadingPage || _pageLoadError != null))
                ContinuationStatusSliver(
                  error: _pageLoadError,
                  onRetry: _retryHubContinuation,
                  retryFocusNode: _continuationRetryFocusNode,
                  errorContext: widget.hub.title,
                  onNavigateUp: () => _focusNodeForIndex(_filteredItems.length - 1).requestFocus(),
                  onBack: handleBackFromContent,
                ),
              const SliverSystemBottomInset(),
            ],
          ),
        ),
      ),
    );
  }
}
