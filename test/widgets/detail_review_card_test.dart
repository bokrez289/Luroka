import 'dart:async';
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/widgets/detail_review_card.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:luroka/utils/trailer_urls.dart';
import 'package:luroka/screens/trailer_player_screen.dart';
import 'package:luroka/services/playback_coordinator.dart';
import 'package:luroka/mpv/mpv.dart';
import '../test_helpers/watch_together_fakes.dart';

void main() {
  tearDown(() => TvDetectionService.debugSetAppleTVOverride(null));

  test('trailers skip bad references and collapse duplicate provider links', () {
    expect(
      trailerCandidates([
        'https://youtu.be/broken',
        'http://www.youtube.com/v/abcdefghijk',
        'https://www.youtube-nocookie.com/embed/abcdefghijk/',
        'abcdefghijk',
        'intent://not-a-video',
        'file:///local.mp4',
        'https://example.com/trailer.mp4?token=abc',
        'https://youtu.be/12345678901?t=2',
      ]),
      [
        'https://www.youtube.com/watch?v=abcdefghijk',
        'https://example.com/trailer.mp4?token=abc',
        'https://www.youtube.com/watch?v=12345678901',
      ],
    );
  });

  testWidgets('a slow resolver falls back once and retry restarts inside the app', (tester) async {
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const channel = MethodChannel('com.luroka/trailers');
    final slow = Completer<Object?>();
    final attempts = <String>[];
    var resolves = 0;
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'resolve') {
        resolves++;
        if (resolves == 1) return slow.future;
        throw PlatformException(code: 'unavailable');
      }
      if (call.method == 'openEmbedded') attempts.add(call.arguments['key'] as String);
      return false;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    await tester.pumpWidget(
      const MaterialApp(
        home: TrailerPlayerScreen(
          url: 'https://youtu.be/abcdefghijk',
          alternatives: ['https://youtube.com/watch?v=abcdefghijk', 'https://youtu.be/12345678901'],
          title: 'Preview',
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(attempts, ['abcdefghijk', '12345678901']);
    slow.complete({'url': 'https://example.com/stale.mp4'});
    await tester.pump();
    expect(find.byType(Video), findsNothing);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(resolves, 2);
    expect(attempts, ['abcdefghijk', '12345678901', 'abcdefghijk', '12345678901']);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('a TV player switch waits for the exit choice during lookup', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const channel = MethodChannel('com.luroka/trailers');
    final pending = Completer<Object?>();
    final embedded = Completer<bool>();
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      if (call.method == 'resolve') return pending.future;
      if (call.method == 'openEmbedded') return embedded.future;
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: Text('Details'))));
    unawaited(
      tester
          .state<NavigatorState>(find.byType(Navigator))
          .push(
            MaterialPageRoute<void>(
              builder: (_) => const TrailerPlayerScreen(url: 'https://youtu.be/abcdefghijk', title: 'Preview'),
            ),
          ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text(t.detailExtras.exitTrailer), findsOneWidget);
    pending.completeError(PlatformException(code: 'unavailable'));
    await tester.pump();
    expect(calls.single.method, 'resolve');
    await tester.tap(find.text(t.lurokaPlayerDesign.keepWatching));
    await tester.pump();
    expect(calls.last.method, 'openEmbedded');
    expect(calls.last.arguments['tv'], isTrue);
    expect(calls.last.arguments['exitQuestion'], t.detailExtras.exitTrailer);
    embedded.complete(true);
    await tester.pumpAndSettle();
    expect(find.text('Details'), findsOneWidget);
    expect(calls, hasLength(2));
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('Back during lookup cancels playback before a late result can open', (tester) async {
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const channel = MethodChannel('com.luroka/trailers');
    final pending = Completer<Object?>();
    var started = false;
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'resolve');
      started = true;
      return pending.future;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    var created = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => TrailerPlayerScreen(
                    url: 'https://youtu.be/abcdefghijk',
                    title: 'Preview',
                    playerFactory: () {
                      created = true;
                      return _PreviewPlayer();
                    },
                  ),
                ),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(started, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(TrailerPlayerScreen), findsNothing);
    pending.complete({'url': 'https://example.com/late.mp4'});
    await tester.pump();
    expect(created, isFalse);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('preview waits for native initialization and reveals its native video plane after the first frame', (
    tester,
  ) async {
    final player = _PreviewPlayer();
    const channel = 'dev.flutter.pigeon.wakelock_plus_platform_interface.WakelockPlusApi.toggle';
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMessageHandler(
      channel,
      (_) async => const StandardMessageCodec().encodeMessage([null]),
    );
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMessageHandler(channel, null),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: TrailerPlayerScreen(
          url: 'https://example.com/trailer.mp4',
          title: 'An example film',
          artwork: const ColoredBox(key: ValueKey('test-backdrop'), color: Colors.blue),
          playerFactory: () => player,
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(Video), findsNothing);
    expect(find.text('An example film'), findsOneWidget);
    expect(find.byKey(const ValueKey('test-backdrop')), findsOneWidget);
    expect(find.text(t.videoControls.loadingVideo), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    player.initialized.complete(true);
    await tester.pump();
    await tester.pump();
    expect(find.byType(Video), findsOneWidget);
    expect(find.text(t.detailExtras.startingPlayback), findsOneWidget);
    expect(find.byKey(const ValueKey('trailer-controls')), findsNothing);
    expect(tester.widget<Scaffold>(find.byType(Scaffold)).backgroundColor, Colors.transparent);
    player.emitPlaybackRestart();
    await tester.pump();
    expect(tester.widget<Video>(find.byType(Video)).hasFirstFrame!.value, isTrue);
    expect(find.byKey(const ValueKey('test-backdrop')), findsNothing);
    expect(find.text(t.detailExtras.startingPlayback), findsNothing);
    expect(find.byKey(const ValueKey('trailer-controls')), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    await tester.runAsync(() => tester.pumpWidget(const SizedBox()));
    await tester.pumpAndSettle();
    await tester.runAsync(() => PlaybackCoordinator.instance.shutdownVideo());
    expect(player.disposed, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('trailer controls hide while playing and wake without pausing on TV select', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final player = _PreviewPlayer();
    const channel = 'dev.flutter.pigeon.wakelock_plus_platform_interface.WakelockPlusApi.toggle';
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMessageHandler(
      channel,
      (_) async => const StandardMessageCodec().encodeMessage([null]),
    );
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMessageHandler(channel, null),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: TrailerPlayerScreen(
          url: 'https://example.com/trailer.mp4',
          title: 'Trailer',
          playerFactory: () => player,
        ),
      ),
    );
    player.initialized.complete(true);
    await tester.pump();
    await tester.pump();
    player.emitPlaying(true);
    player.emitPlaybackRestart();
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.widget<AnimatedOpacity>(find.byKey(const ValueKey('trailer-controls'))).opacity, 0);
    expect(tester.widget<AnimatedOpacity>(find.byKey(const ValueKey('trailer-header'))).opacity, 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pump();
    expect(tester.widget<AnimatedOpacity>(find.byKey(const ValueKey('trailer-controls'))).opacity, 1);
    expect(player.commandLog, isNot(contains('pause')));
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.widget<AnimatedOpacity>(find.byKey(const ValueKey('trailer-controls'))).opacity, 0);
    await tester.tapAt(const Offset(100, 100));
    await tester.pump();
    expect(tester.widget<AnimatedOpacity>(find.byKey(const ValueKey('trailer-controls'))).opacity, 1);
    player.emitPlaying(false);
    await tester.pump();
    await tester.pump(const Duration(seconds: 5));
    expect(tester.widget<AnimatedOpacity>(find.byKey(const ValueKey('trailer-controls'))).opacity, 1);
    await tester.runAsync(() => tester.pumpWidget(const SizedBox()));
    await tester.pumpAndSettle();
    await tester.runAsync(() => PlaybackCoordinator.instance.shutdownVideo());
  });

  testWidgets('compact trailer controls respect the cutout and seek only on release', (tester) async {
    tester.view.physicalSize = const Size(360, 720);
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 42, bottom: 24);
    addTearDown(tester.view.reset);
    final player = _PreviewPlayer()..initialized.complete(true);
    const channel = 'dev.flutter.pigeon.wakelock_plus_platform_interface.WakelockPlusApi.toggle';
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMessageHandler(channel, (_) async => const StandardMessageCodec().encodeMessage([null]));
    addTearDown(() => messenger.setMockMessageHandler(channel, null));
    await tester.pumpWidget(
      MaterialApp(
        home: TrailerPlayerScreen(
          title: 'A very long film title that wraps across two lines on a phone',
          url: 'https://example.com/trailer.mp4',
          playerFactory: () => player,
        ),
      ),
    );
    await tester.pump();
    player.emitDuration(const Duration(minutes: 2));
    player.emitPlaybackRestart();
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byIcon(Icons.close_rounded)).dy, greaterThan(42));
    expect(tester.getBottomLeft(find.byType(Slider)).dy, lessThan(696));
    final gesture = await tester.startGesture(tester.getCenter(find.byType(Slider)));
    await gesture.moveBy(const Offset(24, 0));
    await tester.pump();
    expect(player.commandLog, isEmpty);
    await gesture.up();
    await tester.pump();
    expect(player.commandLog.single, startsWith('seek:'));
    expect(player.state.position.inSeconds, greaterThan(60));
    await tester.runAsync(() => tester.pumpWidget(const SizedBox()));
    await tester.pumpAndSettle();
    await tester.runAsync(() => PlaybackCoordinator.instance.shutdownVideo());
  });

  testWidgets('TV Back pauses the trailer, keeps the playhead on cancel and exits only on confirmation', (
    tester,
  ) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    tester.view.physicalSize = const Size(960, 540);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final player = _PreviewPlayer()..initialized.complete(true);
    const channel = 'dev.flutter.pigeon.wakelock_plus_platform_interface.WakelockPlusApi.toggle';
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMessageHandler(channel, (_) async => const StandardMessageCodec().encodeMessage([null]));
    addTearDown(() => messenger.setMockMessageHandler(channel, null));
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: Text('Details'))));
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    unawaited(
      navigator.push(
        MaterialPageRoute<void>(
          builder: (_) => TrailerPlayerScreen(
            url: 'https://example.com/trailer.mp4',
            title: 'Preview',
            playerFactory: () => player,
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    player.emitDuration(const Duration(seconds: 133));
    player.emitPlaying(true);
    player.emitPlaybackRestart();
    await tester.pumpAndSettle();
    expect(find.text('2:13'), findsOneWidget);
    await tester.tap(find.byTooltip(t.videoControls.seekForwardButton(seconds: 10)));
    await tester.pumpAndSettle();
    expect(player.state.position.inSeconds, 10);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text(t.detailExtras.exitTrailer), findsOneWidget);
    expect(player.state.playing, isFalse);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(player.state.playing, isTrue);
    expect(player.state.position.inSeconds, 10);
    await player.pause();
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.lurokaPlayerDesign.keepWatching));
    await tester.pumpAndSettle();
    expect(player.state.playing, isFalse);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.common.exitApp));
    await tester.pumpAndSettle();
    expect(find.text('Details'), findsOneWidget);
    expect(find.byType(TrailerPlayerScreen), findsNothing);
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump();
    expect(player.disposed, isTrue);
  });

  for (final failure in ['resolve', 'region_blocked', 'open', 'error', 'timeout']) {
    testWidgets('YouTube $failure failure tries embedded playback once', (tester) async {
      final player = _PreviewPlayer()..failOpen = failure == 'open';
      player.initialized.complete(true);
      const wakelock = 'dev.flutter.pigeon.wakelock_plus_platform_interface.WakelockPlusApi.toggle';
      final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMessageHandler(wakelock, (_) async => const StandardMessageCodec().encodeMessage([null]));
      const trailers = MethodChannel('com.luroka/trailers');
      final embedded = Completer<bool>();
      var embeddedCalls = 0;
      var closeCalls = 0;
      messenger.setMockMethodCallHandler(trailers, (call) async {
        if (call.method == 'resolve') {
          if (failure == 'region_blocked') throw PlatformException(code: failure);
          if (failure == 'resolve') throw PlatformException(code: 'unavailable');
          if (failure == 'timeout') await Future<void>.delayed(const Duration(seconds: 2));
          return {'url': 'https://example.com/expired-trailer.mp4'};
        }
        if (call.method == 'openEmbedded') {
          embeddedCalls++;
          expect(call.arguments['exitQuestion'], t.detailExtras.exitTrailer);
          expect(call.arguments['keepLabel'], t.lurokaPlayerDesign.keepWatching);
          expect(call.arguments['tv'], PlatformDetector.isTV());
          expect(
            call.arguments['loadingLabel'],
            failure == 'region_blocked' ? t.detailExtras.tryingAlternate : t.detailExtras.switchingPlayer,
          );
          expect(call.arguments['key'], failure == 'region_blocked' ? '12345678901' : 'abcdefghijk');
          if (failure != 'resolve' && failure != 'region_blocked') expect(player.disposed, isTrue);
          return embedded.future;
        }
        if (call.method == 'closeEmbedded') {
          closeCalls++;
          if (!embedded.isCompleted) embedded.complete(true);
        }
        return null;
      });
      addTearDown(() {
        messenger.setMockMethodCallHandler(trailers, null);
        messenger.setMockMessageHandler(wakelock, null);
      });
      await tester.pumpWidget(
        MaterialApp(
          home: TrailerPlayerScreen(
            url: failure == 'resolve'
                ? 'https://www.youtube.com/embed/abcdefghijk'
                : 'https://www.youtube.com/watch?v=abcdefghijk',
            title: 'Trailer',
            alternatives: failure == 'region_blocked' ? const ['https://youtu.be/12345678901'] : const [],
            playerFactory: () => player,
          ),
        ),
      );
      await tester.pump();
      await tester.pump();
      if (failure == 'error') {
        player.emitError(const PlayerError('HTTP 403'));
        player.emitError(const PlayerError('Unable to open stream'));
      }
      if (failure == 'timeout') {
        await tester.pump(const Duration(seconds: 2));
        await tester.pump(const Duration(seconds: 3));
        expect(embeddedCalls, 0);
        expect(find.text(t.detailExtras.startingPlayback), findsOneWidget);
        await tester.pump(const Duration(seconds: 1));
      }
      // Fake stream disposal completes on the real event loop.
      await tester.runAsync(() async {
        await Future<void>.delayed(Duration.zero);
      });
      await tester.pump();
      expect(embeddedCalls, 1);
      expect(find.text('Open original video'), findsNothing);
      expect(find.byType(Video), findsNothing);
      if (failure == 'error') {
        // Final embedded failure must show the ordinary external fallback,
        // never retry the same session indefinitely.
        embedded.complete(false);
        await tester.pump();
        expect(find.text('Open original video'), findsOneWidget);
        expect(embeddedCalls, 1);
      }
      await tester.runAsync(() => tester.pumpWidget(const SizedBox()));
      await tester.pumpAndSettle();
      await tester.runAsync(() => PlaybackCoordinator.instance.shutdownVideo());
      if (failure != 'error') expect(closeCalls, 1);
      expect(tester.takeException(), isNull);
    }, variant: TargetPlatformVariant.only(TargetPlatform.android));
  }

  testWidgets('YouTube trailer allows a sharper HLS stream', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(defaultTargetPlatform == TargetPlatform.iOS);
    final player = _PreviewPlayer();
    player.initialized.complete(true);
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const wakelock = 'dev.flutter.pigeon.wakelock_plus_platform_interface.WakelockPlusApi.toggle';
    const trailers = MethodChannel('com.luroka/trailers');
    messenger.setMockMessageHandler(wakelock, (_) async => const StandardMessageCodec().encodeMessage([null]));
    messenger.setMockMethodCallHandler(trailers, (call) async {
      if (call.method == 'resolve') return {'url': 'https://example.com/preview.m3u8'};
      return null;
    });
    addTearDown(() {
      messenger.setMockMethodCallHandler(trailers, null);
      messenger.setMockMessageHandler(wakelock, null);
    });
    await tester.pumpWidget(
      MaterialApp(
        home: TrailerPlayerScreen(
          url: 'https://www.youtube.com/watch?v=abcdefghijk',
          title: 'Trailer',
          playerFactory: () => player,
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(player.properties['hls-bitrate'], '8000000');
    await tester.runAsync(() => tester.pumpWidget(const SizedBox()));
    await tester.pumpAndSettle();
    await tester.runAsync(() => PlaybackCoordinator.instance.shutdownVideo());
  }, variant: TargetPlatformVariant({TargetPlatform.android, TargetPlatform.iOS}));

  testWidgets('TV review reader scrolls with the remote and Back restores its opener', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    final item = MediaItem(
      id: 'review',
      backend: MediaBackend.jellyfin,
      kind: MediaKind.clip,
      title: 'Actual reviewer',
      summary: List.filled(100, 'A long, attributed written review.').join('\n'),
      raw: {'detailReview': true, 'reviewSource': 'TMDb', 'reviewRating': 8.0},
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              autofocus: true,
              onPressed: () => unawaited(showDetailReview(context, item)),
              child: const Text('Read'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Read'));
    await tester.pumpAndSettle();
    expect(find.text('Actual reviewer'), findsOneWidget);
    expect(find.text('TMDb · 8.0/10'), findsOneWidget);
    final scrollable = tester.state<ScrollableState>(find.byType(Scrollable).last);
    expect(scrollable.position.pixels, 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(scrollable.position.pixels, greaterThan(0));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
    expect(find.text('Read'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Linux sends the watch URL to mpv and retires a failed session on Back', (tester) async {
    final player = _PreviewPlayer()..failOpen = true;
    player.initialized.complete(true);
    const channel = 'dev.flutter.pigeon.wakelock_plus_platform_interface.WakelockPlusApi.toggle';
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMessageHandler(channel, (_) async => const StandardMessageCodec().encodeMessage([null]));
    addTearDown(() => messenger.setMockMessageHandler(channel, null));
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => TrailerPlayerScreen(
                    url: 'https://www.youtube.com/watch?v=abcdefghijk',
                    title: 'Trailer',
                    playerFactory: () => player,
                  ),
                ),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(player.properties['ytdl-format'], contains('1080'));
    expect(player.opened, 'https://www.youtube.com/watch?v=abcdefghijk');
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
    expect(find.text('Open original video'), findsOneWidget);
    expect(PlaybackCoordinator.instance.hasVideoSession, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(TrailerPlayerScreen), findsNothing);
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
    expect(PlaybackCoordinator.instance.hasVideoSession, isFalse);
    expect(tester.takeException(), isNull);
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));
}

class _PreviewPlayer extends FakeSyncPlayer {
  String? opened;
  final initialized = Completer<bool>();
  bool failOpen = false;
  @override
  Future<bool> requestAudioFocus() => initialized.future;
  @override
  Future<void> abandonAudioFocus() async {}
  @override
  Future<void> open(
    Media media, {
    bool play = true,
    bool isLive = false,
    List<SubtitleTrack>? externalSubtitles,
    Duration? timelineDuration,
    Duration timelineOffset = Duration.zero,
  }) async {
    opened = media.uri;
    if (failOpen) throw StateError('Expired trailer stream');
    emitFileStarted();
  }
}
