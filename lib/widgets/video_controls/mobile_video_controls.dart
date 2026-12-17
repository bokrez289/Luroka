import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../media/media_item.dart';
import '../../media/media_item_types.dart';
import '../../mpv/mpv.dart';
import '../../models/livetv_capture_buffer.dart';
import '../../media/media_source_info.dart';
import '../../services/scrub_preview_source.dart';
import '../../utils/desktop_window_padding.dart';
import '../../utils/orientation_helper.dart';
import '../../utils/platform_detector.dart';
import '../../utils/quality_preset_labels.dart';
import '../../utils/track_label_builder.dart';
import '../../i18n/strings.g.dart';
import '../bottom_sheet_page_scaffold.dart';
import '../overlay_sheet.dart';
import 'models/track_controls_state.dart';
import 'player_chrome_controller.dart';
import 'sheets/base_video_control_sheet.dart';
import 'sheets/chapter_sheet.dart';
import 'sheets/queue_sheet.dart';
import 'sheets/track_sheet.dart';
import 'sheets/version_quality_sheet.dart';
import 'sheets/video_settings_sheet.dart';
import 'widgets/circular_control_button.dart';
import 'widgets/content_strip.dart';
import 'widgets/content_strip_panel.dart';
import 'widgets/first_frame_guard.dart';
import 'widgets/play_pause_stream_builder.dart';
import 'widgets/live_timeline_bar.dart';
import 'widgets/player_chrome_panel.dart';
import 'widgets/video_timeline_bar.dart';

/// Luroka mobile playback console over the existing player/chapter pipeline.
///
/// Displays a full-screen overlay with:
/// - Top bar: Back button and title
/// - Center: Large playback controls (seek backward, play/pause, seek forward)
/// - Bottom bar: Timeline with quick controls for tracks, quality and options
///
/// When chapters or queue are available, the user can swipe up on the bottom
/// area to slide a content strip into view. The playback controls and timeline
/// fade out while the strip slides up — only the top bar stays fixed.
class MobileVideoControls extends StatefulWidget {
  final Player player;
  final MediaItem metadata;
  final String? playbackMethodLabel;
  final List<MediaChapter> chapters;
  final bool chaptersLoaded;
  final bool showChapterMarkersOnTimeline;
  final int seekTimeSmall;
  final TrackControlsState trackControlsState;
  final Function(Duration) onSeek;
  final Function(Duration) onSeekEnd;
  final VoidCallback? onScrubStart;
  final VoidCallback? onScrubEnd;
  final Future<void> Function(Duration position)? onSeekRequested;
  final Function(Duration)? onSeekCompleted;
  final VoidCallback onPlayPause;
  final VoidCallback? onCancelAutoHide;
  final VoidCallback? onStartAutoHide;
  final VoidCallback? onBack;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;
  final VoidCallback? onPictureInPicture;

  /// Whether the user can control playback (false in host-only mode for non-host).
  final bool canControl;

  /// Notifier for whether first video frame has rendered (shows loading state when false).
  final ValueNotifier<bool>? hasFirstFrame;

  /// Optional callback that returns thumbnail image bytes for a given timestamp.
  final ScrubFrame? Function(Duration time)? thumbnailDataBuilder;

  /// Whether this is a live TV stream
  final bool isLive;

  final String? liveChannelName;

  // Live TV time-shift
  final CaptureBuffer? captureBuffer;
  final bool isAtLiveEdge;
  final int Function(Duration position)? liveEpochForPosition;
  final ValueChanged<int>? onLiveSeek;

  /// Server ID for chapter thumbnails in the content strip
  final String? serverId;

  final bool showQueueTab;

  /// Callback when a queue item is selected from the content strip
  final Function(MediaItem)? onQueueItemSelected;

  /// Shared controller for chrome visibility (used to reset strip on hide)
  final PlayerChromeController? chromeController;

  /// Called when the content strip visibility changes
  final ValueChanged<bool>? onStripVisibilityChanged;

  /// Returns true when a global touch position belongs to the parent edge-adjustment zone.
  final bool Function(Offset globalPosition)? isInEdgeAdjustmentZone;

  const MobileVideoControls({
    this.playbackMethodLabel,
    super.key,
    required this.player,
    required this.metadata,
    required this.chapters,
    required this.chaptersLoaded,
    this.showChapterMarkersOnTimeline = true,
    required this.seekTimeSmall,
    required this.trackControlsState,
    required this.onSeek,
    required this.onSeekEnd,
    this.onScrubStart,
    this.onScrubEnd,
    required this.onPlayPause,
    this.onSeekRequested,
    this.onSeekCompleted,
    this.onCancelAutoHide,
    this.onStartAutoHide,
    this.onBack,
    this.onNext,
    this.onPrevious,
    this.onPictureInPicture,
    this.canControl = true,
    this.hasFirstFrame,
    this.thumbnailDataBuilder,
    this.isLive = false,
    this.liveChannelName,
    this.captureBuffer,
    this.isAtLiveEdge = true,
    this.liveEpochForPosition,
    this.onLiveSeek,
    this.serverId,
    this.showQueueTab = false,
    this.onQueueItemSelected,
    this.chromeController,
    this.onStripVisibilityChanged,
    this.isInEdgeAdjustmentZone,
  });

