import 'package:luroka/watch_together/providers/watch_together_provider.dart';
import 'package:luroka/widgets/kids/family_choice.dart';
import 'package:luroka/widgets/kids/movie_night.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/focus/input_mode_tracker.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/i18n/kids_labels.dart';
import 'package:luroka/media/media_hub.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_role.dart';
import 'package:luroka/screens/profile/kids_radio.dart';
import '../test_helpers/multi_server_fixtures.dart';
import 'package:luroka/models/kids_atmosphere.dart';
import 'package:luroka/services/kids_profile_service.dart';
import 'package:luroka/services/kids_world_catalog.dart';
import 'package:luroka/services/device_performance.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/widgets/kids/kids_artwork.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:luroka/widgets/kids/kids_movie_shelf.dart';
import 'package:luroka/widgets/kids/kids_worlds.dart';
import 'package:luroka/widgets/optimized_media_image.dart';
import 'package:luroka/widgets/kids/kids_avatar.dart';
import 'package:luroka/widgets/tv_navigation_dock.dart';
import 'package:luroka/navigation/navigation_tabs.dart';
import 'package:luroka/screens/main_screen.dart';
import 'package:luroka/widgets/luroka_mobile_navigation.dart';
import '../test_helpers/media_items.dart';
import '../test_helpers/prefs.dart';

