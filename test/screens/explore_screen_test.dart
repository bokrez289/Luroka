import 'dart:ui' show SemanticsAction;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/providers/seerr_requests_provider.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/models/catalog/catalog_metadata.dart';
import 'package:luroka/navigation/navigation_tabs.dart';
import 'package:luroka/providers/catalog_sources_provider.dart';
import 'package:luroka/providers/explore_provider.dart';
import 'package:luroka/providers/hidden_libraries_provider.dart';
import 'package:luroka/providers/libraries_provider.dart';
import 'package:luroka/providers/multi_server_provider.dart';
import 'package:luroka/screens/explore_screen.dart';
import 'package:luroka/screens/hub_detail_screen.dart';
import 'package:luroka/screens/main_screen.dart';
import 'package:luroka/screens/search_screen.dart';
import 'package:luroka/services/multi_server_manager.dart';
import 'package:luroka/services/storage_service.dart';
import 'package:luroka/services/catalog/catalog_source.dart';
import 'package:luroka/services/catalog/catalog_library_matcher.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:luroka/widgets/catalog_source_logo.dart';
import 'package:luroka/widgets/search_input_field.dart';
import 'package:luroka/widgets/fitting_title_text.dart';
import 'package:luroka/widgets/optimized_media_image.dart' show ClearLogoImage;
import 'package:luroka/widgets/tv_spotlight_background.dart';
import 'package:luroka/widgets/tv_navigation_dock.dart';
import 'package:provider/provider.dart';

import '../test_helpers/cinema_preview.dart';
import 'package:luroka/widgets/touch_spotlight.dart';
import '../test_helpers/prefs.dart';
import '../test_helpers/multi_server_fixtures.dart';

class _FakeCatalogSource implements CatalogSource, CatalogHubSource {
  _FakeCatalogSource(
    this.id,
    this.displayName,
    this.itemId, {
    this.providerHubTitle,
    this.providerHubStyle,
    this.rowItem,
    this.rowTotalResults,
    this.discoverRows = false,
  });

  @override
  final CatalogSourceId id;

  @override
  final String displayName;

  final int? itemId;
  final String? providerHubTitle;
  final CatalogHubStyle? providerHubStyle;
  final CatalogItem? rowItem;
  final int? rowTotalResults;
  final bool discoverRows;
  final WatchlistChangeNotifier _watchlistChanges = WatchlistChangeNotifier();

  /// Search bookkeeping: [searchTitles] overrides the single default hit so a
  /// suite can assert the empty-result state.
  final searchQueries = <String>[];
  List<String>? searchTitles;
  bool searchFails = false;

  @override
  List<CatalogRowId> get supportedRows => [
    if (discoverRows) CatalogRowId.trending,
    CatalogRowId.popularMovies,
    if (discoverRows) ...[CatalogRowId.popularShows, CatalogRowId.upcomingMovies],
  ];

  @override
  bool get supportsWatchlist => false;

  @override
  Listenable get watchlistChanges => _watchlistChanges;

  @override
  Future<CatalogPage> fetchRow(CatalogRowId row, {int page = 1, int limit = 25}) async {
    if (discoverRows) {
      return CatalogPage(
        items: [
          for (int i = 0; i < 6; i++)
            CatalogItem(
              source: id,
              kind: row == CatalogRowId.popularShows ? MediaKind.show : MediaKind.movie,
              title: '${ExploreProvider.rowTitle(row)} $i',
              year: 2024,
              overview: 'A night train carries a group of strangers through the Alps.',
              ids: CatalogItemIds(tmdb: row.index * 100 + i + 1),
            ),
        ],
      );
    }
    final item =
        rowItem ??
        (itemId == null
            ? null
            : CatalogItem(
                source: id,
                kind: MediaKind.movie,
                title: '$displayName Movie',
                ids: CatalogItemIds(tmdb: itemId),
              ));
    return CatalogPage(
      items: [?item],
      hasMore: rowTotalResults != null && rowTotalResults! > 1,
      totalResults: rowTotalResults,
    );
  }

