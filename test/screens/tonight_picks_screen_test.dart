import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/focus/focusable_wrapper.dart';
import 'package:luroka/focus/input_mode_tracker.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/tonight_picks.dart';
import 'package:luroka/screens/tonight_picks_screen.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/utils/media_image_helper.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:luroka/widgets/optimized_media_image.dart';

MediaItem movie(String id, {int? minutes = 80, int watched = 0, List<String> genres = const ['Comedy']}) =>
    MediaItem.plex(
      id: id,
      kind: MediaKind.movie,
      title: 'Movie $id',
      serverId: 'server',
      year: 2020,
      durationMs: minutes == null ? null : minutes * 60000,
      viewCount: watched,
      genres: genres,
    );

void main() {
  test('filters exclude watched titles and require a known runtime when capped', () {
    final movies = [
      movie('short'),
      movie('boundary', minutes: 90),
      movie('long', minutes: 91),
      movie('unknown', minutes: null),
      movie('watched', watched: 1),
      movie('drama', genres: ['Drama']),
      movie('started').copyWith(viewOffsetMs: 120000),
    ];
    expect(filterTonightPicks(movies, maxMinutes: 90).map((item) => item.id), ['short', 'boundary', 'drama']);
    expect(filterTonightPicks(movies).map((item) => item.id), ['short', 'boundary', 'long', 'unknown', 'drama']);
  });

  test('matches any selected genre, detects animation on another copy, and ranks stronger varied picks', () {
    final igor = movie('igor', genres: ['Comedy', 'Fantasy', 'Horror', 'Family', ' Animation ']);
    final igorCopy = igor.copyWith(id: 'another-igor', serverId: 'other', genres: ['Comedy']);
    final comedy = movie('comedy');
    final action = movie('action', genres: ['Action']);
    final drama = movie('drama', genres: ['Drama']);
    const genres = {'comedy', 'action'};
    final source = [igor, igorCopy, comedy, action, drama];

    final mixed = filterTonightPicks(source, genres: genres);
    expect(mixed, [igor, comedy, action]);
    expect(nextTonightPick(mixed, [], genres), comedy);
    expect(nextTonightPick(mixed, [comedy], genres), action);
    final localized = igor.copyWith(genres: ['Comedy', ' Animación ']);
    expect(filterTonightPicks([localized, ...source], genres: genres, animation: TonightAnimation.exclude), [
      comedy,
      action,
    ]);
    expect(filterTonightPicks([igorCopy, ...source], genres: genres, animation: TonightAnimation.only), [igorCopy]);
    expect(filterTonightPicks([igorCopy, comedy], dismissed: [igor]), [comedy]);
  });

  testWidgets('shortlist opens details and shows remaining picks without repeats', (tester) async {
    MediaItem? opened;
    await tester.pumpWidget(
      MaterialApp(
        theme: monoTheme(MonoPalette.dark),
        home: TonightPicksScreen(
          load: (_, _) async => (items: List.generate(4, (index) => movie('$index')), incomplete: false),
          loadGenres: () async => {},
          isCurrent: () => true,
          visible: (_) => true,
          resolveClient: (_) => null,
          onDetails: (item) => opened = item,
          onPlay: (_) async {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Movie 0'), findsNWidgets(2));
    expect(find.text('Movie 2'), findsOneWidget);
    expect(find.text('Movie 3'), findsNothing);
    await tester.tap(find.text(t.tonight.details));
    expect(opened?.id, '0');
    await tester.tap(find.text(t.activityStats.showMore));
    await tester.pumpAndSettle();
    expect(find.text('Movie 3'), findsNWidgets(2));
    expect(find.text('Movie 0'), findsNothing);
    expect(find.text(t.activityStats.showMore), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('TV focus dissolves to the next film and Play opens the focused movie', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    tester.view.physicalSize = const Size(960, 540);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    MediaItem? opened;
    await tester.pumpWidget(
      InputModeTracker(
        child: MaterialApp(
          theme: monoTheme(MonoPalette.dark),
          home: TonightPicksScreen(
            load: (_, _) async => (
              items: [
                for (final id in ['first', 'second', 'third']) movie(id).copyWith(artPath: '/backdrop/$id'),
              ],
              incomplete: false,
            ),
            loadGenres: () async => {'comedy': 'Comedy'},
            isCurrent: () => true,
            visible: (_) => true,
            resolveClient: (_) => null,
            onDetails: (_) {},
            onPlay: (item) async => opened = item,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      tester
          .widgetList<OptimizedMediaImage>(find.byType(OptimizedMediaImage))
          .where((image) => image.imageType == ImageType.featureArt)
          .single
          .imagePath,
      '/backdrop/first',
    );
    expect(tester.getBottomLeft(find.text('Movie third')).dy, lessThan(540));
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    void focus(Finder text) {
      final control = find.ancestor(of: text, matching: find.byType(FocusableWrapper)).first;
      final ink = find.descendant(of: control, matching: find.byType(InkWell));
      Focus.of(tester.element(ink)).requestFocus();
    }

    focus(find.text('Movie first').last);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(find.text('Movie second'), findsNWidgets(2));
    focus(find.text(t.common.play));
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(opened?.id, 'second');
    expect(tester.takeException(), isNull);
  });

  testWidgets('phone uses compact minutes and keeps the other slots when swapping', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final igor = movie('Igor', genres: ['Comedy', 'Animation']);
    final long = movie('long', minutes: 101);
    final first = movie('first');
    final second = movie('second', genres: ['Action']);
    final third = movie('third');
    final fourth = movie('fourth');
    final fifth = movie('fifth');
    final requests = <Set<String>>[];
    await tester.pumpWidget(
      MaterialApp(
        theme: monoTheme(MonoPalette.dark),
        home: TonightPicksScreen(
          load: (_, genres) async {
            requests.add(genres);
            return (items: [igor, long, first, second, third, fourth, fifth], incomplete: false);
          },
          loadGenres: () async => {'action': 'Action', 'comedy': 'Comedy'},
          isCurrent: () => true,
          visible: (_) => true,
          resolveClient: (_) => null,
          onDetails: (_) {},
          onPlay: (_) async {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.tonight.anyLength));
    await tester.pumpAndSettle();
    await tester.tap(find.text('90 min'));
    await tester.pumpAndSettle();
    expect(find.text('Up to 90 min'), findsOneWidget);
    expect(find.text('10 min to spare'), findsOneWidget);
    await tester.tap(find.text(t.tonight.genres));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Action'));
    await tester.tap(find.text('Comedy'));
    await tester.tap(find.text(t.common.save));
    await tester.pumpAndSettle();
    expect(requests.last, {'action', 'comedy'});
    await tester.tap(find.text(t.tonight.animation));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.tonight.noAnimation));
    await tester.pumpAndSettle();
    expect(find.text('Movie first'), findsNWidgets(2));
    expect(find.text('Movie second'), findsOneWidget);
    expect(find.text('Movie Igor'), findsNothing);
    await tester.tap(find.text(t.tonight.swap));
    await tester.pumpAndSettle();
    expect(find.text('Movie first'), findsNothing);
    expect(find.text('Movie second'), findsOneWidget);
    expect(find.text('Movie third'), findsOneWidget);
    expect(find.text('Movie fourth'), findsNWidgets(2));
    await tester.tap(find.text('Movie second'));
    await tester.pumpAndSettle();
    expect(find.text('Movie second'), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });

  testWidgets('looking for more fills a sparse shortlist without replacing or repeating picks', (tester) async {
    final initial = movie('original');
    final duplicate = initial.copyWith(id: 'another-copy', serverId: 'other');
    final second = movie('second');
    var calls = 0;
    await tester.pumpWidget(
      MaterialApp(
        theme: monoTheme(MonoPalette.dark),
        builder: (context, child) =>
            MediaQuery(data: MediaQuery.of(context).copyWith(disableAnimations: true), child: child!),
        home: TonightPicksScreen(
          load: (_, _) async =>
              ++calls == 1 ? (items: [initial], incomplete: true) : (items: [duplicate, second], incomplete: false),
          loadGenres: () async => {},
          isCurrent: () => true,
          visible: (_) => true,
          resolveClient: (_) => null,
          onDetails: (_) {},
          onPlay: (_) async {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.widget<AnimatedSwitcher>(find.byType(AnimatedSwitcher)).duration, Duration.zero);
    final more = find.text(t.tonight.newSample);
    await tester.ensureVisible(more);
    await tester.tap(more);
    await tester.pumpAndSettle();
    expect(find.text('Movie original'), findsNWidgets(2));
    expect(find.text('Movie second'), findsOneWidget);
    expect(find.text(t.tonight.newSample), findsNothing);
  });
}