  @override
  State<MobileVideoControls> createState() => _MobileVideoControlsState();
}

enum _OptionsTab { audio, subtitles, quality, settings, chapters }

class _MobileVideoControlsState extends State<MobileVideoControls> with SingleTickerProviderStateMixin {
  late final AnimationController _stripAnim;
  bool _stripVisible = false;
  late bool _lastControlsVisible;
  bool _stripDragEnabled = true;
  OverlaySheetController? _optionsSheet;
  bool _sidePanelOpen = false;
  final _bottomBarKey = GlobalKey();
  final _quickControlsKey = GlobalKey();
  _OptionsTab? _phoneOption;
  Completer<void>? _optionsDismissed;
  Size? _optionsViewport;
  double _phoneTransportLift = 0;
  double _phonePanelGutter = 0;
  late final ValueNotifier<TrackControlsState> _trackControls = ValueNotifier(widget.trackControlsState);

  static const _panelWidth = 356.0;
  static const _panelGutter = _panelWidth + 16;

  bool get _isTabletPlayback =>
      PlatformDetector.isMobile(context) &&
      !PlatformDetector.isAutomotive() &&
      (PlatformDetector.isTablet(context) || !OrientationHelper.isPhoneDisplay(context));

  bool get _isIPadPlayback => PlatformDetector.isHandheldIOS(context) && !OrientationHelper.isPhoneDisplay(context);

  bool get _useTabletPanel =>
      _isIPadPlayback ||
      (_isTabletPlayback &&
          MediaQuery.sizeOf(context).width - MediaQuery.viewPaddingOf(context).horizontal >= 320 &&
          MediaQuery.sizeOf(context).height >= 480);

  bool get _useSidePanel =>
      _useTabletPanel &&
      (!_isIPadPlayback || MediaQuery.orientationOf(context) == Orientation.landscape) &&
      MediaQuery.sizeOf(context).width - MediaQuery.viewPaddingOf(context).horizontal >= 720;

  /// Drag distance (in pixels) required to fully reveal the strip.
  static const _dragExtent = 150.0;

  bool get _hasStripContent =>
      widget.chapters.isNotEmpty || (widget.showQueueTab && widget.onQueueItemSelected != null);

