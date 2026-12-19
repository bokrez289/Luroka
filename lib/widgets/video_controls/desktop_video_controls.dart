import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:flutter/services.dart';

import '../../focus/dpad_navigator.dart';
import '../../media/media_item.dart';
import '../../media/media_item_types.dart';
import '../../services/settings_service.dart';
import 'widgets/tv_playback_layout.dart';
import '../../media/stepped_seek.dart';
import '../../mpv/mpv.dart';
import '../../media/media_source_info.dart';
import '../../services/fullscreen_state_manager.dart';
import '../../services/live_seek_accumulator.dart';
import '../../services/scrub_preview_source.dart';
import '../../services/video_volume_controller.dart';
import '../../utils/desktop_window_padding.dart';
import '../../utils/platform_detector.dart';
import '../../utils/formatters.dart';
import '../../i18n/strings.g.dart';
import '../../models/livetv_capture_buffer.dart';
import 'models/track_controls_state.dart';
import 'player_chrome_controller.dart';
import 'widgets/content_strip.dart';
import 'widgets/content_strip_panel.dart';
import 'widgets/live_timeline_bar.dart';
import 'widgets/first_frame_guard.dart';
import 'widgets/finish_time_builder.dart';
import 'widgets/play_pause_stream_builder.dart';
import 'widgets/player_chrome_panel.dart';
import 'widgets/video_controls_header.dart';
import 'widgets/video_timeline_bar.dart';
import 'widgets/volume_control.dart';
import 'widgets/track_chapter_controls.dart';
import 'sheets/tv_player_drawer.dart';
import 'video_control_button.dart';

/// Desktop-specific video controls layout with top bar and bottom controls
class DesktopVideoControls extends StatefulWidget {
  final Player player;
  final VideoVolumeController volumeController;
  final MediaItem metadata;
  final double? videoAspectRatio;
  final String? playbackMethodLabel;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;
  final VoidCallback onPlayPause;
  final List<MediaChapter> chapters;
  final bool chaptersLoaded;
  final bool showChapterMarkersOnTimeline;
  final int seekTimeSmall;
  final VoidCallback onSeekToPreviousChapter;
  final VoidCallback onSeekToNextChapter;
  final VoidCallback? onSeekBackward;
  final VoidCallback? onSeekForward;
  final ValueChanged<Duration> onSeek;
  final ValueChanged<Duration> onSeekEnd;
  final VoidCallback? onScrubStart;
  final VoidCallback? onScrubEnd;
  final IconData Function(int) getReplayIcon;
  final IconData Function(int) getForwardIcon;

  /// Called when focus activity occurs (to reset hide timer)
  final VoidCallback? onFocusActivity;

  /// Called to request focus on play/pause button (e.g., when controls shown via keyboard)
  final VoidCallback? onRequestPlayPauseFocus;

  /// Called when user navigates up from timeline (to hide controls)
  final VoidCallback? onHideControls;

  final TrackControlsState trackControlsState;
  final VoidCallback? onBack;

  /// Notifier for whether first video frame has rendered (shows loading state when false).
  final ValueNotifier<bool>? hasFirstFrame;

  /// Optional callback that returns thumbnail image bytes for a given timestamp.
  final ScrubFrame? Function(Duration time)? thumbnailDataBuilder;

  final String? liveChannelName;

  // Live TV time-shift
  final CaptureBuffer? captureBuffer;
  final bool isAtLiveEdge;
  final int Function(Duration position)? liveEpochForPosition;
  final ValueChanged<int>? onLiveSeek;

  /// Relative live-TV skip entry point (delta seconds); the parent accumulates
  /// and debounces, and reports back the seconds it actually applied.
  final LiveSeekBy? onLiveSeekBy;
  final VoidCallback? onJumpToLive;

  /// Whether to use dpad navigation for content strip (TV or keyboard nav mode)
  final bool useDpadNavigation;

  final String? serverId;

  final bool showQueueTab;

  /// Called when a queue item is selected in the content strip
  final Function(MediaItem)? onQueueItemSelected;

  /// Called to cancel auto-hide timer (e.g., when content strip is shown)
  final VoidCallback? onCancelAutoHide;

  final VoidCallback? onStartAutoHide;

  /// Called when content strip visibility changes
  final ValueChanged<bool>? onContentStripVisibilityChanged;
  final PlayerChromeController? chromeController;

  /// Called when a seek should be executed by the owning screen.
  final Future<void> Function(Duration position)? onSeekRequested;

  /// Called when a seek operation completes successfully.
  final Function(Duration position)? onSeekCompleted;

  const DesktopVideoControls({
    this.playbackMethodLabel,
    super.key,
    required this.player,
    required this.volumeController,
    required this.metadata,
    this.videoAspectRatio,
    this.onNext,
    this.onPrevious,
    required this.onPlayPause,
    required this.chapters,
    required this.chaptersLoaded,
    this.showChapterMarkersOnTimeline = true,
    required this.seekTimeSmall,
    required this.onSeekToPreviousChapter,
    required this.onSeekToNextChapter,
    this.onSeekBackward,
    this.onSeekForward,
    required this.onSeek,
    required this.onSeekEnd,
    this.onScrubStart,
    this.onScrubEnd,
    required this.getReplayIcon,
    required this.getForwardIcon,
    this.onFocusActivity,
    this.onRequestPlayPauseFocus,
    this.onHideControls,
    this.trackControlsState = const TrackControlsState(),
    this.onBack,
    this.hasFirstFrame,
    this.thumbnailDataBuilder,
    this.liveChannelName,
    this.captureBuffer,
    this.isAtLiveEdge = true,
    this.liveEpochForPosition,
    this.onLiveSeek,
    this.onLiveSeekBy,
    this.onJumpToLive,
    required this.useDpadNavigation,
    this.serverId,
    this.showQueueTab = false,
    this.onQueueItemSelected,
    this.onCancelAutoHide,
    this.onStartAutoHide,
    this.onContentStripVisibilityChanged,
    this.chromeController,
    this.onSeekRequested,
    this.onSeekCompleted,
  });

