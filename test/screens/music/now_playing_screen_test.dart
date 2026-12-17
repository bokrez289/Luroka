import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/focus/input_mode_tracker.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/lyrics.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/mpv/mpv.dart';
import 'package:luroka/providers/multi_server_provider.dart';
import 'package:luroka/screens/music/now_playing_screen.dart';
import 'package:luroka/services/music/music_playback_service.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:luroka/widgets/media_context_menu.dart';
import 'package:provider/provider.dart';

import '../../test_helpers/media_items.dart';
import '../../test_helpers/multi_server_fixtures.dart';
import '../../test_helpers/prefs.dart';
import '../../test_helpers/stub_music_playback_service.dart';

MediaItem _track({required String id, required String title, required String album, required int year}) {
  return testMediaItem(
    id: id,
    backend: MediaBackend.plex,
    kind: MediaKind.track,
    title: title,
    parentId: 'album_$id',
    parentTitle: album,
    grandparentId: 'artist_$id',
    grandparentTitle: 'Artist $id',
    year: year,
    durationMs: const Duration(minutes: 3).inMilliseconds,
    serverId: 'server_1',
  );
}

class _FakeMusicService extends StubMusicPlaybackService {
  MediaItem track;
  final MusicPlayContext context;
  final StreamController<Duration> _positionController = StreamController<Duration>.broadcast(sync: true);
  final StreamController<Duration?> _playheadJumpController = StreamController<Duration?>.broadcast(sync: true);
  final StreamController<Object> _errorsController = StreamController<Object>.broadcast(sync: true);
  final List<Duration> seeks = [];
  Duration _position = Duration.zero;

  _FakeMusicService({required this.track, required this.context});

  bool _ended = false;
  bool playing = true;
  List<MediaItem> upcoming = const [];
  Lyrics? lyrics;
  MusicAudioFormat? format;

  void setPlaying(bool value) {
    playing = value;
    notifyListeners();
  }

  void advanceTo(MediaItem next) {
    track = next;
    _position = Duration.zero;
    notifyListeners();
  }

  /// The session stopped elsewhere (stop, error, video claimed audio).
  void end() {
    _ended = true;
    notifyListeners();
  }

  void emitPosition(Duration position) {
    _position = position;
    _positionController.add(position);
  }

  /// Something outside the screen — OS media controls, a headset, the lock
  /// screen — moved the playhead.
  void emitPlayheadJump(Duration position) {
    _position = position;
    _playheadJumpController.add(position);
  }

  void emitError(Object error) => _errorsController.add(error);

  @override
  MediaItem? get currentTrack => _ended ? null : track;

  @override
  MusicPlaybackStatus get status => playing ? MusicPlaybackStatus.playing : MusicPlaybackStatus.paused;

  @override
  MusicAudioFormat? get audioFormat => format;

  @override
  Future<Lyrics?> fetchLyrics(MediaItem track) async => lyrics;

  @override
  Duration get position => _position;

  @override
  Stream<Duration> get positionStream => _positionController.stream;

  @override
  Stream<Duration?> get playheadJumpStream => _playheadJumpController.stream;

  @override
  Stream<Object> get errors => _errorsController.stream;

  @override
  Duration get duration => const Duration(minutes: 3);

  @override
  List<MediaItem> get queue => [track, ...upcoming];

  @override
  int get currentIndex => 0;

  @override
  MusicPlayContext get playContext => context;

  @override
  Future<void> seek(Duration position) async {
    seeks.add(position);
    _position = position;
  }

