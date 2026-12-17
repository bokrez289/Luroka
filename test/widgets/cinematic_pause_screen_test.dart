import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_role.dart';
import 'package:luroka/widgets/video_controls/widgets/cinematic_pause_screen.dart';

import '../test_helpers/media_items.dart';

void main() {
  testWidgets('scene timing selects only matching cast and falls back outside the interval', (tester) async {
    final item = testMediaItem(
      title: 'Episode #2.8',
      kind: MediaKind.episode,
      grandparentTitle: 'Stick',
      parentIndex: 2,
      index: 8,
      roles: const [
        MediaRole(tag: 'Series regular'),
        MediaRole(tag: 'Guest', startMs: 1000, endMs: 3000),
      ],
    );
    for (final seconds in [1, 3]) {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CinematicPauseScreen(
              item: item,
              position: Duration(seconds: seconds),
              remaining: Duration.zero,
              hideSpoilers: false,
            ),
          ),
        ),
      );
      expect(find.text('Guest'), findsOneWidget);
      expect(find.text('Series regular'), seconds == 1 ? findsNothing : findsOneWidget);
      expect(find.textContaining('Episode #2.8'), findsNothing);
      expect(find.textContaining('Season 2'), findsOneWidget);
    }
  });

  testWidgets('cast can arrive after pause without cutting the synopsis mid-word', (tester) async {
    final cast = Completer<List<MediaRole>?>();
    final sentence = '${List.filled(48, 'example').join(' ')}.';
    final item = testMediaItem(title: 'Movie', summary: '$sentence ${List.filled(30, 'ending').join(' ')}');
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CinematicPauseScreen(
            item: item,
            remaining: Duration.zero,
            hideSpoilers: false,
            castDetails: cast.future,
          ),
        ),
      ),
    );
    expect(find.text(sentence), findsOneWidget);
    expect(find.text(t.discover.cast), findsNothing);
    const actor = 'Alexander Christopher';
    const otherActor = 'Rhea Seehorn';
    cast.complete(const [MediaRole(tag: actor, role: 'Character'), MediaRole(tag: otherActor)]);
    await tester.pump();
    await tester.pump();
    final first = find.text(actor);
    final second = find.text(otherActor);
    expect(tester.widget<Text>(first).maxLines, 2);
    expect(tester.getRect(second).left - tester.getRect(first).right, greaterThan(8));
    expect(find.text('Character'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('pause screen hides unseen episode spoilers and cast', (tester) async {
    LocaleSettings.setLocaleSync(AppLocale.en);
    final item = testMediaItem(id: 'episode', kind: MediaKind.episode, title: 'Secret episode').copyWith(
      grandparentTitle: 'Series',
      summary: 'Secret plot',
      roles: const [MediaRole(tag: 'Secret actor')],
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CinematicPauseScreen(item: item, remaining: const Duration(minutes: 30), hideSpoilers: true),
        ),
      ),
    );
    expect(find.text('Series'), findsOneWidget);
    expect(find.text('Secret episode'), findsNothing);
    expect(find.text('Secret plot'), findsNothing);
    expect(find.text('Secret actor'), findsNothing);
    expect(find.text(t.common.resume), findsOneWidget);
  });
}
