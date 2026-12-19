import 'media_item.dart';
import 'media_kind.dart';

String recentEpisodeKey(MediaItem item) =>
    item.index != null && item.parentIndex != null ? '${item.parentIndex}:${item.index}' : item.globalKey;

/// A library import can include weeks of backfill. Only a shared premiere
/// date and consecutive numbers are evidence of a multi-episode release.
List<MediaItem> latestEpisodeRelease(Iterable<MediaItem> items) {
  final rows = {for (final e in items) recentEpisodeKey(e): e}.values.toList();
  if (rows.length < 2) return rows;
  DateTime? day(MediaItem e) => DateTime.tryParse((e.originallyAvailableAt ?? '').split('T').first);
  rows.sort((a, b) {
    final date = (day(b)?.millisecondsSinceEpoch ?? 0).compareTo(day(a)?.millisecondsSinceEpoch ?? 0);
    if (date != 0) return date;
    final season = (b.parentIndex ?? -1).compareTo(a.parentIndex ?? -1);
    return season != 0 ? season : (b.index ?? -1).compareTo(a.index ?? -1);
  });
  final latest = rows.first;
  final date = day(latest);
  if (date == null || latest.parentIndex == null || latest.index == null) return [latest];
  final batch = [latest];
  for (final row in rows.skip(1)) {
    if (day(row) != date || row.parentIndex != latest.parentIndex || row.index != batch.last.index! - 1) break;
    batch.add(row);
  }
  return batch;
}

/// Group already loaded episodes without extra server calls. Pagination keeps
/// counting the original rows, so several episodes of a show cannot skip pages.
List<MediaItem> groupRecentSeries(Iterable<MediaItem> items) {
  final grouped = <String, MediaItem>{};
  final episodes = <String, Map<String, MediaItem>>{};
  for (final item in items) {
    final season = item.kind == MediaKind.season;
    final seriesId = season
        ? item.grandparentId ?? item.parentId
        : item.kind == MediaKind.episode
        ? item.grandparentId
        : null;
    final row = seriesId == null || seriesId.isEmpty
        ? item
        : item.copyWith(
            id: seriesId,
            kind: MediaKind.show,
            title: item.grandparentTitle ?? (season ? item.parentTitle : null) ?? item.displayTitle,
            titleSort: item.grandparentTitle,
            thumbPath: item.grandparentThumbPath ?? (season ? item.parentThumbPath : null),
            artPath: item.grandparentArtPath,
            backdropPaths: item.grandparentBackdropPaths,
            summary: null,
            year: null,
            originallyAvailableAt: null,
            durationMs: null,
            viewOffsetMs: null,
            viewCount: null,
            index: null,
            parentIndex: null,
            parentId: null,
            parentTitle: null,
            grandparentId: null,
            grandparentTitle: null,
            rating: null,
            ratings: null,
            guid: null,
            mediaVersions: null,
            leafCount: null,
            viewedLeafCount: null,
            childCount: null,
            raw: null,
          );
    final existing = grouped[row.globalKey];
    if (item.kind == MediaKind.episode) {
      (episodes[row.globalKey] ??= {}).putIfAbsent(recentEpisodeKey(item), () => item);
    }
    if (existing == null) {
      grouped[row.globalKey] = row;
    } else if (item.kind == MediaKind.show) {
      // Prefer real series metadata, retaining its latest episode addition date.
      grouped[row.globalKey] = item.copyWith(addedAt: existing.addedAt ?? item.addedAt);
    }
  }
  return grouped.values.map((row) {
    final batch = episodes[row.globalKey];
    return batch == null ? row : row.copyWith(raw: {...?row.raw, 'recentEpisodes': latestEpisodeRelease(batch.values)});
  }).toList();
}
