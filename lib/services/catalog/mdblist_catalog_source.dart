import '../../i18n/strings.g.dart';
import '../../media/mdblist_shelf.dart';
import '../../media/media_kind.dart';
import '../../media/media_rating.dart';
import '../../models/catalog/catalog_item.dart';
import '../../utils/external_ids.dart';
import '../../utils/json_utils.dart';
import '../../utils/app_logger.dart';
import '../trackers/mdblist/mdblist_client.dart';
import 'catalog_source.dart';
import 'catalog_watchlist_machinery.dart';

/// Raw watchlist envelope for membership checks.
typedef _WatchlistEnvelope = ({Object? movies, Object? shows, Map<Object?, Object?> pageData, int limit});

/// MDBList watchlist/search adapter. The tracker owns [_client].
class MdblistCatalogSource with CatalogWatchlistMachinery implements CatalogSource, CatalogCommunityRatings {
  MdblistCatalogSource(this._client);

  final MdblistClient _client;

  /// MDBList `ratings[].source` → our source key and the scale MDBList reports that source's `value` on.
  static const Map<String, ({String key, int scale})> _ratingSources = {
    'imdb': (key: 'imdb', scale: 10),
    'tmdb': (key: 'tmdb', scale: 100),
    'tomatoes': (key: 'rottenTomatoesCritic', scale: 100),
    // The Popcornmeter; MDBList's older API called it `tomatoesaudience`.
    'popcorn': (key: 'rottenTomatoesAudience', scale: 100),
    'tomatoesaudience': (key: 'rottenTomatoesAudience', scale: 100),
    'metacritic': (key: 'metacritic', scale: 100),
    'letterboxd': (key: 'letterboxd', scale: 5),
    'trakt': (key: 'trakt', scale: 100),
    'myanimelist': (key: 'mal', scale: 10),
  };

  @override
  CatalogSourceId get id => CatalogSourceId.mdblist;

  @override
  String get displayName => 'MDBList';

  @override
  List<CatalogRowId> get supportedRows => const [CatalogRowId.watchlist];

  @override
  bool get supportsWatchlist => true;

  @override
  String get watchlistLogLabel => 'MDBList: watchlist';

  @override
  int get watchlistPageLimit => 250;

  @override
  int get watchlistMaxPages => 4;

  @override
  Future<CatalogPage> fetchRow(CatalogRowId row, {int page = 1, int limit = 25}) async {
    if (row != CatalogRowId.watchlist) throw ArgumentError('MDBList does not serve ${row.name}');
    return fetchList(MdblistShelf.watchlist.id, page: page, limit: limit);
  }

  Future<List<MdblistShelf>> listChoices({bool external = false}) async => [
    for (final entry in await _client.getLists(external: external)) ?_shelfFor(entry, external: external),
  ];

  static ({String owner, String slug, String? mediaType})? listLink(String value) {
    final uri = Uri.tryParse(value.trim());
    if (uri == null ||
        uri.scheme != 'https' ||
        !const {'mdblist.com', 'www.mdblist.com'}.contains(uri.host) ||
        uri.userInfo.isNotEmpty ||
        uri.port != 443) {
      return null;
    }
    final segments = uri.pathSegments;
    final parts = segments.isNotEmpty && segments.last.isEmpty ? segments.take(segments.length - 1).toList() : segments;
    final validSegment = RegExp(r'^[A-Za-z0-9_][A-Za-z0-9_.-]{0,149}$');
    if (parts.length == 4 && parts[0] == 'lists' && parts[1] == 'official') {
      final mediaType = const {'movies': 'movie', 'shows': 'show'}[parts[2]];
      if (mediaType == null || !MdblistShelf.isValidId('official:$mediaType:${parts[3]}')) return null;
      return (owner: 'official', slug: parts[3], mediaType: mediaType);
    }
    if (parts.length != 3 || parts.first != 'lists' || !parts.skip(1).every(validSegment.hasMatch)) return null;
    return (owner: parts[1], slug: parts[2], mediaType: null);
  }

  Future<MdblistShelf> resolveListLink(String link) async {
    final parts = listLink(link);
    if (parts == null) throw const FormatException('Expected an MDBList list link');
    final mediaType = parts.mediaType;
    if (mediaType != null) {
      final name = _string((await _client.getOfficialList(parts.slug, mediaType))['name'])?.trim();
      if (name == null || name.isEmpty) throw const FormatException('Invalid MDBList official list metadata');
      return MdblistShelf('official:$mediaType:${parts.slug}', name);
    }
    final shelf = _shelfFor(await _client.getList(parts.owner, parts.slug));
    if (shelf == null) throw const FormatException('Invalid MDBList list metadata');
    return shelf;
  }

  static MdblistShelf? _shelfFor(Map<String, dynamic> entry, {bool external = false}) {
    final number = flexibleInt(entry['id']);
    final name = _string(entry['name'])?.trim();
    final id = '${external ? 'external:' : ''}$number';
    if (name == null || name.isEmpty || !MdblistShelf.isValidId(id)) return null;
    return MdblistShelf(id, name);
  }

