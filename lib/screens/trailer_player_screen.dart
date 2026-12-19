import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:provider/provider.dart';
import '../mpv/mpv.dart';
import '../models/catalog/catalog_item.dart';
import '../services/playback_coordinator.dart';
import '../services/screen_time_service.dart';
import '../services/kids_profile_service.dart';
import '../i18n/strings.g.dart';
import '../focus/key_event_utils.dart';
import '../focus/input_mode_tracker.dart';
import '../widgets/overlay_sheet.dart';
import '../widgets/optimized_media_image.dart';
import '../widgets/trailer_embed.dart';
import '../utils/platform_detector.dart';
import '../utils/app_logger.dart';
import '../utils/dialogs.dart';
import '../utils/formatters.dart';
import '../utils/trailer_urls.dart';

/// A short-lived preview session: no server reporting, scrobbling, queue,
/// next-episode automation or parent-title watched-state mutations.
class TrailerPlayerScreen extends StatefulWidget {
  const TrailerPlayerScreen({
    super.key,
    required this.url,
    required this.title,
    this.artwork,
    this.alternatives = const [],
    this.playerFactory,
  });
  factory TrailerPlayerScreen.catalog(CatalogItem item) {
    final image = item.backdropFor(960) ?? item.posterFor(500);
    return TrailerPlayerScreen(
      url: item.trailerUrl!.trim(),
      title: item.title,
      alternatives: item.alternateTrailerUrls,
      artwork: image == null
          ? null
          : OptimizedMediaImage.thumb(imagePath: image, errorWidget: (_, _, _) => const SizedBox.shrink()),
    );
  }

  final String url, title;
  final Widget? artwork;
  final List<String> alternatives;

  /// Allows lifecycle tests to exercise a real successful preview session.
  final Player Function()? playerFactory;
  @override
  State<TrailerPlayerScreen> createState() => _TrailerPlayerScreenState();
}

class _TrailerPlayerScreenState extends State<TrailerPlayerScreen> {
  late final _urls = trailerCandidates([widget.url, ...widget.alternatives]);
  int _index = 0;
  int _attempt = 0;

  void _select(int index) => setState(() {
    _index = index;
    _attempt++;
  });

  @override
  Widget build(BuildContext context) => _TrailerAttempt(
    key: ValueKey(_attempt),
    url: _urls.isEmpty ? '' : _urls[_index],
    title: widget.title,
    artwork: widget.artwork,
    playerFactory: widget.playerFactory,
    next: _index < 2 && _index + 1 < _urls.length ? () => _select(_index + 1) : null,
    retry: _urls.isEmpty ? null : () => _select(0),
    alternate: _index > 0,
  );
}

class _TrailerAttempt extends StatefulWidget {
  const _TrailerAttempt({
    super.key,
    required this.url,
    required this.title,
    required this.artwork,
    required this.playerFactory,
    required this.next,
    required this.retry,
    required this.alternate,
  });
  final String url, title;
  final Widget? artwork;
  final Player Function()? playerFactory;
  final VoidCallback? next, retry;
  final bool alternate;

  @override
  State<_TrailerAttempt> createState() => _TrailerAttemptState();
}

