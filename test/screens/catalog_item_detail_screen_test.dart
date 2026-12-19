import 'dart:async';
import 'dart:convert';

import 'package:drift/native.dart';
import 'package:luroka/database/app_database.dart';
import 'package:luroka/services/plex_api_cache.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:luroka/focus/focusable_action_bar.dart';
import 'package:luroka/widgets/app_bar_back_button.dart';
import 'package:luroka/widgets/collapsible_text.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_rating.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_version.dart';
import 'package:luroka/models/catalog/catalog_cast_member.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/models/catalog/catalog_metadata.dart';
import 'package:luroka/models/seerr/seerr_session.dart';
import 'package:luroka/providers/catalog_sources_provider.dart';
import 'package:luroka/providers/multi_server_provider.dart';
import 'package:luroka/providers/hidden_libraries_provider.dart';
import 'package:luroka/providers/seerr_account_provider.dart';
import 'package:luroka/screens/actor_media_screen.dart';
import 'package:luroka/screens/catalog_item_detail_screen.dart';
import 'package:luroka/screens/media_detail_screen.dart';
import 'package:luroka/services/catalog/catalog_source.dart';
import 'package:luroka/services/catalog/catalog_library_matcher.dart';
import 'package:luroka/services/catalog/seerr_catalog_source.dart';
import 'package:luroka/services/data_aggregation_service.dart';
import 'package:luroka/services/multi_server_manager.dart';
import 'package:luroka/services/seerr/seerr_client.dart';
import 'package:luroka/services/seerr/seerr_auth_service.dart';
import 'package:luroka/services/seerr/seerr_constants.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/services/storage_service.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:luroka/widgets/overlay_sheet.dart';
import 'package:luroka/widgets/hub_section.dart';
import 'package:luroka/widgets/focusable_list_tile.dart';
import 'package:luroka/widgets/media_card.dart';
import 'package:luroka/widgets/luroka_mobile_title_header.dart';
import 'package:luroka/widgets/optimized_media_image.dart';
import 'package:luroka/widgets/seerr_request_sheet.dart';
import 'package:provider/provider.dart';

import '../test_helpers/cinema_preview.dart';
import '../test_helpers/library_lookup.dart';
import '../test_helpers/backend_client_fixtures.dart';
import 'package:luroka/media/media_server_client.dart';
import 'package:luroka/widgets/cast_member_strip.dart';
import '../test_helpers/media_items.dart';
import '../test_helpers/multi_server_fixtures.dart';
import '../test_helpers/prefs.dart';
import '../test_helpers/profile_navigation.dart';

class _FakeCatalogSource implements CatalogSource {
  final WatchlistChangeNotifier _watchlistChanges = WatchlistChangeNotifier();
  _FakeCatalogSource({
    bool watchlistLoading = false,
    this.supportsWatchlist = true,
    this.detail,
    this.detailError,
    this.detailCompleter,
  }) : _watchlistValue = watchlistLoading ? null : false,
       _watchlistLoad = watchlistLoading ? Completer<void>() : null;

  bool? _watchlistValue;
  final Completer<void>? _watchlistLoad;
  int addToWatchlistCalls = 0;

  final CatalogDetail? detail;
  final Object? detailError;
  final Completer<CatalogDetail>? detailCompleter;
  int fetchDetailCalls = 0;
  @override
  CatalogSourceId get id => CatalogSourceId.trakt;

  @override
  String get displayName => 'Trakt';

  @override
  final bool supportsWatchlist;

  @override
  Listenable get watchlistChanges => _watchlistChanges;

  @override
  Future<CatalogDetail> fetchDetail(CatalogItem item, {int castLimit = 20, int relatedLimit = 20}) async {
    fetchDetailCalls++;
    final completer = detailCompleter;
    if (completer != null) return completer.future;
    final error = detailError;
    if (error != null) throw error;
    return detail ??
        CatalogDetail(
          item: item,
          cast: const [
            CatalogCastMember(name: 'First Actor', secondary: 'Lead'),
            CatalogCastMember(name: 'Second Actor', secondary: 'Support'),
          ],
          related: const [
            CatalogItem(
              source: CatalogSourceId.trakt,
              kind: MediaKind.movie,
              title: 'Related Movie',
              ids: CatalogItemIds(tmdb: 2),
            ),
          ],
        );
  }

  @override
  Future<void> ensureWatchlistLoaded() async {
    final load = _watchlistLoad;
    if (load != null) await load.future;
  }

  void completeWatchlistLoad() {
    _watchlistValue = false;
    _watchlistChanges.notify();
    _watchlistLoad!.complete();
  }

  @override
  Future<void> addToWatchlist(MediaKind kind, CatalogItemIds ids) async {
    addToWatchlistCalls++;
    _watchlistValue = true;
    _watchlistChanges.notify();
  }

  @override
  bool? isOnWatchlist(MediaKind kind, CatalogItemIds ids) => _watchlistValue;

  @override
  void dispose() => _watchlistChanges.dispose();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeCatalogSourcesProvider extends CatalogSourcesProvider {
  final CatalogSource source;
  SeerrCatalogSource? seerr;
  final List<CatalogSource> extraSources;

  _FakeCatalogSourcesProvider(this.source, {this.seerr, this.extraSources = const []});

  @override
  List<CatalogSource> get connectedSources => [source, ?seerr, ...extraSources];

  @override
  SeerrCatalogSource? get seerrSource => seerr;

  /// Mirrors the proxy update production runs on every account notify: the
  /// Seerr source follows the client's identity, so a disconnect drops it
  /// (and notifies) while an in-place permission adoption changes nothing.
  void followAccount(SeerrAccountProvider account) {
    _ownsSeerr = true;
    _bindClient(account.catalogClient);
    account.addListener(() => _bindClient(account.catalogClient));
  }

  bool _ownsSeerr = false;

  void _bindClient(SeerrClient? client) {
    if (client == seerr?.client) return;
    seerr?.dispose();
    seerr = client == null ? null : SeerrCatalogSource(client);
    notifyListeners();
  }

  @override
  void dispose() {
    if (_ownsSeerr) seerr?.dispose();
    super.dispose();
  }
}

class _FakeLogoSource implements CatalogSource {
  @override
  CatalogSourceId get id => CatalogSourceId.cinemeta;