void main() {
  setUpAll(() async {
    if (Platform.environment['KIDS_HOME_SCREENSHOTS'] == '1') {
      await (FontLoader('Inter')..addFont(rootBundle.load('assets/fonts/Inter-Regular.ttf'))).load();
      await (FontLoader('Storybook')..addFont(rootBundle.load('assets/fonts/DejaVuSerif-Bold.ttf'))).load();
      await (FontLoader('MaterialIcons')..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();
    }
  });
  final kids = KidsProfileService.instance;
  setUp(() async {
    resetSharedPreferencesForTest();
    kids.resetForTesting();
    LocaleSettings.setLocaleSync(AppLocale.en);
    await kids.initialize();
    await kids.setParentPin('1234');
    await kids.setChild('child', parentId: 'adult', maxAge: 7);
    kids.selectProfile('child');
  });
  tearDown(() {
    kids.resetForTesting();
    TvDetectionService.debugSetAppleTVOverride(null);
    LocaleSettings.setLocaleSync(AppLocale.en);
  });
  test('recent rows rank allowed titles by newest copy or episode and follow parent settings', () async {
    final movie = testMediaItem(
      id: 'm',
      title: 'Moon',
      serverId: 'srv',
    ).copyWith(contentRating: 'G', addedAt: 1, year: 2020);
    final show = movie.copyWith(id: 's', kind: MediaKind.show, title: 'Orbit');
    final episode = movie.copyWith(id: 'e', kind: MediaKind.episode, grandparentId: 's', addedAt: 7);
    final catalog = KidsWorldCatalog('child')
      ..add([
        movie,
        movie.copyWith(id: 'm2', title: 'Sun', addedAt: 4),
        movie.copyWith(id: 'copy', addedAt: 6),
        movie.copyWith(id: 'copy', addedAt: null),
        movie.copyWith(id: 'x', title: 'Blocked', addedAt: 9, contentRating: 'R'),
        show,
        show.copyWith(id: 's2', title: 'Stars', addedAt: 5),
        episode,
        episode.copyWith(id: 'e2', addedAt: 8),
      ]);
    expect(catalog.recentMovies.map((m) => m.title), ['Moon', 'Sun']);
    expect(catalog.recentShows.map((m) => m.title), ['Orbit', 'Stars']);
    expect(kids.recentRowsFor('child'), ['recentMovies', 'recentShows']);
    kids.selectProfile('adult');
    for (final rows in [
      <String>['recentShows', 'recentMovies'],
      ['recentMovies'],
      <String>[],
    ]) {
      await kids.setChild('child', parentId: 'adult', maxAge: 7, recentRows: rows);
      expect(kids.recentRowsFor('child'), rows);
    }
  });
  test('each Afterglow world and collection has its own illustration', () async {
    await kids.setPresentation('child', layout: 'Older kids');
    final paths = <String>{};
    for (final scene in KidsProfileService.afterglow) {
      await kids.setPresentation('child', scene: scene);
      for (final entry in worldArt.entries) {
        final path = worldAsset(entry.value, world: entry.key);
        expect(paths.add(path), isTrue, reason: '$scene: ${entry.key} reuses $path');
        expect(File(path).existsSync(), isTrue, reason: path);
      }
    }
  });
  testWidgets('translated Worlds keep stable selection keys and fit a narrow phone', (tester) async {
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await kids.setPresentation('child', layout: 'Older kids');
    for (final locale in AppLocale.values) {
      await tester.runAsync(() => LocaleSettings.setLocale(locale));
      String? chosen;
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey(locale),
          home: KidsWorlds(
            groups: const {'Adventure': 1, 'New adventures': 1, 'Because you love…': 1},
            onChoose: (id) => chosen = id,
            travel: true,
            radio: true,
            characters: true,
            total: 3,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(t.kidsUi.labelAdventure), findsOneWidget);
      expect(find.text(t.kidsUi.labelNewAdventures), findsOneWidget);
      await tester.ensureVisible(find.text(t.kidsUi.labelWatchLater));
      await tester.tapAt(tester.getCenter(find.text(t.kidsUi.labelWatchLater)));
      expect(chosen, 'Watch later', reason: locale.name);
      await tester.ensureVisible(find.text(t.kidsUi.labelSeeAll));
      await tester.tap(find.text(t.kidsUi.labelSeeAll));
      expect(chosen, 'All titles', reason: locale.name);
    }
  });
  for (final size in [const Size(390, 844), const Size(768, 1024), const Size(960, 540)]) {
    testWidgets('Afterglow Home and Worlds share artwork and permitted titles on $size', (tester) async {
      final tv = size.width > size.height;
      TvDetectionService.debugSetAppleTVOverride(tv);
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await kids.setPresentation('child', layout: 'Older kids');
      final movie = testMediaItem(
        id: 'movie',
        title: 'Night Circuit',
        artPath: '/movie/backdrop',
        thumbPath: '/movie/poster',
        serverId: 'srv',
        genres: [
          'Adventure',
          'Space',
          'Mystery',
          'Fantasy',
          if (tv) ...['Comedy', 'Pirates', 'Robots', 'Sports', 'Dinosaurs', 'Underwater'],
        ],
      ).copyWith(contentRating: 'G', durationMs: 6120000, viewOffsetMs: 1000000);
      final forbidden = movie.copyWith(id: 'x', title: 'Forbidden', contentRating: 'R');
      final movies = [
        movie,
        for (var i = 1; i < 5; i++)
          movie.copyWith(id: 'movie$i', title: ['High Tide', 'Orbit', 'Wild Summer', 'The Crossing'][i - 1]),
        if (tv) ...[
          movie.copyWith(id: '6', title: 'Aurora'),
          movie.copyWith(id: '7', title: 'Wildfire'),
          movie.copyWith(id: 'show', kind: MediaKind.show, title: 'The Signal'),
        ],
      ];
      final root = GlobalKey();
      final shelf = GlobalKey<KidsMovieShelfState>();
      String? played;
      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => WatchTogetherProvider(),
          child: InputModeTracker(
            child: RepaintBoundary(
              key: root,
              child: MaterialApp(
                debugShowCheckedModeBanner: false,
                theme: monoTheme(MonoPalette.lurokaKids).copyWith(platform: TargetPlatform.android),
                home: Padding(
                  padding: EdgeInsets.only(top: tv ? 64 : 0),
                  child: KidsMovieShelf(
                    key: shelf,
                    rows: [
                      MediaHub(
                        id: 'h',
                        title: 'Movies',
                        type: 'movie',
                        items: [
                          for (var i = 0; i < movies.length; i++) movies[i].copyWith(addedAt: 100 - i),
                          forbidden.copyWith(addedAt: 200),
                        ],
                      ),
                    ],
                    onDeck: [for (var i = 0; i < 5; i++) movies[i].copyWith(addedAt: 100 - i)],
                    name: 'Alex',
                    toolbar: const SizedBox(),
                    showToolbar: false,
                    resolveClient: (_) => null,
                    onPlay: (item) => played = item.id,
                    onDetails: (item) => played = item.id,
                    onResume: (_) {},
                    onSidebar: () {},
                    onToolbar: () {},
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      for (final scene in KidsProfileService.afterglow) {
        await kids.setPresentation('child', scene: scene);
        await tester.pumpAndSettle();
        Future<void> capture(String page) async {
          if (Platform.environment['KIDS_HOME_SCREENSHOTS'] != '1') return;
          await tester.runAsync(() async {
            for (final asset in find.byType(Image).evaluate().map((e) => (e.widget as Image).image).toList()) {
              await precacheImage(asset, root.currentContext!);
            }
          });
          await tester.pumpAndSettle();
          await tester.runAsync(() async {
            final image = await (root.currentContext!.findRenderObject() as RenderRepaintBoundary).toImage();
            final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
            await File(
              '/tmp/opencode/$scene-$page-${size.width.toInt()}.png',
            ).writeAsBytes(bytes!.buffer.asUint8List());
            image.dispose();
          });
        }

        expect(find.byKey(ValueKey('afterglow-$scene')), findsOneWidget);
        final heroImages = find.descendant(
          of: find.byKey(ValueKey('afterglow-$scene')),
          matching: find.byType(OptimizedMediaImage),
        );
        expect(
          tester.widgetList<OptimizedMediaImage>(heroImages).map((image) => image.imagePath),
          containsAll(['/movie/backdrop', if (!tv) '/movie/poster']),
        );
        if (tv) {
          expect(
            find.descendant(of: find.byKey(ValueKey('afterglow-$scene')), matching: find.byType(ClearLogoImage)),
            findsOneWidget,
          );
          final last = tester.getRect(find.byKey(const ValueKey('resume:srv:movie4')));
          expect(last.right, lessThanOrEqualTo(size.width));
          expect(last.bottom, lessThanOrEqualTo(size.height));
          expect(last.width / last.height, closeTo(16 / 9, .15));
        }
        expect(find.text('Forbidden'), findsNothing);
        expect(find.byKey(const ValueKey('kids-carousel')), findsNothing);
        await capture('home');
        played = null;
        if (tv) {
          shelf.currentState!.requestContentFocus();
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.select);
        } else {
          await tester.tap(find.text(t.common.play));
        }
        expect(movies.map((item) => item.id), contains(played));
        if (tv) {
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
          await tester.pumpAndSettle();
          expect(FocusManager.instance.primaryFocus?.debugLabel, 'kids-shelf:resume:srv:movie');
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
          await tester.pumpAndSettle();
          expect(FocusManager.instance.primaryFocus?.debugLabel, 'kids-world-0');
          double focusedLeft() {
            final box = FocusManager.instance.primaryFocus!.context!.findRenderObject()! as RenderBox;
            final left = box.localToGlobal(Offset.zero).dx;
            expect(left, greaterThanOrEqualTo(0));
            expect(left + box.size.width, lessThanOrEqualTo(size.width));
            return left;
          }

          final start = focusedLeft();
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
          await tester.pumpAndSettle();
          final lastWorld = FocusManager.instance.primaryFocus!.debugLabel!;
          final lastIndex = int.parse(lastWorld.split('-').last);
          expect(lastIndex, greaterThan(5));
          focusedLeft();
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
          await tester.pumpAndSettle();
          expect(focusedLeft(), closeTo(start, 1));
          for (var i = 1; i <= lastIndex; i++) {
            await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
            await tester.pumpAndSettle();
            expect(FocusManager.instance.primaryFocus?.debugLabel, 'kids-world-$i');
            focusedLeft();
          }
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
          await tester.pumpAndSettle();
          await tester.pump(const Duration(milliseconds: 350));
          await tester.pumpAndSettle();
          expect(find.text(kidsLabel('recentMovies')), findsOneWidget);
          final poster = tester.getRect(find.byKey(const ValueKey('recentMovies:srv:6')));
          expect(poster.width / poster.height, closeTo(2 / 3, .04));
          expect(poster.width, greaterThan(125));
          expect(poster.bottom, lessThanOrEqualTo(size.height));
          expect(poster.right, lessThanOrEqualTo(size.width));
          expect(
            tester.getTopLeft(find.text(kidsLabel('recentShows'), skipOffstage: false)).dy,
            greaterThanOrEqualTo(size.height),
          );
          expect(find.byIcon(Icons.movie_rounded), findsOneWidget);
          await capture('posters');
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
          await tester.pumpAndSettle();
          final show = tester.getRect(find.byKey(const ValueKey('recentShows:srv:show')));
          expect(show.width / show.height, closeTo(2 / 3, .04));
          await tester.pump(const Duration(milliseconds: 350));
          await tester.pumpAndSettle();
          expect(find.byIcon(Icons.tv_rounded), findsOneWidget);
          await capture('shows');
          for (var i = 0; i < 2; i++) {
            await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
            await tester.pumpAndSettle();
          }
          expect(FocusManager.instance.primaryFocus?.debugLabel, 'kids-world-0');
          expect(focusedLeft(), closeTo(start, 1));
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
          await tester.pumpAndSettle();
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
          await tester.pumpAndSettle();
          expect(FocusManager.instance.primaryFocus?.debugLabel, 'kids-story-play');
          shelf.currentState!.openWorlds();
        } else {
          final scroll = tester.widget<CustomScrollView>(find.byKey(const ValueKey('kids-movie-shelf'))).controller!;
          scroll.jumpTo(scroll.position.maxScrollExtent);
          await tester.pumpAndSettle();
          final poster = tester.getRect(find.byKey(const ValueKey('recentMovies:srv:movie')));
          expect(poster.height, greaterThan(poster.width * 1.5));
          final last = tester.getRect(find.byKey(ValueKey('recentMovies:srv:movie${size.width < 600 ? 2 : 4}')));
          expect(last.right, lessThanOrEqualTo(size.width));
          expect(last.top, poster.top);
          await capture('posters');
          scroll.jumpTo(0);
          await tester.pumpAndSettle();
          await tester.tap(find.text('Worlds'));
        }
        await tester.pumpAndSettle();
        expect(find.text('Movie Night'), findsOneWidget);
        expect(find.text('Watch later'), findsOneWidget);
        if (tv) {
          expect(
            tester.getCenter(find.text('Movie Night')).dy,
            closeTo(tester.getCenter(find.text('Watch later')).dy, 1),
          );
          expect(tester.getBottomLeft(find.text(t.kidsUi.labelExploreWorlds)).dy, lessThan(size.height));
          expect(tester.getBottomLeft(find.text(t.watchTogether.joinRoom)).dy, lessThan(size.height));
          expect(tester.getCenter(find.text(t.kidsUi.labelSeeAll)).dx, greaterThan(size.width * .8));
        }
        await capture('worlds');
        final prefix = switch (scene) {
          'Moonrise' => 'moon',
          'Sunlit Coast' => 'coast',
          _ => 'after',
        };
        Finder artwork(String name) => find.image(AssetImage('assets/branding/worlds/$prefix-$name.webp'));
        expect(artwork('i0'), findsOneWidget);
        expect(artwork('c3'), findsOneWidget);
        if (tv) {
          for (final key in [
            LogicalKeyboardKey.arrowDown,
            LogicalKeyboardKey.arrowRight,
            LogicalKeyboardKey.arrowRight,
          ]) {
            await tester.sendKeyEvent(key);
            await tester.pumpAndSettle();
          }
          final tile = FocusManager.instance.primaryFocus;
          await tester.sendKeyEvent(LogicalKeyboardKey.select);
          await tester.pumpAndSettle();
          expect(tester.widget<WorldScreen>(find.byType(WorldScreen)).title, 'My favourites');
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await tester.pumpAndSettle();
          expect(find.byType(KidsWorlds), findsOneWidget);
          expect(FocusManager.instance.primaryFocus, tile);
          await tester.ensureVisible(find.text(t.kidsUi.labelExploreWorlds));
          await tester.pumpAndSettle();
          await capture('grid');
        }
        for (final label in ['Watch Together', 'Movie Night']) {
          await tester.ensureVisible(find.text(label));
          await tester.pumpAndSettle();
          await tester.tapAt(tester.getCenter(find.text(label)));
          await tester.pumpAndSettle();
          if (label == 'Watch Together') {
            expect(find.text(t.watchTogether.joinRoom), findsOneWidget);
            expect(artwork('c3'), findsOneWidget);
            await capture('room');
          } else {
            expect(artwork('c10'), findsOneWidget);
            expect(artwork('c11'), findsOneWidget);
            await capture('cinema');
          }
          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
        }
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    });
  }
  Future<void> focusFirstShelf(WidgetTester tester) async {
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      if (FocusManager.instance.primaryFocus?.debugLabel?.startsWith('kids-shelf:') == true) return;
    }
    fail('Remote did not reach the first shelf');
  }

  testWidgets('younger TV profiles can reach the last circular World and return to the start', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    tester.view.physicalSize = const Size(960, 540);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final key = GlobalKey<KidsMovieShelfState>();
    final movie = testMediaItem(
      id: 'safe',
      title: 'Journey',
      serverId: 'srv',
      genres: [
        'Space',
        'Comedy',
        'Pirates',
        'Robots',
        'Sports',
        'Dinosaurs',
        'Underwater',
        'Mystery',
        'Fantasy',
        'Music',
      ],
    ).copyWith(contentRating: 'G');
    await tester.pumpWidget(
      InputModeTracker(
        child: MaterialApp(
          theme: monoTheme(MonoPalette.lurokaKids),
          home: KidsMovieShelf(
            key: key,
            rows: [
              MediaHub(id: 'h', title: 'Movies', type: 'movie', items: [movie]),
            ],
            onDeck: [],
            name: 'Emma',
            toolbar: const SizedBox(),
            showToolbar: false,
            resolveClient: (_) => null,
            onPlay: (_) {},
            onDetails: (_) {},
            onResume: (_) {},
            onSidebar: () {},
            onToolbar: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    key.currentState!.requestContentFocus();
    await tester.pump();
    Future<void> press(LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
    }

    await press(LogicalKeyboardKey.arrowDown);
    final rail = Scrollable.of(FocusManager.instance.primaryFocus!.context!).position;
    expect(rail.maxScrollExtent, greaterThan(0));
    await press(LogicalKeyboardKey.arrowLeft);
    expect(rail.pixels, closeTo(rail.maxScrollExtent, 1));
    await press(LogicalKeyboardKey.arrowDown);
    expect(rail.pixels, 0);
    final card = tester.getSize(find.byKey(const ValueKey('movies:srv:safe')));
    expect(card.width, greaterThan(card.height));
    await press(LogicalKeyboardKey.arrowUp);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'kids-world-0');
  });

  testWidgets('TV Watch Again uses replay and filters unsafe items before D-pad focus', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final key = GlobalKey<KidsMovieShelfState>();
    final movie = testMediaItem(id: 'replay', title: 'Family movie', serverId: 'srv').copyWith(contentRating: 'G');
    final blocked = movie.copyWith(id: 'blocked', title: 'Blocked title', contentRating: 'R');
    String? replayed;
    await tester.pumpWidget(
      InputModeTracker(
        child: MaterialApp(
          theme: monoTheme(MonoPalette.lurokaKids),
          home: KidsMovieShelf(
            key: key,
            rows: [
              MediaHub(id: 'kids.replay', title: t.kids.watchAgain, type: 'mixed', items: [movie, blocked]),
            ],
            onDeck: const [],
            name: 'Emma',
            toolbar: const SizedBox(),
            showToolbar: false,
            resolveClient: (_) => null,
            onPlay: (_) {},
            onDetails: (_) => fail('Replay should start from the beginning'),
            onReplay: (item) => replayed = item.id,
            onResume: (_) {},
            onSidebar: () {},
            onToolbar: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    key.currentState!.requestContentFocus();
    await tester.pump();
    await focusFirstShelf(tester);
    await tester.pumpAndSettle();
    expect(find.text(t.kids.watchAgain), findsOneWidget);
    expect(find.text('Blocked title'), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    expect(replayed, movie.id);
  });

  testWidgets('cinema loading curtain follows the player readiness signal', (tester) async {
    final ready = ValueNotifier(false);
    addTearDown(ready.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: CinemaIntro(ready: ready, title: 'Test movie', scene: 'Beach'),
      ),
    );
    await tester.pump(const Duration(seconds: 4));
    expect(find.text('Getting your movie ready…'), findsOneWidget);
    ready.value = true;
    await tester.pump();
    expect(find.text('Getting your movie ready…'), findsNothing);
  });
  testWidgets('empty Kids Radio responds to TV Back', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final servers = testMultiServer();
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: servers.provider,
        child: const MaterialApp(home: Scaffold(body: Text('Origin'))),
      ),
    );
    Navigator.of(
      tester.element(find.text('Origin')),
    ).push(MaterialPageRoute<void>(builder: (_) => const KidsRadio(child: 'child')));
    await tester.pumpAndSettle();
    expect(find.text(t.kidsUi.labelNoApprovedTracksAvailableRightNow), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Origin'), findsOneWidget);
  });
  for (final size in [const Size(390, 844), const Size(1024, 768), const Size(960, 540)]) {
    testWidgets('Worlds survives room exit and family voting at $size', (tester) async {
      TvDetectionService.debugSetAppleTVOverride(size.aspectRatio > 1.5);
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final movie = testMediaItem(id: 'm', title: 'Friendly', serverId: 'srv', genres: ['Adventure']).copyWith(
        contentRating: 'G',
        durationMs: 600000,
        roles: const [MediaRole(tag: 'Actor', role: 'Pilot')],
      );
      final tie = size.width == 960;
      final dashboard = ValueNotifier(0);
      final boundary = GlobalKey();
      addTearDown(dashboard.dispose);
      var played = false;
      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => WatchTogetherProvider(),
          child: InputModeTracker(
            child: RepaintBoundary(
              key: boundary,
              child: MaterialApp(
                debugShowCheckedModeBanner: false,
                theme: monoTheme(MonoPalette.lurokaKids).copyWith(platform: TargetPlatform.android),
                home: ValueListenableBuilder(
                  valueListenable: dashboard,
                  builder: (_, generation, _) => KidsMovieShelf(
                    key: ValueKey(generation),
                    rows: [
                      MediaHub(
                        id: 'm',
                        title: 'Movies',
                        type: 'movie',
                        items: [
                          movie,
                          if (tie) movie.copyWith(id: 'm2', title: 'Second film'),
                        ],
                      ),
                    ],
                    onDeck: const [],
                    name: 'Emma',
                    toolbar: const SizedBox(),
                    showToolbar: false,
                    resolveClient: (_) => null,
                    onMovieNight: (m, ticket) async {
                      expect(m.globalKey, ticket.key);
                      expect(ticket.scene, 'Galaxy');
                      ticket.started = true;
                      ticket.completed = true;
                      await kids.rememberNight(ticket.owner, m, ticket.seats);
                      played = true;
                    },
                    onPlay: (_) => played = true,
                    onDetails: (_) {},
                    onResume: (_) {},
                    onSidebar: () {},
                    onToolbar: () {},
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      Future<void> capture(String label) async {
        if (Platform.environment['KIDS_HOME_SCREENSHOTS'] != '1') return;
        await tester.runAsync(
          () => Future.wait([
            for (final asset in [
              'theatre-0',
              'theatre-1',
              'theatre-3',
              '0',
              '28',
              '29',
              '1',
              '2',
              '14',
              '26',
              '6',
              '7',
              '8',
              '4',
              '11',
              '12',
            ])
              precacheImage(AssetImage('assets/branding/worlds/$asset.webp'), boundary.currentContext!),
          ]),
        );
        await tester.pumpAndSettle();
        await tester.runAsync(() async {
          final image = await (boundary.currentContext!.findRenderObject() as RenderRepaintBoundary).toImage();
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          await File('/tmp/opencode/night-$label-${size.width.toInt()}.png').writeAsBytes(bytes!.buffer.asUint8List());
          image.dispose();
        });
      }

      Future<void> tap(String text) async {
        final label = find.text(text);
        await tester.ensureVisible(label);
        await tester.pumpAndSettle();
        await tester.tapAt(tester.getCenter(label));
        await tester.pumpAndSettle();
      }

      Future<void> back() async {
        if (tie) {
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        } else {
          await tester.binding.handlePopRoute();
        }
        await tester.pumpAndSettle();
      }

      if (tie) {
        tester.state<KidsMovieShelfState>(find.byType(KidsMovieShelf)).openWorlds();
        await tester.pumpAndSettle();
      } else {
        await tap('Worlds');
      }
      await capture('worlds');
      if (tie) {
        expect(tester.getBottomLeft(find.text(t.watchTogether.joinRoom)).dy, lessThan(size.height));
      }
      expect(find.text('Shows'), findsNothing);
      expect(find.text('Watch later'), findsOneWidget);
      if (tie) {
        await tap('Characters');
        expect(find.text('Pilot'), findsOneWidget);
        await back();
        expect(find.byType(KidsWorlds), findsOneWidget);
        await tap('Characters');
        await tap('Pilot');
        expect(find.byType(WorldScreen), findsOneWidget);
        await back();
        expect(find.byType(KidsWorlds), findsOneWidget);
        for (final name in [
          'My favourites',
          'Watch later',
          'Bedtime',
          'Learning',
          'Together',
          'Quick Watch',
          'Adventure',
        ]) {
          expect(find.text(name), findsOneWidget, reason: name);
          await tap(name);
          expect(find.byType(WorldScreen), findsOneWidget, reason: name);
          await back();
          expect(find.byType(KidsWorlds), findsOneWidget, reason: name);
        }
        await tester.ensureVisible(find.byTooltip(t.kidsUi.labelEditCollections));
        await tester.tap(find.byTooltip(t.kidsUi.labelEditCollections));
        await tester.pumpAndSettle();
        expect(find.byType(KidsChoicePoster), findsWidgets);
        await back();
        expect(find.byType(KidsWorlds), findsOneWidget);
      }
      await tap('Watch again');
      expect(find.textContaining('Finish a movie or episode'), findsOneWidget);
      await back();
      await kids.recordCompleted(movie, 'child');
      await tester.pumpAndSettle();
      await tap('Watch again');
      expect(find.text('Friendly'), findsOneWidget);
      await back();
      await tap('See all');
      expect(find.text('All titles'), findsOneWidget);
      await back();
      final join = find.textContaining(t.watchTogether.joinRoom);
      await tester.ensureVisible(join);
      await tester.tapAt(tester.getCenter(join));
      await tester.pumpAndSettle();
      expect(find.text(t.watchTogether.title), findsOneWidget);
      dashboard.value++;
      await tester.pump();
      if (tie) {
        await tester.sendKeyEvent(LogicalKeyboardKey.gameButtonB);
      } else {
        await tester.binding.handlePopRoute();
      }
      await tester.pumpAndSettle();
      await tap('Pick a story');
      expect(find.text('Play'), findsOneWidget);
      await tester.tap(find.byTooltip('Add to Watch later'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Remove from Watch later'), findsOneWidget);
      await tester.tap(find.byTooltip('Add favourite'));
      await tester.pumpAndSettle();
      expect(find.text('Added to My favourites'), findsOneWidget);
      await back();
      await tap('My favourites');
      expect(find.byTooltip('Remove favourite'), findsOneWidget);
      if (tie) {
        await tester.tap(find.byTooltip('Remove favourite'));
        await tester.pumpAndSettle();
        expect(find.byTooltip('Remove favourite'), findsNothing);
      }
      await back();
      expect(find.byType(KidsWorlds), findsOneWidget);
      if (tie) {
        await tap('Movie Night');
        await back();
        expect(find.byType(KidsWorlds), findsOneWidget);
      }
      await tap('Movie Night');
      await capture('lobby');
      if (size.width == 1024) {
        expect(tester.getTopLeft(find.text(t.kidsUi.labelMovieNight)).dy, greaterThan(110));
      }
      await tap('Cinema: Moonlight');
      await tap('Galaxy');
      await tap('Just me');
      if (size.width == 1024) {
        expect(tester.getTopLeft(find.text(t.kidsUi.labelTonightsNominees)).dy, greaterThan(120));
        await capture('nominees');
      }
      await tap('Browse all');
      final poster = tester.getSize(find.byType(CinemaTile).first);
      expect(poster.height / poster.width, closeTo(1.52, .01));
      await back();
      await back();
      await tap('Family night');
      await tap('Add someone');
      await tap('Mum');
      await tap('Add');
      expect(find.text('Mum'), findsOneWidget);
      await capture('seats');
      await tap('Continue');
      await capture('mood');
      await tap('Find movies');
      expect(find.byType(SimpleDialog), findsNothing);
      await tap('Start voting');
      await tap('Love it!');
      if (tie) await tap('I’d watch it');
      await tap('Ready');
      await tap('I’d watch it');
      if (tie) {
        await tap('Love it!');
        await tap('Final vote');
        await tap('Love it!');
        await tap('Love it!');
        await tap('Ready');
        await tap('I’d watch it');
        await tap('I’d watch it');
        expect(find.textContaining('Still tied!'), findsOneWidget);
      }
      expect(find.textContaining('3 / 4 points'), findsOneWidget);
      expect(find.textContaining('Admit'), findsNothing);
      if (size.width < 680) {
        expect(tester.getCenter(find.byKey(const ValueKey('movie-night-poster'))).dx, closeTo(size.width / 2, 1));
      }
      await capture('ticket');
      await tap('Start movie');
      expect(played, isTrue);
      await tap('Loved it');
      expect(kids.nights('child').single['rating'], 2);
    });
  }

  testWidgets('TV Movie Night keeps all six nominees on one visible row', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    tester.view.physicalSize = const Size(960, 540);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final catalog = KidsWorldCatalog('child')
      ..add([
        for (var i = 0; i < 6; i++)
          testMediaItem(id: '$i', title: 'Adventure $i', serverId: 'srv').copyWith(contentRating: 'G'),
      ]);
    await tester.pumpWidget(
      MaterialApp(
        theme: monoTheme(MonoPalette.lurokaKids),
        home: MovieNight(
          catalog: catalog,
          changes: kids,
          name: 'Emma',
          resolve: (_) => null,
          play: (_, _) async {},
          pick: (_, _) async => null,
          active: () => true,
          openList: () {},
        ),
      ),
    );
    await tester.tapAt(tester.getCenter(find.text('Just me')));
    await tester.pumpAndSettle();
    final tiles = find.byType(CinemaTile);
    expect(tiles, findsNWidgets(6));
    final first = tester.getRect(tiles.first);
    final last = tester.getRect(tiles.last);
    expect(last.top, first.top);
    expect(last.bottom, lessThanOrEqualTo(540));
    expect(last.right, lessThanOrEqualTo(960));
  });

  testWidgets('a mixed World filters shows and identifies the next episode', (tester) async {
    final film = testMediaItem(id: 'film', title: 'Dino film', serverId: 's').copyWith(contentRating: 'G');
    final show = film.copyWith(id: 'show', title: 'Dino series', kind: MediaKind.show);
    final next = film.copyWith(id: 'ep', kind: MediaKind.episode, grandparentId: 'show', parentIndex: 2, index: 4);
    await tester.pumpWidget(
      MaterialApp(
        home: WorldScreen(
          title: 'Dinosaurs',
          items: [film, show],
          nextEpisodes: {show.globalKey: next},
          resolveClient: (_) => null,
          hideSpoiler: (_) => false,
          onAction: (_, _) {},
          replay: false,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Shows'));
    await tester.pumpAndSettle();
    expect(find.text('Continue S2 E4'), findsOneWidget);
    expect(find.text('Dino film'), findsNothing);
    await tester.tap(find.text('Movies'));
    await tester.pumpAndSettle();
    expect(find.text('Dino series'), findsNothing);
    expect(find.text('Play'), findsOneWidget);
  });
  testWidgets('phone shows the welcome and safe shelves before a featured title', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(false);
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final movie = testMediaItem(
      id: 'm',
      title: 'Friendly',
      serverId: 'srv',
      artPath: '/art',
    ).copyWith(contentRating: 'G', viewOffsetMs: 1000, durationMs: 10000);
    final forbidden = movie.copyWith(id: 'x', title: 'Forbidden', contentRating: 'R');
    String? selected;
    var played = false;
    final tabs = mainScreenBottomNavigationTabs(
      visibleTabs: kidsNavigationTabs.where((tab) => tab.id != NavigationTabId.downloads).toList(),
      isMobile: true,
      isOffline: false,
      currentTab: NavigationTabId.discover,
    );
    expect(tabs.map((tab) => tab.id), [
      NavigationTabId.discover,
      NavigationTabId.kidsMovies,
      NavigationTabId.kidsShows,
      NavigationTabId.kidsWorlds,
      NavigationTabId.search,
    ]);
    await tester.pumpWidget(
      InputModeTracker(
        child: MaterialApp(
          home: KidsMovieShelf(
            worldsShell: (context, overview) => Scaffold(
              body: overview,
              bottomNavigationBar: LurokaMobileNavigation(
                selected: NavigationTabId.kidsWorlds,
                tabs: tabs,
                onSelected: (_) {},
              ),
            ),
            rows: [
              MediaHub(id: 'm', title: 'Movies', type: 'mixed', items: [movie, forbidden]),
            ],
            onDeck: [movie, forbidden],
            name: 'Emma',
            toolbar: const SizedBox(),
            showToolbar: false,
            resolveClient: (_) => null,
            onPlay: (_) => played = true,
            onDetails: (item) => selected = item.id,
            onResume: (_) => played = true,
            onSidebar: () {},
            onToolbar: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('kids-illustrated-header')), findsOneWidget);
    expect(find.byType(KidsAvatar), findsOneWidget);
    expect(find.text(t.kids.welcome(name: 'Emma')), findsOneWidget);
    expect(find.text(t.kidsHome.keepWatching), findsOneWidget);
    expect(find.text('Forbidden'), findsNothing);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    final resume = find.byKey(const ValueKey('resume:srv:m'));
    expect(tester.getBottomLeft(resume).dy, lessThan(844));
    await tester.tap(resume);
    await tester.pump();
    expect(selected, 'm');
    expect(played, isFalse);
    expect(find.byKey(const ValueKey('kids-shelf-filter-1')), findsNothing);
    tester.state<KidsMovieShelfState>(find.byType(KidsMovieShelf)).openWorlds();
    await tester.pumpAndSettle();
    final worldsTab = find.byKey(const ValueKey('luroka_nav_kidsWorlds'));
    expect(worldsTab.hitTestable(), findsOneWidget);
    await tester.ensureVisible(find.text('Quick Watch').last);
    final before = tester.getTopLeft(find.text('Quick Watch').last);
    await tester.tapAt(tester.getCenter(find.text('Quick Watch').last));
    await tester.pumpAndSettle();
    expect(find.text('Resume'), findsOneWidget);
    expect(worldsTab, findsNothing);
    expect(find.byType(SimpleDialog), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Quick Watch'), findsWidgets);
    expect(worldsTab.hitTestable(), findsOneWidget);
    expect(tester.getTopLeft(find.text('Quick Watch').last), before);
    await tester.ensureVisible(find.text('Pick a story'));
    await tester.tap(find.text('Pick a story'));
    await tester.pumpAndSettle();
    expect(find.text('Forbidden'), findsNothing);
    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();
    expect(played, isTrue);
  });
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('phone Carousel keeps one profile action and a compact progress shelf on $platform', (tester) async {
      TvDetectionService.debugSetAppleTVOverride(false);
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final movie = testMediaItem(
        id: 'm',
        title: 'Friendly',
        serverId: 'srv',
        artPath: '/art',
      ).copyWith(contentRating: 'G', viewOffsetMs: 1000, durationMs: 10000);
      var profilesOpened = false;
      String? selected;
      await tester.pumpWidget(
        MaterialApp(
          theme: monoTheme(MonoPalette.lurokaKids).copyWith(platform: platform),
          home: KidsMovieShelf(
            rows: [
              MediaHub(id: 'm', title: 'Movies', type: 'movie', items: [movie]),
            ],
            onDeck: [movie],
            name: 'Emma',
            toolbar: IconButton(
              key: const ValueKey('profile-action'),
              onPressed: () => profilesOpened = true,
              tooltip: 'Profiles',
              icon: const Icon(Icons.person),
            ),
            showToolbar: true,
            resolveClient: (_) => null,
            onPlay: (_) {},
            onResume: (_) {},
            onDetails: (item) => selected = item.id,
            onSidebar: () {},
            onToolbar: () {},
          ),
        ),
      );
      await tester.pumpAndSettle();
      final header = find.byKey(const ValueKey('kids-illustrated-header'));
      expect(tester.getSize(header).height, lessThan(tester.view.physicalSize.height));
      expect(find.byKey(const ValueKey('kids-carousel')), findsOneWidget);
      expect(find.byType(KidsAvatar), findsNothing);
      expect(find.text(t.common.resume), findsNothing);
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('profile-action')));
      expect(profilesOpened, isTrue);
      await tester.tap(find.byKey(const ValueKey('resume:srv:m')));
      expect(selected, 'm');
      expect(tester.takeException(), isNull);
    });
  }
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    for (final size in [const Size(768, 1024), const Size(1024, 768)]) {
      testWidgets('tablet Carousel uses a larger orientation-aware scene on $platform $size', (tester) async {
        TvDetectionService.debugSetAppleTVOverride(false);
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final movie = testMediaItem(
          id: 'm',
          title: 'Friendly',
          serverId: 'srv',
          artPath: '/art',
        ).copyWith(contentRating: 'G', viewOffsetMs: 1000, durationMs: 10000);
        final forbidden = movie.copyWith(id: 'x', title: 'Forbidden', contentRating: 'R');
        String? selected;
        await tester.pumpWidget(
          MaterialApp(
            theme: monoTheme(MonoPalette.lurokaKids).copyWith(platform: platform),
            home: KidsMovieShelf(
              rows: [
                MediaHub(id: 'm', title: 'Movies', type: 'mixed', items: [movie, forbidden]),
              ],
              onDeck: [movie, forbidden],
              name: 'Emma',
              toolbar: const SizedBox(),
              showToolbar: false,
              resolveClient: (_) => null,
              onPlay: (_) {},
              onResume: (_) {},
              onDetails: (item) => selected = item.id,
              onSidebar: () {},
              onToolbar: () {},
            ),
          ),
        );
        await tester.pumpAndSettle();
        final hero = find.byKey(const ValueKey('kids-illustrated-header'));
        expect(tester.getSize(hero).height, greaterThan(250));
        expect(tester.getSize(find.byKey(const ValueKey('kids-carousel'))).height, greaterThan(250));
        expect(find.text('Forbidden'), findsNothing);
        expect(find.text(t.common.resume), findsNothing);
        expect(find.byType(LinearProgressIndicator), findsOneWidget);
        final card = find.byKey(const ValueKey('resume:srv:m'));
        await tester.ensureVisible(card);
        await tester.tap(card);
        await tester.pump();
        expect(selected, 'm');
        expect(tester.takeException(), isNull);
      });
    }
  }
  testWidgets('tablet Carousel handles legacy quiet settings and enlarged text', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(false);
    tester.view.physicalSize = const Size(768, 1024);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await kids.setChild('child', parentId: 'adult', maxAge: 7, quietScenery: true);
    final movie = testMediaItem(
      id: 'safe',
      title: 'A very long and friendly film title',
      serverId: 'srv',
    ).copyWith(contentRating: 'G');
    await tester.pumpWidget(
      MaterialApp(
        theme: monoTheme(MonoPalette.lurokaKids).copyWith(platform: TargetPlatform.iOS),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.6)),
          child: child!,
        ),
        home: KidsMovieShelf(
          rows: [
            MediaHub(id: 'm', title: 'Movies', type: 'movie', items: [movie]),
          ],
          onDeck: [],
          name: 'Emma',
          toolbar: const SizedBox(),
          showToolbar: false,
          resolveClient: (_) => null,
          onPlay: (_) {},
          onResume: (_) {},
          onDetails: (_) {},
          onSidebar: () {},
          onToolbar: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('kids-carousel')), findsOneWidget);
    expect(find.text(t.kids.welcome(name: 'Emma')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  for (final tv in [false, true]) {
    testWidgets('active child atmosphere updates Home without changing content on ${tv ? 'TV' : 'tablet'}', (
      tester,
    ) async {
      TvDetectionService.debugSetAppleTVOverride(tv);
      tester.view.physicalSize = tv ? const Size(1280, 720) : const Size(768, 1024);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final movie = testMediaItem(id: 'safe', title: 'Friendly', serverId: 'srv').copyWith(contentRating: 'G');
      final forbidden = movie.copyWith(id: 'adult', title: 'Forbidden', contentRating: 'R');
      await tester.pumpWidget(
        MaterialApp(
          theme: monoTheme(MonoPalette.lurokaKids).copyWith(platform: TargetPlatform.iOS),
          home: KidsMovieShelf(
            rows: [
              MediaHub(id: 'h', title: 'Movies', type: 'movie', items: [movie, forbidden]),
            ],
            onDeck: [],
            name: 'Emma',
            toolbar: const SizedBox(),
            showToolbar: false,
            resolveClient: (_) => null,
            onPlay: (_) {},
            onResume: (_) {},
            onDetails: (_) {},
            onSidebar: () {},
            onToolbar: () {},
          ),
        ),
      );
      await tester.pumpAndSettle();
      for (final palette in KidsAtmosphere.values) {
        await kids.setChild('child', parentId: 'adult', maxAge: 7, atmosphere: palette);
        await tester.pumpAndSettle();
        final material = tester.widget<Material>(
          find.descendant(of: find.byType(KidsMovieShelf), matching: find.byType(Material)).first,
        );
        expect(material.color, tv && palette == KidsAtmosphere.sunshine ? const Color(0xff10111d) : palette.background);
        expect(find.text('Forbidden'), findsNothing);
        expect(find.text('Friendly'), findsWidgets);
        expect(tester.takeException(), isNull);
      }
    });
  }
  testWidgets('kids Home groups matching copies without asking the child to pick a library', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(false);
    final first = testMediaItem(
      id: 'a',
      title: 'Friendly movie',
      serverId: 'one',
      libraryId: 'movies',
      libraryTitle: 'Movies',
      year: 2024,
    ).copyWith(contentRating: 'G');
    final second = testMediaItem(
      id: 'b',
      title: 'Friendly movie',
      serverId: 'two',
      libraryId: 'family',
      libraryTitle: 'Family',
      year: 2024,
    ).copyWith(contentRating: 'G');
    String? selected;
    await tester.pumpWidget(
      InputModeTracker(
        child: MaterialApp(
          theme: monoTheme(MonoPalette.lurokaKids),
          home: KidsMovieShelf(
            rows: [
              MediaHub(id: 'mixed', title: 'Library', type: 'mixed', items: [first, second]),
            ],
            onDeck: [],
            name: 'Emma',
            toolbar: const SizedBox(),
            showToolbar: false,
            resolveClient: (_) => null,
            onPlay: (_) {},
            onDetails: (item) => selected = item.id,
            onResume: (_) {},
            onSidebar: () {},
            onToolbar: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(t.kids.welcome(name: 'Emma')), findsOneWidget);
    final copy = find.descendant(
      of: find.byKey(const PageStorageKey('kids-row-movies')),
      matching: find.text('Friendly movie'),
    );
    expect(copy, findsOneWidget);
    await tester.ensureVisible(copy);
    await tester.tap(copy);
    await tester.pumpAndSettle();
    expect(selected, anyOf('a', 'b'));
    expect(find.text('Family'), findsNothing);
  });
  testWidgets('TV welcomes first, then previews the focused poster without moving the shelf', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final movie = testMediaItem(
      id: 'm',
      title: 'Friendly',
      serverId: 'srv',
      summary: 'A gentle adventure.',
      artPath: '/hero',
    ).copyWith(contentRating: 'G');
    final key = GlobalKey<KidsMovieShelfState>();
    await tester.pumpWidget(
      InputModeTracker(
        child: MaterialApp(
          theme: monoTheme(MonoPalette.lurokaKids),
          home: KidsMovieShelf(
            key: key,
            rows: [
              MediaHub(
                id: 'm',
                title: 'Movies',
                type: 'mixed',
                items: [
                  movie,
                  movie.copyWith(
                    id: 's',
                    kind: MediaKind.show,
                    title: 'Tiny explorers',
                    summary: 'Two friends set sail.',
                  ),
                  movie.copyWith(id: 'x', title: 'Forbidden', contentRating: 'R'),
                ],
              ),
            ],
            onDeck: const [],
            name: 'Emma',
            toolbar: const SizedBox(),
            showToolbar: false,
            resolveClient: (_) => null,
            onPlay: (_) {},
            onDetails: (_) {},
            onResume: (_) {},
            onSidebar: () {},
            onToolbar: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(t.kids.welcome(name: 'Emma')), findsNothing);
    expect(find.textContaining('A gentle adventure.'), findsNothing);
    key.currentState!.requestContentFocus();
    await tester.pump();
    await focusFirstShelf(tester);
    final card = find.byKey(const ValueKey('movies:srv:m'));
    final before = tester.getRect(card);
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pump();
    expect(find.byKey(const ValueKey('kids-focused-preview')), findsNothing);
    expect(find.byKey(const ValueKey('spotlight:srv:m')), findsOneWidget);
    expect(tester.getRect(card), before);
    expect(find.textContaining('A gentle adventure.'), findsOneWidget);
    expect(find.text('Forbidden'), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 80));
    expect(find.byKey(const ValueKey('spotlight:srv:m')), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const ValueKey('spotlight:srv:s')), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const ValueKey('spotlight:srv:s')), findsOneWidget);
    expect(find.textContaining('Two friends set sail.'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const ValueKey('spotlight:srv:m')), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('spotlight:srv:m')), findsNothing);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'kids-world-0');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'kids-story-play');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'kids-story-save');
  });

  for (final size in [const Size(960, 540), const Size(1280, 720)]) {
    testWidgets('TV final shelf aligns below the preview at $size', (tester) async {
      TvDetectionService.debugSetAppleTVOverride(true);
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final movie = testMediaItem(id: 'movie', title: 'Movie', serverId: 'srv').copyWith(contentRating: 'G');
      final show = movie.copyWith(id: 'show', title: 'Show', kind: MediaKind.show);
      final key = GlobalKey<KidsMovieShelfState>();
      await tester.pumpWidget(
        InputModeTracker(
          child: MaterialApp(
            home: KidsMovieShelf(
              key: key,
              rows: [
                MediaHub(id: 'items', title: 'Items', type: 'mixed', items: [movie, show]),
              ],
              onDeck: const [],
              name: 'Emma',
              toolbar: const SizedBox(),
              showToolbar: false,
              resolveClient: (_) => null,
              onPlay: (_) {},
              onDetails: (_) {},
              onResume: (_) {},
              onSidebar: () {},
              onToolbar: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      key.currentState!.requestContentFocus();
      await tester.pump();
      await focusFirstShelf(tester);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      final viewportTop = tester.getTopLeft(find.byKey(const ValueKey('kids-movie-shelf'))).dy;
      final previousBottom = tester
          .getBottomLeft(find.byKey(const ValueKey('movies:srv:movie'), skipOffstage: false))
          .dy;
      final selectedHeading = tester.getTopLeft(find.text(t.kidsShelf.showShelf)).dy;
      expect(previousBottom, lessThanOrEqualTo(viewportTop));
      expect(selectedHeading, greaterThanOrEqualTo(viewportTop));
      expect(selectedHeading - viewportTop, lessThan(20));
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(find.text(t.kidsShelf.movieShelf)).dy - viewportTop, lessThan(20));
      final order = kids.homeRowsFor('child')..removeWhere({'shows', 'worlds', 'movies'}.contains);
      await kids.setHomeOrder('child', ['shows', 'worlds', 'movies', ...order]);
      await tester.pumpAndSettle();
      key.currentState!.requestContentFocus();
      await tester.pumpAndSettle();
      for (final expected in ['kids-shelf:shows:srv:show', 'kids-world-0', 'kids-shelf:movies:srv:movie']) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expect(FocusManager.instance.primaryFocus?.debugLabel, expected);
      }
    });
  }

  for (final size in [const Size(320, 700), const Size(480, 850)]) {
    testWidgets('phone shelf at $size opens permitted content details', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      TvDetectionService.debugSetAppleTVOverride(size.width > 700);
      final safe = testMediaItem(
        id: 'safe',
        title: 'Adventure',
        serverId: 'srv',
        summary: 'A kind adventure.',
        artPath: '/art',
      ).copyWith(contentRating: 'G');
      final adult = safe.copyWith(id: 'adult', title: 'Restricted', contentRating: 'R');
      String? played, opened;
      await tester.pumpWidget(
        MaterialApp(
          theme: monoTheme(MonoPalette.lurokaKids),
          home: KidsMovieShelf(
            rows: [
              MediaHub(id: 'h', title: 'Movies', type: 'movie', items: [adult, safe]),
            ],
            onDeck: const [],
            name: 'Emma',
            toolbar: const SizedBox(),
            showToolbar: false,
            resolveClient: (_) => null,
            onPlay: (item) => played = item.id,
            onDetails: (item) => opened = item.id,
            onResume: (_) {},
            onSidebar: () {},
            onToolbar: () {},
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('kids-illustrated-header')), findsOneWidget);
      expect(find.byKey(const ValueKey('kids-cinematic-feature')), findsNothing);
      expect(find.text('Restricted'), findsNothing);
      await tester.tap(find.byKey(const ValueKey('movies:srv:safe')));
      expect(opened, 'safe');
      expect(played, isNull);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('TV leaves room for the first row and wraps long titles at large text sizes', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final item = testMediaItem(
      id: 'safe',
      title: 'A very long title for a wonderful television adventure',
      serverId: 'srv',
      summary: 'A long and exciting adventure for the whole family.',
      artPath: '/art',
    ).copyWith(contentRating: 'G');
    await tester.pumpWidget(
      MaterialApp(
        theme: monoTheme(MonoPalette.lurokaKids),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.6)),
          child: child!,
        ),
        home: KidsMovieShelf(
          rows: [
            MediaHub(id: 'h', title: 'Movies', type: 'movie', items: [item]),
          ],
          onDeck: const [],
          name: 'Emma',
          toolbar: const SizedBox(),
          showToolbar: false,
          resolveClient: (_) => null,
          onPlay: (_) {},
          onDetails: (_) {},
          onResume: (_) {},
          onSidebar: () {},
          onToolbar: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    final hero = tester.getRect(find.byKey(const ValueKey('kids-illustrated-header')));
    expect(find.byKey(const ValueKey('kids-shelf-filter-0')), findsNothing);
    expect(hero.height, lessThan(360));
    expect(tester.getBottomLeft(find.byKey(const ValueKey('movies:srv:safe'))).dy, lessThanOrEqualTo(656));
    expect(
      tester.widget<Text>(find.descendant(of: find.byType(PageView), matching: find.text(item.displayTitle))).maxLines,
      2,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('holding remote OK removes a Keep watching item without resuming playback', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final movie = testMediaItem(id: 'm', title: 'Friendly', serverId: 'srv').copyWith(contentRating: 'G');
    var resumed = false;
    final key = GlobalKey<KidsMovieShelfState>();
    await tester.pumpWidget(
      InputModeTracker(
        child: MaterialApp(
          theme: monoTheme(MonoPalette.lurokaKids),
          home: KidsMovieShelf(
            key: key,
            rows: [],
            onDeck: [movie],
            name: 'Emma',
            toolbar: const SizedBox(),
            showToolbar: false,
            resolveClient: (_) => null,
            onPlay: (_) {},
            onDetails: (_) {},
            onResume: (_) => resumed = true,
            onSidebar: () {},
            onToolbar: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    key.currentState!.requestContentFocus();
    await tester.pump();
    await focusFirstShelf(tester);
    await tester.pumpAndSettle();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
    await tester.pump(const Duration(milliseconds: 550));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.text(t.mediaMenu.removeFromContinueWatching), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(resumed, isFalse);
    expect(find.text(t.kidsHome.keepWatching), findsNothing);
    expect(find.text(t.kids.emptyHint), findsOneWidget);
  });

  testWidgets('legacy scenery cannot override the selected age layout', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: monoTheme(MonoPalette.lurokaKids),
        builder: (context, child) =>
            MediaQuery(data: MediaQuery.of(context).copyWith(disableAnimations: true), child: child!),
        home: KidsMovieShelf(
          rows: const [],
          onDeck: const [],
          name: 'Emma',
          toolbar: const SizedBox(),
          showToolbar: false,
          resolveClient: (_) => null,
          onPlay: (_) {},
          onDetails: (_) {},
          onResume: (_) {},
          onSidebar: () {},
          onToolbar: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    Finder image() => find.byWidgetPredicate(
      (widget) =>
          widget is Image &&
          widget.image is AssetImage &&
          (widget.image as AssetImage).assetName.endsWith('moonboat.webp'),
    );
    expect(image(), findsNothing);
    await kids.setChild('child', parentId: 'adult', maxAge: 7, quietScenery: true);
    await tester.pumpAndSettle();
    expect(image(), findsNothing);
    expect(kids.sceneFor('child'), 'Carousel');
    await kids.setPresentation('child', layout: 'Older kids');
    expect(kids.sceneFor('child'), 'Rooftops');
    await kids.setPresentation('child', scene: 'Moonrise');
    for (final layout in ['Little kids', 'Kids', 'Auto']) {
      await kids.setPresentation('child', layout: layout);
      expect(kids.sceneFor('child'), 'Carousel');
    }
    await kids.setChild('child', parentId: 'adult', maxAge: 12);
    expect(kids.sceneFor('child'), 'Moonrise');
  });
  for (final size in [const Size(320, 700), const Size(1024, 768), const Size(960, 540), const Size(1920, 1080)]) {
    testWidgets('Worlds rotates opening picks and remembers manual selection while loading at $size', (tester) async {
      await tester.runAsync(() => SettingsService.getInstance());
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      TvDetectionService.debugSetAppleTVOverride(size.aspectRatio > 1.5);
      final a = testMediaItem(id: 'a', serverId: 's', title: 'Dino').copyWith(
        year: 2025,
        contentRating: 'G',
        durationMs: 5460000,
        summary:
            'A young dinosaur sets out across a hidden valley to find the way home and discovers a new friend along the river. '
            'Together they follow the river past a waterfall and through the forest before the sun sets behind the mountains.',
      );
      final b = a.copyWith(id: 'b', title: 'The very long journey back to Dinosaur Island');
      final entries = [a, b];
      expect(kidsOpeningPick('test', entries), isNot(kidsOpeningPick('test', entries)));
      String? played;
      final header = GlobalKey();
      Future<void> render(bool loading) async {
        await tester.pumpWidget(
          MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: monoTheme(MonoPalette.lurokaKids).copyWith(platform: TargetPlatform.android),
            home: RepaintBoundary(
              key: header,
              child: WorldScreen(
                title: 'Dinosaurs',
                items: loading ? entries : [...entries, a.copyWith(id: 'c', kind: MediaKind.show, title: 'Third')],
                loading: loading,
                resolveClient: (_) => null,
                hideSpoiler: (_) => false,
                onAction: (item, _) => played = item.id,
                replay: true,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
      }

      await render(true);
      final description = find.textContaining('A young dinosaur');
      if (size.width == 960) {
        final scroll = find.byKey(const ValueKey('tv-synopsis-scroll'));
        expect(scroll, findsOneWidget);
        await tester.pump(const Duration(seconds: 3));
        await tester.pump(const Duration(milliseconds: 600));
        expect(tester.widget<SingleChildScrollView>(scroll).controller!.offset, greaterThan(0));
      }
      await tester.tap(description);
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(description).maxLines, isNull);
      await tester.tap(description);
      await tester.pumpAndSettle();
      expect(tester.getCenter(find.byTooltip('Play again')).dy, closeTo(tester.getCenter(find.text('Play')).dy, 2));
      if (Platform.environment['KIDS_HOME_SCREENSHOTS'] == '1') {
        await tester.runAsync(
          () => precacheImage(const AssetImage('assets/branding/worlds/5.webp'), header.currentContext!),
        );
        await tester.pumpAndSettle();
        await tester.runAsync(() async {
          final image = await (header.currentContext!.findRenderObject() as RenderRepaintBoundary).toImage();
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          await File('/tmp/opencode/world-header-${size.width.toInt()}.png').writeAsBytes(bytes!.buffer.asUint8List());
          image.dispose();
        });
      }
      await tester.tap(find.text('Play'));
      final first = played;
      await tester.tap(find.byTooltip('Next title'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Play'));
      expect(played, isNot(first));
      final chosen = played;
      await render(false);
      await tester.tap(find.text('Play'));
      expect(played, chosen);
      if (size.width == 1024) {
        await tester.tap(find.byTooltip(t.common.search));
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextField), 'third');
        await tester.pumpAndSettle();
        expect(find.text('Third'), findsOneWidget);
        expect(find.text('Dino'), findsNothing);
        await tester.tap(find.byTooltip(t.common.close));
        await tester.pumpAndSettle();
      }
      if (size.width == 320) {
        await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -450));
        await tester.pumpAndSettle();
      }
      expect(find.byType(KidsChoicePoster), findsWidgets);
      expect(find.descendant(of: find.byType(KidsChoicePoster), matching: find.byIcon(Icons.tv_rounded)), findsNothing);
      expect(tester.takeException(), isNull);
    });
    for (final scale in [1.0, 1.6]) {
      testWidgets('kids shelf at $size / $scale filters content and keeps actions reachable', (tester) async {
        await kids.setPresentation('child', scene: 'Carousel');
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final tv = size.aspectRatio > 1.5;
        TvDetectionService.debugSetAppleTVOverride(tv);
        final fire = tv && size.width == 960;
        if (fire) {
          DevicePerformance.debugReset(fireStickMode: true, override: VisualEffectsSetting.full);
          addTearDown(() => DevicePerformance.debugReset());
        }
        final movie = testMediaItem(
          id: 'movie',
          title: 'Friendly movie',
          serverId: 'server',
        ).copyWith(contentRating: 'G');
        final show = movie.copyWith(id: 'show', title: 'Friendly show', kind: MediaKind.show);
        final adult = show.copyWith(id: 'adult', title: 'Mature title', contentRating: 'TV-MA');
        final key = GlobalKey<KidsMovieShelfState>();
        final dock = GlobalKey<TvNavigationDockState>();
        String? selected;
        MediaKind? destination;
        final boundary = GlobalKey();
        await tester.pumpWidget(
          InputModeTracker(
            child: MaterialApp(
              theme: monoTheme(MonoPalette.lurokaKids).copyWith(platform: TargetPlatform.android),
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
                child: child!,
              ),
              home: RepaintBoundary(
                key: boundary,
                child: Scaffold(
                  body: Column(
                    children: [
                      if (tv)
                        TvNavigationDock(
                          key: dock,
                          tabs: NavigationTab.getVisibleTabs(
                            isOffline: false,
                          ).where((tab) => tab.id != NavigationTabId.settings).toList(),
                          selected: NavigationTabId.discover,
                          onSelected: (_) {},
                          onContent: () => key.currentState!.requestContentFocus(),
                          onWorlds: () => key.currentState!.openWorlds(),
                        ),
                      Expanded(
                        child: KidsMovieShelf(
                          key: key,
                          rows: [
                            MediaHub(
                              id: 'mixed',
                              title: 'Library',
                              type: 'mixed',
                              items: [
                                movie,
                                show,
                                adult,
                                movie.copyWith(id: '3', title: 'A very long adventure among the stars and the planets'),
                                movie.copyWith(id: '4', title: 'Panda'),
                                movie.copyWith(id: '5', title: 'The island'),
                                movie.copyWith(id: '6', title: 'Fireflies'),
                              ],
                            ),
                          ],
                          onDeck: [],
                          name: 'Emma',
                          onBrowse: (kind) => destination = kind,
                          toolbar: const SizedBox(),
                          showToolbar: false,
                          resolveClient: (_) => null,
                          onPlay: (item) => selected = item.id,
                          onDetails: (item) => selected = item.id,
                          onResume: (_) {},
                          onSidebar: () {},
                          onToolbar: () {},
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        if (scale == 1 && Platform.environment['KIDS_HOME_SCREENSHOTS'] == '1') {
          await tester.runAsync(
            () => Future.wait([
              for (var i = 4; i <= 11; i++)
                precacheImage(AssetImage('assets/branding/worlds/$i.webp'), boundary.currentContext!),
              for (final image in tester.widgetList<Image>(find.byType(Image)))
                precacheImage(image.image, boundary.currentContext!),
            ]),
          );
          await tester.pumpAndSettle();
          await tester.runAsync(() async {
            final image = await (boundary.currentContext!.findRenderObject() as RenderRepaintBoundary).toImage();
            final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
            await File(
              '/tmp/opencode/kids-reference-${size.width.toInt()}.png',
            ).writeAsBytes(bytes!.buffer.asUint8List());
            image.dispose();
          });
        }
        expect(find.byType(KidsAvatar), tv ? findsNothing : findsOneWidget);
        expect(find.text(t.kids.welcome(name: 'Emma')), tv ? findsNothing : findsOneWidget);
        expect(find.text(t.kids.featured), findsNothing);
        expect(find.text('Mature title'), findsNothing);
        if (!tv && size.shortestSide >= 600) {
          expect(find.byKey(const ValueKey('kids-shelf-filter-1')), findsNothing);
          expect(find.text(t.kidsUi.labelSeeAll), findsOneWidget);
        } else if (!tv) {
          await tester.tap(find.byKey(const ValueKey('kids-shelf-filter-1')));
          await tester.pumpAndSettle();
          expect(destination, MediaKind.show);
        }
        expect(find.byKey(const ValueKey('kids-carousel')), findsOneWidget);
        expect(find.text('Explore worlds'), findsOneWidget);
        final pager = tester.widget<PageView>(find.byKey(const ValueKey('kids-carousel'))).controller!;
        if (fire) {
          expect(DevicePerformance.isReduced, isTrue);
          final transforms = tester.widgetList<Transform>(
            find.descendant(of: find.byKey(const ValueKey('kids-carousel')), matching: find.byType(Transform)),
          );
          expect(transforms.any((t) => t.transform.entry(0, 1).abs() > .08), isTrue);
        }
        final start = pager.page!.round();
        if (tv) {
          expect(find.text('Worlds'), findsOneWidget);
          if (scale == 1) {
            expect(
              tester.getBottomLeft(find.byKey(const ValueKey('movies:server:movie'))).dy,
              lessThanOrEqualTo(size.height),
            );
          }
          dock.currentState!.focusActiveItem(target: NavigationTabId.kidsShows);
          await tester.pumpAndSettle();
          expect(find.byKey(const Key('tv_dock_selection_pill')), findsNothing);
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
          await tester.pumpAndSettle();
          expect(FocusManager.instance.primaryFocus?.debugLabel, 'tv_dock_worlds');
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
          await tester.pumpAndSettle();
          expect(FocusManager.instance.primaryFocus?.debugLabel, 'tv_dock_search');
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
          await tester.pumpAndSettle();
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
          await tester.pump();
          expect(FocusManager.instance.primaryFocus?.debugLabel, 'kids-story-play');
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
          if (fire) {
            await tester.pump();
            await tester.pump(const Duration(milliseconds: 220));
            expect(pager.page!, greaterThan(start));
            expect(pager.page!, lessThan(start + 1));
          }
          await tester.pumpAndSettle();
          await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        } else {
          final carousel = find.byKey(const ValueKey('kids-carousel'));
          await tester.drag(carousel, Offset(size.width > 700 ? -245 : -175, 0));
          await tester.pumpAndSettle();
          await tester.tap(carousel);
        }
        await tester.pump();
        expect(pager.page!.round(), start + 1);
        expect(selected, ['movie', 'show', '3', '4', '5', '6'][(start + 1) % 6]);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      });
    }
  }
}
