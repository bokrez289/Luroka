import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/home_layout.dart';
import 'package:luroka/media/mdblist_shelf.dart';
import 'package:luroka/media/media_hub.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/studio_brands.dart';
import 'package:luroka/providers/discover_provider.dart';
import 'package:luroka/providers/home_layout_provider.dart';
import 'package:luroka/screens/settings/home_layout_screen.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/services/storage_service.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:luroka/widgets/focusable_list_tile.dart';
import 'package:luroka/widgets/setting_tile.dart';
import 'package:luroka/widgets/tv_settings_chrome.dart';
import 'package:provider/provider.dart';

import '../../test_helpers/prefs.dart';

class _Discover extends ChangeNotifier implements DiscoverProvider {
  @override
  List<MediaHub> get hubs => const [MediaHub(id: 'latest', title: 'Recently added', type: 'movie', items: [])];
  @override
  List<MediaItem> get onDeck => const [];
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late StorageService storage;
  setUp(() async {
    resetSharedPreferencesForTest();
    await SettingsService.getInstance();
    storage = await StorageService.getInstance();
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  Future<HomeLayoutProvider> mount(WidgetTester tester, {bool tv = false, bool fromSettings = false}) async {
    TvDetectionService.debugSetAppleTVOverride(tv);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    final provider = HomeLayoutProvider(storage: storage, profileId: 'p');
    final discover = _Discover();
    addTearDown(provider.dispose);
    addTearDown(discover.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<HomeLayoutProvider>.value(value: provider),
          ChangeNotifierProvider<DiscoverProvider>.value(value: discover),
        ],
        child: TranslationProvider(
          child: MaterialApp(
            theme: monoTheme(MonoPalette.dark),
            home: fromSettings
                ? const TvSettingsNavigation(subpage: true, child: HomeLayoutScreen(includeSpotlight: false))
                : const HomeLayoutScreen(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return provider;
  }

  for (final fromSettings in [false, true]) {
    testWidgets('TV Personalize Home prioritizes shelves from settings: $fromSettings', (tester) async {
      tester.view.physicalSize = const Size(960, 540);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await mount(tester, tv: true, fromSettings: fromSettings);
      final shelves = find.text(t.homeLayout.rows);
      final preview = find.byKey(const ValueKey('tv-contextual-preview'));
      expect(tester.getTopLeft(shelves).dy, lessThan(tester.getTopLeft(find.text(t.homeLayout.upcomingEpisodes)).dy));
      expect(tester.getTopLeft(preview).dx, greaterThan(tester.getTopLeft(shelves).dx));
      expect(find.text(t.homeLayout.upcomingHint), findsNothing);
      expect(find.text(t.homeLayout.progressDescription), findsNothing);
      expect(find.text(t.homeLayout.spotlightSourceDescription), findsNothing);
      if (!fromSettings) {
        expect(
          find.descendant(of: find.byType(TvSettingsHeader), matching: find.text(t.homeLayout.title)),
          findsOneWidget,
        );
      }
      final row = find.byKey(ValueKey(homeContinueWatchingKey));
      final mdblist = find.text(t.mdblistShelves.title);
      final shelfToggle = tester.widget<ListTile>(find.widgetWithText(ListTile, t.homeLayout.rows)).focusNode!;
      expect(shelfToggle.hasFocus, isTrue);
      expect(row, findsNothing);
      expect(mdblist, findsNothing);
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(row, findsOneWidget);
      expect(tester.getTopLeft(mdblist).dy, greaterThan(tester.getTopLeft(shelves).dy));
      expect(tester.getTopLeft(mdblist).dy, lessThan(tester.getTopLeft(row).dy));
      expect(shelfToggle.hasFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(row, findsNothing);
      expect(mdblist, findsNothing);
      expect(find.text(t.homeLayout.upcomingEpisodes).hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('touch row actions reorder, hide, and restore without leaving the editor', (tester) async {
    final provider = await mount(tester);
    final row = find.byKey(ValueKey(homeContinueWatchingKey));
    await tester.ensureVisible(row);
    await tester.pumpAndSettle();
    await tester.tap(row);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.homeLayout.moveDown));
    await tester.pumpAndSettle();
    expect(provider.layout.order.indexOf(homeContinueWatchingKey), 1);

    await tester.ensureVisible(row);
    await tester.pumpAndSettle();
    await tester.tap(row);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.homeLayout.moveToTop));
    await tester.pumpAndSettle();
    expect(provider.layout.order.first, homeContinueWatchingKey);

    await tester.ensureVisible(row);
    await tester.pumpAndSettle();
    await tester.tap(row);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.homeLayout.hideRow));
    await tester.pumpAndSettle();
    expect(provider.layout.hidden, contains(homeContinueWatchingKey));
    expect(find.text(t.homeLayout.hidden), findsOneWidget);

    await tester.ensureVisible(row);
    await tester.pumpAndSettle();
    await tester.tap(row);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.homeLayout.showRow));
    await tester.pumpAndSettle();
    expect(provider.layout.hidden, isEmpty);
  });

  testWidgets('TV Move to top reveals and focuses a shelf from the end of a long list', (tester) async {
    tester.view.physicalSize = const Size(960, 540);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final shelves = [for (var index = 1; index <= 110; index++) MdblistShelf('$index', 'List $index', home: true)];
    await storage.saveHomeLayout('p', HomeLayout(mdblistShelves: shelves));
    final provider = await mount(tester, tv: true);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    final row = find.widgetWithText(ListTile, 'List 110');
    final oldFocus = tester.widget<ListTile>(row).focusNode!;
    oldFocus.requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    final moved = MediaHub(id: shelves.last.homeRowId, title: shelves.last.name, type: 'mixed', items: []);
    expect(provider.layout.order.first, homeRowKey(moved));
    expect(row.hitTestable(), findsOneWidget);
    expect(tester.widget<ListTile>(row).focusNode!.hasPrimaryFocus, isTrue);
  });

  testWidgets('splitting progress immediately adds a movable Next Up beside the saved resume row', (tester) async {
    final provider = await mount(tester);
    await tester.runAsync(
      () => provider.moveRow(
        buildHomeRows(
          hubs: const [MediaHub(id: 'latest', title: 'Recently added', type: 'movie', items: [])],
          onDeck: const [],
          pins: const [],
          continueWatchingTitle: 'Continue',
          pinnedTitle: 'Pinned',
          includeEmpty: true,
        ),
        homeContinueWatchingKey,
        1,
      ),
    );
    await tester.pumpAndSettle();
    final setting = find.byKey(const ValueKey('home-progress-layout'));
    await tester.ensureVisible(setting);
    await tester.pumpAndSettle();
    await tester.tap(setting);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.homeLayout.progressSeparate));
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      for (var i = 0; i < 100 && !provider.layout.splitContinueWatching; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    });
    await tester.pumpAndSettle();
    expect(provider.layout.splitContinueWatching, isTrue);
    expect(provider.layout.order.indexOf(homeNextUpKey), provider.layout.order.indexOf(homeContinueWatchingKey) + 1);
    final next = find.byKey(ValueKey(homeNextUpKey));
    expect(next, findsOneWidget);
    await tester.ensureVisible(next);
    await tester.pumpAndSettle();
    await tester.tap(next);
    await tester.pumpAndSettle();
    expect(find.text(t.homeLayout.moveUp), findsOneWidget);
  });

  testWidgets('Home customization can hide the featured spotlight', (tester) async {
    await mount(tester);
    expect(SettingsService.instance.read(SettingsService.showHeroSection), isTrue);
    final spotlightSwitch = find.byWidgetPredicate(
      (widget) => widget is SettingSwitchTile && widget.pref == SettingsService.showHeroSection,
    );
    await tester.ensureVisible(spotlightSwitch);
    await tester.pumpAndSettle();
    await tester.tap(spotlightSwitch);
    await tester.pumpAndSettle();
    expect(SettingsService.instance.read(SettingsService.showHeroSection), isFalse);
  });

  testWidgets('upcoming row defaults off and saves the chosen source', (tester) async {
    final provider = await mount(tester);
    final setting = find.byKey(const ValueKey('home-upcoming-episodes'));
    await tester.ensureVisible(setting);
    await tester.tap(setting);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.homeLayout.upcomingWatched).last);
    await tester.pumpAndSettle();
    expect(provider.layout.upcomingEpisodesEnabled, isTrue);
    expect(provider.layout.upcomingEpisodesSource, UpcomingEpisodesSource.previouslyWatched);
    await tester.ensureVisible(setting);
    await tester.tap(setting);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.homeLayout.upcomingWatchedFavorites).last);
    await tester.pumpAndSettle();
    expect(provider.layout.upcomingEpisodesSource, UpcomingEpisodesSource.watchedFavorites);
    await tester.ensureVisible(setting);
    await tester.tap(setting);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.homeLayout.upcomingOff).last);
    await tester.pumpAndSettle();
    expect(provider.layout.upcomingEpisodesEnabled, isFalse);
  });

  testWidgets('Hidden Upcoming shows has its own setting when Upcoming is enabled', (tester) async {
    final provider = await mount(tester, tv: true);
    await provider.setUpcomingHidden('imdb:tt123', title: 'Fire Country');
    await tester.pumpAndSettle();
    final hidden = find.byKey(const ValueKey('home-hidden-upcoming-shows'));
    expect(hidden, findsNothing);
    await provider.setUpcomingEpisodes(enabled: true);
    await tester.pumpAndSettle();
    await tester.ensureVisible(hidden);
    expect(tester.getTopLeft(hidden).dy, lessThan(tester.getTopLeft(find.text(t.homeLayout.manageStudios)).dy));
    await tester.tap(hidden);
    await tester.pumpAndSettle();
    await tester.tap(find.text('${t.seerr.restoreRequest} · Fire Country'));
    await tester.pumpAndSettle();
    expect(provider.layout.hiddenUpcoming, isEmpty);
    expect(provider.layout.upcomingEpisodesEnabled, isTrue);
    await tester.tap(hidden);
    await tester.pumpAndSettle();
    expect(find.text(t.homeLayout.noHiddenUpcoming), findsOneWidget);
  });

  testWidgets('studio preferences hide Netflix for only this profile and allow reordering', (tester) async {
    final provider = await mount(tester);
    await tester.ensureVisible(find.text(t.homeLayout.manageStudios));
    await tester.tap(find.text(t.homeLayout.manageStudios));
    await tester.pumpAndSettle();
    final netflix = find.byKey(const ValueKey('studio-pref-netflix'));
    await tester.ensureVisible(netflix);
    await tester.tap(netflix);
    await tester.pumpAndSettle();
    expect(provider.layout.hiddenStudios, contains('netflix'));
    expect(storage.getHomeLayout('other').hiddenStudios, isEmpty);
    final itv = find.byKey(const ValueKey('studio-reorder-itv'));
    await tester.ensureVisible(itv);
    await tester.pumpAndSettle();
    await tester.tap(itv);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.homeLayout.moveUp));
    await tester.pumpAndSettle();
    expect(provider.layout.studioOrder.indexOf('itv'), lessThan(provider.layout.studioOrder.indexOf('bbc')));
  });

  testWidgets('studios toggle directly, support rapid edits, and show or hide all', (tester) async {
    final provider = await mount(tester);
    await tester.runAsync(() => provider.setStudios(order: ['unknown-studio'], hidden: ['unknown-studio']));
    await tester.ensureVisible(find.text(t.homeLayout.manageStudios));
    await tester.tap(find.text(t.homeLayout.manageStudios));
    await tester.pumpAndSettle();
    final netflix = find.byKey(const ValueKey('studio-pref-netflix'));
    final disney = find.byKey(const ValueKey('studio-pref-disney-plus'));
    await Scrollable.ensureVisible(tester.element(disney), alignment: .45);
    await tester.pumpAndSettle();
    await tester.tap(disney);
    await tester.tap(netflix);
    await tester.pumpAndSettle();
    expect(
      tester.widget<SwitchListTile>(find.descendant(of: netflix, matching: find.byType(SwitchListTile))).value,
      isFalse,
    );
    await tester.runAsync(() async {
      for (var i = 0; i < 100 && !provider.layout.hiddenStudios.contains('netflix'); i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    });
    await tester.pumpAndSettle();
    expect(provider.layout.hiddenStudios, containsAll(['netflix', 'disney-plus', 'unknown-studio']));
    final hideAll = find.byKey(const ValueKey('studio-hide-all'));
    await Scrollable.ensureVisible(tester.element(hideAll), alignment: .45);
    await tester.pumpAndSettle();
    await tester.tap(hideAll);
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      for (
        var i = 0;
        i < 100 && !studioBrands.every((brand) => provider.layout.hiddenStudios.contains(brand.key));
        i++
      ) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    });
    await tester.pumpAndSettle();
    expect(provider.layout.hiddenStudios, containsAll(studioBrands.map((brand) => brand.key)));
    await tester.tap(find.byKey(const ValueKey('studio-show-all')));
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      for (var i = 0; i < 100 && provider.layout.hiddenStudios.length != 1; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    });
    await tester.pumpAndSettle();
    expect(provider.layout.hiddenStudios, {'unknown-studio'});
    expect(storage.getHomeLayout('other').hiddenStudios, isEmpty);
  });

  testWidgets('TV select toggles an individual studio', (tester) async {
    final provider = await mount(tester, tv: true);
    await tester.ensureVisible(find.text(t.homeLayout.manageStudios));
    await tester.tap(find.text(t.homeLayout.manageStudios));
    await tester.pumpAndSettle();
    final netflix = find.byKey(const ValueKey('studio-pref-netflix'));
    await tester.ensureVisible(netflix);
    await tester.pumpAndSettle();
    tester
        .widget<SwitchListTile>(find.descendant(of: netflix, matching: find.byType(SwitchListTile)))
        .focusNode!
        .requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(provider.layout.hiddenStudios, contains('netflix'));
  });

  testWidgets('users can choose separate rows and independently hide Next Up', (tester) async {
    final provider = await mount(tester);
    final selector = find.byKey(const ValueKey('home-progress-layout'));
    await tester.ensureVisible(selector);
    await tester.pumpAndSettle();
    await tester.tap(selector);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.homeLayout.progressSeparate));
    await tester.pumpAndSettle();
    expect(provider.layout.splitContinueWatching, isTrue);
    final next = find.byKey(ValueKey(homeNextUpKey));
    await tester.ensureVisible(next);
    await tester.pumpAndSettle();
    await tester.tap(next);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.homeLayout.hideRow));
    await tester.pumpAndSettle();
    expect(provider.layout.hidden, contains(homeNextUpKey));
    expect(provider.layout.hidden, isNot(contains(homeContinueWatchingKey)));
  });

  for (final tv in [false, true]) {
    testWidgets('${tv ? 'TV' : 'touch'} Spotlight source changes the profile preference', (tester) async {
      final provider = await mount(tester, tv: tv);
      final selector = find.byKey(const ValueKey('home-spotlight-source'));
      await tester.ensureVisible(selector);
      await tester.pumpAndSettle();
      if (tv) {
        tester
            .widget<ListTile>(find.descendant(of: selector, matching: find.byType(ListTile)))
            .focusNode!
            .requestFocus();
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
      } else {
        await tester.tap(selector);
      }
      await tester.pumpAndSettle();
      if (tv) {
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
      } else {
        await tester.tap(find.text(t.homeLayout.spotlightForYou));
      }
      await tester.pumpAndSettle();
      expect(provider.layout.spotlightSource, HomeSpotlightSource.forYou);
      expect(storage.getHomeLayout('p').spotlightSource, HomeSpotlightSource.forYou);
    });
  }

  testWidgets('TV Select opens row actions and D-pad activates visibility', (tester) async {
    final provider = await mount(tester, tv: true);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    final row = find.byKey(ValueKey(homeContinueWatchingKey));
    final tile = tester.widget<ListTile>(find.descendant(of: row, matching: find.byType(ListTile)));
    tile.focusNode!.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text(t.homeLayout.hideRow), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(provider.layout.hidden, contains(homeContinueWatchingKey));
    expect(find.byType(FocusableListTile), findsWidgets);
  });

  testWidgets('TV remote can choose the separate Home rows', (tester) async {
    final provider = await mount(tester, tv: true);
    final selector = find.byKey(const ValueKey('home-progress-layout'));
    final tile = tester.widget<ListTile>(find.descendant(of: selector, matching: find.byType(ListTile)));
    tile.focusNode!.requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(provider.layout.splitContinueWatching, isTrue);
    final toggle = find.widgetWithText(ListTile, t.homeLayout.rows);
    tester.widget<ListTile>(toggle).focusNode!.requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey(homeNextUpKey)), findsOneWidget);
  });
}