  @override
  Future<List<CatalogItem>> search(String query, {int limit = 30}) async {
    searchQueries.add(query);
    if (searchFails) throw Exception('search boom');
    return [
      for (final title in searchTitles ?? ['$displayName search: $query'])
        CatalogItem(
          source: id,
          kind: MediaKind.movie,
          title: title,
          ids: CatalogItemIds(slug: title),
        ),
    ];
  }

  @override
  Future<List<CatalogHub>> fetchHubs({int limit = 25}) async {
    final title = providerHubTitle;
    if (title == null) return const [];
    return [
      CatalogHub(
        id: 'plex-recommendation',
        title: title,
        style: providerHubStyle,
        page: CatalogPage(
          items: [
            CatalogItem(
              source: id,
              kind: MediaKind.show,
              title: 'Plex Recommendation',
              ids: const CatalogItemIds(plex: 'plex-recommendation'),
            ),
          ],
        ),
      ),
    ];
  }

  @override
  Future<CatalogPage> fetchHub(String id, {int page = 1, int limit = 25}) async => const CatalogPage(items: []);

  @override
  void dispose() => _watchlistChanges.dispose();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeCatalogSourcesProvider extends CatalogSourcesProvider {
  _FakeCatalogSourcesProvider(this.sources);

  final List<CatalogSource> sources;
  CatalogSourceId? _activeId;

  @override
  List<CatalogSource> get connectedSources => sources;

  @override
  CatalogSource? get activeSource {
    for (final source in sources) {
      if (source.id == _activeId) return source;
    }
    return sources.isEmpty ? null : sources.first;
  }

  @override
  Future<void> setActiveSource(CatalogSourceId? id, {void Function()? checkCurrent}) async {
    checkCurrent?.call();
    if (_activeId == id) return;
    _activeId = id;
    notifyListeners();
  }
}

class _RequestConnection extends ChangeNotifier implements SeerrRequestsProvider {
  @override
  bool connected = false;

