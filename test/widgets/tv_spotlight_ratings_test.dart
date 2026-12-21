import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_rating.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:luroka/widgets/tv_spotlight_background.dart';
import 'package:luroka/widgets/tv_poster_title.dart';

import '../test_helpers/prefs.dart';

/// The TV dashboard spotlight (Discover, Explore, and the library recommended
/// tab all render through [TvSpotlightBackground]) shows every score the hub
/// listing already returned. Listings carry the scalar rating pair, so this is
/// normally one or two entries — never a reason to re-fetch an item.
Future<void> _pumpSpotlight(
  WidgetTester tester,
  MediaItem item, {
  bool discovery = false,
  bool inlineStatus = false,
  Widget? status,
  Size size = const Size(1920, 1080),
  double contentBottom = 200,
}) async {
  await SettingsService.getInstance();
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        home: Scaffold(
          // TvSpotlightScaffold fills the screen with the background; a loose
          // Scaffold body would leave its bottom-anchored info block unbounded.
          body: SizedBox.expand(
            child: TvSpotlightBackground(
              item: item,
              client: null,
              allowNetwork: false,
              compact: true,
              contentTop: 80,
              contentBottom: contentBottom,
              discovery: discovery,
              inlineStatus: inlineStatus,
              status: status,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    resetSharedPreferencesForTest();
    SettingsService.resetForTesting();
    TvDetectionService.debugSetAppleTVOverride(true);
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  tearDown(() => TvDetectionService.debugSetAppleTVOverride(null));

  testWidgets('Discover reveals the full overflowing runtime and library status in one row', (tester) async {
    await _pumpSpotlight(
      tester,
      const MediaItem.plex(
        id: 'long',
        kind: MediaKind.movie,
        title: 'Preview',
        year: 2026,
        genres: ['Documentary'],
        durationMs: 10500000,
        contentRating: 'PG-13',
      ),
      discovery: true,
      inlineStatus: true,
      size: const Size(960, 540),
      status: const Text('In your library · 4K HDR · Dolby Atmos · English audio'),
    );
    final controller = tester
        .widget<SingleChildScrollView>(find.byKey(const ValueKey('discover-metadata-scroll')))
        .controller!;
    expect(controller.offset, 0);
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 700));
    expect(controller.offset, greaterThan(0));
    expect(tester.takeException(), isNull);
  });

  testWidgets('dashboard spotlight badges every rating the listing carried', (tester) async {
    await _pumpSpotlight(
      tester,
      const MediaItem.plex(
        id: 'movie_1',
        kind: MediaKind.movie,
        title: 'Spotlight Movie',
        rating: 9.2,
        ratings: [
          MediaRatingSource(source: 'rottenTomatoesCritic', value: 9.2),
          MediaRatingSource(source: 'rottenTomatoesAudience', value: 8.5),
        ],
      ),
    );

    expect(find.text('92%'), findsOneWidget);
    expect(find.text('85%'), findsOneWidget);
    expect(find.byType(SvgPicture), findsNWidgets(2));
  });

  testWidgets('dashboard spotlight still shows one badge for a single-score listing', (tester) async {
    await _pumpSpotlight(
      tester,
      const MediaItem.jellyfin(
        id: 'movie_2',
        kind: MediaKind.movie,
        title: 'Community Only',
        rating: 8.3,
        ratings: [MediaRatingSource(source: 'audience', value: 8.3)],
      ),
    );

    // Generic community scores use the preferred visual badge, without
    // changing their source in the model.
    expect(find.text('8.3'), findsOneWidget);
    expect(find.byType(SvgPicture), findsOneWidget);
  });

  testWidgets('dashboard spotlight omits the rating slot when the item has no score', (tester) async {
    await _pumpSpotlight(
      tester,
      const MediaItem.plex(id: 'movie_3', kind: MediaKind.movie, title: 'Unrated', year: 2024),
    );

    expect(find.text('2024'), findsOneWidget);
    expect(find.byType(SvgPicture), findsNothing);
  });

  testWidgets('dashboard spotlight announces each rating with its source name', (tester) async {
    final semantics = tester.ensureSemantics();

    await _pumpSpotlight(
      tester,
      const MediaItem.plex(
        id: 'movie_4',
        kind: MediaKind.movie,
        title: 'Announced Movie',
        ratings: [
          MediaRatingSource(source: 'rottenTomatoesCritic', value: 9.2),
          MediaRatingSource(source: 'imdb', value: 7.4),
        ],
      ),
    );

    // Without the group's own label a reader would hear "92%, 7.4" with no
    // way to tell which score belongs to which source.
    expect(
      find.bySemanticsLabel('${t.common.ratingSource.rottenTomatoesCritic} 92%, ${t.common.ratingSource.imdb} 7.4'),
      findsOneWidget,
    );
    semantics.dispose();
  });

  testWidgets('Discover puts library status beside metadata and leaves more room for the synopsis', (tester) async {
    const item = MediaItem.plex(
      id: 'movie_5',
      kind: MediaKind.movie,
      title: 'Preview Movie',
      year: 2024,
      summary: 'A long description of this film, with enough detail to fill several lines of the preview.',
    );
    await _pumpSpotlight(
      tester,
      item,
      discovery: true,
      inlineStatus: true,
      status: const Text('In your library'),
      size: const Size(960, 540),
      contentBottom: 260,
    );
    expect(tester.getCenter(find.text('2024')).dy, closeTo(tester.getCenter(find.text('In your library')).dy, 2));
    expect(
      tester.getBottomLeft(find.text('In your library')).dy,
      lessThanOrEqualTo(tester.getTopLeft(find.byType(TvSynopsis)).dy),
    );
    expect(tester.takeException(), isNull);
    final inlineLines = tester.widget<TvSynopsis>(find.byType(TvSynopsis)).title.maxLines!;
    await _pumpSpotlight(
      tester,
      item,
      discovery: true,
      status: const Text('In your library'),
      size: const Size(960, 540),
      contentBottom: 260,
    );
    final separateLines = tester.widget<TvSynopsis>(find.byType(TvSynopsis)).title.maxLines!;
    expect(inlineLines, greaterThan(separateLines));
  });
}
