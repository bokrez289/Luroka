import 'dart:io';
import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:luroka/widgets/media_context_menu.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:luroka/providers/catalog_sources_provider.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/focus/input_mode_tracker.dart';
import 'package:luroka/focus/locked_hub_controller.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/home_layout.dart';
import 'package:luroka/media/home_taste.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/media_hub.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_rating.dart';
import 'package:luroka/media/show_episode_state.dart';
import 'package:luroka/utils/external_ids.dart';
import 'package:luroka/services/device_performance.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/services/upcoming_episodes_loader.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:luroka/widgets/backdrop_scrim.dart';
import 'package:luroka/widgets/home_dashboard.dart';
import 'package:luroka/widgets/mobile_home_carousel.dart';
import 'package:luroka/widgets/optimized_media_image.dart';
import 'package:luroka/widgets/cycling_media_backdrop.dart';
import 'package:luroka/widgets/hub_section.dart';
import 'package:luroka/widgets/media_card.dart';
import 'package:luroka/widgets/media_rating_badge.dart';
import 'package:luroka/widgets/studio_card.dart';
import 'package:luroka/widgets/luroka_mark.dart';
import 'package:luroka/widgets/tv_screen_insets.dart';
import 'package:luroka/widgets/tv_edge_menu.dart';

import '../test_helpers/media_items.dart';
import '../test_helpers/prefs.dart';

MediaItem movie(String id, String title) =>
    testMediaItem(id: id, backend: MediaBackend.plex, kind: MediaKind.movie, title: title).copyWith(
      year: 2026,
      durationMs: 7200000,
      rating: 8.4,
      contentRating: 'PG-13',
      genres: ['Adventure'],
      summary: 'The synopsis for $title.',
    );

MediaHub shelf(String id, List<MediaItem> items) => MediaHub(id: id, title: id, type: 'movie', items: items);

class _HomeScores extends CatalogSourcesProvider {
  final ids = <String?>[];
  final ready = Completer<void>();

  @override
  Future<List<MediaRatingSource>> imdbRatingsForCatalogItem(CatalogItem item) async {
    ids.add(item.ids.imdb);
    await ready.future;
    return const [MediaRatingSource(source: 'imdb', value: 7.3)];
  }
}