  @override
  State<DesktopVideoControls> createState() => DesktopVideoControlsState();
}

class DesktopVideoControlsState extends State<DesktopVideoControls> {
  TrackControlsState get _trackControlsState => widget.trackControlsState;
  bool get _canControl => _trackControlsState.canControl;
  bool get _isLive => _trackControlsState.isLive;

  late final FocusNode _prevItemFocusNode;
  late final FocusNode _prevChapterFocusNode;
  late final FocusNode _skipBackFocusNode;
  late final FocusNode _playPauseFocusNode;
  late final FocusNode _skipForwardFocusNode;
  late final FocusNode _nextChapterFocusNode;
  late final FocusNode _nextItemFocusNode;
  late final FocusNode _goToLiveFocusNode;
  late final FocusNode _timelineFocusNode;

  late final FocusNode _volumeFocusNode;

  late final List<FocusNode> _trackControlFocusNodes;

  late final List<FocusNode> _buttonFocusNodes;
  late Stream<String?> _previousChapterLabelStream;
  late Stream<String?> _nextChapterLabelStream;

  LogicalKeyboardKey? _seekDirection; // Current direction being held
  int _seekRepeatCount = 0; // Consecutive key repeats for acceleration

  bool _showKeyRepeatThumbnail = false;
  Timer? _keyRepeatThumbnailTimer;
  late final DebouncedSeekAccumulator _timelineSeek;
  static const _keyRepeatThumbnailTimeout = Duration(milliseconds: 400);

  bool _contentStripVisible = false;
  bool _cinematicInfoOpen = false;
  bool _tvDrawerOpen = false;
  bool _tvShelfOpen = false;
  bool get _tvVod => PlatformDetector.isTV() && !_isLive;
  bool get _maskPreview =>
      _tvVod &&
      widget.metadata.shouldHideSpoiler &&
      SettingsService.instanceOrNull?.read(SettingsService.hideSpoilers) == true;
  final GlobalKey<ContentStripState> _contentStripKey = GlobalKey<ContentStripState>();

  FocusNode? _lastFocusedButtonNode;

  bool get _hasStripContent {
    return widget.chapters.isNotEmpty || (widget.showQueueTab && widget.onQueueItemSelected != null);
  }

  @override
  void initState() {
    super.initState();
    _prevItemFocusNode = FocusNode(debugLabel: 'PrevItem');
    _prevChapterFocusNode = FocusNode(debugLabel: 'PrevChapter');
    _skipBackFocusNode = FocusNode(debugLabel: 'SkipBack');
    _playPauseFocusNode = FocusNode(debugLabel: 'PlayPause');
    _skipForwardFocusNode = FocusNode(debugLabel: 'SkipForward');
    _nextChapterFocusNode = FocusNode(debugLabel: 'NextChapter');
    _nextItemFocusNode = FocusNode(debugLabel: 'NextItem');
    _goToLiveFocusNode = FocusNode(debugLabel: 'GoToLive');
    _timelineFocusNode = FocusNode(debugLabel: 'Timeline');
    _volumeFocusNode = FocusNode(debugLabel: 'Volume');

    // Create focus nodes for track controls (up to 8 buttons)
    _trackControlFocusNodes = List.generate(8, (i) => FocusNode(debugLabel: 'TrackControl$i'));

    _buttonFocusNodes = [
      _prevItemFocusNode,
      _prevChapterFocusNode,
      _skipBackFocusNode,
      _playPauseFocusNode,
      _skipForwardFocusNode,
      _nextChapterFocusNode,
      _nextItemFocusNode,
      _goToLiveFocusNode,
    ];
    _bindChapterLabelStreams();
    widget.chromeController?.addListener(_onChromeControllerChanged);
    _timelineSeek = DebouncedSeekAccumulator(
      currentPosition: () => widget.player.state.position,
      duration: () => widget.player.state.duration,
      seek: widget.onSeekEnd,
      playheadJumps: widget.player.streams.playheadJump,
      onChanged: () {
        if (mounted) setState(() {});
      },
    );
  }

  /// Drop a coalesced timeline burst that will never be committed, because what
  /// it was seeking through is being replaced.
  void abandonPendingSeek() => _timelineSeek.cancel();

  void _bindChapterLabelStreams() {
    if (widget.chapters.isEmpty) {
      _previousChapterLabelStream = const Stream<String?>.empty();
      _nextChapterLabelStream = const Stream<String?>.empty();
      return;
    }

    _previousChapterLabelStream = widget.player.streams.position.map(_getPreviousChapterLabel).distinct();
    _nextChapterLabelStream = widget.player.streams.position.map(_getNextChapterLabel).distinct();
  }

