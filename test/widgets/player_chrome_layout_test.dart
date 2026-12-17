import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

import 'package:luroka/database/app_database.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/mpv/mpv.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_role.dart';
import 'package:luroka/media/media_source_info.dart';
import 'package:luroka/media/media_version.dart';
import 'package:luroka/media/play_queue.dart';
import 'package:luroka/models/transcode_quality_preset.dart';
import 'package:luroka/providers/playback_state_provider.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/services/video_volume_controller.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:luroka/watch_together/providers/watch_together_provider.dart';
import 'package:luroka/widgets/video_controls/desktop_video_controls.dart';
import 'package:luroka/widgets/overlay_sheet.dart';
import 'package:luroka/widgets/optimized_media_image.dart';
import 'package:luroka/widgets/video_controls/mobile_video_controls.dart';
import 'package:luroka/widgets/video_controls/player_chrome_controller.dart';
import 'package:luroka/widgets/video_controls/video_control_button.dart';
import 'package:luroka/widgets/video_controls/video_controls.dart';
import 'package:luroka/widgets/video_controls/widgets/content_strip.dart';
import 'package:luroka/widgets/video_controls/widgets/player_toast_indicator.dart';
import 'package:luroka/widgets/video_controls/widgets/track_chapter_controls.dart';
import 'package:luroka/widgets/video_controls/widgets/video_timeline_bar.dart';
import 'package:luroka/widgets/video_controls/models/track_controls_state.dart';
import 'package:luroka/widgets/video_controls/sheets/base_video_control_sheet.dart';
import 'package:luroka/widgets/video_controls/sheets/chapter_sheet.dart';
import 'package:luroka/widgets/video_controls/sheets/track_sheet.dart';
import 'package:luroka/widgets/video_controls/sheets/player_quick_choice.dart';
import 'package:luroka/widgets/video_controls/sheets/info_sheet.dart';
import 'package:luroka/widgets/video_controls/sheets/version_quality_sheet.dart';
import 'package:luroka/widgets/video_controls/sheets/video_settings_sheet.dart';
import 'package:luroka/widgets/video_controls/sheets/tv_player_drawer.dart';
import 'package:luroka/widgets/video_controls/painters/buffer_range_painter.dart';

import '../test_helpers/media_items.dart';
import '../test_helpers/player_streams.dart';
import '../test_helpers/prefs.dart';
import '../test_helpers/theme.dart';