class _TrailerAttemptState extends State<_TrailerAttempt> with WidgetsBindingObserver {
  Player? _player;
  bool _failed = false;
  bool _ready = false;
  bool _closed = false;
  bool _foreground = true;
  bool _wakelockHeld = false;
  bool _surfaceReady = false;
  bool _embeddedOpen = false;
  bool _webOpen = false;
  bool _embeddedAttempted = false;
  bool _switchingToEmbedded = false;
  String? _youtubeKey;
  Future<void>? _nativeRetirement;
  final _firstFrame = ValueNotifier(false);
  Future<void>? _retirement;
  final _subscriptions = <StreamSubscription<dynamic>>[];
  Timer? _openTimeout;
  Timer? _controlsTimer;
  bool _controlsVisible = true;
  bool _playing = false;
  Future<bool>? _exitPrompt;
  bool _resumeOnCancel = false;
  final _embed = GlobalKey<TrailerEmbedState>();
  final _webTime = ValueNotifier((Duration.zero, Duration.zero));
  double? _scrubMs;
  LogicalKeyboardKey? _wakeKey;
  final _keyboardFocus = FocusNode(debugLabel: 'trailer_keyboard');
  final _playFocus = FocusNode(debugLabel: 'trailer_play');
  ScreenTimeService? _screenTime;
  ScreenTimeLease? _screenTimeLease;
  late final Future<void> Function() _shutdown = _stop;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    PlaybackCoordinator.instance.registerVideoSession(
      shutdown: _shutdown,
      stopAndExit: () async {
        if (mounted) _finish();
        await _stop();
        return true;
      },
      pauseForRestriction: () async {
        _resumeOnCancel = false;
        if (_embeddedOpen || _webOpen) {
          await _stop();
        } else {
          await _player?.pause();
        }
      },
      playerState: () => _player?.state,
    );
    unawaited(_start());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _screenTime ??= context.read<ScreenTimeService?>();
  }

  void _updateScreenTime(bool playing) {
    if (playing && !_closed) {
      _screenTimeLease ??= _screenTime?.acquireLease();
    } else {
      final lease = _screenTimeLease;
      _screenTimeLease = null;
      if (lease != null) unawaited(lease.close());
    }
  }

  Future<void> _start() async {
    var stage = 'resolve';
    try {
      await PlaybackCoordinator.instance.claimVideo();
      if (_closed) return;
      var url = widget.url;
      if (url.isEmpty) throw const FormatException('Invalid preview');
      String? audioUrl;
      Map<String, String>? headers;
      final key = youtubeTrailerKey(url);
      final appleTV = defaultTargetPlatform == TargetPlatform.iOS && TvDetectionService.isAppleTVSync();
      if (key != null &&
          !appleTV &&
          defaultTargetPlatform != TargetPlatform.android &&
          defaultTargetPlatform != TargetPlatform.linux) {
        _youtubeKey = key;
        _embeddedAttempted = true;
        setState(() => _webOpen = true);
        _openTimeout = Timer(const Duration(seconds: 12), _fail);
        return;
      }
      if (key != null && (appleTV || defaultTargetPlatform == TargetPlatform.android)) {
        _youtubeKey = key;
        // tvOS has no WebView fallback. Resolve each alternate natively.
        _embeddedAttempted = appleTV;
        if (widget.alternate && !appleTV) {
          await _openEmbedded();
          return;
        }
        // Share one deadline across resolution and first frame. Otherwise a
        // slow lookup is followed by a second full wait on a stalled stream.
        _openTimeout = Timer(Duration(seconds: appleTV ? 14 : 6), _handlePlaybackFailure);
        final resolved = await const MethodChannel(
          'com.luroka/trailers',
        ).invokeMapMethod<String, dynamic>('resolve', {'key': key}).timeout(Duration(seconds: appleTV ? 9 : 4));
        url = resolved!['url'] as String;
        audioUrl = resolved['audioUrl'] as String?;
        headers = (resolved['headers'] as Map?)?.cast<String, String>();
      }
      if (_closed || _switchingToEmbedded) return;
      stage = 'initialize';
      final player = widget.playerFactory?.call() ?? Player();
      _player = player;
      _subscriptions.add(
        player.streams.playing.listen((playing) {
          if (_closed || _switchingToEmbedded) return;
          _updateScreenTime(playing);
          if (_playing != playing) setState(() => _playing = playing);
          if (playing && _exitPrompt != null) {
            unawaited(_setPlaying(false));
            return;
          }
          if (playing) {
            _scheduleControlsHide();
          } else {
            _showControls();
          }
        }),
      );
      _subscriptions.add(
        player.streams.error.listen((error) {
          appLogger.w('Trailer preview player error: ${error.cause ?? 'native-player'}');
          _handlePlaybackFailure();
        }),
      );
      _subscriptions.add(
        player.streams.completed.listen((completed) {
          if (completed && mounted && !_closed && !_switchingToEmbedded) _finish();
        }),
      );
      _subscriptions.add(
        player.streams.playbackRestart.listen((_) {
          _openTimeout?.cancel();
          if (mounted && !_closed && !_switchingToEmbedded) {
            _firstFrame.value = true;
            setState(() => _ready = true);
            _playing = player.state.playing;
            _scheduleControlsHide();
          }
        }),
      );
      _openTimeout ??= Timer(const Duration(seconds: 10), _handlePlaybackFailure);
      if (!await player.requestAudioFocus()) throw StateError('Audio focus unavailable');
      if (_closed || _switchingToEmbedded) return;
      setState(() => _surfaceReady = true);
      await WakelockPlus.enable();
      _wakelockHeld = true;
      if (_closed || _switchingToEmbedded) {
        await WakelockPlus.disable();
        _wakelockHeld = false;
        return;
      }
      stage = 'open';
      if (key != null && player.playerType == 'mpv') {
        if (defaultTargetPlatform == TargetPlatform.linux) {
          await player.setProperty('ytdl-format', 'bestvideo[height<=1080]+bestaudio/best[height<=1080]');
        }
        await player.setProperty('alang', 'en,eng');
        // On fallback HLS manifests, mpv otherwise selects the highest
        // variant. A short preview doesn't need a UHD rendition.
        await player.setProperty('hls-bitrate', '8000000');
      }
      if (audioUrl != null) {
        // mpv's audio-files option attaches the extracted audio before loading
        // the video, so the first frame and audio start together.
        // Android mpv treats ':' as a path-list separator (including
        // the colon in https:// and any explicit port).
        await player.setProperty('audio-files', audioUrl.replaceAll(':', r'\:'));
      }
      if (!_closed && !_switchingToEmbedded) {
        await player.open(Media(url, headers: headers), play: _foreground && _exitPrompt == null);
      }
    } catch (error) {
      // No URLs or exception messages: extracted URLs contain signed tokens.
      final code = error is PlatformException ? error.code : error.runtimeType.toString();
      appLogger.w('Trailer preview failed at $stage ($code)');
      if (code == 'region_blocked' && _youtubeKey != null && mounted && !_closed) {
        _fail();
        return;
      }
      _handlePlaybackFailure();
    }
  }

  void _handlePlaybackFailure() {
    if (!mounted || _closed || _switchingToEmbedded) return;
    if (_youtubeKey != null && !_embeddedAttempted) {
      unawaited(_openEmbedded());
    } else {
      _fail();
    }
  }

  void _webEvent(String event) {
    if (!_webOpen || _closed) return;
    if (event.startsWith('time:')) {
      final parts = event.split(':');
      if (parts.length != 3) return;
      final seconds = double.tryParse(parts[1]);
      final length = double.tryParse(parts[2]);
      if (seconds == null || length == null || !seconds.isFinite || !length.isFinite || length <= 0 || length > 86400) {
        return;
      }
      if (seconds < 0 || seconds > length) return;
      _webTime.value = (
        Duration(milliseconds: (seconds * 1000).round()),
        Duration(milliseconds: (length * 1000).round()),
      );
      return;
    }
    switch (event) {
      case 'playing':
      case 'blocked':
        _openTimeout?.cancel();
        _updateScreenTime(event == 'playing');
        setState(() {
          _ready = true;
          _playing = event == 'playing';
        });
        if (_playing && _exitPrompt != null) unawaited(_setPlaying(false));
        _scheduleControlsHide();
      case 'paused':
        _updateScreenTime(false);
        setState(() => _playing = false);
        _showControls();
      case 'ended':
        _finish();
      case 'error':
        _fail();
    }
  }

  Future<void> _openEmbedded() async {
    _embeddedAttempted = true;
    _switchingToEmbedded = true;
    _openTimeout?.cancel();
    _controlsTimer?.cancel();
    _updateScreenTime(false);
    setState(() {
      _surfaceReady = false;
      _ready = false;
      _playing = false;
      _controlsVisible = true;
    });
    try {
      // The native core must release audio focus and its video surface before
      // the WebView takes ownership. Duplicate errors share this retirement.
      await _retireNative();
      if (_exitPrompt != null && await _exitPrompt == true) return;
      if (!mounted || _closed || ModalRoute.of(context)?.isCurrent != true) return;
      appLogger.i('Trailer preview switching to embedded playback');
      _embeddedOpen = true;
      _updateScreenTime(true);
      final played = await const MethodChannel('com.luroka/trailers').invokeMethod<bool>('openEmbedded', {
        'key': _youtubeKey!,
        'hasAlternate': widget.next != null,
        'title': widget.title,
        'loadingLabel': _loadingLabel,
        'startingLabel': t.detailExtras.startingPlayback,
        'playLabel': t.common.play,
        'pauseLabel': t.common.pause,
        'closeLabel': t.common.close,
        'backLabel': t.videoControls.seekBackwardButton(seconds: 10),
        'forwardLabel': t.videoControls.seekForwardButton(seconds: 10),
        'tv': PlatformDetector.isTV(),
        'exitQuestion': t.detailExtras.exitTrailer,
        'keepLabel': t.lurokaPlayerDesign.keepWatching,
        'exitLabel': t.common.exitApp,
        'accent': Theme.of(context).colorScheme.primary.toARGB32(),
      });
      _embeddedOpen = false;
      _updateScreenTime(false);
      if (!mounted || _closed) return;
      if (played == true) {
        _finish();
        return;
      }
      _fail();
    } catch (error) {
      final code = error is PlatformException ? error.code : error.runtimeType.toString();
      appLogger.w('Trailer embedded playback failed ($code)');
      _fail();
    } finally {
      _switchingToEmbedded = false;
    }
  }

  void _fail() {
    if (!mounted || _closed) return;
    setState(() {
      _surfaceReady = false;
      _ready = false;
      _failed = widget.next == null;
    });
    if (widget.next != null) {
      unawaited(_replace(widget.next!));
    } else {
      unawaited(_stop());
    }
  }

  Future<void> _replace(VoidCallback select) async {
    await _stop();
    if (_exitPrompt != null && await _exitPrompt == true) return;
    if (mounted && ModalRoute.isCurrentOf(context) == true) select();
  }

  Future<void> _stop() => _retirement ??= () async {
    _closed = true;
    if (_webOpen && mounted && !_disposing) setState(() => _webOpen = false);
    _updateScreenTime(false);
    _openTimeout?.cancel();
    _controlsTimer?.cancel();
    if (_embeddedOpen) {
      _embeddedOpen = false;
      try {
        await const MethodChannel('com.luroka/trailers').invokeMethod<void>('closeEmbedded');
      } catch (_) {}
    }
    await _retireNative();
  }();

  Future<void> _retireNative() => _nativeRetirement ??= () async {
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }
    final player = _player;
    try {
      if (player != null) {
        try {
          await player.abandonAudioFocus();
        } finally {
          await player.dispose();
        }
      }
    } catch (_) {
      /* Retiring a preview must not keep its route alive. */
    } finally {
      if (_wakelockHeld) {
        _wakelockHeld = false;
        await WakelockPlus.disable();
      }
    }
  }();

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _foreground = state == AppLifecycleState.resumed;
    if (state != AppLifecycleState.resumed && !_closed && !_switchingToEmbedded) {
      _resumeOnCancel = false;
      unawaited(_player?.pause());
    }
  }

  bool get _externalAllowed {
    if (widget.url.isEmpty) return false;
    final kids = KidsProfileService.instance;
    final id = kids.activeId;
    return !(kids.isActiveKids &&
        id != null &&
        (kids.dailyWatchMinutesFor(id) != null || kids.bedtimeStartFor(id) != null));
  }

  Future<void> _external() async {
    if (!_externalAllowed) return;
    await _stop();
    if (!mounted) return;
    await launchUrl(Uri.parse(widget.url), mode: LaunchMode.externalApplication);
  }

  void _finish() {
    final route = ModalRoute.of(context);
    if (route == null || !route.isActive) return;
    dismissDialogsOwnedBy(route);
    if (route.isCurrent) Navigator.of(context).pop();
  }

  Future<void> _back() async {
    if (_exitPrompt != null || ModalRoute.isCurrentOf(context) != true) return;
    if (!PlatformDetector.isTV() || _failed) {
      _finish();
      return;
    }
    _controlsTimer?.cancel();
    _resumeOnCancel = _playing || !_ready;
    final prompt = _exitPrompt = confirmTrailerExit(context, widget.title);
    if (_playing) unawaited(_setPlaying(false));
    final exit = await prompt;
    _exitPrompt = null;
    if (!mounted || ModalRoute.isCurrentOf(context) != true) return;
    if (exit) {
      _finish();
      unawaited(_stop());
    } else if (!_closed && !_switchingToEmbedded) {
      if (_resumeOnCancel && _foreground && (_surfaceReady || _webOpen)) unawaited(_setPlaying(true));
      _showControls(focusPlay: true);
    }
  }

  Future<void> _setPlaying(bool play) async {
    if (_closed || _switchingToEmbedded) return;
    try {
      if (_webOpen) {
        await _embed.currentState?.setPlaying(play);
      } else {
        await (play ? _player?.play() : _player?.pause());
      }
    } catch (error) {
      appLogger.w('Trailer transport unavailable (${error.runtimeType})');
    }
  }

  void _seek(int seconds) {
    final position = _webOpen ? _webTime.value.$1 : _player?.state.position;
    if (position != null) _seekTo(position + Duration(seconds: seconds));
  }

  void _seekTo(Duration target) {
    if (_closed || _switchingToEmbedded) return;
    final duration = _webOpen ? _webTime.value.$2 : _player?.state.duration;
    if (duration == null || duration <= Duration.zero) return;
    _showControls();
    final clamped = Duration(milliseconds: target.inMilliseconds.clamp(0, duration.inMilliseconds));
    unawaited(_webOpen ? _embed.currentState?.seek(clamped) : _player?.seek(clamped));
  }

  void _scheduleControlsHide() {
    _controlsTimer?.cancel();
    if (!_ready || !_playing || _failed || _closed || !_foreground || _exitPrompt != null || _scrubMs != null) return;
    _controlsTimer = Timer(const Duration(seconds: 4), () {
      if (!mounted || !_playing || _failed || _closed) return;
      setState(() => _controlsVisible = false);
      _keyboardFocus.requestFocus();
    });
  }

  void _showControls({bool focusPlay = false}) {
    if (!mounted || _closed) return;
    if (!_controlsVisible) setState(() => _controlsVisible = true);
    if (focusPlay && _ready && !_failed) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _controlsVisible && !_failed && _exitPrompt == null) _playFocus.requestFocus();
      });
    }
    _scheduleControlsHide();
  }

  bool _disposing = false;

  String get _loadingLabel {
    if (widget.alternate && !_surfaceReady) return t.detailExtras.tryingAlternate;
    if (_switchingToEmbedded) return t.detailExtras.switchingPlayer;
    if (_surfaceReady) return t.detailExtras.startingPlayback;
    return t.videoControls.loadingVideo;
  }

  Widget _loading(BuildContext context) {
    final theme = Theme.of(context);
    final tv = PlatformDetector.isTV();
    final reduced = MediaQuery.disableAnimationsOf(context) || MediaQuery.accessibleNavigationOf(context);
    return IgnorePointer(
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ColoredBox(color: Color(0xff0e0f12)),
          if (widget.artwork case final image?) ExcludeSemantics(child: image),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x80000000), Color(0xc4000000), Color(0xf5000000)],
              ),
            ),
          ),
          SafeArea(
            minimum: const EdgeInsets.fromLTRB(24, 64, 24, 16),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: tv ? 720 : 500),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        widget.title,
                        textAlign: TextAlign.center,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: tv ? 32 : 23,
                          height: 1.15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    if (!reduced)
                      SizedBox(
                        width: tv ? 260 : 176,
                        child: LinearProgressIndicator(
                          color: theme.colorScheme.primary,
                          backgroundColor: Colors.white24,
                          minHeight: 3,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    if (!reduced) const SizedBox(height: 14),
                    Semantics(
                      liveRegion: true,
                      child: Text(
                        _loadingLabel,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: tv ? 19 : 15, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _disposing = true;
    WidgetsBinding.instance.removeObserver(this);
    final retirement = _stop();
    PlaybackCoordinator.instance.unregisterVideoSession(_shutdown, retirement: retirement);
    _playFocus.dispose();
    _keyboardFocus.dispose();
    _firstFrame.dispose();
    _webTime.dispose();
    super.dispose();
  }

  Widget _control(IconData icon, String label, VoidCallback action, {bool primary = false}) {
    final tv = PlatformDetector.isTV();
    final size = primary ? (tv ? 72.0 : 60.0) : (tv ? 54.0 : 48.0);
    final accent = Theme.of(context).colorScheme.primary;
    return IconButton(
      autofocus: primary,
      focusNode: primary ? _playFocus : null,
      tooltip: label,
      onPressed: action,
      style:
          IconButton.styleFrom(
            fixedSize: Size.square(size),
            backgroundColor: primary ? Colors.white : const Color(0x99151820),
            foregroundColor: primary ? Colors.black : Colors.white,
            shape: const CircleBorder(),
          ).copyWith(
            side: WidgetStateProperty.resolveWith(
              (states) => states.contains(WidgetState.focused) ? BorderSide(color: accent, width: 4) : BorderSide.none,
            ),
          ),
      icon: Icon(icon, size: size * (primary ? .64 : .55)),
    );
  }

  Widget _timeline(Duration elapsed, Duration total) {
    final max = total.inMilliseconds;
    final position = max <= 0 ? 0.0 : (_scrubMs ?? elapsed.inMilliseconds.toDouble()).clamp(0.0, max.toDouble());
    String stamp(double ms) => formatDurationTimestamp(Duration(milliseconds: ms.round()));
    return DefaultTextStyle(
      style: TextStyle(
        color: Colors.white,
        fontSize: PlatformDetector.isTV() ? 16 : 13,
        fontWeight: FontWeight.w600,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
      child: Row(
        children: [
          Text(stamp(position)),
          Expanded(
            child: Slider(
              value: position,
              max: max > 0 ? max.toDouble() : 1,
              inactiveColor: Colors.white38,
              semanticFormatterCallback: stamp,
              onChanged: max <= 0
                  ? null
                  : (value) {
                      _controlsTimer?.cancel();
                      setState(() => _scrubMs = value);
                    },
              onChangeEnd: (value) {
                setState(() => _scrubMs = null);
                _seekTo(Duration(milliseconds: value.round()));
              },
            ),
          ),
          Text(max > 0 ? formatDurationTimestamp(total) : '–:––'),
        ],
      ),
    );
  }

  Widget _chrome({required bool header}) {
    final tv = PlatformDetector.isTV();
    final visible = _controlsVisible || !_ready;
    final edge = header ? Alignment.topCenter : Alignment.bottomCenter;
    final gutter = tv ? 32.0 : 16.0;
    return Positioned(
      top: header ? 0 : null,
      bottom: header ? null : 0,
      left: 0,
      right: 0,
      child: AnimatedOpacity(
        key: ValueKey(header ? 'trailer-header' : 'trailer-controls'),
        opacity: visible ? 1 : 0,
        duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 220),
        child: ExcludeFocus(
          excluding: !visible,
          child: IgnorePointer(
            ignoring: !visible,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: edge,
                  end: -edge,
                  colors: const [Color(0xe6000000), Color(0x99000000), Colors.transparent],
                ),
              ),
              child: SafeArea(
                top: header,
                bottom: !header,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(gutter, header ? 12 : 32, gutter, header ? 28 : 8),
                  child: header
                      ? Row(
                          children: [
                            _control(Icons.close_rounded, t.common.close, _back),
                            const SizedBox(width: 14),
                            if (_ready || _failed)
                              Expanded(
                                child: Text(
                                  widget.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: tv ? 23 : 18,
                                    height: 1.15,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                          ],
                        )
                      : Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _control(
                                  Icons.replay_10_rounded,
                                  t.videoControls.seekBackwardButton(seconds: 10),
                                  () => _seek(-10),
                                ),
                                SizedBox(width: tv ? 24 : 16),
                                _control(
                                  _playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                                  _playing ? t.common.pause : t.common.play,
                                  () => _setPlaying(!_playing),
                                  primary: true,
                                ),
                                SizedBox(width: tv ? 24 : 16),
                                _control(
                                  Icons.forward_10_rounded,
                                  t.videoControls.seekForwardButton(seconds: 10),
                                  () => _seek(10),
                                ),
                              ],
                            ),
                            if (_webOpen)
                              ValueListenableBuilder(
                                valueListenable: _webTime,
                                builder: (_, time, _) => _timeline(time.$1, time.$2),
                              )
                            else
                              StreamBuilder<Duration>(
                                stream: _player!.streams.position,
                                builder: (_, snapshot) =>
                                    _timeline(snapshot.data ?? _player!.state.position, _player!.state.duration),
                              ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => OverlaySheetHost(
    canPop: !PlatformDetector.isTV() && !InputModeTracker.shouldBlockSystemBack(context),
    onSystemBack: _back,
    child: Scaffold(
      // Native video is composed beneath Flutter on Android and Apple. An
      // opaque Scaffold hides the picture even while audio plays correctly.
      backgroundColor: _surfaceReady && !_failed ? Colors.transparent : Colors.black,
      body: Focus(
        focusNode: _keyboardFocus,
        onKeyEvent: (_, event) {
          final back = handleBackKeyNavigation(context, event);
          if (back == KeyEventResult.handled) return back;
          if (_wakeKey == event.logicalKey) {
            if (event is KeyUpEvent) {
              _wakeKey = null;
              _showControls(focusPlay: true);
            }
            return KeyEventResult.handled;
          }
          if (event is! KeyDownEvent || _failed || !_ready) return KeyEventResult.ignored;
          if (!_controlsVisible && event.logicalKey != LogicalKeyboardKey.mediaPlayPause) {
            _wakeKey = event.logicalKey;
            _showControls();
            return KeyEventResult.handled;
          }
          _showControls();
          if (event.logicalKey == LogicalKeyboardKey.mediaPlayPause || event.logicalKey == LogicalKeyboardKey.space) {
            unawaited(_setPlaying(!_playing));
            return KeyEventResult.handled;
          }
          if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
            _seek(-10);
            return KeyEventResult.handled;
          }
          if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
            _seek(10);
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (_) => _showControls(),
          child: MouseRegion(
            onHover: (_) => _showControls(),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (_surfaceReady && !_failed) Video(player: _player!, hasFirstFrame: _firstFrame),
                if (_webOpen) TrailerEmbed(key: _embed, videoId: _youtubeKey!, onEvent: _webEvent),
                if (!_ready && !_failed) Focus(autofocus: true, child: _loading(context)),
                if (_failed)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            t.messages.playbackFailed,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.white),
                          ),
                          const SizedBox(height: 20),
                          if (widget.retry case final retry?)
                            FilledButton(
                              onPressed: () => _replace(retry),
                              autofocus: true,
                              child: Text(t.common.retry),
                            ),
                          if (_externalAllowed)
                            TextButton(onPressed: _external, child: Text(t.detailExtras.openExternally)),
                        ],
                      ),
                    ),
                  ),
                _chrome(header: true),
                if (_ready && !_failed) _chrome(header: false),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
