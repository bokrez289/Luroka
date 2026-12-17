import '../utils/external_ids.dart';
import 'media_item.dart';
import 'media_kind.dart';
import 'title_copies.dart';

/// Display state for a grouped show. Null remaining means the available
/// copies did not establish an exact count.
class ShowWatchStatus {
  const ShowWatchStatus({this.remaining});

  final int? remaining;
  bool get isWatched => remaining == 0;

  static ShowWatchStatus? pendingFor(Iterable<MediaItem> copies) =>
      copies.where((copy) => copy.kind == MediaKind.show && copy.serverId != null).skip(1).isNotEmpty
      ? const ShowWatchStatus()
      : null;

  static ShowWatchStatus fromCopies(Iterable<List<MediaItem>> copies, MediaItem Function(MediaItem) applyWatchState) {
    final episodes = <(int, int), ({ExternalIds ids, bool watched})>{};
    for (final copy in copies) {
      final seen = <(int, int), String>{};
      for (final episode in copy) {
        if (episode.kind != MediaKind.episode) continue;
        final season = episode.parentIndex;
        final number = episode.index;
        if (season == null || season < 0 || number == null || number < 1) return const ShowWatchStatus();
        final key = (season, number);
        if (seen.putIfAbsent(key, () => episode.id) != episode.id) return const ShowWatchStatus();
        final ids = libraryItemExternalIds(episode);
        final previous = episodes[key];
        if (previous != null && contradicts(previous.ids, ids)) return const ShowWatchStatus();
        episodes[key] = (
          ids: previous?.ids.fillFrom(ids) ?? ids,
          watched: previous?.watched == true || applyWatchState(episode).isWatched,
        );
      }
    }
    if (episodes.isEmpty) return const ShowWatchStatus();
    return ShowWatchStatus(remaining: episodes.values.where((episode) => !episode.watched).length);
  }
}
