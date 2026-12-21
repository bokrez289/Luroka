import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/focus/input_mode_tracker.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_library.dart';
import 'package:luroka/media/media_rating.dart';
import 'package:luroka/media/studio_sort.dart';
import 'package:luroka/screens/anime_favorites_settings_screen.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/services/storage_service.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:luroka/widgets/cycling_media_backdrop.dart';
import 'package:luroka/widgets/favorites_catalog_view.dart';
import 'package:luroka/widgets/focusable_media_card.dart';
import 'package:luroka/widgets/media_rating_badge.dart';
import 'package:luroka/widgets/poster_loading_placeholder.dart';
import 'package:luroka/widgets/touch_spotlight.dart';
import 'package:luroka/widgets/tv_edge_menu.dart';

import '../test_helpers/prefs.dart';
import '../test_helpers/cinema_preview.dart';

void main() {
  setUp(() async {
    resetSharedPreferencesForTest();
    await SettingsService.getInstance();
    await StorageService.getInstance();
    LocaleSettings.setLocaleSync(AppLocale.en);
    TvDetectionService.debugSetAppleTVOverride(true);
  });
  tearDown(() => TvDetectionService.debugSetAppleTVOverride(null));

  final items = List.generate(
    30,
    (index) => MediaItem.plex(
      id: '$index',
      kind: index.isEven ? MediaKind.movie : MediaKind.show,
      title: 'Title ${index.toString().padLeft(2, '0')}',
      summary: 'A synopsis that helps choose what to watch.',
      year: 2000 + index,
      durationMs: 7200000,
      ratings: const [MediaRatingSource(source: 'imdb', value: 8.3)],
    ),
  );

  Future<GlobalKey<FavoritesCatalogViewState>> mount(
    WidgetTester tester, {
    Size size = const Size(960, 540),
    double textScale = 1,
    ValueNotifier<List<MediaItem>>? data,
    VoidCallback? onNavigation,
    FocusNode? utility,
    List<MediaLibrary> libraries = const [],
    bool? tv,
    bool reducedMotion = false,
  }) async {
    TvDetectionService.debugSetAppleTVOverride(tv ?? size.width >= 700);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final key = GlobalKey<FavoritesCatalogViewState>();
    final source = data ?? ValueNotifier(items);
    if (data == null) addTearDown(source.dispose);
    await tester.pumpWidget(
      InputModeTracker(
        child: MaterialApp(
          theme: monoTheme(MonoPalette.dark),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale), disableAnimations: reducedMotion),
            child: child!,
          ),
          home: TvEdgeMenuRegion(
            child: Scaffold(
              body: ValueListenableBuilder<List<MediaItem>>(
                valueListenable: source,
                builder: (context, value, _) => FavoritesCatalogView(
                  key: key,
                  items: value,
                  libraries: libraries,
                  loading: false,
                  errorMessage: null,
                  resolveClient: (_) => null,
                  onOpen: (_) async {},
                  onRefresh: () {},
                  onNavigation: onNavigation ?? () {},
                  utilities: utility == null
                      ? null
                      : Focus(
                          focusNode: utility,
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [Icon(Icons.search), SizedBox(width: 14), Icon(Icons.account_circle, size: 28)],
                          ),
                        ),
                  onUtilities: utility?.requestFocus,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return key;
  }

  List<MediaItem> cards(WidgetTester tester) => tester
      .widgetList<FocusableMediaCard>(find.byType(FocusableMediaCard))
      .map((card) => card.item as MediaItem)
      .toList();

  testWidgets('touch Favorites keeps the tablet selection beside the posters and scrolls the phone hero away', (
    tester,
  ) async {
    await cinemaFonts(tester);
    await mount(tester, tv: false, size: const Size(1024, 768));
    final hero = find.byKey(const ValueKey('favorites_hero'));
    final posters = find.byType(FocusableMediaCard);
    expect(tester.getRect(hero).right, lessThanOrEqualTo(tester.getRect(posters.first).left));
    final selected = tester.widget<TouchSpotlight>(find.byType(TouchSpotlight)).item.id == '1' ? 0 : 1;
    await tester.tap(posters.at(selected));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 12));
    await tester.pumpAndSettle();
    expect(find.descendant(of: hero, matching: find.text('Title 0$selected')), findsOneWidget);
    await captureCinema(tester, 'favorites-tablet');
    tester.view.physicalSize = const Size(390, 844);
    await tester.pumpAndSettle();
    await captureCinema(tester, 'favorites-phone');
    expect(tester.getRect(hero).bottom, lessThan(tester.getRect(posters.first).top));
    await tester.drag(posters.first, const Offset(0, -360));
    await tester.pumpAndSettle();
    expect(hero.hitTestable(), findsNothing);
  });

  testWidgets('tablet preview can be hidden for a full-width Favourites grid', (tester) async {
    await mount(tester, tv: false, size: const Size(1024, 768));
    final posters = find.byType(FocusableMediaCard);
    final left = tester.getRect(posters.first).left;
    await tester.tap(find.byTooltip(t.titlePage.more).first);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('favorites-preview-toggle')));
    await tester.pumpAndSettle();
    expect(SettingsService.instance.read(SettingsService.favoritesPreview), isFalse);
    expect(find.byType(TouchSpotlight), findsNothing);
    expect(tester.getRect(posters.first).left, lessThan(left));
  });

  testWidgets('phone spotlight swipes, rotates within the filter and changes on return', (tester) async {
    final key = await mount(tester, size: const Size(360, 780));
    await tester.tap(find.text(t.studios.shows));
    await tester.pumpAndSettle();
    final hero = find.byType(TouchSpotlight);
    String featured() => tester.widget<TouchSpotlight>(hero).item.id;
    final initial = int.parse(featured());
    expect(initial.isOdd, isTrue);
    await tester.drag(hero, const Offset(-160, 0));
    await tester.pumpAndSettle();
    expect(featured(), '${(initial + 2) % 30}');
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
    expect(featured(), '${(initial + 4) % 30}');
    key.currentState!.setActive(false);
    await tester.pump();
    await tester.pump(const Duration(seconds: 12));
    expect(featured(), '${(initial + 4) % 30}');
    key.currentState!.setActive(true);
    await tester.pumpAndSettle();
    expect(featured(), '${(initial + 6) % 30}');
    expect(cards(tester).first.id, '1');
    await tester.drag(find.byType(FocusableMediaCard).first, const Offset(0, -340));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 12));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(FocusableMediaCard).at(6), const Offset(0, 400));
    await tester.pumpAndSettle();
    expect(featured(), '${(initial + 6) % 30}');
  });

  for (final reduced in [false, true]) {
    testWidgets('clipped phone titles take turns at rest, reduced motion: $reduced', (tester) async {
      final data = ValueNotifier([
        for (final item in items) item.copyWith(title: 'Long title ${item.id.padLeft(2, '0')}'),
      ]);
      addTearDown(data.dispose);
      await mount(tester, size: const Size(390, 844), data: data, reducedMotion: reduced);
      final moving = find.byKey(const ValueKey('touch-poster-title-scroll'));
      final initial = tester.widget<TouchSpotlight>(find.byType(TouchSpotlight)).item.id;
      expect(moving, findsNothing);
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(milliseconds: 200));
      if (reduced) {
        await tester.pump(const Duration(seconds: 12));
        expect(moving, findsNothing);
        expect(tester.widget<TouchSpotlight>(find.byType(TouchSpotlight)).item.id, initial);
        return;
      }
      expect(moving, findsOneWidget);
      final first = tester.getTopLeft(moving);
      await tester.pump(const Duration(seconds: 4));
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(milliseconds: 200));
      expect(moving, findsOneWidget);
      expect(tester.getTopLeft(moving).dx, greaterThan(first.dx));
      final drag = await tester.startGesture(tester.getCenter(find.byType(FocusableMediaCard).first));
      await drag.moveBy(const Offset(0, -90));
      await tester.pump();
      expect(moving, findsNothing);
      await drag.up();
    });
  }

  testWidgets('poster details preference applies to mobile grid but not list', (tester) async {
    await SettingsService.instance.write(SettingsService.posterDetails, false);
    await mount(tester, size: const Size(390, 844));
    expect(tester.widgetList<FocusableMediaCard>(find.byType(FocusableMediaCard)).first.fullBleedImage, isTrue);
    await tester.tap(find.byTooltip(t.settings.listView));
    await tester.pumpAndSettle();
    expect(tester.widgetList<FocusableMediaCard>(find.byType(FocusableMediaCard)).first.fullBleedImage, isFalse);
  });

  testWidgets('phone list fits long titles, synopses, and library labels at larger text sizes', (tester) async {
    await SettingsService.instance.write(SettingsService.favoritesPosterSize, 5);
    final title = items.first.copyWith(
      title: 'A very long title that wraps across two lines on a phone',
      summary: List.filled(12, 'A synopsis that helps choose what to watch.').join(' '),
      libraryTitle: 'Movies',
    );
    final data = ValueNotifier([title]);
    addTearDown(data.dispose);
    await mount(tester, size: const Size(360, 800), textScale: 1.4, data: data);

    await tester.tap(find.byTooltip(t.settings.listView));
    await tester.pumpAndSettle();

    final card = find.byType(FocusableMediaCard);
    final library = find.descendant(of: card, matching: find.text('Movies'));
    expect(library, findsOneWidget);
    expect(tester.getBottomLeft(library).dy, lessThan(tester.getBottomLeft(card).dy));
    expect(tester.takeException(), isNull);
  });

  Future<void> option(WidgetTester tester, String label) async {
    await tester.tap(find.byKey(const ValueKey('favorites_options')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
  }

  testWidgets('watched filter is saved per profile and restored when returning', (tester) async {
    final storage = await StorageService.getInstance();
    await storage.setActiveProfileId('first');
    final key = await mount(tester);
    final filter = find.byKey(const ValueKey('favorites_options'));
    expect(tester.widget<IconButton>(filter).isSelected, isFalse);
    await option(tester, t.downloads.unwatchedOnly);
    await tester.pumpAndSettle();
    expect(storage.getFavoritesHideWatched('first'), isTrue);

    await storage.setActiveProfileId('second');
    key.currentState!.setActive(true);
    await tester.pumpAndSettle();
    expect(tester.widget<IconButton>(filter).isSelected, isFalse);
    await storage.setActiveProfileId('first');
    key.currentState!.setActive(true);
    await tester.pumpAndSettle();
    expect(tester.widget<IconButton>(filter).isSelected, isTrue);

    await tester.pumpWidget(const SizedBox.shrink());
    await mount(tester);
    expect(tester.widget<IconButton>(filter).isSelected, isTrue);
  });

  testWidgets('hide watched titles filters movies and keeps unknown and in-progress items', (tester) async {
    final data = ValueNotifier<List<MediaItem>>([
      MediaItem.plex(id: 'done', kind: MediaKind.show, title: 'Done', leafCount: 5, viewedLeafCount: 5),
      MediaItem.plex(id: 'new', kind: MediaKind.show, title: 'New', leafCount: 6, viewedLeafCount: 5),
      MediaItem.plex(id: 'unknown', kind: MediaKind.show, title: 'Unknown'),
      MediaItem.plex(id: 'movie', kind: MediaKind.movie, title: 'Movie', viewCount: 1),
      MediaItem.plex(id: 'unwatched', kind: MediaKind.movie, title: 'Unwatched'),
      MediaItem.plex(
        id: 'rewatching',
        kind: MediaKind.movie,
        title: 'Rewatching',
        viewCount: 1,
        viewOffsetMs: 60000,
        durationMs: 600000,
      ),
    ]);
    addTearDown(data.dispose);
    await mount(tester, data: data);
    await option(tester, t.downloads.unwatchedOnly);
    await tester.pumpAndSettle();
    expect(cards(tester).map((item) => item.id), isNot(contains('done')));
    expect(cards(tester).map((item) => item.id), isNot(contains('movie')));
    expect(cards(tester).map((item) => item.id), containsAll(['new', 'unknown', 'unwatched', 'rewatching']));
    await option(tester, t.downloads.unwatchedOnly);
    await tester.pumpAndSettle();
    expect(cards(tester).map((item) => item.id), contains('done'));
  });

  testWidgets('anime filter appears only while favorites contain anime', (tester) async {
    final data = ValueNotifier<List<MediaItem>>([items.first]);
    addTearDown(data.dispose);
    await mount(tester, data: data);
    expect(find.text(t.animeFavorites.filter), findsNothing);
    data.value = [
      items.first,
      MediaItem.plex(id: 'anime', kind: MediaKind.show, title: 'Anime show', labels: ['Anime']),
    ];
    await tester.pumpAndSettle();
    expect(find.text(t.animeFavorites.filter), findsOneWidget);
    await tester.tap(find.text(t.animeFavorites.filter));
    await tester.pumpAndSettle();
    expect(cards(tester).single.title, 'Anime show');
    data.value = [items.first];
    await tester.pumpAndSettle();
    expect(find.text(t.animeFavorites.filter), findsNothing);
    expect(cards(tester).single.id, items.first.id);
  });

  testWidgets('TV Up from first poster reaches filters then top navigation', (tester) async {
    var navigation = 0;
    final key = await mount(tester, onNavigation: () => navigation++);
    key.currentState!.focusContent();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_filter_0');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(navigation, 1);
  });

  testWidgets('Favorites opens the sidebar at both left edges without changing the selection', (tester) async {
    final utility = FocusNode();
    addTearDown(utility.dispose);
    final key = await mount(tester, utility: utility);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    var opens = 0;
    bool open(BuildContext context, String? current) {
      opens++;
      unawaited(
        showDialog<void>(
          context: context,
          builder: (dialog) => TvEdgeMenu(
            current: 'favorites',
            libraryLabel: 'Libraries',
            entries: const [(id: 'libraries', label: 'All libraries', icon: Icons.folder)],
            libraryEntries: const [(id: 'library:movies', label: 'Movies', icon: Icons.movie)],
            onChoose: (_) => fail('Unexpected navigation'),
            onClose: () => Navigator.pop(dialog),
          ),
        ),
      );
      return true;
    }

    TvEdgeMenuHost.attach(navigator, open);
    addTearDown(() => TvEdgeMenuHost.detach(navigator, open));
    key.currentState!.focusContent();
    await tester.pumpAndSettle();
    expect(tester.getCenter(find.text(t.common.home)).dy, closeTo(32, 1));
    for (final direction in [
      LogicalKeyboardKey.arrowLeft,
      LogicalKeyboardKey.arrowLeft,
      LogicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.arrowLeft,
      LogicalKeyboardKey.arrowRight,
    ]) {
      await tester.sendKeyEvent(direction);
      await tester.pumpAndSettle();
    }
    expect(opens, 2);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_3');
    for (var i = 0; i < 2; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
    }
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_4');
    await tester.pump(const Duration(milliseconds: 520));
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_4');
    expect(opens, 2);
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_3');
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'tv_edge_library:movies');
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(opens, 3);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_3');
  });

  testWidgets('TV cinema Favorites uses one header, taller posters and two-step Back', (tester) async {
    await cinemaFonts(tester);
    await SettingsService.instance.write(SettingsService.posterDetails, true);
    final utility = FocusNode();
    addTearDown(utility.dispose);
    var homes = 0;
    final key = await mount(tester, utility: utility, onNavigation: () => homes++);
    key.currentState!.focusContent();
    await tester.pumpAndSettle();
    Future<void> press(LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
    }

    final posters = find.byType(FocusableMediaCard);
    expect(tester.getSize(posters.first).height, greaterThan(205));
    expect(tester.getBottomLeft(posters.at(5)).dy, lessThan(540));
    expect(find.descendant(of: posters, matching: find.byIcon(Icons.favorite_rounded)), findsNothing);
    expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);
    expect(tester.getCenter(find.text(t.common.home)).dy, closeTo(tester.getCenter(find.byIcon(Icons.search)).dy, 2));
    await press(LogicalKeyboardKey.arrowDown);
    await press(LogicalKeyboardKey.arrowRight);
    await captureCinema(tester, 'favorites');
    await press(LogicalKeyboardKey.escape);
    expect(homes, 0);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_filter_0');
    await press(LogicalKeyboardKey.arrowDown);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_1');
    key.currentState!.handleCinemaBack();
    await tester.pumpAndSettle();
    expect(find.byTooltip('${t.common.search} · ${t.libraries.filterCategories.favorites}'), findsNothing);
    for (var i = 0; i < 6; i++) {
      await press(LogicalKeyboardKey.arrowRight);
    }
    expect(utility.hasFocus, isTrue);
    key.currentState!.focusBeforeUtilities();
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_anime_settings');
    await press(LogicalKeyboardKey.escape);
    expect(homes, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Favorites preview never samples hidden episode art or displays its title and synopsis', (tester) async {
    await SettingsService.instance.write(SettingsService.hideSpoilers, true);
    final utility = FocusNode();
    addTearDown(utility.dispose);
    final data = ValueNotifier<List<MediaItem>>(const [
      MediaItem.plex(
        id: 'episode',
        kind: MediaKind.episode,
        grandparentTitle: 'The series',
        grandparentArtPath: 'series-art',
        artPath: 'episode-art',
        thumbPath: 'episode-thumbnail',
        title: 'The twist',
        summary: 'The surprise ending.',
      ),
    ]);
    addTearDown(data.dispose);
    await mount(tester, utility: utility, data: data, textScale: 1.5);
    Finder inPreview(Finder child) =>
        find.descendant(of: find.byKey(const ValueKey('favorites_hero')), matching: child);
    final art = tester.widget<CyclingMediaBackdrop>(inPreview(find.byType(CyclingMediaBackdrop)));
    expect(art.imagePaths, ['series-art']);
    expect(art.fallbackImagePaths, isEmpty);
    expect(art.onArtworkSample, isNull);
    expect(inPreview(find.text('The series')), findsOneWidget);
    expect(inPreview(find.text('The twist')), findsNothing);
    expect(inPreview(find.text('The surprise ending.')), findsNothing);
  });

  testWidgets('enlarged TV header enters the highlighted Favorites filter and reaches Home', (tester) async {
    final utility = FocusNode();
    addTearDown(utility.dispose);
    var homes = 0;
    final key = await mount(
      tester,
      size: const Size(800, 450),
      textScale: 1.5,
      utility: utility,
      onNavigation: () => homes++,
    );
    key.currentState!.focusContent();
    await tester.pumpAndSettle();
    for (final direction in [
      LogicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.arrowDown,
    ]) {
      await tester.sendKeyEvent(direction);
      await tester.pumpAndSettle();
    }
    final first = tester.widget<FocusableMediaCard>(find.byType(FocusableMediaCard).first);
    expect(first.focusNode!.hasFocus, isTrue);
    expect((first.item as MediaItem).id, '1');
    expect(cards(tester).map((item) => item.kind), everyElement(MediaKind.show));
    for (final direction in [LogicalKeyboardKey.arrowUp, LogicalKeyboardKey.arrowUp, LogicalKeyboardKey.select]) {
      await tester.sendKeyEvent(direction);
      await tester.pumpAndSettle();
    }
    expect(homes, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('TV gallery holds two full rows alongside the changing preview', (tester) async {
    await cinemaFonts(tester);
    await SettingsService.instance.write(SettingsService.posterDetails, true);
    final key = await mount(tester);
    key.currentState!.focusContent();
    await tester.pumpAndSettle();
    final hero = find.byKey(const ValueKey('favorites_hero'));
    final expanded = tester.getSize(hero).height;
    final posterWidth = tester.getSize(find.byType(FocusableMediaCard).first).width;
    expect(posterWidth, greaterThan(100));
    final grid = find.byType(CustomScrollView);
    final cards = find.byType(FocusableMediaCard);
    expect(tester.getRect(hero).right, lessThanOrEqualTo(tester.getRect(grid).left));
    expect(tester.getRect(cards.at(5)).bottom, lessThanOrEqualTo(tester.getRect(grid).bottom));
    expect(tester.getRect(cards.at(3)).left, tester.getRect(cards.first).left);
    final badges = tester.widget<InlineRatingBadges>(find.byKey(const ValueKey('overview_ratings')));
    expect(badges.ratings.single.source, 'imdb');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 120));
    expect(tester.getSize(find.byType(FocusableMediaCard).first).width, closeTo(posterWidth, 0.01));
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_0');
    final compact = tester.getSize(hero).height;
    await captureCinema(tester, 'favorites');
    expect(compact, expanded);
    expect(tester.getSize(find.byType(FocusableMediaCard).first).width, closeTo(posterWidth, 0.01));
    expect(tester.widget<CustomScrollView>(find.byType(CustomScrollView)).controller!.offset, 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_2');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_5');
    expect(tester.getSize(hero).height, expanded);
    expect(tester.widget<Text>(find.byKey(const ValueKey('overview_title'))).data, 'Title 05');
    expect(tester.widget<CustomScrollView>(grid).controller!.offset, 0);
    final focused = tester
        .widgetList<FocusableMediaCard>(find.byType(FocusableMediaCard))
        .firstWhere((card) => card.focusNode!.hasFocus);
    final poster = tester.getRect(find.byWidget(focused));
    final viewport = tester.getRect(find.byType(CustomScrollView));
    expect(poster.top, greaterThanOrEqualTo(viewport.top));
    expect(poster.bottom, lessThanOrEqualTo(viewport.bottom));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_2');
    expect(tester.getSize(hero).height, compact);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 120));
    expect(tester.getSize(find.byType(FocusableMediaCard).first).width, closeTo(posterWidth, 0.01));
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_filter_0');
    expect(tester.getSize(hero).height, expanded);
    expect(tester.getSize(find.byType(FocusableMediaCard).first).width, closeTo(posterWidth, 0.01));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_0');
    expect(tester.getSize(hero).height, compact);
    expect(tester.takeException(), isNull);
  });

  testWidgets('holding Left on a poster does not open the edge menu mid-row', (tester) async {
    final key = await mount(tester);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    var opened = 0;
    bool open(BuildContext _, String? current) {
      opened++;
      return true;
    }

    TvEdgeMenuHost.attach(navigator, open);
    addTearDown(() => TvEdgeMenuHost.detach(navigator, open));
    key.currentState!.focusContent();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 600));
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_1');
    expect(opened, 0);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowLeft);
  });

  for (final (size, tv) in [(const Size(960, 540), true), (const Size(1024, 768), false)]) {
    testWidgets('poster size stays comparable with details on at $size', (tester) async {
      await SettingsService.instance.write(SettingsService.posterDetails, false);
      final key = await mount(tester, size: size, tv: tv);
      final withoutDetails = tester.getSize(find.byType(FocusableMediaCard).first).width;
      await SettingsService.instance.write(SettingsService.posterDetails, true);
      await tester.pumpAndSettle();
      final withDetails = tester.getSize(find.byType(FocusableMediaCard).first).width;
      expect(withDetails, greaterThanOrEqualTo(withoutDetails * .95));
      if (tv) {
        key.currentState!.focusContent();
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        final focused = tester
            .widgetList<FocusableMediaCard>(find.byType(FocusableMediaCard))
            .firstWhere((card) => card.focusNode!.hasFocus);
        final card = tester.getRect(find.byWidget(focused));
        final viewport = tester.getRect(find.byType(CustomScrollView));
        expect(card.top, greaterThanOrEqualTo(viewport.top));
        expect(card.bottom, lessThanOrEqualTo(viewport.bottom));
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('right at the end of a TV poster row moves focus to the next row', (tester) async {
    final key = await mount(tester);
    key.currentState!.focusContent();
    await tester.pumpAndSettle();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    for (var index = 0; index < 2; index++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    }
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_2');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_3');
    expect(tester.widget<Text>(find.byKey(const ValueKey('overview_title'))).data, 'Title 03');
    expect(tester.takeException(), isNull);
  });

  testWidgets('filters, remembered sorting and grid/list controls work without refetching favorites', (tester) async {
    await mount(tester);
    await tester.tap(find.text(t.studios.shows));
    await tester.pumpAndSettle();
    expect(cards(tester).every((item) => item.kind == MediaKind.show), isTrue);
    await tester.tap(find.byTooltip(t.studios.sortTitleAscending));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.studios.sortNewest));
    await tester.pumpAndSettle();
    expect(cards(tester).first.id, '29');
    expect((await StorageService.getInstance()).getFavoritesSort(kind: MediaKind.show), StudioSort.newest);
    await tester.tap(find.byTooltip(t.settings.listView));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('favorites_list')), findsOneWidget);
    expect(tester.widget<FocusableMediaCard>(find.byType(FocusableMediaCard).first).viewModeOverride, ViewMode.list);
    await tester.tap(find.text(t.studios.movies));
    await tester.pumpAndSettle();
    expect(cards(tester).every((item) => item.kind == MediaKind.movie), isTrue);
    await tester.tap(find.text(t.studios.shows));
    await tester.pumpAndSettle();
    expect(find.byTooltip(t.studios.sortNewest), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final size in [const Size(360, 780), const Size(960, 540)]) {
    testWidgets('anime filter and corrections work at $size without changing the other filters', (tester) async {
      final storage = await StorageService.getInstance();
      await storage.setActiveProfileId('local-anime-test');
      const libraries = [
        MediaLibrary(id: 'a', title: 'Anime Movies', serverId: 'srv', backend: MediaBackend.jellyfin),
        MediaLibrary(id: 'm', title: 'Mixed', serverId: 'srv', backend: MediaBackend.jellyfin),
      ];
      final data = ValueNotifier<List<MediaItem>>([
        MediaItem.jellyfin(id: 'a', kind: MediaKind.movie, title: 'Anime film', serverId: 'srv', libraryId: 'a'),
        MediaItem.jellyfin(id: 'b', kind: MediaKind.show, title: 'Mixed show', serverId: 'srv', libraryId: 'm'),
        MediaItem.jellyfin(id: 'c', kind: MediaKind.show, title: 'Tagged anime', serverId: 'srv', labels: ['Anime']),
      ]);
      addTearDown(data.dispose);
      await mount(tester, size: size, data: data, libraries: libraries);
      await tester.tap(find.text(t.animeFavorites.filter));
      await tester.pumpAndSettle();
      expect(cards(tester).map((item) => item.title), containsAll(['Anime film', 'Tagged anime']));
      expect(cards(tester).map((item) => item.title), isNot(contains('Mixed show')));

      if (size.width > 700) {
        await option(tester, t.animeFavorites.manage);
      } else {
        await tester.tap(find.byKey(const ValueKey('favorites_anime_settings')));
      }
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('anime-library-${libraries.last.globalKey}')));
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.animeFavorites.include).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.common.save));
      await tester.pumpAndSettle();
      expect(cards(tester).map((item) => item.title), contains('Mixed show'));
      expect(storage.getAnimeFavoritesRules('local-anime-test').libraries[libraries.last.globalKey], isTrue);

      if (size.width > 700) {
        await option(tester, t.animeFavorites.manage);
      } else {
        await tester.tap(find.byKey(const ValueKey('favorites_anime_settings')));
      }
      await tester.pumpAndSettle();
      final mixedTitle = find.byKey(const ValueKey('anime-title-srv:b'));
      await tester.scrollUntilVisible(
        mixedTitle,
        200,
        scrollable: find
            .descendant(of: find.byType(AnimeFavoritesSettingsScreen), matching: find.byType(Scrollable))
            .first,
      );
      await tester.tap(mixedTitle);
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.animeFavorites.exclude).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.common.save));
      await tester.pumpAndSettle();
      expect(cards(tester).map((item) => item.title), isNot(contains('Mixed show')));
      expect(storage.getAnimeFavoritesRules('local-anime-test').titles['srv:b'], isFalse);
      await tester.tap(find.text(t.studios.all));
      await tester.pumpAndSettle();
      expect(cards(tester).map((item) => item.title), contains('Mixed show'));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('TV remote reaches and selects the anime filter', (tester) async {
    final data = ValueNotifier<List<MediaItem>>([
      items.first.copyWith(labels: ['Anime']),
    ]);
    addTearDown(data.dispose);
    final key = await mount(tester, data: data);
    key.currentState!.focusContent();
    await tester.pumpAndSettle();
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    }
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_filter_3');
    final sizes = {for (var i = 0; i < 4; i++) tester.getSize(find.byKey(ValueKey('favorites_filter_$i')))};
    expect(sizes, hasLength(1));
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(cards(tester).single.labels, contains('Anime'));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_0');
    expect(tester.takeException(), isNull);
  });

  testWidgets('TV remote reaches anime management, changes a library and saves', (tester) async {
    final storage = await StorageService.getInstance();
    await storage.setActiveProfileId('tv-anime');
    const library = MediaLibrary(id: 'mixed', title: 'Mixed', serverId: 'srv', backend: MediaBackend.jellyfin);
    final data = ValueNotifier<List<MediaItem>>([]);
    addTearDown(data.dispose);
    final key = await mount(tester, data: data, libraries: [library]);
    key.currentState!.focusContent();
    await tester.pumpAndSettle();
    for (var i = 0; i < 5; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
    }
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_anime_settings');
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.text(t.animeFavorites.manage), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.byType(AnimeFavoritesSettingsScreen), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.text(t.animeFavorites.automatic), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.byType(AnimeFavoritesSettingsScreen), findsNothing);
    expect(storage.getAnimeFavoritesRules('tv-anime').libraries[library.globalKey], isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('refresh retains focused title and removing it focuses a reachable neighbor', (tester) async {
    final data = ValueNotifier<List<MediaItem>>(items);
    addTearDown(data.dispose);
    final key = await mount(tester, data: data);
    key.currentState!.focusContent();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    final before = FocusManager.instance.primaryFocus;
    data.value = items.map((item) => item.copyWith(summary: 'Refreshed synopsis')).toList();
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus, same(before));
    expect(tester.widget<Text>(find.byKey(const ValueKey('overview_title'))).data, 'Title 02');
    data.value = data.value.where((item) => item.id != '2').toList();
    await tester.pumpAndSettle();
    expect(
      tester.widgetList<FocusableMediaCard>(find.byType(FocusableMediaCard)).any((card) => card.focusNode!.hasFocus),
      isTrue,
    );
    expect(tester.widget<Text>(find.byKey(const ValueKey('overview_title'))).data, 'Title 03');
    expect(tester.takeException(), isNull);
  });

  for (final (size, scale) in [(const Size(320, 640), 1.5), (const Size(640, 320), 1.0), (const Size(960, 480), 1.5)]) {
    testWidgets('Favorites fits $size at text scale $scale', (tester) async {
      await mount(tester, size: size, textScale: scale);
      expect(find.byType(FocusableMediaCard), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('phone Favorites keeps every filter visible above its separate sort row', (tester) async {
    final data = ValueNotifier<List<MediaItem>>([
      items.first.copyWith(labels: ['Anime']),
      ...items.skip(1),
    ]);
    addTearDown(data.dispose);
    await mount(tester, size: const Size(360, 780), data: data);
    for (var index = 0; index < 4; index++) {
      expect(find.byKey(ValueKey('favorites_filter_$index')).hitTestable(), findsOneWidget);
    }
    final filter = tester.getRect(find.byKey(const ValueKey('favorites_filter_3')));
    final sort = tester.getRect(find.text(t.studios.sortTitleAscending));
    expect(sort.top, greaterThanOrEqualTo(filter.bottom));
    await tester.tap(find.text(t.studios.shows));
    await tester.pumpAndSettle();
    expect(cards(tester).every((item) => item.kind == MediaKind.show), isTrue);
    expect(find.byKey(const ValueKey('favorites_filter_0')).hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('phone first load shows poster placeholders without reporting zero favorites', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(false);
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        theme: monoTheme(MonoPalette.dark),
        home: Scaffold(
          body: FavoritesCatalogView(
            items: const [],
            loading: true,
            errorMessage: null,
            resolveClient: (_) => null,
            onOpen: (_) async {},
            onRefresh: () {},
            onNavigation: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(PosterLoadingSliver), findsOneWidget);
    expect(find.text(t.discover.titleCount(n: 0)), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
