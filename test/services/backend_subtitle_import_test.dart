import 'dart:io';

import 'package:drift/native.dart';
import 'package:luroka/database/app_database.dart';
import 'package:luroka/services/plex_api_cache.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:luroka/services/device_subtitle_files.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import '../test_helpers/backend_client_fixtures.dart';
import '../test_helpers/io_fakes.dart';

void main() {
  test('Plex posts the original file bytes to the selected item', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    PlexApiCache.initialize(db);
    addTearDown(db.close);
    final client = testPlexClient(handler: (r) async {
      expect(r.method, 'POST');
      expect(r.url.path, '/library/metadata/43/subtitles');
      expect(r.url.queryParameters['title'], 'Subtitle.en.srt');
      expect(r.url.queryParameters['format'], 'srt');
      expect(r.bodyBytes, [49, 255]);
      return http.Response('', 200);
    });
    addTearDown(client.close);
    await client.uploadSubtitle('43', language: 'en', format: 'srt', bytes: [49, 255]);
  });

  test('Emby local subtitles reopen only for the matching connection, title and version', () async {
    final tmp = await Directory.systemTemp.createTemp();
    final original = PathProviderPlatform.instance;
    PathProviderPlatform.instance = FakePathProvider(tmp);
    addTearDown(() async {
      PathProviderPlatform.instance = original;
      await tmp.delete(recursive: true);
    });
    await DeviceSubtitleFiles.save('user', '43', 'v1', 'en', 'srt', [49, 50]);
    final sidecar = (await DeviceSubtitleFiles.read('user', '43', 'v1')).single;
    expect(await File.fromUri(Uri.parse(sidecar.track.uri!)).readAsBytes(), [49, 50]);
    expect(sidecar.preload, true);
    expect(await DeviceSubtitleFiles.read('other', '43', 'v1'), isEmpty);
    expect(await DeviceSubtitleFiles.read('user', '44', 'v1'), isEmpty);
    expect(await DeviceSubtitleFiles.read('user', '43', 'v2'), isEmpty);
  });
}
