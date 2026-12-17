import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/services/cast_media_relay.dart';

void main() {
  test('HLS relay rewrites nested playlists and protects stream credentials', () async {
    final address = InternetAddress.loopbackIPv4;
    final upstream = await HttpServer.bind(address, 0);
    addTearDown(() => upstream.close(force: true));
    upstream.listen((request) async {
      expect(request.uri.queryParameters['api_key'], 'server-secret');
      request.response.write(switch (request.uri.path) {
        '/Videos/movie/master.m3u8' => '#EXTM3U\n#EXT-X-STREAM-INF:BANDWIDTH=1000\nchild.m3u8?api_key=server-secret',
        '/Videos/movie/child.m3u8' => '#EXTM3U\n#EXT-X-MAP:URI="init.mp4"\n#EXTINF:4,\nclip.ts\n#EXT-X-ENDLIST',
        '/Videos/movie/clip.ts' => 'video data',
        '/Videos/movie/bad.m3u8' => '#EXTM3U\n#EXTINF:4,\n/Users/private-token/clip.ts',
        _ => 'initialization',
      });
      await request.response.close();
    });
    final receiver = HttpClient();
    addTearDown(() => receiver.close(force: true));
    Future<({int status, String body})> read(Uri uri) async {
      final response = await (await receiver.getUrl(uri)).close();
      return (status: response.statusCode, body: await utf8.decoder.bind(response).join());
    }

    Future<CastMediaRelay> open(String file) async {
      final relay = await CastMediaRelay.open(
        address: address,
        source: Uri.http('${address.address}:${upstream.port}', '/Videos/movie/$file', {'api_key': 'server-secret'}),
        headers: const {},
        contentType: 'application/x-mpegURL',
      );
      addTearDown(relay.close);
      return relay;
    }

    final relay = await open('master.m3u8');
    final master = await read(relay.url);
    expect(master.status, HttpStatus.ok);
    expect(master.body, isNot(contains('server-secret')));
    final childUrl = relay.url.resolve(master.body.trim().split('\n').last);
    final child = await read(childUrl);
    final init = RegExp(r'URI="([^"]*)"').firstMatch(child.body)!.group(1)!;
    expect((await read(childUrl.resolve(init))).body, 'initialization');
    final segment = child.body.split('\n').firstWhere((line) => line.endsWith('.ts'));
    expect((await read(childUrl.resolve(segment))).body, 'video data');
    final bad = await read((await open('bad.m3u8')).url);
    expect(bad.status, HttpStatus.badGateway);
    expect(bad.body, isEmpty);
  });

  test('relays one credentialed media URL and byte ranges without exposing credentials', () async {
    final address = InternetAddress.loopbackIPv4;
    final upstream = await HttpServer.bind(address, 0);
    addTearDown(() => upstream.close(force: true));
    var fetched = 0;
    const captions = 'WEBVTT\n\n00:00:00.000 --> 00:00:01.000\nHello\n';
    upstream.listen((request) async {
      fetched++;
      expect(request.uri.queryParameters['api_key'], 'server-secret');
      expect(request.headers.value('X-Plex-Token'), 'header-secret');
      if (request.uri.path == '/artwork.jpg') {
        request.response.headers.contentType = ContentType('image', 'jpeg');
        request.response.add(const [255, 216, 255, 217]);
        await request.response.close();
        return;
      }
      if (request.uri.path == '/captions.vtt') {
        request.response.write(captions);
        await request.response.close();
        return;
      }
      if (request.uri.path == '/captions.srt') {
        request.response.write('1\r\n00:00:00,000 --> 00:00:01,000\r\nHello\r\n');
        await request.response.close();
        return;
      }
      expect(request.uri.path, '/selected.mp4');
      if (request.headers.value(HttpHeaders.rangeHeader) == 'bytes=1-2') {
        request.response
          ..statusCode = HttpStatus.partialContent
          ..headers.set(HttpHeaders.contentRangeHeader, 'bytes 1-2/4')
          ..headers.set(HttpHeaders.acceptRangesHeader, 'bytes');
        request.response.write('bc');
      } else {
        request.response
          ..statusCode = HttpStatus.found
          ..headers.set(HttpHeaders.locationHeader, '/redirect?api_key=server-secret');
      }
      await request.response.close();
    });

    final relay = await CastMediaRelay.open(
      address: address,
      source: Uri.http('${address.address}:${upstream.port}', '/selected.mp4', {'api_key': 'server-secret'}),
      headers: {'X-Plex-Token': 'header-secret'},
      artwork: Uri.http('${address.address}:${upstream.port}', '/artwork.jpg', {'api_key': 'server-secret'}),
      textSubtitles: [
        for (final extension in ['vtt', 'srt'])
          Uri.http('${address.address}:${upstream.port}', '/captions.$extension', {'api_key': 'server-secret'}),
      ],
    );
    addTearDown(relay.close);
    expect(relay.url.hasQuery, isFalse);
    final receiver = HttpClient();
    addTearDown(() => receiver.close(force: true));
    Future<HttpClientResponse> get(Uri uri, {String? range}) async {
      final request = await receiver.getUrl(uri);
      if (range != null) request.headers.set(HttpHeaders.rangeHeader, range);
      return request.close();
    }

    final outsideSession = await get(relay.url.replace(path: '/another/video.mp4'));
    expect(outsideSession.statusCode, HttpStatus.notFound);
    await outsideSession.drain<void>();
    final invalidRange = await get(relay.url, range: 'bytes=1-2,3-4');
    expect(invalidRange.statusCode, HttpStatus.badRequest);
    await invalidRange.drain<void>();
    expect(fetched, 0);

    final media = await get(relay.url, range: 'bytes=1-2');
    expect(media.statusCode, HttpStatus.partialContent);
    expect(media.headers.value(HttpHeaders.contentRangeHeader), 'bytes 1-2/4');
    expect(media.headers.value('X-Plex-Token'), isNull);
    expect(media.headers.contentType?.mimeType, 'video/mp4');
    expect(await media.expand((bytes) => bytes).toList(), [98, 99]);

    final redirect = await get(relay.url);
    expect(redirect.statusCode, HttpStatus.badGateway);
    expect(redirect.headers.value(HttpHeaders.locationHeader), isNull);
    await redirect.drain<void>();

    final subtitle = await get(relay.subtitleUrl(0));
    expect(subtitle.statusCode, HttpStatus.ok);
    expect(subtitle.headers.contentType?.mimeType, 'text/vtt');
    expect(subtitle.headers.value('Access-Control-Allow-Origin'), '*');
    expect(String.fromCharCodes(await subtitle.expand((bytes) => bytes).toList()), captions);
    final subRip = await get(relay.subtitleUrl(1));
    expect(subRip.headers.contentType?.mimeType, 'text/vtt');
    expect(await utf8.decoder.bind(subRip).join(), captions);
    final artwork = await get(relay.artworkUrl!);
    expect(relay.artworkUrl!.hasQuery, isFalse);
    expect(artwork.headers.contentType?.mimeType, 'image/jpeg');
    expect(await artwork.expand((bytes) => bytes).toList(), [255, 216, 255, 217]);
    await expectLater(
      CastMediaRelay.open(
        address: address,
        source: Uri.http('${address.address}:${upstream.port}', '/selected.mp4'),
        headers: const {},
        textSubtitles: [Uri.parse('https://other.invalid/subtitles.vtt')],
      ),
      throwsFormatException,
    );
    expect(fetched, 5);
  });
}