  @override
  void initState() {
    super.initState();
    _stripAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 250));
    _stripAnim.addListener(_onStripAnimChanged);
    _lastControlsVisible = widget.chromeController?.controlsVisible ?? true;
    widget.chromeController?.addListener(_onChromeVisibilityChanged);
  }

  @override
  void didUpdateWidget(MobileVideoControls oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_optionsSheet != null && widget.trackControlsState != oldWidget.trackControlsState) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _optionsSheet != null) _trackControls.value = widget.trackControlsState;
      });
    }
    if (oldWidget.chromeController != widget.chromeController) {
      oldWidget.chromeController?.removeListener(_onChromeVisibilityChanged);
      oldWidget.chromeController?.release(PlayerChromeHold.mobileTools, notify: false, restartAutoHide: false);
      _lastControlsVisible = widget.chromeController?.controlsVisible ?? true;
      widget.chromeController?.addListener(_onChromeVisibilityChanged);
      if (_optionsSheet != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _optionsSheet != null) widget.chromeController?.hold(PlayerChromeHold.mobileTools);
        });
      }
    }
  }

  @override
  void dispose() {
    widget.chromeController?.removeListener(_onChromeVisibilityChanged);
    widget.chromeController?.release(PlayerChromeHold.mobileTools, notify: false, restartAutoHide: false);
    _stripAnim.removeListener(_onStripAnimChanged);
    _stripAnim.dispose();
    _trackControls.dispose();
    super.dispose();
  }

  void _onStripAnimChanged() {
    final visible = _stripAnim.value > 0.5;
    if (visible != _stripVisible) {
      setState(() => _stripVisible = visible);
      widget.onStripVisibilityChanged?.call(visible);
    }
  }

  void _onChromeVisibilityChanged() {
    final chromeController = widget.chromeController;
    final controlsVisible = chromeController?.controlsVisible ?? true;
    final wasControlsVisible = _lastControlsVisible;
    _lastControlsVisible = controlsVisible;
    if (!controlsVisible || chromeController?.isHeld(PlayerChromeHold.mobileTools) == false) {
      _optionsSheet?.close();
    }

    if (chromeController?.contentStripVisible == false && _stripAnim.value > 0) {
      _stripAnim.reverse();
    }

    if (!controlsVisible && wasControlsVisible && _stripVisible) {
      // Just notify parent that strip is no longer active — don't animate,
      // let the overlay fade out with the strip still showing.
      _stripVisible = false;
      widget.onStripVisibilityChanged?.call(false);
    } else if (controlsVisible && !wasControlsVisible && _stripAnim.value > 0) {
      // Reset strip when controls reappear so page 0 is shown.
      _stripAnim.value = 0;
    }
  }

  void _onVerticalDragStart(DragStartDetails details) {
    _stripDragEnabled = widget.isInEdgeAdjustmentZone?.call(details.globalPosition) != true;
  }

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    if (!_stripDragEnabled) return;
    // Negative primaryDelta = swipe up = reveal strip (increase value)
    _stripAnim.value -= (details.primaryDelta ?? 0) / _dragExtent;
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    if (!_stripDragEnabled) {
      _stripDragEnabled = true;
      return;
    }
    final velocity = details.primaryVelocity ?? 0;
    // Fast swipe up or past halfway without fast swipe down → show strip
    if (velocity < -200 || (_stripAnim.value > 0.5 && velocity < 200)) {
      _stripAnim.forward();
    } else {
      _stripAnim.reverse();
    }
  }

  void _dismissExpandedPanels() {
    if (_stripAnim.value > 0) _stripAnim.reverse();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_sidePanelOpen && !_useSidePanel) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_useSidePanel) _optionsSheet?.close();
      });
    }
    if (_optionsViewport != null && _optionsViewport != MediaQuery.sizeOf(context)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _optionsViewport != MediaQuery.sizeOf(context)) _optionsSheet?.close();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final gutter = _sidePanelOpen && _useSidePanel ? _panelGutter : 0.0;
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _optionsSheet == null ? null : () => _optionsSheet?.close(),
      child: Padding(
        padding: EdgeInsetsDirectional.only(end: gutter),
        child: _buildControls(context),
      ),
    );
  }

  Widget _buildControls(BuildContext context) {
    if (!_hasStripContent) {
      return Stack(
        fit: StackFit.expand,
        children: [
          _buildCenteredTransport(context),
          Align(alignment: Alignment.bottomCenter, child: _buildBottomBar(context)),
          Positioned(top: 0, left: 0, right: 0, child: _buildTopBar(context)),
        ],
      );
    }

    // Top bar stays fixed. Everything below it is a Stack where the controls
    // fade out and the content strip slides up from the bottom on swipe.
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: GestureDetector(
            onTap: _stripVisible ? _dismissExpandedPanels : null,
            onVerticalDragStart: _onVerticalDragStart,
            onVerticalDragUpdate: _onVerticalDragUpdate,
            onVerticalDragEnd: _onVerticalDragEnd,
            behavior: HitTestBehavior.translucent,
            child: ListenableBuilder(
              listenable: _stripAnim,
              builder: (context, _) {
                final t = _stripAnim.value;
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Normal controls — fade out as strip appears
                    Positioned.fill(
                      child: IgnorePointer(
                        ignoring: t > 0.5,
                        child: Opacity(
                          opacity: (1 - t * 2).clamp(0.0, 1.0),
                          child: Stack(
                            children: [
                              _buildCenteredTransport(context),
                              Align(alignment: Alignment.bottomCenter, child: _buildBottomBar(context)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Content strip — slides up from below the bottom edge
                    Align(
                      alignment: .bottomCenter,
                      child: FractionalTranslation(
                        translation: Offset(0, 1 - t),
                        child: IgnorePointer(
                          ignoring: t < 0.5,
                          child: Opacity(
                            opacity: (t * 2).clamp(0.0, 1.0),
                            child: ContentStripPanel(
                              padding: const EdgeInsets.only(top: 32),
                              chevron: Symbols.keyboard_arrow_down_rounded,
                              child: ContentStrip(
                                player: widget.player,
                                chapters: widget.chapters,
                                canControl: widget.canControl,
                                serverId: widget.serverId,
                                showQueueTab: widget.showQueueTab,
                                onQueueItemSelected: widget.onQueueItemSelected,
                                onSeekRequested: widget.onSeekRequested,
                                onSeekCompleted: widget.onSeekCompleted,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        Positioned(top: 0, left: 0, right: 0, child: _buildTopBar(context)),
      ],
    );
  }

  Widget _buildCenteredTransport(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.only(end: _phonePanelGutter),
    child: Center(
      child: Transform.translate(offset: Offset(0, -_phoneTransportLift), child: _buildPlaybackControls(context)),
    ),
  );

  Widget _buildTopBar(BuildContext context) {
    final title = widget.metadata.displayTitle;
    final subtitle = widget.metadata.displaySubtitle?.trim();
    final details = [
      ?widget.playbackMethodLabel,
      if (subtitle != null && subtitle.isNotEmpty && subtitle.toLowerCase() != title.trim().toLowerCase()) subtitle,
    ].join(' · ');
    // A portrait phone header is too narrow for the clock beside the back button,
    // title, and track/chapter controls.
    final topBar = _conditionalSafeArea(
      context: context,
      bottom: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: MediaQuery.sizeOf(context).height < 450 ? 4 : 8),
        child: Padding(
          key: const ValueKey('luroka_player_header'),
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Row(
            children: [
              IconButton(
                onPressed: () {
                  if (_optionsSheet case final sheet?) {
                    sheet.close();
                    return;
                  }
                  if (_stripAnim.value > 0) {
                    _stripAnim.reverse();
                    return;
                  }
                  if (widget.onBack case final back?) {
                    back();
                  } else {
                    Navigator.of(context).maybePop();
                  }
                },
                tooltip: t.common.back,
                color: Colors.white,
                style: IconButton.styleFrom(minimumSize: const Size(40, 40), padding: const EdgeInsets.all(8)),
                icon: const Icon(Icons.arrow_back_rounded, size: 24),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.3,
                      ),
                    ),
                    if (details.isNotEmpty)
                      Text(
                        details,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                  ],
                ),
              ),
              if (widget.onPictureInPicture != null)
                IconButton(
                  key: const ValueKey('mobile_player_pip'),
                  onPressed: widget.onPictureInPicture,
                  tooltip: t.videoControls.pipButton,
                  color: Colors.white,
                  style: IconButton.styleFrom(minimumSize: const Size(44, 44), padding: const EdgeInsets.all(8)),
                  icon: const Icon(Icons.picture_in_picture_alt_outlined, size: 22),
                )
              else
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    'LUROKA',
                    style: TextStyle(color: Colors.white60, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 2),
                  ),
                ),
              const SizedBox(width: 12),
            ],
          ),
        ),
      ),
    );

    return DesktopAppBarHelper.wrapWithGestureDetector(
      DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xaa000000), Color(0x88000000), Colors.transparent],
            stops: [0, 0.75, 1],
          ),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.only(end: _phonePanelGutter),
          child: topBar,
        ),
      ),
      opaque: true,
    );
  }

  Widget _buildPlaybackControls(BuildContext _) {
    // Hide all playback controls in host-only mode for non-host
    if (!widget.canControl) {
      return const SizedBox.shrink();
    }

    return FirstFrameGuard(
      hasFirstFrame: widget.hasFirstFrame,
      builder: (context) => _buildPlaybackControlsContent(context),
    );
  }

  Widget _buildPlaybackControlsContent(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).height < 450;
    final episode = !widget.isLive && widget.metadata.isEpisode;
    final showEpisodeNavigation = episode && (widget.onPrevious != null || widget.onNext != null);
    final narrow = showEpisodeNavigation && MediaQuery.sizeOf(context).width - _phonePanelGutter < 360;
    final seekGap = narrow ? 0.0 : 12.0;
    final episodeGap = narrow ? 0.0 : 4.0;

    Widget episodeButton(IconData icon, String label, VoidCallback? onPressed) => SizedBox(
      width: 50,
      child: onPressed == null
          ? null
          : CircularControlButton(semanticLabel: label, icon: icon, iconSize: 24, onPressed: onPressed),
    );

    return PlayPauseStreamBuilder(
      player: widget.player,
      builder: (context, isPlaying) {
        return Row(
          mainAxisAlignment: .center,
          textDirection: showEpisodeNavigation ? TextDirection.ltr : null,
          children: [
            if (showEpisodeNavigation) ...[
              episodeButton(Symbols.skip_previous_rounded, t.videoControls.previousButton, widget.onPrevious),
              SizedBox(width: episodeGap),
            ],
            if (!widget.isLive) ...[
              CircularControlButton(
                semanticLabel: t.videoControls.seekBackwardButton(seconds: widget.seekTimeSmall),
                icon: Symbols.replay_rounded,
                iconSize: 26,
                caption: '${widget.seekTimeSmall}s',
                onPressed: () => _seekBy(-widget.seekTimeSmall),
              ),
              SizedBox(width: seekGap),
            ],
            CircularControlButton(
              semanticLabel: isPlaying ? t.videoControls.pauseButton : t.videoControls.playButton,
              icon: isPlaying ? Symbols.pause_rounded : Symbols.play_arrow_rounded,
              iconSize: compact ? 44 : 56,
              emphasized: true,
              onPressed: () {
                widget.onPlayPause();
                if (isPlaying) {
                  widget.onCancelAutoHide?.call();
                } else {
                  widget.onStartAutoHide?.call();
                }
              },
            ),
            if (!widget.isLive) ...[
              SizedBox(width: seekGap),
              CircularControlButton(
                semanticLabel: t.videoControls.seekForwardButton(seconds: widget.seekTimeSmall),
                icon: Symbols.forward_rounded,
                iconSize: 26,
                caption: '${widget.seekTimeSmall}s',
                onPressed: () => _seekBy(widget.seekTimeSmall),
              ),
            ],
            if (showEpisodeNavigation) ...[
              SizedBox(width: episodeGap),
              episodeButton(Symbols.skip_next_rounded, t.videoControls.nextButton, widget.onNext),
            ],
          ],
        );
      },
    );
  }

  Future<void> _seekBy(int seconds) async {
    final position = widget.player.state.position.inMilliseconds;
    final duration = widget.player.state.duration.inMilliseconds;
    final target = Duration(
      milliseconds: (position + seconds * 1000)
          .clamp(0, duration > 0 ? duration : position + seconds.abs() * 1000)
          .toInt(),
    );
    widget.onCancelAutoHide?.call();
    try {
      if (widget.onSeekRequested case final request?) {
        await request(target);
      } else {
        widget.onSeekEnd(target);
      }
    } finally {
      if (mounted) widget.onStartAutoHide?.call();
    }
  }

  Widget _buildBottomBar(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final landscapeBottomInset = size.width > size.height ? MediaQuery.viewPaddingOf(context).bottom : 0.0;
    return KeyedSubtree(
      key: _bottomBarKey,
      child: _conditionalSafeArea(
        context: context,
        top: false,
        child: Padding(
          key: const ValueKey('mobile_player_bottom_bar'),
          padding: EdgeInsets.fromLTRB(20, 0, 20, 22 + landscapeBottomInset),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x00080c14), Color(0x99080c14)],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.only(end: _phonePanelGutter),
                    child: _buildTimeline(context),
                  ),
                  if (!_sidePanelOpen)
                    ConstrainedBox(
                      key: _quickControlsKey,
                      constraints: const BoxConstraints(maxWidth: 680),
                      child: _buildQuickControls(),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickControls() {
    final player = widget.player;
    return StreamBuilder<Tracks>(
      stream: player.streams.tracks,
      initialData: player.state.tracks,
      builder: (context, tracks) => StreamBuilder<TrackSelection>(
        stream: player.streams.track,
        initialData: player.state.track,
        builder: (context, snapshot) {
          final state = widget.trackControlsState;
          final selection = snapshot.data ?? player.state.track;
          final audioTracks = tracks.data?.audio ?? const <AudioTrack>[];
          final sourceAudio = state.canUseSourceAudio ? state.playingSourceAudio(selection, audioTracks) : null;
          final audio = selection.audio;
          final audioValue =
              sourceAudio?.label.primary ??
              (audio == null
                  ? t.common.notAvailable
                  : audio.id == AudioTrack.off.id
                  ? t.common.off
                  : TrackLabelBuilder.audioLabel(title: audio.title, language: audio.language, index: 0).primary);
          final subtitle = selection.subtitle;
          final sourceSubtitle = state.canUseSourceSubtitles
              ? state.playingSourceSubtitle(selection).sourceStreamId
              : null;
          final subtitleValue = !state.subtitlesVisible && !state.burnsSelectedSubtitle
              ? t.common.off
              : state.sourceSubtitleTracks.where((track) => track.id == sourceSubtitle).firstOrNull?.label.primary ??
                    (subtitle == null || subtitle.id == SubtitleTrack.off.id
                        ? t.common.off
                        : TrackLabelBuilder.subtitleLabel(
                            title: subtitle.title,
                            language: subtitle.language,
                            forced: subtitle.isForced,
                            index: 0,
                          ).primary);
          final qualityValue = !state.serverSupportsTranscoding && state.availableVersions.length > 1
              ? state.availableVersions.elementAtOrNull(state.selectedMediaIndex)?.displayLabel
              : qualityPresetLabel(state.selectedQualityPreset);

          return PlayerChromePanel(
            padding: const EdgeInsets.all(3),
            radius: 14,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final horizontal = constraints.maxWidth >= 540 && MediaQuery.textScalerOf(context).scale(13) <= 16;
                Widget action(
                  IconData icon,
                  String label,
                  String? value,
                  VoidCallback onTap, {
                  Key? key,
                  _OptionsTab? tab,
                }) => _QuickControl(
                  key: key,
                  icon: icon,
                  label: label,
                  value: value,
                  horizontal: horizontal,
                  selected: tab != null && _phoneOption == tab,
                  onTap: onTap,
                );

                return Row(
                  children: [
                    Expanded(
                      child: action(
                        Symbols.audiotrack_rounded,
                        t.videoControls.audioLabel,
                        audioValue,
                        () => _openOptions(_OptionsTab.audio),
                        tab: _OptionsTab.audio,
                      ),
                    ),
                    Expanded(
                      child: action(
                        Symbols.subtitles_rounded,
                        t.videoControls.subtitlesLabel,
                        subtitleValue,
                        () => _openOptions(_OptionsTab.subtitles),
                        tab: _OptionsTab.subtitles,
                      ),
                    ),
                    if (!widget.isLive)
                      Expanded(
                        child: action(
                          Symbols.high_quality_rounded,
                          t.videoControls.qualityColumnHeader,
                          qualityValue ?? t.videoControls.qualityOriginal,
                          () => _openOptions(_OptionsTab.quality),
                          tab: _OptionsTab.quality,
                        ),
                      ),
                    if (_hasStripContent)
                      Expanded(
                        child: action(
                          Symbols.bookmarks_rounded,
                          widget.chapters.isEmpty ? t.videoControls.queue : t.videoControls.chaptersButton,
                          widget.showQueueTab && widget.chapters.isNotEmpty ? t.videoControls.queue : null,
                          _isIPadPlayback ? () => _openOptions(_OptionsTab.chapters) : _stripAnim.forward,
                          key: const ValueKey('mobile_chapters_toggle'),
                        ),
                      ),
                    const SizedBox(width: 4),
                    IconButton(
                      key: const ValueKey('mobile_playback_tools_toggle'),
                      tooltip: _useTabletPanel ? t.mobileUi.playbackTools : t.titlePage.more,
                      onPressed: () => _openOptions(_useTabletPanel ? _OptionsTab.audio : _OptionsTab.settings),
                      color: Colors.white,
                      isSelected: _phoneOption == _OptionsTab.settings,
                      selectedIcon: Icon(
                        Symbols.more_horiz_rounded,
                        color: Theme.of(context).colorScheme.onPrimary,
                        size: 22,
                      ),
                      style: IconButton.styleFrom(
                        backgroundColor: _phoneOption == _OptionsTab.settings
                            ? Theme.of(context).colorScheme.primary
                            : null,
                      ),
                      icon: const Icon(Symbols.more_horiz_rounded, size: 22),
                    ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }

  Future<void> _openOptions(_OptionsTab tab) async {
    if (_optionsSheet case final open?) {
      if (_phoneOption == null) return;
      open.close();
      if (_phoneOption == tab) return;
      await _optionsDismissed?.future;
      if (!mounted || _optionsSheet != null) return;
    }
    final tabletPanel = _useTabletPanel;
    final ipadPanel = _isIPadPlayback;
    final sidePanel = _useSidePanel;
    final sheet = OverlaySheetController.of(context);
    final size = MediaQuery.sizeOf(context);
    final insets = MediaQuery.viewPaddingOf(context);
    final bar = _bottomBarKey.currentContext?.findRenderObject() as RenderBox?;
    final floatingInset = tabletPanel || bar == null
        ? null
        : (size.height - bar.localToGlobal(Offset.zero).dy + 6).clamp(0.0, size.height * .6);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final landscapePanel = size.width > size.height && floatingInset != null;
    final dock = _quickControlsKey.currentContext?.findRenderObject() as RenderBox?;
    // Let the landscape panel sit beside the timeline, with the dock still available below both.
    final panelInset = landscapePanel && dock != null
        ? size.height - dock.localToGlobal(Offset.zero).dy + 6
        : floatingInset;
    final availableWidth = size.width - insets.horizontal;
    final panelWidth = math.min(320.0, availableWidth * .38);
    final tabletPanelWidth = math.min(_panelWidth, availableWidth - 32);
    final more = tab == _OptionsTab.settings;
    final phoneTray = !more && !landscapePanel && floatingInset != null;
    final constraints = ipadPanel
        ? sidePanel
              ? BoxConstraints.tightFor(width: _panelWidth, height: size.height)
              : BoxConstraints.tightFor(width: size.width).copyWith(maxHeight: size.height * .68)
        : tabletPanel
        ? BoxConstraints(
            minWidth: tabletPanelWidth,
            maxWidth: tabletPanelWidth,
            maxHeight: math.min(540, (size.height - insets.vertical) * .78),
          )
        : landscapePanel
        ? BoxConstraints.tightFor(width: panelWidth, height: math.max(0, size.height - panelInset! - insets.top - 12))
        : floatingInset != null
        ? BoxConstraints.tightFor(
            width: (availableWidth - 32).clamp(0, 510),
          ).copyWith(maxHeight: (size.height - floatingInset - 46).clamp(74.0, more ? 340.0 : 250.0))
        : null;
    final completed = Completer<void>();
    _trackControls.value = widget.trackControlsState;
    setState(() {
      _optionsSheet = sheet;
      _sidePanelOpen = sidePanel;
      _optionsDismissed = completed;
      _phoneOption = floatingInset == null ? null : tab;
      _optionsViewport = size;
      _phoneTransportLift = floatingInset == null
          ? 0
          : math.max(0, floatingInset + (landscapePanel ? 0 : constraints!.maxHeight) + 39 - size.height / 2);
      _phonePanelGutter = landscapePanel ? panelWidth + 16 + (rtl ? insets.left : insets.right) : 0;
    });
    widget.chromeController?.hold(PlayerChromeHold.mobileTools);
    widget.onCancelAutoHide?.call();
    var openChapters = false;
    await sheet.show<void>(
      alignment: sidePanel
          ? (rtl ? Alignment.centerLeft : Alignment.centerRight)
          : ipadPanel
          ? Alignment.bottomCenter
          : tabletPanel
          ? Alignment.center
          : landscapePanel
          ? (rtl ? Alignment.bottomLeft : Alignment.bottomRight)
          : Alignment.bottomCenter,
      constraints: constraints,
      flushToEdge: ipadPanel,
      showDragHandle: ipadPanel && !sidePanel,
      modal: floatingInset == null || _isTabletPlayback,
      floatingBottomInset: panelInset,
      builder: (_) => tab == _OptionsTab.chapters
          ? _buildChapterOptions(sheet)
          : ValueListenableBuilder(
              valueListenable: _trackControls,
              builder: (context, state, _) => _buildOptions(
                tab,
                state,
                tabletPanel: tabletPanel,
                phonePopover: floatingInset != null,
                phoneTray: phoneTray,
                onChapters: _hasStripContent
                    ? () {
                        openChapters = true;
                        sheet.close();
                      }
                    : null,
              ),
            ),
    );
    completed.complete();
    if (!mounted) return;
    setState(() {
      _optionsSheet = null;
      _sidePanelOpen = false;
      _phoneOption = null;
      _optionsViewport = null;
      _phoneTransportLift = 0;
      _phonePanelGutter = 0;
      _optionsDismissed = null;
    });
    widget.chromeController?.release(PlayerChromeHold.mobileTools);
    widget.onStartAutoHide?.call();
    if (openChapters) {
      if (ipadPanel) {
        unawaited(_openOptions(_OptionsTab.chapters));
      } else {
        _stripAnim.forward();
      }
    }
  }

  Widget _buildChapterOptions(OverlaySheetController sheet) {
    final selectQueueItem = widget.showQueueTab ? widget.onQueueItemSelected : null;
    if (widget.chapters.isEmpty && selectQueueItem != null) {
      return QueueSheet(onItemSelected: selectQueueItem);
    }
    return ChapterSheet(
      player: widget.player,
      chapters: widget.chapters,
      chaptersLoaded: widget.chaptersLoaded,
      canControl: widget.canControl,
      serverId: widget.serverId,
      onSeekRequested: widget.onSeekRequested,
      onSeekCompleted: widget.onSeekCompleted,
      action: selectQueueItem == null
          ? null
          : IconButton(
              icon: const Icon(Symbols.queue_rounded),
              tooltip: t.videoControls.queue,
              onPressed: () => unawaited(
                sheet.push<void>(
                  builder: (_) => QueueSheet(onItemSelected: selectQueueItem, onBack: sheet.pop),
                ),
              ),
            ),
    );
  }

  Widget _buildOptions(
    _OptionsTab tab,
    TrackControlsState state, {
    required bool tabletPanel,
    required bool phonePopover,
    required bool phoneTray,
    VoidCallback? onChapters,
  }) {
    final showVersions = state.availableVersions.length > 1 && state.onSwitchVersion != null;
    final showQuality = state.serverSupportsTranscoding && state.onSwitchQualityPreset != null;
    final settings = VideoSettingsSheet(
      player: widget.player,
      trackControlsState: state,
      mobileOptions: true,
      embedded: tabletPanel,
      phonePopover: phonePopover,
      onPrevious: widget.canControl && !widget.isLive && !widget.metadata.isEpisode ? widget.onPrevious : null,
      onNext: widget.canControl && !widget.isLive && !widget.metadata.isEpisode ? widget.onNext : null,
    );
    final quality = VersionQualityPicker(
      availableVersions: state.availableVersions,
      selectedMediaIndex: state.selectedMediaIndex,
      selectedQualityPreset: state.selectedQualityPreset,
      serverSupportsTranscoding: showQuality,
      allowVersionSelection: state.onSwitchVersion != null,
      onVersionSelected: (index) => state.onSwitchVersion?.call(index),
      onQualitySelected: (preset) => state.onSwitchQualityPreset?.call(preset),
      stacked: tabletPanel,
      phoneTray: phoneTray,
      phonePopover: phonePopover,
    );
    TrackSheet tracks(TrackSheetMode mode) => TrackSheet(
      player: widget.player,
      trackControlsState: state,
      phoneTray: phoneTray,
      phonePopover: phonePopover,
      mode: mode,
      embedded: tabletPanel,
    );
    if (!tabletPanel) {
      return switch (tab) {
        _OptionsTab.audio => tracks(TrackSheetMode.audio),
        _OptionsTab.subtitles => tracks(TrackSheetMode.subtitles),
        _OptionsTab.quality => BaseVideoControlSheet(
          title: phonePopover && showQuality
              ? t.videoControls.qualityColumnHeader
              : showVersions || showQuality
              ? versionQualityPickerTitle(showVersions: showVersions, showQuality: showQuality)
              : t.videoControls.qualityColumnHeader,
          icon: Symbols.high_quality_rounded,
          compactPlayerSurface: true,
          phonePopover: phonePopover,
          child: quality,
        ),
        _OptionsTab.settings => settings,
        _OptionsTab.chapters => throw StateError('Chapters are presented separately from track options'),
      };
    }
    final tabs = [
      (Tab(text: t.videoControls.audioLabel), tracks(TrackSheetMode.audio)),
      (Tab(text: t.videoControls.subtitlesLabel), tracks(TrackSheetMode.subtitles)),
      if (!widget.isLive) (Tab(text: t.videoControls.qualityColumnHeader), quality),
      (Tab(text: t.common.settings), settings),
    ];
    return DefaultTabController(
      length: tabs.length,
      initialIndex: tab == _OptionsTab.settings ? tabs.length - 1 : tab.index,
      child: BottomSheetPageScaffold(
        key: const ValueKey('mobile_playback_tools_panel'),
        title: t.mobileUi.playbackTools,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TabBar(
              isScrollable: true,
              tabAlignment: TabAlignment.center,
              labelPadding: const EdgeInsets.symmetric(horizontal: 10),
              tabs: [for (final (label, _) in tabs) label],
            ),
            Flexible(
              child: Builder(
                builder: (context) {
                  final controller = DefaultTabController.of(context);
                  return ListenableBuilder(
                    listenable: controller,
                    builder: (_, _) => KeyedSubtree(key: ValueKey(controller.index), child: tabs[controller.index].$2),
                  );
                },
              ),
            ),
            if (onChapters != null)
              ListTile(
                leading: const Icon(Symbols.bookmarks_rounded),
                title: Text(widget.showQueueTab ? t.playerChrome.browse : t.videoControls.chaptersButton),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: onChapters,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeline(BuildContext _) {
    if (widget.isLive) {
      if (widget.captureBuffer != null) {
        // Live TV with time-shift: show seekable timeline
        return FirstFrameGuard(
          hasFirstFrame: widget.hasFirstFrame,
          builder: (context) => LiveTimelineBar(
            player: widget.player,
            captureBuffer: widget.captureBuffer!,
            epochForPosition: widget.liveEpochForPosition!,
            isAtLiveEdge: widget.isAtLiveEdge,
            onSeekEnd: widget.onLiveSeek,
            horizontalLayout: false,
            enabled: widget.canControl,
          ),
        );
      }
      // Fallback: static LIVE badge (no capture buffer)
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: const BoxDecoration(color: Colors.red, borderRadius: BorderRadius.all(Radius.circular(4))),
              child: Text(
                t.liveTv.live,
                style: const TextStyle(color: Colors.white, fontWeight: .bold, fontSize: 12),
              ),
            ),
          ],
        ),
      );
    }
    return FirstFrameGuard(hasFirstFrame: widget.hasFirstFrame, builder: (context) => _buildBottomBarContent(context));
  }

  Widget _buildBottomBarContent(BuildContext context) {
    return VideoTimelineBar(
      player: widget.player,
      chapters: widget.chapters,
      chaptersLoaded: widget.chaptersLoaded,
      showChapterMarkersOnTimeline: widget.showChapterMarkersOnTimeline,
      onSeek: widget.onSeek,
      onSeekEnd: widget.onSeekEnd,
      onScrubStart: widget.onScrubStart,
      onScrubEnd: widget.onScrubEnd,
      horizontalLayout: false,
      enabled: widget.canControl,
      compactMobile: true,
      showFinishTime: false,
      thumbnailDataBuilder: widget.thumbnailDataBuilder,
    );
  }

  /// Respect the status bar in both orientations and the bottom inset in
  /// portrait. The landscape bottom bar applies view padding separately.
  Widget _conditionalSafeArea({
    required BuildContext context,
    required Widget child,
    bool top = true,
    bool bottom = true,
  }) {
    final isPortrait = MediaQuery.orientationOf(context) == Orientation.portrait;
    return SafeArea(top: top, bottom: isPortrait && bottom, child: child);
  }
}

class _QuickControl extends StatelessWidget {
  const _QuickControl({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.horizontal,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String? value;
  final bool horizontal;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final foreground = selected ? colors.onPrimary : Colors.white;
    final title = Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(color: foreground, fontSize: 12, fontWeight: FontWeight.w600),
    );
    final detail = value == null
        ? null
        : Text(
            value!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: foreground.withValues(alpha: .75), fontSize: 11),
          );
    final text = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: horizontal ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [title, ?detail],
    );
    final glyph = Icon(icon, size: 18, color: selected ? foreground : colors.primaryFixed);
    return Tooltip(
      message: [label, ?value].join(' · '),
      excludeFromSemantics: true,
      child: Semantics(
        label: label,
        value: value,
        selected: selected,
        child: Material(
          color: selected ? colors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: onTap,
            child: ExcludeSemantics(
              child: Container(
                constraints: const BoxConstraints(minHeight: 48),
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 3),
                child: horizontal
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          glyph,
                          const SizedBox(width: 6),
                          Flexible(child: text),
                        ],
                      )
                    : Column(mainAxisSize: MainAxisSize.min, children: [glyph, const SizedBox(height: 1), text]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
