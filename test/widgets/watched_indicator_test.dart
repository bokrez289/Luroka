import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/show_watch_status.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/widgets/media_progress_bar.dart';
import 'package:luroka/widgets/unwatched_count_badge.dart';
import 'package:luroka/widgets/watched_indicator.dart';

import '../test_helpers/media_items.dart';
import '../test_helpers/prefs.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    resetSharedPreferencesForTest();
    SettingsService.resetForTesting();
    await SettingsService.getInstance();
  });

  Future<void> pump(WidgetTester tester, WatchedIndicator indicator) => tester.pumpWidget(
    MaterialApp(
      theme: monoTheme(MonoPalette.dark),
      home: SizedBox(width: 200, height: 300, child: indicator),
    ),
  );

  final watchedMovie = testMediaItem(id: 'movie', kind: MediaKind.movie, viewCount: 1);

  testWidgets('shows the watched checkmark by default', (tester) async {
    await pump(tester, WatchedIndicator(item: watchedMovie));

    expect(find.byIcon(Symbols.check_rounded), findsOneWidget);
  });

  testWidgets('a grouped show uses only the confirmed combined status', (tester) async {
    final show = testMediaItem(id: 'show', kind: MediaKind.show, leafCount: 1, viewedLeafCount: 1);
    await pump(tester, WatchedIndicator(item: show, groupedShowWatchStatus: const ShowWatchStatus()));
    expect(find.byIcon(Symbols.check_rounded), findsNothing);
    expect(find.byType(UnwatchedCountBadge), findsNothing);

    await pump(tester, WatchedIndicator(item: show, groupedShowWatchStatus: const ShowWatchStatus(remaining: 1)));
    expect(find.byIcon(Symbols.check_rounded), findsNothing);
    expect(tester.widget<UnwatchedCountBadge>(find.byType(UnwatchedCountBadge)).count, 1);

    await pump(tester, WatchedIndicator(item: show, groupedShowWatchStatus: const ShowWatchStatus(remaining: 0)));
    expect(find.byIcon(Symbols.check_rounded), findsOneWidget);
  });

  testWidgets('hides only the checkmark when watched indicators are off (#1998)', (tester) async {
    await SettingsService.instance.write(SettingsService.showWatchedIndicators, false);
    final partiallyWatchedShow = testMediaItem(id: 'show', kind: MediaKind.show, leafCount: 10, viewedLeafCount: 4);
    final inProgressMovie = testMediaItem(
      id: 'movie-2',
      kind: MediaKind.movie,
      durationMs: 100000,
      viewOffsetMs: 50000,
    );

    await pump(tester, WatchedIndicator(item: watchedMovie));
    expect(find.byIcon(Symbols.check_rounded), findsNothing);

    await pump(tester, WatchedIndicator(item: partiallyWatchedShow));
    expect(find.byType(UnwatchedCountBadge), findsOneWidget, reason: 'unwatched counts are a separate pref');

    await pump(tester, WatchedIndicator(item: inProgressMovie));
    expect(find.byType(MediaProgressBar), findsOneWidget, reason: 'progress bars are not indicators');
  });
}
