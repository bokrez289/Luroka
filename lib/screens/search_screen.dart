import 'dart:async';

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

import '../exceptions/media_server_exceptions.dart';
import '../focus/focusable_text_field.dart';
import '../i18n/strings.g.dart';
import '../media/ids.dart';
import '../media/catalog_item_ref.dart';
import '../media/media_item.dart';
import '../media/show_watch_status.dart';
import '../providers/grouped_show_watch_state.dart';
import '../media/media_kind.dart';
import '../media/media_item_merge.dart';
import '../media/media_person.dart';
import '../media/search_hit.dart';
import '../media/search_movie_groups.dart';
import '../models/catalog/catalog_item.dart';
import '../services/catalog/catalog_library_matcher.dart';
import '../services/catalog/seerr_catalog_source.dart';
import '../providers/seerr_requests_provider.dart';
import '../media/movie_copy_groups.dart';
import '../widgets/movie_copy_picker.dart';
import '../utils/media_navigation_helper.dart';
import '../widgets/settings_builder.dart';
import '../mixins/debounced_media_search.dart';
import '../mixins/mounted_set_state_mixin.dart';
import '../mixins/refreshable.dart';
import '../providers/hidden_libraries_provider.dart';
import '../providers/libraries_provider.dart';
import '../providers/multi_server_provider.dart';
import '../providers/discover_provider.dart';
import '../providers/catalog_sources_provider.dart';
import '../services/search_suggestions.dart';
import '../services/kids_profile_service.dart';
import '../widgets/mobile_keyboard_scope.dart';
import '../services/home_preview_controller.dart';
import '../widgets/library_focused_info.dart';
import '../widgets/studio_cinematic_spotlight.dart';
import '../widgets/studio_spotlight.dart';
import '../widgets/tv_screen_insets.dart';
import '../utils/provider_extensions.dart';
import '../services/data_aggregation_service.dart';
import '../services/settings_service.dart';
import '../services/storage_service.dart';
import '../utils/app_logger.dart';
import '../utils/platform_detector.dart';
import '../utils/media_server_http_client.dart';
import '../utils/search_relevance.dart';
import '../widgets/desktop_app_bar.dart';
import '../widgets/loading_indicator_box.dart';
import '../widgets/search_input_field.dart';
import '../widgets/focusable_media_card.dart';
import '../widgets/focusable_tab_chip.dart';
import '../widgets/person_search_row.dart';
import '../utils/focus_utils.dart';
import 'libraries/state_messages.dart';
import 'main_screen.dart';
import '../navigation/main_screen_scope.dart' show MobileScrollToTop;

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.seerrOnly = false});

  final bool seerrOnly;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>
    with
        Refreshable,
        ManualRefreshable,
        FullRefreshable,
        SearchInputFocusable,
        FocusableTab,
        MountedSetStateMixin,
        DebouncedMediaSearch<SearchScreen, SearchHit>
    implements MobileScrollToTop {
  final _mobileScroll = ScrollController();

  @override
  void scrollToTop() {
    if (_mobileScroll.hasClients) {
      unawaited(_mobileScroll.animateTo(0, duration: const Duration(milliseconds: 280), curve: Curves.easeOutCubic));
    }
  }

  String? _focusResultsForQuery;
  String? _rememberSubmittedQuery;
  final _tvTextInputController = TvTextInputController();
  AbortController? _activeSearchAbort;
  ({String query, SearchAggregationResult result})? _pendingSearchOutcome;

  /// Filter over the current results: everything, one media kind, or only
  /// people. Chips and the filtered views derive from [_searchCandidates] and
  /// [_searchPeople] — the pre-rank pools behind the ranked [searchResults] —
  /// so a kind ranked out of the "All" top-N still gets a chip, and selecting
  /// a chip shows everything the servers returned for it.
  _SearchFilter _selectedFilter = const _AllResults();
  List<MediaItem> _searchCandidates = const [];
  List<MediaPerson> _searchPeople = const [];
  List<MediaKind> _candidateKinds = const [];
  List<SearchHit>? _filteredResults;
  bool _partialSearchFailure = false;
  String? _searchErrorMessage;
  MediaItem? _focusedResult;
  late final FocusNode _allChipFocusNode = FocusNode(debugLabel: 'SearchKindChipAll');
  late final FocusNode _peopleChipFocusNode = FocusNode(debugLabel: 'SearchPeopleChip');
  final Map<MediaKind, FocusNode> _kindChipFocusNodes = {};
  final Map<String, FocusNode> _recentSearchFocusNodes = {};
  late final FocusNode _clearHistoryFocusNode = FocusNode(debugLabel: 'SearchClearHistory');
  List<String> _recentSearches = const [];
  final _previewFocus = FocusNode(debugLabel: 'SearchOverview');
  late final HomePreviewController _preview;
  List<MediaItem> _suggestions = const [];
  final _suggestionAbort = AbortController();
  int _suggestionGeneration = 0;
  final _queryCache = <String, ({DateTime at, SearchAggregationResult result})>{};
  String _cacheScope = '';
  bool _forceSearch = false;
  String _requestQuery = '';
  final _resultNodes = <String, FocusNode>{};
  final _libraryScopeFocus = FocusNode(debugLabel: 'SearchScopeLibrary');
  final _seerrScopeFocus = FocusNode(debugLabel: 'SearchScopeSeerr');
  bool _searchSeerr = false;
  SeerrCatalogSource? _seerrScopeIdentity;
  final _seerrTitles = <(SeerrCatalogSource, MediaKind, int), Future<CatalogItem>>{};
  final _seerrPreviewCache = <(SeerrCatalogSource, MediaItem), Future<MediaItem?>>{};
  final _seerrAvailability = <(MediaItem, String), Future<bool>>{};

  SeerrCatalogSource? get _seerrSource => context.read<CatalogSourcesProvider?>()?.seerrSource;

  @override
  Duration get debounceDuration => const Duration(milliseconds: 250);

  HiddenLibrariesProvider? _hiddenLibraries;
  Set<String> _lastSeenHiddenKeys = const {};
  String _lastSeenSources = '';
  String _sourceScope(HiddenLibrariesProvider provider) =>
      provider.selectedSourceLibraries == null ? 'all' : (provider.selectedSourceLibraries!.toList()..sort()).join(',');

  @override
  void initState() {
    super.initState();
    if (widget.seerrOnly) {
      _searchSeerr = true;
      _seerrScopeIdentity = _seerrSource;
    }
    _preview = HomePreviewController(
      includeRatings: true,
      resolveClient: (item) => context.tryGetMediaClientForServer(serverIdOrNull(item.serverId)),
      canFetch: () => mounted && TickerMode.valuesOf(context).enabled && (ModalRoute.of(context)?.isCurrent ?? false),
      lookupCatalog: _loadSeerrPreview,
    );
    FocusUtils.requestFocusAfterBuild(this, searchFocusNode);
    if (!widget.seerrOnly) {
      unawaited(_bindHiddenLibraries());
      unawaited(_loadRecentSearches());
      unawaited(_loadSuggestions());
    }
  }

  Future<MediaItem?> _loadSeerrPreview(MediaItem item) {
    final catalog = item.catalogItem;
    final id = catalog?.ids.tmdb;
    final source = _seerrSource;
    if (id == null || catalog == null || catalog.source != CatalogSourceId.seerr || source == null ||
        !identical(source, _seerrScopeIdentity)) {
      return Future.value();
    }
    final key = (source, item);
    if (_seerrPreviewCache[key] case final cached?) return cached;
    final sources = context.read<CatalogSourcesProvider>();
    bool current() => mounted && _searchSeerr && identical(source, _seerrSource) &&
        identical(source, _seerrScopeIdentity);
    final lookup = () async {
      try {
        final detail = await _seerrTitle(source, item.kind, id);
        if (!current() || detail.ids.tmdb != id) return null;
        // Adding an IMDb ID changes the catalog item's canonical identity.
        // Preserve the search row's key so the focused preview still owns it.
        final enriched = catalog.enrichedWith(detail).toMediaItem().copyWith(id: item.id);
        try {
          final ratings = await sources.imdbRatingsForCatalogItem(detail).timeout(const Duration(seconds: 5));
          if (!current()) return null;
          if (ratings.isNotEmpty) return enriched.copyWith(ratings: [...ratings, ...?enriched.ratings]);
        } catch (error) {
          appLogger.d('Seerr search IMDb lookup unavailable', error: error);
        }
        return current() ? enriched : null;
      } catch (_) {
        return null;
      }
    }();
    _seerrPreviewCache[key] = lookup;
    if (_seerrPreviewCache.length > 64) _seerrPreviewCache.remove(_seerrPreviewCache.keys.first);
    return lookup;
  }

  Future<CatalogItem> _seerrTitle(SeerrCatalogSource source, MediaKind kind, int id) {
    final key = (source, kind, id);
    final title = _seerrTitles.putIfAbsent(key, () async {
      try {
        return (await source.requestTitle(kind, id)).item;
      } catch (_) {
        _seerrTitles.remove(key)?.ignore();
        rethrow;
      }
    });
    if (_seerrTitles.length > 64) _seerrTitles.remove(_seerrTitles.keys.first);
    return title;
  }

  Widget _seerrLibraryCard(
    MediaItem item,
    String scope,
    MultiServerProvider servers,
    Widget Function(MediaItem) builder, {
    MediaItem? displayItem,
  }) {
    final catalog = item.catalogItem;
    if (catalog == null || catalog.source != CatalogSourceId.seerr) return builder(item);
    final matcher = context.read<CatalogLibraryMatcher?>();
    final source = _seerrSource;
    final availability = _seerrAvailability.putIfAbsent((item, scope), () async {
      if (matcher == null || servers.onlineServerIds.isEmpty) return false;
      try {
        Future<bool> inLibrary(CatalogItem title) async => (await matcher.match(title)).items.any(
          (copy) => servers.onlineServerIds.contains(copy.serverId) && KidsProfileService.instance.allows(copy),
        );
        if (await inLibrary(catalog)) return true;
        final id = catalog.ids.tmdb;
        if (id == null ||
            source == null ||
            !mounted ||
            !_searchSeerr ||
            !identical(source, _seerrSource) ||
            !searchResults.any((hit) => hit.globalKey == item.globalKey)) {
          return false;
        }
        // Some libraries only carry IMDb/TVDB IDs, which Seerr adds on detail.
        final detail = await _seerrTitle(source, item.kind, id);
        return mounted &&
            _searchSeerr &&
            identical(source, _seerrSource) &&
            detail.ids.tmdb == id &&
            ((detail.ids.imdb != null && detail.ids.imdb != catalog.ids.imdb) ||
                (detail.ids.tvdb != null && detail.ids.tvdb != catalog.ids.tvdb)) &&
            await inLibrary(catalog.enrichedWith(detail));
      } catch (_) {
        return false;
      }
    });
    if (_seerrAvailability.length > 64) _seerrAvailability.remove(_seerrAvailability.keys.first);
    final display = displayItem ?? item;
    return FutureBuilder<bool>(
      future: availability,
      builder: (context, snapshot) {
        final personalRequest = context.select<SeerrRequestsProvider?, RequestProgress?>((requests) =>
            source != null && requests?.connection != null && identical(requests!.connection, source.client)
                ? requests.searchProgressFor(catalog.kind, catalog.ids.tmdb)
                : null);
        return builder(display.copyWith(raw: {
          ...?display.raw,
          'lurokaSeerrSearch': true,
          'lurokaAvailable': snapshot.connectionState == ConnectionState.done && snapshot.data == true,
          'lurokaSeerrPersonalRequest': ?personalRequest,
        }));
      },
    );
  }

  @override
  void dispose() {
    _mobileScroll.dispose();
    _suggestionAbort.abort();
    _suggestionGeneration++;
    _preview.dispose();
    _previewFocus.dispose();
    _libraryScopeFocus.dispose();
    _seerrScopeFocus.dispose();
    for (final node in _resultNodes.values) {
      node.dispose();
    }
    _hiddenLibraries?.removeListener(_onHiddenLibrariesChanged);
    _allChipFocusNode.dispose();
    _peopleChipFocusNode.dispose();
    for (final node in _kindChipFocusNodes.values) {
      node.dispose();
    }
    for (final node in _recentSearchFocusNodes.values) {
      node.dispose();
    }
    _clearHistoryFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loadSuggestions() async {
    final generation = ++_suggestionGeneration;
    final hidden = context.read<HiddenLibrariesProvider>();
    final home = context.read<DiscoverProvider?>();
    final multi = context.read<MultiServerProvider?>();
    final libraries = context.read<LibrariesProvider?>();
    await hidden.ensureInitialized();
    if (!mounted || generation != _suggestionGeneration) return;
    bool visible(MediaItem item) =>
        (item.kind == MediaKind.movie || item.kind == MediaKind.show) &&
        KidsProfileService.instance.allows(item) &&
        hidden.allowsItem(item);
    final seen = <String>{};
    final cached = <MediaItem>[
      for (final hub in home?.hubs ?? const []) ...hub.items,
    ].where(visible).where((item) => seen.add(item.globalKey)).take(18).toList();
    if (cached.isNotEmpty) {
      setState(() => _suggestions = cached);
    } else if (multi != null && libraries != null) {
      final fetched = await loadSearchSuggestions(
        libraries.libraries.where((library) => !hidden.hiddenLibraryKeys.contains(library.globalKey)).toList(),
        (id) => multi.getClientForServer(ServerId(id)),
        _suggestionAbort,
      );
      if (!mounted || generation != _suggestionGeneration) return;
      setState(() => _suggestions = fetched.where(visible).toList());
    }
    if (!mounted || _suggestions.isEmpty || searchController.text.trim().isNotEmpty) return;
    _selectPreview(_suggestions.first);
  }

  void _selectPreview(MediaItem item) {
    _focusedResult = item;
    _preview.select(item, rowTitle: t.common.search);
  }

  @override
  void onSearchTextChanged(String query) {
    if (query == _requestQuery) return;
    _requestQuery = query;
    if (_searchSeerr) return;
    if (query.isNotEmpty && query != lastSearchedQuery) {
      final matches = rankMediaSearchResults(
        _suggestions.where((item) => item.displayTitle.toLowerCase().contains(query.toLowerCase())).toList(),
        query,
        limit: 12,
      );
      if (matches.isEmpty) return;
      setState(() {
        // Immediate, local suggestions bridge the debounce/network interval.
        searchResults = [for (final item in matches) MediaSearchHit(item)];
        _filteredResults = null;
      });
    }
  }

  Future<void> _showOverview() async {
    final item = _preview.value?.item;
    if (item == null) return;
    final origin = FocusManager.instance.primaryFocus;
    await showDialog<void>(
      context: context,
      builder: (_) => StudioOverviewDialog(item: item, tint: Theme.of(context).colorScheme.primary),
    );
    if (mounted && origin?.context?.mounted == true) origin!.requestFocus();
  }

  Future<void> _loadRecentSearches() async {
    final storage = await StorageService.getInstance();
    if (!mounted) return;
    setState(() => _recentSearches = storage.getRecentSearches());
  }

  void _rememberSearch(String query) {
    if (_searchSeerr) return;
    final updated = [
      query,
      for (final previous in _recentSearches)
        if (previous.toLowerCase() != query.toLowerCase()) previous,
    ].take(8).toList(growable: false);
    setState(() => _recentSearches = updated);
    unawaited(StorageService.getInstance().then((storage) => storage.saveRecentSearches(updated)));
  }

  Future<void> _clearRecentSearches() async {
    setState(() => _recentSearches = const []);
    _focusInputForNavigation();
    final storage = await StorageService.getInstance();
    await storage.clearRecentSearches();
  }

  void _selectRecentSearch(String query) {
    searchController.text = query;
    handleSearchSubmit();
  }

  /// Re-run the visible query when a library is hidden or unhidden while
  /// results are on screen. The listener is attached only after the provider
  /// has hydrated, so its initial load notification cannot race the first
  /// query — which awaits that same hydration — into running twice.
  Future<void> _bindHiddenLibraries() async {
    final hiddenLibraries = context.read<HiddenLibrariesProvider>();
    await hiddenLibraries.ensureInitialized();
    if (!mounted) return;
    _lastSeenHiddenKeys = Set.of(hiddenLibraries.hiddenLibraryKeys);
    _lastSeenSources = _sourceScope(hiddenLibraries);
    _hiddenLibraries = hiddenLibraries..addListener(_onHiddenLibrariesChanged);
  }

  void _onHiddenLibrariesChanged() {
    final hiddenLibraries = _hiddenLibraries;
    if (hiddenLibraries == null || !mounted) return;
    final currentKeys = hiddenLibraries.hiddenLibraryKeys;
    final sourceScope = _sourceScope(hiddenLibraries);
    if (sourceScope == _lastSeenSources &&
        currentKeys.length == _lastSeenHiddenKeys.length &&
        currentKeys.containsAll(_lastSeenHiddenKeys)) {
      return;
    }
    _lastSeenHiddenKeys = Set.of(currentKeys);
    _lastSeenSources = sourceScope;
    _queryCache.clear();
    _suggestions = const [];
    unawaited(_loadSuggestions());
    final query = searchController.text.trim();
    if (query.isEmpty || !hasSearched) return;
    unawaited(runSearch(query));
  }

  @override
  String get searchDebugLabel => 'Search';

  @override
  Future<List<SearchHit>> performSearchQuery(String query) async {
    if (_searchSeerr) {
      final source = _seerrSource;
      if (source == null || !identical(source, _seerrScopeIdentity)) throw const _SearchUnavailableException();
      final items = await source.search(query);
      if (!mounted || !_searchSeerr || !identical(source, _seerrSource)) return const [];
      return [for (final item in items) MediaSearchHit(item.toMediaItem())];
    }
    final multiServerProvider = Provider.of<MultiServerProvider>(context, listen: false);
    if (!multiServerProvider.hasConnectedServers) {
      throw const _SearchUnavailableException();
    }

    // Hidden-library keys must be hydrated before the first query, or a cold
    // start would filter nothing. Read before any await: the profile subtree
    // can be torn down mid-search.
    final hiddenLibraries = context.read<HiddenLibrariesProvider>();
    await hiddenLibraries.ensureInitialized();
    if (!mounted) return const [];

    final scope =
        '${multiServerProvider.onlineServerIds.map((id) => '$id:${identityHashCode(multiServerProvider.getClientForServer(ServerId(id)))}').join(',')}/${hiddenLibraries.hiddenLibraryKeys.join(',')}/${_sourceScope(hiddenLibraries)}';
    if (_cacheScope != scope) {
      _cacheScope = scope;
      _queryCache.clear();
    }
    final saved = _forceSearch ? null : _queryCache[query.toLowerCase()];
    final cached = saved != null && DateTime.now().difference(saved.at) < const Duration(minutes: 2)
        ? saved.result
        : null;
    _forceSearch = false;
    if (cached != null) {
      _pendingSearchOutcome = (query: query, result: cached);
      return cached.hits;
    }

    final abort = AbortController();
    _activeSearchAbort = abort;
    try {
      final result = await multiServerProvider.aggregationService.searchAcrossServers(
        query,
        hiddenLibraryKeys: hiddenLibraries.hiddenLibraryKeys,
        selectedSourceLibraries: hiddenLibraries.selectedSourceLibraries,
        abort: abort,
        onProgress: (partial) {
          if (!mounted || abort.isAborted || searchController.text.trim() != query || partial.hits.isEmpty) return;
          setState(() {
            searchResults = partial.hits;
            _applyOutcome(query, partial);
          });
          if (_focusResultsForQuery == query) {
            _focusResultsForQuery = null;
            FocusUtils.requestFocusAfterBuild(this, firstResultFocusNode);
          }
        },
      );
      abort.throwIfAborted();
      if (result.succeededServerIds.isEmpty && result.failedServerIds.isNotEmpty) {
        throw const _SearchUnavailableException();
      }
      if (result.succeededServerIds.isEmpty && result.cancelledServerIds.isNotEmpty) {
        throw MediaServerHttpException(
          type: MediaServerHttpErrorType.cancelled,
          message: 'Search was cancelled before any server completed',
        );
      }
      _pendingSearchOutcome = (query: query, result: result);
      if (result.failedServerIds.isEmpty && result.cancelledServerIds.isEmpty) {
        _queryCache[query.toLowerCase()] = (at: DateTime.now(), result: result);
        if (_queryCache.length > 12) _queryCache.remove(_queryCache.keys.first);
      }
      return result.hits;
    } finally {
      if (identical(_activeSearchAbort, abort)) _activeSearchAbort = null;
    }
  }

  @override
  void onSearchInvalidated() {
    _activeSearchAbort?.abort();
    _activeSearchAbort = null;
    _pendingSearchOutcome = null;
  }

  @override
  void onSearchError(Object error) {
    _focusResultsForQuery = null;
    _focusedResult = null;
    _preview.clear();
    _pendingSearchOutcome = null;
    _resetFilter();
    _partialSearchFailure = false;
    _searchErrorMessage = error is _SearchUnavailableException
        ? t.errors.searchUnavailable
        : t.errors.searchFailed(error: error);
  }

  @override
  void onSearchCleared() {
    _focusResultsForQuery = null;
    _focusedResult = null;
    _pendingSearchOutcome = null;
    _resetFilter();
    _partialSearchFailure = false;
    _searchErrorMessage = null;
    if (!_searchSeerr && _suggestions.isNotEmpty) _selectPreview(_suggestions.first);
  }

  void _applyOutcome(String query, SearchAggregationResult result) {
    _searchCandidates = result.candidates;
    _searchPeople = result.people;
    _candidateKinds = _kindsIn(_searchCandidates);
    // Partial title results say nothing about people still being checked.
    // Only the completed response may reset a now-empty selected filter.
    _filteredResults = _rankFilteredResults(_selectedFilter, query);
    final first = _firstMediaResult;
    if (first != null &&
        (_focusedResult == null || !_visibleResults.any((hit) => hit.globalKey == _focusedResult!.globalKey))) {
      _selectPreview(first);
    }
  }

  @override
  void onSearchCompleted(String query, List<SearchHit> results) {
    final outcome = _pendingSearchOutcome;
    _pendingSearchOutcome = null;
    final matched = outcome != null && outcome.query == query ? outcome.result : null;

    // Committed alongside the results the pending setState renders (build has
    // not run yet): the pre-rank pools the filter chips derive from. A selected
    // filter survives a refined query as long as it still has candidates;
    // otherwise it falls back to "All".
    _searchCandidates =
        matched?.candidates ??
        [
          for (final hit in results)
            if (hit case MediaSearchHit(:final item)) item,
        ];
    _searchPeople =
        matched?.people ??
        [
          for (final hit in results)
            if (hit case PersonSearchHit(:final person)) person,
        ];
    _candidateKinds = _kindsIn(_searchCandidates);
    if (!_hasCandidatesFor(_selectedFilter)) _selectedFilter = const _AllResults();
    _filteredResults = _rankFilteredResults(_selectedFilter, query);
    final first = _firstMediaResult;
    if (first != null) {
      _selectPreview(first);
    } else {
      _focusedResult = null;
      _preview.clear();
    }
    if (_rememberSubmittedQuery == query) {
      _rememberSearch(query);
      _rememberSubmittedQuery = null;
    }

    _partialSearchFailure = matched?.failedServerIds.isNotEmpty ?? false;

    if (_focusResultsForQuery == null || _focusResultsForQuery != query) return;
    _focusResultsForQuery = null;
    if (results.isEmpty) return;
    if (searchController.text.trim() != query) return; // user kept editing
    FocusUtils.requestFocusAfterBuild(this, firstResultFocusNode);
  }

  /// OSK "Search" / hardware Enter on TV additionally focuses the results
  /// when the forced search lands.
  @override
  void handleSearchSubmit() {
    final query = searchController.text.trim();
    if (query.isEmpty) return;
    if (query == lastSearchedQuery && searchResults.isNotEmpty) {
      _rememberSearch(query);
    } else {
      _rememberSubmittedQuery = query;
    }
    if (searchResults.isEmpty || isSearching || query != lastSearchedQuery) {
      _focusResultsForQuery = query;
    }
    super.handleSearchSubmit();
  }

  @override
  void refresh() {
    if (!mounted) return;
    context.read<GroupedShowWatchState?>()?.invalidate();
    _forceSearch = true;
    runSearch(searchController.text.trim());
  }

  /// Cmd+R / Ctrl+R re-runs the query currently on screen; `runSearch` no-ops
  /// on an empty field.
  @override
  void manualRefresh() => refresh();

  /// Focus the search input field
  @override
  void focusSearchInput() {
    if (!mounted) return;
    searchFocusNode.requestFocus();
  }

  void _focusInputForNavigation() {
    if (!mounted) return;
    if (PlatformDetector.isTV()) {
      _tvTextInputController.focusInputWithoutOpening();
    } else {
      searchFocusNode.requestFocus();
    }
  }

  @override
  void focusActiveTabIfReady() {
    if (!mounted) return;
    searchFocusNode.requestFocus();
  }

  /// Apply a complete query submitted from the Luroka companion remote: set the
  /// text, dismiss any open on-screen keyboard, land focus on the input without
  /// (re)opening the OSK, and run the search now — the first result takes focus
  /// when it lands (via onSearchCompleted). The user already typed the query on
  /// their phone, so the TV keyboard must never be up afterwards.
  @override
  void submitSearchQuery(String query) {
    if (!mounted) return;
    final trimmed = query.trim();
    searchController.text = trimmed; // listener arms the debounce / resets state

    // Focusing the field normally auto-opens the OSK; a remote search must not
    // show it, and must dismiss one the TV user already had open (the phone's
    // Search chip sends tabSearch before the query arrives).
    _tvTextInputController.closeTextInput();
    if (trimmed.isEmpty) return;

    // Land focus on the (visible) input immediately so the D-pad remote is
    // never stranded on the hidden previous tab — while the search is in
    // flight, when it fails, and when it returns nothing.
    _tvTextInputController.focusInputWithoutOpening();

    // Same path as the OSK Search key: jumps straight to already-matching
    // results, or cancels the debounce and runs now; the screen override arms
    // _focusResultsForQuery so results take focus when they land.
    handleSearchSubmit();
  }

  // Public method to fully reload all content (for profile switches)
  @override
  void fullRefresh() {
    if (!mounted) return;
    appLogger.d('SearchScreen.fullRefresh() called - clearing search and reloading');
    // Clearing the field resets the search state through the text listener.
    _focusResultsForQuery = null;
    _queryCache.clear();
    if (_searchSeerr && !widget.seerrOnly) {
      setState(() {
        _searchSeerr = false;
        _seerrScopeIdentity = null;
      });
    }
    searchController.clear();
  }

  Future<void> updateItem(MediaItem source) async {
    if (!mounted) return;
    final serverId = source.serverId;
    if (serverId == null) return;

    try {
      final multiServer = context.read<MultiServerProvider>();
      final updated = await multiServer.getClientForServer(ServerId(serverId))?.fetchItem(source.id);
      if (!mounted || updated == null) return;
      // A fresh Jellyfin `fetchItem` carries no library field, and a
      // library-less row would lose its label; keep the identity
      // and library context the search stamped on the original row.
      final merged = mergeFetchedMediaItem(fetched: updated, fallbackServerId: ServerId(serverId), existing: source);
      // The same row can sit in the ranked "All" list, the filtered view,
      // and the candidate pool; refresh every copy so a later chip switch
      // cannot resurrect the stale row.
      var replaced = _replaceHitByGlobalKey(searchResults, source.globalKey, merged);
      replaced = _replaceByGlobalKey(_searchCandidates, source.globalKey, merged) || replaced;
      final filtered = _filteredResults;
      if (filtered != null) {
        replaced = _replaceHitByGlobalKey(filtered, source.globalKey, merged) || replaced;
      }
      if (_focusedResult?.globalKey == source.globalKey) _selectPreview(merged);
      if (replaced) setState(() {});
    } catch (e) {
      appLogger.d('Search item refresh skipped for ${source.globalKey}', error: e);
    }
  }

  void _navigateToSidebar() {
    if (!widget.seerrOnly) MainScreenFocusScope.focusSidebarOf(context);
  }

  /// Chip and section order. `folder`/`unknown` are not search kinds; clips
  /// and photos are uncommon but remain explicit when a backend returns them.
  static const List<MediaKind> _kindFilterOrder = [
    MediaKind.movie,
    MediaKind.show,
    MediaKind.season,
    MediaKind.episode,
    MediaKind.artist,
    MediaKind.album,
    MediaKind.track,
    MediaKind.collection,
    MediaKind.playlist,
    MediaKind.clip,
    MediaKind.photo,
  ];

  static List<MediaKind> _kindsIn(List<MediaItem> candidates) {
    if (candidates.isEmpty) return const [];
    final present = {for (final item in candidates) item.kind};
    return [
      for (final kind in _kindFilterOrder)
        if (present.contains(kind)) kind,
    ];
  }

  static bool _replaceByGlobalKey(List<MediaItem> items, String globalKey, MediaItem replacement) {
    final index = items.indexWhere((item) => item.globalKey == globalKey);
    if (index == -1) return false;
    items[index] = replacement;
    return true;
  }

  static bool _replaceHitByGlobalKey(List<SearchHit> hits, String globalKey, MediaItem replacement) {
    final index = hits.indexWhere((hit) => hit is MediaSearchHit && hit.globalKey == globalKey);
    if (index == -1) return false;
    hits[index] = MediaSearchHit(replacement);
    return true;
  }

  /// The list the results sliver renders: the aggregation's ranked list, or
  /// the selected filter's pool re-ranked with the full display budget.
  List<SearchHit> get _visibleResults {
    final hits = _filteredResults ?? searchResults;
    final kids = KidsProfileService.instance;
    if (!kids.isActiveKids) return groupSearchMovies(hits, _searchCandidates);
    return groupSearchMovies(
      hits.where((hit) => hit is MediaSearchHit && kids.allows(hit.item)).toList(),
      _searchCandidates.where(kids.allows).toList(),
    );
  }

  bool _openingResult = false;
  Future<void> _openSearchResult(MediaItem item) async {
    if (_openingResult) return;
    if (item.catalogItem?.source == CatalogSourceId.seerr &&
        (_seerrSource == null || !identical(_seerrSource, _seerrScopeIdentity))) {
      return;
    }
    _openingResult = true;
    final origin = FocusManager.instance.primaryFocus;
    try {
      MediaItem? selected = item;
      if (!item.isCatalogItem && (item.kind == MediaKind.movie || item.kind == MediaKind.show)) {
        final hidden = _hiddenLibraries?.hiddenLibraryKeys ?? const <String>{};
        final groups = MovieCopyGroups(
          [
            ..._searchCandidates,
            ..._suggestions,
            ...searchResults.whereType<MediaSearchHit>().map((hit) => hit.item),
            item,
          ].where(
            (copy) =>
                (copy.kind == MediaKind.movie || copy.kind == MediaKind.show) &&
                !hidden.contains(copy.libraryGlobalKey) &&
                KidsProfileService.instance.allows(copy),
          ),
        );
        final copies = groups.copiesFor(item);
        final watch = context.read<GroupedShowWatchState?>();
        final known = item.kind == MediaKind.show ? watch?.withKnownCopies(copies) ?? copies : copies;
        selected = await chooseMovieCopy(
          context,
          searchLibraryChoices(
            known.where((copy) => _hiddenLibraries?.allowsItem(copy) ?? true).toList(),
            preferred: copies.where((copy) => copy.globalKey == item.globalKey).firstOrNull,
          ),
        );
      }
      if (!mounted || selected == null) return;
      await navigateToMediaItem(context, selected, onRefresh: (source) => unawaited(updateItem(source)));
    } finally {
      _openingResult = false;
      if (mounted && origin?.context?.mounted == true && (ModalRoute.of(context)?.isCurrent ?? false)) {
        origin!.requestFocus();
      }
    }
  }

  MediaItem? get _firstMediaResult => _visibleResults.whereType<MediaSearchHit>().firstOrNull?.item;

  /// Chip order: All, the media kinds present, then People.
  List<_SearchFilter> get _filterOptions => [
    const _AllResults(),
    for (final kind in _candidateKinds) _KindResults(kind),
    if (_searchPeople.isNotEmpty) const _PeopleResults(),
  ];

  /// "All" plus a single other option (one kind, or only people) has nothing
  /// to filter.
  bool get _showFilterChips => _candidateKinds.length + (_searchPeople.isEmpty ? 0 : 1) > 1;

  bool _hasCandidatesFor(_SearchFilter filter) => switch (filter) {
    _AllResults() => true,
    _KindResults(:final kind) => _candidateKinds.contains(kind),
    _PeopleResults() => _searchPeople.isNotEmpty,
  };

  /// The selected filter's pool re-ranked with the full display budget, or
  /// null for "All" (the aggregation's ranked list).
  List<SearchHit>? _rankFilteredResults(_SearchFilter filter, String query) {
    switch (filter) {
      case _AllResults():
        return null;
      case _KindResults(:final kind):
        final ofKind = [
          for (final candidate in _searchCandidates)
            if (candidate.kind == kind) candidate,
        ];
        return [
          for (final item in rankMediaSearchResults(ofKind, query, limit: defaultMediaSearchLimit))
            MediaSearchHit(item),
        ];
      case _PeopleResults():
        return [
          for (final person in rankPeopleSearchResults(_searchPeople, query, limit: defaultMediaSearchLimit))
            PersonSearchHit(person),
        ];
    }
  }

  void _selectFilter(_SearchFilter filter) {
    if (filter == _selectedFilter) return;
    setState(() {
      _selectedFilter = filter;
      _filteredResults = _rankFilteredResults(filter, lastSearchedQuery);
      final first = _firstMediaResult;
      if (first != null) _selectPreview(first);
    });
  }

  void _resetFilter() {
    _selectedFilter = const _AllResults();
    _searchCandidates = const [];
    _searchPeople = const [];
    _candidateKinds = const [];
    _filteredResults = null;
    _focusedResult = null;
  }

  FocusNode _chipFocusNode(_SearchFilter filter) => switch (filter) {
    _AllResults() => _allChipFocusNode,
    _KindResults(:final kind) => _kindChipFocusNodes.putIfAbsent(
      kind,
      () => FocusNode(debugLabel: 'SearchKindChip_${kind.id}'),
    ),
    _PeopleResults() => _peopleChipFocusNode,
  };

  /// D-pad landing point for the chip row: the chip that is currently active.
  void _focusFilterChips() => _chipFocusNode(_selectedFilter).requestFocus();

  void _focusFirstResult() {
    if (_visibleResults.isNotEmpty) firstResultFocusNode.requestFocus();
  }

  void _selectSearchScope(bool seerr) {
    if (_searchSeerr == seerr) return;
    final query = searchController.text.trim();
    cancelPendingSearch();
    onSearchInvalidated();
    _seerrPreviewCache.clear();
    setState(() {
      _searchSeerr = seerr;
      _seerrScopeIdentity = seerr ? context.read<CatalogSourcesProvider?>()?.seerrSource : null;
      searchResults = [];
      hasSearched = query.isNotEmpty;
      isSearching = false;
      lastSearchFailed = false;
      lastSearchedQuery = '';
      _partialSearchFailure = false;
      _searchErrorMessage = null;
      _resetFilter();
      _preview.clear();
    });
    if (query.isNotEmpty) unawaited(runSearch(query));
  }

  void _focusSearchScopeOrInput() {
    if (!widget.seerrOnly && _seerrSource != null) {
      (_searchSeerr ? _seerrScopeFocus : _libraryScopeFocus).requestFocus();
    } else {
      _focusInputForNavigation();
    }
  }

  void _focusContentBelowScope() {
    if (_showRecentSearches) {
      _recentSearchFocusNodes[_recentSearches.first]?.requestFocus();
    } else if (_visibleResults.isNotEmpty) {
      if (_showFilterChips) {
        _focusFilterChips();
      } else {
        firstResultFocusNode.requestFocus();
      }
    } else if (!_searchSeerr && searchController.text.trim().isEmpty && _suggestions.isNotEmpty) {
      firstResultFocusNode.requestFocus();
    }
  }

  bool get _showRecentSearches =>
      !_searchSeerr && !hasSearched && searchController.text.trim().isEmpty && _recentSearches.isNotEmpty;

  void _focusAboveSuggestions() {
    if (_showRecentSearches) {
      _recentSearchFocusNodes[_recentSearches.first]?.requestFocus();
    } else {
      _focusSearchScopeOrInput();
    }
  }

  Widget _buildSearchScope() => SliverToBoxAdapter(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Row(
        children: [
          FocusableTabChip(
            editorial: PlatformDetector.isTV(),
            label: t.navigation.libraries,
            isSelected: !_searchSeerr,
            focusNode: _libraryScopeFocus,
            onSelect: () => _selectSearchScope(false),
            onNavigateLeft: _navigateToSidebar,
            onNavigateRight: _seerrScopeFocus.requestFocus,
            onNavigateUp: _focusInputForNavigation,
            onNavigateDown: _focusContentBelowScope,
            onBack: _navigateToSidebar,
          ),
          const SizedBox(width: 8),
          FocusableTabChip(
            editorial: PlatformDetector.isTV(),
            label: 'Seerr',
            isSelected: _searchSeerr,
            focusNode: _seerrScopeFocus,
            onSelect: () => _selectSearchScope(true),
            onNavigateLeft: _libraryScopeFocus.requestFocus,
            onNavigateUp: _focusInputForNavigation,
            onNavigateDown: _focusContentBelowScope,
            onBack: _navigateToSidebar,
          ),
        ],
      ),
    ),
  );

  String _filterLabel(_SearchFilter filter) => switch (filter) {
    _AllResults() => t.libraries.groupings.all,
    _KindResults(:final kind) => _kindFilterLabel(kind),
    _PeopleResults() => t.search.people,
  };

  String _kindFilterLabel(MediaKind kind) => switch (kind) {
    MediaKind.movie => t.libraries.groupings.movies,
    MediaKind.show => t.libraries.groupings.shows,
    MediaKind.season => t.libraries.groupings.seasons,
    MediaKind.episode => t.libraries.groupings.episodes,
    MediaKind.artist => t.libraries.groupings.artists,
    MediaKind.album => t.libraries.groupings.albums,
    MediaKind.track => t.libraries.groupings.tracks,
    MediaKind.collection => t.libraries.tabs.collections,
    MediaKind.playlist => t.libraries.tabs.playlists,
    MediaKind.clip || MediaKind.photo => kind.label,
    // Unreachable: excluded from _kindFilterOrder.
    MediaKind.folder || MediaKind.unknown => kind.label,
  };

  Widget _buildRecentSearches() {
    final labels = [..._recentSearches, t.search.clearHistory];
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.search.recentSearches, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            TabChipStrip(
              children: [
                for (final (index, label) in labels.indexed) ...[
                  if (index > 0) const SizedBox(width: 8),
                  FocusableTabChip(
                    key: ValueKey(index == labels.length - 1 ? 'clear_search_history' : 'recent_search_$label'),
                    label: label,
                    isSelected: false,
                    focusNode: index == labels.length - 1
                        ? _clearHistoryFocusNode
                        : _recentSearchFocusNodes.putIfAbsent(
                            label,
                            () => FocusNode(debugLabel: 'RecentSearch_$label'),
                          ),
                    onSelect: index == labels.length - 1
                        ? () => unawaited(_clearRecentSearches())
                        : () => _selectRecentSearch(label),
                    onNavigateLeft: index == 0
                        ? _navigateToSidebar
                        : () {
                            final previous = labels[index - 1];
                            (index - 1 == labels.length - 1
                                    ? _clearHistoryFocusNode
                                    : _recentSearchFocusNodes[previous])
                                ?.requestFocus();
                          },
                    onNavigateRight: index == labels.length - 1
                        ? null
                        : () {
                            final next = labels[index + 1];
                            (index + 1 == labels.length - 1 ? _clearHistoryFocusNode : _recentSearchFocusNodes[next])
                                ?.requestFocus();
                          },
                    onNavigateUp: _focusSearchScopeOrInput,
                    onNavigateDown: _suggestions.isNotEmpty ? firstResultFocusNode.requestFocus : null,
                    onBack: _navigateToSidebar,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    // Chips trap RIGHT to keep focus inside the strip (see
    // FocusableChipStateMixin), so left/right neighbors are wired explicitly,
    // like every other tab-chip strip.
    final filters = _filterOptions;
    return SliverToBoxAdapter(
      child: Padding(
        // The search field's own bottom padding provides the gap above; the
        // results sliver below shrinks its top padding to match (16/16 visual
        // rhythm around the strip instead of the default 24/24).
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: TabChipStrip(
          children: [
            for (final (index, filter) in filters.indexed) ...[
              if (index > 0) const SizedBox(width: 8),
              FocusableTabChip(
                editorial: PlatformDetector.isTV(),
                label: _filterLabel(filter),
                isSelected: _selectedFilter == filter,
                focusNode: _chipFocusNode(filter),
                onSelect: () => _selectFilter(filter),
                onNavigateLeft: index == 0
                    ? _navigateToSidebar
                    : () => _chipFocusNode(filters[index - 1]).requestFocus(),
                onNavigateRight: index < filters.length - 1
                    ? () => _chipFocusNode(filters[index + 1]).requestFocus()
                    : null,
                onNavigateUp: _focusSearchScopeOrInput,
                onNavigateDown: _focusFirstResult,
                onBack: _navigateToSidebar,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildResultsShelf(
    BuildContext context, {
    bool suggestions = false,
    List<SearchHit>? results,
    bool ownsFirstFocus = true,
  }) {
    final multiServer = context.watch<MultiServerProvider>();
    final libraries = context.watch<LibrariesProvider>();
    final hidden = _searchSeerr ? context.watch<HiddenLibrariesProvider>() : null;
    final libraryScope = hidden == null
        ? ''
        : '${multiServer.onlineServerIds.join(',')}/${_sourceScope(hidden)}/${(hidden.hiddenLibraryKeys.toList()..sort()).join(',')}';
    final showServerName = multiServer.totalServerCount > 1;
    final showChips = _showFilterChips;
    final kids = KidsProfileService.instance;
    final candidatePool = suggestions ? _suggestions : _searchCandidates;
    final visible = groupSearchMovies(
      results ?? (suggestions ? [for (final item in _suggestions) MediaSearchHit(item)] : _visibleResults),
      kids.isActiveKids ? candidatePool.where(kids.allows) : candidatePool,
    );
    final isTv = PlatformDetector.isTV();
    if (isTv && visible.any((hit) => hit is PersonSearchHit) && visible.any((hit) => hit is MediaSearchHit)) {
      final peopleFirst = visible.first is PersonSearchHit;
      final people = _buildResultsShelf(
        context,
        results: visible.whereType<PersonSearchHit>().toList(),
        ownsFirstFocus: ownsFirstFocus && peopleFirst,
      );
      final media = _buildResultsShelf(
        context,
        results: visible.whereType<MediaSearchHit>().toList(),
        ownsFirstFocus: ownsFirstFocus && !peopleFirst,
      );
      return SliverMainAxisGroup(slivers: peopleFirst ? [people, media] : [media, people]);
    }
    final groupedWatch = context.watch<GroupedShowWatchState?>();
    ShowWatchStatus? watchStatus(MediaSearchHit hit) {
      if (hit.item.kind != MediaKind.show || hit.libraryCopies.isEmpty) return null;
      if (groupedWatch == null) return ShowWatchStatus.pendingFor(hit.libraryCopies);
      if (TickerMode.valuesOf(context).enabled) groupedWatch.check(hit.libraryCopies);
      return groupedWatch.statusFor(hit.libraryCopies);
    }

    if (!isTv || visible.any((hit) => hit is PersonSearchHit)) {
      return buildResultsSliver(
        childCount: visible.length,
        // Half the default top padding when the chip strip sits directly above:
        // the strip already separates results from the search field.
        padding: showChips ? const EdgeInsets.fromLTRB(16, 8, 16, 16) : const EdgeInsets.all(16),
        (context, index) {
          final isFirst = index == 0;
          final onNavigateUp = isFirst
              ? (suggestions ? _focusAboveSuggestions : (showChips ? _focusFilterChips : _focusSearchScopeOrInput))
              : null;
          Widget mediaCard(MediaItem item, {ShowWatchStatus? groupedStatus}) => FocusableMediaCard(
              key: Key(item.globalKey),
              item: item,
              groupedShowWatchStatus: groupedStatus,
              onTap: () => unawaited(_openSearchResult(item)),
              viewModeOverride: ViewMode.list,
              compactList: PlatformDetector.isMobile(context) &&
                  (MobileKeyboardScope.isVisibleOf(context) || MediaQuery.viewInsetsOf(context).bottom > 0),
              disableScale: true,
              focusNode: isFirst && ownsFirstFocus ? firstResultFocusNode : null,
              onRefresh: updateItem,
              onListRefresh: refresh,
              onNavigateLeft: _navigateToSidebar,
              onNavigateUp: onNavigateUp,
              onFocusChange: isTv
                  ? (focused) {
                      if (focused) _selectPreview(item);
                    }
                  : null,
              showServerName: showServerName && (item.raw?['lurokaCopyCount'] as int? ?? 1) == 1,
              libraryName: (item.raw?['lurokaCopyCount'] as int? ?? 1) > 1 ? null : libraries.libraryLabelFor(item),
            );
          return switch (visible[index]) {
            MediaSearchHit(:final item) when item.catalogItem?.source == CatalogSourceId.seerr =>
              FutureBuilder<MediaItem?>(
                key: ValueKey(item.globalKey),
                future: _loadSeerrPreview(item),
                builder: (context, snapshot) =>
                    _seerrLibraryCard(item, libraryScope, multiServer, mediaCard, displayItem: snapshot.data),
              ),
            final MediaSearchHit hit => mediaCard(hit.item, groupedStatus: watchStatus(hit)),
            PersonSearchHit(:final person) => PersonSearchRow(
              key: Key(person.globalKey),
              person: person,
              focusNode: isFirst && ownsFirstFocus ? firstResultFocusNode : null,
              showServerName: showServerName,
              onNavigateLeft: _navigateToSidebar,
              onNavigateUp: onNavigateUp,
            ),
          };
        },
      );
    }
    final mediaHits = visible.whereType<MediaSearchHit>().toList();
    final episodeGrid = mediaHits.isNotEmpty && mediaHits.every((hit) => hit.item.kind == MediaKind.episode);

    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) {
          final columns = episodeGrid
              ? (constraints.crossAxisExtent / 210).floor().clamp(2, 4)
              : (constraints.crossAxisExtent / 150).floor().clamp(2, 6);
          final posterDetails = _searchSeerr || SettingsService.instance.read(SettingsService.posterDetails);
          FocusNode nodeFor(int index) => index == 0 && ownsFirstFocus
              ? firstResultFocusNode
              : _resultNodes.putIfAbsent(
                  mediaHits[index].globalKey,
                  () => FocusNode(debugLabel: 'SearchResult_$index'),
                );
          return SliverGrid.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              childAspectRatio: posterDetails ? 2 / 3.5 : 2 / 3,
              mainAxisExtent: episodeGrid ? (constraints.crossAxisExtent - (columns - 1) * 18) / columns * 9 / 16 + 47 : null,
              crossAxisSpacing: 18,
              mainAxisSpacing: 20,
            ),
            itemCount: mediaHits.length,
            itemBuilder: (context, index) {
              final hit = mediaHits[index];
              final item = hit.item;
              final episode = item.kind == MediaKind.episode;
              return _seerrLibraryCard(item, libraryScope, multiServer, (displayItem) => FocusableMediaCard(
                key: Key(item.globalKey),
                item: displayItem,
                groupedShowWatchStatus: watchStatus(hit),
                showPosterDetails: posterDetails || episode,
                fullBleedImage: !posterDetails && !episode,
                episodePosterModeOverride: !episode
                    ? null
                    : episodeGrid
                    ? EpisodePosterMode.episodeThumbnail
                    : EpisodePosterMode.seasonPoster,
                useEpisodePosterFallback: episode,
                onTap: () => unawaited(_openSearchResult(item)),
                viewModeOverride: ViewMode.grid,
                focusNode: nodeFor(index),
                onRefresh: updateItem,
                onListRefresh: refresh,
                onNavigateLeft: index % columns == 0 ? _navigateToSidebar : null,
                onNavigateUp: ownsFirstFocus && index < columns
                    ? (suggestions
                          ? _focusAboveSuggestions
                          : (!_showFilterChips ? _focusSearchScopeOrInput : _focusFilterChips))
                    : null,
                onFocusChange: (focus) {
                  if (focus) _selectPreview(item);
                },
                showServerName: showServerName && (item.raw?['lurokaCopyCount'] as int? ?? 1) == 1,
                libraryName: (item.raw?['lurokaCopyCount'] as int? ?? 1) > 1 ? null : libraries.libraryLabelFor(item),
              ));
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SettingValueBuilder<bool>(
      pref: SettingsService.posterDetails,
      builder: (context, _, _) => _buildSearchContent(context),
    );
  }

  Widget _buildSearchContent(BuildContext context) {
    final seerr = context.watch<CatalogSourcesProvider?>()?.seerrSource;
    final matchesConnection = seerr != null && identical(seerr, _seerrScopeIdentity);
    if (widget.seerrOnly && !matchesConnection) return const Scaffold();
    if (_searchSeerr && !matchesConnection) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted &&
            _searchSeerr &&
            !identical(context.read<CatalogSourcesProvider?>()?.seerrSource, _seerrScopeIdentity)) {
          _selectSearchScope(false);
        }
      });
    }
    final showScope = seerr != null && !widget.seerrOnly;
    final hint = widget.seerrOnly ? t.explore.searchHint(source: seerr!.displayName) : t.search.hint;
    final canShowResults = !_searchSeerr || matchesConnection;
    return Scaffold(
      body: TvScreenInsets(
        child: SafeArea(
          child: CustomScrollView(
            controller: _mobileScroll,
            primary: false,
            slivers: [
              DesktopSliverAppBar(title: Text(widget.seerrOnly ? hint : t.common.search), floating: true),
              SliverToBoxAdapter(
                child: SearchInputField(
                  controller: searchController,
                  focusNode: searchFocusNode,
                  debugLabel: searchDebugLabel,
                  hintText: hint,
                  tvTextInputController: _tvTextInputController,
                  onNavigateLeft: _navigateToSidebar,
                  onNavigateUp: PlatformDetector.isTV() ? _navigateToSidebar : null,
                  onNavigateDown: showScope ? _focusSearchScopeOrInput : _focusContentBelowScope,
                  onEditingComplete: PlatformDetector.isTV() ? handleSearchSubmit : null,
                  onBack: () {
                    if (searchController.text.isNotEmpty) {
                      searchController.clear();
                    } else if (widget.seerrOnly) {
                      unawaited(Navigator.of(context).maybePop());
                    } else {
                      _navigateToSidebar();
                    }
                  },
                ),
              ),
              if (showScope) _buildSearchScope(),
              if (canShowResults && PlatformDetector.isTV() &&
                  (_focusedResult != null ||
                      (!_searchSeerr && searchController.text.trim().isEmpty && _suggestions.isNotEmpty)))
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _SearchPreviewHeader(
                    expandedHeight: MediaQuery.viewInsetsOf(context).bottom > 0
                        ? 88
                        : (MediaQuery.sizeOf(context).height * 0.26).clamp(130.0, 210.0),
                    preview: _preview,
                    builder: (context, value) {
                      return StudioCinematicSpotlight(
                        collapsed: MediaQuery.viewInsetsOf(context).bottom > 0,
                        item: value.item,
                        artwork: value.artwork,
                        client: context.tryGetMediaClientForServer(serverIdOrNull(value.artwork.serverId)),
                        tint: Theme.of(context).colorScheme.primary,
                        overviewFocus: _previewFocus,
                        onOverview: () => unawaited(_showOverview()),
                        onNavigateUp: _focusInputForNavigation,
                        onNavigateDown: firstResultFocusNode.requestFocus,
                      );
                    },
                  ),
                ),
              if (canShowResults && isSearching && searchResults.isNotEmpty)
                const SliverToBoxAdapter(child: LinearProgressIndicator(minHeight: 2)),
              if (!canShowResults)
                const SliverToBoxAdapter(child: SizedBox.shrink())
              else if (isSearching && searchResults.isEmpty)
                LoadingIndicatorBox.sliver
              else if (_searchSeerr && !hasSearched && searchController.text.trim().isEmpty)
                SliverFillRemaining(
                  child: StateMessageWidget(
                    message: t.explore.searchPrompt(source: 'Seerr'),
                    icon: Symbols.search_rounded,
                    iconSize: 80,
                  ),
                )
              else if (!hasSearched && searchController.text.trim().isEmpty) ...[
                if (_recentSearches.isNotEmpty) _buildRecentSearches(),
                if (_suggestions.isNotEmpty) ...[
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
                      child: Text(t.searchDiscovery.suggestions, style: Theme.of(context).textTheme.titleMedium),
                    ),
                  ),
                  _buildResultsShelf(context, suggestions: true),
                ] else if (_recentSearches.isEmpty)
                  SliverFillRemaining(
                    child: StateMessageWidget(
                      message: t.search.searchYourMedia,
                      subtitle: t.search.enterTitleActorOrKeyword,
                      icon: Symbols.search_rounded,
                      iconSize: 80,
                    ),
                  ),
              ] else if (lastSearchFailed)
                SliverFillRemaining(
                  child: StateMessageWidget(
                    message: t.explore.searchFailed,
                    subtitle: _searchErrorMessage,
                    icon: Symbols.error_rounded,
                    iconSize: 80,
                  ),
                )
              else if (searchResults.isEmpty)
                SliverFillRemaining(
                  child: StateMessageWidget(
                    message: t.messages.noResultsFound,
                    subtitle: t.search.tryDifferentTerm,
                    icon: Symbols.search_off_rounded,
                    iconSize: 80,
                  ),
                )
              else ...[
                if (_partialSearchFailure)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                      child: Text(t.messages.searchPartialResults),
                    ),
                  ),
                if (_showFilterChips) _buildFilterChips(),
                _buildResultsShelf(context),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchPreviewHeader extends SliverPersistentHeaderDelegate {
  const _SearchPreviewHeader({required this.expandedHeight, required this.preview, required this.builder});

  final double expandedHeight;
  final HomePreviewController preview;
  final Widget Function(BuildContext, HomePreview) builder;

  @override
  double get minExtent => 58;

  @override
  double get maxExtent => expandedHeight;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) => SizedBox.expand(
    child: ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: ValueListenableBuilder<HomePreview?>(
        valueListenable: preview,
        builder: (context, value, _) {
          if (value == null) return const SizedBox.shrink();
          if (shrinkOffset > 0) {
            return FocusedMediaInfo(key: const ValueKey('search-focused-result-info'), item: value.item);
          }
          return builder(context, value);
        },
      ),
    ),
  );

  @override
  bool shouldRebuild(covariant _SearchPreviewHeader oldDelegate) =>
      expandedHeight != oldDelegate.expandedHeight || preview != oldDelegate.preview || builder != oldDelegate.builder;
}

final class _SearchUnavailableException implements Exception {
  const _SearchUnavailableException();
}

/// One chip of the search results filter strip.
sealed class _SearchFilter {
  const _SearchFilter();
}

final class _AllResults extends _SearchFilter {
  const _AllResults();
}

final class _KindResults extends _SearchFilter {
  final MediaKind kind;

  const _KindResults(this.kind);

  @override
  bool operator ==(Object other) => other is _KindResults && other.kind == kind;

  @override
  int get hashCode => kind.hashCode;
}

final class _PeopleResults extends _SearchFilter {
  const _PeopleResults();
}