void main() {
  setUpAll(() async {
    LocaleSettings.setLocaleSync(AppLocale.en);
    await (FontLoader('Inter')..addFont(rootBundle.load('assets/fonts/Inter-Regular.ttf'))).load();
  });
  setUp(() async {
    resetSharedPreferencesForTest();
    await SettingsService.getInstance();
    // Classic navigation starts on the info button, not on the thumbnail rail.
    await SettingsService.instance.write(SettingsService.tvSpotlightStyle, TvSpotlightStyle.classic);
    DevicePerformance.debugReset();
  });
  tearDown(() {
    TvDetectionService.debugSetAppleTVOverride(null);
    DevicePerformance.debugReset();
  });

  final a = movie('a', 'The quiet horizon');
  final b = movie('b', 'Beyond the blue');
  final episode =
      testMediaItem(
        id: 'episode',
        backend: MediaBackend.plex,
        kind: MediaKind.episode,
        title: 'The secret revealed',
      ).copyWith(
        grandparentTitle: 'The long journey',
        parentIndex: 2,
        index: 4,
        summary: 'An episode-specific synopsis.',
        durationMs: 2700000,
        viewOffsetMs: 900000,
        artPath: 'episode-art',
        grandparentArtPath: 'series-art',
      );

  Future<GlobalKey<HomeDashboardState>> mount(
    WidgetTester tester, {
    GlobalKey<HomeDashboardState>? dashboardKey,
    CatalogSourcesProvider? scores,
    Size size = const Size(1280, 720),
    bool tv = true,
    double textScale = 1,
    bool light = false,
    bool showFeature = true,
    List<MediaHub>? rows,
    List<MediaItem> trendingItems = const [],
    List<MediaItem>? onDeck,
    HomeSpotlightSource spotlightSource = HomeSpotlightSource.trending,
    List<HomeViewingSignal> viewingSignals = const [],
    bool featureLoading = false,
    ValueChanged<MediaItem>? onPlay,
    ValueChanged<MediaItem>? onDetails,
    ValueChanged<MediaItem>? onResume,
    ValueChanged<MediaItem>? onStudioTap,
    Future<List<MediaItem>> Function(String)? lookupStudio,
    VoidCallback? onReadyRequests,
    VoidCallback? onSidebar,
    bool tvShell = false,
    bool showToolbar = true,
    bool reduceMotion = false,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    TvDetectionService.debugSetAppleTVOverride(tv);
    final key = dashboardKey ?? GlobalKey<HomeDashboardState>();
    final theme = monoTheme(light ? MonoPalette.light : MonoPalette.dark);
    await tester.pumpWidget(
      InputModeTracker(
        child: MaterialApp(
          theme: theme,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale), disableAnimations: reduceMotion),
            child: child!,
          ),
          home: TvEdgeMenuRegion(
            child: ChangeNotifierProvider<CatalogSourcesProvider?>.value(
              value: scores,
              child: RepaintBoundary(
                key: const ValueKey('dashboard_preview'),
                child: TvScreenInsets(
                  child: Column(
                    children: [
                      if (tvShell) const SizedBox(height: 72),
                      Expanded(
                        child: HomeDashboard(
                          key: key,
                          showToolbar: showToolbar,
                          rows:
                              rows ??
                              [
                                shelf('Movie night', [a, b]),
                                MediaHub(
                                  id: homeContinueWatchingId,
                                  title: t.discover.continueWatching,
                                  type: 'mixed',
                                  items: [episode],
                                ),
                              ],
                          onDeck: onDeck ?? [episode],
                          trendingItems: trendingItems,
                          spotlightSource: spotlightSource,
                          viewingSignals: viewingSignals,
                          featureLoading: featureLoading,
                          toolbar: const Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(Icons.tune_rounded),
                              SizedBox(width: 24),
                              Icon(Icons.account_circle_outlined),
                            ],
                          ),
                          focusMemory: HubFocusMemory(),
                          resolveClient: (_) => null,
                          onPlay: onPlay ?? (_) {},
                          onDetails: onDetails ?? (_) {},
                          onResume: onResume ?? (_) {},
                          onStudioTap: onStudioTap,
                          lookupStudio: lookupStudio == null ? null : (key, _) => lookupStudio(key),
                          onReadyRequests: onReadyRequests,
                          onSidebar: onSidebar ?? () {},
                          onToolbar: () {},
                          onRefresh: (_) {},
                          onRemoveFromContinueWatching: () {},
                          loadMoreItems: (_) => null,
                          showFeature: showFeature,
                        ),
                      ),
                    ],
                  ),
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

  testWidgets('TV Home fills ratings on unfocused posters and omits series runtime', (tester) async {
    final scores = _HomeScores();
    addTearDown(scores.dispose);
    await SettingsService.instance.write(SettingsService.posterDetails, true);
    final show = b.copyWith(
      kind: MediaKind.show,
      raw: {
        'ProviderIds': {'Imdb': 'tt1234567'},
      },
    );
    await mount(
      tester,
      scores: scores,
      showFeature: false,
      onDeck: [],
      rows: [
        shelf('New', [a, show]),
      ],
    );
    final other = find.byType(MediaCard).at(1);
    Finder inPoster(String label) => find.descendant(of: other, matching: find.text(label));
    expect(inPoster('2026'), findsOneWidget);
    expect(inPoster('8.4'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 350));
    expect(scores.ids, ['tt1234567']);
    scores.ready.complete();
    await tester.pumpAndSettle();
    expect(inPoster('7.3'), findsOneWidget);
    expect(inPoster('8.4'), findsNothing);
  });

  for (final tv in [false, true]) {
    testWidgets('${tv ? 'TV' : 'phone'} ready requests shortcut follows Continue Watching', (tester) async {
      var opened = false;
      final key = await mount(
        tester,
        tv: tv,
        size: tv ? const Size(1280, 900) : const Size(430, 1000),
        showFeature: false,
        onReadyRequests: () => opened = true,
        rows: [
          MediaHub(id: homeContinueWatchingId, title: t.discover.continueWatching, type: 'mixed', items: [episode]),
          shelf('Trending This Week', [a, b]),
        ],
      );
      final shortcut = find.text(t.seerr.readyToWatch);
      if (tv) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        key.currentState!.requestContentFocus();
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expect(FocusManager.instance.primaryFocus?.debugLabel, 'home_seerr_ready');
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
      } else {
        await tester.ensureVisible(shortcut);
        expect(
          tester.getTopLeft(shortcut).dy,
          greaterThan(tester.getTopLeft(find.text(t.discover.continueWatching)).dy),
        );
        expect(tester.getTopLeft(shortcut).dy, lessThan(tester.getTopLeft(find.text('Trending This Week')).dy));
        await tester.tap(shortcut);
      }
      expect(opened, isTrue);
    });

    testWidgets('${tv ? 'TV' : 'phone'} Next Up cards expose progress removal', (tester) async {
      await mount(
        tester,
        tv: tv,
        size: tv ? const Size(1280, 720) : const Size(400, 800),
        showFeature: false,
        onDeck: [],
        rows: [
          MediaHub(id: homeNextUpId, title: 'Next Up', type: 'episode', items: [episode]),
        ],
      );
      final menus = tester.widgetList<MediaContextMenu>(find.byType(MediaContextMenu));
      expect(menus.where((menu) => menu.item == episode && menu.isInContinueWatching), isNotEmpty);
    });
    testWidgets(
      'upcoming artwork shows the air date and ${tv ? 'only episode numbers with Poster Details' : 'keeps names on phones'}',
      (tester) async {
        if (tv) await SettingsService.instance.write(SettingsService.posterDetails, false);
        final semantics = tester.ensureSemantics();
        final show = testMediaItem(
          id: 'show',
          backend: MediaBackend.plex,
          kind: MediaKind.show,
          title: 'A show',
        ).copyWith(serverId: 'server', summary: 'The series premise.');
        final tomorrow = DateTime.now().add(const Duration(days: 1));
        const episodeTitle = 'A new episode with a long title that does not fit under this poster';
        final loader = UpcomingEpisodesLoader(
          fetchSchedule: (_) async => (
            ids: const ExternalIds(imdb: 'tt123'),
            schedule: ShowSchedule(
              episodes: [ScheduledEpisode(season: 2, number: 3, title: episodeTitle, released: tomorrow)],
            ),
          ),
        );
        final upcoming = await loader.load(enabled: true, shows: [show]);
        final key = await mount(
          tester,
          tv: tv,
          showToolbar: !tv,
          size: tv ? const Size(1280, 720) : const Size(400, 800),
          showFeature: false,
          onDeck: [],
          rows: [MediaHub(id: homeUpcomingEpisodesId, title: 'Upcoming episodes', type: 'episode', items: upcoming)],
        );
        final card = find.byType(MediaCard).first;
        Finder inside(Finder matching) => find.descendant(of: card, matching: matching);
        final title = inside(find.text('A show'));
        final episodeName = inside(find.textContaining(episodeTitle));
        final episodeInfo = inside(find.text('S2 E3'));
        final airDate = inside(find.textContaining('Tomorrow'));
        expect(airDate, findsOneWidget);
        final label = tester.getSemantics(card).getSemanticsData().label;
        expect(label, contains('Tomorrow'));
        expect(label, contains('A show'));
        expect(label, contains(episodeTitle));
        if (tv) {
          expect(title, findsNothing);
          expect(episodeName, findsNothing);
          expect(episodeInfo, findsNothing);
          expect(tester.getTopLeft(airDate).dy - tester.getTopLeft(card).dy, lessThan(24));
          expect(find.text('The series premise.'), findsOneWidget);

          await SettingsService.instance.write(SettingsService.posterDetails, true);
          await tester.pumpAndSettle();
          expect(title, findsNothing);
          expect(episodeInfo, findsOneWidget);
          expect(tester.getBottomLeft(episodeInfo).dy, lessThan(tester.getTopLeft(airDate).dy));
          expect(tester.getBottomLeft(airDate).dy, lessThanOrEqualTo(720));

          key.currentState!.requestContentFocus();
          await tester.pumpAndSettle();
          expect(title, findsNothing);
          expect(episodeName, findsNothing);
          expect(find.text('A show'), findsOneWidget);
          expect(find.text(episodeTitle), findsOneWidget);
          await SettingsService.instance.write(SettingsService.hideSpoilers, true);
          // Discover rebuilds HomeDashboard when this preference changes.
          tester.element(find.byType(HomeDashboard)).markNeedsBuild();
          await tester.pumpAndSettle();
          expect(find.text(episodeTitle), findsNothing);
          expect(episodeInfo, findsOneWidget);
          expect(airDate, findsOneWidget);
        } else {
          expect(title, findsOneWidget);
          expect(episodeName, findsOneWidget);
        }
        expect(tester.takeException(), isNull);
        semantics.dispose();
      },
    );
  }

  testWidgets('a same-day release has one TV poster with the episode range and count', (tester) async {
    await SettingsService.instance.write(SettingsService.posterDetails, false);
    final show = MediaItem.plex(id: 'murders', kind: MediaKind.show, title: 'Only Murders', serverId: 'server');
    final now = DateTime.now();
    final day = DateTime(now.year, now.month, now.day);
    final loader = UpcomingEpisodesLoader(
      now: () => now,
      fetchSchedule: (_) async => (
        ids: const ExternalIds(imdb: 'tt1'),
        schedule: ShowSchedule(
          episodes: [
            ScheduledEpisode(season: 6, number: 1, released: day),
            ScheduledEpisode(season: 6, number: 2, released: day.add(const Duration(hours: 8))),
          ],
        ),
      ),
    );
    final items = await loader.load(enabled: true, shows: [show]);
    expect(items, hasLength(1));
    await mount(
      tester,
      tv: true,
      showFeature: false,
      onDeck: const [],
      rows: [MediaHub(id: homeUpcomingEpisodesId, title: 'Upcoming episodes', type: 'episode', items: items)],
    );
    expect(find.text('Today'), findsNWidgets(2));
    expect(find.textContaining('S6 E1–E2  ·  2 episodes'), findsOneWidget);
    final count = find.descendant(of: find.byType(MediaCard), matching: find.text('2 episodes'));
    expect(count, findsOneWidget);
    expect(tester.getRect(find.byType(MediaCard)).contains(tester.getCenter(count)), isTrue);
    await SettingsService.instance.write(SettingsService.posterDetails, true);
    await tester.pumpAndSettle();
    expect(count, findsOneWidget);
    expect(tester.getBottomLeft(count).dy, lessThan(tester.getTopLeft(find.text('S6 E1–E2')).dy));
  });

  String text(WidgetTester tester, String key) =>
      tester.widget<Text>(find.byKey(ValueKey(key), skipOffstage: false)).data!;

  testWidgets('Google TV poster size changes at every step even with the shelf height cap', (tester) async {
    await mount(
      tester,
      size: const Size(960, 540),
      tv: true,
      showFeature: false,
      rows: [shelf('recent', List.generate(12, (i) => movie('$i', 'Movie $i')))],
    );
    expect(SettingsService.instance.read(SettingsService.homePosterSize), 3);
    var previous = 0.0;
    for (var density = 1; density <= 5; density++) {
      await SettingsService.instance.write(SettingsService.homePosterSize, density);
      await tester.pumpAndSettle();
      final card = tester.widget<MediaCard>(find.byType(MediaCard).first);
      expect(card.width, greaterThan(previous), reason: 'density $density should visibly enlarge posters');
      previous = card.width!;
      expect(tester.takeException(), isNull);
    }
    await SettingsService.instance.write(SettingsService.libraryDensity, 1);
    await tester.pumpAndSettle();
    expect(
      tester.widget<MediaCard>(find.byType(MediaCard).first).width,
      previous,
      reason: 'Home poster size is independent of the library grid',
    );
  });

  for (final (size, margin, scale) in [
    (const Size(780, 400), 0, 1.0),
    (const Size(960, 540), 8, 1.3),
    (const Size(1280, 720), 0, 1.0),
    (const Size(1920, 1080), 4, 1.0),
    (const Size(3840, 2160), 0, 1.0),
  ]) {
    testWidgets('TV shelves fit the safe viewport at $size and all card sizes', (tester) async {
      final settings = SettingsService.instance;
      await settings.write(SettingsService.tvScreenMargin, margin);
      final key = await mount(
        tester,
        size: size,
        tvShell: true,
        showToolbar: false,
        textScale: scale,
        showFeature: false,
        rows: [
          MediaHub(id: homeContinueWatchingId, title: 'Continue Watching', type: 'episode', items: [episode]),
          shelf('Movies', [a, b]),
        ],
      );
      key.currentState!.requestContentFocus();
      await tester.pumpAndSettle();
      for (final landscape in [true, false]) {
        await settings.write(SettingsService.homeEpisodeThumbnails, landscape);
        for (final details in [false, true]) {
          await settings.write(SettingsService.posterDetails, details);
          var previous = 0.0;
          for (var density = 1; density <= 5; density++) {
            await settings.write(SettingsService.homePosterSize, density);
            await tester.pumpAndSettle();
            final card = find.byType(MediaCard).first;
            final height = tester.widget<MediaCard>(card).height!;
            expect(height, greaterThan(previous), reason: 'landscape=$landscape details=$details density=$density');
            previous = height;
            final bottom = tester.getBottomLeft(find.byType(HomeDashboard)).dy;
            final cue = find.byKey(const ValueKey('home_next_shelf_cue'));
            expect(tester.getBottomLeft(cue).dy, lessThan(bottom - 4));
            expect(tester.getBottomLeft(card).dy, lessThan(tester.getTopLeft(cue).dy));
            if (landscape || details) {
              final caption = find.byKey(const ValueKey('tv_continue_details_caption'));
              final limit = tester.getTopLeft(cue).dy;
              expect(tester.getBottomLeft(caption).dy, lessThan(limit));
            }
            expect(tester.takeException(), isNull);
          }
        }
      }
    });
  }

  testWidgets('TV focus follows the row as the preview changes between wide, studio, and portrait cards', (
    tester,
  ) async {
    await SettingsService.instance.write(SettingsService.posterDetails, false);
    final studio = testMediaItem(
      id: 'a24',
      kind: MediaKind.collection,
      title: 'A24',
    ).copyWith(raw: const {'customStudio': 'a24'});
    final key = await mount(
      tester,
      size: const Size(960, 540),
      tvShell: true,
      showToolbar: false,
      showFeature: false,
      rows: [
        MediaHub(id: homeContinueWatchingId, title: 'Continue Watching', type: 'episode', items: [episode]),
        MediaHub(id: homeStudiosId, title: 'Studios', type: 'studio', items: [studio]),
        shelf('Films', [a, b]),
        shelf('Shows', [b]),
      ],
    );
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    final caption = find.byKey(const ValueKey('tv_continue_details_caption'));
    final cue = find.byKey(const ValueKey('home_next_shelf_cue'));
    final gap = tester.getTopLeft(cue).dy - tester.getBottomLeft(caption).dy;
    expect(gap, inInclusiveRange(6, 26));
    for (final (direction, title) in [
      (LogicalKeyboardKey.arrowDown, 'Studios'),
      (LogicalKeyboardKey.arrowDown, 'Films'),
      (LogicalKeyboardKey.arrowDown, 'Shows'),
      (LogicalKeyboardKey.arrowUp, 'Films'),
      (LogicalKeyboardKey.arrowUp, 'Studios'),
      (LogicalKeyboardKey.arrowUp, 'Continue Watching'),
    ]) {
      await tester.sendKeyEvent(direction);
      await tester.pumpAndSettle();
      final viewport = tester.getRect(find.byKey(const ValueKey('custom_home_dashboard')));
      final row = find.descendant(of: find.byType(HubSection), matching: find.text(title));
      expect(tester.getTopLeft(row).dy, inInclusiveRange(viewport.top, viewport.top + 26), reason: title);
    }
  });

  testWidgets('TV Home poster details keep artwork size and unwatched count badge', (tester) async {
    await SettingsService.instance.write(SettingsService.posterDetails, false);
    final show = testMediaItem(
      id: 'show',
      backend: MediaBackend.plex,
      kind: MediaKind.show,
      title: 'A notably long television show title',
      year: 2020,
    ).copyWith(leafCount: 187, viewedLeafCount: 0);
    await mount(
      tester,
      showFeature: false,
      onDeck: [],
      rows: [
        shelf('Recently added', [show]),
      ],
    );
    final before = tester.widget<MediaCard>(find.byType(MediaCard).first);
    await SettingsService.instance.write(SettingsService.showUnwatchedCount, true);
    await SettingsService.instance.write(SettingsService.posterDetails, true);
    await tester.pumpAndSettle();
    final after = tester.widget<MediaCard>(find.byType(MediaCard).first);
    expect(after.width, before.width);
    expect(after.height, before.height);
    expect(after.tvHomeDetails, isTrue);
    expect(after.cinemaArtwork, isTrue);
    expect(after.showPosterDetails, isTrue);
    final title = tester.widget<Text>(find.text('A notably long television show title').last);
    expect(title.maxLines, 1);
    expect(find.text('187 unwatched episodes'), findsNothing);
    expect(find.text('187'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final (size, density, textScale) in [
    (const Size(960, 540), 3, 1.0),
    (const Size(960, 540), 5, 1.0),
    (const Size(1280, 720), 1, 1.0),
    (const Size(1280, 720), 5, 1.3),
    (const Size(1920, 1080), 5, 1.0),
  ]) {
    testWidgets('TV Home shows full poster details and only the focused header at $size density $density', (
      tester,
    ) async {
      final settings = SettingsService.instance;
      await settings.write(SettingsService.posterDetails, true);
      await settings.write(SettingsService.homeHeroSize, HomeHeroSize.compact);
      await settings.write(SettingsService.homePosterSize, density);
      final key = await mount(
        tester,
        size: size,
        textScale: textScale,
        tvShell: true,
        rows: [
          MediaHub(id: homeContinueWatchingId, title: 'Continue Watching', type: 'episode', items: [episode]),
          shelf('TV Shows', [b]),
          shelf('Movies', [a]),
        ],
      );
      key.currentState!.requestContentFocus();
      await tester.pumpAndSettle();
      for (final next in ['TV Shows', 'Movies']) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        final viewport = tester.getRect(find.byKey(const ValueKey('custom_home_dashboard')));
        final cue = find.byKey(const ValueKey('home_next_shelf_cue'));
        expect(find.descendant(of: cue, matching: find.text(next)), findsOneWidget);
        expect(tester.getTopLeft(cue).dy, greaterThanOrEqualTo(viewport.bottom));
        expect(tester.getBottomLeft(cue).dy, lessThanOrEqualTo(size.height));
        expect(tester.getTopLeft(find.text(next).first).dy, greaterThanOrEqualTo(viewport.bottom));
        if (next == 'TV Shows') {
          final caption = find.byKey(const ValueKey('tv_continue_details_caption'));
          expect(tester.widget<Text>(caption).data, contains('30 min'));
          expect(tester.getBottomLeft(caption).dy, lessThanOrEqualTo(viewport.bottom - 4));
        } else {
          expect(FocusManager.instance.primaryFocus?.debugLabel, 'hub_TV Shows');
        }
        expect(tester.takeException(), isNull);
      }
    });
  }

  testWidgets('TV Home reveals a clipped poster title while the remote stays on it', (tester) async {
    DevicePerformance.debugReset(autoReduced: true);
    await SettingsService.instance.write(SettingsService.posterDetails, true);
    final title = List.filled(8, 'A very long movie title').join(' ');
    final key = await mount(
      tester,
      size: const Size(960, 540),
      showFeature: false,
      rows: [
        shelf('Recently added', [movie('long', title), b]),
      ],
    );
    final scroll = find.byKey(const ValueKey('tv-poster-title-scroll'));
    final previewScroll = find.byKey(const ValueKey('home_browse_title_scroll'));
    expect(key.currentState!.requestContentFocus(), isTrue);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(scroll, findsNothing);
    expect(previewScroll, findsNothing);
    await tester.pump(const Duration(milliseconds: 1500));
    expect(scroll, findsOneWidget);
    expect(previewScroll, findsOneWidget);

    await SettingsService.instance.write(SettingsService.visualEffects, VisualEffectsSetting.reduced);
    await tester.pump();
    expect(scroll, findsOneWidget);
    expect(previewScroll, findsNothing);
    await SettingsService.instance.write(SettingsService.visualEffects, VisualEffectsSetting.auto);
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    expect(scroll, findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(scroll, findsNothing);
    expect(previewScroll, findsNothing);
    await tester.pump(const Duration(seconds: 5));
    expect(previewScroll, findsNothing);
    expect(find.text(title), findsOneWidget);
  });

  testWidgets('pending trends do not flash a recently added title as the featured recommendation', (tester) async {
    await mount(
      tester,
      featureLoading: true,
      rows: [
        shelf('Recently added', [a]),
      ],
    );
    expect(find.byKey(const ValueKey('home_feature_loading')), findsOneWidget);
    expect(find.text('Recently added'), findsOneWidget);
  });

  testWidgets('inserting a shelf above the focused movie keeps its row under the preview', (tester) async {
    final movies = shelf('Movies', [a, b]);
    final key = await mount(tester, rows: [movies], showFeature: false);
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    await mount(
      tester,
      dashboardKey: key,
      rows: [
        shelf('New', [a]),
        movies,
      ],
      showFeature: false,
    );
    final viewport = tester.getRect(find.byKey(const ValueKey('custom_home_dashboard')));
    expect(viewport.contains(tester.getCenter(find.text('Movies'))), isTrue);
    expect(text(tester, 'home_browse_title'), b.title);
  });

  testWidgets('late trending content cannot stack its hero below a focused studio preview', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final rows = [
      MediaHub(id: homeStudiosId, title: 'Studios', type: 'studio', items: [movie('studio', 'Disney')]),
    ];
    final key = GlobalKey<HomeDashboardState>();
    final trends = ValueNotifier<List<MediaItem>>([]);
    addTearDown(trends.dispose);
    await tester.pumpWidget(
      InputModeTracker(
        child: MaterialApp(
          theme: monoTheme(MonoPalette.dark),
          home: ValueListenableBuilder<List<MediaItem>>(
            valueListenable: trends,
            builder: (_, items, _) => HomeDashboard(
              key: key,
              rows: rows,
              onDeck: const [],
              trendingItems: items,
              featureLoading: items.isEmpty,
              toolbar: const SizedBox(),
              focusMemory: HubFocusMemory(),
              resolveClient: (_) => null,
              onPlay: (_) {},
              onDetails: (_) {},
              onResume: (_) {},
              onSidebar: () {},
              onToolbar: () {},
              onRefresh: (_) {},
              onRemoveFromContinueWatching: () {},
              loadMoreItems: (_) => null,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(key.currentState!.requestContentFocus(), isTrue);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('home_feature_loading')), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('home_browse_description')), findsOneWidget);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'hub_custom_studios');
    trends.value = [a];
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('home_browse_description')), findsOneWidget);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'hub_custom_studios');
    expect(find.byKey(const ValueKey('home_feature_billboard')), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('home_feature_billboard')), findsOneWidget);
    expect(find.byKey(const ValueKey('home_browse_description')), findsNothing);
  });

  testWidgets('TV defaults to landscape progress cards but keeps Recently Added posters', (tester) async {
    final plexEpisode = episode.copyWith(thumbPath: '/episode-still', grandparentThumbPath: '/show-poster');
    await mount(
      tester,
      rows: [
        MediaHub(id: 'tv.recentlyadded', title: 'Recently Added in Anime', type: 'episode', items: [plexEpisode]),
        MediaHub(id: homeContinueWatchingId, title: 'Continue Watching', type: 'episode', items: [plexEpisode]),
      ],
    );
    final recent = tester
        .widgetList<HubSection>(find.byType(HubSection))
        .firstWhere((row) => row.hub.id == 'tv.recentlyadded');
    expect(plexEpisode.posterThumb(mode: recent.episodePosterModeOverride!), '/show-poster');
    expect(plexEpisode.usesWideAspectRatio(recent.episodePosterModeOverride!), isFalse);
    await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -500));
    await tester.pumpAndSettle();
    final continuing = tester
        .widgetList<HubSection>(find.byType(HubSection))
        .firstWhere((row) => row.hub.id == homeContinueWatchingId);
    expect(continuing.forceWideCards, isTrue);
    expect(plexEpisode.posterThumb(mode: continuing.episodePosterModeOverride!), '/episode-still');
  });

  testWidgets('Continue Watching and Next Up change card formats independently', (tester) async {
    await SettingsService.instance.write(SettingsService.homeEpisodeThumbnails, false);
    final item = episode.copyWith(thumbPath: '/episode-still', grandparentThumbPath: '/show-poster');
    await mount(
      tester,
      rows: [
        MediaHub(id: homeContinueWatchingId, title: 'Continue Watching', type: 'episode', items: [item]),
        MediaHub(id: homeNextUpId, title: 'Next Up', type: 'episode', items: [item]),
      ],
    );
    final row = tester
        .widgetList<HubSection>(find.byType(HubSection))
        .firstWhere((row) => row.hub.id == homeContinueWatchingId);
    expect(item.posterThumb(mode: row.episodePosterModeOverride!), '/show-poster');
    await tester.drag(find.byType(CustomScrollView).first, const Offset(0, -500));
    await tester.pumpAndSettle();
    HubSection next() =>
        tester.widgetList<HubSection>(find.byType(HubSection)).firstWhere((row) => row.hub.id == homeNextUpId);
    expect(next().forceWideCards, isTrue);
    await SettingsService.instance.write(SettingsService.tvNextUpLandscape, false);
    await tester.pumpAndSettle();
    expect(next().forceWideCards, isFalse);
  });

  for (final style in [TvSpotlightStyle.expand, TvSpotlightStyle.cinemaFlow]) {
    testWidgets('TV $style keeps the fifth Spotlight in view and restores its focus', (tester) async {
      await SettingsService.instance.write(SettingsService.tvSpotlightStyle, style);
      MediaItem? played;
      MediaItem? details;
      final key = await mount(
        tester,
        size: const Size(960, 540),
        tvShell: true,
        showToolbar: false,
        trendingItems: [for (var i = 0; i < 7; i++) movie('feature$i', 'Film $i')],
        onPlay: (item) => played = item,
        onDetails: (item) => details = item,
      );
      key.currentState!.requestContentFocus();
      await tester.pumpAndSettle();
      Future<void> press(LogicalKeyboardKey key) async {
        await tester.sendKeyEvent(key);
        await tester.pumpAndSettle();
      }

      Rect card(int i) => tester.getRect(find.byKey(ValueKey('spotlight-card-$i')));
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'spotlight_rail');
      await press(LogicalKeyboardKey.arrowRight);
      await press(LogicalKeyboardKey.arrowRight);
      final anchor = card(2);
      await press(LogicalKeyboardKey.arrowRight);
      await press(LogicalKeyboardKey.arrowRight);
      expect(card(4).left, closeTo(anchor.left, 1));
      expect(card(4).width, greaterThan(card(5).width));
      if (style == TvSpotlightStyle.cinemaFlow) {
        expect(card(4).width / card(4).height, closeTo(16 / 9, .01));
        expect(card(5).width / card(5).height, closeTo(16 / 9, .01));
        expect(card(4).width / card(5).width, closeTo(1.3, .01));
        expect(find.text('5 / 7'), findsNothing);
      } else {
        expect(
          card(4).width / tester.getSize(find.byKey(const ValueKey('spotlight-expand'))).width,
          inInclusiveRange(.58, .65),
        );
        expect(find.textContaining(t.dashboard.featured), findsNothing);
      }
      expect(card(5).right, lessThan(960));
      expect(text(tester, 'home_preview_title'), 'Film 4');
      await press(LogicalKeyboardKey.select);
      expect(details?.id, 'feature4');
      details = null;
      await press(LogicalKeyboardKey.arrowDown);
      await press(LogicalKeyboardKey.select);
      expect(details?.id, 'feature4');
      expect(played, isNull);
      await press(LogicalKeyboardKey.arrowDown);
      await press(LogicalKeyboardKey.arrowUp);
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'spotlight_rail');
      await press(LogicalKeyboardKey.arrowRight);
      await press(LogicalKeyboardKey.arrowRight);
      expect(card(6).left, greaterThan(anchor.left));
      await press(LogicalKeyboardKey.arrowRight);
      expect(text(tester, 'home_preview_title'), 'Film 0');
      await press(LogicalKeyboardKey.arrowLeft);
      expect(text(tester, 'home_preview_title'), 'Film 6');
      for (var i = 0; i < 5; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pump(const Duration(milliseconds: 45));
      }
      await tester.pumpAndSettle();
      expect(text(tester, 'home_preview_title'), 'Film 4');
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'spotlight_rail');
      await tester.pump(const Duration(seconds: 26));
      await tester.pumpAndSettle();
      expect(text(tester, 'home_preview_title'), 'Film 5');
      await press(LogicalKeyboardKey.select);
      expect(details?.id, 'feature5');
    });
  }

  testWidgets('Classic after Flow accepts dock entry, Details, arrows, shelf return and Back', (tester) async {
    await SettingsService.instance.write(SettingsService.tvSpotlightStyle, TvSpotlightStyle.cinemaFlow);
    MediaItem? played, opened;
    var back = false;
    final key = await mount(
      tester,
      tvShell: true,
      showToolbar: false,
      trendingItems: [a, b],
      onPlay: (item) => played = item,
      onDetails: (item) => opened = item,
      onSidebar: () => back = true,
    );
    Future<void> press(LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
    }

    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    await press(LogicalKeyboardKey.arrowDown);
    await press(LogicalKeyboardKey.arrowDown);
    await SettingsService.instance.write(SettingsService.tvSpotlightStyle, TvSpotlightStyle.classic);
    await tester.pumpAndSettle();
    key.currentState!.requestContentFocus(fromDock: true);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'dashboard_details');
    await press(LogicalKeyboardKey.select);
    expect(played, isNull);
    expect(opened?.id, a.id);
    await press(LogicalKeyboardKey.arrowRight);
    await press(LogicalKeyboardKey.select);
    expect(text(tester, 'home_preview_title'), b.title);
    await press(LogicalKeyboardKey.arrowRight);
    await press(LogicalKeyboardKey.select);
    expect(text(tester, 'home_preview_title'), a.title);
    await press(LogicalKeyboardKey.arrowDown);
    await press(LogicalKeyboardKey.arrowUp);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'dashboard_details');
    await press(LogicalKeyboardKey.escape);
    expect(back, isTrue);
  });

  testWidgets('TV Spotlight changes style without losing focus or changing landscape card identity', (tester) async {
    final key = await mount(
      tester,
      size: const Size(960, 540),
      tvShell: true,
      reduceMotion: true,
      rows: [
        MediaHub(id: homeContinueWatchingId, title: 'Continue Watching', type: 'episode', items: [episode]),
        shelf('Movies', [a, b]),
      ],
    );
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('immersive-cinema')), findsOneWidget);
    final card = find.byType(MediaCard).first;
    expect(tester.getBottomLeft(card).dy, lessThanOrEqualTo(540));
    final width = tester.getSize(card).width;
    final focus = FocusManager.instance.primaryFocus;
    await SettingsService.instance.write(SettingsService.tvLivingSpotlight, true);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('living-spotlight')), findsOneWidget);
    expect(FocusManager.instance.primaryFocus, focus);
    expect(tester.getSize(card).width, width);
    expect(tester.getCenter(find.byKey(const ValueKey('home_live_details'))).dx, closeTo(480, 1));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(tester.getSize(card).width, closeTo(width, 1));
    expect(tester.widget<MediaCard>(card).cardShapeOverride, CardShape.wide);
  });

  for (final size in [const Size(960, 540), const Size(1280, 720), const Size(1920, 1080), const Size(3840, 2160)]) {
    testWidgets('active poster artwork fits fully inside the safe TV viewport at $size', (tester) async {
      final key = await mount(tester, size: size, tvShell: true);
      key.currentState!.requestContentFocus();
      await tester.pumpAndSettle();
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'dashboard_details');
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      final viewport = tester.getRect(find.byType(CustomScrollView));
      final first = tester.getRect(find.byType(MediaCard).first);
      expect(first.bottom, lessThanOrEqualTo(viewport.bottom - 4));
      expect(first.top, greaterThanOrEqualTo(viewport.top));
      expect(first.bottom, lessThan(size.height * 0.97));
      expect(tester.takeException(), isNull);
    });
  }

  for (final size in [const Size(960, 540), const Size(780, 400)]) {
    testWidgets('TV browse keeps the next shelf fully readable at $size', (tester) async {
      await SettingsService.instance.write(SettingsService.posterDetails, false);
      final key = await mount(
        tester,
        size: size,
        tvShell: true,
        rows: [
          shelf('Movies', [a, b]),
          shelf('TV Shows', [b]),
          shelf('More Movies', [a]),
        ],
      );
      key.currentState!.requestContentFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      final cue = find.byKey(const ValueKey('home_next_shelf_cue'));
      expect(find.descendant(of: cue, matching: find.text('TV Shows')), findsOneWidget);
      expect(find.descendant(of: cue, matching: find.byIcon(Icons.keyboard_arrow_down_rounded)), findsOneWidget);
      expect(find.text('1 / 2'), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(find.text('2 / 2'), findsOneWidget);
      expect(tester.getBottomLeft(find.byType(MediaCard).first).dy, lessThan(tester.getTopLeft(cue).dy));
      expect(tester.getBottomLeft(cue).dy, lessThanOrEqualTo(size.height));

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'hub_TV Shows');
      expect(find.descendant(of: cue, matching: find.text('More Movies')), findsOneWidget);
    });
  }

  testWidgets('cinematic Home opens on a large billboard above unboxed shelves', (tester) async {
    await mount(tester);
    expect(text(tester, 'home_preview_title'), a.title);
    expect(tester.widget<CustomScrollView>(find.byType(CustomScrollView)).paintOrder, SliverPaintOrder.lastIsTop);
    expect(text(tester, 'home_preview_summary'), a.summary);
    expect(text(tester, 'home_preview_metadata'), contains('2026'));
    expect(find.descendant(of: find.byType(MediaCard), matching: find.text('8.4')), findsNWidgets(2));
    expect(find.text('8.4'), findsNWidgets(3));
    expect(find.text(t.dashboard.jumpBackIn), findsNothing);
    expect(tester.widgetList<HubSection>(find.byType(HubSection)).every((hub) => !hub.showHeaderIcon), isTrue);
    expect(
      tester
          .widgetList<MediaCard>(find.byType(MediaCard))
          .where((card) => card.item is MediaItem && (card.item as MediaItem).kind == MediaKind.movie)
          .every((card) => card.cinemaArtwork),
      isTrue,
    );
    expect(tester.takeException(), isNull);
    final preview = Platform.environment['PLEZY_DASHBOARD_PREVIEW'];
    if (preview != null) {
      final boundary = tester.renderObject<RenderRepaintBoundary>(find.byKey(const ValueKey('dashboard_preview')));
      await tester.runAsync(() async {
        final image = await boundary.toImage(pixelRatio: 1);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        await File(preview).writeAsBytes(bytes!.buffer.asUint8List());
        image.dispose();
      });
    }
  });

  testWidgets('idle spotlight rotates, pauses on input and hidden tabs, and retains the session selection', (
    tester,
  ) async {
    await SettingsService.instance.write(SettingsService.homeSpotlightInterval, 12);
    final key = await mount(tester, trendingItems: [a, b]);
    final first = text(tester, 'home_preview_title');
    await tester.pump(const Duration(seconds: 13));
    await tester.pump(const Duration(milliseconds: 400));
    expect(text(tester, 'home_preview_title'), isNot(first));
    final second = text(tester, 'home_preview_title');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump(const Duration(seconds: 13));
    expect(text(tester, 'home_preview_title'), second);
    key.currentState!.setPreviewActive(false);
    await tester.pump(const Duration(seconds: 40));
    expect(text(tester, 'home_preview_title'), second);
    key.currentState!.setPreviewActive(true);
    await tester.pump(const Duration(seconds: 26));
    await tester.pump(const Duration(milliseconds: 400));
    expect(text(tester, 'home_preview_title'), first);
    final navigator = Navigator.of(tester.element(find.byType(HomeDashboard)));
    unawaited(navigator.push(MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('Detail page')))));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 40));
    navigator.pop();
    await tester.pumpAndSettle();
    expect(text(tester, 'home_preview_title'), first);
    await tester.pump(const Duration(seconds: 26));
    await tester.pump(const Duration(milliseconds: 400));
    expect(text(tester, 'home_preview_title'), second);
    await SettingsService.instance.write(SettingsService.homeSpotlightAutoRotate, false);
    await tester.pump(const Duration(seconds: 40));
    expect(text(tester, 'home_preview_title'), second);
  });

  testWidgets('weekly library trends take billboard priority and actions keep the real library identity', (
    tester,
  ) async {
    MediaItem? opened;
    final trending = b.copyWith(serverId: 'real-server', libraryId: 'real-library');
    await mount(tester, trendingItems: [trending], onDetails: (item) => opened = item);
    expect(text(tester, 'home_preview_title'), b.title);
    expect(find.text(t.lurokaDiscovery.weeklyLibrary), findsOneWidget);
    await tester.tap(find.byTooltip(t.mediaMenu.viewDetails));
    expect(opened?.id, b.id);
    expect(opened?.serverId, 'real-server');
    expect(opened?.libraryId, 'real-library');
    expect(tester.takeException(), isNull);
  });

  testWidgets('a featured library show opens details and preserves its server identity', (tester) async {
    MediaItem? opened;
    final show = b.copyWith(kind: MediaKind.show, serverId: 'real-server', libraryId: 'series');
    await mount(tester, trendingItems: [show], onDetails: (item) => opened = item);
    await tester.tap(find.byTooltip(t.mediaMenu.viewDetails));
    expect(opened?.kind, MediaKind.show);
    expect(opened?.serverId, 'real-server');
  });

  testWidgets('studio tiles activate their browser callback with the remote without opening a collection', (
    tester,
  ) async {
    MediaItem? selected;
    final studio = MediaItem(
      id: 'a24',
      backend: MediaBackend.plex,
      kind: MediaKind.collection,
      title: 'A24',
      raw: const {'customStudio': 'a24'},
    );
    final key = await mount(
      tester,
      rows: [
        MediaHub(
          id: homeStudiosId,
          title: t.studios.title,
          type: 'studio',
          items: [
            studio.copyWith(id: 'other', title: 'Other', raw: const {'customStudio': 'other'}),
            studio,
          ],
        ),
      ],
      onStudioTap: (item) => selected = item,
    );
    expect(find.byType(StudioCard), findsNWidgets(2));
    expect(find.byType(MediaCard), findsNothing);
    expect(key.currentState!.focusStudio('removed'), isFalse);
    expect(key.currentState!.focusStudio('a24'), isTrue);
    await tester.pumpAndSettle();
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(selected?.raw?['customStudio'], 'a24');
  });

  testWidgets('a settled studio shows a static poster stack without listing titles and respects Reduce Motion', (
    tester,
  ) async {
    final requests = <String>[];
    final studio = testMediaItem(
      id: 'a24',
      kind: MediaKind.collection,
      title: 'A24',
    ).copyWith(raw: const {'customStudio': 'a24'});
    await mount(
      tester,
      showFeature: false,
      reduceMotion: true,
      rows: [
        MediaHub(id: homeStudiosId, title: t.studios.title, type: 'studio', items: [studio]),
      ],
      lookupStudio: (key) async {
        requests.add(key);
        return [for (var i = 1; i <= 3; i++) movie('studio-$i', 'Sample $i').copyWith(thumbPath: '/posters/$i')];
      },
    );
    await tester.pump(const Duration(milliseconds: 220));
    await tester.pumpAndSettle();
    final stack = find.byKey(const ValueKey('home_studio_poster_stack'));
    expect(find.descendant(of: stack, matching: find.byType(OptimizedMediaImage)), findsNWidgets(3));
    final fade = find.ancestor(of: stack, matching: find.byType(TweenAnimationBuilder<double>));
    expect(tester.widget<TweenAnimationBuilder<double>>(fade).duration, Duration.zero);
    expect(find.text('Sample 1'), findsNothing);
    expect(find.text(t.showSchedule.inLibrary), findsNothing);
    expect(find.text(t.studios.exploreStudio(name: 'A24')), findsOneWidget);
    final size = tester.getSize(find.byType(StudioCard));
    expect(size.aspectRatio, closeTo(1.4, .05));
    await SettingsService.instance.write(SettingsService.posterDetails, true);
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(StudioCard)), size);
    expect(find.byKey(const ValueKey('home_studio_ambient_wash')), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    expect(requests, ['a24']);
  });

  for (final style in TvSpotlightStyle.values) {
    testWidgets('$style scrolls long descriptions and fits four progress cards above the next cue', (tester) async {
      await SettingsService.instance.write(SettingsService.tvSpotlightStyle, style);
      await SettingsService.instance.write(SettingsService.gridSpacing, GridSpacing.tight);
      final feature = a.copyWith(
        title: 'Chimney Town: Frozen in Time',
        summary: 'An opening sentence. ${'A much longer description. ' * 35}',
      );
      final key = await mount(
        tester,
        size: const Size(960, 540),
        tvShell: true,
        showToolbar: false,
        trendingItems: [feature, b],
        rows: [
          MediaHub(
            id: homeContinueWatchingId,
            title: 'Continue Watching',
            type: 'episode',
            items: List.generate(7, (i) => episode.copyWith(id: '$i', grandparentId: 'show$i')),
          ),
          shelf('Films', [feature]),
        ],
      );
      key.currentState!.requestContentFocus();
      await tester.pumpAndSettle();
      final summary = find.byKey(const ValueKey('home_preview_summary'));
      expect(find.text(t.common.play), findsNothing);
      expect(find.text(t.mediaMenu.viewDetails), findsNothing);
      expect(find.byTooltip(t.mediaMenu.viewDetails), findsOneWidget);
      final title = find.byKey(const ValueKey('home_preview_title'));
      final paragraph = tester.renderObject<RenderParagraph>(title);
      final boxes = paragraph.getBoxesForSelection(TextSelection(baseOffset: 0, extentOffset: feature.title!.length));
      expect(boxes.last.bottom, lessThanOrEqualTo(paragraph.size.height + 1));
      final label = tester.widget<Text>(summary);
      expect(label.data, feature.summary);
      expect(find.byKey(const ValueKey('tv-synopsis-scroll')), findsOneWidget);
      final position = tester.getTopLeft(summary);
      await tester.pump(const Duration(seconds: 3));
      await tester.pump(const Duration(seconds: 2));
      expect(tester.getTopLeft(summary).dy, lessThan(position.dy));
      final cards = find.byType(MediaCard);
      final cue = find.byKey(const ValueKey('home_next_shelf_cue'));
      expect(find.descendant(of: cue, matching: find.text('Films')), findsOneWidget);
      expect(tester.getSize(cards.first).width, greaterThan(190));
      expect(tester.getBottomRight(cards.at(3)).dx, lessThanOrEqualTo(924));
      expect(tester.getBottomRight(cards.at(3)).dy, lessThan(tester.getTopLeft(cue).dy));
      expect(find.byType(HubSection), findsOneWidget);
      expect(find.descendant(of: find.byType(HubSection).first, matching: find.byType(LurokaMark)), findsOneWidget);
    });
  }

  testWidgets('D-pad focus leaves the curated billboard stable while its actions stay on the billboard', (
    tester,
  ) async {
    MediaItem? played;
    MediaItem? details;
    final key = await mount(tester, onPlay: (item) => played = item, onDetails: (item) => details = item);
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'hub_Movie night');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(text(tester, 'home_browse_title'), b.title);
    expect(text(tester, 'home_browse_summary'), b.summary);
    expect(find.byKey(const ValueKey('home_feature_billboard')), findsNothing);
    expect(played, isNull);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'dashboard_details');
    expect(text(tester, 'home_preview_title'), a.title);
    expect(text(tester, 'home_preview_summary'), a.summary);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(played, isNull);
    expect(details?.globalKey, a.globalKey);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'hub_Movie night');
  });

  testWidgets('focusing Continue Watching shows its preview without stacking the billboard', (tester) async {
    final key = await mount(tester);
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'hub_$homeContinueWatchingId');
    expect(find.byKey(const ValueKey('home_feature_billboard')), findsNothing);
    expect(
      tester.getBottomLeft(find.byKey(const ValueKey('home_browse_summary'))).dy,
      lessThanOrEqualTo(tester.getTopLeft(find.byType(CustomScrollView)).dy),
    );
  });

  testWidgets('TV browse preview uses about 49 percent of the available Home height', (tester) async {
    await mount(tester, showFeature: false, size: const Size(1280, 720));
    final preview = tester.getSize(find.byKey(const ValueKey('home_browse_description'))).height;
    final home = tester.getSize(find.byType(HomeDashboard)).height;
    expect(preview / home, closeTo(.49, .01));
  });

  testWidgets('desktop Home pins its toolbar above the browsing preview', (tester) async {
    PlatformDetector.debugSetIsDesktopOSOverride(true);
    addTearDown(() => PlatformDetector.debugSetIsDesktopOSOverride(null));
    final key = await mount(tester, size: const Size(1280, 720));
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('home_browse_description')), findsOneWidget);
    final toolbar = find.byIcon(Icons.tune_rounded);
    expect(toolbar, findsOneWidget);
    expect(tester.getTopLeft(toolbar).dy, lessThan(52));
    expect(
      tester.getTopLeft(find.byKey(const ValueKey('home_browse_title'))).dy,
      greaterThan(tester.getBottomLeft(toolbar).dy),
    );
  });

  testWidgets('TV browse tries the movie logo and keeps readable text if it cannot load', (tester) async {
    await mount(
      tester,
      rows: [
        shelf('Movies', [a.copyWith(clearLogoPath: '/missing/logo')]),
      ],
      showFeature: false,
    );
    final preview = find.byKey(const ValueKey('home_browse_description'));
    final logo = find.descendant(of: preview, matching: find.byType(ClearLogoImage));
    expect(tester.widget<ClearLogoImage>(logo).logoPath, '/missing/logo');
    expect(find.descendant(of: logo, matching: find.text(a.title!)), findsOneWidget);
    expect(text(tester, 'home_browse_title'), a.title);
  });

  testWidgets('TV Home uses cinematic artwork, a logo and a four-line synopsis', (tester) async {
    final title = a.copyWith(
      clearLogoPath: '/movie/logo',
      artPath: '/movie/backdrop',
      thumbPath: '/movie/poster',
      backgroundSquarePath: '/movie/square',
      summary: List.filled(14, 'A long story unfolds on the coast.').join(' '),
    );
    final size = const Size(1920, 1080);
    final key = await mount(
      tester,
      size: size,
      rows: [
        shelf('Movies', [title, b]),
        shelf('TV Shows', [b]),
      ],
      showFeature: false,
      reduceMotion: true,
    );
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    final preview = find.byKey(const ValueKey('home_browse_description'));
    final summary = find.byKey(const ValueKey('home_browse_summary'));
    final backdrop = find.descendant(of: preview, matching: find.byType(CyclingMediaBackdrop));
    final logo = find.descendant(of: preview, matching: find.byType(OptimizedMediaImage));

    expect(tester.getSize(preview).height, closeTo(size.height * .49, .1));
    expect(tester.widget<Text>(summary).maxLines, 4);
    expect(tester.getBottomLeft(summary).dy, lessThan(tester.getBottomLeft(preview).dy));
    expect(tester.getSize(backdrop).width, closeTo(size.width * .66, .1));
    expect(tester.widget<CyclingMediaBackdrop>(backdrop).onArtworkSample, isNotNull);
    expect(tester.widget<CyclingMediaBackdrop>(backdrop).imagePaths, ['/movie/backdrop']);
    expect(tester.widget<CyclingMediaBackdrop>(backdrop).landscapeOnly, isTrue);
    expect(logo, findsOneWidget);
  });

  testWidgets('bright and colorful Home art gets less shading away from the synopsis', (tester) async {
    await mount(
      tester,
      rows: [
        shelf('Movies', [a]),
      ],
      showFeature: false,
    );
    final preview = find.byKey(const ValueKey('home_browse_description'));
    final backdrop = find.descendant(of: preview, matching: find.byType(CyclingMediaBackdrop));
    final onSample = tester.widget<CyclingMediaBackdrop>(backdrop).onArtworkSample!;
    List<LinearGradient> scrims() => tester
        .widgetList<BackdropScrim>(find.descendant(of: preview, matching: find.byType(BackdropScrim)))
        .map((widget) => widget.gradient)
        .toList();

    const tint = Color(0xff99854a);
    onSample((tint: tint, upperTint: tint, lowerTint: tint, brightness: .6, chroma: .04));
    await tester.pump();
    final muted = scrims();
    onSample((tint: tint, upperTint: tint, lowerTint: tint, brightness: .6, chroma: .35));
    await tester.pump();
    final colorful = scrims();

    expect(colorful.first.colors.take(4), orderedEquals(muted.first.colors.take(4)));
    expect(colorful.first.colors[3].a, closeTo(.69, .001));
    expect(colorful.first.colors[4].a, lessThan(muted.first.colors[4].a));
    expect(colorful.first.colors[4].a, lessThan(.03));
    expect(colorful.first.colors.last.a, 0);
    expect(colorful.last.colors[2].a, lessThan(muted.last.colors[2].a));
    expect(colorful.last.colors[2].a, lessThan(.05));
    expect(colorful.last.colors.last, muted.last.colors.last);
    final base = colorful.last.colors.last;
    final middle = colorful.first.colors[1];
    expect(colorful.first.colors.first.a, 1);
    expect(colorful.first.colors.first.computeLuminance(), lessThan(middle.computeLuminance()));
    final shelfTint = colorful.last.colors[3];
    expect(colorful.last.stops![3], lessThan(.86));
    expect((middle.r - base.r).abs(), lessThan(.06));
    expect(shelfTint.a, closeTo(.74, .001));
    expect(shelfTint.withValues(alpha: 1), isNot(base));
  });

  for (final reduceMotion in [false, true]) {
    testWidgets('TV synopsis waits, scrolls once and resets on focus change (Reduce Motion: $reduceMotion)', (
      tester,
    ) async {
      final long = a.copyWith(summary: List.filled(14, 'A long story unfolds on the coast.').join(' '));
      final key = await mount(
        tester,
        rows: [
          shelf('Movies', [long, b]),
        ],
        showFeature: false,
        reduceMotion: reduceMotion,
      );
      key.currentState!.requestContentFocus();
      await tester.pumpAndSettle();
      final scroll = find.byKey(const ValueKey('home_browse_synopsis_scroll'));
      if (reduceMotion) {
        expect(scroll, findsNothing);
        return;
      }
      final controller = tester.widget<SingleChildScrollView>(scroll).controller!;
      await tester.pump(const Duration(seconds: 2));
      expect(controller.offset, 0);
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
      expect(controller.offset, greaterThan(0));
      await tester.pump(const Duration(minutes: 1));
      expect(controller.offset, controller.position.maxScrollExtent);
      await tester.pump(const Duration(seconds: 3));
      expect(controller.offset, controller.position.maxScrollExtent);
      await tester.pump(const Duration(seconds: 2));
      expect(controller.offset, 0);
      await tester.pump(const Duration(seconds: 10));
      expect(controller.offset, 0);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(scroll, findsNothing);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pumpAndSettle();
      expect(tester.widget<SingleChildScrollView>(scroll).controller!.offset, 0);
    });
  }

  for (final light in [false, true]) {
    testWidgets('TV browse keeps the ${light ? 'light' : 'dark'} theme fade and skips generic episode titles', (
      tester,
    ) async {
      final key = await mount(
        tester,
        light: light,
        showFeature: false,
        rows: [
          MediaHub(
            id: homeContinueWatchingId,
            title: t.discover.continueWatching,
            type: 'episode',
            items: [
              episode.copyWith(title: 'Episode #2.4'),
              episode.copyWith(id: 'numbered-episode', title: '${episode.grandparentTitle} - S02E04'),
              episode.copyWith(id: 'named-episode'),
            ],
          ),
        ],
      );
      key.currentState!.requestContentFocus();
      await tester.pumpAndSettle();
      final preview = find.byKey(const ValueKey('home_browse_description'));
      final subtitle = find.byKey(const ValueKey('home_browse_episode_title'));
      expect(subtitle, findsNothing);
      expect(text(tester, 'home_browse_metadata'), contains(t.dashboard.episodeLabel(season: 2, episode: 4)));
      final theme = Theme.of(tester.element(preview));
      final scrims = tester
          .widgetList<BackdropScrim>(find.descendant(of: preview, matching: find.byType(BackdropScrim)))
          .map((widget) => widget.gradient)
          .toList();
      expect(scrims[0].colors.first, theme.scaffoldBackgroundColor);
      expect(scrims[0].colors[1].a, 1);
      expect(scrims[0].colors[2].a, closeTo(light ? .94 : .86, .001));
      expect(scrims[0].colors[4].a, lessThanOrEqualTo(.10));
      expect(scrims[1].colors[2].a, lessThan(.88));
      expect(scrims[1].colors.last, theme.scaffoldBackgroundColor);
      final backdrop = find.descendant(of: preview, matching: find.byType(CyclingMediaBackdrop));
      expect(tester.getBottomLeft(backdrop).dy, greaterThan(tester.getBottomLeft(preview).dy));

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(subtitle, findsNothing);
      expect(text(tester, 'home_browse_metadata'), contains(t.dashboard.episodeLabel(season: 2, episode: 4)));
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(subtitle).data, episode.title);
    });
  }

  testWidgets('TV browse preview shows episode details without revealing spoilers', (tester) async {
    final enriched = episode.copyWith(
      title: 'The hidden chapter',
      genres: ['Drama', 'Mystery'],
      directors: ['A Director'],
      durationMs: 3600000,
      viewOffsetMs: 600000,
      ratings: const [
        MediaRatingSource(source: 'imdb', value: 8.4),
        MediaRatingSource(source: 'audience', value: 10),
        MediaRatingSource(source: 'rottenTomatoesCritic', value: 9),
      ],
    );
    final key = await mount(
      tester,
      rows: [
        MediaHub(id: homeContinueWatchingId, title: t.discover.continueWatching, type: 'episode', items: [enriched]),
      ],
    );
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(find.text('The hidden chapter'), findsWidgets);
    expect(find.textContaining('Drama   ·   Mystery'), findsWidgets);
    expect(find.textContaining('A Director'), findsOneWidget);
    final ratings = tester.widget<InlineRatingBadges>(find.byKey(const ValueKey('home_browse_ratings')));
    expect(ratings.ratings.map((rating) => rating.source), ['imdb', 'rottenTomatoesCritic']);
    expect(find.text('8.4'), findsOneWidget);
    expect(text(tester, 'home_browse_metadata'), contains('Ends at'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Details targets the billboard episode rather than its series', (tester) async {
    MediaItem? selected;
    final key = await mount(
      tester,
      rows: [
        MediaHub(id: homeContinueWatchingId, title: t.discover.continueWatching, type: 'episode', items: [episode]),
      ],
      onDetails: (item) => selected = item,
    );
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    expect(text(tester, 'home_preview_title'), episode.grandparentTitle);
    expect(text(tester, 'home_preview_episode'), contains('S2 · E4'));
    expect(text(tester, 'home_preview_episode'), contains(episode.title!));
    expect(text(tester, 'home_preview_summary'), episode.summary);
    expect(text(tester, 'home_preview_metadata'), contains('30 min left'));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(selected?.globalKey, episode.globalKey);
    expect(selected?.viewOffsetMs, episode.viewOffsetMs);
  });

  for (final tv in [false, true]) {
    testWidgets('${tv ? 'TV' : 'phone'} personal Spotlight targets the actual episode', (tester) async {
      final resume = episode.copyWith(serverId: 'server', grandparentId: 'series');
      MediaItem? selected;
      final key = await mount(
        tester,
        tv: tv,
        size: tv ? const Size(1280, 720) : const Size(390, 844),
        rows: [
          MediaHub(id: homeContinueWatchingId, title: t.discover.continueWatching, type: 'episode', items: [resume]),
        ],
        onDeck: [resume],
        spotlightSource: HomeSpotlightSource.forYou,
        onResume: tv ? null : (item) => selected = item,
        onDetails: tv ? (item) => selected = item : null,
      );
      if (tv) {
        expect(text(tester, 'home_preview_title'), resume.grandparentTitle);
        expect(find.text(t.discover.continueWatching), findsWidgets);
        key.currentState!.requestContentFocus();
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      } else {
        expect(find.text(t.discover.continueWatching), findsWidgets);
        await tester.tap(find.byKey(ValueKey('mobile_feature_open_${resume.globalKey}')));
      }
      await tester.pumpAndSettle();
      expect(selected?.globalKey, resume.globalKey);
      expect(selected?.viewOffsetMs, resume.viewOffsetMs);
      expect(tester.takeException(), isNull);
    });
  }

  for (final tv in [false, true]) {
    testWidgets('${tv ? 'TV' : 'phone'} Spotlight explains and opens a local taste match', (tester) async {
      final watched1 = movie('watched1', 'Watched One').copyWith(serverId: 'server', viewCount: 1, genres: ['Mystery']);
      final watched2 = movie('watched2', 'Watched Two').copyWith(serverId: 'server', viewCount: 1, genres: ['Mystery']);
      final other = movie('other', 'Other').copyWith(serverId: 'server', viewCount: 0, genres: ['Comedy']);
      final match = movie('match', 'Mystery Match').copyWith(serverId: 'server', viewCount: 0, genres: ['Mystery']);
      MediaItem? played;
      final key = await mount(
        tester,
        tv: tv,
        size: tv ? const Size(1280, 720) : const Size(390, 844),
        rows: [
          shelf('watch-history-visible', [watched1, watched2]),
          shelf('library.movies.recent', [other, match]),
        ],
        onDeck: const [],
        spotlightSource: HomeSpotlightSource.forYou,
        viewingSignals: const [
          (serverId: 'server', itemId: 'watched1', durationMs: 360000, episode: false),
          (serverId: 'server', itemId: 'watched2', durationMs: 360000, episode: false),
        ],
        onPlay: tv ? null : (item) => played = item,
        onDetails: tv ? (item) => played = item : null,
      );
      expect(find.text(t.homeLayout.spotlightInspired), findsWidgets);
      if (tv) {
        expect(text(tester, 'home_preview_title'), 'Mystery Match');
        key.currentState!.requestContentFocus();
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      } else {
        await tester.tap(find.byKey(ValueKey('mobile_feature_open_${match.globalKey}')));
      }
      expect(played?.globalKey, match.globalKey);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('personal phone Spotlight does not expose a protected episode title or art', (tester) async {
    await SettingsService.instance.write(SettingsService.hideSpoilers, true);
    final protected = episode.copyWith(
      serverId: 'server',
      grandparentId: 'series',
      grandparentTitle: null,
      thumbPath: 'secret-episode-poster',
      grandparentThumbPath: null,
    );
    await mount(
      tester,
      tv: false,
      size: const Size(390, 844),
      rows: [
        MediaHub(id: homeContinueWatchingId, title: t.discover.continueWatching, type: 'episode', items: [protected]),
      ],
      onDeck: [protected],
      spotlightSource: HomeSpotlightSource.forYou,
    );
    final hero = find.byType(MobileHomeCarousel);
    expect(find.descendant(of: hero, matching: find.text(t.dashboard.episodeFallback)), findsOneWidget);
    final images = tester.widgetList<OptimizedMediaImage>(
      find.descendant(of: hero, matching: find.byType(OptimizedMediaImage)),
    );
    expect(images.any((image) => image.imagePath == 'secret-episode-poster'), isFalse);
    expect(tester.takeException(), isNull);
  });

  testWidgets('spoiler preference masks episode title, synopsis and episode artwork', (tester) async {
    await SettingsService.instance.write(SettingsService.hideSpoilers, true);
    await mount(
      tester,
      rows: [
        shelf('Episodes', [episode]),
      ],
    );
    await tester.pump(const Duration(milliseconds: 240));
    expect(text(tester, 'home_preview_episode'), 'S2 · E4');
    expect(text(tester, 'home_preview_summary'), t.dashboard.spoilerHidden);
    final image = tester.widget<CyclingMediaBackdrop>(find.byType(CyclingMediaBackdrop));
    expect(image.imagePaths, isNot(contains('episode-art')));
    expect(image.imagePaths, contains('series-art'));
  });

  testWidgets('a protected episode without a series name cannot expose its title in the preview heading', (
    tester,
  ) async {
    await SettingsService.instance.write(SettingsService.hideSpoilers, true);
    await mount(
      tester,
      rows: [
        shelf('Episodes', [episode.copyWith(grandparentTitle: null)]),
      ],
    );
    expect(text(tester, 'home_preview_title'), t.dashboard.episodeFallback);
  });

  testWidgets('mouse hover leaves the billboard alone and does not steal keyboard focus', (tester) async {
    final key = await mount(tester);
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    final originalFocus = FocusManager.instance.primaryFocus;
    final mouse = await tester.createGesture(kind: ui.PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    addTearDown(mouse.removePointer);
    final card = find.byType(MediaCard).at(1);
    await mouse.moveTo(tester.getCenter(card));
    await tester.pumpAndSettle();
    expect(text(tester, 'home_preview_title'), a.title);
    expect(FocusManager.instance.primaryFocus, same(originalFocus));
  });

  for (final light in [false, true]) {
    testWidgets('small phone with large text fits ${light ? 'light' : 'dark'} cinematic Home', (tester) async {
      await mount(tester, size: const Size(320, 640), tv: false, textScale: 1.5, light: light);
      expect(find.byType(MobileHomeCarousel), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  for (final (size, markSize) in [(const Size(320, 640), 16.0), (const Size(1024, 1366), 20.0)]) {
    testWidgets('Home fits branded translated shelf headings at $size', (tester) async {
      const title = 'Kürzlich zur Filmsammlung hinzugefügt';
      await mount(
        tester,
        size: size,
        tv: false,
        textScale: 1.5,
        showFeature: false,
        rows: [
          shelf(title, [a, b]),
          MediaHub(id: homeStudiosId, title: t.studios.title, type: 'studio', items: [movie('studio', 'Disney')]),
        ],
      );
      for (final label in [title, t.studios.title]) {
        final heading = find.widgetWithText(MobileShelfHeading, label);
        final icon = find.descendant(of: heading, matching: find.byType(LurokaMark));
        final mark = tester.widget<LurokaMark>(icon);
        expect(mark.size, markSize);
        expect(mark.color, Theme.of(tester.element(heading)).colorScheme.primary);
        expect(tester.getRect(icon).right, lessThan(tester.getRect(find.text(label).first).left));
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('the phone hero and toolbar scroll away so later shelves use the full viewport', (tester) async {
    await mount(
      tester,
      size: const Size(390, 844),
      tv: false,
      rows: [
        for (var i = 0; i < 8; i++) shelf('Shelf $i', [a, b, movie('third-$i', 'Another title')]),
      ],
    );
    final scroll = find.byKey(const PageStorageKey('mobile_home_scroll'));
    final header = find.byKey(const ValueKey('mobile_home_header'));
    expect(tester.getTopLeft(header).dy, greaterThanOrEqualTo(0));
    final firstCard = tester.getSize(find.byType(MediaCard).first);
    expect(firstCard.width, greaterThan(130), reason: 'phone shelves show wider cards with a next-card peek');
    await tester.drag(scroll, const Offset(0, -1100));
    await tester.pumpAndSettle();
    expect(header.hitTestable(), findsNothing);
    expect(find.byType(HubSection).hitTestable(), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('mobile Home resets shelf positions and scrolls to the top', (tester) async {
    final key = await mount(
      tester,
      size: const Size(390, 844),
      tv: false,
      showFeature: false,
      rows: [
        for (var i = 0; i < 8; i++) shelf('Shelf $i', [for (var j = 0; j < 12; j++) movie('$i-$j', 'Title $i-$j')]),
      ],
    );
    final shelfList = find.descendant(of: find.byType(HubSection).first, matching: find.byType(ListView));
    await tester.drag(shelfList, const Offset(-600, 0));
    await tester.pumpAndSettle();
    final controller = tester.widget<ListView>(shelfList).controller!;
    expect(controller.offset, greaterThan(0));
    key.currentState!.resetMobileShelves();
    await tester.pumpAndSettle();
    expect(controller.offset, 0);
    final homeScroll = find.byKey(const PageStorageKey('mobile_home_scroll'));
    await tester.drag(homeScroll, const Offset(0, -1100));
    await tester.pumpAndSettle();
    final vertical = tester.widget<CustomScrollView>(homeScroll).controller!;
    expect(vertical.offset, greaterThan(0));
    key.currentState!.scrollToTop();
    await tester.pumpAndSettle();
    expect(vertical.offset, 0);
  });

  testWidgets('TV without Spotlight enters the first row', (tester) async {
    final key = await mount(tester, showFeature: false);
    expect(key.currentState!.requestContentFocus(), isTrue);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'hub_Movie night');
    expect(find.byKey(const ValueKey('home_feature_billboard')), findsNothing);
    expect(find.byKey(const ValueKey('home_browse_description')), findsOneWidget);
    expect(text(tester, 'home_browse_title'), a.title);
  });

  testWidgets('TV Back from Browse All realigns the originating Home shelf', (tester) async {
    await SettingsService.instance.write(SettingsService.posterDetails, true);
    final cartoons = List.generate(15, (i) => movie('cartoon-$i', 'Cartoon $i'));
    final key = await mount(
      tester,
      size: const Size(960, 540),
      tvShell: true,
      showToolbar: false,
      rows: [
        shelf('Movies', [a]),
        shelf('Anime', [b]),
        MediaHub(id: 'shows', title: 'Recently Added in Cartoons', type: 'show', items: cartoons, more: true),
        shelf('Asian', [a]),
      ],
    );
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    for (final direction in [
      ...List.filled(3, LogicalKeyboardKey.arrowDown),
      ...List.filled(cartoons.length, LogicalKeyboardKey.arrowRight),
    ]) {
      await tester.sendKeyEvent(direction);
      await tester.pumpAndSettle();
    }
    final header = find.text('Recently Added in Cartoons').first;
    final before = tester.getTopLeft(header);
    final position = Scrollable.of(tester.element(header), axis: Axis.vertical).position;
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
    expect(nav.canPop(), isTrue);
    // Reproduce the clipped shelf offset while Home is covered.
    position.jumpTo(position.pixels + 80);
    await tester.pump();
    nav.pop();
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(header), before);
    // A late scroll restore on the TCL exposed the preceding row after the pop.
    position.jumpTo(position.pixels - 120);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(header), before);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'hub_shows');
    final viewport = find.byKey(const ValueKey('custom_home_dashboard'));
    final inset = before.dy - tester.getTopLeft(viewport).dy;
    await SettingsService.instance.write(SettingsService.homePosterSize, 5);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(header).dy - tester.getTopLeft(viewport).dy, closeTo(inset, 1));
    final cue = find.byKey(const ValueKey('home_next_shelf_cue'));
    expect(find.descendant(of: cue, matching: find.text('Asian')), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(text(tester, 'home_browse_title'), cartoons.last.title);
  });

  for (final showFeature in [true, false]) {
    testWidgets('returning to the Home tab resets the TV viewport (spotlight: $showFeature)', (tester) async {
      final key = await mount(
        tester,
        size: const Size(960, 540),
        showFeature: showFeature,
        rows: [
          for (var i = 0; i < 6; i++) shelf('Shelf $i', [movie('$i', 'Title $i')]),
        ],
      );
      key.currentState!.requestContentFocus();
      await tester.pumpAndSettle();
      for (var i = 0; i < 4; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
      }
      final scroll = tester.widget<CustomScrollView>(find.byKey(const ValueKey('custom_home_dashboard'))).controller!;
      expect(scroll.offset, greaterThan(0));
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
      key.currentState!.resetTvShelves();
      await tester.pumpAndSettle();
      expect(scroll.offset, 0);
      if (showFeature) {
        expect(find.byKey(const ValueKey('home_feature_billboard')), findsOneWidget);
        expect(find.byKey(const ValueKey('home_browse_description')), findsNothing);
      } else {
        expect(text(tester, 'home_browse_title'), 'Title 0');
      }
    });
  }

  testWidgets('TV vertical movement always starts the next shelf at its first item', (tester) async {
    final key = await mount(
      tester,
      showFeature: false,
      rows: [
        shelf('First', [a, b]),
        shelf('Second', [a, b]),
      ],
    );
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(text(tester, 'home_browse_title'), b.title);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(text(tester, 'home_browse_title'), a.title);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(text(tester, 'home_browse_title'), a.title);
  });

  testWidgets('TV vertical movement enters Studios at its first item in both directions', (tester) async {
    final studios = [
      for (var i = 0; i < 3; i++) movie('studio-$i', 'Studio $i').copyWith(raw: {'customStudio': 'studio-$i'}),
    ];
    final key = await mount(
      tester,
      showFeature: false,
      rows: [
        shelf('First', [a, b, movie('c', 'Third')]),
        MediaHub(id: homeStudiosId, title: 'Studios', type: 'studio', items: studios),
        shelf('Last', [a, b]),
      ],
    );
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(text(tester, 'home_browse_title'), 'Studio 0');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(text(tester, 'home_browse_title'), 'Studio 1');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(text(tester, 'home_browse_title'), 'Studio 0');
  });

  testWidgets('holding Left stops at the first Home card until a new press', (tester) async {
    var sidebarOpens = 0;
    var heldOpens = 0;
    final key = await mount(
      tester,
      showFeature: false,
      onSidebar: () => sidebarOpens++,
      rows: [
        shelf('First', [a, b, movie('c', 'Third')]),
      ],
    );
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    bool open(BuildContext _, String? current) {
      heldOpens++;
      return true;
    }

    TvEdgeMenuHost.attach(navigator, open);
    addTearDown(() => TvEdgeMenuHost.detach(navigator, open));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 600));
    expect(heldOpens, 0);
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowLeft);
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(text(tester, 'home_browse_title'), a.title);
    expect(sidebarOpens, 0);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    expect(sidebarOpens, 1);
  });

  for (final size in [const Size(360, 640), const Size(390, 740)]) {
    testWidgets('the classic phone hero action panel fits the body viewport at $size', (tester) async {
      await SettingsService.instance.write(SettingsService.phoneCinematicSpotlight, false);
      await mount(tester, size: size, tv: false);
      final action = find.byKey(ValueKey('mobile_feature_open_${a.globalKey}'));
      final caption = find.byKey(ValueKey('mobile_feature_caption_${a.globalKey}'));
      expect(action.hitTestable(), findsOneWidget);
      expect(tester.getRect(caption).bottom, lessThanOrEqualTo(size.height - 40));
      expect(tester.getRect(action).bottom, lessThanOrEqualTo(size.height - 40));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('landscape phone leaves a browsable shelf viewport', (tester) async {
    await mount(tester, size: const Size(640, 320), tv: false);
    expect(tester.getSize(find.byType(CustomScrollView)).height, greaterThanOrEqualTo(150));
    expect(tester.takeException(), isNull);
  });

  testWidgets('deep browsing keeps the focused synopsis visible and UP restores the billboard', (tester) async {
    final rows = [
      for (var i = 0; i < 20; i++) shelf('Row $i', [movie('m$i', 'Movie $i')]),
    ];
    final key = await mount(tester, rows: rows);
    expect(find.byType(HubSection).evaluate().length, lessThan(20));
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    for (var i = 1; i <= 7; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'hub_Row $i');
      expect(find.byKey(const ValueKey('home_feature_billboard')), findsNothing);
      expect(text(tester, 'home_browse_title'), 'Movie $i');
      expect(text(tester, 'home_browse_summary'), 'The synopsis for Movie $i.');
      expect(
        tester.getBottomLeft(find.byKey(const ValueKey('home_browse_summary'))).dy,
        lessThanOrEqualTo(tester.getTopLeft(find.byType(CustomScrollView)).dy),
      );
    }
    for (var i = 0; i < 8; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
    }
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'dashboard_details');
    expect(text(tester, 'home_preview_title'), 'Movie 0');
    expect(find.byKey(const ValueKey('home_browse_description')), findsNothing);
    expect(
      tester.getTopLeft(find.byKey(const ValueKey('home_feature_billboard'))).dy,
      tester.getTopLeft(find.byType(CustomScrollView)).dy,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('featured controls change the title without playing and actions target that title', (tester) async {
    MediaItem? opened;
    final key = await mount(tester, onDetails: (item) => opened = item);
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    for (var i = 0; i < 2; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
    }
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'home_next_feature');
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(text(tester, 'home_preview_title'), b.title);
    expect(opened, isNull);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(opened?.globalKey, b.globalKey);
    expect(tester.takeException(), isNull);
  });

  testWidgets('rapid upward navigation restores Spotlight at the top', (tester) async {
    await SettingsService.instance.write(SettingsService.posterDetails, true);
    final rows = [
      for (var i = 0; i < 8; i++) shelf('Rapid $i', [movie('$i', 'Movie $i')]),
    ];
    final key = await mount(tester, rows: rows);
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    for (var i = 0; i < 6; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    for (var i = 0; i < 7; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pump(const Duration(milliseconds: 30));
    }
    await tester.pumpAndSettle();
    final billboard = find.byKey(const ValueKey('home_feature_billboard'));
    expect(billboard, findsOneWidget);
    expect(tester.getTopLeft(billboard).dy, tester.getTopLeft(find.byType(CustomScrollView)).dy);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'dashboard_details');

    // A queued shelf reveal can land after the billboard has regained focus.
    final firstShelf = tester.element(find.byType(HubSection).first);
    unawaited(Scrollable.ensureVisible(firstShelf, duration: const Duration(milliseconds: 150)));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(billboard).dy, tester.getTopLeft(find.byType(CustomScrollView)).dy);
  });

  testWidgets('late Favorites data does not replace the focused personal Spotlight', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    await SettingsService.instance.write(SettingsService.homeSpotlightAutoRotate, false);
    final first = a.copyWith(serverId: 'server', viewCount: 0);
    final second = b.copyWith(serverId: 'server', viewCount: 0);
    final rows = [
      shelf('library.movies.recent', [first, second]),
    ];
    final favorites = ValueNotifier<List<MediaItem>>(const []);
    addTearDown(favorites.dispose);
    final key = GlobalKey<HomeDashboardState>();
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      InputModeTracker(
        child: MaterialApp(
          theme: monoTheme(MonoPalette.dark),
          home: Scaffold(
            body: ValueListenableBuilder<List<MediaItem>>(
              valueListenable: favorites,
              builder: (context, saved, _) => HomeDashboard(
                key: key,
                rows: rows,
                onDeck: const [],
                favoriteSnapshot: saved,
                spotlightSource: HomeSpotlightSource.forYou,
                toolbar: const SizedBox.shrink(),
                focusMemory: HubFocusMemory(),
                resolveClient: (_) => null,
                onPlay: (_) {},
                onDetails: (_) {},
                onResume: (_) {},
                onSidebar: () {},
                onToolbar: () {},
                onRefresh: (_) {},
                onRemoveFromContinueWatching: () {},
                loadMoreItems: (_) => null,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    expect(text(tester, 'home_preview_title'), first.title);
    final focus = FocusManager.instance.primaryFocus;
    favorites.value = [second];
    await tester.pumpAndSettle();
    expect(text(tester, 'home_preview_title'), first.title);
    expect(FocusManager.instance.primaryFocus, same(focus));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Continue Watching groups movie copies and chooses the exact resume source', (tester) async {
    final hd = a.copyWith(libraryId: 'hd', libraryTitle: 'HD Library', viewOffsetMs: 10000);
    final uhd = a.copyWith(id: 'a4k', libraryId: '4k', libraryTitle: '4K Library', viewOffsetMs: 90000);
    MediaItem? resumed;
    final key = await mount(
      tester,
      showFeature: false,
      rows: [
        MediaHub(id: homeContinueWatchingId, title: t.discover.continueWatching, type: 'movie', items: [hd, uhd]),
      ],
      onResume: (item) => resumed = item,
    );
    expect(tester.widget<HubSection>(find.byType(HubSection)).hub.items.length, 1);
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(resumed, isNull);
    expect(find.text('HD Library'), findsOneWidget);
    expect(find.text('4K Library'), findsOneWidget);
    await tester.tap(find.text('4K Library'));
    await tester.pumpAndSettle();
    expect(resumed?.id, 'a4k');
    expect(resumed?.viewOffsetMs, 90000);
    expect(tester.takeException(), isNull);
  });

  testWidgets('reduced mode disables artwork transitions and the preview can be hidden', (tester) async {
    DevicePerformance.debugReset(autoReduced: true, fireStickMode: true);
    final key = await mount(tester);
    final image = tester.widget<CyclingMediaBackdrop>(find.byType(CyclingMediaBackdrop));
    expect(image.fadeDuration, Duration.zero);
    expect(image.active, isFalse);
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'dashboard_details');
    expect(tester.takeException(), isNull);
    await mount(tester, showFeature: false);
    expect(find.byKey(const ValueKey('home_live_details')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('compact TV with enlarged text keeps feature controls and focused shelf in bounds', (tester) async {
    final key = await mount(tester, size: const Size(960, 540), textScale: 1.3, tvShell: true);
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    final feature = tester.getRect(find.byKey(const ValueKey('home_feature_billboard')));
    final details = tester.getRect(find.byKey(const ValueKey('home_live_details')));
    expect(details.bottom, lessThanOrEqualTo(feature.bottom));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    final card = tester.getRect(find.byType(MediaCard).first);
    final viewport = tester.getRect(find.byType(CustomScrollView));
    expect(card.bottom, lessThanOrEqualTo(viewport.bottom));
    expect(card.top, greaterThanOrEqualTo(viewport.top));
    expect(tester.takeException(), isNull);
  });

  testWidgets('shelf synopsis masks spoilers and remains available with the feature disabled', (tester) async {
    await SettingsService.instance.write(SettingsService.hideSpoilers, true);
    final key = await mount(
      tester,
      showFeature: false,
      rows: [
        shelf('Episodes', [episode]),
      ],
    );
    key.currentState!.requestContentFocus();
    await tester.pumpAndSettle();
    expect(text(tester, 'home_browse_title'), episode.grandparentTitle);
    expect(text(tester, 'home_browse_summary'), t.dashboard.spoilerHidden);
    expect(text(tester, 'home_browse_metadata'), contains('S2 · E4'));
    expect(find.text(episode.summary!), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