  void connect(bool value) {
    connected = value;
    notifyListeners();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<_FakeCatalogSourcesProvider> _pumpExplore(
  WidgetTester tester, {
  int? traktItemId = 1,
  int? malItemId = 2,
  bool? tv,
  CatalogItem? traktItem,
  int? traktTotalResults,
  CatalogHubStyle? plexHubStyle,
  SeerrRequestsProvider? requests,
  Size? tabletSize,
  VoidCallback? onSearchClosed,
  bool dock = false,
  bool discoverRows = false,
  bool globalSearch = false,
  bool phoneSources = false,
}) async {
  if (tv != null) TvDetectionService.debugSetAppleTVOverride(tv);
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = tabletSize ?? const Size(1280, 720);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);

  final trakt = _FakeCatalogSource(
    CatalogSourceId.trakt,
    'Trakt',
    traktItemId,
    rowItem: traktItem,
    rowTotalResults: traktTotalResults,
    discoverRows: discoverRows,
  );
  final mal = _FakeCatalogSource(CatalogSourceId.mal, 'MyAnimeList', malItemId);
  final anilist = _FakeCatalogSource(CatalogSourceId.anilist, 'AniList', 3);
  final simkl = _FakeCatalogSource(CatalogSourceId.simkl, 'Simkl', 4);
  final mdblist = _FakeCatalogSource(CatalogSourceId.mdblist, 'MDBList', 5);
  final plex = _FakeCatalogSource(
    CatalogSourceId.plex,
    'Plex',
    6,
    providerHubTitle: 'Trending on Plex',
    providerHubStyle: plexHubStyle,
  );
  final seerr = _FakeCatalogSource(CatalogSourceId.seerr, 'Seerr', 7);
  final cinemeta = _FakeCatalogSource(CatalogSourceId.cinemeta, 'Cinemeta', 8);
  final sources = _FakeCatalogSourcesProvider([
    if (phoneSources) cinemeta,
    trakt,
    mal,
    anilist,
    simkl,
    mdblist,
    plex,
    seerr,
  ]);
  final phoneServer = phoneSources ? testMultiServerProvider(MultiServerManager()) : null;
  final matcher = phoneServer == null ? null : CatalogLibraryMatcher(phoneServer);
  final explore = ExploreProvider(sources, matcher: matcher);
  final actionsKey = GlobalKey<ExploreTvActionsState>();
  final dockKey = GlobalKey<TvNavigationDockState>();
  final screenKey = GlobalKey<ExploreScreenState>();
  final servers = globalSearch ? testMultiServerProvider(MultiServerManager()) : null;
  final hidden = globalSearch ? HiddenLibrariesProvider() : null;
  final libraries = globalSearch ? LibrariesProvider() : null;
  if (servers != null) addTearDown(servers.dispose);
  if (hidden != null) addTearDown(hidden.dispose);
  if (libraries != null) addTearDown(libraries.dispose);
  if (phoneServer != null) addTearDown(phoneServer.dispose);
  if (matcher != null) addTearDown(matcher.dispose);
  void enter() => screenKey.currentState?.focusActiveTabIfReady();
  addTearDown(explore.dispose);
  addTearDown(sources.dispose);
  addTearDown(trakt.dispose);
  addTearDown(mal.dispose);
  addTearDown(anilist.dispose);
  addTearDown(simkl.dispose);
  addTearDown(mdblist.dispose);
  addTearDown(plex.dispose);
  addTearDown(seerr.dispose);
  addTearDown(cinemeta.dispose);

  await tester.pumpWidget(
    TranslationProvider(
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider<CatalogSourcesProvider>.value(value: sources),
          ChangeNotifierProvider<ExploreProvider>.value(value: explore),
          if (servers != null) ChangeNotifierProvider<MultiServerProvider>.value(value: servers),
          if (hidden != null) ChangeNotifierProvider<HiddenLibrariesProvider>.value(value: hidden),
          if (libraries != null) ChangeNotifierProvider<LibrariesProvider>.value(value: libraries),
          if (requests != null) ChangeNotifierProvider<SeerrRequestsProvider>.value(value: requests),
        ],
        child: MaterialApp(
          theme: tabletSize == null
              ? monoTheme(MonoPalette.dark).copyWith(platform: tv == false ? TargetPlatform.linux : null)
              : monoTheme(MonoPalette.dark).copyWith(platform: TargetPlatform.iOS),
          home: MainScreenFocusScope(
            focusSidebar: () => dockKey.currentState?.focusActiveItem(),
            sideNavigationWidth: 0,
            onSearchClosed: onSearchClosed,
            child: !dock
                ? const ExploreScreen()
                : Material(
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: ExploreScreen(key: screenKey, dockActions: actionsKey),
                        ),
                        SizedBox(
                          height: 64,
                          child: TvNavigationDock(
                            key: dockKey,
                            tabs: NavigationTab.getVisibleTabs(isOffline: false, hasFavorites: true, hasExplore: true)
                                .where(
                                  (tab) => ![
                                    NavigationTabId.settings,
                                    NavigationTabId.downloads,
                                    NavigationTabId.search,
                                  ].contains(tab.id),
                                )
                                .toList(),
                            selected: NavigationTabId.explore,
                            onSelected: (_) {},
                            onContent: enter,
                            onNavigateToTrailing: () => actionsKey.currentState?.focusFirst(),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ExploreTvActions(
                                  key: actionsKey,
                                  onBrowseAll: () => screenKey.currentState?.browseActiveShelf(),
                                  onLeft: () => dockKey.currentState?.focusLastItem(),
                                  onDown: enter,
                                ),
                                const SizedBox(width: 155),
                              ],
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
  );
  await tester.pumpAndSettle();
  return sources;
}

_FakeCatalogSource _fakeSource(_FakeCatalogSourcesProvider sources, CatalogSourceId id) =>
    sources.sources.firstWhere((source) => source.id == id) as _FakeCatalogSource;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    LocaleSettings.setLocaleSync(AppLocale.en);
    // The spotlight countdown formats dates; `main.dart` does this at startup.
    await initializeDateFormatting('en');
  });

  setUp(() async {
    resetSharedPreferencesForTest();
    SettingsService.resetForTesting();
    await SettingsService.getInstance();
    await SettingsService.instance.write(SettingsService.posterDetails, true);
    TvDetectionService.debugSetAppleTVOverride(true);
  });

  tearDown(() {
    TvDetectionService.debugSetAppleTVOverride(null);
  });

  for (final tv in [false, true]) {
    testWidgets('My Requests appears only with a profile Seerr connection (TV: $tv)', (tester) async {
      final requests = _RequestConnection();
      addTearDown(requests.dispose);
      await _pumpExplore(tester, tv: tv, requests: requests);
      final action = find.byTooltip(t.seerr.myRequests);
      expect(action, findsNothing);
      requests.connect(true);
      await tester.pumpAndSettle();
      expect(action, findsOneWidget);
      requests.connect(false);
      await tester.pumpAndSettle();
      expect(action, findsNothing);
    });
  }

  for (final size in [const Size(768, 1024), const Size(1024, 768)]) {
    testWidgets('tablet Discovery keeps a reachable source switcher beside the title at $size', (tester) async {
      final sources = await _pumpExplore(tester, tv: false, tabletSize: size);
      final title = find.text(t.lurokaDiscovery.title);
      final switcher = find.byTooltip(t.explore.selectSource);
      expect(tester.getRect(switcher).left, greaterThan(tester.getRect(title).right));
      await tester.tap(switcher);
      await tester.pumpAndSettle();
      await tester.tap(find.text('MyAnimeList'));
      await tester.pumpAndSettle();
      expect(sources.activeSource?.id, CatalogSourceId.mal);
      expect(tester.takeException(), isNull);
    });
  }

  for (final width in [320.0, 344.0, 390.0]) {
    testWidgets('phone source name fits alongside Discover actions at $width', (tester) async {
      await tester.runAsync(
        () =>
            (FontLoader('Inter')
                  ..addFont(rootBundle.load('assets/fonts/Inter-Regular.ttf'))
                  ..addFont(rootBundle.load('assets/fonts/Inter-Bold.ttf')))
                .load(),
      );
      await _pumpExplore(tester, tv: false, tabletSize: Size(width, 800), phoneSources: true);
      final name = find.text('Cinemeta');
      expect(name, findsOneWidget);
      expect(tester.renderObject<RenderParagraph>(name).didExceedMaxLines, isFalse);
      expect(tester.renderObject<RenderParagraph>(find.text(t.lurokaDiscovery.title)).didExceedMaxLines, isFalse);
      expect(find.byTooltip(t.lurokaDiscovery.filterOwned), findsOneWidget);
      expect(find.byTooltip(t.titlePage.more), findsOneWidget);
      await tester.tap(find.byTooltip(t.explore.selectSource));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Trakt').last);
      await tester.pumpAndSettle();
      expect(find.text('Trakt'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  for (final tablet in [false, true]) {
    testWidgets('touch Discover swipes and opens shared Search (tablet: $tablet)', (tester) async {
      await cinemaFonts(tester);
      await tester.runAsync(StorageService.getInstance);
      await _pumpExplore(
        tester,
        tv: false,
        discoverRows: true,
        globalSearch: true,
        tabletSize: tablet ? const Size(1024, 768) : const Size(390, 844),
      );
      final hero = find.byType(TouchSpotlight).hitTestable();
      expect(tester.widget<TouchSpotlight>(hero).item.title, '${t.explore.rows.trending} 0');
      await captureCinema(tester, 'discover-${tablet ? 'tablet' : 'phone'}');
      await tester.fling(hero, Offset(tablet ? -780 : -300, 0), 900);
      await tester.pumpAndSettle();
      expect(tester.widget<TouchSpotlight>(hero).item.title, '${t.explore.rows.trending} 1');
      expect(find.byKey(const ValueKey('discover_shows')), findsNothing);
      expect(find.byType(SearchInputField), findsNothing);
      if (tablet) {
        expect(find.byKey(const ValueKey('discover-next-shelf')).hitTestable(), findsOneWidget);
      }
      await tester.tap(find.byTooltip(t.common.search));
      await tester.pumpAndSettle();
      expect(tester.widget<SearchScreen>(find.byType(SearchScreen)).seerrOnly, isFalse);
    });
  }

  testWidgets('TV Discover opens global Search and returns to Explore', (tester) async {
    PlatformDetector.debugSetIsDesktopOSOverride(false);
    addTearDown(() => PlatformDetector.debugSetIsDesktopOSOverride(null));
    var closed = 0;
    await tester.runAsync(StorageService.getInstance);
    await _pumpExplore(tester, onSearchClosed: () => closed++, globalSearch: true);
    await tester.tap(find.byTooltip(t.common.search));
    await tester.pumpAndSettle();
    expect(tester.widget<SearchScreen>(find.byType(SearchScreen)).seerrOnly, isFalse);
    expect(tester.widget<SearchInputField>(find.byType(SearchInputField)).focusNode.hasFocus, isTrue);
    // Dismiss native input before the remote controls the page again.
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(find.byType(TextField)).readOnly, isTrue);
    expect(closed, 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(closed, 1);
    expect(find.byType(ExploreScreen), findsOneWidget);
  });

  testWidgets('TV global Search returns to Explore and a distinct quick Back goes Home', (tester) async {
    var homes = 0;
    final back = TvSearchBack(active: () => true, home: () => homes++);
    addTearDown(back.cancel);
    await tester.runAsync(StorageService.getInstance);
    await _pumpExplore(tester, onSearchClosed: back.arm, globalSearch: true);
    final explore = tester.state(find.byType(ExploreScreen));
    await tester.tap(find.byTooltip(t.common.search));
    await tester.pumpAndSettle();
    expect(find.byType(SearchInputField), findsOneWidget);
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(tester.state(find.byType(ExploreScreen)), same(explore));
    expect(homes, 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    expect(homes, 1);
  });

  testWidgets('TV source switcher is reachable from the browse rail and changes source', (tester) async {
    final sources = await _pumpExplore(tester);
    tester.state<ExploreScreenState>(find.byType(ExploreScreen)).focusActiveTabIfReady();
    await tester.pump();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'tv_browse_rail');
    expect(find.byTooltip(t.explore.selectSource), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'ExploreSourceSwitcher');

    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.text('MyAnimeList'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();

    expect(sources.activeSource?.id, CatalogSourceId.mal);
    expect(find.text('MyAnimeList'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'tv_browse_rail');
  });

  testWidgets('source switcher announces the active source as its value', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(false);
    final semantics = tester.ensureSemantics();
    final sources = await _pumpExplore(tester);

    var finder = find.bySemanticsLabel(t.explore.selectSource);
    expect(finder, findsOneWidget);
    final node = tester.getSemantics(finder);
    var data = node.getSemanticsData();
    expect(data.value, 'Trakt');
    expect(data.flagsCollection.isButton, isTrue);
    expect(data.hasAction(SemanticsAction.tap), isTrue);

    node.owner!.performAction(node.id, SemanticsAction.tap);
    await tester.pumpAndSettle();
    await tester.tap(find.text('MyAnimeList'));
    await tester.pumpAndSettle();

    expect(sources.activeSource?.id, CatalogSourceId.mal);
    finder = find.bySemanticsLabel(t.explore.selectSource);
    expect(finder, findsOneWidget);
    data = tester.getSemantics(finder).getSemanticsData();
    expect(data.value, 'MyAnimeList');
    expect(data.hasAction(SemanticsAction.tap), isTrue);
    semantics.dispose();
  });

  testWidgets('source switcher exposes every catalog source with its brand logo', (tester) async {
    final sources = await _pumpExplore(tester);
    tester.state<ExploreScreenState>(find.byType(ExploreScreen)).focusActiveTabIfReady();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();

    for (final name in ['Trakt', 'MyAnimeList', 'AniList', 'Simkl', 'MDBList', 'Plex', 'Seerr']) {
      expect(find.text(name), findsAtLeast(1));
    }
    expect(find.byType(CatalogSourceLogo), findsAtLeast(7));

    await tester.tap(find.text('MDBList'));
    await tester.pumpAndSettle();
    expect(sources.activeSource?.id, CatalogSourceId.mdblist);
    expect(find.text('MDBList'), findsOneWidget);
    expect(find.text('MDBList Movie'), findsAtLeast(1));
  });

  testWidgets('Browse all opens the current provider shelf after Back to the dock', (tester) async {
    final sources = await _pumpExplore(tester, dock: true);

    await sources.setActiveSource(CatalogSourceId.plex);
    await tester.pumpAndSettle();
    tester.state<ExploreScreenState>(find.byType(ExploreScreen)).focusActiveTabIfReady();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(find.text('Plex Recommendation'), findsAtLeast(1));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'tv_dock_explore');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'ExploreMore');
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.text(t.studios.browseAll), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(tester.widget<HubDetailScreen>(find.byType(HubDetailScreen)).hub.title, 'Trending on Plex');
  });

  testWidgets('Discover Up reverses Down between shelves and only leaves the first row for the toolbar', (
    tester,
  ) async {
    await cinemaFonts(tester);
    final sources = await _pumpExplore(tester, plexHubStyle: CatalogHubStyle.shelf, tabletSize: const Size(960, 540));

    await sources.setActiveSource(CatalogSourceId.plex);
    await tester.pumpAndSettle();

    expect(find.text('Trending on Plex'), findsNothing);
    expect(find.text('1 / 2'), findsOneWidget);
    tester.state<ExploreScreenState>(find.byType(ExploreScreen)).focusActiveTabIfReady();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'tv_browse_rail');
    expect(find.text('Trending on Plex'), findsOneWidget);
    expect(find.text('2 / 2'), findsOneWidget);
    expect(find.text('Plex Recommendation'), findsAtLeast(1));
    await captureCinema(tester, 'discover-row');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'tv_browse_rail');
    expect(find.text('1 / 2'), findsOneWidget);
    expect(find.text(t.explore.rows.popularMovies), findsOneWidget);
    expect(tester.widget<TvSpotlightBackground>(find.byType(TvSpotlightBackground)).item?.title, 'Plex Movie');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'ExploreSourceSwitcher');
  });

  testWidgets('an availability-platforms hub is not rendered as a title shelf', (tester) async {
    final sources = await _pumpExplore(tester, tv: false, plexHubStyle: CatalogHubStyle.availabilityPlatforms);

    await sources.setActiveSource(CatalogSourceId.plex);
    await tester.pumpAndSettle();

    expect(find.text('Plex Movie'), findsAtLeast(1));
    expect(find.text('Trending on Plex'), findsNothing);
    expect(find.text('Plex Recommendation'), findsNothing);
  });

  testWidgets('a provider total result count reaches the existing shelf header', (tester) async {
    await _pumpExplore(tester, tv: false, traktTotalResults: 87);

    expect(find.text(t.explore.totalResults(n: 87)), findsOneWidget);
  });

  group('TV catalog spotlight', () {
    testWidgets('TCL Discover keeps one dock and distinguishes Seerr availability from a library match', (
      tester,
    ) async {
      final requests = _RequestConnection()..connect(true);
      addTearDown(requests.dispose);
      await _pumpExplore(
        tester,
        dock: true,
        tabletSize: const Size(960, 540),
        requests: requests,
        traktItem: CatalogItem(
          source: CatalogSourceId.trakt,
          kind: MediaKind.movie,
          title: 'The Grand Budapest Hotel',
          year: 2014,
          genres: const ['Comedy'],
          runtimeMinutes: 99,
          rating: 8.1,
          overview: 'A hotel concierge and his new lobby boy become friends between the wars.',
          ids: const CatalogItemIds(tmdb: 120467),
          serverState: const CatalogServerState(availability: CatalogAvailability.available),
        ),
      );
      final spotlight = find.byType(TvSpotlightBackground);
      expect(find.text(t.lurokaDiscovery.title), findsOneWidget);
      expect(find.text(t.seerr.availableInSeerr), findsOneWidget);
      expect(find.byKey(const ValueKey('media-availability-check')), findsNothing);
      expect(
        tester.getBottomLeft(find.descendant(of: spotlight, matching: find.text(t.seerr.availableInSeerr))).dy,
        lessThan(tester.getTopLeft(find.text(t.explore.rows.popularMovies)).dy),
      );
      tester.state<TvNavigationDockState>(find.byType(TvNavigationDock)).focusActiveItem();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'ExploreSourceSwitcher');
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'tv_browse_rail');
      expect(tester.takeException(), isNull);
    });

    testWidgets('prefers logo and banner art, applies the accent tint, and shows the next episode', (tester) async {
      final item = CatalogItem(
        source: CatalogSourceId.trakt,
        kind: MediaKind.show,
        title: 'Logo Series',
        ids: const CatalogItemIds(tmdb: 101),
        logoUrl: 'https://images.example/logo.png',
        bannerUrl: 'https://images.example/banner.jpg',
        backdropUrl: 'https://images.example/default.jpg',
        backdropVariants: const {1920: 'https://images.example/backdrop-1920.jpg'},
        accentColor: '#336699',
        nextEpisode: CatalogNextEpisode(episode: 8, airsAt: DateTime.now().add(const Duration(days: 2))),
      );

      await _pumpExplore(tester, traktItem: item);

      final spotlightFinder = find.byType(TvSpotlightBackground);
      final spotlight = tester.widget<TvSpotlightBackground>(spotlightFinder);
      expect(spotlight.item?.clearLogoPath, 'https://images.example/logo.png');
      expect(spotlight.item?.artPath, 'https://images.example/banner.jpg');
      expect(find.descendant(of: spotlightFinder, matching: find.byType(ClearLogoImage)), findsOneWidget);
      // Scoped to the spotlight: the shelf card underneath renders its own
      // countdown badge from the same item, so an unscoped finder matches two.
      expect(
        find.descendant(
          of: spotlightFinder,
          matching: find.byWidgetPredicate(
            (widget) => widget is Text && (widget.data?.startsWith('Ep 8 in ') ?? false),
          ),
        ),
        findsOneWidget,
      );

      final baseColor = monoTheme(MonoPalette.dark).scaffoldBackgroundColor;
      final expectedTint = Color.alphaBlend(const Color(0xff336699).withValues(alpha: 0.18), baseColor);
      expect(Theme.of(tester.element(spotlightFinder)).scaffoldBackgroundColor, expectedTint);
    });

    testWidgets('falls back to the plain text title when a catalog logo is absent', (tester) async {
      final item = CatalogItem(
        source: CatalogSourceId.trakt,
        kind: MediaKind.movie,
        title: 'Plain Title',
        ids: const CatalogItemIds(tmdb: 102),
        backdropUrl: 'https://images.example/backdrop.jpg',
      );

      await _pumpExplore(tester, traktItem: item);

      final spotlightFinder = find.byType(TvSpotlightBackground);
      final spotlight = tester.widget<TvSpotlightBackground>(spotlightFinder);
      expect(spotlight.item?.clearLogoPath, isNull);
      expect(find.descendant(of: spotlightFinder, matching: find.byType(FittingTitleText)), findsOneWidget);
      expect(find.descendant(of: spotlightFinder, matching: find.text('Plain Title')), findsOneWidget);
    });

    testWidgets('selects backdrop variants from logical width and device pixel ratio', (tester) async {
      final item = CatalogItem(
        source: CatalogSourceId.trakt,
        kind: MediaKind.movie,
        title: 'Variant Movie',
        ids: const CatalogItemIds(tmdb: 103),
        backdropUrl: 'https://images.example/default.jpg',
        backdropVariants: const {
          900: 'https://images.example/backdrop-900.jpg',
          1500: 'https://images.example/backdrop-1500.jpg',
          2500: 'https://images.example/backdrop-2500.jpg',
        },
      );

      await _pumpExplore(tester, traktItem: item);
      String? selectedBackdrop() =>
          tester.widget<TvSpotlightBackground>(find.byType(TvSpotlightBackground)).item?.artPath;

      tester.view.physicalSize = const Size(800, 720);
      await tester.pump();
      expect(selectedBackdrop(), 'https://images.example/backdrop-900.jpg');

      tester.view.physicalSize = const Size(1200, 720);
      await tester.pump();
      expect(selectedBackdrop(), 'https://images.example/backdrop-1500.jpg');

      tester.view.devicePixelRatio = 2;
      tester.view.physicalSize = const Size(2400, 1440);
      await tester.pump();
      expect(selectedBackdrop(), 'https://images.example/backdrop-2500.jpg');
    });
  });

