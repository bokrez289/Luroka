import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:path_provider/path_provider.dart';

import '../mpv/models.dart';
import 'playback_initialization_types.dart';

/// Emby has no documented arbitrary-file upload route. Keep imported tracks
/// private to this connection, title and media version in the device cache.
class DeviceSubtitleFiles {
  static Future<Directory> _folder(String connection, String item, String? version) async {
    final key = sha256.convert(utf8.encode(jsonEncode([connection, item, version])));
    return Directory('${(await getTemporaryDirectory()).path}/imported-subtitles/$key');
  }

  static Future<void> save(
    String connection,
    String item,
    String? version,
    String language,
    String format,
    List<int> bytes,
  ) async {
    if (!RegExp(r'^[a-z]{2,3}$').hasMatch(language) ||
        !const {'srt', 'ass', 'ssa', 'vtt'}.contains(format) ||
        bytes.isEmpty ||
        bytes.length > 5 * 1024 * 1024) {
      throw ArgumentError('Invalid subtitle');
    }
    final folder = await _folder(connection, item, version);
    await folder.create(recursive: true);
    final staging = await folder.createTemp('pending-');
    try {
      final file = await File('${staging.path}/subtitle').writeAsBytes(bytes, flush: true);
      await file.rename('${folder.path}/$language.$format');
    } finally {
      await staging.delete(recursive: true);
    }
  }

  static Future<List<PlaybackSubtitleSidecar>> read(String connection, String item, String? version) async {
    final result = <PlaybackSubtitleSidecar>[];
    for (final scope in {version, null}) {
      final folder = await _folder(connection, item, scope);
      if (!await folder.exists()) continue;
      await for (final file in folder.list(followLinks: false)) {
        if (file is! File) continue;
        final match = RegExp(r'^([a-z]{2,3})\.(srt|ass|ssa|vtt)$').firstMatch(file.uri.pathSegments.last);
        if (match == null) continue;
        result.add(
          PlaybackSubtitleSidecar(
            sourceStreamId: null,
            preload: true,
            track: SubtitleTrack.uri(
              file.uri.toString(),
              title: file.uri.pathSegments.last,
              language: match[1],
              codec: match[2],
            ),
          ),
        );
      }
    }
    return result;
  }
}
