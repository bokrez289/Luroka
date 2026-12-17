import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../i18n/strings.g.dart';
import '../media/media_item.dart';
import '../media/media_item_types.dart';
import '../media/media_kind.dart';
import '../media/media_server_client.dart';
import '../media/watch_progress.dart';
import '../models/audio_quality_preset.dart';
import '../models/transcode_quality_preset.dart';
import '../profiles/active_profile_provider.dart';
import '../providers/watch_state_store.dart';
import '../utils/error_dialog.dart';
import '../utils/platform_detector.dart';
import '../utils/provider_extensions.dart';
import '../utils/video_player_navigation.dart';
import '../utils/watch_state_notifier.dart';
import 'cast_media_relay.dart';
import 'jellyfin_client.dart';
import 'kids_profile_service.dart';
import 'music/music_playback_service.dart';
import 'playback_coordinator.dart';
import 'playback_initialization_types.dart';
import 'playback_report_session.dart';
import 'plex_client.dart';

class CastVideoPlayback {
  static const _jumpSeconds = 10;
  static MethodChannel get _channel => defaultTargetPlatform == TargetPlatform.iOS
      ? const MethodChannel('com.luroka/cast_sender')
      : const MethodChannel('com.luroka/device');
  static const _status = MethodChannel('com.luroka/cast_status');
  static final _connectedDevice = ValueNotifier<String?>(null);
  static bool _active = false;

  static bool get developmentEnabled => kDebugMode && const bool.fromEnvironment('LUROKA_CAST_DEV');

  static bool get enabled =>
      !PlatformDetector.isTV() &&
      !PlatformDetector.isAutomotive() &&
      !KidsProfileService.instance.isActiveKids &&
      switch (defaultTargetPlatform) {
        TargetPlatform.android => Platform.isAndroid ? TvDetectionService.hasAndroidCastSender : developmentEnabled,
        TargetPlatform.iOS => Platform.isIOS || developmentEnabled,
        _ => false,
      } &&
      (!kDebugMode || developmentEnabled);

  static ValueListenable<String?> get connectedDevice => _connectedDevice;

  static String connectionLabel(String? device) => device == null
      ? 'Chromecast'
      : 'Chromecast: ${t.companionRemote.connectedTo(name: device.isEmpty ? t.companionRemote.unknownDevice : device)}';

  static Map<String, String> get labels => {
    'playLabel': t.common.play,
    'pauseLabel': t.common.pause,
    'stopLabel': t.companionRemote.remote.stop,
    'seekLabel': t.settings.seekAndTiming,
    'skipSeconds': _jumpSeconds.toString(),
    'backLabel': t.videoControls.seekBackwardButton(seconds: _jumpSeconds),
    'forwardLabel': t.videoControls.seekForwardButton(seconds: _jumpSeconds),
    'volumeLabel': t.companionRemote.remote.volume,
    'upNextLabel': t.lurokaPlayerDesign.upNext,
    'subtitlesLabel': t.companionRemote.remote.subtitles,
    'audioLabel': t.companionRemote.remote.audio,
    'previousLabel': t.music.previousTrack,
    'nextLabel': t.music.nextTrack,
    'offLabel': t.common.off,
    'okLabel': t.common.ok,
    'cancelLabel': t.common.cancel,
    'closeLabel': t.common.close,
    'connectLabel': t.common.connect,
    'connectingLabel': t.companionRemote.pairing.connecting,
    'searchingLabel': t.companionRemote.pairing.searchingForDevices,
    'loadingLabel': t.common.loading,
    'connectedLabel': t.companionRemote.connectedTo(name: '%s'),
    'unknownDeviceLabel': t.companionRemote.unknownDevice,
    'setupError': t.errors.unableToLoad(context: 'Chromecast'),
    'playError': t.messages.playbackFailed,
  };

  static Future<void> openTest(BuildContext context) async {
    try {
      if (await _openNative<bool>('openCastTest', labels) == true) return;
    } on PlatformException {
      // The native sender can be unavailable on this device.
    } on MissingPluginException {
      // This iOS build may not have installed the Cast pod.
    }
    if (context.mounted) await showErrorDialog(context, t.errors.unableToLoad(context: 'Chromecast'));
  }

