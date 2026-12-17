import 'package:flutter/material.dart';

import '../../../media/media_item.dart';
import '../../../focus/transport_keys.dart';
import '../../../media/media_version.dart';
import '../../../media/media_source_info.dart';
import '../../../models/transcode_quality_preset.dart';
import '../../../mpv/mpv.dart';
import '../../../services/playback_initialization_types.dart';
import '../../../services/playback_subtitle_resolver.dart';
import '../../../services/track_selection_service.dart';
import '../../../services/shader_service.dart';
import '../helpers/track_filter_helper.dart';

enum SubtitleDownloadApplyOutcome { applied, timedOut, busy, superseded, unavailable, failed }

/// Immutable configuration for track/chapter control widgets.
class TrackControlsState {
  final List<MediaVersion> availableVersions;
  final int selectedMediaIndex;
  final TranscodeQualityPreset selectedQualityPreset;
  final bool serverSupportsTranscoding;
  final bool isTranscoding;
  final List<MediaAudioTrack> sourceAudioTracks;
  final int? selectedAudioStreamId;
  final List<MediaSubtitleTrack> sourceSubtitleTracks;
  final PlaybackSourceSubtitleChoice? selectedSubtitleChoice;
  final int? selectedSecondarySubtitleStreamId;
  final List<PlaybackSubtitleSidecar> sourceSubtitleSidecars;
  final int? sourcePartId;
  final String? mediaSourceId;

  final int boxFitMode;
  final double videoZoomScale;
  final int audioSyncOffset;
  final int subtitleSyncOffset;
  final bool isRotationLocked;
  final bool isFullscreen;
  final bool isAlwaysOnTop;
  final VoidCallback? onTogglePIPMode;
  final VoidCallback? onCycleBoxFitMode;
  final ValueChanged<double>? onVideoZoomChanged;
  final VoidCallback? onResetVideoZoom;
  final VoidCallback? onToggleRotationLock;
  final VoidCallback? onToggleScreenLock;
  final VoidCallback? onToggleFullscreen;
  final VoidCallback? onToggleAlwaysOnTop;
  final Function(int)? onSwitchVersion;
  final ValueChanged<TranscodeQualityPreset>? onSwitchQualityPreset;
  final Future<void> Function(int)? onSwitchAudioStreamId;
  final Future<void> Function(PlaybackSourceSubtitleChoice)? onSwitchSubtitle;
  final Function(AudioTrack)? onAudioTrackChanged;
  final Function(SubtitleTrack)? onSubtitleTrackChanged;
  final Function(SubtitleTrack)? onSecondarySubtitleTrackChanged;

  /// Applies a playback rate chosen in the settings sheet. Supplied by the
  /// player surface so a Watch Together room hears about it; the sheet falls
  /// back to [Player.setRate] when absent.
  final Future<void> Function(double rate)? onRateRequested;
  final Future<void> Function(TransportCommand command)? onPlayPauseRequested;
  final VoidCallback? onCancelAutoHide;
  final VoidCallback? onStartAutoHide;
  final String? serverId;
  final ShaderService? shaderService;
  final VoidCallback? onShaderChanged;
  final bool isAmbientLightingEnabled;
  final VoidCallback? onToggleAmbientLighting;
  final bool canControl;
  final bool isLive;
  final bool subtitlesVisible;
  final bool showQueueButton;
  final Function(MediaItem)? onQueueItemSelected;
  final String ratingKey;
  final String? mediaTitle;

  /// Item currently playing, used to key scope-persisted player settings
  /// ([ScopedPlayerPrefs]). Null only for embedders without item identity.
  final MediaItem? metadata;
  final Future<SubtitleDownloadApplyOutcome> Function({required String serverId, required String ratingKey})?
  onSubtitleDownloaded;
  final Future<SubtitleDownloadApplyOutcome> Function({
    required String serverId,
    required String ratingKey,
    required Set<int> previousSourceIds,
  })?
  onSubtitleDownloadedWithBaseline;

  /// Whether the active server exposes an online subtitle provider.
  final bool subtitleSearchSupported;
  final bool canUploadSubtitles;