  @override
  void didUpdateWidget(DesktopVideoControls oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.player, widget.player) || !identical(oldWidget.chapters, widget.chapters)) {
      _bindChapterLabelStreams();
    }
    if (oldWidget.player != widget.player) {
      _timelineSeek.attachPlayheadJumps(widget.player.streams.playheadJump);
    }
    if (oldWidget.chromeController != widget.chromeController) {
      oldWidget.chromeController?.removeListener(_onChromeControllerChanged);
      widget.chromeController?.addListener(_onChromeControllerChanged);
    }
  }

  @override
  void dispose() {
    widget.chromeController?.removeListener(_onChromeControllerChanged);
    _keyRepeatThumbnailTimer?.cancel();
    _timelineSeek.dispose();
    _prevItemFocusNode.dispose();
    _prevChapterFocusNode.dispose();
    _skipBackFocusNode.dispose();
    _playPauseFocusNode.dispose();
    _skipForwardFocusNode.dispose();
    _nextChapterFocusNode.dispose();
    _nextItemFocusNode.dispose();
    _goToLiveFocusNode.dispose();
    _timelineFocusNode.dispose();
    _volumeFocusNode.dispose();
    for (final node in _trackControlFocusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _onChromeControllerChanged() {
    if (widget.chromeController?.contentStripVisible == false) {
      hideContentStrip();
    }
  }

  /// Move focus to the play/pause button.
  ///
  /// Raw mechanism: it does not decide whether focus *should* enter the chrome.
  /// A key that raises the chrome makes that decision with
  /// `eventRequestsFocusNavigation` before queueing a play/pause focus request
  /// on the chrome; internal hand-offs (the skip-marker button's
  /// ArrowDown, an item swap) are already inside a focus session.
  void requestPlayPauseFocus() {
    _playPauseFocusNode.requestFocus();
  }

  /// Hide content strip (called by parent when controls hide)
  void hideContentStrip() {
    if (_contentStripVisible) {
      setState(() {
        _contentStripVisible = false;
      });
      widget.onContentStripVisibilityChanged?.call(false);
    }
  }

  /// Dismiss content strip and restore focus (called by parent on BACK key)
  void dismissContentStrip() {
    if (!_contentStripVisible) return;
    _onContentStripNavigateUp();
  }

  /// Handle left navigation from first track control - go to volume (or last button on TV)
  void navigateFromTrackToVolume() {
    if (PlatformDetector.isTV()) {
      // On TV (no volume), go to last mounted button
      for (int i = _buttonFocusNodes.length - 1; i >= 0; i--) {
        if (_buttonFocusNodes[i].context != null) {
          _buttonFocusNodes[i].requestFocus();
          widget.onFocusActivity?.call();
          return;
        }
      }
      _playPauseFocusNode.requestFocus(); // fallback
    } else {
      _volumeFocusNode.requestFocus();
    }
    widget.onFocusActivity?.call();
  }

  void _onFocusChange(bool hasFocus) {
    if (hasFocus) {
      // The enclosing row's onFocusChange only fires when entering the row,
      // not when moving between its children. Track the actual focused action.
      for (final node in [..._buttonFocusNodes, ..._trackControlFocusNodes, _volumeFocusNode]) {
        if (node.hasFocus) {
          _lastFocusedButtonNode = node;
          break;
        }
      }
      widget.onFocusActivity?.call();
    } else {
      // Reset progressive seek state when timeline loses focus
      _timelineSeek.flush();
      _resetSeekState();
    }
  }

  /// Track the last focused button node for returning from content strip
  void _onButtonRowFocusChange(bool hasFocus) {
    if (hasFocus) {
      widget.onFocusActivity?.call();
      // Find which button or track control has focus
      for (final node in _buttonFocusNodes) {
        if (node.hasFocus) {
          _lastFocusedButtonNode = node;
          return;
        }
      }
      for (final node in _trackControlFocusNodes) {
        if (node.hasFocus) {
          _lastFocusedButtonNode = node;
          return;
        }
      }
      if (_volumeFocusNode.hasFocus) {
        _lastFocusedButtonNode = _volumeFocusNode;
      }
    }
  }

  void _showContentStrip() {
    if (!widget.useDpadNavigation || !_hasStripContent) return;
    if (_contentStripVisible) {
      // Already visible - focus into it
      _contentStripKey.currentState?.requestInitialFocus();
      return;
    }

    setState(() {
      _contentStripVisible = true;
    });
    widget.onContentStripVisibilityChanged?.call(true);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _contentStripKey.currentState?.requestInitialFocus();
    });
  }

  void _onContentStripNavigateUp() {
    // Hide content strip and show normal controls again
    setState(() {
      _contentStripVisible = false;
    });
    widget.onContentStripVisibilityChanged?.call(false);

    // Return focus to the last focused button (or play/pause as fallback)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final target = _lastFocusedButtonNode;
      if (target != null && target.context != null) {
        target.requestFocus();
      } else {
        _playPauseFocusNode.requestFocus();
      }
      widget.onFocusActivity?.call();
    });
  }

  /// Handle directional navigation for bottom control row.
  ///
  /// Returns [KeyEventResult.handled] if the key was processed,
  /// [KeyEventResult.ignored] otherwise.
  /// UP returns to the timeline; DOWN enters the options dock.
  KeyEventResult _handleDirectionalNavigation(KeyEvent event, {FocusNode? leftTarget, FocusNode? rightTarget}) {
    if (!event.isActionable) {
      return KeyEventResult.ignored;
    }

    final key = event.logicalKey;

    if (key == LogicalKeyboardKey.arrowLeft) {
      leftTarget?.requestFocus();
      widget.onFocusActivity?.call();
      return KeyEventResult.handled;
    }

    if (key == LogicalKeyboardKey.arrowRight) {
      rightTarget?.requestFocus();
      widget.onFocusActivity?.call();
      return KeyEventResult.handled;
    }

    if (key == LogicalKeyboardKey.arrowUp) {
      if (_timelineFocusNode.context != null) {
        _timelineFocusNode.requestFocus();
      } else {
        widget.onHideControls?.call();
      }
      widget.onFocusActivity?.call();
      return KeyEventResult.handled;
    }

    if (key == LogicalKeyboardKey.arrowDown) {
      if (_trackControlFocusNodes.isNotEmpty) {
        _trackControlFocusNodes.first.requestFocus();
        widget.onFocusActivity?.call();
      }
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  /// Handle key events for horizontal button navigation
  KeyEventResult _handleButtonKeyEvent(FocusNode node, KeyEvent event, int index) {
    // Find nearest mounted left neighbor
    FocusNode? leftTarget;
    for (int i = index - 1; i >= 0; i--) {
      if (_buttonFocusNodes[i].context != null) {
        leftTarget = _buttonFocusNodes[i];
        break;
      }
    }

    // Find nearest mounted right neighbor, falling through to volume/track controls
    FocusNode? rightTarget;
    for (int i = index + 1; i < _buttonFocusNodes.length; i++) {
      if (_buttonFocusNodes[i].context != null) {
        rightTarget = _buttonFocusNodes[i];
        break;
      }
    }
    if (!PlatformDetector.isTV() || PlatformDetector.isDesktopOS()) rightTarget ??= _volumeFocusNode;

    return _handleDirectionalNavigation(event, leftTarget: leftTarget, rightTarget: rightTarget);
  }

  /// Handle key events for volume control navigation
  KeyEventResult _handleVolumeKeyEvent(FocusNode _, KeyEvent event) {
    FocusNode? leftTarget;
    for (final candidate in _buttonFocusNodes.reversed) {
      if (candidate.context != null) {
        leftTarget = candidate;
        break;
      }
    }
    return _handleDirectionalNavigation(
      event,
      leftTarget: leftTarget,
      rightTarget: _trackControlFocusNodes.isNotEmpty ? _trackControlFocusNodes.first : null,
    );
  }

  void _resetSeekState({bool keepPreview = false}) {
    _seekDirection = null;
    _seekRepeatCount = 0;
    if (keepPreview) return;
    _keyRepeatThumbnailTimer?.cancel();
    _keyRepeatThumbnailTimer = null;
    if (_showKeyRepeatThumbnail) {
      setState(() => _showKeyRepeatThumbnail = false);
    }
  }

  /// Show the timeline preview thumbnail during sustained key-repeat seeking.
  /// Arms a short timer that hides the thumbnail once repeats stop.
  void _triggerKeyRepeatThumbnail() {
    if (!_showKeyRepeatThumbnail) {
      setState(() => _showKeyRepeatThumbnail = true);
    }
    _keyRepeatThumbnailTimer?.cancel();
    _keyRepeatThumbnailTimer = Timer(_tvVod ? const Duration(milliseconds: 900) : _keyRepeatThumbnailTimeout, () {
      if (!mounted) return;
      setState(() => _showKeyRepeatThumbnail = false);
    });
  }

  /// Handle key events for timeline navigation
  KeyEventResult _handleTimelineKeyEvent(FocusNode _, KeyEvent event) {
    final key = event.logicalKey;

    // Handle key release: commit the accumulated scrub target with a single
    // seek (a no-op when nothing is pending) and reset progressive seek state.
    if (event is KeyUpEvent) {
      if (key == LogicalKeyboardKey.arrowLeft || key == LogicalKeyboardKey.arrowRight) {
        _timelineSeek.flush();
        _resetSeekState(keepPreview: _tvVod);
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }

    if (!event.isActionable) {
      return KeyEventResult.ignored;
    }

    final duration = widget.player.state.duration;

    // UP arrow - hide controls and reset seek state
    if (key == LogicalKeyboardKey.arrowUp) {
      _timelineSeek.flush();
      _resetSeekState();
      widget.onHideControls?.call();
      return KeyEventResult.handled;
    }

    // DOWN arrow - move focus to play/pause button and reset seek state
    if (key == LogicalKeyboardKey.arrowDown) {
      _timelineSeek.flush();
      _resetSeekState();
      _playPauseFocusNode.requestFocus();
      widget.onFocusActivity?.call();
      return KeyEventResult.handled;
    }

    // LEFT/RIGHT for smooth scrubbing with progressive acceleration
    if (key == LogicalKeyboardKey.arrowLeft || key == LogicalKeyboardKey.arrowRight) {
      // Ignore seeking if user cannot control
      if (!_canControl) return KeyEventResult.handled;

      // Track direction change - reset if direction changes
      if (_seekDirection != key) {
        _seekDirection = key;
        _seekRepeatCount = 0;
      }
      if (event is KeyRepeatEvent) {
        _seekRepeatCount++;
        if (!_tvVod) _triggerKeyRepeatThumbnail();
      }

      final isForward = key == LogicalKeyboardKey.arrowRight;
      final effectiveMultiplier = event is KeyRepeatEvent ? steppedSeekMultiplier(_seekRepeatCount) : 1.0;

      // Live TV: relative epoch-based seeking via the parent accumulator, which
      // coalesces a rapid/held burst into one transcode re-open. The
      // acceleration multiplier still grows the per-press step; the accumulator
      // sums them.
      if (_isLive && widget.onLiveSeekBy != null) {
        final stepSeconds = (widget.seekTimeSmall * effectiveMultiplier).clamp(1, 300).round();
        widget.onLiveSeekBy!(isForward ? stepSeconds : -stepSeconds);
        widget.onFocusActivity?.call();
        return KeyEventResult.handled;
      }

      if (duration.inMilliseconds <= 0) return KeyEventResult.handled;

      final baseStepMs = widget.seekTimeSmall * 1000;
      final stepMs = (baseStepMs * effectiveMultiplier).clamp(500, 120_000).toInt();
      final step = Duration(milliseconds: stepMs);

      _timelineSeek.seekBy(isForward ? step : -step);
      if (_tvVod) _triggerKeyRepeatThumbnail();

      // Move only the preview while the key is held; commit a single seek once
      // the burst pauses (debounce) or the key is released. Firing a real seek
      // per key-repeat floods a direct/progressive stream with overlapping range
      // requests and wedges low-power devices (e.g. Fire TV Stick) in BUFFERING.
      // The player's `buffering` flag lags the key-repeat rate, so it can't gate
      // this reliably — coalescing unconditionally matches the existing transcode
      // path and cannot flood regardless of hardware.
      widget.onFocusActivity?.call();
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: !_cinematicInfoOpen,
      maintainState: true,
      child: Column(
        children: [
          // Top bar with back button and title (always visible)
          Padding(
            padding: EdgeInsetsDirectional.only(end: _tvDrawerOpen ? tvPlayerDrawerWidth(context) : 0),
            child: _buildTopBar(context),
          ),
          FirstFrameGuard(
            hasFirstFrame: widget.hasFirstFrame,
            placeholder: const Expanded(child: SizedBox.shrink()),
            builder: (context) => Expanded(
              child: Column(
                children: [
                  const Spacer(),
                  // When content strip is visible, hide the normal controls (like mobile)
                  if (!_contentStripVisible && !_tvShelfOpen)
                    _absorbMissedClicks(
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          _buildBottomControlsContent(context, hasFrame: true),
                          // Down arrow hint when strip content is available
                          if (!PlatformDetector.isTV() && widget.useDpadNavigation && _hasStripContent)
                            const ContentStripHint(Symbols.keyboard_arrow_down_rounded),
                        ],
                      ),
                    ),
                  // Content strip (TV/dpad only) — replaces normal controls
                  if (_contentStripVisible && widget.useDpadNavigation)
                    _absorbMissedClicks(
                      ContentStripPanel(
                        padding: const EdgeInsets.only(left: 8, right: 8, bottom: 8, top: 32),
                        chevron: Symbols.keyboard_arrow_up_rounded,
                        child: ContentStrip(
                          key: _contentStripKey,
                          player: widget.player,
                          chapters: widget.chapters,
                          serverId: widget.serverId,
                          canControl: _canControl,
                          showQueueTab: widget.showQueueTab,
                          onQueueItemSelected: widget.onQueueItemSelected,
                          onSeekRequested: widget.onSeekRequested,
                          onSeekCompleted: widget.onSeekCompleted,
                          useFocusNavigation: true,
                          onNavigateUp: _onContentStripNavigateUp,
                          onFocusActivity: widget.onFocusActivity,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// A bar is chrome, not video. The controls overlay behind it treats every
  /// tap no control claims as a click on the video — play/pause, fullscreen on
  /// a double click, or hiding the chrome — so a click that misses a button or
  /// the seek bar by a few pixels would act on playback. This claims
  /// those taps without acting on them; the bar's own controls sit deeper in
  /// the hit-test path and still win the gesture arena.
  Widget _absorbMissedClicks(Widget bar) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    excludeFromSemantics: true,
    // ignore: no-empty-block - claims taps that miss every control in the bar
    onTap: () {},
    child: bar,
  );

  Widget _buildTopBar(BuildContext _) {
    // Use global fullscreen state for padding
    return ListenableBuilder(
      listenable: FullscreenStateManager(),
      builder: (context, _) {
        // On macOS the traffic lights need clearing in normal mode; they auto-hide in fullscreen.
        final leftPadding = Platform.isMacOS ? DesktopWindowPadding.macOSLeftCurrent : 0.0;

        return _buildTopBarContent(context, leftPadding);
      },
    );
  }

  Widget _buildTopBarContent(BuildContext context, double leftPadding) {
    final inset = _tvVod
        ? _tvInset(context)
        : PlatformDetector.isTV()
        ? 32.0
        : 20.0;
    final topBar = Padding(
      padding: .only(
        left: leftPadding + inset,
        right: inset,
        top: _tvVod ? tvVideoTop(context, widget.videoAspectRatio) : 16,
        bottom: 8,
      ),
      child: Row(
        children: [
          Expanded(
            child: VideoControlsHeader(
              playbackMethodLabel: widget.playbackMethodLabel,
              metadata: widget.metadata,
              style: Platform.isMacOS ? VideoHeaderStyle.singleLine : VideoHeaderStyle.multiLine,
              onBack: widget.onBack,
              onCancelAutoHide: widget.onCancelAutoHide,
              onStartAutoHide: widget.onStartAutoHide,
              showClock: !PlatformDetector.isTV() || _isLive,
              compactTvPlayback: _tvVod,
            ),
          ),
          if (PlatformDetector.isTV() && !_isLive && !_tvDrawerOpen)
            FinishTimeBuilder(
              player: widget.player,
              previewPosition: _timelineSeek.pendingPosition,
              builder: (context, finish) => finish == null
                  ? const SizedBox.shrink()
                  : Padding(
                      key: const ValueKey('player_finish_time'),
                      padding: const EdgeInsetsDirectional.only(start: 12),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.schedule_rounded, size: 16, color: Colors.white70),
                          const SizedBox(width: 8),
                          Text(
                            t.videoControls.endsAt(
                              time: formatClockTime(finish, is24Hour: MediaQuery.alwaysUse24HourFormatOf(context)),
                            ),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16 * tvPlaybackScale(context),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          if (_isLive && (widget.captureBuffer == null || widget.isAtLiveEdge)) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: const BoxDecoration(color: Colors.red, borderRadius: BorderRadius.all(Radius.circular(4))),
              child: Text(
                t.liveTv.live,
                style: const TextStyle(color: Colors.white, fontWeight: .bold, fontSize: 12),
              ),
            ),
          ],
        ],
      ),
    );

    return DesktopAppBarHelper.wrapWithGestureDetector(
      _absorbMissedClicks(
        PlatformDetector.isTV() && !_tvVod
            ? DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xb3000000), Color(0x00000000)],
                  ),
                ),
                child: topBar,
              )
            : topBar,
      ),
      opaque: true,
    );
  }

  Widget _buildBottomControlsContent(BuildContext context, {required bool hasFrame}) {
    final canInteract = _canControl && hasFrame;
    if (_tvVod) {
      final inset = _tvInset(context);
      return Padding(
        key: const ValueKey('tv_player_playback_dock'),
        padding: EdgeInsets.fromLTRB(inset, 0, inset, tvDockBottom(context)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.only(end: _tvDrawerOpen ? tvPlayerDrawerWidth(context) : 0),
              child: Column(
                children: [
                  _buildVodTimeline(enabled: canInteract),
                  if (_timelineSeek.pendingPosition != null) _buildSeekSummary(),
                ],
              ),
            ),
            SizedBox(height: 8 * tvPlaybackScale(context)),
            _buildTvTransport(),
            SizedBox(height: 6 * tvPlaybackScale(context)),
            Visibility(
              visible: !_tvDrawerOpen,
              maintainSize: true,
              maintainAnimation: true,
              maintainState: true,
              child: _buildToolsRow(),
            ),
          ],
        ),
      );
    }
    return Padding(
      padding: EdgeInsets.fromLTRB(PlatformDetector.isTV() ? 32 : 20, 8, PlatformDetector.isTV() ? 32 : 20, 20),
      child: PlayerChromePanel(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: PlatformDetector.isTV() ? 4 : 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_isLive && widget.captureBuffer != null) ...[
              LiveTimelineBar(
                player: widget.player,
                captureBuffer: widget.captureBuffer!,
                epochForPosition: widget.liveEpochForPosition!,
                isAtLiveEdge: widget.isAtLiveEdge,
                onSeekEnd: widget.onLiveSeek,
                horizontalLayout: true,
                focusNode: _timelineFocusNode,
                onKeyEvent: _handleTimelineKeyEvent,
                onFocusChange: _onFocusChange,
                enabled: canInteract,
              ),
            ] else if (!_isLive)
              _buildVodTimeline(enabled: canInteract),
            Focus(
              onFocusChange: _onButtonRowFocusChange,
              skipTraversal: true,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      if (PlatformDetector.isTV()) const Spacer(),
                      if (!_isLive) ...[
                        if (!PlatformDetector.isTV() || widget.onPrevious != null)
                          Opacity(
                            opacity: _canControl ? 1.0 : 0.5,
                            child: _buildFocusableButton(
                              focusNode: _prevItemFocusNode,
                              index: 0,
                              icon: Symbols.skip_previous_rounded,
                              color: widget.onPrevious != null && _canControl ? Colors.white : Colors.white54,
                              onPressed: _canControl ? widget.onPrevious : null,
                              semanticLabel: t.videoControls.previousButton,
                            ),
                          ),
                        // Previous chapter (also on desktop TV layout: the
                        // drawer is a poor substitute for a mouse user)
                        if (!PlatformDetector.isTV() || PlatformDetector.isDesktopOS())
                          StreamBuilder<String?>(
                            stream: _previousChapterLabelStream,
                            initialData: _getPreviousChapterLabel(widget.player.state.position),
                            builder: (context, prevLabelSnapshot) {
                              return Opacity(
                                opacity: _canControl ? 1.0 : 0.5,
                                child: _buildFocusableButton(
                                  focusNode: _prevChapterFocusNode,
                                  index: 1,
                                  icon: Symbols.fast_rewind_rounded,
                                  color: widget.chapters.isNotEmpty && _canControl ? Colors.white : Colors.white54,
                                  onPressed: _canControl && widget.chapters.isNotEmpty
                                      ? widget.onSeekToPreviousChapter
                                      : null,
                                  semanticLabel: t.videoControls.previousChapterButton,
                                  tooltip: prevLabelSnapshot.data,
                                ),
                              );
                            },
                          ),
                      ],
                      if (!_isLive || widget.captureBuffer != null) ...[
                        // Skip backward
                        Opacity(
                          opacity: _canControl ? 1.0 : 0.5,
                          child: _buildFocusableButton(
                            focusNode: _skipBackFocusNode,
                            index: 2,
                            icon: widget.getReplayIcon(widget.seekTimeSmall),
                            onPressed: _canControl ? widget.onSeekBackward : null,
                            semanticLabel: t.videoControls.seekBackwardButton(seconds: widget.seekTimeSmall),
                          ),
                        ),
                      ],
                      // Play/Pause
                      Opacity(
                        opacity: _canControl ? 1.0 : 0.5,
                        child: PlayPauseStreamBuilder(
                          player: widget.player,
                          builder: (context, isPlaying) {
                            return _buildFocusableButton(
                              focusNode: _playPauseFocusNode,
                              index: 3,
                              icon: isPlaying ? Symbols.pause_rounded : Symbols.play_arrow_rounded,
                              iconSize: 32,
                              onPressed: _canControl ? widget.onPlayPause : null,
                              semanticLabel: isPlaying ? t.videoControls.pauseButton : t.videoControls.playButton,
                            );
                          },
                        ),
                      ),
                      if (!_isLive || widget.captureBuffer != null) ...[
                        // Skip forward
                        Opacity(
                          opacity: _canControl ? 1.0 : 0.5,
                          child: _buildFocusableButton(
                            focusNode: _skipForwardFocusNode,
                            index: 4,
                            icon: widget.getForwardIcon(widget.seekTimeSmall),
                            onPressed: _canControl ? widget.onSeekForward : null,
                            semanticLabel: t.videoControls.seekForwardButton(seconds: widget.seekTimeSmall),
                          ),
                        ),
                      ],
                      if (!_isLive) ...[
                        // Next chapter
                        if (!PlatformDetector.isTV() || PlatformDetector.isDesktopOS())
                          StreamBuilder<String?>(
                            stream: _nextChapterLabelStream,
                            initialData: _getNextChapterLabel(widget.player.state.position),
                            builder: (context, nextLabelSnapshot) {
                              return Opacity(
                                opacity: _canControl ? 1.0 : 0.5,
                                child: _buildFocusableButton(
                                  focusNode: _nextChapterFocusNode,
                                  index: 5,
                                  icon: Symbols.fast_forward_rounded,
                                  color: widget.chapters.isNotEmpty && _canControl ? Colors.white : Colors.white54,
                                  onPressed: _canControl && widget.chapters.isNotEmpty
                                      ? widget.onSeekToNextChapter
                                      : null,
                                  semanticLabel: t.videoControls.nextChapterButton,
                                  tooltip: nextLabelSnapshot.data,
                                ),
                              );
                            },
                          ),
                        // Next item
                        if (!PlatformDetector.isTV() || widget.onNext != null)
                          Opacity(
                            opacity: _canControl ? 1.0 : 0.5,
                            child: _buildFocusableButton(
                              focusNode: _nextItemFocusNode,
                              index: 6,
                              icon: Symbols.skip_next_rounded,
                              color: widget.onNext != null && _canControl ? Colors.white : Colors.white54,
                              onPressed: _canControl ? widget.onNext : null,
                              semanticLabel: t.videoControls.nextButton,
                            ),
                          ),
                      ],
                      // Live TV: Go to Live, only while time-shifted behind the live
                      // edge. A labelled pill, since no glyph names this action and
                      // a tooltip never shows under D-pad focus. It takes the slot
                      // VOD gives the finish time, so a long translation ellipsizes
                      // instead of overflowing the row.
                      // VOD: finish time, faded when too narrow.
                      if (_isLive)
                        Expanded(
                          child: widget.captureBuffer != null && !widget.isAtLiveEdge && widget.onJumpToLive != null
                              ? Align(
                                  alignment: AlignmentDirectional.centerStart,
                                  child: _buildFocusableButton(
                                    focusNode: _goToLiveFocusNode,
                                    index: 7,
                                    icon: Symbols.fiber_manual_record_rounded,
                                    iconSize: 12,
                                    label: t.liveTv.goToLive,
                                    onPressed: _canControl ? widget.onJumpToLive : null,
                                    semanticLabel: t.liveTv.goToLive,
                                  ),
                                )
                              : const SizedBox.shrink(),
                        )
                      else
                        Expanded(
                          child: FinishTimeBuilder(
                            player: widget.player,
                            builder: (context, finishTime) {
                              if (finishTime == null || PlatformDetector.isTV()) return const SizedBox.shrink();

                              final text = t.videoControls.endsAt(
                                time: formatClockTime(
                                  finishTime,
                                  is24Hour: MediaQuery.alwaysUse24HourFormatOf(context),
                                ),
                              );
                              const style = TextStyle(color: Colors.white70, fontSize: 13);

                              return Padding(
                                padding: const EdgeInsets.only(left: 8),
                                child: Text(text, style: style, maxLines: 1, softWrap: false, overflow: .fade),
                              );
                            },
                          ),
                        ),
                      // Volume control (hidden on remote TVs — hardware handles
                      // volume; desktop keeps the slider for mouse/keyboard).
                      if (!PlatformDetector.isTV() || PlatformDetector.isDesktopOS()) ...[
                        VolumeControl(
                          volumeController: widget.volumeController,
                          focusNode: _volumeFocusNode,
                          onKeyEvent: _handleVolumeKeyEvent,
                          onFocusChange: _onFocusChange,
                          onFocusActivity: widget.onFocusActivity,
                        ),
                        const SizedBox(width: 16),
                      ],
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: PlatformDetector.isTV() ? 4 : 9),
                    child: const Divider(height: 1, color: Color(0x18ffffff)),
                  ),
                  _buildToolsRow(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  double _tvInset(BuildContext context) => MediaQuery.sizeOf(context).width * (.045 + tvPlaybackMargin);

  Widget _buildVodTimeline({required bool enabled}) => VideoTimelineBar(
    player: widget.player,
    chapters: widget.chapters,
    chaptersLoaded: widget.chaptersLoaded,
    showChapterMarkersOnTimeline: widget.showChapterMarkersOnTimeline,
    onSeek: widget.onSeek,
    onSeekEnd: widget.onSeekEnd,
    onScrubStart: widget.onScrubStart,
    onScrubEnd: widget.onScrubEnd,
    focusNode: _timelineFocusNode,
    onKeyEvent: _handleTimelineKeyEvent,
    onFocusChange: _onFocusChange,
    enabled: enabled,
    thumbnailDataBuilder: _maskPreview ? null : widget.thumbnailDataBuilder,
    chapterServerId: widget.metadata.serverId,
    hideChapterDetails: _maskPreview,
    showKeyRepeatThumbnail: _showKeyRepeatThumbnail,
    previewPosition: _timelineSeek.pendingPosition,
  );

  Widget _buildToolsRow() => LayoutBuilder(
    builder: (context, bounds) => SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: bounds.maxWidth),
        child: Align(
          alignment: PlatformDetector.isTV() ? Alignment.center : Alignment.centerLeft,
          child: _buildTrackControls(),
        ),
      ),
    ),
  );

  Widget _buildTrackControls() => TrackChapterControls(
    player: widget.player,
    chapters: widget.chapters,
    chaptersLoaded: widget.chaptersLoaded,
    trackControlsState: _trackControlsState,
    onSeekRequested: widget.onSeekRequested,
    onSeekCompleted: widget.onSeekCompleted,
    focusNodes: _trackControlFocusNodes,
    onFocusChange: _onFocusChange,
    onNavigateLeft: PlatformDetector.isTV() ? () {} : navigateFromTrackToVolume,
    onNavigateUp: () {
      _playPauseFocusNode.requestFocus();
      widget.onFocusActivity?.call();
    },
    onNavigateDown: _showContentStrip,
    showLabels: true,
    playbackMethodLabel: widget.playbackMethodLabel,
    onTvDrawerChanged: (open) {
      if (mounted) setState(() => _tvDrawerOpen = open);
    },
    onTvShelfChanged: (visible) {
      if (mounted) setState(() => _tvShelfOpen = visible);
    },
    onCinematicInfoVisibilityChanged: PlatformDetector.isTV()
        ? (visible) {
            if (mounted) setState(() => _cinematicInfoOpen = visible);
          }
        : null,
  );

  Widget _buildTvTransport() => Row(
    spacing: 12 * tvPlaybackScale(context),
    mainAxisAlignment: MainAxisAlignment.center,
    textDirection: TextDirection.ltr,
    children: [
      // Match the episode slots so a missing neighbor cannot move Play.
      if (_canControl && !_tvDrawerOpen && (widget.onPrevious != null || widget.onNext != null))
        SizedBox(
          width: 56 * tvPlaybackScale(context),
          child: widget.onPrevious == null
              ? null
              : _buildFocusableButton(
                  focusNode: _prevItemFocusNode,
                  index: 0,
                  icon: Symbols.skip_previous_rounded,
                  onPressed: _canControl ? widget.onPrevious : null,
                  semanticLabel: t.videoControls.previousButton,
                ),
        ),
      _buildFocusableButton(
        focusNode: _skipBackFocusNode,
        index: 2,
        icon: widget.getReplayIcon(widget.seekTimeSmall),
        onPressed: _canControl ? widget.onSeekBackward : null,
        semanticLabel: t.videoControls.seekBackwardButton(seconds: widget.seekTimeSmall),
      ),
      PlayPauseStreamBuilder(
        player: widget.player,
        builder: (context, playing) => _buildFocusableButton(
          focusNode: _playPauseFocusNode,
          index: 3,
          icon: playing ? Symbols.pause_rounded : Symbols.play_arrow_rounded,
          iconSize: 32,
          onPressed: _canControl ? widget.onPlayPause : null,
          semanticLabel: playing ? t.videoControls.pauseButton : t.videoControls.playButton,
        ),
      ),
      _buildFocusableButton(
        focusNode: _skipForwardFocusNode,
        index: 4,
        icon: widget.getForwardIcon(widget.seekTimeSmall),
        onPressed: _canControl ? widget.onSeekForward : null,
        semanticLabel: t.videoControls.seekForwardButton(seconds: widget.seekTimeSmall),
      ),
      if (_canControl && !_tvDrawerOpen && (widget.onNext != null || widget.onPrevious != null))
        SizedBox(
          width: 56 * tvPlaybackScale(context),
          child: widget.onNext == null
              ? null
              : _buildFocusableButton(
                  focusNode: _nextItemFocusNode,
                  index: 6,
                  icon: Symbols.skip_next_rounded,
                  onPressed: _canControl ? widget.onNext : null,
                  semanticLabel: t.videoControls.nextButton,
                ),
        ),
    ],
  );

  Widget _buildSeekSummary() {
    final target = _timelineSeek.pendingPosition!;
    final delta = target - widget.player.state.position;
    final chapterIndex = MediaChapter.indexAtPosition(target, widget.chapters);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(
            delta.isNegative ? Icons.fast_rewind_rounded : Icons.fast_forward_rounded,
            size: 18,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 8),
          Text(
            '${delta.isNegative ? '−' : '+'}${formatDurationTimestamp(delta.abs())}',
            key: const ValueKey('player_seek_delta'),
            style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              chapterIndex == null || _maskPreview || (_tvVod && _showKeyRepeatThumbnail)
                  ? t.lurokaPlayerDesign.seeking
                  : widget.chapters[chapterIndex].label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  String? _getNextChapterLabel(Duration position) {
    final index = MediaChapter.seekTargetIndex(position, widget.chapters, forward: true);
    return index == null ? null : widget.chapters[index].label;
  }

  /// Returns the label of the previous chapter the user would seek to, or null.
  String? _getPreviousChapterLabel(Duration position) {
    final index = MediaChapter.seekTargetIndex(position, widget.chapters, forward: false);
    return index == null ? null : widget.chapters[index].label;
  }

  Widget _buildFocusableButton({
    required FocusNode focusNode,
    required int index,
    required IconData icon,
    required VoidCallback? onPressed,
    required String semanticLabel,
    Color color = Colors.white,
    double iconSize = 24,
    String? tooltip,
    String? label,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: _tvVod ? 2 : 3),
      child: VideoControlButton(
        icon: icon,
        iconSize: _tvVod ? (index == 3 ? 34 : 27) * tvPlaybackScale(context) : iconSize,
        color: color,
        tooltip: tooltip,
        label: label,
        semanticLabel: semanticLabel,
        focusNode: focusNode,
        onKeyEvent: (node, event) => _handleButtonKeyEvent(node, event, index),
        onFocusChange: _onFocusChange,
        onPressed: onPressed,
        emphasized: index == 3,
        compact: _tvVod,
      ),
    );
  }
}