  static Future<T?> _openNative<T>(String method, Map<String, Object?> arguments) {
    const MethodChannel('com.luroka/cast_connection').setMethodCallHandler((call) async {
      if (call.method == 'changed') _connectedDevice.value = call.arguments as String?;
    });
    return _channel.invokeMethod<T>(method, arguments);
  }

  /// Files outside this baseline go through receiver-compatible transcoding.
  @visibleForTesting
  static bool supportsDirectPlay(PlaybackInitializationResult result) {
    final version = result.selectedVersion;
    final source = result.mediaInfo;
    final audio = source?.audioTracks ?? [];
    return !result.usesLocalMedia &&
        !result.isTranscoding &&
        source?.partTimeline == null &&
        source?.displayCriteria?.isHdr != true &&
        (version?.resolutionHeight ?? 0) <= 1080 &&
        version?.container?.toLowerCase() == 'mp4' &&
        const ['h264', 'avc', 'avc1'].contains(version?.videoCodec?.toLowerCase()) &&
        audio.isNotEmpty &&
        audio.every((track) => track.codec?.toLowerCase() == 'aac');
  }

  static Future<void> startMusic(BuildContext context, MusicPlaybackService music, {List<MediaItem>? tracks}) async {
    if (!enabled || _active || (tracks == null && music.currentTrack == null)) return;
    final queue = (tracks ?? music.queue).toList(growable: false);
    final revision = music.queueSessionRevision;
    bool current() => context.mounted && music.queueSessionRevision == revision;
    var index = tracks == null ? music.currentIndex : 0;
    var position = tracks == null ? music.position : Duration.zero;
    var autoplay = false;
    while (current() && index >= 0 && index < queue.length) {
      final result = await _start(
        context,
        queue[index],
        isLaunchCurrent: current,
        music: music,
        positionOverride: position,
        autoplay: autoplay,
        queueIndex: index,
        queue: queue,
      );
      if (!current() || result == null) return;
      final step = result['queueStep'] as int? ?? (result['completed'] == true ? 1 : 0);
      if (step == 0 || (index + step >= queue.length && music.repeatMode == MusicRepeatMode.off)) {
        final playedPosition = result['positionMs'] as int?;
        if (tracks == null &&
            result['played'] == true &&
            playedPosition != null &&
            music.queue.length > index &&
            music.queue[index].globalKey == queue[index].globalKey) {
          await music.restoreCastPosition(index, Duration(milliseconds: playedPosition));
        }
        return;
      }
      if (result['completed'] == true && music.repeatMode == MusicRepeatMode.one && result['queueStep'] == null) {
        position = Duration.zero;
      } else {
        index += step;
        if (music.repeatMode == MusicRepeatMode.all) index %= queue.length;
        position = Duration.zero;
      }
      autoplay = true;
    }
  }

  static Future<void> start(
    BuildContext context,
    MediaItem item, {
    required bool Function() isLaunchCurrent,
    bool restart = false,
  }) async {
    int? audioId;
    Duration? position;
    while (context.mounted && isLaunchCurrent()) {
      final result = await _start(
        context,
        item,
        isLaunchCurrent: isLaunchCurrent,
        restart: restart,
        audioId: audioId,
        positionOverride: position,
        autoplay: audioId != null,
      );
      audioId = result?['audioId'] as int?;
      if (audioId == null) return;
      position = Duration(milliseconds: result?['positionMs'] as int? ?? 0);
    }
  }