  const TrackControlsState({
    this.availableVersions = const [],
    this.selectedMediaIndex = 0,
    this.selectedQualityPreset = TranscodeQualityPreset.original,
    this.serverSupportsTranscoding = false,
    this.isTranscoding = false,
    this.sourceAudioTracks = const [],
    this.selectedAudioStreamId,
    this.sourceSubtitleTracks = const [],
    this.selectedSubtitleChoice,
    this.selectedSecondarySubtitleStreamId,
    this.sourceSubtitleSidecars = const <PlaybackSubtitleSidecar>[],
    this.sourcePartId,
    this.mediaSourceId,
    this.boxFitMode = 0,
    this.videoZoomScale = 1.0,
    this.audioSyncOffset = 0,
    this.subtitleSyncOffset = 0,
    this.isRotationLocked = false,
    this.isFullscreen = false,
    this.isAlwaysOnTop = false,
    this.onTogglePIPMode,
    this.onCycleBoxFitMode,
    this.onVideoZoomChanged,
    this.onResetVideoZoom,
    this.onToggleRotationLock,
    this.onToggleScreenLock,
    this.onToggleFullscreen,
    this.onToggleAlwaysOnTop,
    this.onSwitchVersion,
    this.onSwitchQualityPreset,
    this.onSwitchAudioStreamId,
    this.onSwitchSubtitle,
    this.onAudioTrackChanged,
    this.onSubtitleTrackChanged,
    this.onSecondarySubtitleTrackChanged,
    this.onRateRequested,
    this.onPlayPauseRequested,
    this.onCancelAutoHide,
    this.onStartAutoHide,
    this.serverId,
    this.metadata,
    this.shaderService,
    this.onShaderChanged,
    this.isAmbientLightingEnabled = false,
    this.onToggleAmbientLighting,
    this.canControl = true,
    this.isLive = false,
    this.subtitlesVisible = true,
    this.showQueueButton = false,
    this.onQueueItemSelected,
    this.ratingKey = '',
    this.mediaTitle,
    this.onSubtitleDownloaded,
    this.onSubtitleDownloadedWithBaseline,
    this.subtitleSearchSupported = true,
    this.canUploadSubtitles = false,
  });

  /// Transcoded subtitle choices must be negotiated with the server and
  /// therefore replace the native rendition track list. A live session's
  /// server-side tracks work the same way — the stream is rebuilt with the
  /// chosen track burned in (Plex live DVB subtitles, issue) — while a
  /// live stream that exposes none keeps the native list (in-band CEA
  /// captions, issue).
  bool get canUseSourceSubtitles =>
      (isTranscoding || isLive) && sourceSubtitleTracks.isNotEmpty && onSwitchSubtitle != null;

  bool get canUseSourceAudio =>
      (isTranscoding || sourceAudioTracks.any((track) => track.isExternal)) &&
      sourceAudioTracks.length > 1 &&
      onSwitchAudioStreamId != null;

  MediaAudioTrack? playingSourceAudio(TrackSelection selection, List<AudioTrack> mpvTracks) {
    final explicit = sourceAudioTracks.where((track) => track.id == selectedAudioStreamId).firstOrNull;
    if (explicit != null) return explicit;
    // A transcoded rendition carries no native track identity for the source.
    if (isTranscoding) return sourceAudioTracks.where((track) => track.selected).firstOrNull;
    return playingSourceAudioTrack(
      selectedMpvTrack: selection.audio,
      mpvTracks: mpvTracks,
      sourceTracks: sourceAudioTracks,
    );
  }

  PlaybackSourceSubtitleChoice playingSourceSubtitle(TrackSelection selection) {
    const off = PlaybackSourceSubtitleChoice.off();
    final choice = selectedSubtitleChoice;
    if (choice == null || choice.isOff || !sourceSubtitleTracks.any((track) => track.id == choice.sourceStreamId)) {
      return off;
    }
    // A server choice alone doesn't guarantee the engine found the track.
    final engineSubtitle = selection.subtitle;
    return burnsSelectedSubtitle || (engineSubtitle != null && engineSubtitle.id != SubtitleTrack.off.id)
        ? choice
        : off;
  }

  /// Whether the selected source subtitle reaches the screen as burned-in
  /// pixels rather than as a native track. Rationale, including why live
  /// counts as a transcode, on [PlaybackSubtitleResolver.burnsCurrentSelection].
  ///
  /// When this is true the engine exposes no subtitle track for the selection
  /// and can never confirm it, so an engine cross-check must not be applied.
  bool get burnsSelectedSubtitle => PlaybackSubtitleResolver.burnsCurrentSelection(
    isTranscoding: isTranscoding,
    isLive: isLive,
    choice: selectedSubtitleChoice,
    sidecars: sourceSubtitleSidecars,
  );

  /// Direct play keeps embedded/native switching instant while still exposing
  /// unloaded server sidecars that require one source reopen when selected.
  List<MediaSubtitleTrack> get directPlaySourceSidecars => !isTranscoding && onSwitchSubtitle != null
      ? sourceSubtitleTracks
            .where(
              (track) => sourceSubtitleSidecars.any(
                (sidecar) => sidecar.sourceStreamId != null && sidecar.sourceStreamId == track.id,
              ),
            )
            .toList(growable: false)
      : const <MediaSubtitleTrack>[];

  /// External subtitle search needs both a searchable media item and a server
  /// that can proxy the provider request.
  bool get canSearchSubtitles =>
      ratingKey.isNotEmpty && serverId != null && serverId!.isNotEmpty && subtitleSearchSupported;

  /// Whether the track sheet should expose subtitle controls at all. This is
  /// the single source of truth shared by the toolbar icon and the sheet layout.
  bool hasSubtitleControls(Tracks? tracks) {
    final playerSubtitles = tracks?.subtitle ?? const <SubtitleTrack>[];
    return canUseSourceSubtitles ||
        directPlaySourceSidecars.isNotEmpty ||
        TrackFilterHelper.hasTracks<SubtitleTrack>(playerSubtitles) ||
        canSearchSubtitles ||
        canUploadSubtitles;
  }
}