  @override
  Future<CatalogDetail> fetchDetail(CatalogItem item, {int castLimit = 20, int relatedLimit = 20}) async =>
      CatalogDetail(
        item: CatalogItem(
          source: id,
          kind: item.kind,
          title: item.title,
          ids: item.ids,
          logoUrl: 'https://example.com/logo.png',
        ),
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// A live [SeerrAccountProvider] bound to [permissions], whose client answers
/// `/auth/me` with the current value of [permissions] so a test can land a
/// grant or revocation through the provider's own refresh path.
Future<SeerrAccountProvider> _seerrAccount(int Function() permissions) async {
  final mock = MockClient((request) async {
    if (RegExp(r'/api/v1/(movie|tv)/\d+$').hasMatch(request.url.path)) {
      return http.Response('{}', 200, headers: {'content-type': 'application/json'});
    }
    if (request.url.path != '/api/v1/auth/me') return http.Response('unexpected Seerr request', 500);
    return http.Response(
      jsonEncode({'id': 1, 'displayName': 'Alice', 'permissions': permissions()}),
      200,
      headers: {'content-type': 'application/json'},
    );
  });
  final account = SeerrAccountProvider(authService: SeerrAuthService(httpClientFactory: () => mock));
  addTearDown(account.dispose);
  await account.adoptSession(
    SeerrSession(
      baseUrl: 'https://seerr.example.com',
      method: SeerrAuthMethod.local,
      identifier: 'a@b.c',
      secret: '',
      cookie: 'cookie',
      userId: 1,
      permissions: permissions(),
      displayName: 'Alice',
      instanceLabel: 'Seerr',
      createdAt: 0,
    ),
  );
  return account;
}

/// A real [SeerrCatalogSource]: the Request gate reads the session's
/// permission bitmask through [SeerrCatalogSource.canRequest]. None of these
/// tests open the request sheet, so no Seerr HTTP is expected.
SeerrCatalogSource _seerrSource({int permissions = SeerrPermission.request, String details = '{}',
    http.Response Function()? movieResponse, http.Response Function()? requestResponse}) {
  final client = SeerrClient(
    SeerrSession(
      baseUrl: 'https://seerr.example.com',
      method: SeerrAuthMethod.local,
      identifier: 'a@b.c',
      secret: 'pw',
      cookie: 'cookie',
      userId: 1,
      permissions: permissions,
      displayName: 'Alice',
      instanceLabel: 'Seerr',
      createdAt: 0,
    ),
    onSessionInvalidated: () {},
    httpClient: MockClient(
      (request) async => requestResponse != null && request.url.path.endsWith('/request')
          ? requestResponse()
          : movieResponse != null && request.url.path.endsWith('/movie/42')
          ? movieResponse()
          : http.Response(details, 200, headers: {'content-type': 'application/json'}),
    ),
  );
  final source = SeerrCatalogSource(client);
  addTearDown(() {
    source.dispose();
    client.dispose();
  });
  return source;
}

class _FakeCatalogLibraryMatcher extends CatalogLibraryMatcher {
  _FakeCatalogLibraryMatcher(super.multiServer, this.matches);

  final List<MediaItem> matches;

  @override
  Future<LibraryLookupResult> match(CatalogItem item) async => libraryLookupResult(matches);
}

class _OtherSourceMatcher extends _FakeCatalogLibraryMatcher {
  _OtherSourceMatcher(MultiServerProvider servers, this.otherCopies) : super(servers, const []);
  final List<MediaItem> otherCopies;
  int otherChecks = 0;
  @override
  Future<LibraryLookupResult> matchOtherSources(CatalogItem item) async {
    otherChecks++;
    return libraryLookupResult(otherCopies);
  }
}

/// Matches only items that carry an external id, the way a real lookup for a
/// Plex Discover row does (#1715): the bare rating-key form misses, the
/// detail-enriched form hits.
class _ExternalIdGatedMatcher extends CatalogLibraryMatcher {
  _ExternalIdGatedMatcher(super.multiServer, this.hit);

  final MediaItem hit;
  final List<CatalogItem> calls = [];

  @override
  Future<LibraryLookupResult> match(CatalogItem item) async {
    calls.add(item);
    return libraryLookupResult(item.ids.toExternalIds().hasAny ? [hit] : const []);
  }
}

/// Serves one scripted result per `match` call, so a test can model the bare
/// row lookup and the detail-enriched lookup independently.
class _ScriptedMatcher extends CatalogLibraryMatcher {
  _ScriptedMatcher(super.multiServer, this.passes);

  final List<FutureOr<LibraryLookupResult> Function()> passes;
  int calls = 0;

  @override
  Future<LibraryLookupResult> match(CatalogItem item) async {
    final pass = passes[calls < passes.length ? calls : passes.length - 1];
    calls++;
    return pass();
  }
}

/// A Plex Discover row whose bare form carries only its own id; the detail
/// body adds the external ids (#1715), which is what triggers a second pass.
const _bareRow = CatalogItem(
  source: CatalogSourceId.trakt,
  kind: MediaKind.movie,
  title: 'Row-only Movie',
  ids: CatalogItemIds(trakt: 5),
);
const _enrichedRow = CatalogItem(
  source: CatalogSourceId.trakt,
  kind: MediaKind.movie,
  title: 'Row-only Movie',
  ids: CatalogItemIds(trakt: 5, tmdb: 99),
);

MediaItem _libraryCopy({
  required String id,
  String? libraryTitle,
  String? videoResolution,
  String? serverName = 'Living Room',
}) => testMediaItem(
  id: id,
  serverId: 'server-1',
  serverName: serverName,
  libraryId: libraryTitle == null ? null : id,
  libraryTitle: libraryTitle,
  mediaVersions: videoResolution == null
      ? null
      : [MediaVersion(id: '$id-v', videoResolution: videoResolution, videoCodec: 'hevc', container: 'mkv')],
);

const _item = CatalogItem(
  source: CatalogSourceId.trakt,
  kind: MediaKind.movie,
  title: 'Catalog Movie',
  overview: 'Overview',
  ids: CatalogItemIds(tmdb: 1),
);

Future<void> _pumpDetail(
  WidgetTester tester,
  _FakeCatalogSource source, {
  List<MediaItem> matches = const [],
  bool pushedRoute = false,
  CatalogItem item = _item,
  CatalogLibraryMatcher Function(MultiServerProvider multiServer)? matcherBuilder,
  SeerrCatalogSource? seerr,
  SeerrAccountProvider? account,
  bool settle = true,
  HiddenLibrariesProvider? sourceSelection,
  bool showOtherSources = false,
  MediaServerClient? portraitClient,
  List<CatalogSource> extraSources = const [],
}) async {
  final sources = _FakeCatalogSourcesProvider(source, seerr: seerr, extraSources: extraSources);
  if (account != null) sources.followAccount(account);
  final serverManager = MultiServerManager();
  if (portraitClient != null) serverManager.debugRegisterClientForTesting(portraitClient);
  final multiServer = testMultiServerProvider(serverManager);
  final matcher = matcherBuilder?.call(multiServer) ?? _FakeCatalogLibraryMatcher(multiServer, matches);
  addTearDown(sources.dispose);
  addTearDown(source.dispose);
  addTearDown(serverManager.dispose);
  addTearDown(multiServer.dispose);
  addTearDown(matcher.dispose);
  await tester.pumpWidget(
    TranslationProvider(
      child: MultiProvider(
        providers: [
          Provider<CatalogLibraryMatcher>.value(value: matcher),
          ChangeNotifierProvider<CatalogSourcesProvider>.value(value: sources),
          ChangeNotifierProvider<MultiServerProvider>.value(value: multiServer),
          if (sourceSelection != null) ChangeNotifierProvider<HiddenLibrariesProvider>.value(value: sourceSelection),
          if (account != null) ChangeNotifierProvider<SeerrAccountProvider>.value(value: account),
        ],
        child: MaterialApp(
          theme: monoTheme(MonoPalette.dark),
          builder: (_, child) => withProfileNavigationScope(child: child!),
          home: pushedRoute
              ? Builder(
                  builder: (context) => Scaffold(
                    body: TextButton(
                      onPressed: () => Navigator.of(
                        context,
                      ).push(MaterialPageRoute<void>(builder: (_) => CatalogItemDetailScreen(item: item))),
                      child: const Text('Open catalog'),
                    ),
                  ),
                )
              : CatalogItemDetailScreen(item: item, showOtherSources: showOtherSources),
        ),
      ),
    ),
  );
  if (settle) await tester.pumpAndSettle();
  if (pushedRoute) {
    await tester.tap(find.text('Open catalog'));
    await tester.pumpAndSettle();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('phone catalog details use the library-style hero and show available libraries', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(false);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpDetail(
      tester,
      _FakeCatalogSource(),
      matches: [_libraryCopy(id: 'one', libraryTitle: 'My Movies')],
    );
    expect(find.byType(LurokaMobileTitleHeader), findsOneWidget);
    expect(find.textContaining('My Movies'), findsWidgets);
  });

  testWidgets('unavailable phone details use a full-width hero and Request instead of Play', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(false);
    final storage = (await tester.runAsync(StorageService.getInstance))!;
    await tester.runAsync(() => storage.setActiveProfileId('alex'));
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    const item = CatalogItem(
      source: CatalogSourceId.seerr,
      kind: MediaKind.movie,
      title: 'Unreleased movie',
      overview: 'A new title from the catalog.',
      ids: CatalogItemIds(tmdb: 42),
    );
    await _pumpDetail(tester, _FakeCatalogSource(), item: item, seerr: _seerrSource());

    final hero = find.byType(LurokaMobileTitleHeader);
    final request = find.widgetWithText(FilledButton, t.seerr.request);
    final favorite = find.byKey(const ValueKey('mobile_title_favorite'));
    final overview = find.text(t.discover.overview);
    expect(tester.getSize(hero).width, 390);
    expect(tester.getSize(request).width, 350);
    expect(tester.getCenter(favorite).dy, lessThan(tester.getCenter(request).dy));
    expect(tester.getCenter(find.text(t.explore.notInLibrary)).dy, lessThan(tester.getCenter(overview).dy));
    expect(tester.widget<CollapsibleText>(find.byType(CollapsibleText)).showToggleLabel, isTrue);
    expect(find.byKey(const ValueKey('mobile_title_primary_play')), findsNothing);

    await tester.tap(favorite);
    await tester.pumpAndSettle();
    expect(storage.getCatalogFavorites('alex').single.title, item.title);
    await tester.tap(request);
    await tester.pumpAndSettle();
    expect(find.byType(SeerrRequestSheet), findsOneWidget);
  });

  testWidgets('TCL catalog hero fits both title lines above the metadata at normal and enlarged text', (tester) async {
    await cinemaFonts(tester);
    tester.view.physicalSize = const Size(960, 540);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    const title = 'Avengers: Doomsday World Premiere';
    await _pumpDetail(
      tester,
      _FakeCatalogSource(),
      item: const CatalogItem(
        source: CatalogSourceId.seerr,
        kind: MediaKind.movie,
        title: title,
        year: 2026,
        genres: ['Documentary'],
        overview: 'Heroes from three distinct universes collide at the World Premiere.',
        ids: CatalogItemIds(tmdb: 42),
      ),
      seerr: _seerrSource(),
    );
    for (final scale in [1.0, 1.4]) {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      await tester.pumpAndSettle();
      final box = find.byKey(const ValueKey('seerr_tv_title'));
      final text = find.text(title);
      final painter = TextPainter(
        text: TextSpan(text: title, style: tester.widget<Text>(text).style),
        textScaler: MediaQuery.textScalerOf(tester.element(text)),
        textDirection: TextDirection.ltr,
        maxLines: 2,
      )..layout(maxWidth: tester.getSize(box).width);
      expect(painter.didExceedMaxLines, isFalse);
      expect(painter.height, lessThanOrEqualTo(tester.getSize(box).height));
      painter.dispose();
      expect(tester.getBottomLeft(text).dy, lessThan(tester.getTopLeft(find.text('2026').first).dy));
      await captureCinema(tester, 'catalog-title-$scale');
    }
  });

  testWidgets('unavailable MDBList details use the TV hero and fetch Seerr metadata by TMDb id', (tester) async {
    tester.view.physicalSize = const Size(960, 540);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpDetail(
      tester,
      _FakeCatalogSource(),
      item: const CatalogItem(
        source: CatalogSourceId.mdblist,
        kind: MediaKind.movie,
        title: 'List movie',
        ids: CatalogItemIds(tmdb: 42),
      ),
      seerr: _seerrSource(details: '{"id":42,"title":"List movie","overview":"Synopsis from Seerr."}'),
    );

    expect(find.byKey(const ValueKey('seerr_tv_title_hero')), findsOneWidget);
    expect(find.text('Synopsis from Seerr.'), findsOneWidget);
    expect(find.byTooltip(t.seerr.request), findsOneWidget);
  });

  testWidgets('unselected copies require Check other sources and offer play once or include library', (tester) async {
    final storage = (await tester.runAsync(StorageService.getInstance))!;
    final selection = HiddenLibrariesProvider(storageService: storage, profileId: 'alex');
    await tester.runAsync(() async {
      await selection.ensureInitialized();
      await selection.setSelectedSourceLibraries({'server-1:selected'});
    });
    addTearDown(selection.dispose);
    late _OtherSourceMatcher matcher;
    await _pumpDetail(
      tester,
      _FakeCatalogSource(),
      sourceSelection: selection,
      matcherBuilder: (servers) => matcher = _OtherSourceMatcher(servers, [
        _libraryCopy(id: 'other', libraryTitle: 'Other Movies', serverName: 'Other Server'),
      ]),
    );
    expect(matcher.otherChecks, 0);
    final check = find.text(t.sourceLibraries.checkOthers);
    await tester.ensureVisible(check);
    await tester.tap(check);
    await tester.pumpAndSettle();
    expect(matcher.otherChecks, 1);
    expect(find.text('Other Movies'), findsOneWidget);
    await tester.ensureVisible(find.text('Other Movies'));
    await tester.tap(find.text('Other Movies'));
    await tester.pumpAndSettle();
    expect(find.text(t.sourceLibraries.playOnce), findsOneWidget);
    expect(find.text(t.sourceLibraries.includeLibrary), findsOneWidget);
    expect(selection.selectedSourceLibraries, {'server-1:selected'});
    await tester.pumpWidget(const SizedBox.shrink());
  });

  setUpAll(() async {
    LocaleSettings.setLocaleSync(AppLocale.en);
    // The facts section formats dates; `main.dart` does this at startup.
    await initializeDateFormatting('en');
  });

  setUp(() async {
    resetSharedPreferencesForTest();
    SettingsService.resetForTesting();
    await SettingsService.getInstance();
    TvDetectionService.debugSetAppleTVOverride(true);
  });

  tearDown(() {
    TvDetectionService.debugSetAppleTVOverride(null);
  });

  testWidgets('unavailable TMDb title can be added and removed from local favorites', (tester) async {
    final storage = (await tester.runAsync(StorageService.getInstance))!;
    await tester.runAsync(() => storage.setActiveProfileId('alex'));
    const item = CatalogItem(
      source: CatalogSourceId.tmdb,
      kind: MediaKind.movie,
      title: 'Unavailable',
      ids: CatalogItemIds(tmdb: 999),
    );
    await _pumpDetail(tester, _FakeCatalogSource(), item: item);
    double? heartFill(String tooltip) =>
        tester.widget<Icon>(find.descendant(of: find.byTooltip(tooltip), matching: find.byType(Icon))).fill;
    expect(heartFill(t.rateSheet.addFavorite), 0);
    await tester.tap(find.byTooltip(t.rateSheet.addFavorite));
    await tester.pumpAndSettle();
    expect(heartFill(t.rateSheet.removeFavorite), 1);
    expect(storage.getCatalogFavorites('alex').single.title, 'Unavailable');
    await tester.tap(find.byTooltip(t.rateSheet.removeFavorite));
    await tester.pumpAndSettle();
    expect(storage.getCatalogFavorites('alex'), isEmpty);
  });

  testWidgets('unavailable Cinemeta movie gets only unambiguous library actor portraits', (tester) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    PlexApiCache.initialize(db);
    addTearDown(db.close);
    final client = testPlexClient(
      handler: (request) async {
        final query = request.url.queryParameters['query'];
        return http.Response(
          jsonEncode({
            'MediaContainer': {
              'SearchResult': [
                for (final id in [1, if (query == 'Same Name') 2])
                  {
                    'Directory': {'type': 'tag', 'tagType': 6, 'id': id, 'tag': query, 'thumb': '/portrait/$id'},
                  },
              ],
            },
          }),
          200,
          headers: {'content-type': 'application/json'},
        );
      },
    );
    await _pumpDetail(
      tester,
      _FakeCatalogSource(),
      portraitClient: client,
      item: const CatalogItem(
        source: CatalogSourceId.cinemeta,
        kind: MediaKind.movie,
        title: 'Unavailable',
        ids: CatalogItemIds(imdb: 'tt1234567'),
        cast: [
          CatalogCastMember(name: 'Lead Actor'),
          CatalogCastMember(name: 'Same Name'),
        ],
      ),
    );
    final members = tester.widget<CastMemberStrip>(find.byType(CastMemberStrip)).members;
    expect(members.first.name, 'Lead Actor');
    expect(members.first.imagePath, isNotEmpty);
    expect(members.last.imagePath, isNull);
    await tester.ensureVisible(find.text('Lead Actor').first);
    await tester.tap(find.text('Lead Actor').first);
    await tester.pumpAndSettle();
    expect(tester.widget<ActorMediaScreen>(find.byType(ActorMediaScreen)).actorName, 'Lead Actor');
  });

