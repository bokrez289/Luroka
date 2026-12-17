import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:luroka/widgets/app_icon.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:path/path.dart' as path;

import 'package:provider/provider.dart';

import '../../../focus/dpad_navigator.dart';
import '../../../focus/key_event_utils.dart';
import '../../../models/shader_preset.dart';
import '../../../media/ids.dart';
import '../../../media/media_server_client.dart';
import '../../../media/playback_rate.dart';
import '../../../mpv/mpv.dart';
import '../../../mpv/player/player_native.dart';
import '../../../providers/shader_provider.dart';
import '../../../services/file_picker_service.dart';
import '../../../services/scoped_player_prefs.dart';
import '../../../services/settings_service.dart';
import '../../../services/sleep_timer_service.dart';
import '../../../services/video_filter_manager.dart';
import '../../../utils/dialogs.dart';
import '../../../utils/app_logger.dart';
import '../../../utils/formatters.dart';
import '../../../utils/platform_detector.dart';
import '../../../utils/audio_channel_limit_labels.dart';
import '../../../utils/quality_preset_labels.dart';
import '../../../utils/latest_async_write.dart';
import '../../../utils/provider_extensions.dart';
import '../../../utils/error_dialog.dart';
import '../../../theme/mono_tokens.dart';
import '../../../widgets/focusable_list_tile.dart';
import '../../../widgets/overlay_sheet.dart';
import '../../../widgets/settings_workbench.dart';
import '../../../watch_together/providers/watch_together_provider.dart';
import '../../../watch_together/widgets/watch_session_sheet.dart';
import '../models/track_controls_state.dart';
import '../widgets/sleep_timer_content.dart';
import '../../../i18n/strings.g.dart';
import 'base_video_control_sheet.dart';
import 'info_sheet.dart';
import 'player_file_info_page.dart';
import 'version_quality_sheet.dart';
import 'track_sheet.dart';
import 'player_sync_bar.dart';
import 'tv_player_drawer.dart';
import 'sheet_selection_column.dart';

enum _SettingsView {
  menu,
  speed,
  zoom,
  versionQuality,
  sleep,
  audioDevice,
  shader,
  dvConversion,
  hdrToneMapping,
  audioChannelLimit,
}

class _SettingsMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String valueText;
  final VoidCallback onTap;
  final bool isHighlighted;
  final bool allowValueOverflow;

  const _SettingsMenuItem({
    required this.icon,
    required this.title,
    required this.valueText,
    required this.onTap,
    this.isHighlighted = false,
    this.allowValueOverflow = false,
  });

  @override
  Widget build(BuildContext context) {
    final t = tokens(context);
    final valueWidget = Text(
      valueText,
      style: TextStyle(color: isHighlighted ? Theme.of(context).colorScheme.primary : t.textMuted, fontSize: 13),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );

    return FocusableListTile(
      leading: AppIcon(icon, fill: 1, color: Theme.of(context).colorScheme.primary),
      title: Text(title),
      subtitle: valueText.isEmpty ? null : valueWidget,
      trailing: AppIcon(Symbols.chevron_right_rounded, fill: 1, color: t.textMuted),
      onTap: onTap,
    );
  }
}

/// Ordering for the sheet's asynchronous pref writes, keyed on the pref key.
///
/// Shared by the toggle rows and the tone-mapping and audio-channel pickers rather than owned by
/// either. A pick closes the sheet, so anything scoped to a widget cannot rank
/// a write against one started by a *later* sheet - which is exactly the race
/// here, since reopening and picking again is one tap. Keys are distinct per
/// pref and [LatestAsyncWrite] keeps a generation and tail per key, so the two
/// users never rank against each other.
final LatestAsyncWrite<String> _prefWrites = LatestAsyncWrite<String>();

/// Moves a setting on the device, records it, and puts both halves back when the
/// recording fails.
///
/// Device first is a decision, not an accident: a refusal is a validation. A
/// rejected `hdr-enabled` is how the plane reports that this session can never
/// carry HDR, so nothing may be recorded for a value the device would not take.
/// The price is a window in which the device leads the store, and closing that
/// window is what [_undoSettingWrite] is for - without it a rejected storage
/// write leaves the plane on the newly chosen policy while the switch and the
/// stored preference both still name the old one, for the rest of the session,
/// until the next player initialisation happens to replay the stored value.
///
/// Call this inside [LatestAsyncWrite.commitIfLatest] so a newer intent for the
/// same key cannot land between the failed write and the undo.
///
/// Rethrows whichever half failed, carrying its own stack: the caller owns what
/// the user sees, and for HDR that is a specific message about a surface no
/// retry can fix.
Future<void> _applyThenPersist<T>(Pref<T> pref, T value, FutureOr<void> Function(T value)? apply) async {
  if (apply == null) return SettingsService.instance.write(pref, value);
  // Read before the store is touched: SharedPreferencesWithCache moves its
  // in-process copy ahead of the platform write it may then fail, so asking
  // afterwards would answer with the value that did not persist.
  final restore = SettingsService.instance.read(pref);
  await apply(value);
  try {
    await SettingsService.instance.write(pref, value);
  } catch (error, stackTrace) {
    await _undoSettingWrite(pref, restore, apply);
    Error.throwWithStackTrace(error, stackTrace);
  }
}

/// Puts the store and the device back on [restore] after the store refused a
/// value the device had already taken.
///
/// Each half is attempted independently, the preference first: it is what the
/// next player initialisation replays into the device, so getting it right
/// salvages the session even when the device half then fails too. Failures are
/// logged and swallowed because the caller is already rethrowing the refusal
/// that started this, which is the one carrying a cause worth reporting.
Future<void> _undoSettingWrite<T>(Pref<T> pref, T restore, FutureOr<void> Function(T value) apply) async {
  try {
    // Rewriting the value already in the store looks redundant and is not: the
    // refused write moved SharedPreferencesWithCache's in-process copy before
    // the platform call it failed, and that copy is what SettingsService.read
    // answers with for the rest of the session. It is moved back here before
    // the platform call too, so it is repaired even if this write is refused
    // as well.
    await SettingsService.instance.write(pref, restore);
  } catch (error, stackTrace) {
    appLogger.w('Failed to restore the stored "${pref.key}"', error: error, stackTrace: stackTrace);
  }
  try {
    await apply(restore);
  } catch (error, stackTrace) {
    appLogger.w('Failed to restore "${pref.key}" on the device', error: error, stackTrace: stackTrace);
  }
}

class _SettingsToggleItem extends StatefulWidget {
  final Pref<bool> pref;
  final IconData icon;
  final String title;
  final String? subtitle;
  final FutureOr<void> Function(bool value)? onAfterWrite;

  const _SettingsToggleItem({
    required this.pref,
    required this.icon,
    required this.title,
    this.subtitle,
    this.onAfterWrite,
  });

  @override
  State<_SettingsToggleItem> createState() => _SettingsToggleItemState();
}

class _SettingsToggleItemState extends State<_SettingsToggleItem> {
  bool? _pendingValue;
  int _writeGeneration = 0;

