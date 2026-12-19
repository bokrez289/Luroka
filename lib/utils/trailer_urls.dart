/// Builds watch URLs for provider trailer references.
///
/// Four catalog providers return a bare YouTube video id (AniList
/// `trailer.id`, Simkl `trailer`, Seerr/TMDB `videos[].key`) and each used to
/// interpolate the same watch URL, so the host lived in four places.
///
/// Only normalized video IDs are handed to the embedded player.
library;

const _youTubeWatchPrefix = 'https://www.youtube.com/watch?v=';

String? youtubeTrailerKey(String url) {
  final value = url.trim();
  if (_videoId.hasMatch(value)) return value;
  final uri = Uri.tryParse(value);
  if (uri == null || !{'https', 'http'}.contains(uri.scheme) || uri.userInfo.isNotEmpty) return null;
  final segments = uri.pathSegments.where((part) => part.isNotEmpty).toList();
  final key = uri.host == 'youtu.be' || uri.host == 'www.youtu.be'
      ? segments.firstOrNull
      : _youtubeHost(uri.host)
      ? uri.queryParameters['v'] ??
            (segments.length == 2 && const {'embed', 'shorts', 'live', 'v'}.contains(segments.first)
                ? segments.last
                : null)
      : null;
  return key != null && _videoId.hasMatch(key) ? key : null;
}

final _videoId = RegExp(r'^[a-zA-Z0-9_-]{11}$');

bool _youtubeHost(String host) =>
    host == 'youtube.com' ||
    host.endsWith('.youtube.com') ||
    host == 'youtube-nocookie.com' ||
    host.endsWith('.youtube-nocookie.com');

/// Keep the selected trailer first. A failed embed shouldn't retry the same
/// video under a different provider URL, or pass a watch page to a decoder.
List<String> trailerCandidates(Iterable<String> references) {
  final result = <String>{};
  for (final reference in references) {
    final value = reference.trim();
    final key = youtubeTrailerKey(value);
    if (key != null) {
      result.add('$_youTubeWatchPrefix$key');
    } else {
      final uri = Uri.tryParse(value);
      if (uri == null ||
          uri.scheme != 'https' ||
          uri.host.isEmpty ||
          uri.userInfo.isNotEmpty ||
          _youtubeHost(uri.host) ||
          uri.host == 'youtu.be' ||
          uri.host == 'www.youtu.be') {
        continue;
      }
      result.add(value);
    }
  }
  return result.toList();
}

/// Resolves a provider trailer reference to an absolute URL.
///
/// Accepts either a bare YouTube video id or an already-absolute URL, since
/// providers are inconsistent about which they send — Seerr returns a full
/// `url` on some entries and only a `key` on others. Returns null for a
/// missing or blank reference.
String? youTubeTrailerUrl(String? reference) {
  final value = reference?.trim();
  if (value == null || value.isEmpty) return null;
  if (Uri.tryParse(value)?.hasScheme == true) return value;
  return '$_youTubeWatchPrefix$value';
}
