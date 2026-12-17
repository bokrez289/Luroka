import 'dart:async';

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

import '../focus/focusable_action_bar.dart';
import '../focus/hub_vertical_navigation.dart';
import '../focus/locked_hub_controller.dart';
import '../i18n/strings.g.dart';
import '../providers/seerr_requests_provider.dart';
import '../services/catalog/seerr_catalog_source.dart';
import '../widgets/focusable_list_tile.dart';
import 'search_screen.dart';
import 'seerr_requests_screen.dart';
import '../media/ids.dart';
import '../media/media_hub.dart';
import '../media/media_item.dart';
import '../mixins/debounced_media_search.dart';
import '../mixins/refreshable.dart';
import '../mixins/tab_visibility_aware.dart';
import '../models/catalog/catalog_item.dart';
import '../navigation/main_screen_scope.dart';
import '../providers/catalog_sources_provider.dart';
import '../providers/explore_provider.dart';
import '../providers/home_layout_provider.dart';
import '../services/catalog/catalog_source.dart';
import '../services/settings_service.dart';
import '../utils/platform_detector.dart';
import '../utils/provider_extensions.dart';
import '../widgets/app_icon.dart';
import '../widgets/app_menu.dart';
import '../widgets/catalog_source_logo.dart';
import '../widgets/desktop_app_bar.dart';
import '../widgets/hub_section.dart';
import '../widgets/focusable_media_card.dart';
import '../widgets/focusable_popup_menu_button.dart';
import '../widgets/loading_indicator_box.dart';
import '../widgets/search_input_field.dart';
import '../widgets/settings_builder.dart';
import '../widgets/toolbar_scrim.dart';
import '../widgets/tv_browse_rail.dart';
import '../widgets/tv_spotlight_scaffold.dart';
import 'catalog_search_screen.dart';
import 'libraries/state_messages.dart';
import 'settings/tmdb_settings_screen.dart';
import '../widgets/movie_copy_picker.dart';
import '../utils/media_navigation_helper.dart';
import 'discovery_collections_screen.dart';
import 'discovery_shelves_screen.dart';
import 'mdblist_shelves_screen.dart';
import '../widgets/poster_loading_placeholder.dart';

/// The Explore tab: watchlist + discover rows from the active external
/// catalog source (Trakt). Only mounted when a source is connected (the tab
/// is hidden otherwise, see [NavigationTab.getVisibleTabs]).
///
/// Touch/pointer builds carry an inline search field under the app bar whose
/// results replace the rows while the query is non-empty. TV keeps the
/// toolbar's search action instead: a text field cannot share the spotlight
/// scaffold with the bottom-pinned browse rail and the on-screen keyboard,
/// so that path pushes [CatalogSearchScreen].
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => ExploreScreenState();
}

