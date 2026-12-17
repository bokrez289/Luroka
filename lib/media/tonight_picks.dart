import 'media_item.dart';
import 'media_kind.dart';
import 'movie_copy_groups.dart';

enum TonightAnimation { include, exclude, only }

String tonightGenreKey(String genre) => genre.trim().toLowerCase();

Set<String> _genreKeys(MediaItem item) => {
  for (final genre in item.genres ?? const <String>[])
    if (genre.trim().isNotEmpty) tonightGenreKey(genre),
};

List<MediaItem> filterTonightPicks(
  Iterable<MediaItem> items, {
  int? maxMinutes,
  Set<String> genres = const {},
  TonightAnimation animation = TonightAnimation.include,
  Iterable<MediaItem> dismissed = const [],
}) {
  final movies = items.where((item) => item.kind == MediaKind.movie).toList();
  final eligible = movies.where((item) {
    if (item.isWatched || item.hasActiveProgress) return false;
    final duration = item.durationMs;
    if (maxMinutes != null && (duration == null || duration <= 0 || duration > maxMinutes * 60000)) return false;
    return genres.isEmpty || _genreKeys(item).any(genres.contains);
  }).toList();
  // Eligible copies lead their groups; another visible copy can still supply
  // an Animation tag missing on that copy.
  final groups = MovieCopyGroups([...dismissed, ...eligible, ...movies]);
  final eligibleKeys = eligible.map((item) => item.globalKey).toSet();
  final dismissedKeys = dismissed.map((item) => item.globalKey).toSet();
  return [
    for (final item in groups.items)
      if (eligibleKeys.contains(item.globalKey) &&
          !dismissedKeys.contains(item.globalKey) &&
          switch (animation) {
            TonightAnimation.include => true,
            TonightAnimation.only => groups.copiesFor(item).any(_isAnimated),
            TonightAnimation.exclude => !groups.copiesFor(item).any(_isAnimated),
          })
        item,
  ];
}

// The server's metadata language can differ from the app's display language.
const _animationGenres = {
  'animation',
  'animación',
  'animação',
  'animazione',
  'animatie',
  'animacja',
  'animáció',
  'animasjon',
  'animacija',
  'animasyon',
  'animasiya',
  'animatsiya',
  'анимация',
  'アニメーション',
  '애니메이션',
  '动画',
  '動畫',
};

bool _isAnimated(MediaItem item) => _genreKeys(item).any(_animationGenres.contains);

/// Keep the shuffled order for ties. Prefer uncovered genres, with a modest
/// preference for fewer tags when the viewer chose a genre.
MediaItem? nextTonightPick(Iterable<MediaItem> pool, Iterable<MediaItem> kept, Set<String> genres) {
  final used = kept.map((item) => item.globalKey).toSet();
  final covered = <String>{};
  for (final item in kept) {
    final tags = _genreKeys(item);
    if (genres.isEmpty) {
      covered.addAll(tags);
    } else if (genres.where((genre) => tags.contains(genre) && !covered.contains(genre)).firstOrNull
        case final genre?) {
      covered.add(genre);
    }
  }
  MediaItem? best;
  var bestScore = double.negativeInfinity;
  for (final item in pool) {
    if (used.contains(item.globalKey)) continue;
    final tags = _genreKeys(item);
    final score = genres.isEmpty
        ? (covered.isNotEmpty && tags.isNotEmpty && !tags.any(covered.contains) ? 1.0 : 0.0)
        : (tags.any((tag) => genres.contains(tag) && !covered.contains(tag)) ? 1.0 : 0.0) + 1 / (1 + tags.length);
    if (score > bestScore) {
      best = item;
      bestScore = score;
    }
  }
  return best;
}
