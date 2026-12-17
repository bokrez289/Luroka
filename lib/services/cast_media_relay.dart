import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

/// Serves one selected movie or episode on one Wi-Fi address. The receiver
/// gets a temporary URL; the server URL and auth stay on the phone.
class CastMediaRelay {
  CastMediaRelay._(this._server, this.url, this._sources, this._headers, this._contentType);

  final HttpServer _server;
  final Uri url;
  final Map<String, Uri> _sources;
  final Map<String, String> _headers;
  final String _contentType;
  final _hlsPaths = <Uri, String>{};
  final HttpClient _client = HttpClient()
    ..autoUncompress = false
    ..connectionTimeout = const Duration(seconds: 10);
  late final Timer _expiry;
  int _activeRequests = 0;
  bool _closed = false;

  static Future<CastMediaRelay> open({
    required InternetAddress address,
    required Uri source,
    required Map<String, String> headers,
    List<Uri> textSubtitles = const [],
    String contentType = 'video/mp4',
    Uri? artwork,
  }) async {
    if ((source.scheme != 'https' && source.scheme != 'http') || !source.hasAuthority || source.userInfo.isNotEmpty) {
      throw const FormatException('Invalid Cast media source');
    }
    if (textSubtitles.length > 32 ||
        textSubtitles.any(
          (uri) =>
              uri.scheme != source.scheme ||
              !uri.hasAuthority ||
              uri.userInfo.isNotEmpty ||
              uri.origin != source.origin,
        )) {
      throw const FormatException('Invalid Cast subtitle source');
    }
    if (artwork != null &&
        (artwork.scheme != source.scheme ||
            !artwork.hasAuthority ||
            artwork.userInfo.isNotEmpty ||
            artwork.origin != source.origin)) {
      artwork = null;
    }
    final server = await HttpServer.bind(address, 0);
    final random = Random.secure();
    final token = base64UrlEncode(List.generate(24, (_) => random.nextInt(256)));
    final name = switch (contentType) {
      'application/x-mpegURL' => 'stream.m3u8',
      'audio/mpeg' => 'track.mp3',
      'audio/mp4' => 'track.m4a',
      'audio/flac' => 'track.flac',
      _ => 'video.mp4',
    };
    final relay = CastMediaRelay._(
      server,
      Uri(scheme: 'http', host: address.address, port: server.port, path: '/$token/$name'),
      {
        '/$token/$name': source,
        for (var index = 0; index < textSubtitles.length; index++) '/$token/subtitle-$index.vtt': textSubtitles[index],
        '/$token/artwork': ?artwork,
      },
      Map.unmodifiable(headers),
      contentType,
    );
    relay._expiry = Timer(const Duration(hours: 8), () => unawaited(relay.close()));
    server.listen(relay._serve, onError: (Object _) => unawaited(relay.close()));
    return relay;
  }