  testWidgets('TV source switcher remains focused when the active source has no rows', (tester) async {
    final sources = await _pumpExplore(tester, traktItemId: null);

    tester.state<ExploreScreenState>(find.byType(ExploreScreen)).focusActiveTabIfReady();
    await tester.pump();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'ExploreSourceSwitcher');
    expect(find.byTooltip(t.explore.selectSource), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();

    expect(sources.activeSource?.id, CatalogSourceId.mal);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'tv_browse_rail');
  });

  group('inline search', () {
    testWidgets('results replace the shelves while the query is live and the shelves return on clear', (tester) async {
      final sources = await _pumpExplore(tester, tv: false);
      final trakt = _fakeSource(sources, CatalogSourceId.trakt);

      expect(find.text(t.explore.searchHint(source: 'Trakt')), findsOneWidget);
      // The pushed search route is TV-only now; the inline field replaces it.
      expect(find.byTooltip(t.common.search), findsNothing);
      expect(find.text(t.explore.rows.popularMovies), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'incep');
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();

      expect(trakt.searchQueries, ['incep']);
      expect(find.text(t.explore.rows.popularMovies), findsNothing);
      expect(find.text('Trakt search: incep'), findsOneWidget);

      await tester.enterText(find.byType(TextField), '');
      await tester.pumpAndSettle();

      expect(find.text('Trakt search: incep'), findsNothing);
      expect(find.text(t.explore.rows.popularMovies), findsOneWidget);
    });

    testWidgets('a query with no hits keeps the shelves hidden behind the empty state', (tester) async {
      final sources = await _pumpExplore(tester, tv: false);
      _fakeSource(sources, CatalogSourceId.trakt).searchTitles = const [];

      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();

      expect(find.text(t.explore.searchEmpty(query: 'zzz')), findsOneWidget);
      expect(find.text(t.explore.rows.popularMovies), findsNothing);
    });

    testWidgets('a failed search shows the failure state and recovers on the next query', (tester) async {
      final sources = await _pumpExplore(tester, tv: false);
      final trakt = _fakeSource(sources, CatalogSourceId.trakt)..searchFails = true;

      await tester.enterText(find.byType(TextField), 'abc');
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();
      expect(find.text(t.explore.searchFailed), findsOneWidget);

      trakt.searchFails = false;
      await tester.enterText(find.byType(TextField), 'abcd');
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();

      expect(find.text(t.explore.searchFailed), findsNothing);
      expect(find.text('Trakt search: abcd'), findsOneWidget);
    });

    testWidgets('switching source re-runs the live query against the new source', (tester) async {
      final sources = await _pumpExplore(tester, tv: false);

      await tester.enterText(find.byType(TextField), 'abc');
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();
      expect(find.text('Trakt search: abc'), findsOneWidget);

      await sources.setActiveSource(CatalogSourceId.mal);
      await tester.pumpAndSettle();

      expect(_fakeSource(sources, CatalogSourceId.mal).searchQueries, ['abc']);
      expect(find.text('MyAnimeList search: abc'), findsOneWidget);
      expect(find.text('Trakt search: abc'), findsNothing);
    });

    testWidgets('the field sits between the app bar and the first shelf at phone width', (tester) async {
      await _pumpExplore(tester, tv: false);
      tester.view.physicalSize = const Size(390, 844);
      await tester.pumpAndSettle();

      final title = tester.getRect(find.text('Trakt'));
      final field = tester.getRect(find.byType(SearchInputField));
      final shelf = tester.getRect(find.text(t.explore.rows.popularMovies));

      expect(field.top, greaterThan(title.bottom));
      expect(field.bottom, lessThan(shelf.top));
      expect(field.width, lessThanOrEqualTo(390));
    });
  });
}
