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
import 'package:luroka/widgets/favorites_catalog_view.dart';
import 'package:luroka/widgets/focusable_media_card.dart';
import 'package:luroka/widgets/media_rating_badge.dart';
import 'package:luroka/widgets/poster_loading_placeholder.dart';

import '../test_helpers/prefs.dart';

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
    List<MediaLibrary> libraries = const [],
    bool? tv,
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
            data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: Scaffold(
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

  testWidgets('poster details preference applies to mobile grid but not list', (tester) async {
    await SettingsService.instance.write(SettingsService.posterDetails, false);
    await mount(tester, size: const Size(390, 844));
    expect(tester.widgetList<FocusableMediaCard>(find.byType(FocusableMediaCard)).first.fullBleedImage, isTrue);
    await tester.tap(find.byTooltip(t.settings.listView));
    await tester.pumpAndSettle();
    expect(tester.widgetList<FocusableMediaCard>(find.byType(FocusableMediaCard)).first.fullBleedImage, isFalse);
  });

  testWidgets('phone list fits long titles, synopses, and library labels at larger text sizes', (tester) async {
    await SettingsService.instance.write(SettingsService.libraryDensity, 5);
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

  testWidgets('watched filter is saved per profile and restored when returning', (tester) async {
    final storage = await StorageService.getInstance();
    await storage.setActiveProfileId('first');
    final key = await mount(tester);
    final filter = find.byKey(const ValueKey('favorites_hide_watched_shows'));
    expect(tester.widget<IconButton>(filter).isSelected, isFalse);
    await tester.tap(filter);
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
      MediaItem.plex(id: 'rewatching', kind: MediaKind.movie, title: 'Rewatching',
        viewCount: 1, viewOffsetMs: 60000, durationMs: 600000),
    ]);
    addTearDown(data.dispose);
    await mount(tester, data: data);
    await tester.tap(find.byKey(const ValueKey('favorites_hide_watched_shows')));
    await tester.pumpAndSettle();
    expect(cards(tester).map((item) => item.id), isNot(contains('done')));
    expect(cards(tester).map((item) => item.id), isNot(contains('movie')));
    expect(cards(tester).map((item) => item.id), containsAll(['new', 'unknown', 'unwatched', 'rewatching']));
    await tester.tap(find.byKey(const ValueKey('favorites_hide_watched_shows')));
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

  testWidgets('TV posters retain their size as the hero collapses and expands', (tester) async {
    final key = await mount(tester);
    key.currentState!.focusContent();
    await tester.pumpAndSettle();
    final hero = find.byKey(const ValueKey('favorites_hero'));
    final expanded = tester.getSize(hero).height;
    final posterWidth = tester.getSize(find.byType(FocusableMediaCard).first).width;
    expect(posterWidth, greaterThan(100));
    final badges = tester.widget<InlineRatingBadges>(find.byKey(const ValueKey('studio_preview_ratings')));
    expect(badges.ratings.single.source, 'imdb');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 120));
    expect(tester.getSize(find.byType(FocusableMediaCard).first).width, closeTo(posterWidth, 0.01));
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_0');
    final compact = tester.getSize(hero).height;
    expect(compact, lessThan(expanded));
    expect(tester.getSize(find.byType(FocusableMediaCard).first).width, closeTo(posterWidth, 0.01));
    expect(tester.widget<CustomScrollView>(find.byType(CustomScrollView)).controller!.offset, 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_2');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_7');
    expect(tester.getSize(hero).height, lessThan(expanded));
    expect(tester.widget<Text>(find.byKey(const ValueKey('studio_spotlight_title'))).data, 'Title 07');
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
        final focused = tester.widgetList<FocusableMediaCard>(find.byType(FocusableMediaCard))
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
    for (var index = 0; index < 4; index++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    }
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_4');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_item_5');
    expect(tester.widget<Text>(find.byKey(const ValueKey('studio_spotlight_title'))).data, 'Title 05');
    expect(tester.takeException(), isNull);
  });

  testWidgets('filters, remembered sorting and grid/list controls work without refetching favorites', (tester) async {
    await mount(tester);
    await tester.tap(find.text(t.studios.shows));
    await tester.pumpAndSettle();
    expect(cards(tester).every((item) => item.kind == MediaKind.show), isTrue);
    await tester.tap(find.text(t.studios.sortTitleAscending));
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
    expect(find.text(t.studios.sortNewest), findsOneWidget);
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

      await tester.tap(find.byKey(const ValueKey('favorites_anime_settings')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('anime-library-${libraries.last.globalKey}')));
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.animeFavorites.include).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.common.save));
      await tester.pumpAndSettle();
      expect(cards(tester).map((item) => item.title), contains('Mixed show'));
      expect(storage.getAnimeFavoritesRules('local-anime-test').libraries[libraries.last.globalKey], isTrue);

      await tester.tap(find.byKey(const ValueKey('favorites_anime_settings')));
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
    for (var i = 0; i < 6; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
    }
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'favorites_anime_settings');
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
    expect(tester.widget<Text>(find.byKey(const ValueKey('studio_spotlight_title'))).data, 'Title 02');
    data.value = data.value.where((item) => item.id != '2').toList();
    await tester.pumpAndSettle();
    expect(
      tester.widgetList<FocusableMediaCard>(find.byType(FocusableMediaCard)).any((card) => card.focusNode!.hasFocus),
      isTrue,
    );
    expect(tester.widget<Text>(find.byKey(const ValueKey('studio_spotlight_title'))).data, 'Title 03');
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
