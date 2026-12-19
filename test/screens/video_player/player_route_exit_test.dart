import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/providers/playback_state_provider.dart';
import 'package:luroka/services/playback_coordinator.dart';
import 'package:luroka/screens/video_player_screen.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/utils/video_player_navigation.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:provider/provider.dart';

import '../../test_helpers/media_items.dart';
import '../../test_helpers/mock_player_channels.dart';
import '../../test_helpers/prefs.dart';
import '../../test_helpers/pump.dart';
import '../../test_helpers/watch_together_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    resetSharedPreferencesForTest();
    SettingsService.resetForTesting();
    await SettingsService.getInstance();
  });

  // Route-global wakelock serialization spans these successive routes. Keep
  // their lifecycle on one clock, like the application, not separate FakeAsync zones.
  testWidgets('Back bounds removable routes without fencing Retry on a root route', (tester) async {
    for (final pushed in [true, false]) {
      final key = GlobalKey<VideoPlayerScreenState>();
      final navigator = GlobalKey<NavigatorState>();
      var initializations = 0;
      await withMockPlayerChannels(
        methodChannelName: 'com.luroka/mpv_player',
        eventChannelName: 'com.luroka/mpv_player/events',
        methodHandler: (call) async {
          if (call.method == 'initialize') {
            initializations++;
            return true;
          }
          if (call.method == 'observeProperty') {
            throw PlatformException(code: 'initialization_failure');
          }
          return null;
        },
        testBody: () async {
          final player = _TouchExitPlayer();
          try {
            final screen = VideoPlayerScreen(key: key, metadata: testMediaItem(), isOffline: true);
            await tester.pumpWidget(
              ChangeNotifierProvider(
                create: (_) => PlaybackStateProvider(),
                child: MaterialApp(
                  navigatorKey: navigator,
                  home: pushed ? const Scaffold(body: Text('Browse')) : screen,
                ),
              ),
            );
            if (pushed) {
              unawaited(VideoPlayerRoute(builder: (_) => screen).push(navigator.currentState!));
            }
            await pumpUntil(tester, () => find.widgetWithText(OutlinedButton, 'Back').evaluate().isNotEmpty);
            key.currentState!.player = player;
            await tester.tap(find.widgetWithText(OutlinedButton, 'Back'));
            await tester.pump();
            if (pushed) {
              await tester.tap(find.widgetWithText(OutlinedButton, 'Back'));
              await tester.pump(const Duration(seconds: 1));
              await tester.pump();
              expect(key.currentState, isNull);
              expect(find.text('Browse'), findsOneWidget);
              expect(player.pauseCalls, 1);
              var stoppedDone = false;
              final stopped = expectLater(
                PlaybackCoordinator.instance.shutdownVideo(),
                throwsA(isA<PlatformException>().having((error) => error.code, 'code', 'late_pause_failure')),
              ).whenComplete(() => stoppedDone = true);
              player.pauseGate.completeError(PlatformException(code: 'late_pause_failure'));
              await pumpUntil(tester, () => stoppedDone);
              await stopped;
              expect(find.text('Browse'), findsOneWidget);
              expect(tester.takeException(), isNull);
            } else {
              await tester.pump(const Duration(seconds: 2));
              expect(key.currentState, isNotNull);
              expect(player.pauseCalls, 0);
              await tester.tap(find.widgetWithText(FilledButton, 'Retry'));
              await pumpUntil(
                tester,
                () => initializations == 2 && find.widgetWithText(FilledButton, 'Retry').evaluate().isNotEmpty,
              );
            }
          } finally {
            if (!player.pauseGate.isCompleted) player.pauseGate.complete();
            await tester.pumpWidget(const SizedBox.shrink());
            var retirementDone = false;
            final retirement = PlaybackCoordinator.instance.shutdownVideo().whenComplete(() => retirementDone = true);
            await pumpUntil(tester, () => retirementDone);
            await retirement;
          }
        },
      );
    }
  });

  testWidgets('TV Back confirms a server-supplied trailer before leaving the player', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    final screen = await _pushHeldPlayer(tester, _TouchExitPlayer(), trailer: true);
    await tester.binding.handlePopRoute();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text(t.detailExtras.exitTrailer), findsOneWidget);
    await tester.tap(find.text(t.lurokaPlayerDesign.keepWatching));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(screen.key.currentState, isNotNull);
    await tester.binding.handlePopRoute();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    await tester.tap(find.text(t.common.exitApp));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(find.text('Browse'), findsOneWidget);
  });

  // A route pushed onto the player's own navigator inside the exit grace
  // period must not fence the accepted exit: the player leaves by identity
  // and the covering route stays put (#2290).
  testWidgets('Back removes a covered player route without taking the covering route', (tester) async {
    final player = _TouchExitPlayer();
    final screen = await _pushHeldPlayer(tester, player);
    final navigator = screen.navigator;
    await tester.binding.handlePopRoute();
    await tester.pump();
    // Held startup keeps cleanup pending, so the 1 s navigation budget is
    // what releases navigation: this push lands inside the grace period.
    unawaited(
      navigator.currentState!.push(MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('Cover')))),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(screen.key.currentState, isNotNull, reason: 'the pending cleanup still owns the grace period');
    expect(find.text('Cover'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump();
    expect(screen.key.currentState, isNull);
    expect(find.text('Cover'), findsOneWidget, reason: 'removing the player cannot take the covering route');
    expect(find.text('Browse'), findsNothing, reason: 'the exit must not unwind past the covering route');
    expect(player.pauseCalls, 1);
  });

  for (final platform in [TargetPlatform.iOS, TargetPlatform.android]) {
    for (final phone in [true, false]) {
      testWidgets('$platform player exit restores ${phone ? 'phone portrait' : 'tablet rotation'}', (tester) async {
        tester.view.devicePixelRatio = 2;
        tester.view.display.size = phone ? const Size(780, 1688) : const Size(2048, 2732);
        addTearDown(tester.view.reset);
        addTearDown(tester.view.display.reset);
        final calls = <MethodCall>[];
        final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
        messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
          calls.add(call);
          return null;
        });
        addTearDown(() => messenger.setMockMethodCallHandler(SystemChannels.platform, null));
        final player = _TouchExitPlayer();
        await _pushHeldPlayer(tester, player, platform: platform);
        calls.clear();

        await tester.binding.handlePopRoute();
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        await tester.pump();

        final orientation = calls.where((call) => call.method == 'SystemChrome.setPreferredOrientations').single;
        expect(
          orientation.arguments,
          phone
              ? ['DeviceOrientation.portraitUp']
              : [
                  'DeviceOrientation.portraitUp',
                  'DeviceOrientation.landscapeLeft',
                  'DeviceOrientation.portraitDown',
                  'DeviceOrientation.landscapeRight',
                ],
        );
        expect(find.text('Browse'), findsOneWidget);
      });
    }
  }
}