  @override
  void didUpdateWidget(covariant _SettingsToggleItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.pref != widget.pref) {
      ++_writeGeneration;
      _pendingValue = null;
    }
  }

  @override
  void dispose() {
    ++_writeGeneration;
    super.dispose();
  }

  void _write(bool next) {
    final pref = widget.pref;
    final callback = widget.onAfterWrite;
    final generation = ++_writeGeneration;
    final writeToken = _prefWrites.begin(pref.key);
    setState(() {
      _pendingValue = next;
    });
    unawaited(_commitWrite(pref, callback, next, generation, writeToken));
  }

  Future<void> _commitWrite(
    Pref<bool> pref,
    FutureOr<void> Function(bool value)? callback,
    bool next,
    int generation,
    int writeToken,
  ) async {
    try {
      final committed = await _prefWrites.commitIfLatest(
        pref.key,
        writeToken,
        () => _applyThenPersist(pref, next, callback),
      );
      if (!committed || !mounted || generation != _writeGeneration) return;
      setState(() {
        _pendingValue = null;
      });
    } catch (error, stackTrace) {
      appLogger.w('Failed to update playback setting', error: error, stackTrace: stackTrace);
      if (!mounted || generation != _writeGeneration) return;
      setState(() {
        _pendingValue = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = SettingsService.instance;
    return ValueListenableBuilder<bool>(
      valueListenable: settings.listenable(widget.pref),
      builder: (context, value, _) {
        final displayedValue = _pendingValue ?? value;
        final isPending = _pendingValue != null;
        return FocusableListTile(
          leading: AppIcon(
            widget.icon,
            fill: 1,
            color: displayedValue ? Theme.of(context).colorScheme.primary : tokens(context).textMuted,
          ),
          title: Text(widget.title),
          subtitle: widget.subtitle == null
              ? null
              : Text(widget.subtitle!, style: TextStyle(color: tokens(context).textMuted, fontSize: 12)),
          trailing: ExcludeFocus(
            child: Switch(value: displayedValue, onChanged: isPending ? null : _write),
          ),
          onTap: isPending ? null : () => _write(!displayedValue),
        );
      },
    );
  }
}

/// Reflects the system's resolved audio rendering mode, as the Dolby
/// application guide requires, and on iPhone/iPad confirms Spatial Audio or
/// Dolby Atmos reached the headphones. Renders nothing until the system
/// reports a conclusive value: `renderingMode` is only populated for routes
/// the system renders itself, and showing "Stereo" for an inconclusive HDMI
/// route would be worse than showing nothing.
class _AudioRenderingModeItem extends StatefulWidget {
  const _AudioRenderingModeItem({required this.player});

  final Player player;

  @override
  State<_AudioRenderingModeItem> createState() => _AudioRenderingModeItemState();
}

class _AudioRenderingModeItemState extends State<_AudioRenderingModeItem> {
  AudioRenderingMode? _mode;
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    unawaited(_refresh());
    _poll = Timer.periodic(const Duration(seconds: 2), (_) => unawaited(_refresh()));
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  Future<void> _refresh() async {
    final mode = await widget.player.getAudioRenderingMode();
    if (!mounted) return;
    setState(() => _mode = mode);
  }

  @override
  Widget build(BuildContext context) {
    final mode = _mode;
    if (mode == null || !mode.isConclusive) return const SizedBox.shrink();
    final label = switch (mode.rawValue) {
      AudioRenderingMode.dolbyAtmos => t.videoSettings.audioOutputDolbyAtmos,
      AudioRenderingMode.dolbyAudio => t.videoSettings.audioOutputDolbyAudio,
      AudioRenderingMode.surround => t.videoSettings.audioOutputSurround,
      AudioRenderingMode.spatialAudio => t.videoSettings.audioOutputSpatial,
      _ => t.videoSettings.audioOutputStereo,
    };
    final highlighted = mode.isDolbyAtmos || mode.isDolbyAudio;
    return FocusableListTile(
      leading: AppIcon(
        Symbols.spatial_audio_rounded,
        fill: 1,
        color: highlighted ? Theme.of(context).colorScheme.primary : tokens(context).textMuted,
      ),
      title: Text(t.videoSettings.audioOutput),
      trailing: Text(label, style: TextStyle(color: tokens(context).textMuted)),
    );
  }
}

/// Unified settings sheet for playback adjustments with in-sheet navigation
class VideoSettingsSheet extends StatefulWidget {
  final Player player;
  final bool openQuality;
  final bool mobileOptions;
  final bool embedded;
  final bool tvDrawer;
  final bool phonePopover;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  /// Whether this player surface supports Luroka's HDR control.
  ///
  /// Defaults to the native platform capability, but can be supplied by
  /// embedders whose capability is known independently of the host platform.
  final bool? supportsHdrControl;

  /// Shared player-control state. Every playback value and callback this sheet
  /// shows (sync offsets, zoom, versions/quality, shaders, ambient lighting,
  /// auto-hide) is read straight off it.
  final TrackControlsState trackControlsState;

  const VideoSettingsSheet({
    super.key,
    required this.player,
    this.openQuality = false,
    this.mobileOptions = false,
    this.embedded = false,
    this.tvDrawer = false,
    this.phonePopover = false,
    this.onPrevious,
    this.onNext,
    this.supportsHdrControl,
    required this.trackControlsState,
  });

  @override
  State<VideoSettingsSheet> createState() => _VideoSettingsSheetState();
}

class _VideoSettingsSheetState extends State<VideoSettingsSheet> {
  _SettingsView _currentView = _SettingsView.menu;
  final _menuKey = GlobalKey<SettingsWorkbenchState>();
  String? _activeSection;
  late int _audioSyncOffset;
  late int _subtitleSyncOffset;
  bool _resyncInFlight = false;
  bool _resyncRequested = false;
  late double _zoomScale;
  late int _boxFitMode = _state.boxFitMode;
  String _dvConversionMode = 'auto';
  int _dvConversionWriteGeneration = 0;
  // Linux only, and answered by the native side. Starts false so the toggle
  // never flashes into view on an output that cannot carry HDR.
  bool _linuxHdrSupported = false;
  // Re-probes that answer when the app is shown or resumed. Null wherever the
  // capability is a constant and there is nothing to re-probe.
  AppLifecycleListener? _hdrSupportLifecycle;
  // The lifecycle hooks miss the case that matters most here: dragging the
  // window to another monitor changes the answer without the app ever being
  // hidden. Only the plane sees that, so it says so.
  StreamSubscription<void>? _hdrOutputChanged;
  late HdrToneMapping _hdrToneMapping;
  late AudioChannelLimit _audioChannelLimit;

  TrackControlsState get _state => widget.trackControlsState;

  bool get _canResync =>
      _state.canControl &&
      !_state.isLive &&
      widget.player.state.seekable &&
      !(context.read<WatchTogetherProvider?>()?.isInSession ?? false);

  Future<void> _resyncPlayback() async {
    if (_resyncInFlight || !_canResync) return;
    setState(() {
      _resyncInFlight = true;
      _resyncRequested = false;
    });
    try {
      // A seek to the current timeline position flushes both renderers and
      // rebuilds their clocks without altering the user's manual offsets or
      // paused/playing state. Live and watch-party sessions are excluded.
      await widget.player.seek(widget.player.currentPosition);
      if (mounted) setState(() => _resyncRequested = true);
    } catch (error, stack) {
      appLogger.w('Playback resync failed', error: error, stackTrace: stack);
      if (mounted) unawaited(showErrorDialog(context, t.videoSettings.resyncPlaybackFailed));
    } finally {
      if (mounted) setState(() => _resyncInFlight = false);
    }
  }

  // An explicit value from the caller wins. Otherwise the capability is static
  // per platform, except on the Linux video plane where it depends on the
  // compositor, the output and the plane's bit depth, so it has to be asked for.
  bool get _supportsHdrControl =>
      widget.supportsHdrControl ??
      (_probesHdrSupport ? _linuxHdrSupported : Platform.isIOS || Platform.isMacOS || Platform.isWindows);

  // The Linux plane is the only path whose answer moves, and an explicit value
  // from the caller replaces the question altogether. Asked through
  // PlayerNative.usesLinuxVideoPlane, not Platform.isLinux, so the probe and the
  // tone-mapping row it gates resolve the same way under the test override.
  bool get _probesHdrSupport => PlayerNative.usesLinuxVideoPlane && widget.supportsHdrControl == null;

  bool get _showDebugDvConversionMode {
    if (!kDebugMode) return false;
    if (Platform.isAndroid) return widget.player.playerType == 'exoplayer';
    return (Platform.isIOS || Platform.isMacOS) && widget.player.playerType == 'mpv';
  }

  @override
  void initState() {
    super.initState();
    _audioSyncOffset = _state.audioSyncOffset;
    if (widget.openQuality && _hasVersionQuality) _currentView = _SettingsView.versionQuality;
    _subtitleSyncOffset = _state.subtitleSyncOffset;
    _zoomScale = VideoFilterManager.normalizeZoomScale(_state.videoZoomScale);
    _hdrToneMapping = SettingsService.instance.read(SettingsService.hdrToneMapping);
    _audioChannelLimit = SettingsService.instance.read(SettingsService.audioChannelLimit);
    _loadDebugDvConversionMode();
    if (_probesHdrSupport) {
      _hdrSupportLifecycle = AppLifecycleListener(onResume: _refreshLinuxHdrSupport, onShow: _refreshLinuxHdrSupport);
      _hdrOutputChanged = widget.player.streams.hdrOutputChanged.listen((_) => _refreshLinuxHdrSupport());
    }
    _refreshLinuxHdrSupport();
  }

  @override
  void dispose() {
    _hdrSupportLifecycle?.dispose();
    _hdrOutputChanged?.cancel();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant VideoSettingsSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    final nextZoomScale = VideoFilterManager.normalizeZoomScale(_state.videoZoomScale);
    if (_zoomScale != nextZoomScale) {
      _zoomScale = nextZoomScale;
    }
  }

  Future<void> _loadDebugDvConversionMode() async {
    if (!_showDebugDvConversionMode) return;
    final dvConversionMode = await widget.player.getProperty('dv-conversion-mode');
    if (!mounted) return;
    setState(() {
      _dvConversionMode = _normalizeDvConversionMode(dvConversionMode);
    });
  }

  // Asked again rather than cached for the sheet's lifetime. The native answer
  // is "this client can describe HDR *and* the output is in HDR right now", and
  // the second half moves when the window changes monitor or the display's HDR
  // mode is switched under us. The plane handles that internally and sends
  // nothing to Dart, so this rides the hooks that do exist: the app being shown
  // or resumed, and the menu coming back into view.
  Future<void> _refreshLinuxHdrSupport() async {
    if (!_probesHdrSupport) return;
    final player = widget.player;
    final supported = await player.isHdrOutputSupported();
    if (!mounted || player != widget.player || supported == _linuxHdrSupported) return;
    setState(() {
      _linuxHdrSupported = supported;
    });
  }

  // What the native side answers when the plane can never carry HDR - an 8-bit
  // EGL config, or a compositor without the colour-management protocol. Fixed
  // for the session, unlike a merely-SDR output, which is now accepted and
  // honoured once an HDR output is reached.
  static const String _hdrUnsupportedCode = 'HDR_UNSUPPORTED';

  // Rethrown so the switch still springs back. The message is what keeps that
  // from reading as a lost tap: retrying cannot help for the rest of the session.
  Future<void> _setHdrEnabled(bool enabled) async {
    try {
      await widget.player.setProperty('hdr-enabled', enabled ? 'yes' : 'no');
    } on PlatformException catch (error) {
      if (mounted && error.code == _hdrUnsupportedCode) showErrorDialog(context, t.videoSettings.hdrUnsupported);
      rethrow;
    }
  }

  void _setHdrToneMapping(HdrToneMapping mode) {
    final targetPlayer = widget.player;
    // The tiles stay tappable until close() runs, so two picks can be in flight.
    // The native side happens to queue HDR transactions in order, but that is not
    // an invariant this file can see: last write wins locally instead.
    //
    // Deliberately not gated on `mounted`: dismissing the sheet mid-write would
    // otherwise leave mpv in the new mode while the stored setting still named
    // the old one, and the next playback start would push the old one back.
    // A superseded pick can still persist transiently - the staleness check is
    // before the body, not inside it - but the winner is serialized behind it
    // and overwrites it, so the settled value is the last pick.
    final key = SettingsService.hdrToneMapping.key;
    final writeToken = _prefWrites.begin(key);
    unawaited(() async {
      try {
        final committed = await _prefWrites.commitIfLatest(
          key,
          writeToken,
          () => _applyThenPersist(
            SettingsService.hdrToneMapping,
            mode,
            (value) => targetPlayer.setProperty('hdr-tone-mapping', value.name),
          ),
        );
        if (!committed || !mounted || targetPlayer != widget.player) return;
        setState(() {
          _hdrToneMapping = mode;
        });
        OverlaySheetController.of(context).close();
      } catch (error, stackTrace) {
        appLogger.w('Failed to set the HDR tone-mapping mode', error: error, stackTrace: stackTrace);
        // The tick stays on the old mode by design (the stored setting was
        // left alone), but a dead tap needs saying so - the HDR toggle's
        // refusal shows a snackbar, and this is the same shape of refusal.
        if (mounted) showErrorDialog(context, t.videoSettings.hdrToneMappingFailed);
      }
    }());
  }

  /// ExoPlayer only has the stereo fold; see [AudioChannelLimit.onExoPlayer].
  bool get _isExoPlayer => Platform.isAndroid && widget.player.playerType == 'exoplayer';

  AudioChannelLimit get _displayedAudioChannelLimit =>
      _isExoPlayer ? _audioChannelLimit.onExoPlayer : _audioChannelLimit;

  // Same ordering and undo contract as the tone-mapping picker above: the
  // player takes the limit first, and a refused store write puts both back.
  void _setAudioChannelLimit(AudioChannelLimit limit) {
    final targetPlayer = widget.player;
    final key = SettingsService.audioChannelLimit.key;
    final writeToken = _prefWrites.begin(key);
    unawaited(() async {
      try {
        final committed = await _prefWrites.commitIfLatest(
          key,
          writeToken,
          () => _applyThenPersist(
            SettingsService.audioChannelLimit,
            limit,
            (value) => targetPlayer.setAudioChannelLimit(
              value,
              centerBoostDb: SettingsService.instance.read(SettingsService.downmixCenterBoost),
              normalize: SettingsService.instance.read(SettingsService.audioDownmixNormalize),
            ),
          ),
        );
        if (!committed || !mounted || targetPlayer != widget.player) return;
        setState(() {
          _audioChannelLimit = limit;
        });
        OverlaySheetController.of(context).close();
      } catch (error, stackTrace) {
        appLogger.w('Failed to set the audio channel limit', error: error, stackTrace: stackTrace);
      }
    }());
  }

  // Remembered for later players; applyPreferredAudioDevice replays it
  // at the next player start. The device takes the pick first, so a name mpv
  // refuses is never stored. No undo when the store refuses instead: the
  // previous name may belong to a device that is gone, and forcing it back would
  // silence this session.
  void _setAudioDevice(AudioDevice device) {
    final targetPlayer = widget.player;
    final key = SettingsService.audioOutputDevice.key;
    final writeToken = _prefWrites.begin(key);
    unawaited(() async {
      try {
        await _prefWrites.commitIfLatest(key, writeToken, () async {
          await targetPlayer.setAudioDevice(device);
          await SettingsService.instance.write(SettingsService.audioOutputDevice, device.name);
        });
      } catch (error, stackTrace) {
        appLogger.w('Failed to set the audio output device', error: error, stackTrace: stackTrace);
      }
    }());
    OverlaySheetController.of(context).close();
  }

  void _setDebugDvConversionMode(String mode) {
    final targetPlayer = widget.player;
    final generation = ++_dvConversionWriteGeneration;
    unawaited(() async {
      try {
        await targetPlayer.setProperty('dv-conversion-mode', mode);
        if (!mounted || generation != _dvConversionWriteGeneration || targetPlayer != widget.player) return;
        setState(() {
          _dvConversionMode = mode;
        });
        OverlaySheetController.of(context).close();
      } catch (error, stackTrace) {
        appLogger.w('Failed to update Dolby Vision conversion mode', error: error, stackTrace: stackTrace);
      }
    }());
  }

  void _navigateTo(_SettingsView view) {
    setState(() {
      _currentView = view;
    });
    OverlaySheetController.maybeOf(context)?.refocus();
  }

  // Sync adjustments open as a compact top bar instead of a sub-view.
  void _openSyncBar({required bool isSubtitle}) {
    showPlayerSyncBar(context, widget.player, _state, isSubtitle: isSubtitle, inDrawer: widget.tvDrawer);
  }

  void _navigateBack() {
    if (widget.openQuality && _currentView == _SettingsView.versionQuality) {
      OverlaySheetController.of(context).close();
      return;
    }
    if (_currentView == _SettingsView.menu && _activeSection != null) {
      _menuKey.currentState?.showRoot();
      return;
    }
    setState(() {
      _currentView = _SettingsView.menu;
    });
    // The HDR rows live on the menu only, so this is the moment a stale answer
    // becomes visible again.
    _refreshLinuxHdrSupport();
    OverlaySheetController.maybeOf(context)?.refocus();
  }

  String _getTitle() {
    switch (_currentView) {
      case _SettingsView.menu:
        return switch (_activeSection) {
          'picture' => t.lurokaPlayer.picture,
          'sound' => t.lurokaPlayer.audioSettings,
          'tools' => t.lurokaPlayer.tools,
          _ => widget.tvDrawer || widget.phonePopover ? t.titlePage.more : t.lurokaPlayer.title,
        };
      case _SettingsView.speed:
        return t.videoSettings.playbackSpeed;
      case _SettingsView.zoom:
        return t.videoSettings.zoom;
      case _SettingsView.versionQuality:
        return _versionQualityTitle();
      case _SettingsView.sleep:
        return t.videoSettings.sleepTimer;
      case _SettingsView.audioDevice:
        return t.videoSettings.audioOutput;
      case _SettingsView.shader:
        return t.shaders.title;
      case _SettingsView.dvConversion:
        return t.settings.dvConversionMode;
      case _SettingsView.hdrToneMapping:
        return t.videoSettings.hdrToneMapping;
      case _SettingsView.audioChannelLimit:
        return t.settings.audioChannelLimit;
    }
  }

  IconData _getIcon() {
    switch (_currentView) {
      case _SettingsView.menu:
        return Symbols.tune_rounded;
      case _SettingsView.speed:
        return Symbols.speed_rounded;
      case _SettingsView.zoom:
        return Symbols.zoom_in_rounded;
      case _SettingsView.versionQuality:
        return Symbols.art_track_rounded;
      case _SettingsView.sleep:
        return Symbols.bedtime_rounded;
      case _SettingsView.audioDevice:
        return Symbols.speaker_rounded;
      case _SettingsView.shader:
        return Symbols.auto_fix_high_rounded;
      case _SettingsView.dvConversion:
        return Symbols.hdr_strong_rounded;
      case _SettingsView.hdrToneMapping:
        return Symbols.tonality_rounded;
      case _SettingsView.audioChannelLimit:
        return Symbols.speaker_group_rounded;
    }
  }

  String _normalizeDvConversionMode(String? mode) {
    return switch (mode?.trim().toLowerCase()) {
      'disabled' || 'native' => 'disabled',
      'dv81' || 'p8' || 'p7_to_p8' || 'p7-to-p8' => 'dv81',
      'hevc' || 'hevc_strip' || 'p7_to_hevc' || 'p7-to-hevc' => 'hevc_strip',
      _ => 'auto',
    };
  }

  String _formatDvConversionMode(String mode) {
    return switch (_normalizeDvConversionMode(mode)) {
      'disabled' => t.settings.dvConversionNative,
      'dv81' => t.settings.dvConversionDv81,
      'hevc_strip' => t.settings.dvConversionHevcStrip,
      _ => t.settings.dvConversionAuto,
    };
  }

  String _formatHdrToneMapping(HdrToneMapping mode) => switch (mode) {
    HdrToneMapping.compositor => t.videoSettings.hdrToneMappingCompositor,
    HdrToneMapping.player => t.videoSettings.hdrToneMappingPlayer,
  };

  String _formatSleepTimer(SleepTimerService sleepTimer) {
    if (!sleepTimer.isActive) return t.common.off;
    final remaining = sleepTimer.remainingTime;
    if (remaining == null) return t.common.off;
    return t.videoSettings.sleepTimerActive(duration: formatDurationWithSeconds(remaining));
  }

  String _formatZoomScale(double scale) => '${(scale * 100).round()}%';

  void _setZoomScale(double scale) {
    final next = VideoFilterManager.normalizeZoomScale(scale);
    setState(() {
      _zoomScale = next;
    });
    _state.onVideoZoomChanged?.call(next);
  }

  void _resetZoomScale() {
    setState(() {
      _zoomScale = 1.0;
    });
    final reset = _state.onResetVideoZoom;
    if (reset != null) {
      reset();
    } else {
      _state.onVideoZoomChanged?.call(1.0);
    }
  }

  bool get _hasVersionQuality {
    return (_state.availableVersions.length > 1 || _state.serverSupportsTranscoding) &&
        (_state.onSwitchVersion != null || _state.onSwitchQualityPreset != null);
  }

  String _versionQualityTitle() {
    return versionQualityPickerTitle(
      showVersions: _state.availableVersions.length > 1 && _state.onSwitchVersion != null,
      showQuality: _state.serverSupportsTranscoding && _state.onSwitchQualityPreset != null,
    );
  }

  String _versionQualityValueText() {
    final showVersions = _state.availableVersions.length > 1;
    final values = <String>[];
    if (showVersions) values.add(_selectedVersionLabel());
    if (_state.serverSupportsTranscoding) {
      values.add(
        qualityPresetLabel(
          _state.selectedQualityPreset,
          sourceBitrateKbps: showVersions ? null : _selectedSourceBitrateKbps(),
        ),
      );
    }
    return values.join(' / ');
  }

  int? _selectedSourceBitrateKbps() {
    final index = _state.selectedMediaIndex;
    if (index < 0 || index >= _state.availableVersions.length) {
      return null;
    }
    final bitrate = _state.availableVersions[index].bitrate;
    return bitrate != null && bitrate > 0 ? bitrate : null;
  }

  String _selectedVersionLabel() {
    final index = _state.selectedMediaIndex;
    if (index >= 0 && index < _state.availableVersions.length) {
      return _state.availableVersions[index].displayLabel;
    }
    return t.videoControls.versionColumnHeader;
  }

  /// Client that can describe the playing item's files, or null when there is
  /// nothing to describe: live TV, a kind with no files, or no client for the
  /// server. Mirrors the library File Info entry's gate.
  MediaServerClient? _fileInfoClient() {
    final item = _state.metadata;
    if (_state.isLive || item == null || !item.kind.hasFileInfo) return null;
    return context.tryGetMediaClientForServer(serverIdOrNull(_state.serverId));
  }

  Widget _buildMenuView() {
    final sleepTimer = SleepTimerService();
    final isDesktop = PlatformDetector.isDesktop(context);
    final fileInfoClient = _fileInfoClient();
    final item = _state.metadata;
    final watchTogether = context.watch<WatchTogetherProvider?>();
    final watchTogetherAction = watchTogether?.isInSession == true
        ? _SettingsMenuItem(
            icon: Symbols.group_rounded,
            title: t.watchTogether.title,
            valueText: t.watchTogether.participantCount(n: watchTogether!.participantCount),
            onTap: () => unawaited(
              OverlaySheetController.of(context).push<void>(builder: (_) => const WatchSessionSheet(nested: true)),
            ),
          )
        : null;
    final performanceOverlay = _SettingsToggleItem(
      pref: SettingsService.showPerformanceOverlay,
      icon: Symbols.analytics_rounded,
      title: t.videoSettings.performanceOverlay,
    );

    void openFileInfo(MediaServerClient client) => unawaited(
      PlatformDetector.isTV()
          ? showTvFileInfo(context, client, item!)
          : OverlaySheetController.of(context).push<void>(
              builder: (_) => PlayerFileInfoPage(client: client, item: item!),
            ),
    );

    void runAndClose(VoidCallback action) {
      OverlaySheetController.of(context).close();
      action();
    }

    final mobileActions = <Widget>[
      if (widget.mobileOptions) ...[
        if (_state.onCycleBoxFitMode case final cycle? when !widget.phonePopover)
          _SettingsMenuItem(
            icon: Symbols.aspect_ratio_rounded,
            title: t.videoControls.aspectRatioButton,
            valueText: switch (_state.boxFitMode) {
              1 => t.videoControls.fillScreen,
              2 => t.videoControls.stretch,
              _ => t.videoControls.letterbox,
            },
            onTap: cycle,
          ),
        if (_state.onToggleRotationLock case final toggle?)
          _SettingsMenuItem(
            icon: _state.isRotationLocked ? Symbols.screen_lock_rotation_rounded : Symbols.screen_rotation_rounded,
            title: _state.isRotationLocked ? t.videoControls.unlockRotation : t.videoControls.lockRotation,
            valueText: '',
            onTap: toggle,
          ),
        if (_state.onToggleScreenLock case final toggle?)
          _SettingsMenuItem(
            icon: Symbols.lock_rounded,
            title: t.videoControls.lockScreen,
            valueText: '',
            onTap: () => runAndClose(toggle),
          ),
        if (!widget.phonePopover && fileInfoClient != null)
          _SettingsMenuItem(
            icon: Symbols.info_rounded,
            title: t.mediaMenu.fileInfo,
            valueText: '',
            onTap: () => openFileInfo(fileInfoClient),
          ),
        if (item != null)
          _SettingsMenuItem(
            icon: Symbols.info_rounded,
            title: t.videoControls.infoButton,
            valueText: '',
            onTap: () => unawaited(
              OverlaySheetController.of(context).push<void>(
                builder: (_) => MediaInfoSheet(
                  item: item,
                  player: widget.player,
                  canControl: _state.canControl,
                  onPlayPauseRequested: _state.onPlayPauseRequested,
                ),
              ),
            ),
          ),
        if (widget.onPrevious case final previous?)
          _SettingsMenuItem(
            icon: Symbols.skip_previous_rounded,
            title: t.videoControls.previousButton,
            valueText: '',
            onTap: () => runAndClose(previous),
          ),
        if (widget.onNext case final next?)
          _SettingsMenuItem(
            icon: Symbols.skip_next_rounded,
            title: t.videoControls.nextButton,
            valueText: '',
            onTap: () => runAndClose(next),
          ),
      ],
    ];
    return SettingsWorkbench(
      key: _menuKey,
      useSettingsSurface: !widget.tvDrawer && !widget.phonePopover,
      initialSection: _activeSection,
      onSectionChanged: (section) => setState(() => _activeSection = section),
      quickActions: [
        if (!widget.phonePopover) ...mobileActions,
        if (!widget.mobileOptions && !widget.tvDrawer)
          _SettingsMenuItem(
            icon: Symbols.subtitles_rounded,
            title: t.videoControls.tracksButton,
            valueText: t.lurokaPlayer.chooseTracks,
            onTap: () => unawaited(
              OverlaySheetController.of(context).push<void>(
                builder: (_) => TrackSheet(player: widget.player, trackControlsState: _state),
              ),
            ),
          ),
        if (!widget.mobileOptions && !widget.tvDrawer && _hasVersionQuality)
          _SettingsMenuItem(
            icon: Symbols.art_track_rounded,
            title: _versionQualityTitle(),
            valueText: _versionQualityValueText(),
            onTap: () => _navigateTo(_SettingsView.versionQuality),
          ),
        // Playback Speed - hidden for live TV and when user cannot control playback
        if (_state.canControl && !_state.isLive)
          StreamBuilder<double>(
            stream: widget.player.streams.rate,
            initialData: widget.player.state.rate,
            builder: (context, snapshot) {
              final currentRate = _displayedRate(snapshot.data ?? 1.0);
              return _SettingsMenuItem(
                icon: Symbols.speed_rounded,
                title: t.videoSettings.playbackSpeed,
                valueText: formatPlaybackRate(currentRate, normalAtOne: true),
                onTap: () => _navigateTo(_SettingsView.speed),
              );
            },
          ),

        if (_state.onCycleBoxFitMode case final cycle? when widget.tvDrawer || widget.phonePopover)
          _SettingsMenuItem(
            icon: Symbols.aspect_ratio_rounded,
            title: t.videoControls.aspectRatioButton,
            valueText: switch (_boxFitMode) {
              1 => t.videoControls.fillScreen,
              2 => t.videoControls.stretch,
              _ => t.videoControls.letterbox,
            },
            onTap: () {
              setState(() => _boxFitMode = (_boxFitMode + 1) % 3);
              cycle();
            },
          ),

        // Sleep Timer
        ListenableBuilder(
          listenable: sleepTimer,
          builder: (context, _) {
            final isActive = sleepTimer.isActive;
            return _SettingsMenuItem(
              icon: Symbols.bedtime_rounded,
              title: t.videoSettings.sleepTimer,
              valueText: _formatSleepTimer(sleepTimer),
              isHighlighted: isActive,
              onTap: () => _navigateTo(_SettingsView.sleep),
            );
          },
        ),

        if ((widget.tvDrawer || widget.phonePopover) && fileInfoClient != null)
          _SettingsMenuItem(
            icon: Symbols.info_rounded,
            title: t.mediaMenu.fileInfo,
            valueText: '',
            onTap: () => openFileInfo(fileInfoClient),
          ),

        if (widget.phonePopover) ...mobileActions,

        _SettingsToggleItem(
          pref: SettingsService.autoPlayNextEpisode,
          icon: Symbols.skip_next_rounded,
          title: t.videoControls.autoPlayNext,
        ),
        if (widget.tvDrawer) ...[performanceOverlay, ?watchTogetherAction],
      ],
      sections: [
        SettingsWorkbenchSection(
          id: 'picture',
          title: t.lurokaPlayer.picture,
          icon: Symbols.tv_rounded,
          description: t.lurokaPlayer.pictureDescription,
          children: [
            if (_state.onVideoZoomChanged != null || _state.onResetVideoZoom != null)
              _SettingsMenuItem(
                icon: Symbols.zoom_in_rounded,
                title: t.videoSettings.zoom,
                valueText: _formatZoomScale(_zoomScale),
                isHighlighted: (_zoomScale - 1.0).abs() > 0.0001,
                onTap: () => _navigateTo(_SettingsView.zoom),
              ),

            if (_supportsHdrControl)
              _SettingsToggleItem(
                pref: SettingsService.enableHDR,
                icon: Symbols.hdr_strong_rounded,
                title: t.videoSettings.hdr,
                onAfterWrite: _setHdrEnabled,
              ),

            // Only meaningful where the plane can actually carry HDR, and only the
            // Linux plane lets us pick the curve: elsewhere the platform decides who
            // tone-maps.
            if (_supportsHdrControl && PlayerNative.usesLinuxVideoPlane)
              _SettingsMenuItem(
                icon: Symbols.tonality_rounded,
                title: t.videoSettings.hdrToneMapping,
                valueText: _formatHdrToneMapping(_hdrToneMapping),
                onTap: () => _navigateTo(_SettingsView.hdrToneMapping),
              ),

            if (_state.shaderService != null && _state.shaderService!.isSupported)
              _SettingsMenuItem(
                icon: Symbols.auto_fix_high_rounded,
                title: t.shaders.title,
                valueText: _shaderPresetTitle(_state.shaderService!.currentPreset),
                isHighlighted: _state.shaderService!.currentPreset.isEnabled,
                onTap: () => _navigateTo(_SettingsView.shader),
              ),
            if (_state.onToggleAmbientLighting != null)
              FocusableListTile(
                leading: AppIcon(Symbols.blur_on_rounded, fill: 1, color: Theme.of(context).colorScheme.primary),
                title: Text(t.videoControls.ambientLighting),
                trailing: ExcludeFocus(
                  child: Switch(
                    value: _state.isAmbientLightingEnabled,
                    onChanged: (_) {
                      _state.onToggleAmbientLighting?.call();
                      OverlaySheetController.of(context).close();
                    },
                  ),
                ),
                onTap: () {
                  _state.onToggleAmbientLighting?.call();
                  OverlaySheetController.of(context).close();
                },
              ),
            if (_showDebugDvConversionMode)
              _SettingsMenuItem(
                icon: Symbols.hdr_strong_rounded,
                title: t.settings.dvConversionMode,
                valueText: _formatDvConversionMode(_dvConversionMode),
                isHighlighted: _dvConversionMode != 'auto',
                onTap: () => _navigateTo(_SettingsView.dvConversion),
              ),
          ],
        ),
        SettingsWorkbenchSection(
          id: 'sound',
          title: t.lurokaPlayer.audioSettings,
          icon: Symbols.spatial_audio_rounded,
          description: t.lurokaPlayer.soundDescription,
          children: [
            if (_canResync)
              FocusableListTile(
                key: const ValueKey('resync_playback'),
                leading: AppIcon(Symbols.sync_rounded, fill: 1, color: Theme.of(context).colorScheme.primary),
                title: Text(t.videoSettings.resyncPlayback),
                subtitle: Text(
                  _resyncRequested ? t.videoSettings.resyncPlaybackDone : t.videoSettings.resyncPlaybackDescription,
                ),
                onTap: _resyncInFlight ? null : () => unawaited(_resyncPlayback()),
              ),
            _SettingsMenuItem(
              icon: Symbols.sync_rounded,
              title: t.videoSettings.audioSync,
              valueText: formatSyncOffset(_audioSyncOffset.toDouble()),
              isHighlighted: _audioSyncOffset != 0,
              onTap: () => _openSyncBar(isSubtitle: false),
            ),
            if (!widget.tvDrawer)
              _SettingsMenuItem(
                icon: Symbols.subtitles_rounded,
                title: t.videoSettings.subtitleSync,
                valueText: formatSyncOffset(_subtitleSyncOffset.toDouble()),
                isHighlighted: _subtitleSyncOffset != 0,
                onTap: () => _openSyncBar(isSubtitle: true),
              ),

            if (isDesktop)
              StreamBuilder<AudioDevice>(
                stream: widget.player.streams.audioDevice,
                initialData: widget.player.state.audioDevice,
                builder: (context, snapshot) {
                  final currentDevice = snapshot.data ?? widget.player.state.audioDevice;
                  final deviceLabel = currentDevice.description.isEmpty
                      ? currentDevice.name
                      : currentDevice.description;

                  return _SettingsMenuItem(
                    icon: Symbols.speaker_rounded,
                    title: t.videoSettings.audioOutput,
                    valueText: deviceLabel,
                    allowValueOverflow: true,
                    onTap: () => _navigateTo(_SettingsView.audioDevice),
                  );
                },
              ),

            // Audio Passthrough is not here: it configures the audio output route rather
            // than this playback, and applying it mid-stream bounces the audio renderer and
            // re-decides video tunneling. It lives in Settings > Video Playback next to
            // Tunneled Playback, which is applied the same way — at the next player start.

            // Dolby / Spatial Audio badge. The Dolby application guide requires
            // the app to reflect AVAudioSession.renderingMode; the system only
            // resolves it for routes it renders itself (AirPlay, CarPlay,
            // headphones), so it is hidden rather than shown as "not Dolby" when
            // it reports notApplicable. iOS covers iPhone, iPad, and Apple TV.
            if (Platform.isIOS) _AudioRenderingModeItem(player: widget.player),

            _SettingsToggleItem(
              pref: SettingsService.audioNormalization,
              icon: Symbols.graphic_eq_rounded,
              title: t.videoSettings.audioNormalization,
              // Normalization wins over passthrough; say so where passthrough
              // exists.
              subtitle: PlatformDetector.supportsAudioPassthrough()
                  ? t.videoSettings.audioNormalizationDisablesPassthrough
                  : null,
              onAfterWrite: widget.player.setAudioNormalization,
            ),

            _SettingsMenuItem(
              icon: Symbols.speaker_group_rounded,
              title: t.settings.audioChannelLimit,
              valueText: audioChannelLimitLabel(_displayedAudioChannelLimit),
              isHighlighted: _displayedAudioChannelLimit != AudioChannelLimit.original,
              onTap: () => _navigateTo(_SettingsView.audioChannelLimit),
            ),
          ],
        ),
        SettingsWorkbenchSection(
          id: 'tools',
          title: t.lurokaPlayer.tools,
          icon: Symbols.dashboard_rounded,
          description: t.lurokaPlayer.toolsDescription,
          children: [
            if (!widget.tvDrawer) performanceOverlay,

            // File Info for the playing item, the same breakdown as the
            // library's File Info entry. Read-only, so Watch Together guests get it.
            if (!widget.mobileOptions && !widget.tvDrawer && fileInfoClient != null)
              _SettingsMenuItem(
                icon: Symbols.info_rounded,
                title: t.mediaMenu.fileInfo,
                valueText: '',
                onTap: () => openFileInfo(fileInfoClient),
              ),

            // The Watch Together room, as the header's room pill opens it.
            if (!widget.tvDrawer) ?watchTogetherAction,

            // Debug: Trigger MPV Fallback (Android ExoPlayer only)
            if (kDebugMode && Platform.isAndroid && widget.player.playerType == 'exoplayer')
              FocusableListTile(
                leading: AppIcon(Symbols.swap_horiz_rounded, fill: 1, color: tokens(context).textMuted),
                title: const Text('Trigger MPV Fallback'),
                onTap: () {
                  const MethodChannel('com.luroka/exo_player').invokeMethod('triggerFallback');
                  OverlaySheetController.of(context).close();
                },
              ),

            if (kDebugMode)
              for (final status in const [403, 500, 404, 503])
                FocusableListTile(
                  leading: AppIcon(Symbols.bug_report_rounded, fill: 1, color: tokens(context).textMuted),
                  title: Text('Simulate HTTP $status from server'),
                  onTap: () {
                    final player = widget.player;
                    OverlaySheetController.of(context).close();
                    if (player is PlayerBase) {
                      player.debugSimulateServerHttpError(status);
                    }
                  },
                ),
          ],
        ),
      ],
    );
  }

  Widget _buildDvConversionView() {
    final modes = [
      (value: 'auto', title: t.settings.dvConversionAuto, subtitle: t.settings.dvConversionAutoDescription),
      (value: 'disabled', title: t.settings.dvConversionNative, subtitle: t.settings.dvConversionNativeDescription),
      (value: 'dv81', title: t.settings.dvConversionDv81, subtitle: t.settings.dvConversionDv81Description),
      (
        value: 'hevc_strip',
        title: t.settings.dvConversionHevcStrip,
        subtitle: t.settings.dvConversionHevcStripDescription,
      ),
    ];
    final primary = Theme.of(context).colorScheme.primary;

    return ListView(
      shrinkWrap: true,
      children: [
        for (final mode in modes)
          FocusableListTile(
            title: Text(mode.title, style: TextStyle(color: _dvConversionMode == mode.value ? primary : null)),
            subtitle: Text(mode.subtitle, style: TextStyle(color: tokens(context).textMuted, fontSize: 12)),
            trailing: _dvConversionMode == mode.value ? AppIcon(Symbols.check_rounded, fill: 1, color: primary) : null,
            onTap: () => _setDebugDvConversionMode(mode.value),
          ),
      ],
    );
  }

  Widget _buildHdrToneMappingView() {
    final modes = [
      (value: HdrToneMapping.compositor, subtitle: t.videoSettings.hdrToneMappingCompositorDescription),
      (value: HdrToneMapping.player, subtitle: t.videoSettings.hdrToneMappingPlayerDescription),
    ];
    final primary = Theme.of(context).colorScheme.primary;

    return ListView(
      children: [
        for (final mode in modes)
          FocusableListTile(
            title: Text(
              _formatHdrToneMapping(mode.value),
              style: TextStyle(color: _hdrToneMapping == mode.value ? primary : null),
            ),
            subtitle: Text(mode.subtitle, style: TextStyle(color: tokens(context).textMuted, fontSize: 12)),
            trailing: _hdrToneMapping == mode.value ? AppIcon(Symbols.check_rounded, fill: 1, color: primary) : null,
            onTap: () => _setHdrToneMapping(mode.value),
          ),
      ],
    );
  }

  Widget _buildAudioChannelLimitView() {
    final primary = Theme.of(context).colorScheme.primary;
    final selected = _displayedAudioChannelLimit;

    return ListView(
      children: [
        for (final limit in AudioChannelLimit.available(exoPlayer: _isExoPlayer))
          FocusableListTile(
            title: Text(audioChannelLimitLabel(limit), style: TextStyle(color: selected == limit ? primary : null)),
            subtitle: Text(
              audioChannelLimitDescription(limit),
              style: TextStyle(color: tokens(context).textMuted, fontSize: 12),
            ),
            trailing: selected == limit ? AppIcon(Symbols.check_rounded, fill: 1, color: primary) : null,
            onTap: () => _setAudioChannelLimit(limit),
          ),
      ],
    );
  }

  /// The rate the user chose, as opposed to what the player is momentarily
  /// running at: a Watch Together drift nudge is not a speed setting.
  double _displayedRate(double playerRate) {
    try {
      final session = context.read<WatchTogetherProvider>();
      if (session.syncOwnsRate) return session.roomRate ?? playerRate;
    } catch (_) {
      // No session provider above this sheet.
    }
    return playerRate;
  }

  Widget _buildSpeedView() {
    return StreamBuilder<double>(
      stream: widget.player.streams.rate,
      initialData: widget.player.state.rate,
      builder: (context, snapshot) {
        final currentRate = _displayedRate(snapshot.data ?? 1.0);
        const speeds = <double>[
          0.5,
          0.75,
          1.0,
          1.25,
          1.5,
          1.75,
          2.0,
          2.25,
          2.5,
          2.75,
          3.0,
          3.5,
          4.0,
          4.5,
          5.0,
          6.0,
          7.0,
          maximumPlaybackRate,
        ];

        Widget speedTile(BuildContext context, int index, [FocusNode? focusNode]) {
          final speed = speeds[index];
          final isSelected = (currentRate - speed).abs() < 0.01;
          final label = formatPlaybackRate(speed, normalAtOne: true);

          final primary = Theme.of(context).colorScheme.primary;
          return FocusableListTile(
            focusNode: focusNode,
            title: Text(label, style: TextStyle(color: isSelected ? primary : null)),
            trailing: isSelected ? AppIcon(Symbols.check_rounded, fill: 1, color: primary) : null,
            onTap: () async {
              await (_state.onRateRequested ?? widget.player.setRate)(speed);
              // Save at the configured persistence scope (global by default).
              await ScopedPlayerPrefs.write(ScopedPlayerPrefs.playbackSpeed, _state.metadata, speed);
              if (context.mounted) {
                OverlaySheetController.of(context).close(); // Close sheet after selection
              }
            },
          );
        }

        if (widget.tvDrawer) {
          return SheetSelectionColumn(
            itemCount: speeds.length,
            initialIndex: speeds.indexWhere((speed) => (currentRate - speed).abs() < .01),
            focusSelected: true,
            itemBuilder: (context, index, scope) => speedTile(context, index, scope.focusNodeFor(index)),
          );
        }
        return ListView.builder(shrinkWrap: true, itemCount: speeds.length, itemBuilder: speedTile);
      },
    );
  }

  Widget _buildZoomView() {
    const zoomPresets = [0.5, 0.75, 0.9, 1.0, 1.1, 1.2, 1.3, 1.4, 1.5, 1.75, 2.0];
    final primary = Theme.of(context).colorScheme.primary;

    return ListView(
      shrinkWrap: true,
      children: [
        FocusableListTile(
          leading: AppIcon(Symbols.restart_alt_rounded, fill: 1, color: tokens(context).textMuted),
          title: Text(t.common.reset),
          onTap: _resetZoomScale,
        ),
        for (final scale in zoomPresets)
          FocusableListTile(
            title: Text(
              _formatZoomScale(scale),
              style: TextStyle(color: (_zoomScale - scale).abs() < 0.005 ? primary : null),
            ),
            trailing: (_zoomScale - scale).abs() < 0.005
                ? AppIcon(Symbols.check_rounded, fill: 1, color: primary)
                : null,
            onTap: () => _setZoomScale(scale),
          ),
      ],
    );
  }

  Widget _buildSleepView() {
    final sleepTimer = SleepTimerService();

    return SleepTimerContent(sleepTimer: sleepTimer, onCancel: () => OverlaySheetController.of(context).close());
  }

  Widget _buildVersionQualityView() {
    return VersionQualityPicker(
      availableVersions: _state.availableVersions,
      selectedMediaIndex: _state.selectedMediaIndex,
      selectedQualityPreset: _state.selectedQualityPreset,
      serverSupportsTranscoding: _state.serverSupportsTranscoding && _state.onSwitchQualityPreset != null,
      allowVersionSelection: _state.onSwitchVersion != null,
      tvDrawer: widget.tvDrawer,
      onVersionSelected: (index) => _state.onSwitchVersion?.call(index),
      onQualitySelected: (preset) => _state.onSwitchQualityPreset?.call(preset),
    );
  }

  /// Extract the audio backend name from a device name (e.g. "coreaudio" from "coreaudio/BuiltIn").
  static String _audioBackend(String name) {
    final slash = name.indexOf('/');
    return slash > 0 ? name.substring(0, slash) : name;
  }

  /// Pretty-print a backend identifier.
  static String _formatBackend(String backend) {
    const labels = {
      'coreaudio': 'CoreAudio',
      'avfoundation': 'AVFoundation',
      'wasapi': 'WASAPI',
      'pulse': 'PulseAudio',
      'pipewire': 'PipeWire',
      'alsa': 'ALSA',
      'jack': 'JACK',
      'oss': 'OSS',
    };
    return labels[backend] ?? backend;
  }

  Widget _buildAudioDeviceView() {
    return StreamBuilder<List<AudioDevice>>(
      stream: widget.player.streams.audioDevices,
      initialData: widget.player.state.audioDevices,
      builder: (context, snapshot) {
        final devices = snapshot.data ?? [];

        return StreamBuilder<AudioDevice>(
          stream: widget.player.streams.audioDevice,
          initialData: widget.player.state.audioDevice,
          builder: (context, selectedSnapshot) {
            final currentDevice = selectedSnapshot.data ?? widget.player.state.audioDevice;

            // Check for duplicate descriptions (same physical device across multiple backends).
            final descCounts = <String, int>{};
            for (final d in devices) {
              final desc = d.description.isEmpty ? d.name : d.description;
              descCounts[desc] = (descCounts[desc] ?? 0) + 1;
            }
            final hasDuplicates = descCounts.values.any((c) => c > 1);

            if (!hasDuplicates) {
              return _buildFlatDeviceList(devices, currentDevice);
            }

            final ungrouped = <AudioDevice>[];
            final groups = <String, List<AudioDevice>>{};
            for (final d in devices) {
              final backend = _audioBackend(d.name);
              if (!d.name.contains('/')) {
                ungrouped.add(d);
              } else {
                (groups[backend] ??= []).add(d);
              }
            }

            return ListView(
              shrinkWrap: true,
              children: [
                for (final d in ungrouped) _buildDeviceTile(d, currentDevice),
                for (final entry in groups.entries) ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                    child: Text(
                      _formatBackend(entry.key),
                      style: TextStyle(color: tokens(context).textMuted, fontSize: 12, fontWeight: .w600),
                    ),
                  ),
                  for (final d in entry.value) _buildDeviceTile(d, currentDevice),
                ],
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildFlatDeviceList(List<AudioDevice> devices, AudioDevice currentDevice) {
    // The device list arrives asynchronously, so an empty list is the normal
    // first frame. Without a placeholder the shrink-wrapped page would render
    // as a bare header and then jump once devices land.
    //
    // A fixed placeholder rather than FiltersBottomSheet's hold-the-outgoing-
    // height technique: this page is entered from the menu, whose height is
    // unrelated to a device list, so holding it would be arbitrary. One small
    // upward move when the devices land beats two.
    if (devices.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: Center(
          heightFactor: 1,
          child: Text(t.videoControls.noAudioDevicesAvailable, style: TextStyle(color: tokens(context).textMuted)),
        ),
      );
    }
    return ListView.builder(
      shrinkWrap: true,
      itemCount: devices.length,
      itemBuilder: (context, index) => _buildDeviceTile(devices[index], currentDevice),
    );
  }

  Widget _buildDeviceTile(AudioDevice device, AudioDevice currentDevice) {
    final isSelected = device.name == currentDevice.name;
    final label = device.description.isEmpty ? device.name : device.description;

    final primary = Theme.of(context).colorScheme.primary;
    return FocusableListTile(
      title: Text(label, style: TextStyle(color: isSelected ? primary : null)),
      trailing: isSelected ? AppIcon(Symbols.check_rounded, fill: 1, color: primary) : null,
      onTap: () => _setAudioDevice(device),
    );
  }

  Widget _buildShaderView() {
    if (_state.shaderService == null) return const SizedBox.shrink();

    return Consumer<ShaderProvider>(
      builder: (context, shaderProvider, _) {
        final currentPreset = _state.shaderService!.currentPreset;
        final presets = shaderProvider.allPresets;

        // +1 for the import button at the end
        return ListView.builder(
          shrinkWrap: true,
          itemCount: presets.length + 1,
          itemBuilder: (context, index) {
            if (index == presets.length) {
              return FocusableListTile(
                leading: AppIcon(Symbols.add_rounded, fill: 1, color: tokens(context).textMuted),
                title: Text(t.shaders.importShader),
                onTap: () => _importCustomShader(shaderProvider),
              );
            }

            final preset = presets[index];
            final isSelected = preset.id == currentPreset.id;
            final isCustom = preset.type == ShaderPresetType.custom;
            final presetName = _shaderPresetTitle(preset);

            return FocusableListTile(
              title: Text(
                presetName,
                style: TextStyle(color: isSelected ? Theme.of(context).colorScheme.primary : null),
              ),
              subtitle: _getShaderSubtitle(preset) != null
                  ? Text(_getShaderSubtitle(preset)!, style: TextStyle(color: tokens(context).textMuted, fontSize: 12))
                  : null,
              trailing: Row(
                mainAxisSize: .min,
                children: [
                  if (isSelected) AppIcon(Symbols.check_rounded, fill: 1, color: Theme.of(context).colorScheme.primary),
                  if (isCustom) ...[
                    if (isSelected) const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () => _deleteCustomShader(shaderProvider, preset),
                      child: AppIcon(Symbols.delete_rounded, fill: 1, color: tokens(context).textMuted, size: 20),
                    ),
                  ],
                ],
              ),
              onTap: () async {
                // Disable ambient lighting when selecting a shader
                if (preset.type != ShaderPresetType.none && _state.isAmbientLightingEnabled) {
                  _state.onToggleAmbientLighting?.call();
                }
                await _state.shaderService!.applyPreset(preset);
                await ScopedPlayerPrefs.write(ScopedPlayerPrefs.shaderPreset, _state.metadata, preset.id);
                shaderProvider.setCurrentPreset(preset);
                if (!context.mounted) return;
                _state.onShaderChanged?.call();
                OverlaySheetController.of(context).close();
              },
            );
          },
        );
      },
    );
  }

  Future<void> _importCustomShader(ShaderProvider shaderProvider) async {
    final result = await FilePickerService.instance.pickFiles(type: FileType.custom, allowedExtensions: ['glsl']);

    if (result == null || result.files.isEmpty || !mounted) return;

    final filePath = result.files.first.path;
    if (filePath == null) return;

    try {
      final displayName = path.basenameWithoutExtension(filePath);
      final preset = await shaderProvider.importCustomShader(filePath, displayName);

      if (_state.shaderService != null && mounted) {
        if (preset.type != ShaderPresetType.none && _state.isAmbientLightingEnabled) {
          _state.onToggleAmbientLighting?.call();
        }
        await _state.shaderService!.applyPreset(preset);
        await ScopedPlayerPrefs.write(ScopedPlayerPrefs.shaderPreset, _state.metadata, preset.id);
        shaderProvider.setCurrentPreset(preset);
        if (!mounted) return;
        _state.onShaderChanged?.call();
      }
    } catch (_) {
      if (mounted) showErrorDialog(context, t.shaders.shaderImportFailed);
    }
  }

  Future<void> _deleteCustomShader(ShaderProvider shaderProvider, ShaderPreset preset) async {
    final confirmed = await showDeleteConfirmation(
      context,
      title: t.shaders.deleteShader,
      message: t.shaders.deleteShaderConfirm(name: preset.name),
    );
    if (!confirmed || !mounted) return;

    // If the deleted shader is active, clear it from the player first
    if (_state.shaderService!.currentPreset.id == preset.id) {
      await _state.shaderService!.applyPreset(ShaderPreset.none);
      if (mounted) _state.onShaderChanged?.call();
    }

    await shaderProvider.deleteCustomShader(preset);
  }

  String _artcnnVariantLabel(ArtCNNVariant variant) => switch (variant) {
    ArtCNNVariant.neutral => t.shaders.artcnnVariantNeutral,
    ArtCNNVariant.denoise => t.shaders.artcnnVariantDenoise,
    ArtCNNVariant.denoiseSharpen => t.shaders.artcnnVariantDenoiseSharpen,
  };

  String _anime4kQualityLabel(Anime4KQuality quality) =>
      quality == Anime4KQuality.fast ? t.shaders.qualityFast : t.shaders.qualityHQ;

  /// Localized tile title for [preset]. [ShaderPreset.name] is a stable non-localized identity string, so built-in
  /// presets are re-composed here with translated variant/quality words; `ArtCNN`/`Anime4K` and the model/mode labels
  /// are upstream shader identities and stay verbatim.
  String _shaderPresetTitle(ShaderPreset preset) {
    switch (preset.type) {
      case ShaderPresetType.none:
        return t.common.off;
      case ShaderPresetType.artcnn:
        final config = preset.artcnnConfig;
        if (config == null) return preset.name;
        if (config.variant == ArtCNNVariant.neutral) return 'ArtCNN ${config.model.label}';
        return 'ArtCNN ${config.model.label} ${_artcnnVariantLabel(config.variant)}';
      case ShaderPresetType.anime4k:
        final config = preset.anime4kConfig;
        if (config == null) return preset.name;
        return 'Anime4K ${_anime4kQualityLabel(config.quality)} ${config.mode.label}';
      case ShaderPresetType.nvscaler:
      case ShaderPresetType.custom:
        return preset.name;
    }
  }

  String? _getShaderSubtitle(ShaderPreset preset) {
    switch (preset.type) {
      case ShaderPresetType.none:
        return t.shaders.noShaderDescription;
      case ShaderPresetType.nvscaler:
        return t.shaders.nvscalerDescription;
      case ShaderPresetType.artcnn:
        if (preset.artcnnConfig != null) {
          final variant = _artcnnVariantLabel(preset.artcnnConfig!.variant);
          return '${preset.artcnnModelDisplayName} - $variant';
        }
        return null;
      case ShaderPresetType.anime4k:
        if (preset.anime4kConfig != null) {
          final quality = _anime4kQualityLabel(preset.anime4kConfig!.quality);
          final mode = preset.modeDisplayName;
          return '$quality - ${t.shaders.mode} $mode';
        }
        return null;
      case ShaderPresetType.custom:
        return t.shaders.customShaderDescription;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.embedded && _currentView == _SettingsView.menu && _activeSection == null) return _buildMenuView();
    final sleepTimer = SleepTimerService();
    final isShaderActive = _state.shaderService != null && _state.shaderService!.currentPreset.isEnabled;
    final isZoomActive = (_zoomScale - 1.0).abs() > 0.0001;
    final isIconActive =
        _currentView == _SettingsView.menu &&
        (sleepTimer.isActive || _audioSyncOffset != 0 || _subtitleSyncOffset != 0 || isShaderActive || isZoomActive);

    final onBack = _currentView != _SettingsView.menu || _activeSection != null ? _navigateBack : null;
    final content = switch (_currentView) {
      _SettingsView.menu => _buildMenuView(),
      _SettingsView.speed => _buildSpeedView(),
      _SettingsView.zoom => _buildZoomView(),
      _SettingsView.versionQuality => _buildVersionQualityView(),
      _SettingsView.sleep => _buildSleepView(),
      _SettingsView.audioDevice => _buildAudioDeviceView(),
      _SettingsView.shader => _buildShaderView(),
      _SettingsView.dvConversion => _buildDvConversionView(),
      _SettingsView.hdrToneMapping => _buildHdrToneMappingView(),
      _SettingsView.audioChannelLimit => _buildAudioChannelLimitView(),
    };
    if (widget.tvDrawer) return TvPlayerDrawer(title: _getTitle(), onBack: onBack, child: content);
    if (widget.embedded) {
      return Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onKeyEvent: (_, event) =>
            event.logicalKey.isBackKey ? handleBackKeyAction(event, _navigateBack) : KeyEventResult.ignored,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 4, end: 12),
              child: Row(
                children: [
                  BackButton(onPressed: _navigateBack),
                  Expanded(
                    child: Text(
                      _getTitle(),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Flexible(child: content),
          ],
        ),
      );
    }
    return BaseVideoControlSheet(
      title: _getTitle(),
      icon: _getIcon(),
      iconColor: () {
        if (isIconActive) return Theme.of(context).colorScheme.primary;
        if (_currentView == _SettingsView.shader && isShaderActive) return Theme.of(context).colorScheme.primary;
        return null;
      }(),
      onBack: onBack,
      phonePopover: widget.phonePopover,
      child: content,
    );
  }
}
