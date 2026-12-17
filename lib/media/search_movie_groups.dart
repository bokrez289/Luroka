import 'media_item.dart';
import 'media_kind.dart';
import 'catalog_item_ref.dart';
import 'movie_copy_groups.dart';
import 'search_hit.dart';

/// Keeps ranked order and people/episodes intact while folding library movie
/// and show copies. The representative carries the visible copy count.
List<SearchHit> groupSearchMovies(List<SearchHit> hits, Iterable<MediaItem> candidates) {
  bool groupable(MediaItem item) =>
      !item.isCatalogItem && (item.kind == MediaKind.movie || item.kind == MediaKind.show);
  final groups = MovieCopyGroups([
    ...candidates.where(groupable),
    for (final hit in hits.whereType<MediaSearchHit>()) ...hit.libraryCopies.where(groupable),
    ...hits.whereType<MediaSearchHit>().map((hit) => hit.item).where(groupable),
  ]);
  final seen = <String>{};
  final visible = <SearchHit>[];
  for (final hit in hits) {
    if (hit is! MediaSearchHit || !groupable(hit.item)) {
      visible.add(hit);
      continue;
    }
    final copies = groups.copiesFor(hit.item);
    if (seen.add(copies.first.globalKey)) {
      visible.add(
        MediaSearchHit(
          hit.item.copyWith(raw: {...?hit.item.raw, 'lurokaCopyCount': searchLibraryChoices(copies).length}),
          libraryCopies: hit.item.kind == MediaKind.show ? copies : const [],
        ),
      );
    }
  }
  return visible;
}

/// Offer a library once for a grouped show, while retaining every
/// underlying item for watched counts. Unknown libraries must stay separate.
List<MediaItem> searchLibraryChoices(List<MediaItem> copies, {MediaItem? preferred}) {
  final seen = <(String?, String?)>{};
  return [
    for (final item in copies)
      if (seen.add(switch (item.kind == MediaKind.show ? item.libraryGlobalKey : null) {
        final library? => (library, null),
        null => (null, item.globalKey),
      }))
        if (preferred != null && item.kind == MediaKind.show && item.libraryGlobalKey != null &&
            item.libraryGlobalKey == preferred.libraryGlobalKey) preferred else item,
  ];
}
