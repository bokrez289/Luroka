import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/home_layout.dart';
import 'package:luroka/media/mdblist_shelf.dart';
import 'package:luroka/media/media_hub.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/widgets/optimized_media_image.dart';
import 'package:luroka/widgets/live_home_preview.dart';
import 'package:luroka/widgets/hub_section.dart';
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
import '../../test_helpers/cinema_preview.dart';

class _Discover extends ChangeNotifier implements DiscoverProvider {
  @override
  List<MediaHub> get hubs => const [MediaHub(id: 'latest', title: 'Recently added', type: 'movie', items: [])];
  @override
  List<MediaItem> get onDeck => const [
    MediaItem.plex(
      id: 'e1',
      kind: MediaKind.episode,
      title: 'Episode',
      grandparentTitle: 'Series',
      grandparentThumbPath: 'series',
      thumbPath: 'episode',
      viewOffsetMs: 20000,
      durationMs: 120000,
    ),
  ];
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late StorageService storage;
  setUp(() async {
    resetSharedPreferencesForTest();
    await SettingsService.getInstance();
    storage = await StorageService.getInstance();
    if (LocaleSettings.currentLocale != AppLocale.en) LocaleSettings.setLocaleSync(AppLocale.en);
  });

  Future<HomeLayoutProvider> mount(
    WidgetTester tester, {
    bool tv = false,
    bool fromSettings = false,
    bool desktop = false,
  }) async {
    TvDetectionService.debugSetAppleTVOverride(tv || desktop);
    PlatformDetector.debugSetIsDesktopOSOverride(desktop);
    addTearDown(() => PlatformDetector.debugSetIsDesktopOSOverride(null));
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
                ? const TvSettingsNavigation(subpage: true, child: HomeLayoutScreen())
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
      final preview = find.byType(LiveHomePreview);
      expect(tester.getTopLeft(shelves).dy, lessThan(tester.getTopLeft(find.text(t.homeLayout.upcomingEpisodes)).dy));
      expect(tester.getTopLeft(preview).dx, greaterThan(tester.getTopLeft(shelves).dx));
      expect(find.text(t.homeLayout.upcomingHint), findsNothing);
      expect(find.text(t.homeLayout.progressDescription), findsNothing);
      expect(find.text(t.homeLayout.spotlightSourceDescription), findsNothing);
      expect(find.text(t.homeLayout.title), findsOneWidget);
      final row = find.byKey(ValueKey(homeContinueWatchingKey));
      final first = tester.widget<ListTile>(find.descendant(of: row, matching: find.byType(ListTile))).focusNode!;
      expect(first.hasPrimaryFocus, isTrue);
      expect(row.hitTestable(), findsOneWidget);
      expect(find.byIcon(Icons.drag_indicator), findsNothing);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(tester.widget<LiveHomePreview>(preview).focusRowKey, isNot(homeContinueWatchingKey));
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(tester.widget<LiveHomePreview>(preview).focusRowKey, homeContinueWatchingKey);
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(find.text(t.homeLayout.cardStyle), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(first.hasPrimaryFocus, isTrue);
      expect(tester.takeException(), isNull);
    });
  }

  Future<void> tap(WidgetTester tester, Finder target) async {
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  testWidgets('Desktop inspector edits the real preview, supports undo and adapts to a smaller window', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final provider = await mount(tester, desktop: true);
    final first = find.byKey(ValueKey(homeContinueWatchingKey));
    final style = find.text(t.homeLayout.posterCards);
    final preview = find.byType(LiveHomePreview);
    expect(tester.getTopLeft(style).dx, greaterThan(tester.getTopRight(first).dx));
    expect(tester.getTopLeft(preview).dx, greaterThan(tester.getTopRight(style).dx));
    await tap(tester, style);
    expect(tester.widget<HubSection>(find.byType(HubSection).first).forceWideCards, isFalse);
    expect(provider.layout.options[homeContinueWatchingKey]?.style, HomeCardStyle.posters);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyZ);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();
    expect(provider.layout.options, isEmpty);
    await tap(tester, find.text('32'));
    expect(provider.layout.options[homeContinueWatchingKey]?.limit, 32);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(find.byType(TextField)).focusNode!.hasFocus, isTrue);
    tester.view.physicalSize = const Size(930, 620);
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('row-preview-$homeContinueWatchingKey')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('TV move previews order without saving until OK and Back cancels', (tester) async {
    final provider = await mount(tester, tv: true);
    Future<void> key(LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
    }

    final first = find.byKey(ValueKey(homeContinueWatchingKey));
    final pins = find.widgetWithText(ListTile, t.homeLayout.pinnedCollections);
    for (final confirm in [false, true]) {
      await key(LogicalKeyboardKey.arrowRight);
      await key(LogicalKeyboardKey.arrowDown);
      expect(tester.getTopLeft(first).dy, greaterThan(tester.getTopLeft(pins).dy));
      expect(provider.layout.order, isEmpty);
      await key(confirm ? LogicalKeyboardKey.select : LogicalKeyboardKey.escape);
      if (!confirm) expect(tester.getTopLeft(first).dy, lessThan(tester.getTopLeft(pins).dy));
    }
    expect(storage.getHomeLayout('p').order[1], homeContinueWatchingKey);
    await tap(tester, find.byIcon(Icons.undo));
    expect(provider.layout.order, isEmpty);
  });

  testWidgets('TV fullscreen preview can scroll and return to the editor without changing Home', (tester) async {
    tester.view.physicalSize = const Size(960, 540);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final provider = await mount(tester, tv: true);
    final before = provider.layout;
    final items = tester.element(find.byType(HomeLayoutScreen)).read<DiscoverProvider>().onDeck;
    provider.previewExtras.value = (
      [for (var i = 0; i < 5; i++) MediaHub(id: 'shelf$i', title: 'Shelf $i', type: 'show', items: items)],
      const [],
    );
    await tap(tester, find.text(t.common.fullscreen));
    final dashboard = find.descendant(of: find.byType(Dialog), matching: find.byType(CustomScrollView));
    final controller = tester.widget<CustomScrollView>(dashboard.first).controller!;
    expect(controller.position.maxScrollExtent, greaterThan(0));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(controller.offset, greaterThan(0));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
    expect(provider.layout, same(before));
  });

  testWidgets('phone row preview changes artwork immediately, persists to its owner and supports undo', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await SettingsService.instance.write(SettingsService.hideSpoilers, false);
    final provider = await mount(tester);
    await tap(tester, find.byKey(ValueKey(homeContinueWatchingKey)));
    final preview = find.byKey(ValueKey('row-preview-$homeContinueWatchingKey'));
    String? artwork() => tester
        .widget<OptimizedMediaImage>(find.descendant(of: preview, matching: find.byType(OptimizedMediaImage)).first)
        .imagePath;
    await tap(tester, find.text(t.homeLayout.landscapeCards));
    expect(artwork(), 'episode');
    await tap(tester, find.text(t.homeLayout.posterCards));
    expect(artwork(), 'series');
    expect(storage.getHomeLayout('p').options[homeContinueWatchingKey]?.style, HomeCardStyle.posters);
    expect(storage.getHomeLayout('other').options, isEmpty);
    Navigator.of(tester.element(preview)).pop();
    await tester.pumpAndSettle();
    await tap(tester, find.byIcon(Icons.undo));
    expect(provider.layout.options[homeContinueWatchingKey]?.style, HomeCardStyle.landscape);
    await tap(tester, find.byIcon(Icons.preview_outlined));
    expect(find.byKey(const ValueKey('live-home-row-continue_watching')), findsOneWidget);
    await provider.setHidden(homeContinueWatchingKey, true);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('live-home-row-continue_watching')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tablet drag reorders visible rows without revealing hidden shelves', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1180, 820));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final provider = await mount(tester);
    final pins = homeRowKey(const MediaHub(id: homePinnedCollectionsId, title: '', type: 'collection', items: []));
    await provider.setHidden(pins, true);
    await tester.pumpAndSettle();
    final first = find.byKey(ValueKey(homeContinueWatchingKey));
    final handle = find.descendant(of: first, matching: find.byIcon(Icons.drag_indicator));
    final start = tester.getCenter(handle);
    final drag = await tester.startGesture(start);
    await tester.pump();
    await drag.moveBy(const Offset(0, 24));
    await tester.pump(const Duration(milliseconds: 100));
    await drag.moveBy(const Offset(0, 82));
    await tester.pump(const Duration(milliseconds: 400));
    await drag.up();
    await tester.pumpAndSettle();
    expect(provider.layout.order.indexOf(homeContinueWatchingKey), greaterThan(0));
    expect(provider.layout.hidden, contains(pins));
    expect(
      tester.getTopLeft(find.byKey(ValueKey('row-preview-$homeContinueWatchingKey'))).dx,
      greaterThan(tester.getTopRight(first).dx),
    );
    await tester.enterText(find.byType(TextField), 'Recently');
    await tester.pumpAndSettle();
    expect(first, findsNothing);
    expect(find.text('Recently added'), findsOneWidget);
  });

  testWidgets('touch row actions reorder, hide, and restore without leaving the editor', (tester) async {
    final provider = await mount(tester);
    final row = find.byKey(ValueKey(homeContinueWatchingKey));
    final menu = find.descendant(of: row, matching: find.byIcon(Icons.more_horiz));
    await tester.ensureVisible(row);
    await tester.pumpAndSettle();
    await tester.tap(menu);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.homeLayout.moveDown).last);
    await tester.pumpAndSettle();
    expect(provider.layout.order.indexOf(homeContinueWatchingKey), 1);

    await tester.ensureVisible(row);
    await tester.pumpAndSettle();
    await tester.tap(menu);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.homeLayout.moveToTop).last);
    await tester.pumpAndSettle();
    expect(provider.layout.order.first, homeContinueWatchingKey);

    await tester.ensureVisible(row);
    await tester.pumpAndSettle();
    await tester.tap(menu);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.homeLayout.hideRow));
    await tester.pumpAndSettle();
    expect(provider.layout.hidden, contains(homeContinueWatchingKey));
    await tap(tester, find.textContaining('${t.homeLayout.hidden} ('));
    await tap(tester, find.descendant(of: row, matching: find.byIcon(Icons.add_circle_outline)));
    expect(provider.layout.hidden, isEmpty);
  });

  testWidgets('TV Move to top reveals and focuses a shelf from the end of a long list', (tester) async {
    await cinemaFonts(tester);
    tester.view.physicalSize = const Size(960, 540);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final shelves = [for (var index = 1; index <= 110; index++) MdblistShelf('$index', 'List $index', home: true)];
    await storage.saveHomeLayout('p', HomeLayout(mdblistShelves: shelves));
    final provider = await mount(tester, tv: true);
    final row = find.widgetWithText(ListTile, 'List 110');
    final oldFocus = tester.widget<ListTile>(row).focusNode!;
    oldFocus.requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.byTooltip(t.homeLayout.moveToTop).hitTestable(), findsOneWidget);
    await captureCinema(tester, 'editor');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    if (find.text(t.homeLayout.moveUp).evaluate().isNotEmpty) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
    }
    expect(find.text(t.homeLayout.moveToTop), findsOneWidget);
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
    await tap(tester, find.byKey(ValueKey(homeContinueWatchingKey)));
    await tap(tester, find.text(t.homeLayout.progressSeparate));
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
    await tester.tap(find.descendant(of: next, matching: find.byIcon(Icons.more_horiz)));
    await tester.pumpAndSettle();
    expect(find.text(t.homeLayout.moveUp).hitTestable(), findsOneWidget);
  });

  testWidgets('phone exposes progress choices before opening a row or Add row', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final provider = await mount(tester);
    await tap(tester, find.byKey(const PageStorageKey('home-progress-layout')));
    expect(find.text(t.homeLayout.progressHelp), findsOneWidget);
    await tap(tester, find.text(t.homeLayout.progressSeparate));
    expect(provider.layout.splitContinueWatching, isTrue);
    expect(find.byKey(ValueKey(homeNextUpKey)), findsOneWidget);
  });

  testWidgets('phone Spotlight descriptions wrap in full at narrow widths', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 740));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await mount(tester);
    await tap(tester, find.text(t.lurokaWorkspace.spotlight));
    for (final description in [t.dashboard.showFeaturedDescription, t.lurokaWorkspace.rotateDescription]) {
      final text = find.text(description);
      await tester.ensureVisible(text);
      await tester.pumpAndSettle();
      expect(tester.renderObject<RenderParagraph>(text).didExceedMaxLines, isFalse);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('Home customization can hide the featured spotlight', (tester) async {
    await mount(tester);
    await tap(tester, find.text(t.lurokaWorkspace.spotlight));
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
    expect(find.byIcon(Icons.auto_awesome_outlined), findsNothing);
    expect(find.byKey(const ValueKey('home-upcoming-enable')), findsOneWidget);
    await tap(tester, find.text(t.homeLayout.upcomingEpisodes));
    await tester.tap(find.text(t.homeLayout.upcomingWatched).last);
    await tester.pumpAndSettle();
    await tap(tester, find.text(t.homeLayout.upcomingEpisodes));
    final setting = find.byKey(const ValueKey('home-upcoming-episodes'));
    expect(provider.layout.upcomingEpisodesEnabled, isTrue);
    expect(provider.layout.upcomingEpisodesSource, UpcomingEpisodesSource.previouslyWatched);
    expect(find.text(t.homeLayout.episodeThumbnails), findsNothing);
    expect(find.descendant(of: setting, matching: find.byIcon(Icons.radio_button_unchecked)), findsNWidgets(3));
    await tap(tester, find.text(t.homeLayout.upcomingWatchedFavorites).last);
    expect(provider.layout.upcomingEpisodesSource, UpcomingEpisodesSource.watchedFavorites);
    await tap(tester, find.text(t.homeLayout.upcomingOff).last);
    expect(provider.layout.upcomingEpisodesEnabled, isFalse);
    expect(find.byKey(const ValueKey('home-upcoming-enable')), findsOneWidget);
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
    expect(
      tester.getTopLeft(hidden).dy,
      greaterThan(tester.getTopLeft(find.byKey(const ValueKey('home-upcoming-episodes'))).dy),
    );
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
    await tap(tester, find.widgetWithText(TextButton, t.navigation.libraries));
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
    await tap(tester, find.text(t.navigation.libraries));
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
    await tap(tester, find.widgetWithText(TextButton, t.navigation.libraries));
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
    await tap(tester, find.text(t.homeLayout.progressSeparate));
    await tester.pumpAndSettle();
    expect(provider.layout.splitContinueWatching, isTrue);
    final next = find.byKey(ValueKey(homeNextUpKey));
    await tester.ensureVisible(next);
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: next, matching: find.byIcon(Icons.more_horiz)));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.homeLayout.hideRow));
    await tester.pumpAndSettle();
    expect(provider.layout.hidden, contains(homeNextUpKey));
    expect(provider.layout.hidden, isNot(contains(homeContinueWatchingKey)));
  });

  for (final tv in [false, true]) {
    testWidgets('${tv ? 'TV' : 'touch'} Spotlight source changes the profile preference', (tester) async {
      final provider = await mount(tester, tv: tv);
      await tap(tester, find.text(t.lurokaWorkspace.spotlight));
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
    final row = find.byKey(ValueKey(homeContinueWatchingKey));
    final tile = tester.widget<ListTile>(find.descendant(of: row, matching: find.byType(ListTile)));
    tile.focusNode!.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text(t.homeLayout.showRow), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(provider.layout.hidden, contains(homeContinueWatchingKey));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(FocusableListTile), findsWidgets);
    expect(tester.widget<TextButton>(find.widgetWithText(TextButton, t.homeLayout.addRow)).focusNode!.hasFocus, isTrue);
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
    expect(find.byKey(ValueKey(homeNextUpKey)), findsOneWidget);
  });
}
