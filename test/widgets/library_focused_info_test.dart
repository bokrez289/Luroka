import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_rating.dart';
import 'package:luroka/widgets/library_focused_info.dart';

import '../test_helpers/media_items.dart';

void main() {
  testWidgets('focused library title prefers IMDb and falls back to the server score', (tester) async {
    final item = testMediaItem(id: 'movie', kind: MediaKind.movie, title: 'Movie').copyWith(
      rating: 9,
      ratings: const [
        MediaRatingSource(source: 'imdb', value: 7.3),
        MediaRatingSource(source: 'rottenTomatoesCritic', value: 8.6),
      ],
    );
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: FocusedMediaInfo(item: item))));
    expect(find.text('7.3'), findsOneWidget);
    expect(find.text('9.0'), findsNothing);
    expect(find.text('86%'), findsOneWidget);
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: FocusedMediaInfo(item: item.copyWith(ratings: const [])))));
    expect(find.text('9.0'), findsOneWidget);
  });
}
