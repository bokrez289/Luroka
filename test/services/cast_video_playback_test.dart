import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/media/media_display_criteria.dart';
import 'package:luroka/media/media_source_info.dart';
import 'package:luroka/media/media_version.dart';
import 'package:luroka/services/cast_video_playback.dart';
import 'package:luroka/services/playback_initialization_types.dart';

void main() {
  test('direct Cast playback accepts only compatible online copies', () {
    PlaybackInitializationResult source({
      String container = 'mp4',
      String video = 'h264',
      String audio = 'aac',
      bool offline = false,
      bool transcode = false,
      String? transfer,
    }) => PlaybackInitializationResult(
      availableVersions: [MediaVersion(id: 'version', container: container, videoCodec: video)],
      isOffline: offline,
      isTranscoding: transcode,
      mediaInfo: MediaSourceInfo(
        videoUrl: 'https://example.test/stream',
        audioTracks: [MediaAudioTrack(id: 1, codec: audio, selected: true)],
        subtitleTracks: [],
        chapters: [],
        displayCriteria: MediaDisplayCriteria(transfer: transfer),
      ),
    );

    expect(CastVideoPlayback.supportsDirectPlay(source()), isTrue);
    for (final incompatible in [
      source(container: 'mkv'),
      source(video: 'hevc'),
      source(audio: 'eac3'),
      source(offline: true),
      source(transcode: true),
      source(transfer: 'smpte2084'),
    ]) {
      expect(CastVideoPlayback.supportsDirectPlay(incompatible), isFalse);
    }
  });
}
