import '../media/catalog_item_ref.dart';
import '../media/media_backend.dart';
import '../media/media_item.dart';
import '../media/media_rating.dart';
import '../media/media_server_client.dart';
import '../media/title_copies.dart';
import '../models/catalog/catalog_item.dart';
import '../utils/media_server_http_client.dart';
import '../utils/serial_future_queue.dart';
import 'jellyfin_client.dart';

/// One pair of workers per profile, shared by mounted TV posters across screens.
class PosterRatings {
  PosterRatings(this._lookup, this._canResolveIds);
  final Future<List<MediaRatingSource>> Function(CatalogItem) _lookup;
  final bool Function() _canResolveIds;
  final _workers = [SerialFutureQueue(), SerialFutureQueue()];
  int _next = 0;
  final _cache = <(MediaServerClient?, String), MediaRatingSource>{};
  final _pending = <JellyfinClient, ({List<(String, bool Function())> cards, Future<Map<String, MediaItem>> rows})>{};

  MediaRatingSource? cached(MediaItem item, MediaServerClient? client) => _cache[(client, item.globalKey)];

  Future<MediaRatingSource?> imdb(MediaItem item, MediaServerClient? client, bool Function() current) async {
    if (!current()) return null;
    try {
      var id = item.catalogItem?.ids.imdb ?? libraryItemExternalIds(item).imdb;
      if (id == null && client != null && _canResolveIds()) {
        if (item.backend == MediaBackend.emby && client is JellyfinClient) {
          if (item.raw?['ProviderIds'] is Map) return null;
          final preview = await _embyScore(client, item.id, current);
          if (preview == null ||
              preview.id != item.id ||
              preview.kind != item.kind ||
              preview.serverId != item.serverId) {
            return null;
          }
          id = libraryItemExternalIds(preview).imdb;
        } else {
          id = (await client.fetchExternalIds(item.id).timeout(const Duration(seconds: 4))).imdb;
        }
      }
      if (!current() || id == null || !RegExp(r'^tt\d+$').hasMatch(id)) return null;
      final ratings = await _lookup(
        CatalogItem(
          kind: item.kind,
          source: CatalogSourceId.cinemeta,
          title: item.displayTitle,
          ids: CatalogItemIds(imdb: id),
        ),
      ).timeout(const Duration(seconds: 8));
      if (!current()) return null;
      return ratings.where((rating) => rating.source == 'imdb' && rating.value > 0 && rating.value <= 10).firstOrNull;
    } catch (_) {
      return null;
    }
  }

  Future<void> load(
    MediaItem item,
    MediaServerClient? client,
    MediaRatingSource? Function(MediaItem) scoreFor,
    bool Function() current,
    void Function(MediaRatingSource) publish,
  ) async {
    final key = (client, item.globalKey);
    if (client == null && (item.catalogItem?.ids.imdb ?? libraryItemExternalIds(item).imdb) == null) return;
    // Let recycled cards drop out before starting network work.
    await Future<void>.delayed(const Duration(milliseconds: 100));
    if (!current()) return;
    void remember(MediaRatingSource score) {
      if (_cache.length >= 500) _cache.remove(_cache.keys.first);
      _cache[key] = score;
      publish(score);
    }

    var detailed = item;
    final preview = item.backend == MediaBackend.emby && client is JellyfinClient ? client : null;
    final needsIds = preview != null && _canResolveIds() && libraryItemExternalIds(item).imdb == null;
    if (client != null && (scoreFor(item) == null || needsIds) && !_cache.containsKey(key)) {
      Future<void> readScore() async {
        if (!current() || _cache.containsKey(key)) return;
        try {
          final fresh = preview == null
              ? await client.fetchItem(item.id).timeout(const Duration(seconds: 4))
              : await _embyScore(preview, item.id, current);
          if (!current() ||
              fresh == null ||
              fresh.id != item.id ||
              fresh.kind != item.kind ||
              fresh.backend != item.backend ||
              fresh.serverId != null && fresh.serverId != item.serverId) {
            return;
          }
          if (preview == null || libraryItemExternalIds(fresh).imdb != null) detailed = fresh;
          if (scoreFor(fresh) case final score?) remember(score);
        } catch (_) {
          // An inline IMDb ID can still resolve when the detail endpoint fails.
        }
      }

      if (preview == null) {
        await _workers[_next++ % 2].run(readScore);
      } else {
        await readScore();
      }
    }
    if (!current()) return;
    await _workers[_next++ % 2].run(() async {
      if (!current()) return;
      if (_cache[key] case final score?) {
        publish(score);
        if (score.source == 'imdb') return;
      }
      // The Emby preview already requested ProviderIds. Missing IDs and
      // timeouts must not start another, full playback-detail request.
      final score = await imdb(detailed, preview == null ? client : null, current);
      if (current() && score != null) remember(score);
    });
  }

  Future<MediaItem?> _embyScore(JellyfinClient client, String id, bool Function() current) async {
    if (id.isEmpty || id.contains(',')) return null;
    // Collect one frame's mounted cards per account. Queue batches, not cards,
    // so the two workers can still service IMDb and other servers.
    final batch = _pending.putIfAbsent(client, () {
      final cards = <(String, bool Function())>[];
      final rows = Future.delayed(const Duration(milliseconds: 16), () {
        if (identical(_pending[client]?.cards, cards)) _pending.remove(client);
        return _workers[_next++ % 2].run(() {
          final ids = {
            for (final (id, current) in cards)
              if (current()) id,
          };
          final abort = AbortController();
          return client
              .fetchPosterScores(ids, abort)
              .timeout(
                const Duration(seconds: 4),
                onTimeout: () {
                  abort.abort();
                  return const <String, MediaItem>{};
                },
              );
        });
      });
      return (cards: cards, rows: rows);
    });
    batch.cards.add((id, current));
    if (batch.cards.length >= 40) _pending.remove(client);
    return (await batch.rows)[id];
  }
}