  static String shelfTitle(MdblistShelf shelf) =>
      shelf.id == MdblistShelf.watchlist.id ? t.explore.rows.watchlist : shelf.name;

  Future<CatalogPage> fetchList(String id, {int page = 1, int limit = 25, MdblistSort? sort}) async {
    if (limit < 1) limit = 1;
    final response = await _client.getListItems(
      id,
      limit: limit,
      offset: page > 1 ? (page - 1) * limit : 0,
      sort: sort,
    );
    final unified = response['items'] ?? response['unified'];
    final rows = <(Map<String, dynamic>, MediaKind)>[
      if (unified is List) ...[
        for (final entry in flexibleMapList(unified))
          if (_kindFor(entry['mediatype'] ?? entry['type']) case final kind?) (entry, kind),
      ] else ...[
        for (final entry in flexibleMapList(response['movies'])) (entry, MediaKind.movie),
        for (final entry in flexibleMapList(response['shows'])) (entry, MediaKind.show),
      ],
    ];
    // Older split responses need ranks to interleave movies and shows. Never
    // re-sort a unified response: rank can differ from the list's chosen order.
    final splitMixed = unified is! List && rows.isNotEmpty && rows.first.$2 != rows.last.$2;
    final ordered = rows.indexed.toList();
    if (splitMixed && sort == null) {
      ordered.sort((a, b) {
        final rankA = flexibleInt(a.$2.$1['rank']) ?? 0x7fffffff;
        final rankB = flexibleInt(b.$2.$1['rank']) ?? 0x7fffffff;
        return rankA == rankB ? a.$1.compareTo(b.$1) : rankA.compareTo(rankB);
      });
    }
    final pagination = response['pagination'];
    final pageData = pagination is Map ? pagination : const <Object?, Object?>{};
    final movies = flexibleInt(pageData['total_movies']);
    final shows = flexibleInt(pageData['total_shows']);
    return CatalogPage(
      items: [for (final (_, (entry, kind)) in ordered) ?_itemFor(entry, kind)],
      totalResults: movies == null && shows == null ? null : (movies ?? 0) + (shows ?? 0),
      hasMore:
          flexibleBoolNullable(pageData['has_more']) ??
          (pageData['next_cursor'] != null ||
              response['next_cursor'] != null ||
              (unified is List ? unified.length : rows.length) >= limit),
    );
  }

  Future<List<CatalogItem>> fetchKidsShelf(MdblistShelf shelf, {required bool Function() current}) async {
    final items = <CatalogItem>[];
    // shortcut: the child shelf uses the first 100 list entries; add paging
    // if families need larger lists on Kids Home.
    for (var page = 1; page <= 4 && current(); page++) {
      final result = await fetchList(shelf.id, page: page);
      if (!current()) return const [];
      items.addAll(result.items);
      if (!result.hasMore) break;
    }
    return items;
  }

  Future<List<CatalogHub>> fetchListShelves(
    List<MdblistShelf> shelves, {
    required int limit,
    MdblistSort? Function(String id)? sortFor,
    bool Function()? current,
  }) async {
    final loaded = <String, CatalogHub>{};
    var next = 0;
    Future<void> worker() async {
      while (next < shelves.length && (current?.call() ?? true)) {
        final shelf = shelves[next++];
        try {
          final page = await fetchList(shelf.id, limit: limit, sort: sortFor?.call(shelf.id));
          if (current?.call() ?? true) {
            loaded[shelf.id] = CatalogHub(id: shelf.id, title: shelfTitle(shelf), page: page);
          }
        } catch (error) {
          appLogger.w('Could not load MDBList shelf', error: error);
        }
      }
    }

    await Future.wait(List.generate(shelves.length.clamp(0, 3), (_) => worker()));
    return [for (final shelf in shelves) ?loaded[shelf.id]];
  }

  Future<_WatchlistEnvelope> _fetchWatchlistEnvelope(int page, int limit) async {
    final normalizedPage = page < 1 ? 1 : page;
    final normalizedLimit = limit < 1 ? 1 : limit;
    final response = await _client.getWatchlist(limit: normalizedLimit, offset: (normalizedPage - 1) * normalizedLimit);
    final pagination = response['pagination'];
    return (
      movies: response['movies'],
      shows: response['shows'],
      pageData: pagination is Map ? pagination : const <Object?, Object?>{},
      limit: normalizedLimit,
    );
  }

  static bool _hasMore(_WatchlistEnvelope envelope, int rows) =>
      flexibleBoolNullable(envelope.pageData['has_more']) ?? rows >= envelope.limit;

