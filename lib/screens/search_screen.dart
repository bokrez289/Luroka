import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

import '../exceptions/media_server_exceptions.dart';
import '../focus/focusable_text_field.dart';
import '../focus/focusable_button.dart';
import '../focus/key_event_utils.dart';
import '../i18n/strings.g.dart';
import '../media/ids.dart';
import '../media/catalog_item_ref.dart';
import '../media/media_item.dart';
import '../media/media_item_types.dart';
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
import '../widgets/library_overview_preview.dart';
import '../widgets/touch_spotlight.dart';
import '../utils/formatters.dart';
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

part 'tv_search_strip.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.seerrOnly = false, this.onBack});

  final bool seerrOnly;
  final VoidCallback? onBack;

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
  FocusNode? _pendingScopeDown;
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
  final _backFocus = FocusNode(debugLabel: 'SearchBack');
  final _titles = GlobalKey<_SearchStripState>();
  final _episodes = GlobalKey<_SearchStripState>();
  static const _textInput = MethodChannel('com.luroka/text_input');
  bool _voiceAvailable = false;
  late final HomePreviewController _preview;
  List<MediaItem> _suggestions = const [];
  final _suggestionAbort = AbortController();
  int _suggestionGeneration = 0;
  final _queryCache = <String, ({DateTime at, SearchAggregationResult result})>{};
  String _cacheScope = '';
  bool _forceSearch = false;
  String _requestQuery = '';
  final _libraryScopeFocus = FocusNode(debugLabel: 'SearchScopeLibrary');
  final _seerrScopeFocus = FocusNode(debugLabel: 'SearchScopeSeerr');
  final _trySeerrFocus = FocusNode(debugLabel: 'SearchEmptySeerr');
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
      includeMovieLogo: true,
      includeShowMetadata: true,
      preferBackdrops: true,
      resolveClient: (item) => context.tryGetMediaClientForServer(serverIdOrNull(item.serverId)),
      canFetch: () => mounted && TickerMode.valuesOf(context).enabled && (ModalRoute.of(context)?.isCurrent ?? false),
      lookupCatalog: _loadSeerrPreview,
    );
    FocusUtils.requestFocusAfterBuild(this, searchFocusNode);
    if (Platform.isAndroid) unawaited(_checkVoice());
    if (!widget.seerrOnly) {
      unawaited(_bindHiddenLibraries());
      unawaited(_loadRecentSearches());
      unawaited(_loadSuggestions());
    }
  }

  Future<void> _checkVoice() async {
    try {
      final available = await _textInput.invokeMethod<bool>('hasVoiceSearch');
      if (mounted && available == true) setState(() => _voiceAvailable = true);
    } on PlatformException {
      // Some TV firmware disables speech recognition.
    } on MissingPluginException {
      return;
    }
  }

  Future<void> _voiceSearch() async {
    final scope = _seerrScopeIdentity;
    final profile = (await StorageService.getInstance()).getActiveProfileId();
    if (!mounted || !TickerMode.valuesOf(context).enabled) return;
    if (PlatformDetector.isTV()) {
      _tvTextInputController.closeTextInput();
    } else {
      searchFocusNode.unfocus();
    }
    try {
      final text = await _textInput.invokeMethod<String>('voiceSearch');
      if (text == null || text.trim().isEmpty || !mounted) return;
      final storage = await StorageService.getInstance();
      if (!mounted ||
          profile != storage.getActiveProfileId() ||
          !identical(scope, _seerrScopeIdentity) ||
          !TickerMode.valuesOf(context).enabled ||
          ModalRoute.isCurrentOf(context) != true) {
        return;
      }
      submitSearchQuery(text);
    } on PlatformException {
      if (mounted) _focusInputForNavigation();
    }
  }

  Future<MediaItem?> _loadSeerrPreview(MediaItem item) {
    final catalog = item.catalogItem;
    final id = catalog?.ids.tmdb;
    final source = _seerrSource;
    if (id == null ||
        catalog == null ||
        catalog.source != CatalogSourceId.seerr ||
        source == null ||
        !identical(source, _seerrScopeIdentity)) {
      return Future.value();
    }
    final key = (source, item);
    if (_seerrPreviewCache[key] case final cached?) return cached;
    final sources = context.read<CatalogSourcesProvider>();
    bool current() =>
        mounted && _searchSeerr && identical(source, _seerrSource) && identical(source, _seerrScopeIdentity);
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
        final personalRequest = context.select<SeerrRequestsProvider?, RequestProgress?>(
          (requests) => source != null && requests?.connection != null && identical(requests!.connection, source.client)
              ? requests.searchProgressFor(catalog.kind, catalog.ids.tmdb)
              : null,
        );
        return builder(
          display.copyWith(
            raw: {
              ...?display.raw,
              'lurokaSeerrSearch': true,
              'lurokaAvailable': snapshot.connectionState == ConnectionState.done && snapshot.data == true,
              'lurokaSeerrPersonalRequest': ?personalRequest,
            },
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _mobileScroll.dispose();
    _suggestionAbort.abort();
    _suggestionGeneration++;
    _preview.dispose();
    _backFocus.dispose();
    _libraryScopeFocus.dispose();
    _seerrScopeFocus.dispose();
    _trySeerrFocus.dispose();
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
          _finishScopeDown();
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
    _pendingScopeDown = null;
    _activeSearchAbort?.abort();
    _activeSearchAbort = null;
    _pendingSearchOutcome = null;
  }

  @override
  void onSearchError(Object error) {
    _pendingScopeDown = null;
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
    _pendingScopeDown = null;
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
    final first = _titles.currentState?.hasFocus == true
        ? _visibleResults
                  .whereType<MediaSearchHit>()
                  .where((hit) => hit.globalKey == _focusedResult?.globalKey)
                  .firstOrNull
                  ?.item ??
              _firstMediaResult
        : _firstMediaResult;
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
    _finishScopeDown();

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
      if (PlatformDetector.isTV() && !isSearching) {
        _focusFirstResult();
        return;
      }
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
      final client = multiServer.getClientForServer(ServerId(serverId));
      final updated = await client?.fetchItem(source.id);
      if (!mounted ||
          updated == null ||
          !identical(client, multiServer.getClientForServer(ServerId(serverId))) ||
          updated.id != source.id ||
          updated.kind != source.kind ||
          updated.backend != source.backend ||
          updated.serverId != null && updated.serverId != serverId ||
          !KidsProfileService.instance.allows(updated)) {
        return;
      }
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
      if (_focusedResult?.globalKey == source.globalKey) {
        _focusedResult = merged;
        _preview.select(merged, rowTitle: t.common.search, alreadyFetched: true);
      }
      if (replaced) setState(() {});
    } catch (e) {
      appLogger.d('Search item refresh skipped for ${source.globalKey}', error: e);
    }
  }

  void _navigateToSidebar() {
    if (!widget.seerrOnly) MainScreenFocusScope.focusSidebarOf(context);
  }

  void _leaveSearch() {
    _pendingScopeDown = null;
    _focusResultsForQuery = null;
    if (widget.seerrOnly) {
      unawaited(Navigator.of(context).maybePop());
    } else {
      (widget.onBack ?? _navigateToSidebar)();
    }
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
  Future<void> _openSearchResult(MediaItem item, {bool play = false}) async {
    if (_openingResult) return;
    if (item.catalogItem?.source == CatalogSourceId.seerr &&
        (_seerrSource == null || !identical(_seerrSource, _seerrScopeIdentity))) {
      return;
    }
    _openingResult = true;
    final origin = FocusManager.instance.primaryFocus;
    final touch = PlatformDetector.isMobile(context);
    final offset = touch && _mobileScroll.hasClients ? _mobileScroll.offset : null;
    final query = searchController.text;
    final scope = _searchSeerr;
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
      if (play && !selected.isCatalogItem) {
        final target = selected;
        await playFeaturedVideo(
          context,
          target,
          resolveClient: () =>
              (_hiddenLibraries?.allowsItem(target) ?? true) ? context.getMediaClientForItemOrNull(target) : null,
          onRefresh: (source) => unawaited(updateItem(source)),
        );
        return;
      }
      await navigateToMediaItem(context, selected, onRefresh: (source) => unawaited(updateItem(source)));
    } finally {
      _openingResult = false;
      if (offset != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || !_mobileScroll.hasClients || query != searchController.text || scope != _searchSeerr) return;
          final position = _mobileScroll.position;
          if (position.hasContentDimensions &&
              !position.isScrollingNotifier.value &&
              (position.pixels - offset).abs() > 1) {
            position.jumpTo(offset.clamp(0, position.maxScrollExtent));
          }
        });
      } else if (mounted && origin?.context?.mounted == true && (ModalRoute.of(context)?.isCurrent ?? false)) {
        origin!.requestFocus();
      }
    }
  }

  MediaItem? get _firstMediaResult => _visibleResults
      .whereType<MediaSearchHit>()
      .where((hit) => !PlatformDetector.isTV() || !hit.item.isEpisode)
      .firstOrNull
      ?.item;

  bool get _tvLibrary => PlatformDetector.isTV() && !_searchSeerr;

  static const _tvKinds = [MediaKind.movie, MediaKind.show, MediaKind.episode];

  List<_SearchFilter> get _filterOptions => [
    const _AllResults(),
    if (_tvLibrary)
      for (final kind in _tvKinds) _KindResults(kind),
    if (_tvLibrary && !KidsProfileService.instance.isActiveKids) const _PeopleResults(),
    for (final kind in _candidateKinds)
      if (!_tvLibrary || !_tvKinds.contains(kind)) _KindResults(kind),
    if (!_tvLibrary && _searchPeople.isNotEmpty) const _PeopleResults(),
  ];

  /// Keep the TV library strip stable while each server's matches arrive.
  bool get _showFilterChips => _tvLibrary
      ? searchController.text.trim().isNotEmpty
      : _candidateKinds.length + (_searchPeople.isEmpty ? 0 : 1) > 1;

  bool _hasCandidatesFor(_SearchFilter filter) => switch (filter) {
    _AllResults() => true,
    _KindResults(:final kind) => _candidateKinds.contains(kind),
    _PeopleResults() => !KidsProfileService.instance.isActiveKids && _searchPeople.isNotEmpty,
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
    if (_visibleResults.isEmpty) return;
    if (_titles.currentState?.widget.firstFocus != null) {
      _titles.currentState!.focusSelected();
    } else if (_episodes.currentState?.widget.firstFocus != null) {
      _episodes.currentState!.focusSelected();
    } else {
      firstResultFocusNode.requestFocus();
    }
  }

  void _focusSuggestions() {
    if (_titles.currentState case final titles?) {
      titles.focusSelected();
    } else {
      firstResultFocusNode.requestFocus();
    }
  }

  void _selectSearchScope(bool seerr) {
    if (_searchSeerr == seerr) return;
    final query = searchController.text.trim();
    cancelPendingSearch();
    onSearchInvalidated();
    _focusResultsForQuery = null;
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

  void _finishScopeDown() {
    final origin = _pendingScopeDown;
    if (origin == null) return;
    _pendingScopeDown = null;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted &&
          origin.hasFocus &&
          TickerMode.valuesOf(context).enabled &&
          ModalRoute.isCurrentOf(context) == true) {
        _focusContentBelowScope();
      }
    });
  }

  void _focusContentBelowScope() {
    if (isSearching && searchResults.isEmpty) {
      _pendingScopeDown = FocusManager.instance.primaryFocus;
    } else if (!_searchSeerr && searchResults.isEmpty && _trySeerrFocus.parent != null) {
      _trySeerrFocus.requestFocus();
    } else if (_showRecentSearches) {
      _recentSearchFocusNodes[_recentSearches.first]?.requestFocus();
    } else if (_visibleResults.isNotEmpty) {
      if (_showFilterChips) {
        _focusFilterChips();
      } else {
        _focusFirstResult();
      }
    } else if (!_searchSeerr && searchController.text.trim().isEmpty && _suggestions.isNotEmpty) {
      _focusSuggestions();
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

  Widget _buildSearchScope() => Padding(
    padding: PlatformDetector.isTV() ? EdgeInsets.zero : const EdgeInsets.fromLTRB(16, 0, 16, 12),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FocusableTabChip(
          editorial: PlatformDetector.isTV() || PlatformDetector.isMobile(context),
          label: t.navigation.libraries,
          isSelected: !_searchSeerr,
          focusNode: _libraryScopeFocus,
          onSelect: () => _selectSearchScope(false),
          onNavigateLeft: PlatformDetector.isTV() ? _focusInputForNavigation : _navigateToSidebar,
          onNavigateRight: _seerrScopeFocus.requestFocus,
          onNavigateUp: _focusInputForNavigation,
          onNavigateDown: _focusContentBelowScope,
          onBack: _leaveSearch,
        ),
        const SizedBox(width: 8),
        FocusableTabChip(
          editorial: PlatformDetector.isTV() || PlatformDetector.isMobile(context),
          label: 'Seerr',
          isSelected: _searchSeerr,
          focusNode: _seerrScopeFocus,
          onSelect: () => _selectSearchScope(true),
          onNavigateLeft: _libraryScopeFocus.requestFocus,
          onNavigateUp: _focusInputForNavigation,
          onNavigateDown: _focusContentBelowScope,
          onBack: _leaveSearch,
        ),
      ],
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
                    onNavigateDown: _suggestions.isNotEmpty ? _focusSuggestions : null,
                    onBack: _leaveSearch,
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
    final active = _selectedFilter;
    Widget chip(_SearchFilter filter) {
      final index = filters.indexOf(filter);
      return FocusableTabChip(
        editorial: PlatformDetector.isTV() || PlatformDetector.isMobile(context),
        label: _filterLabel(filter),
        isSelected: active == filter,
        focusNode: _chipFocusNode(filter),
        onSelect: () => _selectFilter(filter),
        onNavigateLeft: index <= 0 ? _navigateToSidebar : () => _chipFocusNode(filters[index - 1]).requestFocus(),
        onNavigateRight: index + 1 < filters.length ? () => _chipFocusNode(filters[index + 1]).requestFocus() : null,
        onNavigateUp: _focusSearchScopeOrInput,
        onNavigateDown: active == filter || !PlatformDetector.isTV()
            ? _focusFirstResult
            : () {
                _selectFilter(filter);
                if (_visibleResults.isNotEmpty) FocusUtils.requestFocusAfterBuild(this, firstResultFocusNode);
              },
        onBack: _leaveSearch,
      );
    }

    return SliverToBoxAdapter(
      child: Padding(
        // The search field's own bottom padding provides the gap above; the
        // results sliver below shrinks its top padding to match (16/16 visual
        // rhythm around the strip instead of the default 24/24).
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: TabChipStrip(
                children: [
                  for (final (index, filter) in filters.indexed) ...[
                    if (index > 0) const SizedBox(width: 8),
                    chip(filter),
                  ],
                ],
              ),
            ),
            if (PlatformDetector.isTV() || PlatformDetector.isLandscapeTablet(context))
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 10, end: 6),
                child: Text(
                  t.explore.totalResults(n: _visibleResults.length),
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                ),
              ),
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

    final mobile = PlatformDetector.isMobile(context);
    final compact = mobile && (MobileKeyboardScope.isVisibleOf(context) || MediaQuery.viewInsetsOf(context).bottom > 0);
    if (mobile && !suggestions && !compact && visible.isNotEmpty) {
      final settings = SettingsService.instance;
      final details = settings.read(SettingsService.posterDetails);
      final hideSpoilers = settings.read(SettingsService.hideSpoilers);
      final media = visible.whereType<MediaSearchHit>();
      final titles = media.where((h) => h.item.isMovie || h.item.isShow).toList();
      final episodes = media.where((h) => h.item.isEpisode).toList();
      final other = media.where((h) => !h.item.isMovie && !h.item.isShow && !h.item.isEpisode).toList();
      final people = visible.whereType<PersonSearchHit>().toList();
      final best = titles.isEmpty || visible.first != titles.first ? null : titles.removeAt(0);
      final tablet = PlatformDetector.isLandscapeTablet(context);
      Widget heading(String text) => SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4, 12, 4, 6),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  text,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              if (!tablet && text == t.search.bestMatch)
                Flexible(
                  child: Text(
                    t.explore.totalResults(n: visible.length),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
            ],
          ),
        ),
      );

      Widget card(MediaSearchHit hit, {bool feature = false}) {
        final item = hit.item;
        final list = !item.isEpisode && !item.isMovie && !item.isShow;
        Widget buildCard(MediaItem? enriched) => _seerrLibraryCard(
          item,
          libraryScope,
          multiServer,
          (display) => FocusableMediaCard(
            key: ValueKey(item.globalKey),
            item: display,
            groupedShowWatchStatus: watchStatus(hit),
            focusNode: hit == visible.first ? firstResultFocusNode : null,
            onTap: () => _openSearchResult(item),
            onRefresh: updateItem,
            onListRefresh: refresh,
            disableScale: true,
            showServerName: showServerName && (item.raw?['lurokaCopyCount'] as int? ?? 1) == 1,
            libraryName: (item.raw?['lurokaCopyCount'] as int? ?? 1) > 1 ? null : libraries.libraryLabelFor(item),
            viewModeOverride: list ? ViewMode.list : ViewMode.grid,
            fullBleedImage: !list,
            showPosterDetails: details && !item.isEpisode,
            episodePosterModeOverride: item.isEpisode ? EpisodePosterMode.episodeThumbnail : null,
            useEpisodePosterFallback: item.isEpisode,
            posterCaption: item.isEpisode ? _SearchLabel(item: item, hideSpoilers: hideSpoilers) : null,
            gridArtwork: !feature
                ? null
                : Stack(
                    fit: StackFit.expand,
                    children: [
                      LayoutBuilder(
                        builder: (_, bounds) => _SearchPreview(
                          item: display,
                          width: bounds.maxWidth,
                          preview: _preview,
                          hideSpoilers: hideSpoilers,
                        ),
                      ),
                      if (!item.isCatalogItem && context.getMediaClientForItemOrNull(item) != null)
                        PositionedDirectional(
                          end: 8,
                          top: 4,
                          child: IconButton.filled(
                            tooltip: t.common.play,
                            icon: const Icon(Icons.play_arrow_rounded),
                            onPressed: () => _openSearchResult(item, play: true),
                          ),
                        ),
                    ],
                  ),
          ),
          displayItem: enriched,
        );
        if (item.catalogItem?.source != CatalogSourceId.seerr) return buildCard(null);
        return FutureBuilder<MediaItem?>(
          key: ValueKey(item.globalKey),
          future: _loadSeerrPreview(item),
          builder: (_, snapshot) => buildCard(snapshot.data),
        );
      }

      return SliverLayoutBuilder(
        builder: (context, space) {
          final width = space.crossAxisExtent - 24;
          final columns = touchPosterColumns(context, width);
          final beside = tablet && best != null ? (columns ~/ 2).clamp(0, titles.length) : 0;
          Widget grid(List<MediaSearchHit> rows, int count, double ratio) => SliverGrid.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: count,
              crossAxisSpacing: 4,
              mainAxisSpacing: 6,
              childAspectRatio: ratio,
            ),
            itemCount: rows.length,
            itemBuilder: (_, i) => card(rows[i]),
          );
          final peoplePerRow = tablet ? (width / MediaQuery.textScalerOf(context).scale(245)).floor().clamp(1, 5) : 1;
          final personRows = SliverList.builder(
            itemCount: (people.length / peoplePerRow).ceil(),
            itemBuilder: (_, i) => Row(
              children: [
                for (final hit in people.skip(i * peoplePerRow).take(peoplePerRow))
                  SizedBox(
                    width: width / peoplePerRow,
                    child: PersonSearchRow(
                      key: ValueKey(hit.globalKey),
                      person: hit.person,
                      showServerName: showServerName,
                      focusNode: hit == visible.first ? firstResultFocusNode : null,
                      onNavigateLeft: _navigateToSidebar,
                    ),
                  ),
              ],
            ),
          );
          return SliverPadding(
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 30),
            sliver: SliverMainAxisGroup(
              slivers: [
                if (visible.first is PersonSearchHit) ...[heading(t.search.people), personRows],
                if (best != null) ...[
                  heading(t.search.bestMatch),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height:
                          (tablet ? width / columns * 1.5 : width * .58).clamp(203.0, 340.0) +
                          (MediaQuery.textScalerOf(context).scale(14) - 14).clamp(0, 18) * 5,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(child: card(best, feature: true)),
                          for (final hit in titles.take(beside))
                            SizedBox(
                              width: width / columns,
                              child: Padding(padding: const EdgeInsetsDirectional.only(start: 4), child: card(hit)),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
                if (titles.length > beside) ...[
                  heading(t.accountPreferences.watchedIndicatorOptions.moviesAndShows),
                  grid(titles.skip(beside).toList(), columns, 2 / 3),
                ],
                if (episodes.isNotEmpty) ...[
                  heading(t.libraries.groupings.episodes),
                  grid(episodes, (width / 278).round().clamp(1, 5), 16 / 9),
                ],
                if (other.isNotEmpty)
                  SliverList.builder(itemCount: other.length, itemBuilder: (_, i) => card(other[i])),
                if (people.isNotEmpty && visible.first is! PersonSearchHit) ...[heading(t.search.people), personRows],
              ],
            ),
          );
        },
      );
    }
    if (!isTv || visible.any((hit) => hit is PersonSearchHit)) {
      return buildResultsSliver(
        childCount: visible.length,
        // Half the default top padding when the chip strip sits directly above:
        // the strip already separates results from the search field.
        padding: showChips ? const EdgeInsets.fromLTRB(16, 8, 16, 16) : const EdgeInsets.all(16),
        (context, index) {
          final isFirst = index == 0;
          final onNavigateUp = isFirst && ownsFirstFocus
              ? (suggestions ? _focusAboveSuggestions : (showChips ? _focusFilterChips : _focusSearchScopeOrInput))
              : null;
          Widget mediaCard(MediaItem item, {ShowWatchStatus? groupedStatus}) => FocusableMediaCard(
            key: Key(item.globalKey),
            item: item,
            groupedShowWatchStatus: groupedStatus,
            onTap: () => unawaited(_openSearchResult(item)),
            viewModeOverride: ViewMode.list,
            compactList: compact,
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
    final hits = visible.whereType<MediaSearchHit>();
    final titles = hits.where((hit) => !hit.item.isEpisode).toList();
    final episodes = hits.where((hit) => hit.item.isEpisode).toList();
    final above = suggestions
        ? _focusAboveSuggestions
        : showChips
        ? _focusFilterChips
        : _focusSearchScopeOrInput;
    final settings = SettingsService.instance;
    final hideSpoilers = settings.read(SettingsService.hideSpoilers);
    final details = _searchSeerr || settings.read(SettingsService.posterDetails);

    Widget strip(List<MediaSearchHit> rows, {required bool episode}) {
      final first = !episode || titles.isEmpty;
      return _SearchStrip(
        key: episode ? _episodes : _titles,
        resultsFor: (lastSearchedQuery, _selectedFilter),
        hits: rows,
        episode: episode,
        firstFocus: ownsFirstFocus && first ? firstResultFocusNode : null,
        builder: (index, node, expandedWidth, select, left, right) {
          final hit = rows[index];
          final item = hit.item;
          return _seerrLibraryCard(
            item,
            libraryScope,
            multiServer,
            (displayItem) => FocusableMediaCard(
              key: Key(item.globalKey),
              item: displayItem,
              groupedShowWatchStatus: watchStatus(hit),
              disableScale: true,
              scrollAtEdge: true,
              showPosterDetails: !episode && details,
              fullBleedImage: true,
              posterCaption: episode
                  ? _SearchLabel(item: item, hideSpoilers: hideSpoilers)
                  : expandedWidth != null
                  ? _SearchPreview(item: item, width: expandedWidth, preview: _preview, hideSpoilers: hideSpoilers)
                  : !item.isMovie && !item.isShow
                  ? _SearchLabel(item: item, hideSpoilers: hideSpoilers)
                  : null,
              episodePosterModeOverride: episode ? EpisodePosterMode.episodeThumbnail : null,
              useEpisodePosterFallback: episode,
              onTap: () => unawaited(_openSearchResult(item)),
              viewModeOverride: ViewMode.grid,
              focusNode: node,
              onRefresh: updateItem,
              onListRefresh: refresh,
              onNavigateLeft: left ?? _navigateToSidebar,
              onNavigateRight: right,
              onNavigateUp: first ? (ownsFirstFocus ? above : null) : () => _titles.currentState?.focusSelected(),
              onNavigateDown: !episode && episodes.isNotEmpty ? () => _episodes.currentState?.focusSelected() : null,
              onBack: _leaveSearch,
              onFocusChange: (focus) {
                if (!focus) return;
                if (!episode) _selectPreview(item);
                select();
              },
              showServerName: showServerName && (item.raw?['lurokaCopyCount'] as int? ?? 1) == 1,
              libraryName: (item.raw?['lurokaCopyCount'] as int? ?? 1) > 1 ? null : libraries.libraryLabelFor(item),
            ),
          );
        },
      );
    }

    // Reserve room for people; suggestions and long title rows share a height.
    if (titles.isNotEmpty && episodes.isEmpty) {
      final shared = results != null;
      final few = titles.length <= 3;
      return SliverLayoutBuilder(
        builder: (context, space) => SliverToBoxAdapter(
          child: SizedBox(
            height: (space.viewportMainAxisExtent - space.precedingScrollExtent - 16).clamp(
              space.crossAxisExtent * .23,
              space.crossAxisExtent *
                  (shared
                      ? .27
                      : few
                      ? .36
                      : .315),
            ),
            child: strip(titles, episode: false),
          ),
        ),
      );
    }

    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (titles.isNotEmpty) strip(titles, episode: false),
          if (episodes.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 10, 22, 2),
              child: Text(
                t.libraries.groupings.episodes,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            strip(episodes, episode: true),
          ],
        ],
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _preview.setActive(TickerMode.valuesOf(context).enabled && ModalRoute.isCurrentOf(context) != false);
  }

  @override
  Widget build(BuildContext context) {
    final search = SettingsBuilder(
      prefs: const [
        SettingsService.posterDetails,
        SettingsService.posterRating,
        SettingsService.hideSpoilers,
        SettingsService.libraryDensity,
      ],
      builder: _buildSearchContent,
    );
    if (!PlatformDetector.isTV()) return search;
    return Focus(
      canRequestFocus: false,
      onKeyEvent: (_, event) => handleBackKeyAction(event, _leaveSearch),
      child: search,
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
    final offerSeerr =
        showScope &&
        !_searchSeerr &&
        !isSearching &&
        !lastSearchFailed &&
        lastSearchedQuery.isNotEmpty &&
        lastSearchedQuery == searchController.text.trim();
    final hint = widget.seerrOnly ? t.explore.searchHint(source: seerr!.displayName) : t.search.hint;
    final canShowResults = !_searchSeerr || matchesConnection;
    final tv = PlatformDetector.isTV();

    final tablet = PlatformDetector.isLandscapeTablet(context);
    final input = SearchInputField(
      controller: searchController,
      focusNode: searchFocusNode,
      debugLabel: searchDebugLabel,
      hintText: hint,
      inline: tv || tablet,
      tvTextInputController: _tvTextInputController,
      onVoice: _voiceAvailable ? _voiceSearch : null,
      onNavigateLeft: tv ? _backFocus.requestFocus : _navigateToSidebar,
      onNavigateRight: tv && showScope ? _libraryScopeFocus.requestFocus : null,
      onNavigateUp: tv ? _navigateToSidebar : null,
      onNavigateDown: showScope ? _focusSearchScopeOrInput : _focusContentBelowScope,
      onEditingComplete: tv ? handleSearchSubmit : null,
      onBack: () {
        if (!tv && searchController.text.isNotEmpty) {
          searchController.clear();
        } else {
          _leaveSearch();
        }
      },
    );
    final results = CustomScrollView(
      controller: _mobileScroll,
      primary: false,
      slivers: [
        if (tablet)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
              child: Row(
                children: [
                  if (ModalRoute.of(context)?.canPop == true) const BackButton(),
                  if (!widget.seerrOnly)
                    ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * .2),
                      child: Text(
                        t.common.search,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                  const SizedBox(width: 16),
                  Expanded(child: input),
                  if (showScope)
                    Flexible(
                      child: FittedBox(fit: BoxFit.scaleDown, child: _buildSearchScope()),
                    ),
                ],
              ),
            ),
          )
        else if (!tv) ...[
          DesktopSliverAppBar(title: Text(widget.seerrOnly ? hint : t.common.search), floating: true),
          SliverToBoxAdapter(child: input),
          if (showScope)
            SliverToBoxAdapter(
              child: Center(
                child: FittedBox(fit: BoxFit.scaleDown, child: _buildSearchScope()),
              ),
            ),
        ],
        if (canShowResults && isSearching && searchResults.isNotEmpty)
          const SliverToBoxAdapter(child: LinearProgressIndicator(minHeight: 2)),
        if (_tvLibrary && _showFilterChips) _buildFilterChips(),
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
        else if (_tvLibrary && _selectedFilter is! _AllResults && _visibleResults.isEmpty)
          if (isSearching)
            LoadingIndicatorBox.sliver
          else
            SliverFillRemaining(
              child: StateMessageWidget(
                message: t.messages.noResultsFound,
                subtitle: _filterLabel(_selectedFilter),
                icon: Symbols.search_off_rounded,
              ),
            )
        else if (searchResults.isEmpty)
          SliverFillRemaining(
            child: StateMessageWidget(
              message: t.messages.noResultsFound,
              subtitle: offerSeerr ? t.explore.notInLibrary : t.search.tryDifferentTerm,
              actionLabel: offerSeerr ? t.seerr.searchAndRequest : null,
              actionIcon: Symbols.search_rounded,
              actionFocusNode: _trySeerrFocus,
              onActionNavigateUp: _focusSearchScopeOrInput,
              onActionNavigateLeft: _navigateToSidebar,
              onActionBack: tv ? _leaveSearch : _focusSearchScopeOrInput,
              onAction: offerSeerr
                  ? () {
                      if (!identical(_seerrSource, seerr)) return;
                      if (_trySeerrFocus.hasFocus) _seerrScopeFocus.requestFocus();
                      _selectSearchScope(true);
                    }
                  : null,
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
          if (!_tvLibrary && _showFilterChips) _buildFilterChips(),
          _buildResultsShelf(context),
        ],
      ],
    );
    return Scaffold(
      body: TvScreenInsets(
        child: SafeArea(
          child: !tv
              ? results
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 8, 16, 4),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final width = constraints.maxWidth;
                          return Row(
                            children: [
                              FocusableButton(
                                focusNode: _backFocus,
                                onPressed: _leaveSearch,
                                onNavigateLeft: _navigateToSidebar,
                                onNavigateRight: _focusInputForNavigation,
                                onNavigateDown: _focusContentBelowScope,
                                autoScroll: false,
                                child: IconButton(
                                  tooltip: t.common.back,
                                  onPressed: _leaveSearch,
                                  icon: const Icon(Icons.arrow_back_rounded),
                                ),
                              ),
                              Expanded(child: input),
                              if (showScope) ...[
                                const SizedBox(width: 14),
                                ConstrainedBox(
                                  constraints: BoxConstraints(maxWidth: width * .35),
                                  child: FittedBox(fit: BoxFit.scaleDown, child: _buildSearchScope()),
                                ),
                              ],
                            ],
                          );
                        },
                      ),
                    ),
                    Expanded(child: results),
                  ],
                ),
        ),
      ),
    );
  }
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