class ExploreScreenState extends State<ExploreScreen>
    with
        ManualRefreshable,
        FullRefreshable,
        TabVisibilityAware,
        FocusableTab,
        DebouncedMediaSearch<ExploreScreen, MediaItem>
    implements MobileScrollToTop {
  final _mobileScroll = ScrollController();

  @override
  void scrollToTop() {
    if (_mobileScroll.hasClients) {
      unawaited(_mobileScroll.animateTo(0, duration: const Duration(milliseconds: 280), curve: Curves.easeOutCubic));
    }
  }

  late ExploreProvider _explore;
  late CatalogSourcesProvider _sources;
  CatalogSourceId? _activeSourceId;

  /// Per-row focus keys, keyed by hub id so focus memory survives reloads.
  final Map<String, GlobalKey<HubSectionState>> _hubKeysById = {};
  List<GlobalKey<HubSectionState>> _orderedHubKeys = const [];
  final _actionBarKey = GlobalKey<FocusableActionBarState>();
  final _sourceMenuKey = GlobalKey<AppMenuButtonState<CatalogSourceId>>();

  final _tvBrowseRailKey = GlobalKey<TvBrowseRailState>();
  final _hubFocusMemory = HubFocusMemory();
  final TvSpotlightController _spotlight = TvSpotlightController();
  Timer? _previewTimer;
  bool _choosingCopy = false;
  Future<void> _openLibraryTitle(MediaItem item) async {
    if (_choosingCopy) return;
    _choosingCopy = true;
    try {
      final rawCopies = item.raw?['lurokaCopies'];
      final copies = rawCopies is List ? rawCopies.whereType<MediaItem>().toList() : [item];
      final selected = await chooseMovieCopy(context, copies);
      if (!mounted || selected == null) return;
      await navigateToMediaItemDetails(context, selected);
    } finally {
      _choosingCopy = false;
    }
  }

  @override
  String get searchDebugLabel => 'ExploreSearch';

  /// Results take over the page the moment the field holds text: the mixin's
  /// [hasSearched] only flips once a query actually runs, so keying the swap
  /// off that would flash the rows back for the length of every debounce.
  bool get searchIsActive => searchController.text.trim().isNotEmpty;

  @override
  Future<List<MediaItem>> performSearchQuery(String query) async {
    final source = _explore.activeSource;
    if (source == null) return const [];
    final items = await source.search(query);
    final media = [for (final item in items) item.toMediaItem()];
    return _explore.matcher != null ? _explore.librarySearchResults(media) : media;
  }

  Future<void> _toggleLibraryFilter() async {
    final update = _explore.setAvailableOnly(!_explore.availableOnly);
    if (searchIsActive) await runSearch(searchController.text.trim());
    await update;
  }

  @override
  void initState() {
    super.initState();
    _explore = context.read<ExploreProvider>();
    _explore.ensureFresh();
    _sources = context.read<CatalogSourcesProvider>();
    _activeSourceId = _sources.activeSource?.id;
    _sources.addListener(_onActiveSourceChanged);
  }

  /// A live query belongs to the source it was typed against, so a source
  /// switch re-runs it instead of leaving the previous source's results
  /// sitting under the new source's name.
  void _onActiveSourceChanged() {
    final id = _sources.activeSource?.id;
    if (id == _activeSourceId) return;
    _activeSourceId = id;
    if (!mounted) return;
    if (_sources.activeSource is SeerrCatalogSource) {
      searchController.clear();
      return;
    }
    final query = searchController.text.trim();
    if (query.isEmpty) return;
    unawaited(runSearch(query));
  }

  @override
  void manualRefresh() => unawaited(_handleRefresh());

  /// Pull-to-refresh and the toolbar refresh action: re-run the query that is
  /// actually on screen, not the hidden rows behind it.
  Future<void> _handleRefresh() {
    final query = searchController.text.trim();
    if (query.isNotEmpty) return runSearch(query);
    return _explore.load();
  }

  @override
  void fullRefresh() {
    // Clearing routes through the text listener, which resets the search state.
    searchController.clear();
    unawaited(_explore.load());
  }

  @override
  void onTabShown() {
    _explore.setActive(true);
    _explore.ensureFresh();
  }

  @override
  void onTabHidden() => _explore.setActive(false);

  @override
  void dispose() {
    _mobileScroll.dispose();
    _previewTimer?.cancel();
    _sources.removeListener(_onActiveSourceChanged);
    _spotlight.dispose();
    super.dispose();
  }

  @override
  void focusActiveTabIfReady() {
    if (PlatformDetector.isTV()) {
      if (_explore.rowHubs.isNotEmpty) {
        _tvBrowseRailKey.currentState?.requestFocus();
      } else {
        _actionBarKey.currentState?.requestFocusOnFirst();
      }
      return;
    }
    if (searchIsActive) {
      // Never re-open the soft keyboard on a tab switch when results are
      // already there to land on.
      if (searchResults.isNotEmpty) {
        firstResultFocusNode.requestFocus();
      } else {
        searchFocusNode.requestFocus();
      }
      return;
    }
    _orderedHubKeys.firstOrNull?.currentState?.requestFocusFromMemory();
  }

  void _setSpotlightItem(MediaItem item) {
    _spotlight.select(item);
    _previewTimer?.cancel();
    _previewTimer = Timer(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      unawaited(_explore.checkItemAvailability(item));
      unawaited(_explore.enrichPreview(item));
    });
  }

  void _updateHubKeys(List<ExploreRowHub> rowHubs) {
    final liveIds = <String>{for (final rowHub in rowHubs) rowHub.hub.id};
    _hubKeysById.removeWhere((id, _) => !liveIds.contains(id));
    _orderedHubKeys = [
      for (final rowHub in rowHubs) _hubKeysById.putIfAbsent(rowHub.hub.id, GlobalKey<HubSectionState>.new),
    ];
  }

  bool _handleVerticalNavigation(int hubIndex, bool isUp) {
    final keys = _orderedHubKeys;
    return navigateVerticalHubRows(
      hubCount: keys.length,
      hubIndex: hubIndex,
      isUp: isUp,
      onTopBoundary: searchFocusNode.requestFocus,
      requestFocus: (targetIndex) {
        keys[targetIndex].currentState?.requestFocusFromMemory();
      },
    );
  }

  void _navigateToSidebar() {
    MainScreenFocusScope.focusSidebarOf(context);
  }

  FocusableAction _awardsAction({bool compact = false}) => FocusableAction(
    debugLabel: 'DiscoverAwards',
    tooltip: t.awardsCatalog.awards,
    onPressed: _openAwards,
    child: compact
        ? IconButton(
            onPressed: _openAwards,
            tooltip: t.awardsCatalog.awards,
            icon: const Icon(Symbols.emoji_events_rounded),
          )
        : TextButton.icon(
            onPressed: _openAwards,
            icon: const Icon(Symbols.emoji_events_rounded),
            label: Text(t.awardsCatalog.awards),
          ),
  );

  void _openAwards() =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const DiscoveryCollectionsScreen()));

  FocusableAction _customizeAction() => FocusableAction(
    debugLabel: 'CustomizeDiscover',
    tooltip: t.awardsCatalog.chooseShelves,
    onPressed: _openShelfChooser,
    child: TextButton.icon(
      onPressed: _openShelfChooser,
      icon: const Icon(Symbols.tune_rounded),
      label: Text(t.awardsCatalog.customize),
    ),
  );

  void _openShelfChooser() =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const DiscoveryShelvesScreen()));

  FocusableAction _mdblistShelvesAction() => FocusableAction(
    icon: Icons.playlist_add,
    tooltip: t.mdblistShelves.title,
    onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const MdblistShelvesScreen())),
  );

  static IconData _rowIcon(CatalogRowId? row) => switch (row) {
    null => Symbols.thumb_up_rounded,
    CatalogRowId.watchlist => Symbols.bookmark_rounded,
    CatalogRowId.recommendedMovies ||
    CatalogRowId.recommendedShows ||
    CatalogRowId.suggestedAnime => Symbols.thumb_up_rounded,
    CatalogRowId.trendingMovies ||
    CatalogRowId.trendingShows ||
    CatalogRowId.trendingAnime ||
    CatalogRowId.airingAnime ||
    CatalogRowId.trending => Symbols.trending_up_rounded,
    CatalogRowId.popularMovies || CatalogRowId.popularShows || CatalogRowId.popularAnime => Symbols.whatshot_rounded,
    CatalogRowId.upcomingMovies || CatalogRowId.upcomingShows => Symbols.event_upcoming_rounded,
  };

  List<AppMenuEntry<CatalogSourceId>> _sourceMenuEntries(CatalogSourcesProvider sources, CatalogSource active) => [
    for (final source in sources.connectedSources)
      AppMenuItem<CatalogSourceId>(
        value: source.id,
        leading: CatalogSourceLogo(source.id),
        label: source.displayName,
        selected: source.id == active.id,
      ),
  ];

  Widget _buildSourceSwitcher(
    CatalogSourcesProvider sources,
    CatalogSource active, {
    TextStyle? textStyle,
    AppMenuAnchorAlignment anchorAlignment = AppMenuAnchorAlignment.start,
    bool parentOwnsFocus = false,
  }) {
    final trigger = Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        mainAxisSize: .min,
        children: [
          CatalogSourceLogo(active.id, size: 22),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              active.displayName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textStyle ?? Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const SizedBox(width: 4),
          const AppIcon(Symbols.arrow_drop_down_rounded, fill: 1, size: 24),
        ],
      ),
    );
    if (parentOwnsFocus) {
      return AppMenuButton<CatalogSourceId>(
        key: _sourceMenuKey,
        tooltip: t.explore.selectSource,
        anchorAlignment: anchorAlignment,
        onSelected: (id) => unawaited(sources.setActiveSource(id)),
        entriesBuilder: (context) => _sourceMenuEntries(sources, active),
        child: trigger,
      );
    }
    return FocusablePopupMenuButton<CatalogSourceId>(
      menuKey: _sourceMenuKey,
      tooltip: t.explore.selectSource,
      semanticLabel: t.explore.selectSource,
      semanticValue: active.displayName,
      anchorAlignment: anchorAlignment,
      onSelected: (id) => unawaited(sources.setActiveSource(id)),
      itemBuilder: (context) => _sourceMenuEntries(sources, active),
      child: trigger,
    );
  }

  /// App-bar title: the active source name, as a switcher dropdown when more
  /// than one source is connected (mirrors the libraries dropdown).
  Widget _buildTitle(CatalogSourcesProvider sources) {
    final active = sources.activeSource;
    if (active == null) return Text(t.explore.title);
    if (sources.connectedSources.length < 2) {
      if (PlatformDetector.isMobile(context)) return Text(t.lurokaDiscovery.title);
      return Text('${t.lurokaDiscovery.title} · ${active.displayName}');
    }
    return _buildSourceSwitcher(sources, active);
  }

  @override
  Widget build(BuildContext context) {
    final explore = context.watch<ExploreProvider>();
    final sources = context.watch<CatalogSourcesProvider>();
    final requestsConnected = context.select<SeerrRequestsProvider?, bool>((requests) => requests?.connected ?? false);
    final rowHubs = explore.rowHubs;
    _updateHubKeys(rowHubs);

    // The TV toolbar must remain mounted for loading, error, and empty
    // sources so users can always switch away from a source with no rows.
    if (PlatformDetector.isTV()) {
      return SettingsBuilder(
        prefs: const [
          SettingsService.hideSpoilers,
          SettingsService.libraryDensity,
          SettingsService.episodePosterMode,
          SettingsService.posterDetails,
        ],
        builder: (context) => _buildTvContent(rowHubs, sources),
      );
    }

    // One header mode for every state. Flipping floating/pinned between the
    // loading/empty scroll view and the content scroll view swaps the
    // SliverPersistentHeader variant (a different element type), which
    // reparents the GlobalKey'd action bar into a header that builds its
    // children during performLayout — and if a tooltip overlay is showing at
    // that moment (hover on refresh), its OverlayPortal re-activation
    // mutates the render tree mid-layout and asserts. Floating behaves
    // identically to pinned over the non-scrolling state widgets, so nothing
    // is lost by unifying.
    final tablet = PlatformDetector.isMobile(context) && PlatformDetector.isTablet(context);
    final activeSource = sources.activeSource;
    final sourceInToolbar = tablet && activeSource != null && sources.connectedSources.length > 1;
    Widget appBar() => DesktopSliverAppBar(
      title: sourceInToolbar ? Text(t.lurokaDiscovery.title) : _buildTitle(sources),
      pinned: false,
      floating: true,
      snap: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      scrolledUnderElevation: 0,
      actions: [
        FocusableActionBar(
          key: _actionBarKey,
          onNavigateDown: searchFocusNode.requestFocus,
          actions: [
            if (requestsConnected) _myRequestsAction(),
            if (sources.mdblistSource != null && context.read<HomeLayoutProvider?>()?.profileId != null)
              _mdblistShelvesAction(),
            if (sources.activeSource?.id == CatalogSourceId.cinemeta ||
                sources.activeSource?.id == CatalogSourceId.tmdb)
              _awardsAction(compact: PlatformDetector.isMobile(context)),
            if (explore.customizableShelves && MediaQuery.sizeOf(context).width >= 600) _customizeAction(),
            if (!_explore.libraryOnly && _explore.matcher != null)
              FocusableAction(
                icon: _explore.availableOnly ? Icons.filter_alt : Icons.filter_alt_outlined,
                tooltip: _explore.availableOnly ? t.lurokaDiscovery.allTitles : t.lurokaDiscovery.filterOwned,
                onPressed: _toggleLibraryFilter,
              ),
            FocusableAction(
              icon: Symbols.settings_rounded,
              tooltip: t.lurokaDiscovery.configure,
              onPressed: () =>
                  Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const TmdbSettingsScreen())),
            ),
            FocusableAction(icon: Symbols.refresh_rounded, tooltip: t.common.refresh, onPressed: manualRefresh),
          ],
        ),
      ],
    );

    // The field sits in every state, so the sliver list keeps one shape and
    // search stays reachable while the rows are loading, empty, or failed.
    final sharedSeerrSearch = activeSource is SeerrCatalogSource;
    Widget searchField() => SliverToBoxAdapter(
      child: sharedSeerrSearch
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FocusableListTile(
                focusNode: searchFocusNode,
                leading: const Icon(Symbols.search_rounded),
                title: Text(t.explore.searchHint(source: activeSource.displayName)),
                onTap: _openSeerrSearch,
              ),
            )
          : SearchInputField(
              controller: searchController,
              focusNode: searchFocusNode,
              debugLabel: searchDebugLabel,
              hintText: t.explore.searchHint(source: activeSource?.displayName ?? ''),
              onNavigateLeft: _navigateToSidebar,
              onNavigateDown: _searchFieldDownTarget(),
              onEditingComplete: handleSearchSubmit,
            ),
    );

    Widget scroll(List<Widget> body) => CustomScrollView(
      controller: _mobileScroll,
      // Android clamping physics won't start a drag on non-filling
      // content, killing pull-to-refresh in the loading/empty/error
      // states without this.
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        appBar(),
        if (sourceInToolbar)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 4),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Material(
                  color: Theme.of(context).colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    child: _buildSourceSwitcher(sources, activeSource),
                  ),
                ),
              ),
            ),
          ),
        searchField(),
        ...body,
      ],
    );

    Widget content;
    if (!sharedSeerrSearch && searchIsActive) {
      content = scroll([_buildSearchResults()]);
    } else if (rowHubs.isEmpty && explore.isLoading) {
      content = scroll([
        if (PlatformDetector.isMobile(context))
          const PosterLoadingSliver()
        else
          const SliverFillRemaining(child: Center(child: CircularProgressIndicator())),
      ]);
    } else if (rowHubs.isEmpty && explore.state == ExploreLoadState.error) {
      content = scroll([
        SliverFillRemaining(
          child: ErrorStateWidget(
            message: explore.errorMessage ?? t.explore.emptyTitle,
            icon: Symbols.error_outline_rounded,
            onRetry: () => unawaited(_explore.load()),
          ),
        ),
      ]);
    } else if (rowHubs.isEmpty) {
      content = scroll([
        SliverFillRemaining(
          child: EmptyStateWidget(
            message: t.explore.emptyMessage(source: explore.activeSource?.displayName ?? ''),
            icon: Symbols.explore_rounded,
          ),
        ),
      ]);
    } else {
      content = scroll([
        for (var i = 0; i < rowHubs.length; i++)
          SliverToBoxAdapter(
            child: Padding(
              padding: PlatformDetector.isMobile(context) ? const EdgeInsets.fromLTRB(16, 4, 16, 14) : EdgeInsets.zero,
              child: HubSection(
                key: _orderedHubKeys[i],
                hub:
                    PlatformDetector.isMobile(context) &&
                        sources.activeSource?.id == CatalogSourceId.tmdb &&
                        (rowHubs[i].row == CatalogRowId.trendingMovies || rowHubs[i].row == CatalogRowId.trendingShows)
                    ? rowHubs[i].hub.copyWith(title: ExploreProvider.rowTitle(rowHubs[i].row!))
                    : rowHubs[i].hub,
                totalResults: rowHubs[i].totalResults,
                focusMemory: _hubFocusMemory,
                icon: _rowIcon(rowHubs[i].row),
                showHeaderIcon: !PlatformDetector.isMobile(context),
                inset: PlatformDetector.isMobile(context),
                streamingHome: PlatformDetector.isMobile(context),
                onItemTap: _explore.libraryOnly ? (item) => unawaited(_openLibraryTitle(item)) : null,
                loadMoreItems: rowHubs[i].hub.more ? () => _explore.loadAllForHub(rowHubs[i]) : null,
                onVerticalNavigation: (isUp) => _handleVerticalNavigation(i, isUp),
                onNavigateUp: i == 0 ? searchFocusNode.requestFocus : null,
                onNavigateToSidebar: _navigateToSidebar,
              ),
            ),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: 16)),
      ]);
    }

    return Scaffold(
      body: RefreshIndicator(onRefresh: _handleRefresh, child: content),
    );
  }

  /// DOWN out of the field: the first result when there is one to land on,
  /// otherwise the first shelf behind the (empty) query.
  VoidCallback? _searchFieldDownTarget() {
    if (searchIsActive) {
      return searchResults.isNotEmpty && !isSearching ? firstResultFocusNode.requestFocus : null;
    }
    final first = _orderedHubKeys.firstOrNull;
    if (first == null) return null;
    return () => first.currentState?.requestFocusFromMemory();
  }

  Widget _buildSearchResults() {
    if (isSearching) return LoadingIndicatorBox.sliver;
    if (lastSearchFailed) {
      return SliverFillRemaining(
        child: StateMessageWidget(message: t.explore.searchFailed, icon: Symbols.error_rounded, iconSize: 80),
      );
    }
    // The debounce window right after the field goes from empty to typed: no
    // query has run yet, so there is nothing truthful to show.
    if (!hasSearched) return const SliverToBoxAdapter(child: SizedBox.shrink());
    if (searchResults.isEmpty) {
      return SliverFillRemaining(
        child: StateMessageWidget(
          message: t.explore.searchEmpty(query: lastSearchedQuery),
          icon: Symbols.search_off_rounded,
          iconSize: 80,
        ),
      );
    }
    return buildResultsSliver((context, index) {
      final item = searchResults[index];
      return FocusableMediaCard(
        key: Key(item.globalKey),
        item: item,
        viewModeOverride: ViewMode.list,
        disableScale: true,
        focusNode: index == 0 ? firstResultFocusNode : null,
        onNavigateLeft: _navigateToSidebar,
        onNavigateUp: index == 0 ? searchFocusNode.requestFocus : null,
      );
    });
  }

  ExploreRowHub? _rowForHub(MediaHub hub) {
    for (final rowHub in _explore.rowHubs) {
      if (rowHub.hub.id == hub.id) return rowHub;
    }
    return null;
  }

  Widget _buildTvToolbar(CatalogSourcesProvider sources) {
    final active = sources.activeSource;
    final foregroundColor = Theme.of(context).colorScheme.onSurface;

    return ToolbarScrim(
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 24),
              child: Text(
                _explore.checkingAvailability
                    ? t.lurokaDiscovery.checking
                    : _explore.availabilityIncomplete
                    ? t.lurokaDiscovery.availabilityUnknown
                    : t.lurokaDiscovery.title,
                style: Theme.of(context).textTheme.titleMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          FocusableActionBar(
            key: _actionBarKey,
            onNavigateLeft: _navigateToSidebar,
            onNavigateDown: _tvBrowseRailKey.currentState?.requestFocus,
            onBack: _navigateToSidebar,
            spacing: 4,
            actions: [
              if (context.read<SeerrRequestsProvider?>()?.connected == true) _myRequestsAction(),
              if (sources.mdblistSource != null && context.read<HomeLayoutProvider?>()?.profileId != null)
                _mdblistShelvesAction(),
              if (active?.id == CatalogSourceId.cinemeta || active?.id == CatalogSourceId.tmdb) _awardsAction(),
              if (_explore.customizableShelves) _customizeAction(),
              if (active != null && sources.connectedSources.length > 1)
                FocusableAction(
                  debugLabel: 'ExploreSourceSwitcher',
                  onPressed: () => _sourceMenuKey.currentState?.showButtonMenu(focusFirstItem: true),
                  child: _buildSourceSwitcher(
                    sources,
                    active,
                    textStyle: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(color: foregroundColor, fontWeight: .w600),
                    anchorAlignment: AppMenuAnchorAlignment.end,
                    parentOwnsFocus: true,
                  ),
                ),
              if (!_explore.libraryOnly && _explore.matcher != null)
                FocusableAction(
                  tooltip: _explore.availableOnly ? t.lurokaDiscovery.allTitles : t.lurokaDiscovery.filterOwned,
                  onPressed: _toggleLibraryFilter,
                  child: Text(
                    _explore.availableOnly ? t.lurokaDiscovery.filterOwned : t.lurokaDiscovery.allTitles,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(color: foregroundColor),
                  ),
                ),
              FocusableAction(
                icon: Symbols.settings_rounded,
                tooltip: t.lurokaDiscovery.configure,
                iconColor: foregroundColor,
                onPressed: () =>
                    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const TmdbSettingsScreen())),
              ),
              if (active != null && !_explore.libraryOnly)
                FocusableAction(
                  icon: Symbols.search_rounded,
                  iconColor: foregroundColor,
                  tooltip: t.common.search,
                  onPressed: active is SeerrCatalogSource
                      ? _openSeerrSearch
                      : () => Navigator.of(
                          context,
                        ).push(MaterialPageRoute<void>(builder: (_) => CatalogSearchScreen(source: active))),
                ),
              FocusableAction(
                icon: Symbols.refresh_rounded,
                iconColor: foregroundColor,
                tooltip: t.common.refresh,
                onPressed: () => unawaited(_explore.load()),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTvContent(List<ExploreRowHub> rowHubs, CatalogSourcesProvider sources) {
    final tvHubs = [for (final rowHub in rowHubs) rowHub.hub];
    return TvSpotlightScaffold(
      discoveryPresentation: true,
      hubs: tvHubs,
      spotlightListenable: _spotlight,
      resolveSpotlight: () => _spotlight.resolve(tvHubs),
      resolveClient: (spotlight) => context.tryGetMediaClientForServer(serverIdOrNull(spotlight?.serverId)),
      foreground: Stack(
        fit: StackFit.expand,
        clipBehavior: Clip.none,
        children: [
          if (tvHubs.isEmpty && _explore.isLoading)
            const Center(child: CircularProgressIndicator())
          else if (tvHubs.isEmpty && _explore.state == ExploreLoadState.error)
            Center(
              child: ErrorStateWidget(
                message: _explore.errorMessage ?? t.explore.emptyTitle,
                icon: Symbols.error_outline_rounded,
                onRetry: () => unawaited(_explore.load()),
              ),
            )
          else if (tvHubs.isEmpty)
            Center(
              child: EmptyStateWidget(
                message: _explore.checkingAvailability
                    ? t.lurokaDiscovery.checking
                    : _explore.availableOnly
                    ? t.lurokaDiscovery.noAvailable
                    : t.explore.emptyMessage(source: _explore.activeSource?.displayName ?? ''),
                icon: Symbols.explore_rounded,
              ),
            ),
          if (tvHubs.isNotEmpty)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: TvBrowseRail(
                key: _tvBrowseRailKey,
                hubs: tvHubs,
                focusMemory: _hubFocusMemory,
                iconForHub: (hub, _) => _rowIcon(_rowForHub(hub)?.row),
                onFocusedItemChanged: _setSpotlightItem,
                onActivateItem: _explore.libraryOnly
                    ? (_, item) async {
                        await _openLibraryTitle(item);
                        return true;
                      }
                    : null,
                cinemaArtworkForHub:
                    _explore.libraryOnly && !SettingsService.instance.read(SettingsService.posterDetails)
                    ? (_) => true
                    : null,
                fullCardLayoutOverride: !SettingsService.instance.read(SettingsService.posterDetails),
                libraryPosterCaptions: SettingsService.instance.read(SettingsService.posterDetails),
                loadMoreItems: (hub) {
                  final rowHub = _rowForHub(hub);
                  return rowHub == null ? () => Future.value(hub.items) : () => _explore.loadAllForHub(rowHub);
                },
                onNavigateUp: _actionBarKey.currentState?.requestFocusOnFirst,
                onNavigateToSidebar: _navigateToSidebar,
                onBack: _navigateToSidebar,
                tallPosterScale: 0.85,
                widePosterScale: 0.85,
              ),
            ),
          TvToolbarOverlay(child: _buildTvToolbar(sources)),
        ],
      ),
    );
  }

  FocusableAction _myRequestsAction() => FocusableAction(
    icon: Icons.receipt_long_rounded,
    tooltip: t.seerr.myRequests,
    onPressed: () => openSeerrRequests(context),
  );

  void _openSeerrSearch() {
    if (context.read<CatalogSourcesProvider>().seerrSource == null) return;
    unawaited(Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const SearchScreen(seerrOnly: true))));
  }
}