  @override
  Future<List<CatalogItem>> search(String query, {int limit = 30}) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty || limit <= 0) return const [];
    final response = await _client.searchCatalog(trimmed, limit: limit);
    return [
      for (final entry in flexibleMapList(response['search']))
        if (_kindFor(entry['type']) case final kind?) ?_itemFor(entry, kind),
    ].take(limit).toList(growable: false);
  }

  @override
  Future<CatalogDetail> fetchDetail(CatalogItem item, {int castLimit = 20, int relatedLimit = 20}) async =>
      CatalogDetail(item: item);

  /// Every score MDBList aggregates for the title (`/{provider}/{movie|show|any}/{id}`, looked up by IMDb, then
  /// TMDB, a show's TVDB, then MAL id), each moved off its source's scale. MDBList's own `score` is not one.
  @override
  Future<List<MediaRatingSource>> fetchCommunityRatings(MediaKind kind, CatalogItemIds ids) async {
    final type = switch (kind) {
      MediaKind.movie => 'movie',
      MediaKind.show => 'show',
      _ => null,
    };
    if (type == null) return const [];
    final lookup = switch (ids) {
      CatalogItemIds(:final imdb?) => ('imdb', type, imdb),
      CatalogItemIds(:final tmdb?) => ('tmdb', type, '$tmdb'),
      CatalogItemIds(:final tvdb?) when kind == MediaKind.show => ('tvdb', 'show', '$tvdb'),
      CatalogItemIds(:final mal?) => ('mal', 'any', '$mal'),
      _ => null,
    };
    if (lookup == null) return const [];
    final (provider, mediaType, id) = lookup;
    return [
      for (final rating in await _client.getMediaRatings(provider, mediaType, id))
        if (_ratingSources[rating['source']] case final source?)
          ?MediaRatingSource.fromScale(
            source.key,
            flexibleDouble(rating['value']),
            scale: source.scale,
            votes: flexibleInt(rating['votes']),
          ),
    ];
  }

  @override
  Future<CatalogItemIds?> resolveItemIds(MediaKind kind, ExternalIds external) async {
    if (kind != MediaKind.movie && kind != MediaKind.show) return null;
    return external.hasCatalogIds ? CatalogItemIds.fromExternal(external) : null;
  }

  @override
  Future<WatchlistKeyPage> fetchWatchlistKeyPage(int page, int limit) async {
    final envelope = await _fetchWatchlistEnvelope(page, limit);
    final groups = [
      ..._membershipFrom(envelope.movies, MediaKind.movie),
      ..._membershipFrom(envelope.shows, MediaKind.show),
    ];
    return (groups: groups, hasMore: _hasMore(envelope, groups.length));
  }

  @override
  Future<void> performWatchlistMutation(MediaKind kind, CatalogItemIds ids, {required bool add}) async {
    if (kind != MediaKind.movie && kind != MediaKind.show) {
      throw ArgumentError('MDBList watchlists only accept movies and shows');
    }
    final mutationIds = <String, dynamic>{
      if (ids.imdb != null) 'imdb': ids.imdb,
      if (ids.tmdb != null) 'tmdb': ids.tmdb,
      if (ids.tvdb != null) 'tvdb': ids.tvdb,
      if (ids.trakt != null) 'trakt': ids.trakt,
    };
    if (mutationIds.isEmpty) throw ArgumentError('MDBList watchlist mutation requires an external id');
    final body = {
      kind == MediaKind.show ? 'shows' : 'movies': [mutationIds],
    };
    if (add) {
      await _client.addToWatchlist(body);
    } else {
      await _client.removeFromWatchlist(body);
    }
  }

  List<List<String>> _membershipFrom(Object? value, MediaKind kind) {
    final groups = <List<String>>[];
    for (final entry in flexibleMapList(value)) {
      final ids = _idsFor(entry);
      if (_string(entry['title']) == null || !ids.hasAny) continue;
      groups.add(membershipKeysFor(kind, ids));
    }
    return groups;
  }

  CatalogItem? _itemFor(Map<String, dynamic> entry, MediaKind kind) {
    final title = _string(entry['title']);
    final ids = _idsFor(entry);
    if (title == null || !ids.hasAny) return null;
    final score = flexibleDouble(entry['score']);
    return CatalogItem(
      source: CatalogSourceId.mdblist,
      kind: kind,
      title: title,
      year: flexibleInt(entry['year'] ?? entry['release_year']),
      overview: _string(entry['description']),
      rating: score == null || score < 0 || score > 100 ? null : score / 10,
      genres: flexibleStringList(entry['genres']),
      ids: ids,
      posterUrl: _string(entry['poster']),
      addedAt: entry['watchlist_at'] is String ? DateTime.tryParse(entry['watchlist_at'] as String) : null,
    );
  }

  CatalogItemIds _idsFor(Map<String, dynamic> entry) {
    final rawIds = entry['ids'];
    final ids = rawIds is Map ? rawIds : const <Object?, Object?>{};
    return CatalogItemIds(
      trakt: flexibleInt(ids['trakt'] ?? ids['traktid']),
      imdb: _string(ids['imdb'] ?? ids['imdbid'] ?? entry['imdb_id']),
      tmdb: flexibleInt(ids['tmdb'] ?? ids['tmdbid'] ?? entry['id']),
      tvdb: flexibleInt(ids['tvdb'] ?? ids['tvdbid'] ?? entry['tvdb_id']),
    );
  }

  static String? _string(Object? value) => value is String && value.isNotEmpty ? value : null;

  static MediaKind? _kindFor(Object? type) => switch (type) {
    'movie' => MediaKind.movie,
    'show' || 'series' => MediaKind.show,
    _ => null,
  };

  @override
  void dispose() => disposeWatchlistMachinery();
}
