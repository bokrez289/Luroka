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
import '../media/catalog_item_ref.dart';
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
import '../widgets/tv_header.dart';
import '../widgets/tv_browse_rail.dart';
import '../widgets/tv_edge_menu.dart';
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
import '../widgets/touch_spotlight.dart';
import '../widgets/touch_poster_options.dart';
import '../widgets/focusable_tab_chip.dart';
import '../media/media_item_types.dart';
import '../models/catalog/catalog_metadata.dart';
import '../widgets/seerr_request_sheet.dart';

enum _DiscoverSection { trending, movies, shows, upcoming }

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
  const ExploreScreen({super.key, this.dockActions});

  final GlobalKey<ExploreTvActionsState>? dockActions;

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
  final _standaloneActions = GlobalKey<ExploreTvActionsState>();
  final _activeShelf = ValueNotifier<String?>(null);
  final _hubFocusMemory = HubFocusMemory();
  final TvSpotlightController _spotlight = TvSpotlightController();
  Timer? _previewTimer;
  _DiscoverSection _section = _DiscoverSection.trending;
  int _page = 0;
  String? _featuredKey;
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
    _section = _DiscoverSection.trending;
    _page = 0;
    _featuredKey = null;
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
  void onTabHidden() {
    _previewTimer?.cancel();
    _featuredKey = null;
    _explore.setActive(false);
  }

  @override
  void dispose() {
    _mobileScroll.dispose();
    _activeShelf.dispose();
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
        _focusTvActions();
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
    _loadPreview(item);
  }

  void _loadPreview(MediaItem item) {
    _previewTimer?.cancel();
    if (!TickerMode.valuesOf(context).enabled) return;
    _previewTimer = Timer(const Duration(milliseconds: 350), () {
      if (!mounted ||
          !TickerMode.valuesOf(context).enabled ||
          item.catalogItem?.source != _activeSourceId && !_explore.libraryOnly) {
        return;
      }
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

  static List<AppMenuEntry<CatalogSourceId>> _sourceMenuEntries(CatalogSourcesProvider sources, CatalogSource active) =>
      [
        for (final source in sources.connectedSources)
          AppMenuItem<CatalogSourceId>(
            value: source.id,
            leading: CatalogSourceLogo(source.id),
            label: source.displayName,
            selected: source.id == active.id,
          ),
      ];

  static Widget _buildSourceSwitcher(
    BuildContext context,
    GlobalKey<AppMenuButtonState<CatalogSourceId>> menuKey,
    CatalogSourcesProvider sources,
    CatalogSource active, {
    TextStyle? textStyle,
    AppMenuAnchorAlignment anchorAlignment = AppMenuAnchorAlignment.start,
    bool parentOwnsFocus = false,
    bool compact = false,
  }) {
    final trigger = Container(
      padding: EdgeInsets.symmetric(horizontal: compact ? 4 : 8, vertical: 4),
      child: Row(
        mainAxisSize: .min,
        children: [
          if (!compact) ...[
            CatalogSourceLogo(active.id, size: 22),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Text(
              active.displayName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textStyle ?? Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const SizedBox(width: 4),
          AppIcon(Symbols.arrow_drop_down_rounded, fill: 1, size: compact ? 18 : 24),
        ],
      ),
    );
    if (parentOwnsFocus) {
      return AppMenuButton<CatalogSourceId>(
        key: menuKey,
        tooltip: t.explore.selectSource,
        anchorAlignment: anchorAlignment,
        onSelected: (id) => unawaited(sources.setActiveSource(id)),
        entriesBuilder: (context) => _sourceMenuEntries(sources, active),
        child: trigger,
      );
    }
    return FocusablePopupMenuButton<CatalogSourceId>(
      menuKey: menuKey,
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
    return _buildSourceSwitcher(context, _sourceMenuKey, sources, active);
  }

  Future<void> _playFeatured(MediaItem item) async {
    if (_choosingCopy) return;
    _choosingCopy = true;
    try {
      final copies = _explore.playableCopies(item);
      if (copies.isEmpty) return;
      final choice = await chooseMovieCopy(context, copies);
      if (!mounted || choice == null) return;
      await playFeaturedVideo(
        context,
        choice,
        resolveClient: () {
          if (!_explore.playableCopies(item).any((copy) => copy.globalKey == choice.globalKey)) return null;
          return context.getMediaClientForItemOrNull(choice);
        },
      );
    } finally {
      _choosingCopy = false;
    }
  }

  Widget _feature(MediaItem item) {
    final preview = _explore.tvPreview(item);
    final catalog = preview.catalogItem;
    final source = _sources.activeSource;
    final state = catalog?.serverState;
    final playable = _explore.playableCopies(item).isNotEmpty;
    final request =
        !playable &&
        source is SeerrCatalogSource &&
        catalog != null &&
        catalog.ids.tmdb != null &&
        preview.raw?['lurokaRequestable'] == true &&
        state?.request == null &&
        state?.request4k == null &&
        state?.availability != CatalogAvailability.available &&
        state?.availability4k != CatalogAvailability.available;
    return TouchSpotlight(
      item: preview,
      client: item.isCatalogItem ? null : context.getMediaClientForItemOrNull(item),
      centered: true,
      status: TvSpotlightScaffold.touchStatus(context, preview, centered: !PlatformDetector.isLandscapeTablet(context)),
      onPlay: playable ? () => _playFeatured(item) : null,
      onRequest: request
          ? () async {
              if (!identical(source, _sources.activeSource) || !source.canRequest(catalog.kind)) return;
              await showSeerrRequestSheet(
                context,
                source: source,
                kind: catalog.kind,
                tmdbId: catalog.ids.tmdb!,
                title: catalog.title,
                alreadyRequested: false,
                availabilityItem: catalog,
              );
              if (mounted && identical(source, _sources.activeSource)) await _explore.load();
            }
          : null,
      onDetails: () async {
        if (!identical(source, _sources.activeSource)) return;
        if (_explore.libraryOnly) {
          await _openLibraryTitle(item);
        } else {
          await navigateToMediaItemDetails(context, item);
        }
      },
    );
  }

  Widget _carousel(List<MediaItem> picks, _DiscoverSection section) {
    final page = _page.clamp(0, picks.length - 1);
    final selected = picks[page];
    if (_featuredKey != selected.globalKey && TickerMode.valuesOf(context).enabled) {
      _featuredKey = selected.globalKey;
      _loadPreview(selected);
    }
    final size = MediaQuery.sizeOf(context);
    final wide = PlatformDetector.isLandscapeTablet(context);
    return Column(
      children: [
        SizedBox(
          height:
              (wide ? size.height * .45 : size.width * .80).clamp(265.0, 420.0) +
              (MediaQuery.textScalerOf(context).scale(16) - 16).clamp(0, 24) * 5,
          child: PageView.builder(
            key: ValueKey((_activeSourceId, section)),
            itemCount: picks.length,
            onPageChanged: (index) => setState(() => _page = index),
            itemBuilder: (_, i) => _feature(picks[i]),
          ),
        ),
        if (picks.length > 1)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (int i = 0; i < picks.length; i++)
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 6),
                  height: 5,
                  width: i == page ? 18 : 5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: i == page ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.outline,
                  ),
                ),
            ],
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final explore = context.watch<ExploreProvider>();
    final sources = context.watch<CatalogSourcesProvider>();
    final requestsConnected = context.select<SeerrRequestsProvider?, bool>((requests) => requests?.connected ?? false);
    final mobile = PlatformDetector.isMobile(context);
    final all = explore.rowHubs;
    final sections = {
      _DiscoverSection.trending: all,
      if (mobile) ...{
        _DiscoverSection.movies: all
            .where(
              (r) => const {
                CatalogRowId.trendingMovies,
                CatalogRowId.popularMovies,
                CatalogRowId.recommendedMovies,
              }.contains(r.row),
            )
            .toList(),
        _DiscoverSection.shows: all
            .where(
              (r) => const {
                CatalogRowId.trendingShows,
                CatalogRowId.popularShows,
                CatalogRowId.recommendedShows,
              }.contains(r.row),
            )
            .toList(),
        _DiscoverSection.upcoming: all
            .where((r) => const {CatalogRowId.upcomingMovies, CatalogRowId.upcomingShows}.contains(r.row))
            .toList(),
      },
    }..removeWhere((_, rows) => rows.isEmpty);
    final section = sections.containsKey(_section) ? _section : _DiscoverSection.trending;
    final rowHubs = sections[section] ?? all;
    _updateHubKeys(rowHubs);

    // The TV toolbar must remain mounted for loading, error, and empty
    // sources so users can always switch away from a source with no rows.
    if (PlatformDetector.isTV()) {
      return SettingsBuilder(
        prefs: const [
          SettingsService.hideSpoilers,
          SettingsService.discoverPosterSize,
          SettingsService.episodePosterMode,
          SettingsService.posterDetails,
        ],
        builder: (context) => _buildTvContent(rowHubs),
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
    final tablet = PlatformDetector.isLandscapeTablet(context);
    final activeSource = sources.activeSource;
    final sharedSeerrSearch = activeSource is SeerrCatalogSource;
    Widget appBar() => DesktopSliverAppBar(
      title: mobile
          ? Text(t.lurokaDiscovery.title, maxLines: 1, overflow: TextOverflow.ellipsis)
          : _buildTitle(sources),
      pinned: false,
      floating: true,
      snap: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      scrolledUnderElevation: 0,
      actions: [
        if (mobile)
          ExploreTvActions(
            onLeft: _navigateToSidebar,
            onDown: searchFocusNode.requestFocus,
            onSearch: sharedSeerrSearch ? () => _openCatalogSearch(activeSource) : null,
            onRefresh: manualRefresh,
          )
        else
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
    Widget searchField() => SliverToBoxAdapter(
      child: sharedSeerrSearch
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FocusableListTile(
                focusNode: searchFocusNode,
                leading: const Icon(Symbols.search_rounded),
                title: Text(t.explore.searchHint(source: activeSource.displayName)),
                onTap: () => _openCatalogSearch(activeSource),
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
      slivers: [appBar(), if (!mobile || !sharedSeerrSearch) searchField(), ...body],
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
      final picks = mobile
          ? rowHubs.expand((row) => row.hub.items).where((item) => item.isMovie || item.isShow).take(5).toList()
          : <MediaItem>[];
      content = scroll([
        if (picks.isNotEmpty) SliverToBoxAdapter(child: _carousel(picks, section)),
        if (sections.length > 1)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: TabChipStrip(
                children: [
                  for (final tab in sections.keys)
                    FocusableTabChip(
                      key: ValueKey('discover_${tab.name}'),
                      editorial: true,
                      label: switch (tab) {
                        _DiscoverSection.trending => t.explore.rows.trending,
                        _DiscoverSection.movies => t.studios.movies,
                        _DiscoverSection.shows => t.downloads.tvShows,
                        _DiscoverSection.upcoming => t.explore.rows.comingSoon,
                      },
                      isSelected: section == tab,
                      onSelect: () => setState(() {
                        if (tab != section) _page = 0;
                        _section = tab;
                      }),
                    ),
                ],
              ),
            ),
          ),
        for (var i = 0; i < rowHubs.length; i++)
          SliverToBoxAdapter(
            child: Padding(
              padding: PlatformDetector.isMobile(context) ? const EdgeInsets.fromLTRB(16, 4, 16, 14) : EdgeInsets.zero,
              child: HubSection(
                sizePref: SettingsService.discoverPosterSize,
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
                streamingHome: false,
                compactHomeHeader: mobile,
                hideHeading:
                    mobile &&
                    i == 0 &&
                    sections.length > 1 &&
                    rowHubs[i].row == CatalogRowId.trending &&
                    rowHubs[i].totalResults == null &&
                    !rowHubs[i].hub.more,
                maxPosterHeight: tablet ? MediaQuery.sizeOf(context).height * .34 : null,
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

  void _focusTvActions() => (widget.dockActions ?? _standaloneActions).currentState?.focusFirst();

  bool openTvSearch() {
    if (TvEdgeMenuHost.openSearch(context)) return true;
    unawaited(_openGlobalSearch());
    return true;
  }

  Future<void> _openGlobalSearch() async {
    final previous = FocusManager.instance.primaryFocus;
    await Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (context) => SearchScreen(onBack: () => unawaited(Navigator.of(context).maybePop())),
    ));
    if (!mounted) return;
    if (previous?.context?.mounted == true && previous!.canRequestFocus) previous.requestFocus();
    MainScreenFocusScope.of(context, listen: false)?.onSearchClosed?.call();
  }

  void browseActiveShelf() => _tvBrowseRailKey.currentState?.browseActiveShelf();

  Widget _shelfHeading(List<ExploreRowHub> rows) {
    final colors = Theme.of(context).colorScheme;
    return ValueListenableBuilder<String?>(
      valueListenable: _activeShelf,
      builder: (context, id, _) {
        final index = rows.indexWhere((row) => row.hub.id == id).clamp(0, rows.length - 1);
        final current = rows[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: TvHeader.inset, vertical: 6),
          child: Row(
            children: [
              Icon(_rowIcon(current.row), color: colors.primary, size: 19),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  current.hub.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
              if (rows.length > 1) ...[
                const SizedBox(width: 12),
                Text(
                  '${index + 1} / ${rows.length}',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: colors.onSurfaceVariant),
                ),
                const SizedBox(width: 6),
                Icon(
                  index == 0
                      ? Icons.keyboard_arrow_down
                      : index == rows.length - 1
                      ? Icons.keyboard_arrow_up
                      : Icons.unfold_more,
                  size: 19,
                  color: colors.onSurfaceVariant,
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildTvContent(List<ExploreRowHub> rowHubs) {
    final tvHubs = [for (final rowHub in rowHubs) rowHub.hub];
    return TvSpotlightScaffold(
      discoveryPresentation: true,
      hubs: tvHubs,
      spotlightListenable: _spotlight,
      resolveSpotlight: () {
        final item = _spotlight.resolve(tvHubs);
        return item == null ? null : _explore.tvPreview(item);
      },
      resolveClient: (spotlight) => context.tryGetMediaClientForServer(serverIdOrNull(spotlight?.serverId)),
      foreground: Stack(
        fit: StackFit.expand,
        clipBehavior: Clip.none,
        children: [
          if (tvHubs.isNotEmpty && (_explore.checkingAvailability || _explore.availabilityIncomplete))
            PositionedDirectional(
              end: TvHeader.inset,
              top: TvHeader.height,
              child: Text(
                _explore.checkingAvailability ? t.lurokaDiscovery.checking : t.lurokaDiscovery.availabilityUnknown,
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ),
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
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _shelfHeading(rowHubs),
                  TvBrowseRail(
                    sizePref: SettingsService.discoverPosterSize,
                    key: _tvBrowseRailKey,
                    discoveryPresentation: true,
                    onActiveHubChanged: (hub, _) => _activeShelf.value = hub.id,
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
                    cinemaArtworkForHub: (_) => true,
                    fullCardLayoutOverride: true,
                    libraryPosterCaptions: SettingsService.instance.read(SettingsService.posterDetails),
                    loadMoreItems: (hub) {
                      final rowHub = _rowForHub(hub);
                      return rowHub == null ? () => Future.value(hub.items) : () => _explore.loadAllForHub(rowHub);
                    },
                    onNavigateUp: _focusTvActions,
                    onNavigateToSidebar: _navigateToSidebar,
                    onBack: _navigateToSidebar,
                    tallPosterScale: 0.85,
                    widePosterScale: 0.85,
                  ),
                ],
              ),
            ),
          if (widget.dockActions == null)
            TvToolbarOverlay(
              child: Row(
                children: [
                  const SizedBox(width: TvHeader.inset),
                  Expanded(child: Text(t.lurokaDiscovery.title, style: Theme.of(context).textTheme.titleMedium)),
                  ExploreTvActions(
                    key: _standaloneActions,
                    onLeft: _navigateToSidebar,
                    onDown: () => _tvBrowseRailKey.currentState?.requestFocus(),
                    onSearch: openTvSearch,
                    onBrowseAll: browseActiveShelf,
                    onBack: _navigateToSidebar,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  FocusableAction _myRequestsAction() => FocusableAction(
    icon: Icons.receipt_long_rounded,
    tooltip: t.seerr.myRequests,
    onPressed: () => openSeerrRequests(context),
  );

  Future<void> _openCatalogSearch(CatalogSource source) async {
    if (source is SeerrCatalogSource && context.read<CatalogSourcesProvider>().seerrSource == null) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            source is SeerrCatalogSource ? const SearchScreen(seerrOnly: true) : CatalogSearchScreen(source: source),
      ),
    );
    if (mounted) MainScreenFocusScope.of(context, listen: false)?.onSearchClosed?.call();
  }
}

/// Shares the shell's navigation row, including when a source has no titles.
class ExploreTvActions extends StatefulWidget {
  const ExploreTvActions({
    super.key,
    required this.onLeft,
    required this.onDown,
    this.onBrowseAll,
    this.onRefresh,
    this.onRight,
    this.onSearch,
    this.onBack,
  });

  final VoidCallback onLeft, onDown;
  final VoidCallback? onBrowseAll, onRefresh;
  final VoidCallback? onRight, onSearch, onBack;

  @override
  State<ExploreTvActions> createState() => ExploreTvActionsState();
}

class ExploreTvActionsState extends State<ExploreTvActions> {
  final _bar = GlobalKey<FocusableActionBarState>();
  final _source = GlobalKey<AppMenuButtonState<CatalogSourceId>>();
  final _more = GlobalKey<AppMenuButtonState<VoidCallback>>();

  void focusFirst() => _bar.currentState?.requestFocusOnFirst();
  void focusLast() {
    final bar = _bar.currentState;
    if (bar != null) bar.getFocusNode(bar.widget.actions.length - 1)?.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final sources = context.watch<CatalogSourcesProvider>();
    final active = sources.activeSource;
    final explore = context.watch<ExploreProvider>();
    final connected = context.select<SeerrRequestsProvider?, bool>((p) => p?.connected ?? false);
    final colors = Theme.of(context).colorScheme;
    final canSwitch = sources.connectedSources.length > 1;
    final touch = PlatformDetector.isMobile(context);
    final narrow = touch && MediaQuery.sizeOf(context).width < 600;
    void open(Widget page) => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (active != null && !canSwitch) ...[
          CatalogSourceLogo(active.id, size: 19),
          const SizedBox(width: 6),
          if (!narrow) Text(active.displayName, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(width: 8),
        ],
        FocusableActionBar(
          key: _bar,
          onNavigateLeft: widget.onLeft,
          onNavigateRight: widget.onRight,
          onNavigateDown: widget.onDown,
          onBack: widget.onBack,
          actions: [
            if (active != null && canSwitch)
              FocusableAction(
                debugLabel: 'ExploreSourceSwitcher',
                onPressed: () => _source.currentState?.showButtonMenu(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: narrow ? 144 : 180),
                  child: ExploreScreenState._buildSourceSwitcher(
                    context,
                    _source,
                    sources,
                    active,
                    textStyle: TextStyle(color: colors.onSurface, fontSize: 14, fontWeight: FontWeight.w600),
                    anchorAlignment: AppMenuAnchorAlignment.end,
                    parentOwnsFocus: !touch,
                    compact: narrow,
                  ),
                ),
              ),
            if (!explore.libraryOnly && explore.matcher != null)
              FocusableAction(
                debugLabel: 'ExploreFilter',
                icon: explore.availableOnly ? Icons.filter_alt : Icons.tune_rounded,
                iconColor: explore.availableOnly ? colors.primary : colors.onSurface,
                tooltip: explore.availableOnly ? t.lurokaDiscovery.allTitles : t.lurokaDiscovery.filterOwned,
                onPressed: () => unawaited(explore.setAvailableOnly(!explore.availableOnly)),
              ),
            if (connected && !narrow)
              FocusableAction(
                debugLabel: 'ExploreRequests',
                icon: Icons.receipt_long_rounded,
                tooltip: t.seerr.myRequests,
                onPressed: () => openSeerrRequests(context),
              ),
            FocusableAction(
              debugLabel: 'ExploreMore',
              onPressed: () => _more.currentState?.showButtonMenu(),
              child: AppMenuButton<VoidCallback>(
                key: _more,
                tooltip: t.titlePage.more,
                icon: const Icon(Icons.more_horiz_rounded),
                anchorAlignment: AppMenuAnchorAlignment.end,
                onSelected: (action) => action(),
                entriesBuilder: (_) => [
                  if (connected && narrow)
                    AppMenuItem(
                      label: t.seerr.myRequests,
                      icon: Icons.receipt_long_rounded,
                      value: () => openSeerrRequests(context),
                    ),
                  if (explore.rowHubs.isNotEmpty && widget.onBrowseAll != null)
                    AppMenuItem(label: t.studios.browseAll, icon: Icons.grid_view_rounded, value: widget.onBrowseAll!),
                  if (touch || PlatformDetector.isTV())
                    AppMenuItem(
                      label: '${t.tvSettingsV2.posterSize} · ${t.posterDetails.title}',
                      icon: Icons.grid_view_rounded,
                      value: () => showPosterLayout(context, SettingsService.discoverPosterSize),
                    ),
                  if (sources.mdblistSource != null && context.read<HomeLayoutProvider?>()?.profileId != null)
                    AppMenuItem(
                      label: t.mdblistShelves.title,
                      icon: Icons.playlist_add,
                      value: () => open(const MdblistShelvesScreen()),
                    ),
                  if (active?.id == CatalogSourceId.cinemeta || active?.id == CatalogSourceId.tmdb)
                    AppMenuItem(
                      label: t.awardsCatalog.awards,
                      icon: Icons.emoji_events_outlined,
                      value: () => open(const DiscoveryCollectionsScreen()),
                    ),
                  if (explore.customizableShelves)
                    AppMenuItem(
                      label: t.awardsCatalog.chooseShelves,
                      icon: Icons.tune,
                      value: () => open(const DiscoveryShelvesScreen()),
                    ),
                  AppMenuItem(
                    label: t.lurokaDiscovery.configure,
                    icon: Icons.settings_outlined,
                    value: () => open(const TmdbSettingsScreen()),
                  ),
                  AppMenuItem(
                    label: t.common.refresh,
                    icon: Icons.refresh,
                    value: widget.onRefresh ?? () => unawaited(explore.load()),
                  ),
                ],
              ),
            ),
            if (widget.onSearch != null && active != null && !explore.libraryOnly)
              FocusableAction(icon: Symbols.search_rounded, tooltip: t.common.search, onPressed: widget.onSearch),
          ],
        ),
      ],
    );
  }
}
