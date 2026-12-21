import '../media/ids.dart';
import '../media/catalog_item_ref.dart';
import '../media/media_item.dart';
import '../media/media_item_types.dart';
import '../media/media_server_client.dart';
import '../providers/hidden_libraries_provider.dart';
import '../providers/multi_server_provider.dart';
import '../utils/global_key_utils.dart';
import '../utils/media_server_http_client.dart';
import 'catalog/catalog_library_matcher.dart';
import 'kids_profile_service.dart';

typedef KidsHomeShelves = ({
  List<MediaItem> replay,
  List<MediaItem> favorites,
  List<MediaItem> episodes,
  List<MediaItem> parentPicks,
  Map<String, List<MediaItem>> collections,
});

Future<MediaItem?> resolveKidsSavedItem(
  String key, {
  required MultiServerProvider servers,
  required HiddenLibrariesProvider? hidden,
  required AbortController abort,
  required bool Function() current,
}) async {
  final ids = parseGlobalKey(key);
  if (ids == null || !current() || abort.isAborted || !servers.onlineServerIds.contains(ids.serverId.value))
    return null;
  final client = servers.getClientForServer(ids.serverId);
  if (client == null || client.isOfflineMode) return null;
  final item = client is PreviewMetadataClient
      ? await (client as PreviewMetadataClient).fetchPreviewItem(ids.ratingKey, abort: abort)
      : await client.fetchItem(ids.ratingKey);
  if (item == null ||
      item.globalKey != key ||
      item.serverId != client.serverId.value ||
      item.isCatalogItem ||
      !current() ||
      abort.isAborted)
    return null;
  final copy = item.libraryId == null ? await client.stampLibrary(item) : item;
  if (!current() || abort.isAborted || copy.libraryId == null || hidden?.allowsItem(copy) == false) return null;
  final kids = KidsProfileService.instance;
  return kids.allowedItem(kids.withContext(copy));
}

