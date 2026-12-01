import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_role.dart';
import 'package:luroka/widgets/video_controls/widgets/cinematic_pause_screen.dart';

import '../test_helpers/media_items.dart';

void main() {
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
    cast.complete(const [MediaRole(tag: 'Actor', role: 'Character')]);
    await tester.pump();
    await tester.pump();
    expect(find.text('Actor'), findsOneWidget);
    expect(find.text('Character'), findsOneWidget);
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