void main() {
  late AppDatabase database;
  late PlaybackStateProvider playback;
  late WatchTogetherProvider together;
  late VideoVolumeController volume;
  late PlayerChromeController chrome;
  late PlayerToastController toast;
  late ValueNotifier<bool> firstFrame;
  late _Player player;

  setUp(() async {
    LocaleSettings.setLocaleSync(AppLocale.en);
    await initializeDateFormatting('en');
    resetSharedPreferencesForTest();
    SettingsService.resetForTesting();
    PlatformDetector.debugSetIsDesktopOSOverride(false);
    database = AppDatabase.forTesting(NativeDatabase.memory());
    playback = PlaybackStateProvider();
    together = WatchTogetherProvider();
    player = _Player();
    volume = VideoVolumeController(player: player, settings: await SettingsService.getInstance(), initialVolume: 100);
    chrome = PlayerChromeController(initiallyVisible: true);
    toast = PlayerToastController();
    firstFrame = ValueNotifier(true);
  });

  tearDown(() async {
    TvDetectionService.debugSetAppleTVOverride(null);
    PlatformDetector.debugSetIsDesktopOSOverride(null);
    firstFrame.dispose();
    volume.dispose();
    playback.dispose();
    together.dispose();
    await player.selectionUpdates.close();
    chrome.dispose();
    toast.dispose();
    await database.close();
  });

  Future<void> pump(
    WidgetTester tester,
    Size size, {
    required bool tv,
    double? videoAspectRatio,
    double textScale = 1,
    TargetPlatform platform = TargetPlatform.android,
    Size? displaySize,
    List<MediaChapter>? chapters,
    MediaItem? item,
    EdgeInsets viewPadding = EdgeInsets.zero,
    TranscodeQualityPreset? quality,
    bool canNavigateMediaItems = false,
    bool hasNext = false,
    Future<void> Function(Duration)? onSeekRequested,
    ValueChanged<TranscodeQualityPreset>? onQualitySelected,
    List<MediaVersion> availableVersions = const [],
    ValueChanged<int>? onVersionSelected,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.view.display.size = displaySize ?? size;
    addTearDown(tester.view.reset);
    addTearDown(tester.view.display.reset);
    TvDetectionService.debugSetAppleTVOverride(tv);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<AppDatabase>.value(value: database),
          ChangeNotifierProvider<PlaybackStateProvider>.value(value: playback),
          ChangeNotifierProvider<WatchTogetherProvider>.value(value: together),
        ],
        child: MaterialApp(
          theme: ThemeData(platform: platform, extensions: const [testMonoTokens]),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale), viewPadding: viewPadding, padding: viewPadding),
            child: child!,
          ),
          home: Scaffold(
            body: OverlaySheetHost(
              bottomInset: tv ? 0 : 16 + viewPadding.bottom,
              child: PlexVideoControls(
                videoAspectRatio: videoAspectRatio,
                player: player,
                volumeController: volume,
                metadata:
                    item ?? testMediaItem(title: 'A very long movie title to exercise the responsive playback header'),
                toastController: toast,
                chromeController: chrome,
                hasFirstFrame: firstFrame,
                canNavigateMediaItems: canNavigateMediaItems,
                onPrevious: canNavigateMediaItems ? () {} : null,
                onNext: hasNext ? () {} : null,
                onSeekRequested: onSeekRequested,
                serverSupportsTranscoding: quality != null,
                selectedQualityPreset: quality ?? TranscodeQualityPreset.original,
                availableVersions: availableVersions,
                onPlaybackSourceChanged: quality == null
                    ? null
                    : ({newMediaIndex, newPreset, newAudioStreamId, newSubtitleChoice, newSubtitleTrack}) async {
                        if (newPreset != null) onQualitySelected?.call(newPreset);
                        if (newMediaIndex != null) onVersionSelected?.call(newMediaIndex);
                        return PlaybackSourceChangeOutcome.applied;
                      },
                initialChapters: chapters,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    chrome.cancelAutoHide();
  }

  testWidgets('tap outside the chapter panel returns to playback controls', (tester) async {
    await pump(
      tester,
      const Size(844, 390),
      tv: false,
      chapters: [MediaChapter(id: 1, startTimeOffset: 0, title: 'Opening')],
    );
    await tester.tap(find.byKey(const ValueKey('mobile_chapters_toggle')));
    await tester.pumpAndSettle();
    expect(find.text('Opening'), findsOneWidget);
    await tester.tapAt(const Offset(12, 100));
    await tester.pumpAndSettle();
    expect(find.byType(VideoTimelineBar), findsOneWidget);
    chrome.cancelAutoHide();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  for (final size in [const Size(768, 1024), const Size(1024, 768)]) {
    testWidgets('tablet bottom player controls clear the safe area at $size', (tester) async {
      await pump(tester, size, tv: false, viewPadding: const EdgeInsets.only(bottom: 20));
      final tools = tester.getRect(find.byKey(const ValueKey('mobile_playback_tools_toggle')));
      expect(tools.bottom, lessThanOrEqualTo(size.height - 42));
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  for (final size in [const Size(390, 844), const Size(844, 390), const Size(768, 1024), const Size(1024, 768)]) {
    testWidgets('expanded playback options clear the bottom edge at $size', (tester) async {
      await pump(tester, size, tv: false, viewPadding: const EdgeInsets.only(bottom: 20));
      await tester.tap(find.byKey(const ValueKey('mobile_playback_tools_toggle')));
      await tester.pumpAndSettle();
      if (size.height >= 480 && size.width >= 720) {
        final panel = tester.getRect(find.byKey(const ValueKey('mobile_playback_tools_panel')));
        final timeline = tester.getRect(find.byType(VideoTimelineBar));
        expect(panel.bottom, lessThanOrEqualTo(size.height - 20));
        expect(timeline.right, lessThan(panel.left));
        expect(find.byIcon(Symbols.pause_rounded).hitTestable(), findsNothing);
        expect(find.byType(TrackSheet), findsOneWidget);
        await tester.tap(find.widgetWithText(Tab, t.videoControls.qualityColumnHeader));
        await tester.pumpAndSettle();
        expect(find.text(t.videoControls.qualityOriginal).hitTestable(), findsOneWidget);
        await tester.tap(find.widgetWithText(Tab, t.common.settings));
        await tester.pumpAndSettle();
      }
      expect(find.byType(VideoSettingsSheet), findsOneWidget);
      if (size.width < 720 || size.height < 480) {
        expect(find.text(t.videoSettings.playbackSpeed).hitTestable(), findsOneWidget);
        expect(find.byIcon(Symbols.pause_rounded).hitTestable(), findsOneWidget);
      }
      final lock = find.text(t.videoControls.lockScreen);
      await tester.ensureVisible(lock);
      await tester.pumpAndSettle();
      expect(lock.hitTestable(), findsOneWidget);
      expect(tester.getRect(find.byType(VideoSettingsSheet)).bottom, lessThanOrEqualTo(size.height - 36));
      await tester.tapAt(const Offset(20, 100));
      await tester.pumpAndSettle();
      expect(find.byType(VideoSettingsSheet), findsNothing);
      expect(find.byType(VideoTimelineBar).hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
      chrome.cancelAutoHide();
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('mobile playback tools and Browse labels use readable text sizes', (tester) async {
    await pump(
      tester,
      const Size(390, 844),
      tv: false,
      chapters: [MediaChapter(id: 1, startTimeOffset: 0, title: 'Opening')],
    );

    expect(find.text(t.videoControls.audioLabel).hitTestable(), findsOneWidget);
    expect(find.text(t.videoControls.subtitlesLabel).hitTestable(), findsOneWidget);
    expect(find.text(t.videoControls.qualityOriginal), findsOneWidget);
    final chaptersButton = find.byKey(const ValueKey('mobile_chapters_toggle'));
    expect(find.descendant(of: chaptersButton, matching: find.text(t.videoControls.chaptersButton)), findsOneWidget);

    await tester.tap(chaptersButton);
    await tester.pumpAndSettle();
    final title = find.descendant(of: find.byType(ContentStrip), matching: find.text(t.videoControls.chapters));
    expect(tester.widget<Text>(title).style?.fontSize, 15);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('the phone strip updates after selecting audio and subtitles', (tester) async {
    const english = AudioTrack(id: '1', language: 'eng');
    const french = AudioTrack(id: '2', language: 'fra');
    const spanish = SubtitleTrack(id: '1', language: 'spa');
    player.tracks = const Tracks(audio: [english, french], subtitle: [spanish]);
    player.selection = const TrackSelection(audio: english);
    await pump(tester, const Size(390, 844), tv: false);

    expect(find.text('English'), findsOneWidget);
    expect(find.text(t.common.off), findsOneWidget);
    await tester.tap(find.text(t.videoControls.audioLabel));
    await tester.pumpAndSettle();
    await tester.tap(find.text('French').hitTestable());
    await tester.pumpAndSettle();
    expect(find.byType(TrackSheet), findsNothing);
    expect(find.text('French'), findsOneWidget);
    await tester.tap(find.text(t.videoControls.subtitlesLabel));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Spanish').hitTestable());
    await tester.pumpAndSettle();
    expect(find.byType(TrackSheet), findsNothing);
    expect(find.text('Spanish'), findsOneWidget);
    expect(tester.takeException(), isNull);
    chrome.cancelAutoHide();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  for (final (size, platform, textScale) in [
    (const Size(1024, 768), TargetPlatform.iOS, 1.0),
    (const Size(768, 1024), TargetPlatform.iOS, 1.35),
    (const Size(600, 960), TargetPlatform.android, 1.0),
    (const Size(420, 850), TargetPlatform.iOS, 1.35),
  ]) {
    testWidgets('tablet track panels open the matching tab and dismiss with any outside tap at $size', (tester) async {
      const english = AudioTrack(id: '1', language: 'eng');
      const french = AudioTrack(id: '2', language: 'fra');
      const spanish = SubtitleTrack(id: '1', language: 'spa');
      player.tracks = const Tracks(audio: [english, french], subtitle: [spanish]);
      player.selection = const TrackSelection(audio: english);
      final ipad = platform == TargetPlatform.iOS;
      final drawer = ipad && size.width > size.height;
      await pump(
        tester,
        size,
        tv: false,
        textScale: textScale,
        platform: platform,
        displaySize: size.width < 600 ? const Size(1024, 1366) : null,
        viewPadding: EdgeInsets.only(top: 24, bottom: 20, right: drawer ? 24 : 0),
      );
      final panel = find.byKey(const ValueKey('mobile_playback_tools_panel'));
      Finder inside(Finder child) => find.descendant(of: panel, matching: child).hitTestable();

      await tester.tap(find.text(t.videoControls.audioLabel).hitTestable());
      await tester.pumpAndSettle();
      expect(inside(find.text('French')), findsOneWidget);
      expect(inside(find.text('Spanish')), findsNothing);
      final bounds = tester.getRect(panel);
      if (ipad) {
        final surface = tester.getRect(find.ancestor(of: panel, matching: find.byType(Material)).first);
        expect(surface.right, size.width);
        expect(surface.bottom, size.height);
        expect(bounds.top, greaterThanOrEqualTo(24));
        expect(bounds.bottom, lessThanOrEqualTo(size.height - 20));
        if (drawer) {
          expect(surface.top, 0);
          expect(surface.width, lessThan(size.width / 2));
          expect(bounds.right, lessThanOrEqualTo(size.width - 24));
        } else {
          expect(surface.left, 0);
          expect(surface.top, greaterThan(size.height * .25));
        }
      } else {
        expect(bounds.width, lessThan(size.width - 24));
        expect(bounds.top, greaterThan(24));
        expect(bounds.bottom, lessThan(size.height - 20));
        expect(bounds.height, lessThan(360), reason: 'short track lists should not fill the whole panel');
      }
      await tester.tap(inside(find.text('French')));
      await tester.pumpAndSettle();
      expect(player.selection.audio, french);
      expect(panel, findsOneWidget);

      final outside = size.width >= 720 ? tester.getCenter(find.byIcon(Symbols.pause_rounded)) : const Offset(12, 150);
      expect(bounds.contains(outside), isFalse);
      await tester.tapAt(outside);
      await tester.pumpAndSettle();
      expect(panel, findsNothing);
      expect(chrome.controlsVisible, isTrue);
      expect(find.byIcon(Symbols.pause_rounded).hitTestable(), findsOneWidget);

      await tester.tap(find.text(t.videoControls.subtitlesLabel).hitTestable());
      await tester.pumpAndSettle();
      expect(inside(find.text('Spanish')), findsOneWidget);
      expect(inside(find.text('French')), findsNothing);
      await tester.tap(inside(find.text('Spanish')));
      await tester.pumpAndSettle();
      expect(player.selection.subtitle, spanish);

      final settingsTab = find.descendant(of: panel, matching: find.widgetWithText(Tab, t.common.settings));
      await tester.ensureVisible(settingsTab);
      await tester.pumpAndSettle();
      await tester.tap(settingsTab.hitTestable());
      await tester.pumpAndSettle();
      final audioSettings = find.descendant(of: panel, matching: find.text(t.lurokaPlayer.audioSettings));
      await tester.ensureVisible(audioSettings);
      await tester.pumpAndSettle();
      await tester.tap(audioSettings.hitTestable());
      await tester.pumpAndSettle();
      final sync = find.descendant(of: panel, matching: find.text(t.videoSettings.audioSync));
      await tester.ensureVisible(sync);
      await tester.pumpAndSettle();
      expect(sync.hitTestable(), findsOneWidget);
      expect(find.byTooltip(t.common.close).hitTestable(), findsOneWidget);
      await tester.tapAt(const Offset(20, 85));
      await tester.pumpAndSettle();
      expect(find.byType(VideoSettingsSheet), findsNothing);
      expect(chrome.controlsVisible, isTrue);
      expect(tester.takeException(), isNull);
      chrome.cancelAutoHide();
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  for (final size in [const Size(1024, 768), const Size(768, 1024)]) {
    testWidgets('iPad Quality and Chapters open at the viewport edge at $size', (tester) async {
      Duration? sought;
      TranscodeQualityPreset? picked;
      playback.setPlaybackFromLocalQueue(
        LocalPlayQueue(
          items: [
            testMediaItem(id: 'one'),
            testMediaItem(id: 'two', title: 'Up next'),
          ],
          currentIndex: 0,
        ),
      );
      await pump(
        tester,
        size,
        tv: false,
        platform: TargetPlatform.iOS,
        chapters: [
          MediaChapter(id: 1, startTimeOffset: 0, title: 'Opening'),
          MediaChapter(id: 2, startTimeOffset: 420000, title: 'Later'),
        ],
        quality: TranscodeQualityPreset.p720_4mbps,
        canNavigateMediaItems: true,
        onQualitySelected: (preset) => picked = preset,
        onSeekRequested: (position) async => sought = position,
      );
      void expectEdge(Finder content) {
        final surface = tester.getRect(find.ancestor(of: content, matching: find.byType(Material)).first);
        expect(surface.right, size.width);
        expect(surface.bottom, size.height);
        expect(size.width > size.height ? surface.top : surface.left, 0);
      }

      await tester.tap(find.byKey(const ValueKey('mobile_chapters_toggle')));
      await tester.pumpAndSettle();
      expectEdge(find.byType(ChapterSheet));
      await tester.tap(find.byTooltip(t.videoControls.queue).hitTestable());
      await tester.pumpAndSettle();
      expect(find.text('Up next').hitTestable(), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byType(ChapterSheet), findsOneWidget);
      await tester.tap(find.text('Later').hitTestable());
      await tester.pumpAndSettle();
      expect(sought, const Duration(minutes: 7));
      expect(find.byType(ChapterSheet), findsNothing);
      expect(chrome.controlsVisible, isTrue);

      await tester.tap(find.text(t.videoControls.qualityColumnHeader).hitTestable());
      await tester.pumpAndSettle();
      final qualityPanel = find.byKey(const ValueKey('mobile_playback_tools_panel'));
      expectEdge(qualityPanel);
      if (find.text(t.videoControls.qualityOriginal).hitTestable().evaluate().isEmpty) {
        await tester.drag(find.descendant(of: qualityPanel, matching: find.byType(ListView)), const Offset(0, 400));
        await tester.pumpAndSettle();
      }
      await tester.tap(find.text(t.videoControls.qualityOriginal).hitTestable());
      await tester.pumpAndSettle();
      expect(picked, TranscodeQualityPreset.original);
      chrome.cancelAutoHide();
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  for (final (size, scale) in [(const Size(390, 844), 1.0), (const Size(568, 320), 1.4), (const Size(844, 390), 1.0)]) {
    testWidgets('phone quality options keep transport and timeline usable at $size', (tester) async {
      TranscodeQualityPreset? picked;
      final landscape = size.width > size.height;
      await pump(
        tester,
        size,
        tv: false,
        textScale: scale,
        viewPadding: landscape ? const EdgeInsets.only(right: 24) : EdgeInsets.zero,
        item: landscape ? testMediaItem(title: 'An episode', kind: MediaKind.episode) : null,
        canNavigateMediaItems: landscape,
        quality: TranscodeQualityPreset.p720_4mbps,
        onQualitySelected: (preset) => picked = preset,
      );
      final quality = find.text(t.videoControls.qualityColumnHeader).hitTestable();
      await tester.tap(quality);
      await tester.pumpAndSettle();
      final tray = find.byType(VersionQualityPicker);
      final choices = tester.widgetList<PlayerQuickChoice>(find.byType(PlayerQuickChoice));
      if (!landscape) {
        expect(choices.any((choice) => choice.selected && choice.detail == '4 Mbps'), isTrue);
      } else {
        expect(choices, isEmpty, reason: 'landscape opens the full list beside the transport');
      }
      expect(find.byIcon(Symbols.pause_rounded).hitTestable(), findsOneWidget);
      final frame = find.byType(BaseVideoControlSheet).hitTestable();
      final panel = tester.getRect(frame);
      final timeline = tester.getRect(find.byType(VideoTimelineBar));
      if (landscape) {
        expect(panel.left, greaterThan(timeline.right));
        expect(panel.left, greaterThan(tester.getRect(find.byIcon(Symbols.forward_rounded)).right));
        expect(find.byIcon(Symbols.skip_previous_rounded).hitTestable(), findsOneWidget);
        expect(
          panel.left,
          greaterThanOrEqualTo(tester.getRect(find.byKey(const ValueKey('luroka_player_header'))).right),
        );
        expect(panel.right, lessThanOrEqualTo(size.width - 24));
        expect(panel.height, greaterThan(140));
        expect(find.byType(RawScrollbar), findsWidgets);
      } else {
        expect(tester.getRect(tray).bottom, lessThan(timeline.top));
      }

      await tester.tap(find.text(t.videoControls.subtitlesLabel).hitTestable());
      await tester.pumpAndSettle();
      expect(find.byType(VersionQualityPicker), findsNothing);
      if (landscape) {
        expect(tester.getRect(frame), panel);
        expect(find.text(t.screens.subtitleStyling), findsOneWidget);
      } else {
        expect(find.text(t.videoControls.subtitleOptions).hitTestable(), findsOneWidget);
        await tester.tap(find.text(t.videoControls.subtitleOptions).hitTestable());
        await tester.pumpAndSettle();
        expect(find.text(t.common.off).hitTestable(), findsAtLeastNWidgets(1));
        await tester.tap(find.byTooltip(t.common.back).hitTestable().last);
        await tester.pumpAndSettle();
        expect(find.text(t.videoControls.subtitleOptions).hitTestable(), findsOneWidget);
      }

      await tester.tapAt(Offset(size.width * .25, 8));
      await tester.pumpAndSettle();
      expect(frame, findsNothing);
      await tester.tap(quality);
      await tester.pumpAndSettle();
      if (!landscape) {
        await tester.tap(find.byKey(const ValueKey('phone_player_all_choices')));
        await tester.pumpAndSettle();
      }
      final fullList = find.byType(ListView).hitTestable();
      await tester.drag(fullList, const Offset(0, 400));
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.videoControls.qualityOriginal).hitTestable());
      await tester.pumpAndSettle();
      expect(picked, TranscodeQualityPreset.original);
      expect(tray, findsNothing);
      expect(tester.takeException(), isNull);
      chrome.cancelAutoHide();
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  for (final size in [const Size(390, 844), const Size(844, 390)]) {
    testWidgets('phone quality options keep file version selection available at $size', (tester) async {
      int? selectedVersion;
      await pump(
        tester,
        size,
        tv: false,
        quality: TranscodeQualityPreset.original,
        availableVersions: const [
          MediaVersion(id: 'original', name: 'Theatrical', height: 1080),
          MediaVersion(id: 'alternate', name: 'Extended', height: 720),
        ],
        onVersionSelected: (index) => selectedVersion = index,
      );
      await tester.tap(find.text(t.videoControls.qualityColumnHeader).hitTestable());
      await tester.pumpAndSettle();
      if (size.height > size.width) {
        await tester.tap(find.byKey(const ValueKey('phone_player_all_choices')));
        await tester.pumpAndSettle();
      }
      final versions = find.text(t.mobileUi.fileVersions);
      await tester.scrollUntilVisible(versions, 80);
      await tester.pumpAndSettle();
      await tester.tap(versions.hitTestable());
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('Extended').hitTestable());
      await tester.pumpAndSettle();
      expect(selectedVersion, 1);
      expect(find.text(t.mobileUi.fileVersions), findsNothing);
      expect(tester.takeException(), isNull);
      chrome.cancelAutoHide();
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  for (final size in [const Size(960, 540), const Size(1280, 720), const Size(1920, 1080), const Size(3840, 2160)]) {
    testWidgets('TV ${size.width.toInt()} keeps timeline, transport, and options in bounds', (tester) async {
      await pump(tester, size, tv: true);
      expect(tester.takeException(), isNull);
      final timeline = tester.getRect(find.byType(VideoTimelineBar));
      final transport = tester.getRect(find.widgetWithIcon(VideoControlButton, Symbols.pause_rounded));
      final options = tester.getRect(find.byType(TrackChapterControls));
      expect(timeline.bottom, lessThanOrEqualTo(transport.top));
      expect(options.top, greaterThanOrEqualTo(transport.bottom));
      expect(options.center.dx, closeTo(size.width / 2, 1));
      expect(transport.center.dx, closeTo(size.width / 2, 1));
      expect(options.bottom, lessThan(size.height));
      expect(options.left, greaterThanOrEqualTo(32));
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('remote moves from playback to options and back to the seek timeline', (tester) async {
    await pump(tester, const Size(960, 540), tv: true);
    tester.state<DesktopVideoControlsState>(find.byType(DesktopVideoControls)).requestPlayPauseFocus();
    await tester.pump();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'PlayPause');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'TrackControl0');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'TrackControl1');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'PlayPause');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'Timeline');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'PlayPause');
    chrome.cancelAutoHide();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('TV short seek shows the target chapter and respects the safe margin', (tester) async {
    await SettingsService.instance.write(SettingsService.tvScreenMargin, 8);
    Duration? sought;
    await pump(
      tester,
      const Size(960, 540),
      tv: true,
      textScale: 1.4,
      onSeekRequested: (target) async => sought = target,
      item: testMediaItem(
        kind: MediaKind.episode,
        title: 'The Crossing',
        parentIndex: 2,
        index: 8,
        grandparentTitle: 'Series',
      ),
      chapters: [
        MediaChapter(id: 1, startTimeOffset: 0, title: 'Opening'),
        MediaChapter(id: 2, startTimeOffset: 301000, title: 'Arrival'),
      ],
    );
    expect(find.textContaining('The Crossing'), findsOneWidget);
    expect(tester.getBottomLeft(find.byType(TrackChapterControls)).dy, lessThan(540 * .92));
    tester.state<DesktopVideoControlsState>(find.byType(DesktopVideoControls)).requestPlayPauseFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(find.textContaining('Arrival'), findsOneWidget);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump(const Duration(seconds: 1));
    expect(sought, const Duration(minutes: 5, seconds: 10));
    expect(find.byKey(const ValueKey('tv_seek_preview')), findsNothing);
    expect(tester.takeException(), isNull);
    chrome.cancelAutoHide();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('TV episode transport keeps its position when Next is unavailable', (tester) async {
    const size = Size(1280, 720);
    final item = testMediaItem(title: 'Episode', kind: MediaKind.episode);
    final play = find.widgetWithIcon(VideoControlButton, Symbols.pause_rounded);
    final previous = find.widgetWithIcon(VideoControlButton, Symbols.skip_previous_rounded);
    final next = find.widgetWithIcon(VideoControlButton, Symbols.skip_next_rounded);
    await pump(tester, size, tv: true, item: item, canNavigateMediaItems: true, hasNext: true);
    final playCenter = tester.getCenter(play);
    final previousCenter = tester.getCenter(previous);
    expect(tester.getCenter(next).dx, greaterThan(playCenter.dx));
    await pump(tester, size, tv: true, item: item, canNavigateMediaItems: true);
    expect(next, findsNothing);
    expect(tester.getCenter(play), playCenter);
    expect(tester.getCenter(previous), previousCenter);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('TV Info replaces the dock with a full-screen view and restores it on Back', (tester) async {
    const size = Size(960, 540);
    await pump(
      tester,
      size,
      tv: true,
      textScale: 1.25,
      item: testMediaItem(
        kind: MediaKind.episode,
        title: 'Episode #2.6',
        grandparentTitle: 'Stick',
        parentIndex: 2,
        index: 6,
        durationMs: 2400000,
        summary: 'After some turbulence, Santi starts to spiral. Pryce works on his mental game.',
        roles: const [
          MediaRole(tag: 'Owen Wilson', role: 'Pryce'),
          MediaRole(tag: 'Peter Dager', role: 'Santi'),
        ],
      ),
    );
    await tester.tap(find.text(t.videoControls.infoButton));
    await tester.pumpAndSettle();
    final cinematic = find.byKey(const ValueKey('tv_player_cinematic_info'));
    expect(tester.getSize(cinematic), size);
    expect(find.byType(MediaInfoSheet), findsOneWidget);
    expect(find.byKey(const ValueKey('tv_player_playback_dock')).hitTestable(), findsNothing);
    expect(find.text(t.videoControls.pauseButton).hitTestable(), findsOneWidget);
    expect(find.text('Stick'), findsOneWidget);
    expect(find.text('Episode #2.6'), findsNothing);
    expect(find.text('Owen Wilson').hitTestable(), findsOneWidget);
    final portraits = find.descendant(of: cinematic, matching: find.byType(OptimizedMediaImage));
    expect(portraits, findsNWidgets(2));
    for (final portrait in tester.widgetList<OptimizedMediaImage>(portraits)) {
      expect(portrait.fit, BoxFit.cover);
      expect(portrait.alignment, const Alignment(0, -.30));
      expect(portrait.width, 38);
    }
    expect(tester.takeException(), isNull);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(cinematic, findsNothing);
    expect(find.text(t.videoControls.infoButton).hitTestable(), findsOneWidget);
    chrome.cancelAutoHide();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  for (final size in [const Size(960, 540), const Size(1280, 720), const Size(1920, 1080)]) {
    testWidgets('TV Info at $size scrolls only the expanded synopsis and keeps remote focus', (tester) async {
      await pump(
        tester,
        size,
        tv: true,
        textScale: size.width == 960 ? 1.5 : 1,
        item: testMediaItem(
          kind: MediaKind.episode,
          grandparentTitle: 'Boston Blue',
          title: 'Crisis',
          parentIndex: 2,
          index: 7,
          year: 2026,
          durationMs: 2596000,
          summary: 'The Reagans and Silvers launch a desperate search to bring her home. ' * 35,
          roles: const [MediaRole(tag: 'Actor', role: 'Detective')],
        ),
      );
      await tester.tap(find.text(t.videoControls.infoButton));
      await tester.pumpAndSettle();
      final sheet = find.byType(MediaInfoSheet);
      final summary = find.byKey(const ValueKey('player_info_synopsis'));
      final title = find.byKey(const ValueKey('player_info_title'));
      final action = find.descendant(of: sheet, matching: find.text(t.videoControls.pauseButton));
      final rail = find.descendant(of: sheet, matching: find.byType(LinearProgressIndicator));
      final buttonY = tester.getCenter(action).dy;
      final railY = tester.getCenter(rail).dy;
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'player_info_body');
      expect(tester.getBottomLeft(find.text(t.common.back)).dy, lessThan(tester.getTopLeft(title).dy));
      expect(tester.widget<Text>(summary).maxLines, 3);
      expect(tester.getBottomLeft(summary).dy, lessThan(tester.getTopLeft(action).dy));
      expect(buttonY, lessThan(railY));

      Future<void> press(LogicalKeyboardKey key) async {
        await tester.sendKeyEvent(key);
        await tester.pumpAndSettle();
      }

      await press(LogicalKeyboardKey.arrowRight);
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'player_info_read');
      await press(LogicalKeyboardKey.select);
      expect(find.text(t.mobileUi.readLess), findsOneWidget);
      expect(tester.widget<Text>(summary).maxLines, isNull);
      final header = tester.getTopLeft(title);
      final start = tester.getTopLeft(summary);
      await press(LogicalKeyboardKey.arrowDown);
      expect(tester.getTopLeft(summary).dy, lessThan(start.dy));
      expect(tester.getTopLeft(title), header);
      expect(tester.getCenter(action).dy, closeTo(buttonY, 1));
      expect(tester.getCenter(rail).dy, railY);
      await press(LogicalKeyboardKey.escape);
      expect(find.text(t.mobileUi.readMore), findsOneWidget);
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'player_info_read');
      await press(LogicalKeyboardKey.arrowDown);
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'player_info_cast');
      await press(LogicalKeyboardKey.arrowUp);
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'player_info_body');
      await press(LogicalKeyboardKey.escape);
      expect(sheet, findsNothing);
      chrome.cancelAutoHide();
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('TV Info hides unwatched episode details and artwork when spoilers are disabled', (tester) async {
    await SettingsService.instance.write(SettingsService.hideSpoilers, true);
    await pump(
      tester,
      const Size(960, 540),
      tv: true,
      item: testMediaItem(
        kind: MediaKind.episode,
        grandparentTitle: 'Boston Blue',
        title: 'Crisis',
        parentIndex: 2,
        index: 7,
        summary: 'Secret ending. ' * 60,
        artPath: '/episode.jpg',
        clearLogoPath: '/episode-logo.png',
      ),
    );
    expect(find.textContaining('Crisis'), findsNothing);
    await tester.tap(find.text(t.videoControls.infoButton));
    await tester.pumpAndSettle();
    Finder inSheet(Finder finder) => find.descendant(of: find.byType(MediaInfoSheet), matching: finder);
    expect(inSheet(find.text('Boston Blue')), findsOneWidget);
    expect(inSheet(find.text(t.dashboard.spoilerHidden)), findsOneWidget);
    expect(inSheet(find.textContaining('Crisis')), findsNothing);
    expect(inSheet(find.textContaining('Secret ending')), findsNothing);
    expect(inSheet(find.text(t.mobileUi.readMore)), findsNothing);
    expect(inSheet(find.byType(OptimizedMediaImage)), findsNothing);
    chrome.cancelAutoHide();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('TV drawers focus the selected row and keep subtitle and More settings in the same frame', (
    tester,
  ) async {
    const english = AudioTrack(id: '1', language: 'eng');
    const french = AudioTrack(id: '2', language: 'fra');
    const spanish = SubtitleTrack(id: '1', language: 'spa');
    player.tracks = const Tracks(audio: [english, french], subtitle: [spanish]);
    player.selection = const TrackSelection(audio: french, subtitle: spanish);
    await pump(tester, const Size(960, 540), tv: true, quality: TranscodeQualityPreset.p720_4mbps);
    final transport = find.widgetWithIcon(VideoControlButton, Symbols.pause_rounded);
    final playCenter = tester.getCenter(transport);
    final fullTimeline = tester.getRect(find.byType(VideoTimelineBar));

    await tester.tap(find.text('4 Mbps'));
    await tester.pumpAndSettle();
    final drawer = find.byType(TvPlayerDrawer);
    final panel = tester.getRect(drawer);
    expect(panel.right, 960);
    expect(panel.height, 540);
    expect(tester.getRect(find.byType(VideoTimelineBar)).right, lessThan(panel.left));
    expect(tester.getCenter(transport), playCenter);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'PlayerSelectedOption');
    expect(find.descendant(of: drawer, matching: find.text(t.videoControls.qualityOriginal)), findsOneWidget);
    expect(find.descendant(of: drawer, matching: find.text('4 Mbps')), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'TrackControl1');

    await tester.tap(find.text(t.lurokaWorkspace.audioSubtitles));
    await tester.pumpAndSettle();
    expect(find.text('French'), findsOneWidget);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'PlayerSelectedOption');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.text(t.videoControls.subtitleOptions), findsOneWidget);
    expect(find.text(t.videoSettings.subtitleSync), findsNothing);
    await tester.tap(find.text(t.videoControls.subtitleOptions));
    await tester.pumpAndSettle();
    expect(find.text(t.videoSettings.subtitleSync), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text(t.videoSettings.subtitleSync), findsNothing);
    expect(find.text(t.common.off), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'TrackControl0');

    await tester.tap(find.text(t.titlePage.more));
    await tester.pumpAndSettle();
    expect(tester.getRect(drawer), panel);
    expect(tester.getCenter(transport), playCenter);
    expect(tester.getRect(find.byType(VideoTimelineBar)).right, lessThan(panel.left));
    final overlay = find.text(t.videoSettings.performanceOverlay);
    await tester.ensureVisible(overlay);
    await tester.tap(overlay);
    await tester.pumpAndSettle();
    expect(SettingsService.instance.read(SettingsService.showPerformanceOverlay), isTrue);
    await tester.tap(overlay);
    await tester.pumpAndSettle();
    expect(SettingsService.instance.read(SettingsService.showPerformanceOverlay), isFalse);
    await tester.ensureVisible(find.text(t.videoSettings.playbackSpeed));
    await tester.tap(find.text(t.videoSettings.playbackSpeed));
    await tester.pumpAndSettle();
    expect(tester.getRect(drawer), panel);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text(t.videoSettings.sleepTimer), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(tester.getRect(find.byType(VideoTimelineBar)), fullTimeline);
    expect(tester.getCenter(transport), playCenter);
    expect(tester.takeException(), isNull);
    chrome.cancelAutoHide();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('TV episode shelf opens on the current episode and can filter available seasons', (tester) async {
    final items = [
      for (var index = 0; index < 18; index++)
        testMediaItem(
          id: '$index',
          title: 'Episode title $index',
          kind: MediaKind.episode,
          parentIndex: index < 9 ? 1 : 2,
        ),
    ];
    playback.setPlaybackFromLocalQueue(LocalPlayQueue(items: items, currentIndex: 14));
    await pump(tester, const Size(960, 540), tv: true, item: items[14], canNavigateMediaItems: true);
    expect(tester.getCenter(find.widgetWithIcon(VideoControlButton, Symbols.pause_rounded)).dx, closeTo(480, 1));
    await tester.tap(find.text(t.libraries.groupings.episodes));
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'QueueFocus14');
    expect(find.text('Episode title 14').hitTestable(), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'QueueFocus15');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'ShelfSeason');
    await tester.tap(find.text(t.seerr.allSeasons));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.common.seasonNumber(number: 1)).hitTestable());
    await tester.pumpAndSettle();
    expect(find.text('Episode title 0').hitTestable(), findsOneWidget);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'QueueFocus0');
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'TrackControl1');
    expect(tester.takeException(), isNull);
    chrome.cancelAutoHide();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  for (final scale in [1.0, 2.0]) {
    testWidgets('2:1 TV video keeps the exit notice and captions near the picture edge at ${1080 * scale}p', (
      tester,
    ) async {
      player.subtitlePosition = '100';
      await pump(tester, Size(1920 * scale, 1080 * scale), tv: true, videoAspectRatio: 2);
      chrome.hide();
      await tester.pumpAndSettle();
      toast.show(Icons.arrow_back, t.releaseUpdates.pressBackAgain);
      await tester.pumpAndSettle();
      final notice = find
          .ancestor(of: find.text(t.releaseUpdates.pressBackAgain), matching: find.byType(DecoratedBox))
          .first;
      expect(tester.getTopLeft(notice).dy / scale - 60, inInclusiveRange(15, 20));
      expect(double.parse(player.subtitlePosition), 98);
      toast.hide();
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('TV ExoPlayer keeps a video-relative gap unless screen anchoring is selected', (tester) async {
    player.playerType = 'exoplayer';
    await pump(tester, const Size(1280, 720), tv: true, videoAspectRatio: 2.4);
    chrome.hide();
    await tester.pumpAndSettle();
    expect(player.chromeLimit, '98');
    await SettingsService.instance.write(SettingsService.subtitleAnchorToScreen, true);
    await tester.pumpAndSettle();
    expect(player.chromeLimit, '');
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('TV subtitle placement is restored when the dock fades away', (tester) async {
    await pump(tester, const Size(960, 540), tv: true);
    expect(double.parse(player.subtitlePosition), lessThan(90));
    chrome.hide();
    await tester.pumpAndSettle();
    expect(player.subtitlePosition, '94');
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('TV Chapters opens on the current chapter and selects another with the remote', (tester) async {
    Duration? sought;
    await pump(
      tester,
      const Size(960, 540),
      tv: true,
      chapters: [
        MediaChapter(id: 1, startTimeOffset: 0, title: 'Opening'),
        MediaChapter(id: 2, startTimeOffset: 180000, title: 'Middle'),
        MediaChapter(id: 3, startTimeOffset: 420000, title: 'Later'),
      ],
      onSeekRequested: (position) async {
        sought = position;
      },
    );
    await tester.tap(find.text(t.videoControls.chaptersButton));
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'ChapterFocus1');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'ChapterFocus2');
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(sought, const Duration(minutes: 7));
    expect(find.byType(ContentStrip), findsNothing);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'TrackControl1');
    chrome.cancelAutoHide();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  for (final size in [const Size(320, 568), const Size(568, 320), const Size(844, 390)]) {
    testWidgets('phone ${size.width.toInt()}x${size.height.toInt()} gives the title and options their own space', (
      tester,
    ) async {
      await pump(tester, size, tv: false);
      expect(find.byType(MobileVideoControls), findsOneWidget);
      final header = tester.getRect(find.byKey(const ValueKey('luroka_player_header')));
      final timeline = tester.getRect(find.byType(VideoTimelineBar));
      expect(find.byType(TrackChapterControls), findsNothing, reason: 'tools start collapsed');
      expect(tester.getRect(find.byIcon(Symbols.pause_rounded)).center.dx, closeTo(size.width / 2, 1));
      expect(tester.getRect(find.byIcon(Symbols.pause_rounded)).center.dy, closeTo(size.height / 2, 1));
      expect(header.height, lessThanOrEqualTo(48));
      expect(timeline.height, lessThan(80));
      expect(
        tester.getRect(find.byKey(const ValueKey('mobile_elapsed_time'))).left,
        lessThan(tester.getRect(find.byKey(const ValueKey('mobile_remaining_time'))).left),
      );
      expect(tester.widget<VideoTimelineBar>(find.byType(VideoTimelineBar)).showFinishTime, isFalse);
      final track = tester
          .widgetList<CustomPaint>(find.byType(CustomPaint))
          .map((paint) => paint.painter)
          .whereType<BufferRangePainter>()
          .single;
      expect(track.trackHeight, 3);
      expect(track.continuous, isTrue);
      expect(tester.getRect(find.byKey(const ValueKey('mobile_remaining_time'))).right, closeTo(timeline.right, 1));
      await tester.tap(find.text(t.videoControls.audioLabel));
      await tester.pumpAndSettle();
      expect(chrome.isHeld(PlayerChromeHold.mobileTools), isTrue);
      await tester.pump(const Duration(seconds: 5));
      expect(chrome.controlsVisible, isTrue, reason: 'tools remain visible while choosing a track');
      expect(header.bottom, lessThan(timeline.top));
      expect(find.byType(VideoTimelineBar), findsOneWidget);
      expect(tester.widget<TrackSheet>(find.byType(TrackSheet)).mode, TrackSheetMode.audio);
      await tester.tap(find.byTooltip(t.common.close));
      await tester.pumpAndSettle();
      expect(find.byType(TrackSheet), findsNothing);
      expect(chrome.isHeld(PlayerChromeHold.mobileTools), isFalse);
      await tester.tap(find.text(t.videoControls.subtitlesLabel));
      await tester.pumpAndSettle();
      expect(tester.widget<TrackSheet>(find.byType(TrackSheet)).mode, TrackSheetMode.subtitles);
      chrome.cancelAutoHide();
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  for (final (size, hasNext) in [(const Size(640, 360), false), (const Size(320, 568), true)]) {
    testWidgets('mobile episode transport keeps Play centered at $size with next=$hasNext', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.view.display.size = size;
      addTearDown(tester.view.reset);
      addTearDown(tester.view.display.reset);
      TvDetectionService.debugSetAppleTVOverride(false);
      Duration? sought;
      var toggled = false;
      var previous = false;
      var next = false;
      var pip = false;
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(platform: TargetPlatform.android, extensions: const [testMonoTokens]),
          home: Scaffold(
            body: OverlaySheetHost(
              child: MobileVideoControls(
                player: player,
                metadata: testMediaItem(title: 'An episode', kind: MediaKind.episode),
                playbackMethodLabel: t.fileInfo.transcoding,
                chapters: const [],
                chaptersLoaded: true,
                seekTimeSmall: 10,
                hasFirstFrame: firstFrame,
                trackControlsState: const TrackControlsState(),
                onSeek: (_) {},
                onSeekEnd: (position) => sought = position,
                onPlayPause: () => toggled = true,
                onPrevious: () => previous = true,
                onNext: hasNext ? () => next = true : null,
                onPictureInPicture: () => pip = true,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('mobile_player_pip')));
      expect(find.textContaining(t.fileInfo.transcoding), findsOneWidget);
      expect(pip, isTrue);
      expect(find.byIcon(Icons.arrow_back_rounded), findsOneWidget);
      expect(
        tester.getRect(find.byIcon(Symbols.pause_rounded)).center.dx,
        closeTo(size.width / 2, 1),
        reason: 'a previous-only action cannot offset the primary transport',
      );
      final previousButton = find.byIcon(Symbols.skip_previous_rounded);
      final nextButton = find.byIcon(Symbols.skip_next_rounded);
      expect(tester.getCenter(previousButton).dx, lessThan(tester.getCenter(find.byIcon(Symbols.replay_rounded)).dx));
      await tester.tap(previousButton);
      expect(previous, isTrue);
      if (hasNext) {
        expect(tester.getCenter(nextButton).dx, greaterThan(tester.getCenter(find.byIcon(Symbols.forward_rounded)).dx));
        await tester.tap(nextButton);
        expect(next, isTrue);
      } else {
        expect(nextButton, findsNothing);
      }
      await tester.tap(find.byIcon(Symbols.replay_rounded));
      await tester.pumpAndSettle();
      expect(sought, const Duration(minutes: 4, seconds: 50));
      await tester.tap(find.byIcon(Symbols.forward_rounded));
      await tester.pumpAndSettle();
      expect(sought, const Duration(minutes: 5, seconds: 10));
      await tester.tap(find.byIcon(Symbols.pause_rounded));
      expect(toggled, isTrue);
      expect(find.text(t.videoControls.audioLabel), findsOneWidget);
      expect(find.byKey(const ValueKey('mobile_player_pip')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('mobile_playback_tools_toggle')));
      await tester.pumpAndSettle();
      expect(find.byType(VideoSettingsSheet), findsOneWidget);
      expect(find.text(t.videoControls.previousButton), findsNothing);
      await tester.tap(find.byTooltip(t.common.close));
      await tester.pumpAndSettle();
      expect(find.byType(VideoSettingsSheet), findsNothing);
      expect(find.byIcon(Symbols.pause_rounded), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('mobile options put streaming quality directly beside tracks when transcoding is supported', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(844, 390);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    TvDetectionService.debugSetAppleTVOverride(false);
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(platform: TargetPlatform.android, extensions: const [testMonoTokens]),
        home: Scaffold(
          body: TrackChapterControls(
            player: player,
            chapters: const [],
            chaptersLoaded: true,
            showLabels: true,
            trackControlsState: TrackControlsState(
              canControl: true,
              serverSupportsTranscoding: true,
              onSwitchQualityPreset: (_) {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(t.videoControls.tracksButton), findsOneWidget);
    expect(find.text(t.mobileUi.streamingQuality), findsOneWidget);
    expect(find.text(t.videoControls.settingsButton), findsOneWidget);
    expect(versionQualityPickerTitle(showVersions: false, showQuality: true), t.mobileUi.streamingQuality);
    expect(versionQualityPickerTitle(showVersions: true, showQuality: false), t.mobileUi.fileVersions);
    expect(versionQualityPickerTitle(showVersions: true, showQuality: true), t.mobileUi.qualityAndVersions);
    expect(tester.takeException(), isNull);
  });

  testWidgets('mobile Back collapses playback tools before exiting the video', (tester) async {
    await pump(tester, const Size(844, 390), tv: false);
    var exited = false;
    final coordinator = PlayerNavigationCoordinator(
      chromeController: chrome,
      isPromptOpen: () => false,
      dismissPrompt: () {},
      isChromePresented: () => true,
      exitFullscreenIfActive: () async => false,
      exitPlayerBeforeChrome: () => true,
      exitPlayer: () => exited = true,
      navigateHome: () {},
    );
    await tester.tap(find.byKey(const ValueKey('mobile_playback_tools_toggle')));
    await tester.pumpAndSettle();
    expect(find.byType(VideoSettingsSheet), findsOneWidget);
    await tester.tap(find.byTooltip(t.common.close));
    await tester.pumpAndSettle();
    expect(find.byType(VideoSettingsSheet), findsNothing);
    await tester.tap(find.byKey(const ValueKey('mobile_playback_tools_toggle')));
    await tester.pumpAndSettle();
    coordinator.handle(PlayerNavigationKey.back);
    await tester.pumpAndSettle();
    expect(find.byType(VideoSettingsSheet), findsNothing);
    expect(exited, isFalse);
    expect(chrome.isHeld(PlayerChromeHold.mobileTools), isFalse);
    coordinator.handle(PlayerNavigationKey.back);
    expect(exited, isTrue);
    chrome.cancelAutoHide();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('compact landscape More keeps the same frame through Audio settings and Back', (tester) async {
    await pump(tester, const Size(568, 320), tv: false, textScale: 1.5);
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const ValueKey('mobile_playback_tools_toggle')));
    await tester.pumpAndSettle();
    expect(find.byType(VideoSettingsSheet), findsOneWidget);
    final frame = find.byType(BaseVideoControlSheet).hitTestable();
    final panel = tester.getRect(frame);
    final audioSettings = find.text(t.lurokaPlayer.audioSettings);
    await tester.ensureVisible(audioSettings);
    await tester.pumpAndSettle();
    await tester.tap(audioSettings.hitTestable());
    await tester.pumpAndSettle();
    expect(tester.getRect(frame), panel);
    final sync = find.text(t.videoSettings.audioSync);
    await tester.ensureVisible(sync);
    await tester.pumpAndSettle();
    expect(sync.hitTestable(), findsOneWidget);
    await tester.tap(find.byTooltip(t.common.back).hitTestable().last);
    await tester.pumpAndSettle();
    expect(tester.getRect(frame), panel);
    expect(audioSettings.hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.byTooltip(t.common.close));
    await tester.pumpAndSettle();
    expect(find.byType(VideoSettingsSheet), findsNothing);
    expect(chrome.isHeld(PlayerChromeHold.mobileTools), isFalse);
    chrome.cancelAutoHide();
    await tester.pumpWidget(const SizedBox.shrink());
  });
}

class _Player implements Player {
  String? chromeLimit;
  String subtitlePosition = '94';
  @override
  Future<String?> getProperty(String name) async => name == 'sub-pos' ? subtitlePosition : null;
  @override
  Future<void> setProperty(String name, String value) async {
    if (name == 'sub-pos') subtitlePosition = value;
    if (name == 'luroka-subtitle-chrome-limit') chromeLimit = value;
  }

  Tracks tracks = const Tracks();
  TrackSelection selection = const TrackSelection();
  final selectionUpdates = StreamController<TrackSelection>.broadcast();

  @override
  Future<void> selectAudioTrack(AudioTrack track) async {
    selection = selection.copyWith(audio: track);
    selectionUpdates.add(selection);
  }

  @override
  Future<void> selectSubtitleTrack(SubtitleTrack track) async {
    selection = selection.copyWith(subtitle: track);
    selectionUpdates.add(selection);
  }

  @override
  bool get supportsSecondarySubtitles => false;
  @override
  Future<bool> isHdrOutputSupported() async => false;
  @override
  String playerType = 'mpv';
  @override
  PlayerState get state => PlayerState(
    playing: true,
    position: const Duration(minutes: 5),
    duration: const Duration(minutes: 45),
    seekable: true,
    tracks: tracks,
    track: selection,
  );
  @override
  late final PlayerStreams streams = emptyPlayerStreams(track: selectionUpdates.stream);
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
