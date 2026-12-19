import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/focus/focusable_action_bar.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/providers/multi_server_provider.dart';
import 'package:luroka/screens/music/queue_sheet.dart';
import 'package:luroka/services/music/music_playback_service.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/widgets/app_icon.dart';
import 'package:luroka/widgets/music/track_row.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:provider/provider.dart';

import '../../test_helpers/media_items.dart';
import '../../test_helpers/multi_server_fixtures.dart';
import '../../test_helpers/prefs.dart';
import '../../test_helpers/stub_music_playback_service.dart';

MediaItem _track(String id, String title) => testMediaItem(
  id: id,
  backend: MediaBackend.plex,
  kind: MediaKind.track,
  title: title,
  parentId: 'album_1',
  parentTitle: 'First Light',
  grandparentId: 'artist_1',
  grandparentTitle: 'Test Artist',
  durationMs: 180000,
  serverId: 'server_1',
  serverName: 'Server',
);

/// Fixed-state fake queue: three tracks, playing the middle one — so the
/// sheet renders history, current, and upcoming rows at once.
class _FakeQueueService extends StubMusicPlaybackService {
  final List<MediaItem> tracks;
  final List<int> jumps = [];
  final List<(int, int)> moves = [];

  _FakeQueueService(this.tracks);

  @override
  MediaItem? get currentTrack => tracks[1];

  @override
  MusicPlaybackStatus get status => MusicPlaybackStatus.playing;

  @override
  List<MediaItem> get queue => tracks;

  @override
  int get currentIndex => 1;

  @override
  Future<void> jumpTo(int index) async {
    jumps.add(index);
  }

  @override
  void reorder(int from, int to) => moves.add((from, to));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    resetSharedPreferencesForTest();
    SettingsService.resetForTesting();
    LocaleSettings.setLocaleSync(AppLocale.en);
    await SettingsService.getInstance();
  });

  Widget wrap(MusicPlaybackService service) {
    addTearDown(service.dispose);
    final multiServerProvider = testMultiServer().provider;

    return TranslationProvider(
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider<MultiServerProvider>.value(value: multiServerProvider),
          ChangeNotifierProvider<MusicPlaybackService>.value(value: service),
        ],
        child: MaterialApp(
          theme: monoTheme(MonoPalette.dark),
          home: const Scaffold(body: SizedBox(width: 500, height: 700, child: QueueSheet())),
        ),
      ),
    );
  }

  testWidgets('renders header and the full queue including history', (tester) async {
    final service = _FakeQueueService([_track('t1', 'Alpha'), _track('t2', 'Beta'), _track('t3', 'Gamma')]);

    await tester.pumpWidget(wrap(service));
    // pumpAndSettle would never settle: the current-track equalizer animates
    // forever while the fake reports "playing".
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text(t.music.queue), findsOneWidget);
    expect(find.text(t.music.trackCount(n: 3)), findsOneWidget);

    // The whole queue renders as TrackRows: played, current, and upcoming.
    expect(find.byType(TrackRow), findsNWidgets(3));
    expect(find.text('Alpha'), findsOneWidget);
    expect(find.text('Beta'), findsOneWidget);
    expect(find.text('Gamma'), findsOneWidget);
  });

  testWidgets('renders all queue header action icons at 20px', (tester) async {
    final service = _FakeQueueService([_track('t1', 'Alpha'), _track('t2', 'Beta'), _track('t3', 'Gamma')]);

    await tester.pumpWidget(wrap(service));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    final headerIcons = tester
        .widgetList<AppIcon>(find.descendant(of: find.byType(FocusableActionBar), matching: find.byType(AppIcon)))
        .toList();

    expect(headerIcons, hasLength(3));
    expect(headerIcons.map((icon) => icon.size), everyElement(20));
  });

  testWidgets('tapping a played or upcoming row jumps to its queue index', (tester) async {
    final service = _FakeQueueService([_track('t1', 'Alpha'), _track('t2', 'Beta'), _track('t3', 'Gamma')]);

    await tester.pumpWidget(wrap(service));
    // pumpAndSettle would never settle: the current-track equalizer animates
    // forever while the fake reports "playing".
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    await tester.tap(find.text('Gamma'));
    await tester.pump();
    await tester.tap(find.text('Alpha'));
    await tester.pump();

    expect(service.jumps, [2, 0]);
  });

  testWidgets('TV queue offers remote-accessible move actions', (tester) async {
    // Real Apple TV is never a desktop OS; pin that so the Linux test host
    // does not leak desktop drag editing into the remote simulation.
    PlatformDetector.debugSetIsDesktopOSOverride(false);
    addTearDown(() => PlatformDetector.debugSetIsDesktopOSOverride(null));
    TvDetectionService.debugSetAppleTVOverride(true);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    final service = _FakeQueueService([_track('t1', 'Alpha'), _track('t2', 'Beta'), _track('t3', 'Gamma')]);
    await tester.pumpWidget(wrap(service));
    await tester.pump(const Duration(milliseconds: 300));
    final row = find.ancestor(of: find.text('Gamma'), matching: find.byType(TrackRow));
    final focus = tester.widget<Focus>(find.descendant(of: row, matching: find.byType(Focus)).first).focusNode!;
    focus.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text(t.homeLayout.moveUp), findsOneWidget);
    await tester.tap(find.text(t.homeLayout.moveUp));
    await tester.pump(const Duration(milliseconds: 300));
    expect(service.moves, [(2, 1)]);
  });
}