  Uri subtitleUrl(int index) => url.resolve('subtitle-$index.vtt');
  Uri? get artworkUrl {
    final artwork = url.resolve('artwork');
    return _sources.containsKey(artwork.path) ? artwork : null;
  }

  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    _expiry.cancel();
    _client.close(force: true);
    await _server.close(force: true);
  }

  static final _byteRange = RegExp(r'^bytes=(?:[0-9]{1,19}-[0-9]{0,19}|-[0-9]{1,19})$');

  Future<void> _serve(HttpRequest request) async {
    final response = request.response;
    var serving = false;
    try {
      final path = request.uri.path;
      final source = _sources[path];
      if (_closed ||
          source == null ||
          request.uri.hasQuery ||
          request.headers.value(HttpHeaders.hostHeader) != url.authority) {
        response.statusCode = HttpStatus.notFound;
        return;
      }

      response.headers
        ..set(HttpHeaders.cacheControlHeader, 'no-store')
        ..set('X-Content-Type-Options', 'nosniff')
        ..set('Access-Control-Allow-Origin', '*')
        ..set('Access-Control-Allow-Methods', 'GET, HEAD, OPTIONS')
        ..set('Access-Control-Allow-Headers', 'Range, Content-Type, Accept-Encoding')
        ..set('Access-Control-Expose-Headers', 'Accept-Ranges, Content-Length, Content-Range');
      if (request.method == 'OPTIONS') {
        if (request.headers.value('Access-Control-Request-Private-Network') == 'true') {
          response.headers.set('Access-Control-Allow-Private-Network', 'true');
        }
        response.statusCode = HttpStatus.noContent;
        return;
      }
      if (request.method != 'GET' && request.method != 'HEAD') {
        response.statusCode = HttpStatus.methodNotAllowed;
        return;
      }
      final isSubtitle = request.uri.pathSegments.last.startsWith('subtitle-');
      final isArtwork = request.uri.pathSegments.last == 'artwork';
      final isPlaylist = _contentType == 'application/x-mpegURL' && path.endsWith('.m3u8');
      final range = isSubtitle || isPlaylist || isArtwork ? null : request.headers[HttpHeaders.rangeHeader]?.join(',');
      if (range != null && !_byteRange.hasMatch(range)) {
        response.statusCode = HttpStatus.badRequest;
        return;
      }
      if (_activeRequests >= 4) {
        response.statusCode = HttpStatus.serviceUnavailable;
        return;
      }
      _activeRequests++;
      serving = true;

      final upstreamRequest = await _client.openUrl(request.method, source);
      upstreamRequest.followRedirects = false;
      _headers.forEach(upstreamRequest.headers.set);
      upstreamRequest.headers.set(HttpHeaders.acceptEncodingHeader, 'identity');
      if (range != null) upstreamRequest.headers.set(HttpHeaders.rangeHeader, range);
      final upstream = await upstreamRequest.close().timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          upstreamRequest.abort();
          throw TimeoutException('Cast media headers');
        },
      );
      final status = upstream.statusCode;
      if (isSubtitle) {
        await _serveSubtitle(request.method, response, upstream);
        return;
      }
      if (isArtwork) {
        await _serveArtwork(request.method, response, upstream);
        return;
      }
      if (isPlaylist) {
        await _servePlaylist(request.method, response, upstream, source);
        return;
      }
      if (status != HttpStatus.ok &&
          status != HttpStatus.partialContent &&
          status != HttpStatus.requestedRangeNotSatisfiable) {
        await upstream.listen(null).cancel();
        response.statusCode = HttpStatus.badGateway;
        return;
      }
      response.statusCode = status;
      for (final header in [HttpHeaders.acceptRangesHeader, HttpHeaders.contentRangeHeader]) {
        final value = upstream.headers.value(header);
        if (value != null) response.headers.set(header, value);
      }
      if (status == HttpStatus.requestedRangeNotSatisfiable) {
        await upstream.listen(null).cancel();
        return;
      }
      response.headers.contentType = ContentType.parse(
        path == url.path ? _contentType : upstream.headers.contentType?.mimeType ?? 'application/octet-stream',
      );
      if (upstream.contentLength >= 0) response.contentLength = upstream.contentLength;
      if (request.method == 'HEAD') {
        await upstream.drain<void>();
      } else {
        await response.addStream(upstream.timeout(const Duration(seconds: 30)));
      }
    } catch (_) {
      // Do not surface response bodies, redirect locations, or upstream URLs.
      try {
        response.statusCode = HttpStatus.badGateway;
      } on StateError {
        // A streaming response may already have sent its headers.
      }
    } finally {
      try {
        await response.close();
      } catch (_) {
        // The receiver may have canceled a range request while seeking.
      } finally {
        if (serving) _activeRequests--;
      }
    }
  }

  Future<void> _serveSubtitle(String method, HttpResponse response, HttpClientResponse upstream) async {
    const maxLength = 2 * 1024 * 1024;
    if (upstream.statusCode != HttpStatus.ok || upstream.contentLength > maxLength) {
      await upstream.listen(null).cancel();
      response.statusCode = HttpStatus.badGateway;
      return;
    }
    response.headers.contentType = ContentType('text', 'vtt', charset: 'utf-8');
    if (method == 'HEAD') {
      await upstream.drain<void>();
      return;
    }
    final text = await _boundedText(upstream, maxLength);
    final vtt = text.startsWith('WEBVTT') ? text : _srtToWebVtt(text);
    if (vtt == null) {
      response.statusCode = HttpStatus.badGateway;
      return;
    }
    response.write(vtt);
  }

  static final _srtTime = RegExp(r'^(\d{2,}:\d{2}:\d{2})[,.](\d{3})\s+-->\s+(\d{2,}:\d{2}:\d{2})[,.](\d{3})(?: .*)?$');

  String? _srtToWebVtt(String text) {
    final cues = <String>[];
    final normalized = text.replaceAll('\r\n', '\n').trim();
    for (final block in normalized.split(RegExp(r'\n\s*\n'))) {
      final lines = block.split('\n');
      final timeIndex = int.tryParse(lines.first.trim()) == null ? 0 : 1;
      if (lines.length <= timeIndex + 1) continue;
      final time = _srtTime.firstMatch(lines[timeIndex].trim());
      if (time == null) continue;
      cues.add('${time[1]}.${time[2]} --> ${time[3]}.${time[4]}\n${lines.skip(timeIndex + 1).join('\n')}');
    }
    return cues.isEmpty ? null : 'WEBVTT\n\n${cues.join('\n\n')}\n';
  }

  Future<String> _boundedText(HttpClientResponse upstream, int maxLength) async {
    return utf8.decode(await _boundedBytes(upstream, maxLength));
  }

  Future<Uint8List> _boundedBytes(HttpClientResponse upstream, int maxLength) async {
    final bytes = BytesBuilder(copy: false);
    await for (final chunk in upstream.timeout(const Duration(seconds: 10))) {
      if (bytes.length + chunk.length > maxLength) throw const FormatException('Cast text exceeds limit');
      bytes.add(chunk);
    }
    return bytes.takeBytes();
  }

  Future<void> _serveArtwork(String method, HttpResponse response, HttpClientResponse upstream) async {
    const maxLength = 2 * 1024 * 1024;
    final type = upstream.headers.contentType?.mimeType;
    if (upstream.statusCode != HttpStatus.ok ||
        upstream.contentLength > maxLength ||
        !const {'image/jpeg', 'image/png', 'image/webp'}.contains(type)) {
      await upstream.listen(null).cancel();
      response.statusCode = HttpStatus.badGateway;
      return;
    }
    response.headers.contentType = ContentType.parse(type!);
    if (method == 'HEAD') {
      await upstream.drain<void>();
      return;
    }
    final bytes = await _boundedBytes(upstream, maxLength);
    response.contentLength = bytes.length;
    response.add(bytes);
  }

  static final _uriAttribute = RegExp(r'\bURI="([^"]*)"');
  static final _hlsExtension = RegExp(r'\.(m3u8|ts|m4s|mp4|aac|mp3|vtt|key)$', caseSensitive: false);

  Future<void> _servePlaylist(String method, HttpResponse response, HttpClientResponse upstream, Uri source) async {
    const maxLength = 1024 * 1024;
    if (upstream.statusCode != HttpStatus.ok || upstream.contentLength > maxLength) {
      await upstream.listen(null).cancel();
      response.statusCode = HttpStatus.badGateway;
      return;
    }
    response.headers.contentType = ContentType.parse(_contentType);
    if (method == 'HEAD') {
      await upstream.drain<void>();
      return;
    }
    final playlist = await _boundedText(upstream, maxLength);
    if (!playlist.startsWith('#EXTM3U')) throw const FormatException('Invalid Cast playlist');
    final root = _sources[url.path]!;
    String register(String reference) {
      var target = source.resolve(reference);
      if (target.scheme != root.scheme ||
          !target.hasAuthority ||
          target.userInfo.isNotEmpty ||
          target.origin != root.origin ||
          !target.path.startsWith(root.path.substring(0, root.path.lastIndexOf('/') + 1))) {
        throw const FormatException('Unexpected Cast playlist resource');
      }
      final auth = root.queryParameters.entries.where((entry) {
        return const {'api_key', 'x-plex-token', 'x-emby-token'}.contains(entry.key.toLowerCase());
      });
      if (auth.isNotEmpty) {
        target = target.replace(
          queryParameters: {...target.queryParameters, for (final entry in auth) entry.key: entry.value},
        );
      }
      return _hlsPaths.putIfAbsent(target, () {
        if (_hlsPaths.length >= 16384) throw const FormatException('Too many Cast playlist resources');
        final extension = _hlsExtension.firstMatch(target.path)?.group(1)?.toLowerCase() ?? 'bin';
        final name = 'media-${_hlsPaths.length}.$extension';
        _sources[url.resolve(name).path] = target;
        return name;
      });
    }

    final rewritten = const LineSplitter()
        .convert(playlist)
        .where(
          (line) =>
              !line.startsWith('#') ||
              (line.startsWith('#EXT') && !line.startsWith('#EXT-X-DEFINE') && !line.startsWith('#EXT-X-SESSION-DATA')),
        )
        .map(
          (line) => line.isEmpty
              ? line
              : line.startsWith('#')
              ? line.replaceAllMapped(_uriAttribute, (match) => 'URI="${register(match[1]!)}"')
              : register(line.trim()),
        )
        .join('\n');
    response.write('$rewritten\n');
  }
}