  @override
  void dispose() {
    _playheadJumpController.close();
    _positionController.close();
    _errorsController.close();
    super.dispose();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    LocaleSettings.setLocaleSync(AppLocale.en);
    TvDetectionService.debugSetAppleTVOverride(false);
    PlatformDetector.debugSetIsDesktopOSOverride(null);
  });

  tearDown(() {
    TvDetectionService.debugSetAppleTVOverride(null);
    PlatformDetector.debugSetIsDesktopOSOverride(null);
  });

  Future<void> pumpNowPlaying(
    WidgetTester tester,
    _FakeMusicService service, {
    required bool isTv,
    Size size = const Size(1200, 700),
    TargetPlatform? platform,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    TvDetectionService.debugSetAppleTVOverride(isTv);
    PlatformDetector.debugSetIsDesktopOSOverride(!isTv);

    addTearDown(service.dispose);
    final multiServerProvider = testMultiServer().provider;

    await tester.pumpWidget(
      InputModeTracker(
        child: TranslationProvider(
          child: MultiProvider(
            providers: [
              ChangeNotifierProvider<MultiServerProvider>.value(value: multiServerProvider),
              ChangeNotifierProvider<MusicPlaybackService>.value(value: service),
            ],
            child: MaterialApp(
              theme: monoTheme(
                MonoPalette.dark,
              ).copyWith(platform: platform ?? (isTv ? TargetPlatform.android : TargetPlatform.windows)),
              home: const NowPlayingScreen(),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  for (final isTv in [false, true]) {
    testWidgets('${isTv ? 'TV' : 'desktop'} follows the current album when an album queue crosses albums', (
      tester,
    ) async {
      final first = _track(id: 'one', title: 'First Track', album: 'First Album', year: 1973);
      final second = _track(id: 'two', title: 'Second Track', album: 'Second Album', year: 1999);
      final service = _FakeMusicService(
        track: first,
        context: const MusicPlayContext(title: 'First Album', kind: MusicPlayContextKind.album),
      );

      await pumpNowPlaying(tester, service, isTv: isTv);

      expect(find.text(t.music.playingFrom(title: 'First Album · 1973')), findsOneWidget);

      service.advanceTo(second);
      await tester.pump();

      expect(find.text(t.music.playingFrom(title: 'First Album · 1973')), findsNothing);
      expect(find.text(t.music.playingFrom(title: 'Second Album · 1999')), findsOneWidget);
    });
  }

  testWidgets('TV now playing provides clearly labeled lyrics and queue controls', (tester) async {
    final service = _FakeMusicService(
      track: _track(id: 'one', title: 'First Track', album: 'First Album', year: 1973),
      context: const MusicPlayContext(title: 'First Album', kind: MusicPlayContextKind.album),
    );
    await pumpNowPlaying(tester, service, isTv: true);
    expect(find.text(t.music.lyrics), findsOneWidget);
    expect(find.text(t.music.queue), findsOneWidget);
    expect(find.text('Artist one · First Album · 1973'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('$platform portrait keeps the same cover and transport in Lyrics and Up Next', (tester) async {
      resetSharedPreferencesForTest();
      SettingsService.resetForTesting();
      addTearDown(SettingsService.resetForTesting);
      await SettingsService.getInstance();
      final service =
          _FakeMusicService(
              track: _track(id: 'one', title: 'First Track', album: 'First Album', year: 1973),
              context: const MusicPlayContext(title: 'First Album', kind: MusicPlayContextKind.album),
            )
            ..upcoming = [_track(id: 'two', title: 'Next Track', album: 'First Album', year: 1973)]
            ..lyrics = const Lyrics(synced: true, lines: [LyricLine(text: 'First line', startMs: 0)]);
      await pumpNowPlaying(tester, service, isTv: false, size: const Size(320, 568), platform: platform);

      final cast = find.byKey(const ValueKey('now_playing_cast'));
      if (const bool.fromEnvironment('LUROKA_CAST_DEV')) {
        expect(cast, findsOneWidget);
        expect(tester.getCenter(cast).dy, tester.getCenter(find.byTooltip(t.common.close)).dy);
        expect(find.text('Chromecast'), findsNothing);
      } else {
        expect(cast, findsNothing);
      }

      final cover = find.byKey(const ValueKey('now-playing-compact-cover'));
      expect(cover, findsNothing);
      await tester.tap(find.text(t.music.lyrics));
      await tester.pumpAndSettle();
      expect(cover, findsOneWidget);
      expect(find.text('First line'), findsOneWidget);
      expect(find.byTooltip(t.common.pause), findsOneWidget);

      await tester.tap(find.widgetWithText(TextButton, t.lurokaPlayerDesign.upNext));
      await tester.pump();
      expect(cover, findsOneWidget);
      expect(find.text('Next Track'), findsOneWidget);
      expect(find.text('First line'), findsNothing);
      expect(find.byTooltip(t.music.clearQueue), findsOneWidget);

      expect(find.text(t.music.vinylView), findsNothing);
      final menu = tester.widget<MediaContextMenu>(find.byType(MediaContextMenu).first);
      menu.extraEntries.singleWhere((entry) => entry.label == t.music.vinylView).onSelected();
      await tester.pump();
      expect(find.byKey(const ValueKey('vinyl-record')), findsOneWidget);
      expect(cover, findsNothing);
      expect(
        tester.widget<MediaContextMenu>(find.byType(MediaContextMenu).first).extraEntries.map((entry) => entry.label),
        contains(t.music.classicView),
      );
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('small landscape phone keeps localized Lyrics, Up Next and transport reachable', (tester) async {
    await tester.runAsync(() => LocaleSettings.setLocale(AppLocale.de));
    final service =
        _FakeMusicService(
            track: _track(id: 'one', title: 'First Track', album: 'First Album', year: 1973),
            context: const MusicPlayContext(title: 'First Album', kind: MusicPlayContextKind.album),
          )
          ..upcoming = [_track(id: 'two', title: 'Next Track', album: 'First Album', year: 1973)]
          ..lyrics = const Lyrics(synced: true, lines: [LyricLine(text: 'First line', startMs: 0)])
          ..format = (codec: 'flac', sampleRate: 96000, bitDepth: 24, playMethod: 'DirectPlay');
    await pumpNowPlaying(tester, service, isTv: false, size: const Size(568, 320), platform: TargetPlatform.iOS);

    expect(find.text('Als Nächstes'), findsOneWidget);
    expect(find.byTooltip('Warteschlange leeren'), findsOneWidget);
    expect(find.byTooltip('Pause').hitTestable(), findsOneWidget);
    await tester.tap(find.byTooltip(t.music.lyrics));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.byKey(const ValueKey('now-playing-compact-cover')), findsOneWidget);
    expect(find.text('First line'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('mobile scrolls clipped track and album labels, and respects Reduce Motion', (tester) async {
    resetSharedPreferencesForTest();
    SettingsService.resetForTesting();
    addTearDown(SettingsService.resetForTesting);
    await SettingsService.getInstance();
    const album = 'Helice Awesome Dance Adventure and the Long Way Back Home Again';
    const title = 'A calm moment to remember before taking the long road over the mountain';
    final service = _FakeMusicService(
      track: _track(id: 'long', title: title, album: album, year: 1973),
      context: const MusicPlayContext(title: album, kind: MusicPlayContextKind.album),
    );
    await pumpNowPlaying(tester, service, isTv: false, size: const Size(320, 568), platform: TargetPlatform.android);

    final trackScroll = find.byKey(const ValueKey('music-scroll-track'));
    final albumScroll = find.byKey(const ValueKey('music-scroll-album'));
    expect(trackScroll, findsNothing);
    await tester.pump(const Duration(milliseconds: 900));
    for (final finder in [trackScroll, albumScroll]) {
      expect(tester.widget<Transform>(finder).transform.storage[12], lessThan(0));
    }

    tester.binding.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
      disableAnimations: true,
    );
    addTearDown(tester.binding.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await tester.pump();
    expect(trackScroll, findsNothing);
    expect(albumScroll, findsNothing);
    expect(find.text(title), findsOneWidget);
  });

  testWidgets('TV Vinyl persists, leaves cover visible for lyrics, and stops rotation for Reduce Motion', (
    tester,
  ) async {
    resetSharedPreferencesForTest();
    SettingsService.resetForTesting();
    addTearDown(SettingsService.resetForTesting);
    final settings = await SettingsService.getInstance();
    final service =
        _FakeMusicService(
            track: _track(id: 'one', title: 'First Track', album: 'First Album', year: 1973),
            context: const MusicPlayContext(title: 'First Album', kind: MusicPlayContextKind.album),
          )
          ..upcoming = [_track(id: 'two', title: 'Next Track', album: 'First Album', year: 1973)]
          ..format = (codec: 'flac', sampleRate: 96000, bitDepth: 24, playMethod: 'DirectPlay')
          ..lyrics = const Lyrics(
            synced: true,
            lines: [
              LyricLine(text: 'First line', startMs: 0),
              LyricLine(text: 'Second line', startMs: 1000),
              LyricLine(text: 'Third line', startMs: 2000),
            ],
          );
    await pumpNowPlaying(tester, service, isTv: true, size: const Size(960, 540));
    final record = find.byKey(const ValueKey('vinyl-record'));
    expect(record, findsNothing);
    expect(find.text('FLAC · 24-bit / 96 kHz · Direct Play'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    expect(record, findsOneWidget);
    expect(settings.read(SettingsService.musicVinylView), isTrue);
    expect(find.text('Next Track'), findsOneWidget);
    final rotation = tester.widget<RotationTransition>(record).turns;
    final turning = rotation.value;
    await tester.pump(const Duration(milliseconds: 400));
    expect(rotation.value, isNot(turning));

    await tester.tap(find.text(t.music.lyrics));
    await tester.pump();
    await tester.pump();
    service.emitPosition(const Duration(milliseconds: 1800));
    await tester.pump();
    expect(record, findsOneWidget);
    expect(find.text('Next Track'), findsNothing);
    final line = tester.widget<Text>(find.text('Second line'));
    expect(line.style?.fontWeight, FontWeight.w700);

    service.setPlaying(false);
    await tester.pump();
    final paused = rotation.value;
    await tester.pump(const Duration(milliseconds: 400));
    expect(rotation.value, paused);
    service.setPlaying(true);
    tester.binding.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
      disableAnimations: true,
    );
    addTearDown(tester.binding.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await tester.pump();
    final stationary = rotation.value;
    await tester.pump(const Duration(seconds: 1));
    expect(rotation.value, stationary);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an ended session removes a covered Now Playing without closing the screen above it', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1200, 700);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    PlatformDetector.debugSetIsDesktopOSOverride(true);

    final service = _FakeMusicService(
      track: _track(id: 'one', title: 'First Track', album: 'First Album', year: 1973),
      context: const MusicPlayContext(title: 'First Album', kind: MusicPlayContextKind.album),
    );
    addTearDown(service.dispose);
    final navigatorKey = GlobalKey<NavigatorState>();

    await tester.pumpWidget(
      InputModeTracker(
        child: TranslationProvider(
          child: MultiProvider(
            providers: [
              ChangeNotifierProvider<MultiServerProvider>.value(value: testMultiServer().provider),
              ChangeNotifierProvider<MusicPlaybackService>.value(value: service),
            ],
            child: MaterialApp(
              navigatorKey: navigatorKey,
              theme: monoTheme(MonoPalette.dark).copyWith(platform: TargetPlatform.windows),
              home: const Scaffold(body: Text('Home')),
            ),
          ),
        ),
      ),
    );

    unawaited(navigatorKey.currentState!.push(MaterialPageRoute<void>(builder: (_) => const NowPlayingScreen())));
    await tester.pump(const Duration(seconds: 1));
    unawaited(
      navigatorKey.currentState!.push(MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('Album')))),
    );
    await tester.pump(const Duration(seconds: 1));

    service.end();
    // One frame rebuilds the covered screen and schedules the close; the next
    // drops the removed route.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Album'), findsOneWidget);
    expect(find.byType(NowPlayingScreen, skipOffstage: false), findsNothing);

    navigatorKey.currentState!.pop();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('playlist playback retains its queue provenance label', (tester) async {
    final service = _FakeMusicService(
      track: _track(id: 'one', title: 'First Track', album: 'First Album', year: 1973),
      context: const MusicPlayContext(title: 'Road Trip', kind: MusicPlayContextKind.playlist),
    );

    await pumpNowPlaying(tester, service, isTv: false);

    expect(find.text(t.music.playingFrom(title: 'Road Trip')), findsOneWidget);
    expect(find.text(t.music.playingFrom(title: 'First Album · 1973')), findsNothing);
  });

  testWidgets('pending d-pad seek is discarded when the track changes', (tester) async {
    final first = _track(id: 'one', title: 'First Track', album: 'First Album', year: 1973);
    final second = _track(id: 'two', title: 'Second Track', album: 'Second Album', year: 1999);
    final service = _FakeMusicService(
      track: first,
      context: const MusicPlayContext(title: 'Queue', kind: MusicPlayContextKind.tracks),
    );

    await pumpNowPlaying(tester, service, isTv: true);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);

    service.advanceTo(second);
    await tester.pump();
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();

    expect(service.seeks, isEmpty);
  });

  testWidgets('a d-pad seek after an outside jump starts from where the jump landed', (tester) async {
    // The seek bar pins its coalesced target so a slow backend cannot make the
    // next press rebase off a stale position. OS media controls, a headset and
    // the lock screen seek straight through the service, so that pin has to be
    // retired when one of them moves the playhead (#1819).
    final track = _track(id: 'one', title: 'First Track', album: 'First Album', year: 1973);
    final service = _FakeMusicService(
      track: track,
      context: const MusicPlayContext(title: 'Queue', kind: MusicPlayContextKind.tracks),
    );

    await pumpNowPlaying(tester, service, isTv: true);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();

    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(service.seeks, hasLength(1));
    final step = service.seeks.single;
    expect(step, greaterThan(Duration.zero));

    service.emitPlayheadJump(const Duration(minutes: 2));
    await tester.pump();

    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();

    expect(
      service.seeks.last,
      const Duration(minutes: 2) + step,
      reason: 'the step must build on the outside jump, not on the superseded pin',
    );
  });

  testWidgets('seek progress resets immediately when the track changes', (tester) async {
    final first = _track(id: 'one', title: 'First Track', album: 'First Album', year: 1973);
    final second = _track(id: 'two', title: 'Second Track', album: 'Second Album', year: 1999);
    final service = _FakeMusicService(
      track: first,
      context: const MusicPlayContext(title: 'Queue', kind: MusicPlayContextKind.tracks),
    );

    await pumpNowPlaying(tester, service, isTv: false);
    service.emitPosition(const Duration(minutes: 2));
    await tester.pump();
    Slider seekSlider() => tester
        .widgetList<Slider>(find.byType(Slider))
        .singleWhere((slider) => slider.max == const Duration(minutes: 3).inMilliseconds);

    expect(seekSlider().value, 120000);

    service.advanceTo(second);
    await tester.pump();

    expect(seekSlider().value, 0);
  });

  testWidgets('a failed native core is named, not printed as an exception class', (tester) async {
    // The init sentinel deliberately carries no prose, so the default
    // `toString()` path would put "PlayerInitializationException" in front of
    // the user.
    final service = _FakeMusicService(
      track: _track(id: 'one', title: 'First Track', album: 'First Album', year: 1973),
      context: const MusicPlayContext(title: 'Queue', kind: MusicPlayContextKind.tracks),
    );

    await pumpNowPlaying(tester, service, isTv: false);
    service.emitError(const PlayerInitializationException());
    await tester.pump();

    expect(find.text(t.messages.playbackFailed), findsOneWidget);
    expect(find.textContaining('PlayerInitializationException'), findsNothing);
  });
}