  static Future<Map<String, Object?>?> _start(
    BuildContext context,
    MediaItem item, {
    required bool Function() isLaunchCurrent,
    bool restart = false,
    int? audioId,
    MusicPlaybackService? music,
    Duration? positionOverride,
    bool autoplay = false,
    int queueIndex = 0,
    List<MediaItem> queue = const [],
  }) async {
    if (!enabled ||
        _active ||
        (music == null && !item.isMovie && !item.isEpisode) ||
        !KidsProfileService.instance.allows(item)) {
      return null;
    }
    final profile = context.read<ActiveProfileProvider>();
    final owner = profile.activeId;
    final client = context.getMediaClientForItemOrNull(item);
    if (owner == null || client == null) return null;
    _active = true;
    CastMediaRelay? relay;
    PlaybackReportSnapshot? lastConfirmed;
    PlaybackReportSession? reporting;
    Future<void> Function()? stopTranscode;
    var ownerChanged = false;
    bool current() => !ownerChanged && profile.activeId == owner;
    void profileChanged() {
      if (profile.activeId == owner || ownerChanged) return;
      ownerChanged = true;
      unawaited(relay?.close());
      unawaited(_channel.invokeMethod<void>('closeCastPlayback').catchError((Object _) {}));
    }

    profile.addListener(profileChanged);
    try {
      final metadata = context.readFreshWatchState(item);
      final offset =
          positionOverride?.inMilliseconds ??
          (!restart && metadata.hasMeaningfulProgress ? metadata.viewOffsetMs ?? 0 : 0);
      final position = Duration(milliseconds: offset);
      if (!autoplay) {
        final selection = await _openNative<Map<Object?, Object?>>('pickCastReceiver', labels);
        if (selection?['connected'] != true || !current() || !context.mounted || !isLaunchCurrent()) return null;
      }
      final wifiAddress = await _channel.invokeMethod<String>('getCastWifiAddress');
      final address = wifiAddress == null ? null : InternetAddress.tryParse(wifiAddress);
      if (address == null) {
        if (context.mounted && current()) await showErrorDialog(context, t.companionRemote.errors.noNetworkInterface);
        return null;
      }

      final version = music == null ? await resolveSavedMediaVersionFor(metadata) : null;
      if (!current() || !context.mounted || !isLaunchCurrent()) return null;
      final sessionId = const Uuid().v4();
      Future<PlaybackInitializationResult> resolve({bool encode = false}) => client.getPlaybackInitialization(
        PlaybackInitializationOptions(
          metadata: metadata,
          selectedMediaIndex: version?.index ?? 0,
          selectedMediaSourceId: version?.sourceId,
          preferredVersionSignature: version?.sourceId == null ? version?.signature : null,
          sessionIdentifier: sessionId,
          transcodeSessionId: sessionId,
          qualityPreset: encode && music == null ? TranscodeQualityPreset.p1080_8mbps : TranscodeQualityPreset.original,
          audioQualityPreset: encode && music != null ? AudioQualityPreset.high : null,
          selectedAudioStreamId: audioId,
          castTranscode: encode,
          startPosition: position,
        ),
      );
      String? mediaType(PlaybackInitializationResult result) {
        if (result.usesLocalMedia || result.mediaInfo?.partTimeline != null) return null;
        if (music == null) {
          return result.isTranscoding
              ? 'application/x-mpegURL'
              : supportsDirectPlay(result)
              ? 'video/mp4'
              : null;
        }
        if (result.isTranscoding) {
          final path = Uri.tryParse(result.videoUrl ?? '')?.path.toLowerCase();
          if (path?.endsWith('.m3u8') == true) return 'application/x-mpegURL';
          if (path?.endsWith('.mp3') == true) return 'audio/mpeg';
          return null;
        }
        return switch (result.selectedVersion?.container?.toLowerCase()) {
          'mp3' => 'audio/mpeg',
          'flac' => 'audio/flac',
          'm4a' || 'mp4' when result.mediaInfo?.audioTracks.firstOrNull?.codec == 'aac' => 'audio/mp4',
          _ => null,
        };
      }

      var source = await resolve(encode: audioId != null);
      if (!current() || !context.mounted || !isLaunchCurrent()) return null;
      if (audioId == null && mediaType(source) == null && source.mediaInfo?.partTimeline == null) {
        source = await resolve(encode: true);
      }
      if (source.isTranscoding) {
        stopTranscode = switch (client) {
          final PlexClient plex => () => plex.stopCastTranscode(sessionId, music: music != null),
          final JellyfinClient jellyfin when source.playSessionId != null => () => jellyfin.stopCastTranscode(
            source.playSessionId!,
          ),
          _ => null,
        };
      }
      if (!current() || !context.mounted || !isLaunchCurrent()) return null;
      final url = source.videoUrl;
      final contentType = mediaType(source);
      if (url == null || contentType == null || (audioId != null && !source.isTranscoding)) {
        await showErrorDialog(context, t.messages.playbackFailed);
        return null;
      }
      final mediaUri = Uri.parse(url);
      final subtitles = <({Uri uri, String name, String? language})>[];
      final info = source.mediaInfo;
      final sidecars = !source.isTranscoding && music == null && client is JellyfinClient && info != null
          ? client.castSubtitleSidecars(metadata.id, info)
          : source.subtitleSidecars;
      for (final sidecar in sidecars) {
        final track = sidecar.track;
        if (!const ['vtt', 'webvtt', 'srt', 'subrip'].contains(track.codec?.toLowerCase())) continue;
        final uri = Uri.tryParse(track.uri ?? '');
        if (uri == null ||
            uri.scheme != mediaUri.scheme ||
            !uri.hasAuthority ||
            uri.userInfo.isNotEmpty ||
            uri.origin != mediaUri.origin) {
          continue;
        }
        subtitles.add((
          uri: uri,
          name: track.title ?? t.videoControls.subtitleTrack(n: subtitles.length + 1),
          language: track.language,
        ));
        if (subtitles.length == 32) break;
      }
      relay = await CastMediaRelay.open(
        address: address,
        source: mediaUri,
        headers: client.streamHeaders,
        textSubtitles: [for (final subtitle in subtitles) subtitle.uri],
        contentType: contentType,
        artwork: Uri.tryParse(
          client.thumbnailUrl(
            music == null ? metadata.artPath ?? metadata.thumbPath : metadata.thumbPath ?? metadata.artPath,
            width: 720,
            height: music == null ? 480 : 720,
          ),
        ),
      );
      if (!current() || !context.mounted || !isLaunchCurrent()) return null;
      final selection = PlaybackStreamSelection(
        mediaSourceId: source.mediaInfo?.mediaSourceId ?? source.selectedVersion?.id,
        audioStreamIndex: audioId ?? source.activeAudioStreamId,
      );
      var handedOff = false;
      Future<void>? stoppingLocalMusic;
      Future<void> stopLocalMusic() => stoppingLocalMusic ??= PlaybackCoordinator.instance.claimVideo();

      final report = reporting = PlaybackReportSession(
        client: client,
        itemId: metadata.id,
        playSessionId: source.playSessionId ?? sessionId,
        playMethod: source.playMethod ?? 'DirectPlay',
      );
      PlaybackReportSnapshot? snapshot(Map<Object?, Object?> data, String state) {
        final remoteDuration = data['durationMs'] as int? ?? 0;
        final durationMs = remoteDuration > 0 ? remoteDuration : metadata.durationMs ?? 0;
        if (durationMs <= 0) return null;
        final positionMs = (data['positionMs'] as int? ?? 0).clamp(0, durationMs);
        return PlaybackReportSnapshot(
          state: state,
          position: Duration(milliseconds: data['completed'] == true ? durationMs : positionMs),
          duration: Duration(milliseconds: durationMs),
          resolveStreamSelection: () => selection,
        );
      }

      _status.setMethodCallHandler((call) async {
        if (!current() || !isLaunchCurrent() || call.method != 'status' || call.arguments is! Map) return;
        final data = call.arguments as Map;
        if (music != null) {
          if (!handedOff) {
            handedOff = true;
            if (music.isPlaying) await music.pause();
          }
          return;
        }
        unawaited(stopLocalMusic());
        final progress = snapshot(data, data['paused'] == true ? 'paused' : 'playing');
        if (progress == null) return;
        lastConfirmed = progress;
        try {
          await report.report(progress);
        } catch (_) {
          // A lost heartbeat can be retried by the next snapshot.
        }
      });
      final repeatQueue = music?.repeatMode == MusicRepeatMode.all;
      final response = await _openNative<Map<Object?, Object?>>('openCastPlayback', {
        ...labels,
        'mediaUrl': relay.url.toString(),
        'artworkUrl': relay.artworkUrl?.toString(),
        'title': metadata.displayTitle,
        'seriesTitle': metadata.isEpisode ? metadata.grandparentTitle : null,
        'artist': music == null ? null : metadata.trackArtistTitle,
        'album': music == null ? null : metadata.albumTitle,
        'positionMs': offset,
        'durationMs': metadata.durationMs ?? 0,
        'contentType': contentType,
        'isMusic': item.kind == MediaKind.track,
        'autoplay': true,
        'previous': queueIndex > 0 || (queue.length > 1 && repeatQueue),
        'next': queueIndex + 1 < queue.length || (queue.length > 1 && repeatQueue),
        'upcoming': [
          for (var step = 1; step <= 5 && step < (repeatQueue ? queue.length : queue.length - queueIndex); step++)
            {
              'title': queue[(queueIndex + step) % queue.length].displayTitle,
              'artist': queue[(queueIndex + step) % queue.length].trackArtistTitle,
            },
        ],
        'audioTracks': [
          if (music == null)
            for (final track in source.mediaInfo?.audioTracks ?? const [])
              if (!track.external) {'id': track.id, 'name': track.label.primary},
        ],
        'audioId':
            audioId ??
            source.activeAudioStreamId ??
            source.mediaInfo?.audioTracks.where((track) => track.selected).firstOrNull?.id,
        'subtitles': [
          for (var index = 0; index < subtitles.length; index++)
            {
              'url': relay.subtitleUrl(index).toString(),
              'name': subtitles[index].name,
              'language': subtitles[index].language,
            },
        ],
      });
      final result = response?.cast<String, Object?>();
      await relay.close();
      if (result == null || !current()) return null;
      if (music != null) {
        if (!handedOff && result['played'] == true && music.isPlaying && isLaunchCurrent()) await music.pause();
        return result;
      }
      if (result['played'] == true || result['completed'] == true) {
        await stopLocalMusic();
        if (!current()) return null;
      }
      final stopped = snapshot(result, 'stopped');
      if (stopped == null) return result;
      if (report.isIdle) {
        await report.report(
          PlaybackReportSnapshot(
            state: 'playing',
            position: stopped.position,
            duration: stopped.duration,
            resolveStreamSelection: stopped.resolveStreamSelection,
          ),
        );
      }
      await report.report(stopped);
      if (!current()) return null;
      final playedTo = stopped.position.inMilliseconds;
      final durationMs = stopped.duration.inMilliseconds;
      WatchStateNotifier().notifyProgress(
        item: metadata,
        cacheServerId: client.cacheServerId,
        viewOffset: playedTo,
        duration: durationMs,
        watchedThreshold: client.watchedThreshold,
        serverAcknowledged: true,
      );
      if (isWatchedProgress(positionMs: playedTo, durationMs: durationMs, threshold: client.watchedThreshold)) {
        await client.markWatchedFromPlaybackStop(metadata);
      }
      return result;
    } catch (_) {
      if (context.mounted && current()) await showErrorDialog(context, t.messages.playbackFailed);
      return null;
    } finally {
      _status.setMethodCallHandler(null);
      profile.removeListener(profileChanged);
      await relay?.close();
      try {
        final last = lastConfirmed;
        final report = reporting;
        if (last != null && report != null && !report.isIdle && !report.isStopped) {
          await report.report(
            PlaybackReportSnapshot(
              state: 'stopped',
              position: last.position,
              duration: last.duration,
              resolveStreamSelection: last.resolveStreamSelection,
            ),
          );
        }
      } catch (_) {
        // The original account may have disconnected during playback.
      } finally {
        try {
          await stopTranscode?.call();
        } finally {
          _active = false;
        }
      }
    }
  }
}
