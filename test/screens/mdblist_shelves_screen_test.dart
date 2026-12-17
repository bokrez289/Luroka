import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:luroka/focus/input_mode_tracker.dart';
import 'package:luroka/focus/focusable_text_field.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/home_catalog_rows.dart';
import 'package:luroka/media/mdblist_shelf.dart';
import 'package:luroka/providers/catalog_sources_provider.dart';
import 'package:luroka/providers/companion_remote_provider.dart';
import 'package:luroka/providers/explore_provider.dart';
import 'package:luroka/providers/home_layout_provider.dart';
import 'package:luroka/screens/mdblist_shelves_screen.dart';
import 'package:luroka/screens/hub_detail_screen.dart';
import 'package:luroka/services/catalog/mdblist_catalog_source.dart';
import 'package:luroka/services/kids_profile_service.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/services/storage_service.dart';
import 'package:luroka/services/trackers/mdblist/mdblist_client.dart';
import 'package:luroka/services/trackers/tracker_session.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:luroka/widgets/focusable_list_tile.dart';
import 'package:provider/provider.dart';

import '../test_helpers/prefs.dart';

void main() {
  testWidgets('View All applies MDBList order to Discover, remembers it per profile and restores the server order', (
    tester,
  ) async {
    resetSharedPreferencesForTest();
    await SettingsService.getInstance();
    final storage = await StorageService.getInstance();
    final layout = HomeLayoutProvider(storage: storage, profileId: 'owner');
    final other = HomeLayoutProvider(storage: storage, profileId: 'other');
    await layout.setMdblistShelf(const MdblistShelf('42', 'Mixed', discover: true));
    final requests = <Uri>[];
    final slowSort = Completer<http.Response>();
    final client = MdblistClient(
      TrackerSession(
        accessToken: 'test',
        createdAt: 0,
        expiresAt: DateTime.now().add(const Duration(days: 1)).millisecondsSinceEpoch ~/ 1000,
      ),
      onSessionInvalidated: () => fail('Should not invalidate'),
      httpClient: MockClient((request) async {
        if (request.url.path == '/watchlist/items') return http.Response('[]', 200);
        requests.add(request.url);
        final query = request.url.queryParameters;
        if (query['sort'] == 'score') return slowSort.future;
        final rows = [
          for (var i = 26; i > 0; i--)
            {'id': i, 'title': 'Title ${i + 10}', 'rank': i, 'mediatype': i.isEven ? 'show' : 'movie'},
        ];
        final ordered = query['sort'] == 'title' ? rows.reversed : rows;
        return http.Response(jsonEncode(ordered.take(int.parse(query['limit']!)).toList()), 200);
      }),
    );
    final source = MdblistCatalogSource(client);
    final catalogs = _Catalogs(source);
    final explore = ExploreProvider(catalogs, homeLayout: layout);
    addTearDown(() {
      explore.dispose();
      catalogs.dispose();
      source.dispose();
      client.dispose();
      layout.dispose();
      other.dispose();
    });
    await explore.load();
    final row = explore.rowHubs.single;
    expect(row.hub.items.first.title, 'Title 36');
    expect(requests.single.queryParameters['unified'], 'true');
    expect(requests.single.queryParameters, isNot(contains('sort')));
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: explore,
        child: InputModeTracker(
          child: MaterialApp(
            theme: monoTheme(MonoPalette.dark).copyWith(platform: TargetPlatform.macOS),
            home: HubDetailScreen(hub: row.hub, loadItems: () => explore.loadAllForHub(row)),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.libraries.sort));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.hubDetail.title));
    await tester.pump();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(requests.last.queryParameters, containsPair('sort', 'title'));
    expect(requests.last.queryParameters, containsPair('order', 'asc'));
    expect(explore.rowHubs.single.hub.items.first.title, 'Title 11');
    expect(explore.rowHubs.single.hub.items, hasLength(25));
    expect(other.mdblistSort('42'), isNull);
    expect(layout.mdblistSort('external:42'), isNull);
    await explore.load();
    expect(explore.rowHubs.single.hub.items.first.title, 'Title 11');
    expect((await explore.loadAllForHub(row)).first.title, 'Title 11');
    await tester.tap(find.byTooltip(t.libraries.sort));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.common.clear));
    await tester.pumpAndSettle();
    expect(layout.mdblistSort('42'), isNull);
    expect(explore.rowHubs.single.hub.items.first.title, 'Title 36');
    expect(requests.last.queryParameters, isNot(contains('sort')));

    final stale = explore.sortMdblist('42', (key: 'rating', descending: true));
    await explore.sortMdblist('42', (key: 'titleSort', descending: false));
    slowSort.complete(http.Response('[]', 200));
    await stale;
    expect(layout.mdblistSort('42'), (key: 'titleSort', descending: false));
    expect(explore.rowHubs.single.hub.items.first.title, 'Title 11');
  });

  for (final (label, tv, fromPhone) in [
    ('pin a linked IMDb list to Home and Discover on mobile', false, false),
    ('pin a linked IMDb list to Home and Discover on TV', true, false),
    ('TV verifies and fills a phone link without saving it automatically', true, true),
  ]) {
    testWidgets(label, (tester) async {
      resetSharedPreferencesForTest();
      TvDetectionService.debugSetAppleTVOverride(tv);
      addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = tv ? const Size(960, 540) : const Size(390, 844);
      addTearDown(tester.view.reset);
      final storage = await StorageService.getInstance();
      final layout = HomeLayoutProvider(storage: storage, profileId: 'owner');
      final phone = fromPhone ? _PairedRemote() : null;
      final client = MdblistClient(
        TrackerSession(
          accessToken: 'test',
          createdAt: 0,
          expiresAt: DateTime.now().add(const Duration(days: 1)).millisecondsSinceEpoch ~/ 1000,
        ),
        onSessionInvalidated: () => fail('Should not invalidate'),
        httpClient: MockClient((request) async {
          final body = switch (request.url.path) {
            '/lists/user' => [],
            '/external/lists/user' => [
              {'id': 42, 'name': 'IMDb picks', 'source': 'imdb'},
            ],
            '/external/lists/42/items' => {
              'movies': [
                {'id': 603, 'title': 'The Matrix', 'imdb_id': 'tt0133093'},
              ],
              'pagination': {'has_more': false},
            },
            '/watchlist/items' => {'movies': [], 'shows': []},
            '/lists/official/most-watched' => {'name': 'Most Watched Movies'},
            _ => fail('Unexpected request: ${request.url.path}'),
          };
          return http.Response(jsonEncode(body), 200);
        }),
      );
      final source = MdblistCatalogSource(client);
      final catalogs = _Catalogs(source);
      final explore = ExploreProvider(catalogs, homeLayout: layout);
      addTearDown(() {
        explore.dispose();
        catalogs.dispose();
        source.dispose();
        client.dispose();
        layout.dispose();
        phone?.dispose();
      });

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<CatalogSourcesProvider>.value(value: catalogs),
            ChangeNotifierProvider.value(value: layout),
            if (phone != null) ChangeNotifierProvider<CompanionRemoteProvider>.value(value: phone),
          ],
          child: InputModeTracker(
            child: MaterialApp(
              theme: monoTheme(MonoPalette.dark).copyWith(platform: TargetPlatform.android),
              home: const MdblistShelvesScreen(fromHome: true),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(t.mdblistShelves.imdb), findsOneWidget);
      if (phone != null) {
        await tester.tap(find.text(t.mdblistShelves.pasteFromPhone));
        await tester.pumpAndSettle();
        const link = 'https://mdblist.com/lists/official/movies/most-watched';
        phone.accept!('https://example.org/lists/bad');
        await tester.pumpAndSettle();
        expect(find.widgetWithText(AlertDialog, t.mdblistShelves.pasteFromPhone), findsOneWidget);
        phone.accept!(link);
        await tester.pumpAndSettle();
        expect(phone.accept, isNull);
        expect(tester.widget<FocusableTextField>(find.byType(FocusableTextField)).controller.text, link);
        expect(storage.getHomeLayout('owner').mdblistShelves, isEmpty);
        await tester.tap(find.text(t.common.cancel));
        await tester.pumpAndSettle();
        return;
      }
      final list = find.widgetWithText(ListTile, 'IMDb picks');
      if (tv) {
        tester.widget<ListTile>(list).focusNode!.requestFocus();
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
      } else {
        await tester.tap(list);
      }
      await tester.pumpAndSettle();
      expect(
        tester.widget<FocusableCheckboxListTile>(find.widgetWithText(FocusableCheckboxListTile, t.common.home)).value,
        isTrue,
      );
      final discoverChoice = find.widgetWithText(FocusableCheckboxListTile, t.discover.title);
      if (tv) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
      } else {
        await tester.tap(discoverChoice);
      }
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.common.save));
      await tester.pumpAndSettle();

      final pin = storage.getHomeLayout('owner').mdblistShelves.single;
      expect((pin.id, pin.home, pin.discover), ('external:42', true, true));
      final home = await loadHomeCatalogRows(null, layout.layout, mdblist: source);
      expect(home.single.items.single.title, 'The Matrix');
      expect(explore.rowHubs.single.hub.title, 'IMDb picks');
      expect(explore.rowHubs.single.hub.items.single.title, 'The Matrix');
      expect((await explore.loadAllForHub(explore.rowHubs.single)).single.title, 'The Matrix');

      Future<void> setPlacement(String disable, {String? enable}) async {
        await tester.tap(list);
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(FocusableCheckboxListTile, disable));
        if (enable != null) {
          await tester.tap(find.widgetWithText(FocusableCheckboxListTile, enable));
        }
        await tester.tap(find.text(t.common.save));
        await tester.pumpAndSettle();
      }

      await setPlacement(t.common.home);
      expect(storage.getHomeLayout('owner').mdblistShelves.single.home, isFalse);
      expect(await loadHomeCatalogRows(null, layout.layout, mdblist: source), isEmpty);
      expect(explore.rowHubs.single.hub.title, 'IMDb picks');

      await setPlacement(t.discover.title, enable: t.common.home);
      expect(storage.getHomeLayout('owner').mdblistShelves.single.discover, isFalse);
      expect((await loadHomeCatalogRows(null, layout.layout, mdblist: source)).single.title, 'IMDb picks');
      expect(explore.rowHubs, isEmpty);

      final kids = KidsProfileService.instance;
      kids.resetForTesting();
      addTearDown(kids.resetForTesting);
      await kids.initialize();
      await kids.setParentPin('4321');
      await kids.setChild('child', parentId: 'owner', maxAge: 7);
      kids.selectProfile('owner');
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<CatalogSourcesProvider>.value(value: catalogs),
            ChangeNotifierProvider<HomeLayoutProvider>.value(value: layout),
          ],
          child: InputModeTracker(
            child: MaterialApp(
              theme: monoTheme(MonoPalette.dark).copyWith(platform: TargetPlatform.android),
              home: const MdblistShelvesScreen(key: ValueKey('kids-list-picker'), childId: 'child'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(t.kids.parentList), findsOneWidget);
      await tester.tap(list);
      await tester.pumpAndSettle();
      expect(kids.mdblistFor('child')?.shelf.id, 'external:42');
      expect(kids.mdblistFor('child')?.shelf.home, isTrue);
      expect(kids.mdblistFor('child')?.shelf.discover, isFalse);
      expect(kids.mdblistFor('child')?.items.single.title, 'The Matrix');
      expect(storage.getHomeLayout('owner').mdblistShelves.single.id, 'external:42');
    });
  }
}

class _Catalogs extends CatalogSourcesProvider {
  _Catalogs(this.source) : super(enablePublicCatalog: false);

  final MdblistCatalogSource source;

  @override
  MdblistCatalogSource get mdblistSource => source;

  @override
  MdblistCatalogSource get activeSource => source;
}

class _PairedRemote extends CompanionRemoteProvider {
  ValueChanged<String>? accept;

  @override
  bool get isHostServerRunning => true;

  @override
  VoidCallback requestMdblistPaste(ValueChanged<String> accept) {
    this.accept = accept;
    return () => this.accept = null;
  }
}
