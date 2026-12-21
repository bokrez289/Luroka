import '../media/kids_grouped_library_pager.dart';
import '../media/library_query.dart';
import '../media/media_item.dart';
import '../media/media_kind.dart';
import '../media/media_library.dart';
import '../media/media_server_client.dart';
import '../services/kids_profile_service.dart';
import '../utils/media_server_http_client.dart';

typedef KidsCatalogBatch = ({List<MediaItem> items, int next, bool done});

/// Share only the first permitted batch. A different login/client cannot
/// inherit another server session's results, even with identical library IDs.
class KidsCatalogStart {
  static final _cache = Expando<Map<(String, String, MediaKind), (DateTime, Future<KidsCatalogBatch>)>>();

  static Future<KidsCatalogBatch> read(
    MediaServerClient client,
    MediaLibrary lib,
    String owner, {
    int offset = 0,
    bool descending = false,
    bool animated = false,
    bool recent = false,
    String? prefix,
    bool refresh = false,
    AbortController? abort,
  }) {
    final kids = KidsProfileService.instance;
    final key = (owner, lib.globalKey, lib.kind);
    final entries = _cache[client] ??= {};
    final cached = entries[key];
    bool activeOwner() => kids.activeId == owner && kids.isActiveKids && kids.allowsLibrary(lib);
    if (!activeOwner()) return Future.value((items: <MediaItem>[], next: offset, done: true));
    final first = offset == 0 && !descending && !animated && !recent && prefix == null;
    if (first && !refresh && cached != null && DateTime.now().difference(cached.$1) < const Duration(minutes: 2)) {
      return cached.$2.then(
        (batch) => (
          items: activeOwner() ? batch.items.where(kids.allows).toList() : <MediaItem>[],
          next: batch.next,
          done: batch.done,
        ),
      );
    }
    // Shared work survives a tab switch, but never a profile switch.
    final token = first ? null : abort;
    bool active() => token?.isAborted != true && activeOwner();
    Future<KidsCatalogBatch> fetch() async {
      while (active()) {
        final query = LibraryQuery(
          kind: lib.kind,
          offset: offset,
          limit: 48,
          includeMovieIdentity: animated,
          nameStartsWith: prefix,
          sort: recent
              ? const LibrarySort(field: 'addedAt')
              : LibrarySort(
                  field: 'title',
                  direction: descending ? LibrarySortDirection.descending : LibrarySortDirection.ascending,
                ),
        );
        int? raw;
        final page = client is KidsRawLibraryClient
            ? await (client as KidsRawLibraryClient).fetchKidsLibraryPage(
                lib.id,
                query: query,
                libraryKind: lib.kind,
                abort: token,
                onRawCount: (n) => raw = n,
              )
            : await client.fetchLibraryPagedContent(lib.id, query: query, libraryKind: lib.kind, abort: token);
        if (!active()) break;
        final count = raw ?? page.items.length;
        offset += count;
        final done = count == 0 || offset >= page.totalCount;
        final items = page.items
            .where((item) => item.kind == lib.kind)
            .map((item) => kids.withContext(item.copyWith(serverId: lib.serverId), libraryId: lib.id))
            .where(kids.allows)
            .where((item) => prefix == null || (item.titleSort ?? item.displayTitle).toUpperCase().startsWith(prefix))
            .where((item) => !animated || (item.genres?.any((g) => g.trim().toLowerCase() == 'animation') ?? false))
            .toList();
        if (done || items.isNotEmpty) return (items: items, next: offset, done: done);
      }
      return (items: <MediaItem>[], next: offset, done: true);
    }

    final result = fetch();
    if (first) {
      entries[key] = (DateTime.now(), result);
      void evict() {
        if (identical(entries[key]?.$2, result)) entries.remove(key);
      }

      result.then<void>((batch) {
        if (batch.items.isEmpty) evict();
      }, onError: (Object _) => evict());
    }
    return result;
  }
}