  testWidgets('unavailable Cinemeta title has the TV hero and favorite action', (tester) async {
    final storage = (await tester.runAsync(StorageService.getInstance))!;
    await tester.runAsync(() => storage.setActiveProfileId('alex'));
    await _pumpDetail(
      tester,
      _FakeCatalogSource(),
      item: const CatalogItem(
        source: CatalogSourceId.cinemeta,
        kind: MediaKind.movie,
        title: 'Unavailable',
        ids: CatalogItemIds(imdb: 'tt1234567'),
      ),
    );
    expect(find.byKey(const ValueKey('seerr_tv_title_hero')), findsOneWidget);
    await tester.tap(find.byTooltip(t.rateSheet.addFavorite));
    await tester.pumpAndSettle();
    expect(storage.getCatalogFavorites('alex').single.ids.imdb, 'tt1234567');
    expect(find.byTooltip(t.rateSheet.removeFavorite), findsOneWidget);
  });

  for (final (source, kind) in [
    (CatalogSourceId.seerr, MediaKind.movie),
    (CatalogSourceId.seerr, MediaKind.show),
    (CatalogSourceId.tmdb, MediaKind.movie),
    (CatalogSourceId.cinemeta, MediaKind.show),
  ]) {
    testWidgets('TV ${source.name} ${kind.name} opens on Request below its overview', (tester) async {
      final storage = (await tester.runAsync(StorageService.getInstance))!;
      await tester.runAsync(() => storage.setActiveProfileId('alex'));
      tester.view.physicalSize = const Size(1280, 720);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await _pumpDetail(
        tester,
        _FakeCatalogSource(),
        item: CatalogItem(
          source: source,
          kind: kind,
          title: 'Seerr title',
          overview: 'A synopsis for the requested title.',
          year: 2024,
          ids: const CatalogItemIds(tmdb: 42),
        ),
        seerr: _seerrSource(),
      );

      expect(find.byKey(const ValueKey('seerr_tv_title_hero')), findsOneWidget);
      expect(find.byTooltip(t.seerr.request), findsOneWidget);
      final overview = find.byKey(const ValueKey('seerr_tv_overview'));
      final actions = find.byKey(const ValueKey('seerr_tv_action_bar'));
      expect(tester.getBottomLeft(overview).dy, lessThan(tester.getTopLeft(actions).dy));
      expect(tester.takeException(), isNull);
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_request');
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_favorite');
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(find.byType(SeerrRequestSheet), findsOneWidget);
    });
  }

  testWidgets('TV returns focus to Request after a late lookup replaces its action bar', (tester) async {
    final detail = Completer<CatalogDetail>();
    final second = Completer<LibraryLookupResult>();
    await _pumpDetail(tester, _FakeCatalogSource(detailCompleter: detail), seerr: _seerrSource(),
      pushedRoute: true, matcherBuilder: (servers) => _ScriptedMatcher(servers, [
        () => libraryLookupResult([]), () => second.future,
      ]));
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_request');
    detail.complete(const CatalogDetail(item: CatalogItem(
      source: CatalogSourceId.trakt, kind: MediaKind.movie, title: 'Catalog Movie',
      ids: CatalogItemIds(tmdb: 1, imdb: 'tt1234567'),
    )));
    await tester.pump();
    await tester.pump();
    second.complete(libraryLookupResult([]));
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_request');
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.byType(SeerrRequestSheet), findsOneWidget);
  });

  testWidgets('approved server requests offer private alerts instead of another request', (tester) async {
    final storage = (await tester.runAsync(StorageService.getInstance))!;
    await tester.runAsync(() => storage.setActiveProfileId('alex'));
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpDetail(tester, _FakeCatalogSource(),
      item: const CatalogItem(source: CatalogSourceId.seerr, kind: MediaKind.movie,
        title: 'Requested movie', ids: CatalogItemIds(tmdb: 42)),
      seerr: _seerrSource(details: '{"mediaInfo":{"status":3,"requests":[{"id":null,"status":2,"seasons":[{"seasonNumber":null}]}]}}'),
    );
    await tester.tap(find.byTooltip(t.seerr.notifyMe));
    await tester.pumpAndSettle();
    expect(find.text(t.seerr.monitoring), findsNothing);
    expect(find.byType(SeerrRequestSheet), findsNothing);
    expect(find.byTooltip(t.seerr.notificationsOn), findsOneWidget);
    expect(storage.availabilityWatches('alex').single.ids.tmdb, 42);
    await tester.tap(find.byTooltip(t.seerr.notificationsOn));
    await tester.pumpAndSettle();
    expect(storage.availabilityWatches('alex'), isEmpty);
    expect(find.byTooltip(t.seerr.notifyMe), findsOneWidget);
    expect(storage.availabilityWatches('other'), isEmpty);
    expect(storage.getCatalogFavorites('alex'), isEmpty);
  });