Future<KidsHomeShelves> loadKidsHomeShelves({
  required String child,
  required MultiServerProvider servers,
  required HiddenLibrariesProvider? hidden,
  required CatalogLibraryMatcher? matcher,
  required AbortController abort,
  required bool Function() current,
  void Function(KidsHomeShelves)? onPartial,
}) async {
  final kids = KidsProfileService.instance;
  final replayKeys = kids.replayKeys(child);
  final favoriteKeys = kids.favoriteKeys(child);
  final shared = kids.mdblistFor(child);
  bool active() => current() && !abort.isAborted && kids.activeId == child && kids.isActiveKids;
  await hidden?.ensureInitialized();

  MediaServerClient? clientFor(String? serverId) {
    if (!active() || serverId == null || !servers.onlineServerIds.contains(serverId)) return null;
    final client = servers.getClientForServer(ServerId(serverId));
    return client?.isOfflineMode == false ? client : null;
  }

  Future<MediaItem?> allowedCopy(MediaItem item, MediaServerClient client) async {
    if (!active() || item.serverId != client.serverId.value || item.isCatalogItem) return null;
    final copy = item.libraryId == null ? await client.stampLibrary(item) : item;
    if (!active() || copy.libraryId == null || hidden?.allowsItem(copy) == false) return null;
    final resolved = kids.withContext(copy);
    return kids.allowedItem(resolved);
  }

  Future<List<R>> load<T, R>(Iterable<T> inputs, Future<Iterable<R>> Function(T input) fetch, {int? limit}) async {
    final result = <R>[];
    final remaining = inputs.iterator;
    while (active() && (limit == null || result.length < limit)) {
      final batch = <T>[];
      while (batch.length < 4 && remaining.moveNext()) {
        batch.add(remaining.current);
      }
      if (batch.isEmpty) break;
      final values = await Future.wait(
        batch.map((input) async {
          try {
            return await fetch(input);
          } catch (_) {
            // A disappearing title or disconnected server doesn't hide the other shelves.
            return <R>[];
          }
        }),
      );
      if (active()) result.addAll(values.expand((items) => items));
    }
    return result;
  }

  Future<MediaItem?> fetch(MediaServerClient client, String id) => client is PreviewMetadataClient
      ? (client as PreviewMetadataClient).fetchPreviewItem(id, abort: abort)
      : client.fetchItem(id);

  Future<List<MediaItem>> resolveKeys(Iterable<String> keys) => load(keys, (key) async {
    return [?(await resolveKidsSavedItem(key, servers: servers, hidden: hidden, abort: abort, current: active))];
  });

  List<MediaItem> replay = const [], favorites = const [], episodes = const [], parentPicks = const [];
  final collections = <String, List<MediaItem>>{};
  KidsHomeShelves snapshot() => (
    collections: Map.unmodifiable(collections),
    replay: replay,
    favorites: favorites,
    episodes: episodes,
    parentPicks: parentPicks,
  );
  void publish() {
    if (active()) onPartial?.call(snapshot());
  }

  List<MediaItem> unique(Iterable<MediaItem> items) {
    final keys = <String>{};
    return items.where((item) => keys.add(item.globalKey)).take(16).toList();
  }

  Future<void> readParentPicks() async {
    final sent = {...kids.sentKeys(child), ...kids.learningKeys(child)}.toList();
    if (sent.isNotEmpty) {
      parentPicks = unique(await resolveKeys(sent.reversed.take(16)));
      publish();
    }
    if (shared == null || matcher == null || !active()) return;
    final picks = await load(shared.items, (entry) async {
      if (!active() || !entry.ids.toExternalIds().hasCatalogIds) return const <MediaItem>[];
      final matches = await matcher.match(entry);
      for (final item in matches.items) {
        final client = clientFor(item.serverId);
        if (client == null || item.kind != entry.kind) continue;
        try {
          final fresh = await fetch(client, item.id);
          if (fresh == null || fresh.globalKey != item.globalKey || fresh.kind != entry.kind) continue;
          final resolved = await allowedCopy(fresh, client);
          if (resolved != null) return [resolved];
        } catch (_) {
          // This copy could not be verified; another library may have it.
        }
      }
      return const <MediaItem>[];
    }, limit: 24);
    parentPicks = unique([...parentPicks, ...picks]);
    publish();
  }

  Future<void> readFavorites() async {
    favorites = (await resolveKeys(favoriteKeys)).where((item) => item.isMovie || item.isShow).toList();
    publish();
    final completed = replayKeys.toSet();
    final since = DateTime.now().subtract(const Duration(days: 30)).millisecondsSinceEpoch ~/ 1000;
    final newest = await load(favorites.where((item) => item.isShow), (show) async {
      final client = clientFor(show.serverId);
      if (client == null || client is! LatestEpisodeAddedClient) return const <MediaItem>[];
      final added = await (client as LatestEpisodeAddedClient).fetchRecentlyAddedEpisodes(
        show.id,
        limit: 8,
        abort: abort,
      );
      return [
        for (final episode in added)
          if (episode.isEpisode &&
              (episode.addedAt ?? 0) >= since &&
              episode.seriesGlobalKey == show.globalKey &&
              !completed.contains(episode.globalKey))
            ?(await allowedCopy(episode.copyWith(libraryId: episode.libraryId ?? show.libraryId), client)),
      ];
    });
    newest.sort((a, b) => b.addedAt!.compareTo(a.addedAt!));
    episodes = unique(newest);
    publish();
  }

  await Future.wait([
    resolveKeys(replayKeys.take(16)).then((items) {
      replay = items.where((item) => item.isMovie || item.isEpisode).toList();
      publish();
    }),
    readFavorites(),
    readParentPicks(),
    for (final name in KidsProfileService.collections)
      if (kids.collectionKeys(child, name).isNotEmpty)
        resolveKeys(kids.collectionKeys(child, name).reversed.take(16)).then((items) {
          collections[name] = items;
          publish();
        }),
  ]);
  return snapshot();
}
