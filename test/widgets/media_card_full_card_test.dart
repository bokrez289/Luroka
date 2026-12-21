import 'dart:collection';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/focus/focus_glow_overlay.dart';
import 'package:luroka/focus/focus_theme.dart';
import 'package:luroka/focus/input_mode_tracker.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/media_item.dart';

import 'package:luroka/media/media_kind.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/models/catalog/catalog_metadata.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/utils/layout_constants.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:luroka/widgets/focusable_media_card.dart';
import 'package:luroka/widgets/media_card.dart';
import 'package:luroka/widgets/media_grid_delegate.dart';
import 'package:luroka/widgets/media_progress_bar.dart';
import 'package:luroka/widgets/optimized_media_image.dart';

import '../test_helpers/prefs.dart';
import '../test_helpers/media_items.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  setUp(() async {
    resetSharedPreferencesForTest();
    SettingsService.resetForTesting();
    await SettingsService.getInstance();
  });

  tearDown(() {
    TvDetectionService.debugSetAppleTVOverride(null);
  });

  testWidgets('TV poster caption scrolls only when clipped and focused, without moving the card', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final longFocus = FocusNode();
    final shortFocus = FocusNode();
    addTearDown(longFocus.dispose);
    addTearDown(shortFocus.dispose);
    const longTitle = 'A television poster title that will not fit on the card';
    const shortTitle = 'Short';
    final scroll = find.byKey(const ValueKey('tv-poster-title-scroll'));

    Widget grid({bool reduceMotion = false, bool artworkOnly = false}) => _TestApp(
      child: InputModeTracker(
        child: MediaQuery(
          data: MediaQueryData(disableAnimations: reduceMotion),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final (title, focusNode) in [(longTitle, longFocus), (shortTitle, shortFocus)])
                SizedBox(
                  width: 140,
                  height: 236,
                  child: FocusableMediaCard(
                    item: testMediaItem(id: title, kind: MediaKind.movie, title: title),
                    focusNode: focusNode,
                    viewModeOverride: ViewMode.grid,
                    fullBleedImage: artworkOnly,
                    showPosterDetails: !artworkOnly,
                    disableScale: true,
                    isOffline: true,
                  ),
                ),
            ],
          ),
        ),
      ),
    );

    await tester.pumpWidget(grid());
    final posters = find.byType(OptimizedMediaImage);
    final before = tester.getRect(posters.first);
    longFocus.requestFocus();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(scroll, findsNothing);
    await tester.pump(const Duration(milliseconds: 600));
    expect(scroll, findsOneWidget);
    final firstOffset = tester.widget<Transform>(scroll).transform.getTranslation().x;
    await tester.pump(const Duration(milliseconds: 250));
    expect(tester.widget<Transform>(scroll).transform.getTranslation().x, lessThan(firstOffset));
    expect(tester.getRect(posters.first), before);

    await tester.pump(const Duration(seconds: 60));
    final endOffset = tester.widget<Transform>(scroll).transform.getTranslation().x;
    final clip = find.ancestor(of: scroll, matching: find.byType(ClipRect)).first;
    expect(tester.getTopRight(scroll).dx + endOffset, closeTo(tester.getTopRight(clip).dx, 1));
    await tester.pump(const Duration(milliseconds: 2900));
    expect(tester.widget<Transform>(scroll).transform.getTranslation().x, endOffset);
    await tester.pump(const Duration(milliseconds: 100));
    expect(scroll, findsNothing);
    await tester.pump(const Duration(milliseconds: 600));
    expect(scroll, findsNothing);
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.widget<Transform>(scroll).transform.getTranslation().x, closeTo(firstOffset, .01));

    shortFocus.requestFocus();
    await tester.pumpAndSettle();
    expect(scroll, findsNothing);
    expect(find.text(longTitle), findsOneWidget);

    await tester.pumpWidget(grid(reduceMotion: true));
    longFocus.requestFocus();
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    expect(scroll, findsNothing);

    await tester.pumpWidget(grid(artworkOnly: true));
    await tester.pump(const Duration(seconds: 2));
    expect(scroll, findsNothing);
    expect(find.text(longTitle), findsNothing);
  });

  testWidgets('TV Continue Watching keeps title, remaining time and themed progress aligned', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final items = [
      testMediaItem(
        id: 'short',
        backend: MediaBackend.plex,
        kind: MediaKind.movie,
        title: 'Short',
        durationMs: 18000000,
        viewOffsetMs: 10260000,
      ),
      testMediaItem(
        id: 'long',
        backend: MediaBackend.jellyfin,
        kind: MediaKind.movie,
        title: 'A long title that needs to wrap naturally onto a second line',
        durationMs: 7200000,
        viewOffsetMs: 4440001,
      ),
    ];
    await tester.pumpWidget(
      _TestApp(
        child: Row(
          children: [
            for (final item in items)
              SizedBox(
                width: 300,
                height: 169,
                child: MediaCard(
                  item: item,
                  viewModeOverride: ViewMode.grid,
                  fullBleedImage: true,
                  cinemaArtwork: true,
                  isInContinueWatching: true,
                  isOffline: true,
                ),
              ),
          ],
        ),
      ),
    );
    final titles = tester.widgetList<Text>(find.byKey(const ValueKey('tv_continue_title'))).toList();
    expect(titles.map((title) => title.maxLines), everyElement(2));
    expect(
      tester.widgetList<Text>(find.byKey(const ValueKey('tv_continue_remaining'))).map((w) => w.data),
      contains('2h 9m left'),
    );
    expect(find.text('46 min left'), findsOneWidget);
    final bars = find.byType(MediaProgressBar);
    expect(bars, findsNWidgets(2));
    for (var index = 0; index < 2; index++) {
      final bar = bars.at(index);
      expect(tester.getBottomLeft(bar).dy, tester.getBottomLeft(find.byType(MediaCard).at(index)).dy);
      expect(tester.getSize(bar).height, 3);
    }
    expect(tester.takeException(), isNull);
  });

  for (final tv in [false, true]) {
    for (final nextUp in [false, true]) {
      testWidgets(
        '${tv ? 'TV' : 'phone'} ${nextUp ? 'Next Up' : 'Continue Watching'} show posters identify the episode',
        (tester) async {
          TvDetectionService.debugSetAppleTVOverride(tv);
          final item = testMediaItem(
            kind: MediaKind.episode,
            title: 'Episode title',
            grandparentTitle: 'Show title',
            parentIndex: 2,
            index: 4,
            durationMs: 3600000,
            viewOffsetMs: 300000,
          );
          await tester.pumpWidget(
            _TestApp(
              child: SizedBox(
                width: 200,
                height: 300,
                child: MediaCard(
                  item: item,
                  viewModeOverride: ViewMode.grid,
                  cinemaArtwork: true,
                  isOffline: true,
                  isInContinueWatching: !nextUp,
                  usesContinueWatchingAction: true,
                  episodePosterModeOverride: EpisodePosterMode.seriesPoster,
                ),
              ),
            ),
          );
          expect(find.text('S2 E4'), findsOneWidget);
          expect(find.text('Show title'), findsNothing);
          expect(tester.takeException(), isNull);
        },
      );
    }
  }

  testWidgets('mobile landscape scrolls a clipped episode title but keeps its season fixed', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(false);
    final item = testMediaItem(
      kind: MediaKind.episode,
      title: 'The very long episode name that cannot fit on a landscape card',
      grandparentTitle: 'Show',
      parentIndex: 2,
      index: 4,
      viewOffsetMs: 300000,
      durationMs: 3600000,
    );
    await SettingsService.instance.write(SettingsService.hideSpoilers, false);
    await tester.pumpWidget(
      _TestApp(
        child: SizedBox(
          width: 210,
          height: 168,
          child: MediaCard(
            item: item,
            viewModeOverride: ViewMode.grid,
            isOffline: true,
            isInContinueWatching: true,
            episodePosterModeOverride: EpisodePosterMode.episodeThumbnail,
          ),
        ),
      ),
    );
    final season = tester.getTopLeft(find.text('S2'));
    final moving = find.byKey(ValueKey('episode-scroll-${item.globalKey}'));
    expect(moving, findsNothing);
    await tester.pump(const Duration(seconds: 2));
    final title = find.descendant(of: moving, matching: find.text(item.title!));
    final start = tester.getTopLeft(title);
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.getTopLeft(title).dx, lessThan(start.dx));
    expect(tester.getTopLeft(find.text('S2')), season);
  });

  testWidgets('progress episode caption remains visible with poster details enabled', (tester) async {
    final item = testMediaItem(
      kind: MediaKind.episode,
      title: 'Episode title',
      grandparentTitle: 'Show title',
      parentIndex: 2,
      index: 4,
    );
    await tester.pumpWidget(
      _TestApp(
        child: SizedBox(
          width: 200,
          height: 330,
          child: MediaCard(
            item: item,
            viewModeOverride: ViewMode.grid,
            isOffline: true,
            usesContinueWatchingAction: true,
            episodePosterModeOverride: EpisodePosterMode.seriesPoster,
          ),
        ),
      ),
    );
    expect(find.text('S2 E4'), findsOneWidget);
    expect(find.text('Show title'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('TV progress details sit below the artwork with the show name', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final item = testMediaItem(
      kind: MediaKind.episode,
      title: 'Episode title',
      grandparentTitle: 'Show title',
      parentIndex: 2,
      index: 4,
      durationMs: 3600000,
      viewOffsetMs: 300000,
    );
    final longTitle = item.copyWith(id: 'long', grandparentTitle: 'A series title that needs two lines of text to fit');
    final narrow = item.copyWith(id: 'narrow', grandparentTitle: 'Narrow card', parentIndex: 12, index: 24);
    await tester.pumpWidget(
      _TestApp(
        child: SizedBox(
          height: 360,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (episode, width) in [(item, 200.0), (longTitle, 200.0), (narrow, 100.0)])
                MediaCard(
                  item: episode,
                  width: width,
                  height: 290,
                  viewModeOverride: ViewMode.grid,
                  isOffline: true,
                  isInContinueWatching: true,
                  usesContinueWatchingAction: true,
                  episodePosterModeOverride: EpisodePosterMode.seriesPoster,
                  tvHomeDetails: true,
                ),
            ],
          ),
        ),
      ),
    );
    expect(find.text('Show title'), findsOneWidget);
    expect(find.text('S2E4 · 55 min'), findsNWidgets(2));
    expect(find.text('S12E24\n55 min'), findsOneWidget);
    expect(find.byKey(const ValueKey('tv_continue_title')), findsNothing);
    expect(tester.getTopLeft(find.text('Show title')).dy, greaterThanOrEqualTo(290));
    final bars = find.byType(MediaProgressBar);
    expect(bars, findsNWidgets(3));
    expect(find.byType(LinearProgressIndicator), findsNWidgets(3));
    for (var index = 0; index < 3; index++) {
      final bar = bars.at(index);
      expect(tester.getBottomLeft(bar).dy, closeTo(tester.getTopLeft(find.byType(MediaCard).at(index)).dy + 293, .01));
      expect(tester.getSize(bar).height, 3);
    }
    final captions = find.byKey(const ValueKey('tv_continue_details_caption'));
    expect(tester.getTopLeft(captions.first).dy, tester.getTopLeft(captions.last).dy);
    expect(tester.takeException(), isNull);
  });

  test('full bleed grid delegates use image aspect ratios', () {
    expect(MediaGridDelegate.aspectRatioFor(fullBleedImage: true), GridLayoutConstants.fullCardPosterAspectRatio);
    expect(
      MediaGridDelegate.aspectRatioFor(useWideAspectRatio: true, fullBleedImage: true),
      GridLayoutConstants.episodeThumbnailAspectRatio,
    );
    expect(MediaGridDelegate.aspectRatioFor(useWideAspectRatio: true), GridLayoutConstants.episodeGridCellAspectRatio);
  });

  testWidgets('full bleed grid delegates use scaled gutters', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1280, 720);
    addTearDown(() {
      tester.view.resetDevicePixelRatio();
      tester.view.resetPhysicalSize();
    });

    late SliverGridDelegateWithMaxCrossAxisExtent delegate;
    await tester.pumpWidget(
      _TestApp(
        child: Builder(
          builder: (context) {
            delegate = MediaGridGeometry.resolve(
              context: context,
              crossAxisExtent: 1280,
              density: LibraryDensity.defaultValue,
              fullBleedImage: true,
            ).delegate;
            return const SizedBox.shrink();
          },
        ),
      ),
    );

    expect(delegate.crossAxisSpacing, greaterThan(0));
    expect(delegate.mainAxisSpacing, delegate.crossAxisSpacing);
    expect(delegate.crossAxisSpacing, GridLayoutConstants.fullCardGridSpacingForScale(0.85));
  });

  testWidgets('full bleed grid media cards hide text when constrained by a grid cell', (tester) async {
    final item = testMediaItem(
      id: 'movie_1',
      backend: MediaBackend.plex,
      kind: MediaKind.movie,
      title: 'Hidden Movie',
      year: 2024,
    );

    await tester.pumpWidget(
      _TestApp(
        child: SizedBox(
          width: 200,
          height: 300,
          child: MediaCard(item: item, viewModeOverride: ViewMode.grid, fullBleedImage: true, isOffline: true),
        ),
      ),
    );

    expect(find.text('Hidden Movie'), findsNothing);
    expect(find.text('2024'), findsNothing);
    expect(tester.getSize(find.byType(InkWell)), const Size(200, 300));
  });

  testWidgets('standard grid media cards still show text', (tester) async {
    final item = testMediaItem(
      id: 'movie_1',
      backend: MediaBackend.plex,
      kind: MediaKind.movie,
      title: 'Visible Movie',
    );

    await tester.pumpWidget(
      _TestApp(
        child: SizedBox(
          width: 200,
          height: 330,
          child: MediaCard(item: item, viewModeOverride: ViewMode.grid, isOffline: true),
        ),
      ),
    );

    expect(find.text('Visible Movie'), findsOneWidget);
  });

  testWidgets('catalog grid metadata leads with the rating and omits certification', (tester) async {
    await SettingsService.instance.write(SettingsService.posterDetails, false);
    // Measured on a Pixel 7: at shelf width the full list composition renders
    // `PG-13 • 2006 • 2h 10mi…` and ellipsizes the rating away — the one value
    // this line exists to surface. The grid therefore leads with the rating
    // and drops certification, votes and genres; the list keeps them.
    final item = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'Catalog Movie',
      year: 2024,
      runtimeMinutes: 125,
      rating: 8.6,
      votes: 12345,
      genres: const ['Drama', 'Mystery'],
      certification: 'PG-13',
      ids: const CatalogItemIds(tmdb: 1),
    ).toMediaItem();

    await tester.pumpWidget(_catalogGridHarness(item));

    final metadata = tester.widget<Text>(
      find.byWidgetPredicate((widget) => widget is Text && (widget.data?.contains('8.6★') ?? false)),
    );
    expect(metadata.maxLines, 1);
    expect(metadata.overflow, TextOverflow.ellipsis);
    expect(metadata.data, '8.6★ • 2024 • 2h 5min');
    expect(metadata.data, isNot(contains('PG-13')), reason: 'certification is detail/search only');
    expect(metadata.data, isNot(contains('Drama')), reason: 'genres do not fit a shelf caption');
    expect(metadata.data, isNot(contains('(')), reason: 'vote counts do not fit a shelf caption');
  });

  testWidgets('plain library grid metadata remains year only', (tester) async {
    await SettingsService.instance.write(SettingsService.posterDetails, false);
    final item = testMediaItem(
      id: 'library-movie',
      kind: MediaKind.movie,
      title: 'Library Movie',
      year: 2024,
      contentRating: 'PG-13',
      durationMs: const Duration(minutes: 125).inMilliseconds,
      rating: 8.6,
      genres: const ['Drama'],
    );

    await tester.pumpWidget(_catalogGridHarness(item));

    expect(find.text('2024'), findsOneWidget);
    expect(find.textContaining('PG-13'), findsNothing);
    expect(find.textContaining('2h 5m'), findsNothing);
    expect(find.textContaining('8.6★'), findsNothing);
    expect(find.textContaining('Drama'), findsNothing);
  });

  testWidgets('seasonal rank badge names its season instead of claiming all-time rank', (tester) async {
    final item = CatalogItem(
      source: CatalogSourceId.anilist,
      kind: MediaKind.show,
      title: 'Seasonal Show',
      ids: const CatalogItemIds(anilist: 1),
      ranks: const [
        CatalogRank(
          rank: 3,
          scope: CatalogRankScope.popular,
          allTime: false,
          year: 2026,
          season: CatalogSeasonName.summer,
        ),
      ],
    ).toMediaItem();
    final season = t.explore.season.withYear(season: t.explore.season.summer, year: 2026);

    await tester.pumpWidget(_catalogGridHarness(item));

    expect(find.text(t.explore.badge.rankSeasonal(n: 3, season: season)), findsOneWidget);
    expect(find.text(t.explore.badge.rankPopular(n: 3)), findsNothing);
  });

  testWidgets('windowed viewers render only when their period is present', (tester) async {
    final withoutPeriod = CatalogItem(
      source: CatalogSourceId.simkl,
      kind: MediaKind.show,
      title: 'No Viewer Window',
      ids: const CatalogItemIds(simkl: 1),
      audience: const CatalogAudience(viewers: 37),
    ).toMediaItem();

    await tester.pumpWidget(_catalogGridHarness(withoutPeriod, key: const ValueKey('viewer-card')));
    expect(find.textContaining('37'), findsNothing);

    final withPeriod = CatalogItem(
      source: CatalogSourceId.simkl,
      kind: MediaKind.show,
      title: 'Viewer Window',
      ids: const CatalogItemIds(simkl: 1),
      audience: const CatalogAudience(viewers: 37, viewersPeriod: CatalogAudiencePeriod.week),
    ).toMediaItem();
    await tester.pumpWidget(_catalogGridHarness(withPeriod, key: const ValueKey('viewer-card')));

    expect(find.text(t.explore.stats.viewersWeek(n: '37')), findsOneWidget);
  });

  testWidgets('HD availability and pending 4K request render as independent badges', (tester) async {
    final item = CatalogItem(
      source: CatalogSourceId.seerr,
      kind: MediaKind.movie,
      title: 'Server Movie',
      ids: const CatalogItemIds(tmdb: 1),
      serverState: const CatalogServerState(
        availability: CatalogAvailability.available,
        request4k: CatalogRequestState.pending,
      ),
    ).toMediaItem();

    await tester.pumpWidget(_catalogGridHarness(item));

    expect(find.text(t.explore.badge.available), findsOneWidget);
    expect(find.text(t.explore.badge.pendingApproval), findsOneWidget);
    expect(find.byKey(const ValueKey('media-availability-check')), findsOneWidget);
  });

  testWidgets('a Seerr poster check distinguishes 4K availability from a partial show', (tester) async {
    MediaItem show(CatalogServerState state) => CatalogItem(
      source: CatalogSourceId.seerr,
      kind: MediaKind.show,
      title: 'Seerr Show',
      ids: const CatalogItemIds(tmdb: 1),
      serverState: state,
    ).toMediaItem();
    final check = find.byKey(const ValueKey('media-availability-check'));
    await tester.pumpWidget(
      _catalogGridHarness(show(const CatalogServerState(availability: CatalogAvailability.partiallyAvailable))),
    );
    expect(check, findsNothing);
    expect(find.text(t.explore.badge.partiallyAvailable), findsOneWidget);

    await tester.pumpWidget(
      _catalogGridHarness(show(const CatalogServerState(availability4k: CatalogAvailability.available))),
    );
    expect(check, findsOneWidget);
    expect(find.text(t.explore.badge.availableIn4k), findsOneWidget);
  });

  testWidgets('Seerr posters hide Processing and preserve meaningful badges', (tester) async {
    MediaItem card(CatalogServerState state) => CatalogItem(
      source: CatalogSourceId.seerr,
      kind: MediaKind.movie,
      title: 'Seerr Movie',
      ids: const CatalogItemIds(tmdb: 1),
      serverState: state,
    ).toMediaItem();

    await tester.pumpWidget(
      _catalogGridHarness(card(const CatalogServerState(request: CatalogRequestState.processing))),
    );
    expect(find.text(t.explore.badge.processing), findsNothing);
    expect(find.byKey(const Key('catalog-badges')), findsNothing);

    await tester.pumpWidget(
      _catalogGridHarness(
        card(
          const CatalogServerState(
            availability: CatalogAvailability.available,
            request: CatalogRequestState.pending,
            request4k: CatalogRequestState.processing,
          ),
        ),
      ),
    );
    expect(find.text(t.explore.badge.processing), findsNothing);
    expect(find.text(t.explore.badge.available), findsOneWidget);
    expect(find.text(t.explore.badge.pendingApproval), findsOneWidget);
  });

  testWidgets('Discover Seerr posters prioritize verified library availability without duplicating badges', (
    tester,
  ) async {
    final title = const CatalogItem(
      source: CatalogSourceId.seerr,
      kind: MediaKind.show,
      title: 'Seerr Show',
      ids: CatalogItemIds(tmdb: 1),
      serverState: CatalogServerState(
        availability: CatalogAvailability.available,
        request4k: CatalogRequestState.pending,
      ),
    ).toMediaItem();
    MediaItem card(bool inLibrary) =>
        title.copyWith(raw: {...?title.raw, 'lurokaAvailable': inLibrary, 'lurokaCopyCount': inLibrary ? 1 : 0});
    final check = find.byKey(const ValueKey('media-availability-check'));

    await tester.pumpWidget(_catalogGridHarness(card(true)));
    expect(check, findsOneWidget);
    expect(find.text(t.lurokaDiscovery.available), findsOneWidget);
    expect(find.text(t.seerr.availableInSeerr), findsNothing);
    expect(find.text(t.explore.badge.available), findsNothing);
    expect(find.text(t.explore.badge.pendingApproval), findsOneWidget);

    await tester.pumpWidget(_catalogGridHarness(card(false)));
    expect(check, findsNothing);
    expect(find.text(t.lurokaDiscovery.available), findsNothing);
    expect(find.text(t.seerr.availableInSeerr), findsOneWidget);
    expect(find.text(t.explore.badge.available), findsNothing);
    expect(find.text(t.explore.badge.pendingApproval), findsOneWidget);
  });

  testWidgets('catalog poster badges are capped at three by priority', (tester) async {
    final item = CatalogItem(
      source: CatalogSourceId.seerr,
      kind: MediaKind.show,
      title: 'Busy Show',
      ids: const CatalogItemIds(tmdb: 1),
      isAdult: true,
      serverState: const CatalogServerState(
        availability: CatalogAvailability.available,
        request4k: CatalogRequestState.pending,
      ),
      nextEpisode: CatalogNextEpisode(airsAt: DateTime.now().add(const Duration(days: 1)), episode: 4),
      ranks: const [CatalogRank(rank: 2, scope: CatalogRankScope.popular)],
      audience: const CatalogAudience(watchingNow: 200),
    ).toMediaItem();

    await tester.pumpWidget(_catalogGridHarness(item));

    final badgeTexts = find.descendant(of: find.byKey(const Key('catalog-badges')), matching: find.byType(Text));
    expect(badgeTexts, findsNWidgets(3));
    expect(find.text(t.explore.badge.available), findsOneWidget);
    expect(find.text(t.explore.badge.pendingApproval), findsOneWidget);
    expect(find.text(t.explore.badge.adult), findsOneWidget);
    expect(find.text(t.explore.badge.rankPopular(n: 2)), findsNothing);
  });

  testWidgets('catalog episode count and runtime can be enabled but default to hidden', (tester) async {
    final item = CatalogItem(
      source: CatalogSourceId.plex,
      kind: MediaKind.show,
      title: 'Series',
      ids: const CatalogItemIds(plex: 'show'),
      episodeCount: 317,
      runtimeMinutes: 60,
    ).toMediaItem();
    await tester.pumpWidget(_catalogGridHarness(item));
    expect(find.textContaining('317'), findsNothing);
    await SettingsService.instance.write(SettingsService.catalogEpisodeInfo, true);
    await tester.pumpAndSettle();
    expect(find.textContaining('317'), findsOneWidget);
  });

  testWidgets('catalog item is rehydrated once across rebuilds of the same item identity', (tester) async {
    final catalog = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'Cached Catalog Movie',
      ids: const CatalogItemIds(tmdb: 1),
      ranks: const [CatalogRank(rank: 1, scope: CatalogRankScope.trending)],
    );
    final rawCatalog = _ReadCountingMap(catalog.toJson());
    final mediaItem = testMediaItem(
      id: 'catalog:cached',
      kind: MediaKind.movie,
      title: catalog.title,
      raw: {CatalogItem.rawKey: rawCatalog},
    );
    const cardKey = ValueKey('cached-catalog-card');

    await tester.pumpWidget(_catalogGridHarness(mediaItem, key: cardKey));
    final readsAfterFirstBuild = rawCatalog.reads;
    expect(readsAfterFirstBuild, greaterThan(0));

    await tester.pumpWidget(_catalogGridHarness(mediaItem, key: cardKey));
    expect(rawCatalog.reads, readsAfterFirstBuild);
  });

  testWidgets('catalog poster selection covers the card width at device pixel ratio', (tester) async {
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.resetDevicePixelRatio);
    final item = CatalogItem(
      source: CatalogSourceId.seerr,
      kind: MediaKind.movie,
      title: 'Sharp Poster',
      ids: const CatalogItemIds(tmdb: 1),
      posterUrl: 'https://example.com/default.jpg',
      posterVariants: const {200: 'https://example.com/200.jpg', 500: 'https://example.com/500.jpg'},
    ).toMediaItem();

    await tester.pumpWidget(_catalogGridHarness(item, width: 150));

    final image = tester.widget<OptimizedMediaImage>(find.byType(OptimizedMediaImage));
    expect(image.imagePath, 'https://example.com/500.jpg');
  });

  testWidgets('recommendation badge prefers a user count and falls back to viewer percentage', (tester) async {
    final withCount = CatalogItem(
      source: CatalogSourceId.simkl,
      kind: MediaKind.movie,
      title: 'Counted Recommendation',
      ids: const CatalogItemIds(simkl: 1),
      recommendationCount: 19,
      recommendationPercent: 0.42,
    ).toMediaItem();

    await tester.pumpWidget(_catalogGridHarness(withCount, key: const ValueKey('recommendation-card')));
    expect(find.text(t.explore.detail.recommendedByUsers(n: 19)), findsOneWidget);
    expect(find.text(t.explore.detail.recommendedByPercent(percent: '42%')), findsNothing);

    final withPercent = CatalogItem(
      source: CatalogSourceId.simkl,
      kind: MediaKind.movie,
      title: 'Percentage Recommendation',
      ids: const CatalogItemIds(simkl: 2),
      recommendationPercent: 0.42,
    ).toMediaItem();
    await tester.pumpWidget(_catalogGridHarness(withPercent, key: const ValueKey('recommendation-card')));

    expect(find.text(t.explore.detail.recommendedByPercent(percent: '42%')), findsOneWidget);
  });

  testWidgets('full bleed flag does not hide list media card text', (tester) async {
    final item = testMediaItem(id: 'movie_1', backend: MediaBackend.plex, kind: MediaKind.movie, title: 'List Movie');

    await tester.pumpWidget(
      _TestApp(
        child: SizedBox(
          width: 420,
          height: 160,
          child: MediaCard(item: item, viewModeOverride: ViewMode.list, fullBleedImage: true, isOffline: true),
        ),
      ),
    );

    expect(find.text('List Movie'), findsOneWidget);
  });

  testWidgets('catalog list metadata keeps certification, votes and genres', (tester) async {
    // The counterpart to the grid contract above: search uses the list card,
    // which is wide enough for the full composition and must not be trimmed
    // by the grid's compact mode.
    final item = CatalogItem(
      source: CatalogSourceId.trakt,
      kind: MediaKind.movie,
      title: 'Catalog Movie',
      year: 2024,
      runtimeMinutes: 125,
      rating: 8.6,
      votes: 12345,
      genres: const ['Drama', 'Mystery'],
      certification: 'PG-13',
      ids: const CatalogItemIds(tmdb: 1),
    ).toMediaItem();

    await tester.pumpWidget(
      _TestApp(
        child: SizedBox(
          width: 420,
          height: 160,
          child: MediaCard(item: item, viewModeOverride: ViewMode.list, isOffline: true),
        ),
      ),
    );

    final metadata = tester.widget<Text>(
      find.byWidgetPredicate((widget) => widget is Text && (widget.data?.contains('8.6★') ?? false)),
    );
    expect(metadata.data, startsWith('PG-13 • 2024 • 2h 5m'));
    expect(metadata.data, contains('8.6★ (12.3K)'));
    expect(metadata.data, contains('Drama, Mystery'));
  });

  testWidgets('a retained search tab drops its glow immediately when hidden mid-fade', (tester) async {
    Widget tabs(bool search) => MaterialApp(
      home: IndexedStack(
        index: search ? 0 : 1,
        children: [
          TickerMode(
            enabled: search,
            child: FocusGlowOverlay(
              isFocused: search,
              borderRadius: 10,
              color: Colors.amber,
              child: const SizedBox(width: 440, height: 260),
            ),
          ),
          const Text('Home'),
        ],
      ),
    );
    await tester.pumpWidget(tabs(true));
    await tester.pumpAndSettle();
    final glow = find.byType(CompositedTransformFollower);
    expect(tester.widget<CompositedTransformFollower>(glow).showWhenUnlinked, isFalse);
    await tester.pumpWidget(tabs(false));
    expect(glow, findsNothing);
    await tester.pumpWidget(tabs(true));
    await tester.pumpAndSettle();
    expect(glow, findsOneWidget);
  });

  testWidgets('full bleed focusable media card lifts the glow into an overlay above siblings', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final focusNode = FocusNode(debugLabel: 'full_bleed_card');
    addTearDown(focusNode.dispose);

    await tester.pumpWidget(_fullCardHarness(focusNode: focusNode, fullBleed: true));

    // Unfocused: the overlay glow (and its leader) is not mounted.
    expect(find.byType(CompositedTransformTarget), findsNothing);
    expect(find.byType(CompositedTransformFollower), findsNothing);

    focusNode.requestFocus();
    await tester.pump(); // focus change mounts the overlay portal + leader
    await tester.pump(); // leaderSize resolves, glow fades in
    await tester.pump(const Duration(milliseconds: 200));

    // The glow now follows the card from the overlay, so it paints above siblings.
    expect(find.byType(FocusGlowOverlay), findsOneWidget);
    expect(find.byType(CompositedTransformTarget), findsOneWidget);
    expect(find.byType(CompositedTransformFollower), findsOneWidget);
    expect(
      find.descendant(of: find.byType(CompositedTransformFollower), matching: find.byType(CustomPaint)),
      findsOneWidget,
    );

    // The crisp focus border stays in-card as a foreground decoration; the glow
    // is no longer in the background decoration.
    final borderContainer = tester.widget<AnimatedContainer>(
      find.descendant(of: find.byType(FocusGlowOverlay), matching: find.byType(AnimatedContainer)).first,
    );
    expect(borderContainer.decoration, isNull);
    final border = (borderContainer.foregroundDecoration as BoxDecoration).border as Border;
    expect(border.top.strokeAlign, BorderSide.strokeAlignOutside);

    // The glow itself is two shadows.
    expect(FocusTheme.focusGlowShadows(const Color(0xFFFFFFFF)), hasLength(2));
  });

  testWidgets('non full bleed card does not use the overlay glow', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);

    await tester.pumpWidget(_fullCardHarness(focusNode: focusNode, fullBleed: false));
    focusNode.requestFocus();
    await tester.pump();
    await tester.pump();

    expect(find.byType(FocusGlowOverlay), findsNothing);
    expect(find.byType(CompositedTransformFollower), findsNothing);
  });

  testWidgets('overlay glow fades out and unmounts when focus is lost', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);

    await tester.pumpWidget(_fullCardHarness(focusNode: focusNode, fullBleed: true));
    focusNode.requestFocus();
    await tester.pump();
    await tester.pump();
    expect(find.byType(CompositedTransformFollower), findsOneWidget);

    focusNode.unfocus();
    await tester.pump(); // begin fade-out
    await tester.pump(const Duration(milliseconds: 300)); // fade completes -> hide
    await tester.pump(); // rebuild drops the gated-out leader/portal
    expect(find.byType(CompositedTransformFollower), findsNothing);
  });

  testWidgets('touch mode shows no overlay glow on a full bleed card', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(false); // pointer mode
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);

    await tester.pumpWidget(_fullCardHarness(focusNode: focusNode, fullBleed: true));
    focusNode.requestFocus();
    await tester.pump();
    await tester.pump();

    expect(find.byType(CompositedTransformFollower), findsNothing);
  });
  testWidgets('grid and list cards expose card and detail actions without decorative semantics', (tester) async {
    final semantics = tester.ensureSemantics();
    final item = testMediaItem(
      id: 'semantic_episode',
      backend: MediaBackend.plex,
      kind: MediaKind.episode,
      title: 'Decorative Episode Title',
      summary: 'Decorative episode summary',
      parentId: 'season_2',
      parentIndex: 2,
      index: 3,
      grandparentId: 'show_1',
      grandparentTitle: 'Semantic Series',
    );

    for (final viewMode in ViewMode.values) {
      final isGrid = viewMode == ViewMode.grid;
      await tester.pumpWidget(
        _TestApp(
          child: SizedBox(
            width: isGrid ? 200 : 420,
            height: isGrid ? 330 : 180,
            child: MediaCard(item: item, viewModeOverride: viewMode, isOffline: true),
          ),
        ),
      );

      final cardData = tester.getSemantics(find.bySemanticsLabel(mediaCardSemanticLabel(item))).getSemanticsData();
      expect(cardData.flagsCollection.isButton, isTrue);
      expect(cardData.hasAction(ui.SemanticsAction.tap), isTrue);

      for (final detailLabel in ['Semantic Series', 'S2']) {
        final detailData = tester.getSemantics(find.bySemanticsLabel(detailLabel)).getSemanticsData();
        expect(detailData.flagsCollection.isButton, isTrue);
        expect(detailData.hasAction(ui.SemanticsAction.tap), isTrue);
        expect(detailData.hint, t.mediaMenu.viewDetails);
      }

      expect(find.bySemanticsLabel(RegExp('Decorative Episode Title|Decorative episode summary')), findsNothing);
    }

    semantics.dispose();
  });

  testWidgets('movie and season title links remain distinct semantic actions', (tester) async {
    final semantics = tester.ensureSemantics();
    final scenarios = [
      (
        item: testMediaItem(
          id: 'linked_movie',
          kind: MediaKind.movie,
          title: 'Linked Movie',
          summary: 'Movie decorative summary',
        ),
        viewMode: ViewMode.grid,
        detailLabel: 'Linked Movie',
        decorativeLabel: 'Movie decorative summary',
      ),
      (
        item: testMediaItem(
          id: 'linked_season',
          kind: MediaKind.season,
          title: 'Season Two',
          parentId: 'linked_show',
          parentTitle: 'Linked Series',
          summary: 'Season decorative summary',
        ),
        viewMode: ViewMode.list,
        detailLabel: 'Linked Series',
        decorativeLabel: 'Season Two',
      ),
    ];

    for (final scenario in scenarios) {
      final isGrid = scenario.viewMode == ViewMode.grid;
      await tester.pumpWidget(
        _TestApp(
          child: SizedBox(
            width: isGrid ? 200 : 420,
            height: isGrid ? 330 : 180,
            child: MediaCard(item: scenario.item, viewModeOverride: scenario.viewMode, isOffline: true),
          ),
        ),
      );

      expect(
        tester
            .getSemantics(find.bySemanticsLabel(mediaCardSemanticLabel(scenario.item)))
            .getSemanticsData()
            .hasAction(ui.SemanticsAction.tap),
        isTrue,
      );
      final detail = tester.getSemantics(find.bySemanticsLabel(scenario.detailLabel)).getSemanticsData();
      expect(detail.flagsCollection.isButton, isTrue);
      expect(detail.hasAction(ui.SemanticsAction.tap), isTrue);
      expect(detail.hint, t.mediaMenu.viewDetails);
      expect(find.bySemanticsLabel(scenario.decorativeLabel), findsNothing);
    }

    semantics.dispose();
  });

  testWidgets('TV cards keep focus semantics only for accessible navigation', (tester) async {
    final semantics = tester.ensureSemantics();
    TvDetectionService.debugSetAppleTVOverride(true);
    final focusNode = FocusNode(debugLabel: 'semantic_card');
    addTearDown(focusNode.dispose);
    final item = testMediaItem(id: 'focus_semantic_movie', kind: MediaKind.movie, title: 'Focus Semantic Movie');

    Widget card({required bool accessibleNavigation}) => _TestApp(
      child: MediaQuery(
        data: MediaQueryData(accessibleNavigation: accessibleNavigation),
        child: SizedBox(
          width: 200,
          height: 330,
          child: FocusableMediaCard(item: item, focusNode: focusNode, isOffline: true),
        ),
      ),
    );
    bool hasFocusedSemantics() {
      final nodes = <SemanticsNode>[];
      void collect(SemanticsNode node) {
        nodes.add(node);
        node.visitChildren((child) {
          collect(child);
          return true;
        });
      }

      collect(tester.binding.renderViews.single.owner!.semanticsOwner!.rootSemanticsNode!);
      return nodes.any((node) => node.getSemanticsData().flagsCollection.isFocused == ui.Tristate.isTrue);
    }

    await tester.pumpWidget(card(accessibleNavigation: false));
    focusNode.requestFocus();
    await tester.pump();

    final cardData = tester.getSemantics(find.bySemanticsLabel(mediaCardSemanticLabel(item))).getSemanticsData();
    expect(cardData.flagsCollection.isButton, isTrue);
    expect(cardData.hasAction(ui.SemanticsAction.tap), isTrue);
    expect(hasFocusedSemantics(), isFalse);

    await tester.pumpWidget(card(accessibleNavigation: true));
    focusNode.requestFocus();
    await tester.pump();

    expect(hasFocusedSemantics(), isTrue);
    semantics.dispose();
  });

  testWidgets('TV cards collapse pointer-only detail semantics without a screen reader', (tester) async {
    final semantics = tester.ensureSemantics();
    TvDetectionService.debugSetAppleTVOverride(true);
    final item = testMediaItem(
      id: 'tv_semantic_movie',
      kind: MediaKind.movie,
      title: 'TV Semantic Movie',
      summary: 'TV decorative summary',
    );

    await tester.pumpWidget(
      _TestApp(
        child: SizedBox(
          width: 200,
          height: 330,
          child: MediaCard(item: item, viewModeOverride: ViewMode.grid, isOffline: true),
        ),
      ),
    );

    final card = tester.getSemantics(find.bySemanticsLabel(mediaCardSemanticLabel(item))).getSemanticsData();
    expect(card.flagsCollection.isButton, isTrue);
    expect(card.hasAction(ui.SemanticsAction.tap), isTrue);
    expect(find.bySemanticsLabel('TV Semantic Movie'), findsNothing);
    expect(find.bySemanticsLabel(RegExp('TV decorative summary')), findsNothing);
    semantics.dispose();
  });

  testWidgets('TV cards preserve detail semantics for accessible navigation', (tester) async {
    final semantics = tester.ensureSemantics();
    TvDetectionService.debugSetAppleTVOverride(true);
    final item = testMediaItem(id: 'tv_accessible_movie', kind: MediaKind.movie, title: 'Accessible TV Movie');

    await tester.pumpWidget(
      _TestApp(
        child: MediaQuery(
          data: const MediaQueryData(accessibleNavigation: true),
          child: SizedBox(
            width: 200,
            height: 330,
            child: MediaCard(item: item, viewModeOverride: ViewMode.grid, isOffline: true),
          ),
        ),
      ),
    );

    final detail = tester.getSemantics(find.bySemanticsLabel('Accessible TV Movie')).getSemanticsData();
    expect(detail.flagsCollection.isButton, isTrue);
    expect(detail.hasAction(ui.SemanticsAction.tap), isTrue);
    semantics.dispose();
  });

  testWidgets('custom card actions keep detail-link semantics disabled in grid and list modes', (tester) async {
    final semantics = tester.ensureSemantics();
    final item = testMediaItem(
      id: 'semantic_movie',
      backend: MediaBackend.plex,
      kind: MediaKind.movie,
      title: 'Custom Semantic Movie',
      summary: 'Decorative movie summary',
    );
    var tapCount = 0;

    for (final viewMode in ViewMode.values) {
      final isGrid = viewMode == ViewMode.grid;
      await tester.pumpWidget(
        _TestApp(
          child: SizedBox(
            width: isGrid ? 200 : 420,
            height: isGrid ? 330 : 180,
            child: MediaCard(item: item, viewModeOverride: viewMode, isOffline: true, onTap: () => tapCount++),
          ),
        ),
      );

      final card = tester.getSemantics(find.bySemanticsLabel(mediaCardSemanticLabel(item)));
      expect(card.getSemanticsData().hasAction(ui.SemanticsAction.tap), isTrue);
      expect(find.bySemanticsLabel('Custom Semantic Movie'), findsNothing);
      expect(find.bySemanticsLabel(RegExp('Decorative movie summary')), findsNothing);

      card.owner!.performAction(card.id, ui.SemanticsAction.tap);
      expect(tapCount, isGrid ? 1 : 2);
    }

    semantics.dispose();
  });

  testWidgets('custom tap owns pointer and programmatic activation', (tester) async {
    final item = testMediaItem(
      id: 'custom_tap',
      backend: MediaBackend.plex,
      kind: MediaKind.movie,
      title: 'Custom Tap Movie',
    );
    final cardKey = GlobalKey<MediaCardState>();
    var tapCount = 0;

    await tester.pumpWidget(
      _TestApp(
        child: SizedBox(
          width: 200,
          height: 330,
          child: MediaCard(
            key: cardKey,
            item: item,
            viewModeOverride: ViewMode.grid,
            isOffline: true,
            onTap: () => tapCount++,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Custom Tap Movie'));
    expect(tapCount, 1);

    cardKey.currentState!.handleTap();
    expect(tapCount, 2);
  });

  testWidgets('custom long press owns pointer and programmatic activation', (tester) async {
    final item = testMediaItem(
      id: 'custom_long_press',
      backend: MediaBackend.plex,
      kind: MediaKind.movie,
      title: 'Custom Long Press Movie',
    );
    final cardKey = GlobalKey<MediaCardState>();
    var longPressCount = 0;

    await tester.pumpWidget(
      _TestApp(
        child: SizedBox(
          width: 200,
          height: 330,
          child: MediaCard(
            key: cardKey,
            item: item,
            viewModeOverride: ViewMode.grid,
            isOffline: true,
            onLongPress: () => longPressCount++,
          ),
        ),
      ),
    );

    await tester.longPress(find.text('Custom Long Press Movie'));
    expect(longPressCount, 1);

    cardKey.currentState!.showContextMenu();
    expect(longPressCount, 2);
  });
}

Widget _fullCardHarness({required FocusNode focusNode, required bool fullBleed}) {
  final item = testMediaItem(id: 'movie_1', backend: MediaBackend.plex, kind: MediaKind.movie, title: 'Focused Movie');
  return InputModeTracker(
    child: _TestApp(
      child: SizedBox(
        width: 200,
        height: 300,
        child: FocusableMediaCard(item: item, fullBleedImage: fullBleed, focusNode: focusNode, isOffline: true),
      ),
    ),
  );
}

Widget _catalogGridHarness(MediaItem item, {Key? key, double width = 220}) {
  return _TestApp(
    child: SizedBox(
      width: width,
      height: 330,
      child: MediaCard(
        key: key,
        item: item,
        width: width,
        height: 280,
        viewModeOverride: ViewMode.grid,
        isOffline: true,
        onTap: () {},
      ),
    ),
  );
}

class _ReadCountingMap extends MapBase<String, Object?> {
  final Map<String, Object?> _values;
  int reads = 0;

  _ReadCountingMap(this._values);

  @override
  Object? operator [](Object? key) {
    reads++;
    return _values[key];
  }

  @override
  void operator []=(String key, Object? value) {
    _values[key] = value;
  }

  @override
  void clear() => _values.clear();

  @override
  Iterable<String> get keys => _values.keys;

  @override
  Object? remove(Object? key) => _values.remove(key);
}

class _TestApp extends StatelessWidget {
  final Widget child;

  const _TestApp({required this.child});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: monoTheme(MonoPalette.dark),
      home: Scaffold(body: Center(child: child)),
    );
  }
}