  testWidgets('a submitted movie request enables its private alert and can be turned off', (tester) async {
    final storage = (await tester.runAsync(StorageService.getInstance))!;
    await tester.runAsync(() => storage.setActiveProfileId('alex'));
    var submitted = false;
    final source = _seerrSource(
      movieResponse: () => http.Response(jsonEncode({
        'id': 42, 'title': 'Requested movie',
        'mediaInfo': submitted ? {'status': 3, 'requests': [{'id': 10, 'status': 2}]} : {'status': 1},
      }), 200, headers: {'content-type': 'application/json'}),
      requestResponse: () {
        submitted = true;
        return http.Response('{"id":10,"status":2}', 201, headers: {'content-type': 'application/json'});
      },
    );
    await _pumpDetail(tester, _FakeCatalogSource(),
      item: const CatalogItem(source: CatalogSourceId.seerr, kind: MediaKind.movie,
        title: 'Requested movie', ids: CatalogItemIds(tmdb: 42)), seerr: source);
    await tester.tap(find.byTooltip(t.seerr.request));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, t.seerr.request));
    await tester.pumpAndSettle();
    expect(storage.availabilityWatches('alex').single.ids.tmdb, 42);
    expect(find.byTooltip(t.seerr.notificationsOn), findsOneWidget);
    await tester.tap(find.byTooltip(t.seerr.notificationsOn));
    await tester.pumpAndSettle();
    expect(storage.availabilityWatches('alex'), isEmpty);
    expect(find.byTooltip(t.seerr.notifyMe), findsOneWidget);
  });

  testWidgets('TV opens a compact status window for a requested movie', (tester) async {
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpDetail(
      tester,
      _FakeCatalogSource(),
      item: const CatalogItem(
        source: CatalogSourceId.seerr,
        kind: MediaKind.movie,
        title: 'Requested movie',
        ids: CatalogItemIds(tmdb: 42),
      ),
      seerr: _seerrSource(details: '{"mediaInfo":{"status":2,"requests":[{"id":10,"status":1}]}}'),
    );
    await tester.tap(find.byTooltip(t.explore.badge.pendingApproval));
    await tester.pumpAndSettle();
    final sheet = find.byType(SeerrRequestSheet);
    expect(tester.getSize(sheet).width, lessThanOrEqualTo(520));
    expect(tester.getSize(sheet).height, lessThan(300));
    expect(find.descendant(of: sheet, matching: find.widgetWithText(FilledButton, t.seerr.request)), findsNothing);
  });

  testWidgets('TV catalog back arrow brings the hero back to the top', (tester) async {
    tester.view.physicalSize = const Size(1280, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpDetail(
      tester,
      _FakeCatalogSource(),
      item: const CatalogItem(
        source: CatalogSourceId.cinemeta,
        kind: MediaKind.movie,
        title: 'Unavailable',
        overview: 'The overview',
        ids: CatalogItemIds(imdb: 'tt1234567'),
        cast: [CatalogCastMember(name: 'Lead Actor')],
      ),
    );
    final scroll = tester.widget<SingleChildScrollView>(find.byKey(const Key('catalog_detail_scroll'))).controller!;
    expect(scroll.position.maxScrollExtent, greaterThan(0));
    scroll.jumpTo(scroll.position.maxScrollExtent);
    await tester.pumpAndSettle();
    final back = tester.widget<AppBarBackButton>(find.byType(AppBarBackButton)).focusNode!;
    back.requestFocus();
    await tester.pumpAndSettle();
    expect(scroll.offset, 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_overview');
    expect(scroll.offset, 0);
  });

  testWidgets('TV Seerr hero can use a verified Cinemeta title logo', (tester) async {
    await _pumpDetail(
      tester,
      _FakeCatalogSource(),
      item: const CatalogItem(
        source: CatalogSourceId.seerr,
        kind: MediaKind.movie,
        title: 'Seerr title',
        ids: CatalogItemIds(tmdb: 42, imdb: 'tt1234567'),
      ),
      seerr: _seerrSource(),
      extraSources: [_FakeLogoSource()],
    );
    expect(
      find.byWidgetPredicate(
        (widget) => widget is OptimizedMediaImage && widget.imagePath == 'https://example.com/logo.png',
      ),
      findsOneWidget,
    );
  });

  testWidgets('late TV catalog match uses the standard cinematic library detail', (tester) async {
    await _pumpDetail(
      tester,
      _FakeCatalogSource(),
      matches: [_libraryCopy(id: 'one', libraryTitle: 'Movies')],
      showOtherSources: true,
    );
    expect(find.byType(MediaDetailScreen), findsOneWidget);
    final detail = tester.widget<MediaDetailScreen>(find.byType(MediaDetailScreen));
    expect(detail.metadata.id, 'one');
    expect(detail.showLibrarySource, isTrue);
    expect(detail.catalogPreviewOnly, isFalse);
  });

  testWidgets('late TV catalog matches show a library preview when multiple copies are known', (tester) async {
    await _pumpDetail(
      tester,
      _FakeCatalogSource(),
      matches: [
        _libraryCopy(id: 'one', libraryTitle: 'Movies'),
        _libraryCopy(id: 'two', libraryTitle: 'Movies 4K'),
      ],
      showOtherSources: true,
    );
    final detail = tester.widget<MediaDetailScreen>(find.byType(MediaDetailScreen));
    expect(detail.catalogCopies, hasLength(2));
    expect(detail.catalogPreviewOnly, isTrue);
  });

  testWidgets('fetchDetail replaces the opening item with its enriched item once loaded', (tester) async {
    final detailCompleter = Completer<CatalogDetail>();
    final source = _FakeCatalogSource(detailCompleter: detailCompleter);

    await _pumpDetail(tester, source);
    expect(find.text('Catalog Movie'), findsOneWidget);
    expect(find.text('Enriched overview'), findsNothing);

    detailCompleter.complete(
      const CatalogDetail(
        item: CatalogItem(
          source: CatalogSourceId.trakt,
          kind: MediaKind.movie,
          title: 'Enriched Catalog Movie',
          overview: 'Enriched overview',
          ids: CatalogItemIds(tmdb: 1),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(source.fetchDetailCalls, 1);
    expect(find.text('Enriched Catalog Movie'), findsOneWidget);
    expect(find.text('Enriched overview'), findsOneWidget);
    expect(find.text('Catalog Movie'), findsNothing);
  });

  testWidgets('detail enrichment that adds external ids re-resolves library matches', (tester) async {
    // #1715: the row form of a Plex Discover item carries only its rating
    // key and the first lookup misses; the detail body brings the external
    // ids, which must trigger a second lookup instead of leaving the screen
    // on "Not in your library".
    const bare = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'Row-only Movie',
      ids: CatalogItemIds(trakt: 5),
    );
    const enriched = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'Row-only Movie',
      ids: CatalogItemIds(trakt: 5, tmdb: 99),
    );
    final hit = testMediaItem(id: 'server-match', libraryTitle: 'Movies', serverName: 'Living Room');
    late _ExternalIdGatedMatcher matcher;
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: enriched));

    await _pumpDetail(
      tester,
      source,
      item: bare,
      matcherBuilder: (multiServer) => matcher = _ExternalIdGatedMatcher(multiServer, hit),
    );

    expect(matcher.calls.map((call) => call.ids.tmdb), [null, 99]);
    expect(find.text(t.explore.notInLibrary), findsNothing);
    expect(find.text(t.explore.inTheseLibraries), findsOneWidget);
    expect(find.text('Movies'), findsOneWidget);
  });

  testWidgets('detail enrichment that adds the native title re-resolves library matches', (tester) async {
    // #2098: a row item without originalTitle gains it from the detail load,
    // and a romaji-filed copy is reachable only through it. Same ids, so the
    // id-based trigger alone would not re-ask.
    const bare = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.show,
      title: "Frieren: Beyond Journey's End",
      ids: CatalogItemIds(trakt: 198225, tvdb: 424536),
    );
    const enriched = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.show,
      title: "Frieren: Beyond Journey's End",
      originalTitle: '葬送のフリーレン',
      ids: CatalogItemIds(trakt: 198225, tvdb: 424536),
    );
    late _ScriptedMatcher matcher;
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: enriched));

    await _pumpDetail(
      tester,
      source,
      item: bare,
      matcherBuilder: (multiServer) => matcher = _ScriptedMatcher(multiServer, [
        () => libraryLookupResult(const [], succeeded: {'server-1'}),
        () => libraryLookupResult([_libraryCopy(id: 'romaji-copy', libraryTitle: 'Anime (romaji)')]),
      ]),
    );

    expect(matcher.calls, 2);
    expect(find.text(t.explore.notInLibrary), findsNothing);
    expect(find.text('Anime (romaji)'), findsOneWidget);
  });

  group('Seerr request action', () {
    testWidgets('TV retries a temporary failure once and OK opens the sheet after recovery', (tester) async {
      tester.view.physicalSize = const Size(1280, 720);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      var attempts = 0;
      var offline = true;
      final seerr = _seerrSource(movieResponse: () {
        attempts++;
        return http.Response('{}', offline ? 503 : 200);
      });
      await _pumpDetail(tester, _FakeCatalogSource(), seerr: seerr,
        item: const CatalogItem(source: CatalogSourceId.trakt, kind: MediaKind.movie,
          title: 'Retry movie', ids: CatalogItemIds(tmdb: 42)));
      await tester.pump(const Duration(milliseconds: 450));
      await tester.pumpAndSettle();
      expect(attempts, 2);
      expect(find.byTooltip(t.lurokaDiscovery.statusRetry), findsOneWidget);
      offline = false;
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(find.byType(SeerrRequestSheet), findsOneWidget);
    });

    testWidgets('a partially available series can request missing seasons', (tester) async {
      await _pumpDetail(tester, _FakeCatalogSource(),
        item: const CatalogItem(source: CatalogSourceId.seerr, kind: MediaKind.show,
          title: 'Partial show', ids: CatalogItemIds(tmdb: 42)),
        seerr: _seerrSource(details: '{"mediaInfo":{"status":4,"requests":[{"id":10,"status":2}]}}'),
      );
      expect(find.byTooltip(t.seerr.requestMissing), findsOneWidget);
      expect(find.byTooltip(t.seerr.notifyMe), findsNothing);
    });

    testWidgets('a declined request can be sent again', (tester) async {
      await _pumpDetail(tester, _FakeCatalogSource(),
        seerr: _seerrSource(details: '{"mediaInfo":{"status":1,"requests":[{"id":10,"status":3}]}}'));
      expect(find.byTooltip(t.seerr.requestAgain), findsOneWidget);
    });

    testWidgets('verified local copy hides request even with permission', (tester) async {
      await _pumpDetail(
        tester,
        _FakeCatalogSource(),
        seerr: _seerrSource(),
        matches: [_libraryCopy(id: 'local', libraryTitle: 'Movies')],
      );
      expect(find.byTooltip(t.seerr.request), findsNothing);
    });

    testWidgets('available Seerr movie offers library recheck instead of request', (tester) async {
      await _pumpDetail(tester, _FakeCatalogSource(), seerr: _seerrSource(details: '{"mediaInfo":{"status":5}}'));
      expect(find.byTooltip(t.common.refresh), findsOneWidget);
      expect(find.text(t.seerr.notInYourLibraries), findsOneWidget);
      expect(find.byTooltip(t.seerr.request), findsNothing);
    });
    testWidgets('appears once the detail load supplies the tmdb id', (tester) async {
      // #1959: Plex Discover's hub/search/related endpoints ignore
      // includeGuids, so a row item carries no tmdb id until fetchDetail
      // brings one. The Request gate must read the enriched item, not the
      // row form the screen opened with.
      final detailCompleter = Completer<CatalogDetail>();
      final source = _FakeCatalogSource(detailCompleter: detailCompleter);

      await _pumpDetail(tester, source, item: _bareRow, seerr: _seerrSource());
      expect(find.byTooltip(t.seerr.request), findsNothing);

      detailCompleter.complete(const CatalogDetail(item: _enrichedRow));
      await tester.pumpAndSettle();

      expect(find.byTooltip(t.seerr.request), findsOneWidget);
    });

    testWidgets('appears immediately when the row item already carries a tmdb id', (tester) async {
      final source = _FakeCatalogSource();

      await _pumpDetail(tester, source, seerr: _seerrSource());

      expect(find.byTooltip(t.seerr.request), findsOneWidget);
    });

    testWidgets('stays hidden without the request permission', (tester) async {
      final source = _FakeCatalogSource();

      await _pumpDetail(tester, source, seerr: _seerrSource(permissions: 0));

      expect(find.byTooltip(t.seerr.request), findsNothing);
    });

    testWidgets('follows a permission grant and revocation the account adopts while open', (tester) async {
      // The account refresh used on foreground adopts a changed mask in place:
      // the client is never replaced, so eligibility must be derived live.
      // The provider persists every adoption, and the prefs store only
      // completes under real async.
      var permissions = 0;
      final account = (await tester.runAsync(() => _seerrAccount(() => permissions)))!;

      await _pumpDetail(tester, _FakeCatalogSource(), account: account);
      expect(find.byTooltip(t.seerr.request), findsNothing);

      permissions = SeerrPermission.request;
      await tester.runAsync(account.refreshUser);
      await tester.pumpAndSettle();
      expect(find.byTooltip(t.seerr.request), findsOneWidget);

      permissions = 0;
      await tester.runAsync(account.refreshUser);
      await tester.pump();
      expect(find.byTooltip(t.seerr.request), findsNothing);
    });

    testWidgets('disappears when the account disconnects while open', (tester) async {
      final account = (await tester.runAsync(() => _seerrAccount(() => SeerrPermission.request)))!;

      await _pumpDetail(tester, _FakeCatalogSource(), account: account);
      expect(find.byTooltip(t.seerr.request), findsOneWidget);

      await tester.runAsync(account.disconnect);
      await tester.pump();

      expect(find.byTooltip(t.seerr.request), findsNothing);
    });
  });

  testWidgets('lists every library copy of one title, best quality first', (tester) async {
    // #1754: one movie held by both a 4K library and an HD library on the same
    // server. Library names are user-chosen, so each row also states the
    // resolution the user is actually choosing between.
    final source = _FakeCatalogSource();

    await _pumpDetail(
      tester,
      source,
      matches: [
        _libraryCopy(id: 'hd-copy', libraryTitle: 'Movies', videoResolution: '1080'),
        _libraryCopy(id: 'uhd-copy', libraryTitle: '4K Movies', videoResolution: '4k'),
      ],
    );

    expect(find.text(t.explore.inTheseLibraries), findsOneWidget);
    expect(find.text('Movies'), findsOneWidget);
    expect(find.text('4K Movies'), findsOneWidget);

    final subtitles = tester.widgetList<Text>(find.textContaining('Living Room')).map((text) => text.data!).toList();
    expect(subtitles, hasLength(2));
    expect(subtitles.first, contains('4K'), reason: 'the 4K copy sorts above the HD one');
    expect(subtitles.last, contains('1080p'));
  });

  testWidgets('a re-resolve that comes back short keeps the copies already found', (tester) async {
    // The cross-server fan-out logs and skips per-server failures, so a later
    // pass can answer without a server that replied to the first one. Those
    // rows are still valid and must not be wiped.
    late _ScriptedMatcher matcher;
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: _enrichedRow));

    await _pumpDetail(
      tester,
      source,
      item: _bareRow,
      matcherBuilder: (multiServer) => matcher = _ScriptedMatcher(multiServer, [
        () => libraryLookupResult([_libraryCopy(id: 'hd-copy', libraryTitle: 'Movies')]),
        () => libraryLookupResult(const []),
      ]),
    );

    expect(matcher.calls, 2);
    expect(find.text(t.explore.inTheseLibraries), findsOneWidget);
    expect(find.text('Movies'), findsOneWidget);
    expect(find.text(t.explore.notInLibrary), findsNothing);
  });

  testWidgets('a failed re-resolve does not claim the title left the library', (tester) async {
    late _ScriptedMatcher matcher;
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: _enrichedRow));

    await _pumpDetail(
      tester,
      source,
      item: _bareRow,
      matcherBuilder: (multiServer) => matcher = _ScriptedMatcher(multiServer, [
        () => libraryLookupResult([_libraryCopy(id: 'hd-copy', libraryTitle: 'Movies')]),
        () => throw StateError('server unreachable'),
      ]),
    );

    expect(matcher.calls, 2);
    expect(find.text('Movies'), findsOneWidget);
    expect(find.text(t.explore.notInLibrary), findsNothing);
  });

  testWidgets('a server that could not be asked is reported instead of counted as a miss', (tester) async {
    // #2098: a slow or unreachable server is no evidence of absence. With no
    // copies found elsewhere, "Not in your library" would be a false claim.
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: _enrichedRow));

    await _pumpDetail(
      tester,
      source,
      item: _bareRow,
      matcherBuilder: (multiServer) => _ScriptedMatcher(multiServer, [
        () => libraryLookupResult(const [], failed: {'server-1'}),
      ]),
    );

    expect(find.text(t.explore.notInLibrary), findsNothing);
    expect(find.text(t.explore.libraryCheckFailed(n: 1)), findsOneWidget);
  });

  testWidgets('a server that was never asked is reported instead of counted as a miss', (tester) async {
    // An offline server is not in the fan-out at all, so it lands in no
    // failed or cancelled set — but "Not in your library" is still a false
    // claim about a server that never answered.
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: _enrichedRow));

    await _pumpDetail(
      tester,
      source,
      item: _bareRow,
      matcherBuilder: (multiServer) => _ScriptedMatcher(multiServer, [
        () => libraryLookupResult(const [], unqueried: {'server-1'}),
      ]),
    );

    expect(find.text(t.explore.notInLibrary), findsNothing);
    expect(find.text(t.explore.libraryCheckFailed(n: 1)), findsOneWidget);
  });

  testWidgets('an unchecked server is noted under the copies other servers found', (tester) async {
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: _enrichedRow));

    await _pumpDetail(
      tester,
      source,
      item: _bareRow,
      matcherBuilder: (multiServer) => _ScriptedMatcher(multiServer, [
        () => libraryLookupResult(
          [_libraryCopy(id: 'hd-copy', libraryTitle: 'Movies')],
          succeeded: {'server-1'},
          failed: {'server-2', 'server-3'},
        ),
      ]),
    );

    expect(find.text(t.explore.inTheseLibraries), findsOneWidget);
    expect(find.text('Movies'), findsOneWidget);
    expect(find.text(t.explore.libraryCheckFailed(n: 2)), findsOneWidget);
  });

  testWidgets('a server that answers a later pass stops being reported as unchecked', (tester) async {
    // A richer query's success replaces uncertainty from the bare-row query.
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: _enrichedRow));

    await _pumpDetail(
      tester,
      source,
      item: _bareRow,
      matcherBuilder: (multiServer) => _ScriptedMatcher(multiServer, [
        () => libraryLookupResult(const [], failed: {'server-1'}),
        () => libraryLookupResult(const [], succeeded: {'server-1'}),
      ]),
    );

    expect(find.text(t.explore.libraryCheckFailed(n: 1)), findsNothing);
    expect(find.text(t.explore.notInLibrary), findsOneWidget);
  });

  for (final nativeTitle in [false, true]) {
    for (final richerFinishesFirst in [false, true]) {
      testWidgets('${nativeTitle ? 'native-title' : 'external-id'} enrichment failure stays unchecked '
          'when ${richerFinishesFirst ? 'richer' : 'weaker'} lookup finishes first', (tester) async {
        final bare = nativeTitle ? _item : _bareRow;
        final enriched = nativeTitle
            ? const CatalogItem(
                source: CatalogSourceId.trakt,
                kind: MediaKind.movie,
                title: 'Catalog Movie',
                originalTitle: '銀河鉄道の夜',
                ids: CatalogItemIds(tmdb: 1),
              )
            : _enrichedRow;
        final detail = Completer<CatalogDetail>();
        final weaker = Completer<LibraryLookupResult>();
        final richer = Completer<LibraryLookupResult>();
        final source = _FakeCatalogSource(detailCompleter: detail);
        final copy = _libraryCopy(id: 'verified', libraryTitle: 'Verified Movies');

        await _pumpDetail(
          tester,
          source,
          item: bare,
          settle: false,
          matcherBuilder: (multiServer) => _ScriptedMatcher(multiServer, [() => weaker.future, () => richer.future]),
        );
        if (!richerFinishesFirst) {
          weaker.complete(libraryLookupResult([copy], succeeded: {'server-1'}));
          await tester.pumpAndSettle();
          expect(find.text('Verified Movies'), findsOneWidget);
        }
        detail.complete(CatalogDetail(item: enriched));
        await tester.pump();
        richer.complete(
          nativeTitle
              ? libraryLookupResult(const [], cancelled: {'server-1'})
              : libraryLookupResult(const [], failed: {'server-1'}),
        );
        await tester.pumpAndSettle();
        expect(find.text(t.explore.libraryCheckFailed(n: 1)), findsOneWidget);
        expect(find.text(t.explore.notInLibrary), findsNothing);

        if (richerFinishesFirst) {
          weaker.complete(libraryLookupResult([copy], succeeded: {'server-1'}));
          await tester.pumpAndSettle();
        }
        expect(find.text('Verified Movies'), findsOneWidget);
        expect(find.text(t.explore.libraryCheckFailed(n: 1)), findsOneWidget);
      });
    }
  }

  testWidgets('a weaker successful miss cannot turn failed enrichment into library absence', (tester) async {
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: _enrichedRow));
    await _pumpDetail(
      tester,
      source,
      item: _bareRow,
      matcherBuilder: (multiServer) => _ScriptedMatcher(multiServer, [
        () => libraryLookupResult(const [], succeeded: {'server-1'}),
        () => libraryLookupResult(const [], failed: {'server-1'}),
      ]),
    );

    expect(find.text(t.explore.notInLibrary), findsNothing);
    expect(find.text(t.explore.libraryCheckFailed(n: 1)), findsOneWidget);
  });

  testWidgets('a late weaker failure cannot overwrite richer successful-empty coverage', (tester) async {
    final weaker = Completer<LibraryLookupResult>();
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: _enrichedRow));
    await _pumpDetail(
      tester,
      source,
      item: _bareRow,
      matcherBuilder: (multiServer) => _ScriptedMatcher(multiServer, [
        () => weaker.future,
        () => libraryLookupResult(const [], succeeded: {'server-1'}),
      ]),
    );
    expect(find.text(t.explore.notInLibrary), findsOneWidget);

    weaker.complete(libraryLookupResult(const [], failed: {'server-1'}));
    await tester.pumpAndSettle();
    expect(find.text(t.explore.notInLibrary), findsOneWidget);
    expect(find.text(t.explore.libraryCheckFailed(n: 1)), findsNothing);
  });

  testWidgets('a re-resolve that lost its library stamp keeps the one already shown', (tester) async {
    // Jellyfin stamps a copy's library with a best-effort ancestors lookup
    // that returns the item bare when it fails. A row that fell back to the
    // server name would be indistinguishable from its sibling in the same
    // server's other library.
    late _ScriptedMatcher matcher;
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: _enrichedRow));

    await _pumpDetail(
      tester,
      source,
      item: _bareRow,
      matcherBuilder: (multiServer) => matcher = _ScriptedMatcher(multiServer, [
        () => libraryLookupResult([_libraryCopy(id: 'hd-copy', libraryTitle: 'Movies', videoResolution: '1080')]),
        () => libraryLookupResult([_libraryCopy(id: 'hd-copy', serverName: null)]),
      ]),
    );

    expect(matcher.calls, 2);
    expect(find.text('Movies'), findsOneWidget);
    final subtitles = tester.widgetList<Text>(find.textContaining('Living Room')).map((text) => text.data!);
    expect(subtitles.single, contains('1080p'), reason: 'the quality hint survives an unstamped re-resolve too');
  });

  testWidgets('a re-resolve that finds another library adds it to the list', (tester) async {
    // The exact `plex://` guid only sees libraries on the modern agent; a
    // legacy-agent sibling arrives with the enriched imdb/tmdb pass (#1754).
    // The first pass being non-empty must not suppress the second.
    late _ScriptedMatcher matcher;
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: _enrichedRow));

    await _pumpDetail(
      tester,
      source,
      item: _bareRow,
      matcherBuilder: (multiServer) => matcher = _ScriptedMatcher(multiServer, [
        () => libraryLookupResult([_libraryCopy(id: 'uhd-copy', libraryTitle: '4K Movies', videoResolution: '4k')]),
        () => libraryLookupResult([
          _libraryCopy(id: 'uhd-copy', libraryTitle: '4K Movies', videoResolution: '4k'),
          _libraryCopy(id: 'hd-copy', libraryTitle: 'Movies', videoResolution: '1080'),
        ]),
      ]),
    );

    expect(matcher.calls, 2);
    expect(find.text('4K Movies'), findsOneWidget, reason: 'the copy both passes agree on is not doubled');
    expect(find.text('Movies'), findsOneWidget);
  });

  testWidgets('focus stays on a library copy when a later pass adds one above it', (tester) async {
    // Merging re-sorts, so the rows can move. Focus nodes are keyed by the
    // copy, not by row index, or a dpad user would be thrown to another copy.
    final detailCompleter = Completer<CatalogDetail>();
    final source = _FakeCatalogSource(detailCompleter: detailCompleter);

    await _pumpDetail(
      tester,
      source,
      item: _bareRow,
      matcherBuilder: (multiServer) => _ScriptedMatcher(multiServer, [
        () => libraryLookupResult([_libraryCopy(id: 'hd-copy', libraryTitle: 'Movies', videoResolution: '1080')]),
        () => libraryLookupResult([
          _libraryCopy(id: 'hd-copy', libraryTitle: 'Movies', videoResolution: '1080'),
          _libraryCopy(id: 'uhd-copy', libraryTitle: '4K Movies', videoResolution: '4k'),
        ]),
      ]),
    );

    final tile = tester.widget<FocusableListTile>(
      find.ancestor(of: find.text('Movies'), matching: find.byType(FocusableListTile)),
    );
    tile.focusNode!.requestFocus();
    await tester.pump();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_library_match_server-1:hd-copy');

    detailCompleter.complete(const CatalogDetail(item: _enrichedRow));
    await tester.pumpAndSettle();

    expect(find.text('4K Movies'), findsOneWidget);
    expect(
      FocusManager.instance.primaryFocus?.debugLabel,
      'catalog_library_match_server-1:hd-copy',
      reason: 'the 4K copy sorted above the focused HD copy without stealing focus',
    );
  });

  testWidgets('fetchDetail failure leaves the opening item rendered', (tester) async {
    final source = _FakeCatalogSource(detailError: StateError('detail unavailable'));

    await _pumpDetail(tester, source);

    expect(source.fetchDetailCalls, 1);
    expect(find.text('Catalog Movie'), findsOneWidget);
    expect(find.text('Overview'), findsOneWidget);
    expect(find.text(t.explore.cast), findsNothing);
    expect(find.text(t.discover.moreLikeThis), findsNothing);
  });

  testWidgets('unmatched Discover titles omit tags and spoiler controls', (tester) async {
    const item = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'Tagged Movie',
      ids: CatalogItemIds(tmdb: 10),
      tags: [
        CatalogTag(name: 'Found family', rank: 80),
        CatalogTag(name: 'Secret identity', rank: 95, isSpoiler: true),
      ],
    );
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: item));

    await _pumpDetail(tester, source, item: item);

    expect(find.text('Found family'), findsNothing);
    expect(find.text('Secret identity'), findsNothing);
    expect(find.text(t.explore.detail.tags), findsNothing);
    expect(find.text(t.explore.detail.revealSpoilerTags), findsNothing);
  });

  testWidgets('ratings row labels every score source without a brand mark', (tester) async {
    const item = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'Rated Movie',
      ids: CatalogItemIds(tmdb: 11),
      ratings: [
        MediaRatingSource(source: 'critic', value: 7.2, votes: 14),
        MediaRatingSource(source: 'audience', value: 8.8, votes: 15),
      ],
    );
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: item));

    await _pumpDetail(tester, source, item: item);

    expect(find.text(t.explore.detail.ratings), findsOneWidget);
    expect(find.text('Critics 7.2 (14 votes)'), findsOneWidget);
    expect(find.text('Audience 8.8 (15 votes)'), findsOneWidget);
  });

  testWidgets('scores whose source owns a logo render the mark and that source scale', (tester) async {
    const item = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'Attributed Movie',
      ids: CatalogItemIds(tmdb: 21),
      ratings: [
        MediaRatingSource(source: 'rottenTomatoesCritic', value: 8.4),
        MediaRatingSource(source: 'rottenTomatoesAudience', value: 4.1),
        MediaRatingSource(source: 'imdb', value: 7.9, votes: 12),
        MediaRatingSource(source: 'tmdb', value: 7.5),
        MediaRatingSource(source: 'simkl', value: 8.1, votes: 11),
        MediaRatingSource(source: 'mal', value: 8.3, votes: 13),
      ],
    );
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: item));

    await _pumpDetail(tester, source, item: item);

    expect(
      tester
          .widgetList<SvgPicture>(find.byType(SvgPicture))
          .map((picture) => picture.bytesLoader)
          .whereType<SvgAssetLoader>()
          .map((loader) => loader.assetName),
      containsAll(const [
        'assets/rating_icons/rt_fresh.svg',
        'assets/rating_icons/rt_spilled.svg',
        'assets/rating_icons/imdb.svg',
        'assets/rating_icons/tmdb.svg',
        'assets/simkl_mark.svg',
        'assets/mal_mark.svg',
      ]),
    );
    // The mark carries the attribution, so the chip keeps only the score, on
    // the scale that source publishes.
    expect(find.text('84%'), findsOneWidget);
    expect(find.text('41%'), findsOneWidget);
    expect(find.text('7.9 (12 votes)'), findsOneWidget);
    expect(find.text('75%'), findsOneWidget);
    expect(find.text('8.1 (11 votes)'), findsOneWidget);
    expect(find.text('8.30 (13 votes)'), findsOneWidget);
    expect(find.text('${t.common.ratingSource.rottenTomatoesCritic} 8.4'), findsNothing);
  });

  testWidgets('seasonal rank keeps its season window instead of claiming all-time rank', (tester) async {
    const item = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.show,
      title: 'Seasonal Show',
      ids: CatalogItemIds(tmdb: 12),
      ranks: [
        CatalogRank(
          rank: 7,
          scope: CatalogRankScope.popular,
          allTime: false,
          year: 2025,
          season: CatalogSeasonName.fall,
        ),
      ],
    );
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: item));

    await _pumpDetail(tester, source, item: item);

    expect(find.text('#7 in Fall 2025'), findsOneWidget);
    expect(find.text('#7 popular'), findsNothing);
  });

  testWidgets('windowed viewers render only when their period is present', (tester) async {
    const missingPeriod = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'Missing Period',
      ids: CatalogItemIds(tmdb: 13),
      audience: CatalogAudience(listed: 3, viewers: 42),
    );
    final firstSource = _FakeCatalogSource(detail: const CatalogDetail(item: missingPeriod));
    await _pumpDetail(tester, firstSource, item: missingPeriod);

    expect(find.text('3 listed'), findsOneWidget);
    expect(find.textContaining('42'), findsNothing);

    const weekly = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'Weekly Viewers',
      ids: CatalogItemIds(tmdb: 14),
      audience: CatalogAudience(viewers: 42, viewersPeriod: CatalogAudiencePeriod.week),
    );
    // Unmount first: pumping a second detail screen at the same tree position
    // would reuse the existing State, so `initState` would never re-run and
    // the screen would keep the previous item.
    await tester.pumpWidget(const SizedBox.shrink());
    final secondSource = _FakeCatalogSource(detail: const CatalogDetail(item: weekly));
    await _pumpDetail(tester, secondSource, item: weekly);

    expect(find.text('42 watched this week'), findsOneWidget);
  });

  testWidgets('trailer action appears only after an item supplies a trailer URL', (tester) async {
    final detailCompleter = Completer<CatalogDetail>();
    final source = _FakeCatalogSource(detailCompleter: detailCompleter);

    await _pumpDetail(tester, source);
    expect(find.byTooltip(t.explore.detail.watchTrailer), findsNothing);

    detailCompleter.complete(
      const CatalogDetail(
        item: CatalogItem(
          source: CatalogSourceId.trakt,
          kind: MediaKind.movie,
          title: 'Catalog Movie',
          trailerUrl: 'https://example.com/trailer',
          ids: CatalogItemIds(tmdb: 1),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byTooltip(t.explore.detail.watchTrailer), findsOneWidget);
  });

  testWidgets('background prose renders as its own section', (tester) async {
    const item = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'Production Movie',
      ids: CatalogItemIds(tmdb: 15),
      background: 'Filmed over three winters.',
    );
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: item));

    await _pumpDetail(tester, source, item: item);

    expect(find.text(t.explore.detail.background), findsOneWidget);
    expect(find.text('Filmed over three winters.'), findsOneWidget);
  });

  testWidgets('budget and box office pair into columns on a wide window and stack on a narrow one', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1400, 900);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    const item = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'Expensive Movie',
      ids: CatalogItemIds(tmdb: 22),
      budget: 165000000,
      revenue: 675000000,
    );
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: item));

    await _pumpDetail(tester, source, item: item);

    final budget = find.text(t.explore.detail.budget);
    final revenue = find.text(t.explore.detail.revenue);
    expect(tester.getTopLeft(revenue).dy, tester.getTopLeft(budget).dy);
    expect(tester.getTopLeft(revenue).dx, greaterThan(tester.getTopLeft(budget).dx));

    tester.view.physicalSize = const Size(420, 900);
    await tester.pumpAndSettle();

    expect(tester.getTopLeft(revenue).dy, greaterThan(tester.getTopLeft(budget).dy));
    expect(tester.getTopLeft(revenue).dx, tester.getTopLeft(budget).dx);
  });

  testWidgets('all-null metadata renders without an empty optional section header', (tester) async {
    const item = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'Bare Movie',
      ids: CatalogItemIds(tmdb: 15),
    );
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: item));

    await _pumpDetail(tester, source, item: item);

    expect(find.text('Bare Movie'), findsOneWidget);
    expect(find.text(t.explore.detail.ratings), findsNothing);
    expect(find.text(t.explore.detail.schedule), findsNothing);
    expect(find.text(t.explore.detail.crew), findsNothing);
    expect(find.text(t.explore.detail.tags), findsNothing);
    expect(find.text(t.explore.detail.links), findsNothing);
    expect(find.text(t.explore.detail.watchOn), findsNothing);
    expect(find.text(t.explore.cast), findsNothing);
    expect(find.text(t.discover.moreLikeThis), findsNothing);
    expect(find.text(t.explore.detail.relatedTitles), findsNothing);
    expect(find.text(t.explore.detail.background), findsNothing);
  });

  testWidgets('single-entry relations share one labelled section instead of a shelf each', (tester) async {
    const sequel = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'The Sequel',
      year: 2019,
      posterUrl: 'https://example.com/sequel.jpg',
      ids: CatalogItemIds(tmdb: 17),
    );
    const spinOff = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'The Spin-off',
      ids: CatalogItemIds(tmdb: 20),
    );
    const recommendation = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'A Similar Movie',
      ids: CatalogItemIds(tmdb: 18),
    );
    final source = _FakeCatalogSource(
      detail: const CatalogDetail(
        item: _item,
        related: [recommendation],
        relations: [
          CatalogRelation(type: CatalogRelationType.sequel, items: [sequel]),
          CatalogRelation(type: CatalogRelationType.spinOff, items: [spinOff]),
        ],
      ),
    );

    await _pumpDetail(tester, source);

    // Recommendations keep their shelf; two one-title relations do not get one
    // each.
    expect(find.byType(HubSection), findsOneWidget);
    expect(find.text(t.discover.moreLikeThis), findsOneWidget);
    expect(tester.widget<HubSection>(find.byType(HubSection)).hub.items.single.displayTitle, 'A Similar Movie');

    expect(find.text(t.explore.detail.relatedTitles), findsOneWidget);
    expect(find.text(t.explore.relation.sequel), findsOneWidget);
    expect(find.text(t.explore.relation.spinOff), findsOneWidget);
    expect(find.text('The Sequel • 2019'), findsOneWidget);
    expect(find.text('The Spin-off'), findsOneWidget);
    expect(
      tester.widgetList<OptimizedMediaImage>(find.byType(OptimizedMediaImage)).map((image) => image.imagePath),
      contains('https://example.com/sequel.jpg'),
    );
  });

  testWidgets('a relation row opens the catalog detail screen of that title', (tester) async {
    const sequel = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'The Sequel',
      ids: CatalogItemIds(tmdb: 17),
    );
    final source = _FakeCatalogSource(
      detail: const CatalogDetail(
        item: _item,
        relations: [
          CatalogRelation(type: CatalogRelationType.sequel, items: [sequel]),
        ],
      ),
    );

    await _pumpDetail(tester, source);
    await tester.tap(find.text('The Sequel'));
    await tester.pumpAndSettle();

    expect(find.byType(CatalogItemDetailScreen, skipOffstage: false), findsNWidgets(2));
    expect(find.text('The Sequel'), findsOneWidget);
  });

  testWidgets('D-pad walks the relation rows between the cast strip and recommendations', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 720);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    const prequel = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'The Prequel',
      ids: CatalogItemIds(tmdb: 16),
    );
    const sequel = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'The Sequel',
      ids: CatalogItemIds(tmdb: 17),
    );
    final source = _FakeCatalogSource(
      detail: const CatalogDetail(
        item: _item,
        cast: [CatalogCastMember(name: 'First Actor', secondary: 'Lead')],
        related: [
          CatalogItem(
            source: CatalogSourceId.trakt,
            kind: MediaKind.movie,
            title: 'Related Movie',
            ids: CatalogItemIds(tmdb: 2),
          ),
        ],
        relations: [
          CatalogRelation(type: CatalogRelationType.prequel, items: [prequel]),
          CatalogRelation(type: CatalogRelationType.sequel, items: [sequel]),
        ],
      ),
    );

    await _pumpDetail(tester, source);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_overview');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_cast_row');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_relation_0');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_relation_1');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, startsWith('hub_catalog-related:'));

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_relation_1');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_cast_row');
  });

  testWidgets('social recommendation keeps its person, reason, and note', (tester) async {
    const item = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'Social Movie',
      ids: CatalogItemIds(tmdb: 19),
      recommenders: [
        CatalogRecommender(
          username: 'pat',
          name: 'Pat',
          note: 'A thoughtful recommendation.',
          reason: CatalogRecommendationReason.recommended,
        ),
      ],
    );
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: item));

    await _pumpDetail(tester, source, item: item);

    expect(find.text('Recommended by Pat'), findsOneWidget);
    expect(find.text('A thoughtful recommendation.'), findsOneWidget);
  });

  testWidgets('extended facts render in their labelled sections with localized values', (tester) async {
    final item = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.show,
      title: 'Fact-rich Show',
      ids: CatalogItemIds(tmdb: 20),
      broadcastSeason: CatalogSeasonInfo(name: CatalogSeasonName.fall, year: 2025),
      format: CatalogFormat.ova,
      sourceMaterial: CatalogSourceMaterial.lightNovel,
      studios: ['Studio One'],
      countries: ['US'],
      languages: ['ja'],
      credits: [
        CatalogCredit(name: 'A. Director', role: CatalogCreditRole.director),
        CatalogCredit(name: 'W. Writer', role: CatalogCreditRole.writer),
      ],
      broadcast: CatalogBroadcast(weekday: DateTime.tuesday, time: '21:00', timezone: 'Asia/Tokyo'),
      nextEpisode: CatalogNextEpisode(episode: 4, airsAt: DateTime.utc(2100)),
      serverState: CatalogServerState(
        availability: CatalogAvailability.available,
        request: CatalogRequestState.pending,
        availableSeasons: 2,
        totalSeasons: 3,
      ),
      audience: CatalogAudience(dropRate: 0.25),
      releaseDate: DateTime.utc(2024, 1, 2),
      physicalReleaseDate: DateTime.utc(2024, 4, 5),
      endDate: DateTime.utc(2025, 6, 7),
      addedAt: DateTime.utc(2024, 2, 3),
      userRating: 9,
      originalTitle: 'Original Fact Title',
      altTitles: ['Alternate Fact Title'],
      contentAdvisory: 'Suitable for older teens.',
      budget: 1000000,
      revenue: 2500000,
      links: [
        CatalogLink(label: 'StreamCo', url: 'https://example.com/watch', isStreaming: true),
        CatalogLink(label: 'Official Site', url: 'https://example.com'),
      ],
    );
    final source = _FakeCatalogSource(detail: CatalogDetail(item: item));

    await _pumpDetail(tester, source, item: item);

    expect(find.text('Fall 2025'), findsOneWidget);
    expect(find.text('OVA'), findsOneWidget);
    expect(find.text('Light novel'), findsOneWidget);
    expect(find.text('25% dropped it'), findsOneWidget);
    expect(find.text('Available'), findsOneWidget);
    expect(find.text('Pending approval'), findsOneWidget);
    expect(find.text('2/3 seasons'), findsOneWidget);
    expect(find.text('Airs Tuesday at 21:00 Asia/Tokyo'), findsOneWidget);
    expect(find.textContaining('Ep 4 in'), findsOneWidget);
    expect(find.text('United States'), findsOneWidget);
    expect(find.text('Japanese'), findsOneWidget);
    expect(find.text(t.explore.detail.crew), findsOneWidget);
    expect(find.text('A. Director'), findsOneWidget);
    expect(find.text('W. Writer'), findsOneWidget);
    expect(find.text(t.explore.detail.watchOn), findsOneWidget);
    expect(find.text(t.explore.detail.links), findsOneWidget);
    expect(find.text('Open on StreamCo'), findsOneWidget);
    expect(find.text('Open on Official Site'), findsOneWidget);
    expect(find.text('Original Fact Title'), findsOneWidget);
    expect(find.text('Alternate Fact Title'), findsOneWidget);
    expect(find.text('Suitable for older teens.'), findsOneWidget);
    expect(find.textContaining('1,000,000'), findsOneWidget);
    expect(find.textContaining('2,500,000'), findsOneWidget);
  });

  testWidgets('TV D-pad stops on facts before links and skips unavailable tags', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    const item = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'Interactive Movie',
      ids: CatalogItemIds(tmdb: 21),
      trailerUrl: 'https://example.com/trailer',
      tags: [CatalogTag(name: 'Spoiler', isSpoiler: true)],
      studios: ['Studio One'],
      countries: ['US'],
      credits: [CatalogCredit(name: 'Example Producer', role: CatalogCreditRole.producer)],
      links: [
        CatalogLink(label: 'StreamCo', url: 'https://example.com/watch', isStreaming: true),
        CatalogLink(label: 'Official Site', url: 'https://example.com'),
      ],
    );
    final source = _FakeCatalogSource(detail: const CatalogDetail(item: item));

    await _pumpDetail(tester, source, item: item);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_watchlist');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_facts');
    for (final (key, stop) in [
      (LogicalKeyboardKey.arrowDown, 'catalog_crew'),
      (LogicalKeyboardKey.arrowUp, 'catalog_facts'),
      (LogicalKeyboardKey.arrowDown, 'catalog_crew'),
    ]) {
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
      expect(FocusManager.instance.primaryFocus?.debugLabel, stop);
    }

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_external_link_0');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_external_link_1');
  });

  testWidgets('D-pad traverses from actions through cast and back from recommendations', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 720);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    await _pumpDetail(tester, _FakeCatalogSource());
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_watchlist');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_overview');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_cast_row');
    expect(
      tester.widget<SingleChildScrollView>(find.byKey(const Key('catalog_detail_scroll'))).controller!.offset,
      greaterThan(0),
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, startsWith('hub_catalog-related:'));

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_cast_row');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_overview');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_watchlist');
    expect(tester.widget<SingleChildScrollView>(find.byKey(const Key('catalog_detail_scroll'))).controller!.offset, 0);
  });

  testWidgets('D-pad includes every library match between actions and cast', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 720);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    // Copies render best-first, so the 4K one leads whatever order the
    // matcher returned them in.
    final matches = [
      testMediaItem(
        id: 'match_1',
        libraryTitle: 'Movies',
        serverName: 'Living Room',
        mediaVersions: const [MediaVersion(id: 'v1', videoResolution: '4k')],
      ),
      testMediaItem(
        id: 'match_2',
        libraryTitle: 'Favorites',
        serverName: 'Bedroom',
        mediaVersions: const [MediaVersion(id: 'v2', videoResolution: '1080')],
      ),
    ];
    await _pumpDetail(tester, _FakeCatalogSource(), matches: matches);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_overview');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_library_match_match_1');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_library_match_match_2');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_cast_row');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_library_match_match_2');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_library_match_match_1');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_overview');
  });

  testWidgets('D-pad stops on the overview and expands it before moving on to the buttons', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 720);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    // #2199: down from the action bar used to be thrown straight to the next
    // button, scrolling long prose past unread.
    final item = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'Wordy Movie',
      overview: '${'A very long establishing sentence about the movie. ' * 30}Closing line of the overview.',
      ids: const CatalogItemIds(tmdb: 31),
      links: const [CatalogLink(label: 'StreamCo', url: 'https://example.com/watch', isStreaming: true)],
    );
    final source = _FakeCatalogSource(detail: CatalogDetail(item: item));

    await _pumpDetail(tester, source, item: item);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_watchlist');
    final synopsis = find.byKey(const ValueKey('tv-synopsis-scroll'));
    expect(synopsis, findsOneWidget);
    final scroll = tester.widget<SingleChildScrollView>(synopsis).controller!;
    expect(scroll.offset, 0);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_overview');
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(seconds: 1));
    expect(scroll.offset, greaterThan(0));

    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.textContaining('Closing line'), findsOneWidget, reason: 'select expands the collapsed overview');
    expect(synopsis, findsNothing);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_overview');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_external_link_0');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_overview');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_watchlist');
  });

  testWidgets('up from the first library copy reaches the overview when the item has no action bar', (tester) async {
    // No watchlist support, trailer, or Seerr: nothing above the copies is a
    // button, but the overview is still a stop rather than a dead end.
    final source = _FakeCatalogSource(supportsWatchlist: false);
    await _pumpDetail(
      tester,
      source,
      matches: [
        testMediaItem(
          id: 'match_1',
          libraryTitle: 'Movies',
          serverName: 'Living Room',
          mediaVersions: const [MediaVersion(id: 'v1', videoResolution: '4k')],
        ),
      ],
    );
    expect(find.byType(FocusableActionBar), findsNothing);

    final tile = tester.widget<FocusableListTile>(
      find.ancestor(of: find.text('Movies'), matching: find.byType(FocusableListTile)),
    );
    tile.focusNode!.requestFocus();
    await tester.pump();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_overview');
  });

  testWidgets('pending watchlist action keeps initial focus and its press retries the snapshot', (tester) async {
    final source = _FakeCatalogSource(watchlistLoading: true);
    await _pumpDetail(tester, source);

    expect(FocusManager.instance.primaryFocus?.debugLabel, 'catalog_watchlist');
    final actionNode = tester
        .widgetList<Focus>(find.descendant(of: find.byType(FocusableActionBar), matching: find.byType(Focus)))
        .map((widget) => widget.focusNode)
        .whereType<FocusNode>()
        .singleWhere((node) => node.debugLabel == 'catalog_watchlist');
    expect(actionNode.canRequestFocus, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pump();
    expect(source.addToWatchlistCalls, 0);

    source.completeWatchlistLoad();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pump();
    expect(source.addToWatchlistCalls, 1);
  });
  testWidgets('TV Back closes a hosted sheet without popping the catalog route', (tester) async {
    await _pumpDetail(tester, _FakeCatalogSource(), pushedRoute: true);

    final sheetResult = OverlaySheetController.showAdaptive<void>(
      tester.element(find.byType(FocusableActionBar)),
      builder: (_) => const SizedBox(height: 120, child: Center(child: Text('Hosted request sheet'))),
    );
    await tester.pumpAndSettle();
    expect(find.text('Hosted request sheet'), findsOneWidget);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.gameButtonB);
    // Android TV can dispatch route Back for the same remote press. Deliver
    // that duplicate in the same key sequence, before the coordinator's
    // one-frame ownership marker is cleared.
    await tester.binding.handlePopRoute();
    await tester.sendKeyUpEvent(LogicalKeyboardKey.gameButtonB);
    await tester.pumpAndSettle();

    expect(find.text('Hosted request sheet'), findsNothing);
    expect(find.byType(CatalogItemDetailScreen), findsOneWidget);
    await expectLater(sheetResult, completion(isNull));

    // A later, independent system Back still pops the catalog route.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(CatalogItemDetailScreen), findsNothing);
  });

  testWidgets('recommendation posters use compact grid-equivalent TV sizing', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1920, 1080);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    await _pumpDetail(tester, _FakeCatalogSource());

    expect(tester.getSize(find.byType(MediaCard).first).width, lessThan(210));
  });
}