class _TouchExitPlayer extends FakeSyncPlayer {
  _TouchExitPlayer() : super(playing: true);

  final pauseGate = Completer<void>();
  int pauseCalls = 0;

  @override
  Future<void> abandonAudioFocus() async {}

  @override
  Future<bool> setVisible(bool visible, {bool restoreOnWindowVisible = false}) async => true;

  @override
  Future<void> pause() async {
    pauseCalls++;
    await pauseGate.future;
  }
}

/// Mounts a player route over a `Browse` root with startup held by music
/// arbitration and [player] already installed.
///
/// A second `VideoPlayerScreen` in this isolate never reaches `initialize` -
/// it inherits the predecessor's native-channel release, which no longer
/// settles once that test's clock is gone (see `test_helpers/hdr_startup.dart`).
/// The route-exit path does not need startup at all, and holding it also keeps
/// cleanup pending so the navigation budget governs the exit.
Future<({GlobalKey<VideoPlayerScreenState> key, GlobalKey<NavigatorState> navigator})> _pushHeldPlayer(
  WidgetTester tester,
  _TouchExitPlayer player, {
  TargetPlatform? platform,
  bool trailer = false,
}) async {
  final key = GlobalKey<VideoPlayerScreenState>();
  final navigator = GlobalKey<NavigatorState>();
  final initializationHold = Completer<void>();
  Future<void> holdInitialization() => initializationHold.future;
  PlaybackCoordinator.instance.registerMusicSession(stopAndDispose: holdInitialization);
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox.shrink());
    PlaybackCoordinator.instance.unregisterMusicSession(holdInitialization);
    if (!player.pauseGate.isCompleted) player.pauseGate.complete();
    if (!initializationHold.isCompleted) initializationHold.complete();
    await tester.pump();
  });
  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => PlaybackStateProvider(),
      child: MaterialApp(
        theme: platform == null ? null : ThemeData(platform: platform),
        navigatorKey: navigator,
        home: const Scaffold(body: Text('Browse')),
      ),
    ),
  );
  unawaited(
    VideoPlayerRoute(
      builder: (_) => VideoPlayerScreen(
        key: key,
        metadata: trailer
            ? testMediaItem(backend: MediaBackend.emby, kind: MediaKind.clip, raw: {'ExtraType': 'Trailer'})
            : testMediaItem(),
        isOffline: true,
      ),
    ).push(navigator.currentState!),
  );
  await tester.pump();
  key.currentState!.player = player;
  return (key: key, navigator: navigator);
}
