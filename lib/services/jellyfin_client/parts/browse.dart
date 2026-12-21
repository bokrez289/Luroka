part of '../../jellyfin_client.dart';

String _segment(String value) => Uri.encodeComponent(value);

/// Transport policy for a hub surface: one whole-request deadline, retries
/// only on immediate connection errors, no endpoint failover. See
/// `_getItemsResponse` and [retryTransientMediaServerCall].
typedef _HubRetryPolicy = ({String operation, Duration deadline});

const _HubRetryPolicy _homeHubRetry = (operation: 'Jellyfin home hubs', deadline: MediaServerTimeouts.homeHubDeadline);

const _HubRetryPolicy _libraryHubRetry = (
  operation: 'Jellyfin library hubs',
  deadline: MediaServerTimeouts.libraryHubDeadline,
);

const _HubRetryPolicy _continueWatchingRetry = (
  operation: 'Jellyfin continue watching',
  deadline: MediaServerTimeouts.homeHubDeadline,
);

const _HubRetryPolicy _libraryLookupRetry = (
  operation: 'Jellyfin library lookup',
  deadline: MediaServerTimeouts.libraryLookup,
);

List<Map<String, dynamic>> _itemsArray(Object? data) {
  if (data is Map<String, dynamic>) {
    final items = data['Items'];
    if (items is List) return items.whereType<Map<String, dynamic>>().toList();
  }
  if (data is List) return data.whereType<Map<String, dynamic>>().toList();
  return const [];
}

/// Builds a [LibraryPage] from an `/Items`-shaped response: the `Items` array
/// run through [map], plus the server's `TotalRecordCount` when it reports one.
/// Responses that omit it (or return a non-int) fall back to
/// [fallbackPageTotal], whose full-page sentinel keeps pagination enabled;
/// [singlePage] endpoints return everything at once, so a full page there means
/// the end of the list, not "there may be more".
LibraryPage<T> _pagedItems<T>(
  Object? data, {
  required int offset,
  required List<T> Function(List<Map<String, dynamic>>) map,
  int? requestedSize,
  bool singlePage = false,
}) {
  final rawItems = _itemsArray(data);
  final rawTotal = data is Map<String, dynamic> ? data['TotalRecordCount'] : null;
  final fallbackTotal = singlePage
      ? offset + rawItems.length
      : fallbackPageTotal(offset: offset, itemCount: rawItems.length, requestedSize: requestedSize);
  return LibraryPage<T>(items: map(rawItems), totalCount: rawTotal is int ? rawTotal : fallbackTotal, offset: offset);
}

/// Slim field set for grid/list browsing — what the card UI actually
/// renders (title, year, watched badge, episode count for series).
///
/// The real Jellyfin web client + Findroid skip explicit `Fields` for
/// list calls; we ask for the minimum extras needed to drive the
/// MediaItem mapper:
/// - `RecursiveItemCount`/`ChildCount` for series leaf count
/// - `OriginalTitle`/`SortName` for sort + alphabetised display
/// - `Overview` so list rows can show their description
/// - `DateCreated` so `addedAt` is populated — unlike year/rating, Jellyfin
/// gates it behind `ItemFields`, and recency ordering ("Date Added" sorts,
/// [MediaItem.recencySortKey]) degrades to `addedAt` for never-played rows
///
/// Heavier fields (`MediaSources`, `People`, `Genres`, `Tags`, `Studios`,
/// `Taglines`, `ProviderIds`, `Chapters`) stay in [_detailFields] — together
/// they added seconds to large-library pages on small home servers.
///
/// `UserData` and `PremiereDate` are deliberately absent: neither is a member
/// of Jellyfin's `ItemFields` enum, so the server's
/// `CommaDelimitedCollectionModelBinder` drops them element-by-element and
/// they never did anything. `UserData` is governed by `EnableUserData`
/// (default true) and `dto.PremiereDate` is set unconditionally.
const _baseBrowseFields = 'RecursiveItemCount,ChildCount,OriginalTitle,SortName,Overview,DateCreated';

/// Field set for the home / per-library hub rows (Recently Added, Continue
/// Watching, Next Up). Poster cards render artwork, title, year and the
/// watch badge; `Overview` feeds the mobile hero (`discover_screen`) and the
/// TV spotlight blurb, and `DateCreated` backs the `addedAt` recency keys
/// (hub see-all "Date Added" sorting, [MediaItem.recencySortKey]) — Jellyfin
/// withholds it unless named in `Fields`.
///
/// Crucially this drops `RecursiveItemCount`/`ChildCount`. `/Items/Latest`
/// groups a TV library by series, so those rows are Series FOLDER dtos and
/// each count field costs a per-row DB query server-side
/// (`Folder.GetRecursiveChildCount` / `Folder.GetChildCount`) — the same cost
/// already documented on [_folderBrowseFields] and [_musicAlbumRowFields],
/// which the home rows never got.
///
/// Watch state survives intact: Jellyfin computes `UserData.Played` from
/// `UnplayedItemCount` when `RecursiveItemCount` is absent
/// (`Folder.FillUserDataDtoValues`), and [MediaItem.unwatchedCount] falls back
/// to `UserData.UnplayedItemCount`. Only the season progress bar needs real
/// leaf totals, and seasons never appear on a hub row.
const _baseHubRowFields = 'Overview,DateCreated';

/// How far back `/Shows/NextUp` looks for a series to resume, mirroring
/// Jellyfin web's `maxDaysForNextUp` default. Without it the server's
/// `GetNextUpSeriesKeys` scan is unbounded over every series the user has ever
/// played an episode of.
const _nextUpDateCutoffDays = 365;

String _nextUpDateCutoff() =>
    DateTime.now().toUtc().subtract(const Duration(days: _nextUpDateCutoffDays)).toIso8601String();

/// Existing episode-row requests can show Plex-style quality labels when the
/// response includes `MediaSources`. Keep this off broad library/search/latest
/// queries because it is the heaviest item field Jellyfin returns.
const _baseEpisodeRowFields = '$_baseBrowseFields,MediaSources';

/// `IncludeItemTypes` for a scoped search of one non-music library, narrowed to
/// what its kind can hold. Emby 4.11 answers a library-scoped search of a large
/// TV library in ~70 ms for `Series,Episode` but takes 11–12 s once
/// `MusicAlbum,Audio` join the list. Episodes are included so a user
/// can find a single episode by name. A library of unknown kind (mixed
/// content, books) keeps the broad list.
String _searchItemTypesFor(MediaKind libraryKind) => switch (libraryKind) {
  MediaKind.movie => 'Movie',
  MediaKind.show => 'Series,Episode',
  // Home video and music video libraries.
  MediaKind.clip => 'Video,MusicVideo',
  _ => 'Movie,Series,Episode,MusicAlbum,Audio',
};

/// Title types a person's filmography lists. People search checks each
/// candidate against the same set, so a person it returns never opens an empty
/// [MediaServerClient.fetchPersonMediaPage].
const _personMediaItemTypes = 'Movie,Series';

/// `/Persons` candidates fetched per people search. The server orders them by
/// name, not relevance, so asking for only the caller's limit can cut off the
/// best match behind alphabetically earlier partial matches; ranking runs
/// client-side over this pool instead.
const _peopleSearchCandidateLimit = 100;

/// Folder-tree field set for MEDIA children. The tree renders
/// title/thumb/watch state plus default dto fields (year, runtime, ratings);
/// it deliberately skips `RecursiveItemCount`/`ChildCount` — per-item COUNT
/// queries the server runs for every folder/series row, which made large
/// folder listings very slow — and `Overview`, which the tree never shows.
/// Jellyfin web's folder view requests none of them either. The unwatched
/// badge survives via `UserData.UnplayedItemCount`
/// ([MediaItem.unwatchedCount] fallback).
const _baseFolderBrowseFields = 'UserData,PremiereDate,OriginalTitle,SortName';

/// Folder-tree field set for FILESYSTEM FOLDER children, which render only
/// their name. Queried with `EnableUserData=false`: user data on a folder dto
/// makes the server compute a recursive unplayed count per folder, by far the
/// dominant cost of folder browsing (see [_fetchFolderChildren]).
const _baseFolderRowFields = 'SortName';

/// Latest Albums hub row. `/Users/{id}/Items/Latest` on a music library
/// returns MusicAlbum FOLDER dtos, so [_browseFields] would trigger the same
/// per-folder recursive COUNT queries described on [_folderBrowseFields] —
/// with music libraries in the home fan-out that load helped peg small remote
/// servers. The album card renders artwork + title + album artist
/// (`AlbumArtist`/`AlbumArtists` are unconditional dto properties), so no
/// count fields are needed; queried with `EnableUserData=false` like the
/// filesystem folder rows. Trade-off: fully played albums lose the watched
/// checkmark on this row (Jellyfin web's latest-albums row shows no play
/// state either). `DateCreated` stays in the set despite the slimness goal:
/// it is a direct dto property (no COUNT query), and the Latest Albums
/// see-all sheet offers the "Date Added" sort, whose [MediaItem.recencySortKey]
/// degrades to null-comparing no-ops without it — the same gap's
/// DateCreated work closed for catalog and hub rows.
const _baseMusicAlbumRowFields = 'PremiereDate,OriginalTitle,SortName,DateCreated';

/// Played-track hub rows (Recently Played / Most Played): Audio LEAF dtos.
/// Keeps `UserData` — a cheap direct lookup on leaves that drives the
/// play-state overlay — and drops the folder count fields (meaningless on
/// Audio) and `Overview` (never rendered on track cards).
const _baseMusicTrackRowFields = 'UserData,PremiereDate,OriginalTitle,SortName';

/// Even slimmer set used by [fetchClientSideEpisodeQueue]. Queue rows
/// only need title, thumbnail (`ImageTags['Primary']`), season/episode
/// index, watched state, and the air date that drives the watch order.
/// Title + indices come back without any `Fields` request; we ask for
/// `UserData` (watched indicator) and `PremiereDate` (air-date sort, so
/// Specials can interleave — see [sortEpisodesByWatchOrder]). Drops
/// `Overview` etc. so even a thousand-episode shounen show fits in one
/// response.
const _baseQueueFields = 'UserData,PremiereDate';

/// Page size for [fetchClientSideEpisodeQueue]. Keeps each server response
/// bounded while still returning the full series queue.
const _episodeQueuePageSize = 200;

/// How many pending series [_attachSeriesLastPlayed] resolves at once. Each
/// lookup returns a single row, so the batch exists only to keep a long Next Up
/// shelf from opening one request per series at the same instant; measured
/// against a 12.0-rc3 server, 4 is where the wall time for 21 series stops
/// improving (0.65s at 3, 0.56s at both 4 and 6).
const _seriesLastPlayedConcurrency = 4;

/// Bounds Jellyfin's per-series enrichment, covering the largest 48-item Home
/// shelf plus its probe. The shared deadline still limits slow servers.
const _seriesLastPlayedLookupLimit = 64;

/// Per-phase budget for one [_fetchSeriesLastPlayed] lookup.
/// [MediaServerHttpClient] applies a per-call `timeout` to connect and receive
/// independently, so this bounds a single lookup at twice this value — the
/// shared [_seriesLastPlayedBudget] is what bounds the pass. A `ParentId`-scoped
/// `Limit=1` row answered in well under half a second even on the pathological
/// 12.0-rc3 sort, so reaching this means the endpoint is in trouble and the
/// shelf is better off unstamped than waiting on the 10s/120s shared defaults.
const _seriesLastPlayedRequestTimeout = Duration(seconds: 3);

/// Hard ceiling on one [_attachSeriesLastPlayed] pass. On expiry it aborts
/// whatever is in flight, so it bounds the whole pass regardless of how many
/// batches remain or which request phase a lookup is stuck in — the
/// per-request timeouts alone cannot, because each applies to the connect and
/// receive phases independently. Two orders of magnitude under the
/// 10s-connect/120s-receive defaults the single unscoped scan ran with, so a
/// stalled endpoint cannot make the scoped form slower than the query it
/// fixes.
const _seriesLastPlayedBudget = Duration(seconds: 4);

const _childrenPageSize = 500;
const _pagedListPageSize = 200;

/// Page size for Emby's hide-aware resume route. A page is not a completeness
/// boundary: sparse halves and View All continue through subsequent pages.
const _embyResumeWindowLimit = 300;

const _playableDescendantTypes = 'Movie,Episode,Audio';
const _playableFolderDescendantTypes = 'Movie,Episode,Video,MusicVideo';
const _episodeOrderQueryParameters = {
  'SortBy': 'ParentIndexNumber,IndexNumber,SortName',
  'SortOrder': 'Ascending,Ascending,Ascending',
};

/// Hides the placeholder (virtual) episodes a server synthesises for episodes
/// that have no file — missing and not-yet-aired alike. Recursive
/// `/Items` queries return them unless asked not to, and they carry a fresh
/// `DateCreated`, so they float to the top of date-sorted lists. `/Items` does
/// not accept the `IsVirtualUnaired` key the `/Shows/{id}/Episodes` calls use;
/// this is the filter Jellyfin Web's playback queries send.
const _excludeVirtualItemsQuery = {'ExcludeLocationTypes': 'Virtual'};

bool _isJellyfinFolderDto(Map<String, dynamic> item) {
  final type = (item['Type'] as String?)?.toLowerCase();
  return type == 'folder' || type == 'collectionfolder' || (type == null && item['IsFolder'] == true);
}

String _jellyfinFolderSortName(Map<String, dynamic> item) {
  final raw = item['SortName'] as String? ?? item['Name'] as String? ?? '';
  return raw.toLowerCase();
}

/// Aggregate/facet filter lookups are kept isolated from the paged Browse tab
/// so failures on very large libraries do not prevent the library from opening.
const _filtersTimeout = Duration(seconds: 8);

/// Full field set for the detail screen and the resume / next-up
/// pre-fetch paths. Mirrors what the Jellyfin web detail view requests.
const _detailFields =
    'Overview,Genres,People,Studios,ProductionLocations,Tags,Taglines,DateCreated,DateLastSaved,'
    'PremiereDate,RecursiveItemCount,ChildCount,UserData,MediaSources,OriginalTitle,SortName,'
    // Chapters: both dialects return them at the item level; playback plucks
    // `raw['Chapters']` and feeds the seek-bar tick UI.
    'Chapters,'
    // Trickplay: Jellyfin's per-resolution sprite-sheet manifest. Emby 4.9.5
    // tolerates this unknown field selection and never populates the field.
    'Trickplay,'
    // ProviderIds carries Tmdb/Imdb/Tvdb keys — required for Trakt + the
    // unified tracker coordinator to scrobble MediaBrowser items without an
    // extra round-trip.
    'ProviderIds';

mixin _JellyfinBrowseMethods on _JellyfinClientInternals {
  // Shared endpoints and query shapes follow the official Jellyfin SDK so
  // Jellyfin requests remain unchanged. [MediaBrowserPaths] owns the measured
  // route differences: Emby 4.9.5 requires the older user-scoped spellings,
  // while the Jellyfin spellings remain unprefixed.

  /// Views as of the last load, reused by scoped search.
  ///
  /// Scoped search runs on every debounced keystroke and `/Views` sits
  /// serially in front of its per-library legs, so re-fetching it each pass is
  /// pure added latency. `LibrariesProvider` loads libraries before the content
  /// tabs refresh (main_screen `_primeOnlineServices` awaits `loadLibraries()`),
  /// so this is already warm by the time the user can type, and every later
  /// load replaces it — search can never be working from a staler library list
  /// than the one on screen. Dies with the client, like Plex's
  /// `_providerLibraries`.
  List<MediaLibrary>? _loadedLibraryViews;

  // Client instances are account scoped. Only retain dates for ordering; never
  // retain shelf membership here (removed/finished shows must stay removed).
  final _homeProgressDates = HomeProgressDates();
  bool _embyHomeSectionUnsupported = false;

  List<MediaItem> _rememberHomePlayDates(List<MediaItem> items) => _homeProgressDates.restore(items);

  /// In-flight `/Views` request, shared by concurrent callers.
  ///
  /// At cold start `LibrariesProvider.loadLibraries()` and
  /// `DataAggregationService.getHubsFromAllServers` both ask for libraries at
  /// the same time, and the hub fan-out sits *serially* behind its copy. Two
  /// identical uncached round trips is a full RTT of pure cold-start latency on
  /// a remote server. Plex has never paid it — its library list comes
  /// from the `/media/providers` response cached at client creation.
  ///
  /// Single-flight only: once the request settles the next caller re-fetches,
  /// so a library added server-side still shows up on the next refresh.
  Future<List<MediaLibrary>>? _inFlightLibraries;

  @override
  Future<List<MediaLibrary>> fetchLibraries() {
    final inFlight = _inFlightLibraries;
    if (inFlight != null) return inFlight;

    final request = _fetchLibraries().then((libraries) {
      _loadedLibraryViews = libraries;
      return libraries;
    });
    _inFlightLibraries = request;
    return request.whenComplete(() {
      if (identical(_inFlightLibraries, request)) _inFlightLibraries = null;
    });
  }

  /// [abort] tears the view fetch down with the pass that owns it — a
  /// superseded search must not leave `/Views` running.
  Future<List<MediaLibrary>> _fetchLibraries({AbortController? abort}) async {
    final response = await _http.get('/Users/${_segment(connection.userId)}/Views', abort: abort);
    abort?.throwIfAborted();
    throwIfHttpError(response);
    final items = _itemsArray(response.data);
    // Both MediaBrowser dialects surface collection (BoxSet) and playlist roots as
    // top-level views. We expose those as per-library tabs instead of
    // standalone library entries — matches the Plex shape and avoids
    // duplicating the same data in two navigation slots.
    return items
        .where((view) {
          final ct = (view['CollectionType'] as String?)?.toLowerCase();
          return ct != 'boxsets' && ct != 'playlists';
        })
        .map((view) => JellyfinMappers.library(view, serverId: serverId, serverName: serverName, dialect: dialect))
        .whereType<MediaLibrary>()
        .toList();
  }

  /// Shared `/Items` (or `/Artists/AlbumArtists`) query used by
  /// [fetchLibraryPagedContent]; the [JellyfinLibraryQueryTranslator] handles
  /// the actual query-parameter translation.
  Future<LibraryPage<MediaItem>> _fetchLibraryContent(
    String libraryId,
    LibraryQuery query, {
    AbortController? abort,
    void Function(int count)? onRawCount,
    bool fromSeries = false,
  }) async {
    final fields = switch (query.kind) {
      MediaKind.album => _musicAlbumRowFields,
      MediaKind.track => _musicTrackRowFields,
      // Kids scans can cross many filtered pages. Avoid recursive episode
      // counts for each series just to display its poster.
      MediaKind.show when onRawCount != null && KidsProfileService.instance.isActiveKids =>
        '${_browseFields.replaceFirst('RecursiveItemCount,', '')},Genres,ProviderIds',
      MediaKind.movie when query.includeMovieIdentity => '$_browseFields,Genres,ProviderIds',
      // Studio grids need card metadata and overview, not per-series recursive
      // episode counts. Those counts add a DB query per show on Jellyfin.
      MediaKind.movie || MediaKind.show when query.filters.any((filter) => filter.field == 'studio') =>
        '$_hubRowFields,OriginalTitle,SortName,ProviderIds',
      MediaKind.show when query.includeMovieIdentity => '$_browseFields,Genres,ProviderIds',
      _ => _browseFields,
    };
    final translator = JellyfinLibraryQueryTranslator(userId: connection.userId, parentId: libraryId, fields: fields);
    final params = translator.toQueryParameters(query);
    if (fromSeries) params.addAll(_excludeVirtualItemsQuery);
    if (!fromSeries && KidsProfileService.instance.isActiveKids && !KidsProfileService.instance.needsLocalRatingFilter) {
      final allowed = KidsProfileService.instance.allowedRatingValues;
      final previous = params['OfficialRatings']?.toString();
      final values = previous == null ? allowed : previous.split('|').where(allowed.contains).toList();
      params['OfficialRatings'] = values.isEmpty ? '__luroka_no_allowed_rating__' : values.join('|');
    }
    // MusicAlbum is a folder-like DTO. Asking for UserData makes Jellyfin
    // compute recursive play state for every album, which is prohibitively
    // expensive on large music libraries. The IsUnplayed query filter still
    // works server-side when result DTO user data is disabled.
    if (query.kind == MediaKind.album) {
      params['EnableUserData'] = 'false';
    }

    // Artist browsing routes to `/Artists/AlbumArtists` instead of
    // `/Items?IncludeItemTypes=MusicArtist`: the /Items query only returns
    // folder-derived artists under their folder names, missing tag-only
    // per-track artists entirely (and folder names can differ from the tag
    // names shown everywhere else). AlbumArtists matches Plex's "album
    // artists" library semantic. The branch lives here rather than in the
    // translator because the translator's contract is query *parameters*
    // only — the endpoint choice is client routing, like the seasons vs
    // generic-children split in [fetchChildrenPage]. The artists endpoint
    // accepts the same paging/sort/filter/prefix params /Items does
    // (ParentId, StartIndex, Limit, SortBy/SortOrder, NameStartsWith/
    // NameLessThan, Filters, Fields) and ignores the /Items-only keys.
    final isArtistQuery = query.kind == MediaKind.artist;
    final endpoint = isArtistQuery ? '/Artists/AlbumArtists' : '/Items';
    if (isArtistQuery) {
      params.remove('IncludeItemTypes');
      params.remove('Recursive');
    }

    final response = await _http.get(endpoint, queryParameters: params, abort: abort);
    throwIfHttpError(response);
    final data = response.data;
    final items = _itemsArray(data);
    onRawCount?.call(items.length);
    await _prepareKidsRows(items, parentId: libraryId, scopedLibrary: !fromSeries);
    final rawTotal = data is Map<String, dynamic> ? data['TotalRecordCount'] : null;
    // /Artists/AlbumArtists reports TotalRecordCount=0 when NameStartsWith /
    // NameLessThan are set (server-side counting quirk, observed on 10.11);
    // treat that as "unknown" so the alpha-prefix filter can still page.
    final totalUnreliable = isArtistQuery && rawTotal == 0 && items.isNotEmpty;
    final total = rawTotal is int && !totalUnreliable
        ? rawTotal
        : fallbackPageTotal(offset: query.offset, itemCount: items.length, requestedSize: query.limit);
    return LibraryPage<MediaItem>(items: _mapItems(items), totalCount: total, offset: query.offset);
  }

  /// Jellyfin's `/Items/Filters` returns Genres / OfficialRatings / Tags /
  /// Years in one call. Emby has no aggregate or official-rating route, so its
  /// branch concurrently reads `/Genres`, `/Tags`, and `/Years`. The
  /// unwatched/unplayed boolean remains synthetic because both dialects expose
  /// it as an `/Items` query filter. Keys are translated to Plex's filter
  /// naming so a selection round-trips through the neutral clause model
  /// unchanged; the synthesised `MediaFilter.key` keeps the historic
  /// `jellyfin:` prefix so existing cached preferences remain valid.
  @override
  Future<LibraryFilterResult> fetchLibraryFiltersWithValues(String libraryId, {MediaKind? libraryKind}) async {
    // MediaBrowser can negate the played state (`Filters=IsPlayed`) but
    // nothing else: `/Items` has no `IsNotFavorite`, and `isFavorite=false`
    // is a UserData join that also drops every item the user never touched
    // (0 of 250 series on a library with no favorites). The value facets have
    // no per-field exclusion either, so both declare equality only and the
    // editor hides the include/exclude control for them.
    const booleanOperators = [LibraryFilterOperator.is_, LibraryFilterOperator.isNot];
    const valueOperators = [LibraryFilterOperator.is_];
    final filters = <MediaFilter>[
      MediaFilter(
        filter: MediaFilterField.unwatched,
        filterType: MediaFilterType.boolean,
        key: 'jellyfin:unwatched',
        title: libraryKind?.isMusic == true
            ? t.libraries.filterCategories.unplayed
            : t.libraries.filterCategories.unwatched,
        type: 'filter',
        operators: booleanOperators,
      ),
      MediaFilter(
        filter: MediaFilterField.favorite,
        filterType: MediaFilterType.boolean,
        key: 'jellyfin:favorite',
        title: t.libraries.filterCategories.favorites,
        type: 'filter',
        operators: valueOperators,
      ),
    ];
    final data = await _safeFetchFilterPayload(libraryId);
    if (data == null) return LibraryFilterResult(filters: filters, cachedValues: const {});
    List<String> stringList(Object? raw) {
      if (raw is! List) return const [];
      return raw.whereType<String>().where((s) => s.isNotEmpty).toList();
    }

    List<String> yearList(Object? raw) {
      if (raw is! List) return const [];
      return raw
          .map(
            (year) => switch (year) {
              final num value => value.toInt().toString(),
              final String value => value,
              _ => '',
            },
          )
          .where((year) => year.isNotEmpty)
          .toList();
    }

    final raw = <String, List<String>>{
      'genre': stringList(data['Genres']),
      'contentRating': stringList(data['OfficialRatings']),
      'tag': stringList(data['Tags']),
      'year': yearList(data['Years']),
    };

    const order = ['genre', 'year', 'contentRating', 'tag'];
    final titles = {
      'genre': t.libraries.filterCategories.genre,
      'year': t.libraries.filterCategories.year,
      'contentRating': t.libraries.filterCategories.contentRating,
      'tag': t.libraries.filterCategories.tag,
    };
    final values = <String, List<MediaFilterValue>>{};
    for (final key in order) {
      final entries = raw[key];
      if (entries == null || entries.isEmpty) continue;
      filters.add(
        MediaFilter(
          filter: key,
          filterType: key == MediaFilterField.year ? MediaFilterType.integer : MediaFilterType.tag,
          key: 'jellyfin:$key',
          title: titles[key] ?? key,
          type: 'filter',
          operators: valueOperators,
        ),
      );
      final sorted = List<String>.from(entries);
      if (key == 'year') {
        sorted.sort((a, b) => (int.tryParse(b) ?? 0).compareTo(int.tryParse(a) ?? 0));
      } else {
        sorted.sort();
      }
      values[key] = sorted.map((v) => MediaFilterValue(key: v, title: v)).toList();
    }
    return LibraryFilterResult(filters: filters, cachedValues: values);
  }

  Future<LibraryPage<MediaStudio>> fetchStudios(
    String libraryId, {
    required MediaKind kind,
    int offset = 0,
    int limit = 100,
    AbortController? abort,
  }) async {
    final response = await _http.get(
      '/Studios',
      queryParameters: {
        'UserId': connection.userId,
        'ParentId': libraryId,
        'Recursive': 'true',
        'IncludeItemTypes': kind == MediaKind.show ? 'Series' : 'Movie',
        'StartIndex': offset,
        'Limit': limit,
        'EnableTotalRecordCount': 'true',
        'SortBy': 'SortName',
        'SortOrder': 'Ascending',
        'EnableImageTypes': 'Primary',
      },
      abort: abort,
    );
    throwIfHttpError(response);
    final data = response.data;
    final raw = data is Map<String, dynamic> ? data['Items'] : null;
    final items = <MediaStudio>[];
    if (raw is List) {
      for (final entry in raw.whereType<Map<String, dynamic>>()) {
        final id = entry['Id']?.toString();
        final name = entry['Name'];
        if (id == null || id.isEmpty || name is! String || name.trim().isEmpty) continue;
        final tags = entry['ImageTags'];
        final tag = tags is Map ? tags['Primary'] : null;
        items.add(
          MediaStudio(
            id: id,
            name: name.trim(),
            imagePath: tag is String && tag.isNotEmpty
                ? '/Items/${Uri.encodeComponent(id)}/Images/Primary?tag=${Uri.encodeQueryComponent(tag)}'
                : null,
          ),
        );
      }
    }
    final count = raw is List ? raw.length : 0;
    return LibraryPage(
      items: items,
      offset: offset,
      totalCount: data is Map<String, dynamic>
          ? flexibleInt(data['TotalRecordCount']) ??
                fallbackPageTotal(offset: offset, itemCount: count, requestedSize: limit)
          : 0,
    );
  }

  Future<Map<String, dynamic>?> _safeFetchFilterPayload(String libraryId) async {
    if (!dialect.supportsAggregateItemFilters) {
      // Emby 4.9.5 returns 404 for `/Items/Filters`; its three facet routes below are verified 200.
      return _safeFetchFilterFacets(libraryId);
    }

    try {
      final response = await _http.get(
        '/Items/Filters',
        queryParameters: {'userId': connection.userId, 'ParentId': libraryId},
        timeout: _filtersTimeout,
      );
      throwIfHttpError(response);
      final data = response.data;
      return data is Map<String, dynamic> ? data : null;
    } on MediaServerHttpException catch (e, st) {
      if (!e.isTransient) rethrow;
      appLogger.w('JellyfinClient: /Items/Filters timed out (filters disabled)', error: e, stackTrace: st);
      return null;
    }
  }

  /// Reassemble the `/Items/Filters` payload from Emby's per-facet routes.
  ///
  /// Note the route spellings: Emby serves the ratings facet at
  /// `/OfficialRatings`, not the `/Items/OfficialRatings` form its siblings
  /// might suggest (that one 404s). Jellyfin has none of these four and answers
  /// the aggregate route instead.
  ///
  /// Same failure policy as the Jellyfin aggregate above: a transient failure
  /// leaves that facet empty, anything else (auth, 5xx, cancellation) throws
  /// so a real outage does not look like a library with no genres.
  Future<Map<String, dynamic>> _safeFetchFilterFacets(String libraryId) async {
    Future<List<String>> facet(String endpoint) async {
      try {
        return await _fetchFilterFacet(endpoint, libraryId);
      } on MediaServerHttpException catch (e, st) {
        if (!e.isTransient) rethrow;
        appLogger.w('MediaBrowserClient: $endpoint filter facet unreachable (facet empty)', error: e, stackTrace: st);
        return const [];
      }
    }

    final facets = await Future.wait([facet('/Genres'), facet('/OfficialRatings'), facet('/Tags'), facet('/Years')]);
    return {'Genres': facets[0], 'OfficialRatings': facets[1], 'Tags': facets[2], 'Years': facets[3]};
  }

  @override
  Future<List<String>> _fetchFilterFacet(String endpoint, String? libraryId) async {
    final response = await _http.get(
      endpoint,
      // `Recursive=true` is required: without it Emby only considers the
      // library view's direct children and every facet comes back empty
      // (measured against Emby 4.9.5 — `/Years` returns 0 vs 15 rows).
      // A null [libraryId] scopes the facet server-wide, which is what tag
      // suggestions want: MediaBrowser item DTOs carry no library id.
      queryParameters: {'UserId': connection.userId, 'ParentId': ?libraryId, 'Recursive': 'true'},
    );
    throwIfHttpError(response);
    final data = response.data;
    if (data is! Map<String, dynamic>) return const [];
    final items = data['Items'];
    if (items is! List) return const [];
    final names = <String>[];
    for (final item in items) {
      if (item is! Map<String, dynamic>) continue;
      final name = item['Name'];
      if (name is String && name.isNotEmpty) names.add(name);
    }
    return names;
  }

  /// Jellyfin has no `/sorts` listing endpoint, so this returns a hardcoded
  /// list based on the broad sort set Streamyfin exposes. Keys remain
  /// backend-neutral where Luroka already had saved preferences (`rating`,
  /// `lastViewedAt`, …); [JellyfinLibraryQueryTranslator] maps them to
  /// Jellyfin's `SortBy`/`SortOrder` at request time.
  @override
  Future<List<MediaSort>> fetchSortOptions(String libraryId, {String? libraryType}) async {
    final sorts = [
      MediaSort(key: 'title', descKey: 'title:desc', title: t.libraries.sortLabels.title, defaultDirection: 'asc'),
      MediaSort(
        key: 'rating',
        descKey: 'rating:desc',
        title: t.libraries.sortLabels.communityRating,
        defaultDirection: 'desc',
      ),
      MediaSort(
        key: 'criticRating',
        descKey: 'criticRating:desc',
        title: t.libraries.sortLabels.criticRating,
        defaultDirection: 'desc',
      ),
      MediaSort(
        key: 'addedAt',
        descKey: 'addedAt:desc',
        title: t.libraries.sortLabels.dateAdded,
        defaultDirection: 'desc',
      ),
      MediaSort(
        key: 'lastViewedAt',
        descKey: 'lastViewedAt:desc',
        title: t.libraries.sortLabels.datePlayed,
        defaultDirection: 'desc',
      ),
      MediaSort(
        key: 'viewCount',
        descKey: 'viewCount:desc',
        title: t.libraries.sortLabels.playCount,
        defaultDirection: 'desc',
      ),
      MediaSort(
        key: 'productionYear',
        descKey: 'productionYear:desc',
        title: t.libraries.sortLabels.productionYear,
        defaultDirection: 'desc',
      ),
      MediaSort(
        key: 'runtime',
        descKey: 'runtime:desc',
        title: t.libraries.sortLabels.runtime,
        defaultDirection: 'desc',
      ),
      MediaSort(
        key: 'officialRating',
        descKey: 'officialRating:desc',
        title: t.libraries.sortLabels.officialRating,
        defaultDirection: 'asc',
      ),
      MediaSort(
        key: 'originallyAvailableAt',
        descKey: 'originallyAvailableAt:desc',
        title: t.libraries.sortLabels.premiereDate,
        defaultDirection: 'desc',
      ),
      MediaSort(
        key: 'startDate',
        descKey: 'startDate:desc',
        title: t.libraries.sortLabels.startDate,
        defaultDirection: 'asc',
      ),
      MediaSort(
        key: 'airTime',
        descKey: 'airTime:desc',
        title: t.libraries.sortLabels.airTime,
        defaultDirection: 'asc',
      ),
      MediaSort(key: 'studio', descKey: 'studio:desc', title: t.libraries.sortLabels.studio, defaultDirection: 'asc'),
      MediaSort(key: 'random', title: t.libraries.sortLabels.random, defaultDirection: 'asc'),
    ];

    if (libraryType?.toLowerCase() == 'show') {
      sorts.insert(
        4,
        MediaSort(
          key: 'episode.addedAt',
          descKey: 'episode.addedAt:desc',
          title: t.libraries.sortLabels.lastEpisodeDateAdded,
          defaultDirection: 'desc',
        ),
      );
    }

    return sorts;
  }

  /// Jellyfin internalisation of the Plex-style filter map → [LibraryQuery]
  /// translation. Routes through [_fetchLibraryContent] so the
  /// [JellyfinLibraryQueryTranslator] handles the actual `/Items` query.
  ///
  /// [libraryKind] threads through so a "Shows" library returns Series rows
  /// rather than the recursive episode expansion Jellyfin would otherwise
  /// produce.
  @override
  Future<LibraryPage<MediaItem>> fetchLibraryPagedContent(
    String libraryId, {
    required LibraryQuery query,
    MediaKind? libraryKind,
    AbortController? abort,
  }) async {
    // [libraryKind] is only a fallback for library-default browsing. Explicit
    // grouping types on [query] (seasons/episodes) must keep priority.
    final effective =
        (query.kind == null && query.includeKinds.isEmpty && libraryKind != null && libraryKind != MediaKind.unknown)
        ? query.copyWith(kind: libraryKind)
        : query;
    return _fetchLibraryContent(libraryId, effective, abort: abort);
  }

  @override
  Future<LibraryPage<MediaItem>> fetchKidsLibraryPage(
    String libraryId, {
    required LibraryQuery query,
    required void Function(int count) onRawCount,
    MediaKind? libraryKind,
    AbortController? abort,
  }) {
    final effective =
        (query.kind == null && query.includeKinds.isEmpty && libraryKind != null && libraryKind != MediaKind.unknown)
        ? query.copyWith(kind: libraryKind)
        : query;
    return _fetchLibraryContent(libraryId, effective, abort: abort, onRawCount: onRawCount);
  }

  /// Queue a metadata refresh for the library. Jellyfin treats a library
  /// view as an item, so we POST to `/Items/{id}/Refresh`. `FullRefresh`
  /// re-pulls metadata from configured providers; `replaceAllMetadata=false`
  /// preserves user edits — same UX as Plex's `refresh?force=1`.
  @override
  Future<void> refreshLibraryMetadata(String libraryId) async {
    final response = await _http.post(
      '/Items/${_segment(libraryId)}/Refresh',
      queryParameters: {
        'metadataRefreshMode': 'FullRefresh',
        'imageRefreshMode': 'Default',
        'replaceAllMetadata': 'false',
        'replaceAllImages': 'false',
      },
    );
    throwIfHttpError(response);
  }

  /// Jellyfin has no single-round-trip equivalent of Plex's
  /// `?includeOnDeck=1`. We approximate it for shows by chaining a second
  /// request to `/Shows/NextUp` filtered by `seriesId`. NextUp's defaults
  /// (`enableResumable=true`, `disableFirstEpisode=false`) match Plex
  /// OnDeck semantics: returns the resume episode when one exists, or S1E1
  /// when the user hasn't started. Movies and other kinds short-circuit.
  ///
  /// Unless the caller already knows the library, the owning CollectionFolder
  /// takes a best-effort `/Items/{id}/Ancestors` round trip of its own.
  ///
  /// The chain stays sequential — firing requests together measured no
  /// better, because they contend rather than overlap (`/Shows/NextUp` went
  /// from 380ms alone to 1395ms beside the detail fetch). Instead the item is
  /// handed to [onItemReady] the moment it lands, so the caller can paint
  /// without waiting for the ancestors or on-deck round trips.
  @override
  Future<({MediaItem? item, MediaItem? onDeckEpisode})> fetchItemWithOnDeck(
    String id, {
    void Function(MediaItem item)? onItemReady,
    bool resolveLibrary = true,
    bool? isShow,
  }) async {
    final item = await fetchItem(id);
    if (item == null) return (item: null, onDeckEpisode: null);
    onItemReady?.call(item);
    // Do not compete with the full-detail query for server resources. Once it
    // lands, the on-deck and library attribution requests are independent.
    final nextUpFuture = item.kind == MediaKind.show
        ? _safeFetchItemsArray('/Shows/NextUp', {
            'seriesId': id,
            'userId': connection.userId,
            'Limit': '1',
            'Fields': _episodeRowFields,
            if (sendNextUpRewatching) 'EnableRewatching': 'true',
            ...jellyfinImageQueryParameters,
          })
        : null;
    final stamped = isOfflineMode || !resolveLibrary ? item : await _withLibraryFromAncestors(item);
    if (item.kind != MediaKind.show) return (item: stamped, onDeckEpisode: null);
    final nextUp = await nextUpFuture!;
    final onDeckEpisode = nextUp.isEmpty ? null : _mapItem(nextUp.first);
    return (item: stamped, onDeckEpisode: onDeckEpisode);
  }

  /// In-flight `fetchItem` requests, keyed by item id.
  ///
  /// Opening a detail screen issues two identical full-detail GETs for the
  /// same id at the same time — `_loadFullMetadata` and, from
  /// `_initWatchlistState`, `fetchExternalIds` — and playback start adds three
  /// more. Each one makes the server rebuild the whole dto (People, Chapters
  /// and MediaSources are a DB query apiece, Trickplay several), so the
  /// duplicates are expensive on both ends.
  ///
  /// Single-flight only: once a request settles the next caller re-fetches, so
  /// nothing here can serve a stale item.
  final Map<String, Future<MediaItem?>> _inFlightItems = {};

  Future<MediaItem?> fetchPreviewItem(String id, {required AbortController abort}) async {
    const fields = 'Overview,Genres,People,ProductionYear,OfficialRating,PremiereDate,RecursiveItemCount';
    final previewFields = backend == MediaBackend.emby ? '$fields,ProviderIds' : fields;
    final response = await _http.get(
      '/Users/${_segment(connection.userId)}/Items/${_segment(id)}',
      queryParameters: {'Fields': previewFields},
      abort: abort,
      timeout: const Duration(seconds: 8),
    );
    abort.throwIfAborted();
    if (response.statusCode == 404) return null;
    throwIfHttpError(response);
    final data = response.data;
    if (data is! Map<String, dynamic>) return null;
    await _prepareKidsRows([data]);
    abort.throwIfAborted();
    return KidsProfileService.instance.allowedItem(_mapItem(data));
  }

  /// Poster rows need scores and provider IDs, not individual playback DTOs.
  Future<Map<String, MediaItem>> fetchPosterScores(Set<String> ids, AbortController abort) async {
    if (ids.isEmpty || isOfflineMode || KidsProfileService.instance.isActiveKids) return const {};
    final response = await _getItemsResponse('/Items', {
      'userId': connection.userId,
      'Ids': ids.join(','),
      'Limit': '${ids.length}',
      'Fields': 'ProviderIds,CommunityRating,OfficialRating',
      'EnableImages': 'false',
      'EnableUserData': 'false',
      'EnableTotalRecordCount': 'false',
    }, null, abort: abort, allowEndpointFailover: false);
    throwIfHttpError(response);
    abort.throwIfAborted();
    return {for (final item in _mapItems(_itemsArray(response.data))) if (ids.contains(item.id)) item.id: item};
  }

  @override
  Future<MediaItem?> fetchItem(String id) {
    final existing = _inFlightItems[id];
    if (existing != null) return existing;

    late final Future<MediaItem?> request;
    request = _fetchItemOnce(id).whenComplete(() {
      if (identical(_inFlightItems[id], request)) _inFlightItems.remove(id);
    });
    _inFlightItems[id] = request;
    return request;
  }

  /// [fetchItem], but a fresh cached row (≤ [playbackMetadataCacheFreshness]
  /// old) short-circuits the network round trip.
  ///
  /// The single writer for this endpoint's row is [_fetchItemOnce] with the
  /// full [_detailFields] shape, so a fresh row always carries `MediaSources`,
  /// `Chapters` and `Trickplay`, and the raw DTO survives [_mapItem] — the
  /// offline path below already relies on that. Playback start and the
  /// controls' extras loader both re-request this exact payload seconds after
  /// the detail screen fetched it ( documents the duplicate-fetch cost),
  /// which is what serving the fresh row removes. Purely an optimization
  /// layer: any miss, staleness, cache error or mapping failure falls through
  /// to [fetchItem] unchanged — including offline mode, where [fetchItem]
  /// reads the cache without a freshness bound.
  Future<MediaItem?> fetchItemFreshCacheFirst(String id) async {
    final endpoint = '/Users/${_segment(connection.userId)}/Items/${_segment(id)}';
    try {
      final cached = await cache.getIfFresh(ServerId(cacheServerId), endpoint, maxAge: playbackMetadataCacheFreshness);
      if (cached != null) {
        await _prepareKidsRows([cached]);
        final item = _mapItem(cached);
        if (item != null) return item;
      }
    } catch (e, st) {
      appLogger.w('JellyfinClient.fetchItemFreshCacheFirst cache read failed', error: e, stackTrace: st);
    }
    return fetchItem(id);
  }

  Future<MediaItem?> _fetchItemOnce(String id) async {
    final endpoint = '/Users/${_segment(connection.userId)}/Items/${_segment(id)}';
    // Contract:
    // - 200 with parseable Map → MediaItem
    // - 200 with non-Map body (HTML/text proxy page, empty) → null
    // - 404 → null (item doesn't exist server-side)
    // - 401/403/5xx → throw [MediaServerHttpException] so the UI can
    // surface "auth required" / "server unavailable". Falling back to
    // a cached row here would mislead the user into thinking they're
    // still connected — explicit cache reads belong to the offline path.
    // - Pure transport errors (no HTTP response) → fall back to cached row
    // when present, otherwise rethrow.
    if (isOfflineMode) {
      final cached = await cache.get(ServerId(cacheServerId), endpoint);
      if (cached is Map<String, dynamic>) {
        await _prepareKidsRows([cached]);
        return _mapItem(cached);
      }
      return null;
    }
    try {
      final response = await _http.get(endpoint, queryParameters: {'Fields': _detailFields});
      throwIfHttpError(response);
      final data = response.data;
      if (data is! Map<String, dynamic>) return null;
      await _prepareKidsRows([data]);
      try {
        await cache.put(ServerId(cacheServerId), endpoint, data);
      } catch (e, st) {
        appLogger.w('JellyfinClient.fetchItem cache write failed', error: e, stackTrace: st);
      }
      return _mapItem(data);
    } on MediaServerHttpException catch (e) {
      if (e.statusCode == 404) return null;
      // An answered request (401/403/5xx) or a client-side cancellation must
      // surface as-is. Pure transport failures (dead socket, DNS, connect
      // timeout) carry no status code — and the HTTP layer wraps them into
      // [MediaServerHttpException], so they arrive here rather than in the
      // generic catch below. Apply the documented cache fallback.
      if (e.statusCode != null || e.isCancellation) rethrow;
      appLogger.w('JellyfinClient.fetchItem network call failed', error: e);
      final cached = await _cachedItemFallback(endpoint);
      if (cached != null) return cached;
      rethrow;
    } catch (e) {
      // Non-HTTP failure while handling the response (e.g. mapping). Same
      // best-effort fallback before surfacing.
      appLogger.w('JellyfinClient.fetchItem network call failed', error: e);
      final cached = await _cachedItemFallback(endpoint);
      if (cached != null) return cached;
      rethrow;
    }
  }

  /// Best-effort cached-row read for [_fetchItemOnce]'s failure fallbacks.
  /// Returns null on miss or on a cache/mapping error (logged) so the caller
  /// rethrows its original failure.
  Future<MediaItem?> _cachedItemFallback(String endpoint) async {
    try {
      final cached = await cache.get(ServerId(cacheServerId), endpoint);
      if (cached is Map<String, dynamic>) return _mapItem(cached);
    } catch (e, st) {
      appLogger.w('JellyfinClient.fetchItem cache fallback failed', error: e, stackTrace: st);
    }
    return null;
  }

  @override
  Future<List<MediaItem>> fetchChildren(String parentId) => _fetchChildrenInternal(parentId);

  /// [fetchChildren] plus incremental delivery: [onPage] receives the
  /// accumulated items after each intermediate page of the generic
  /// direct-children query — never for single-page listings, the final page,
  /// or the single-shot seasons response.
  Future<List<MediaItem>> _fetchChildrenInternal(
    String parentId, {
    void Function(List<MediaItem> itemsSoFar)? onPage,
  }) async {
    // Cache keys include userId so two users on the same server don't share
    // per-user UserData (watched state) baked into the response.
    final seasonsKey = '/Shows/$parentId/Seasons?userId=${connection.userId}';
    final childrenKey = '/Items?ParentId=$parentId&userId=${connection.userId}';

    if (isOfflineMode) {
      final cachedSeasons = await cache.get(ServerId(cacheServerId), seasonsKey);
      if (cachedSeasons != null) {
        final items = _itemsArray(cachedSeasons);
        if (items.isNotEmpty) return _mapItems(items);
      }
      final cachedChildren = await cache.get(ServerId(cacheServerId), childrenKey);
      if (cachedChildren != null) {
        return _mapItems(_itemsArray(cachedChildren));
      }
      return const [];
    }

    // For a series, the direct children are SEASONS (not the recursive
    // episode expansion). Match Findroid: showsApi.getSeasons(seriesId)
    // → /Shows/{seriesId}/Seasons. If the parent isn't a series this
    // returns an empty list (or 404), so we fall through.
    try {
      final seasons = await _http.get(
        '/Shows/${_segment(parentId)}/Seasons',
        queryParameters: {'userId': connection.userId, 'Fields': _browseFields, ...jellyfinImageQueryParameters},
      );
      if (seasons.statusCode == 200) {
        final data = seasons.data;
        final items = _itemsArray(data);
        if (items.isNotEmpty && data is Map<String, dynamic>) {
          try {
            await cache.put(ServerId(cacheServerId), seasonsKey, data);
          } catch (e, st) {
            appLogger.w('JellyfinClient.fetchChildren season cache write failed', error: e, stackTrace: st);
          }
          return _mapItems(items);
        }
      }
    } on MediaServerHttpException {
      // Not a series — fall through to the generic ParentId query.
    }
    // Generic direct-children query: works for season → episodes,
    // collection → items, etc. Page it so large seasons/folders don't truncate
    // at Jellyfin's per-request limit.
    final allRaw = await drainPages<Map<String, dynamic>>(
      (start, size) async {
        final response = await _http.get(
          '/Items',
          queryParameters: {
            'userId': connection.userId,
            'ParentId': parentId,
            'Fields': _episodeRowFields,
            'StartIndex': '$start',
            'Limit': '$size',
            ..._episodeOrderQueryParameters,
            ...jellyfinImageQueryParameters,
          },
        );
        throwIfHttpError(response);
        return _pagedItems(response.data, offset: start, requestedSize: size, map: (rows) => rows);
      },
      pageSize: _childrenPageSize,
      stopOnShortPage: true,
      onPage: onPage == null ? null : (raw) => onPage(_mapItems(raw)),
    );
    try {
      await cache.put(ServerId(cacheServerId), childrenKey, {'Items': allRaw, 'TotalRecordCount': allRaw.length});
    } catch (e, st) {
      appLogger.w('JellyfinClient.fetchChildren cache write failed', error: e, stackTrace: st);
    }
    return _mapItems(allRaw);
  }

  @override
  Future<LibraryPage<MediaItem>> fetchChildrenPage(
    String parentId, {
    int? start,
    int? size,
    AbortController? abort,
  }) async {
    final offset = start ?? 0;
    final pageSize = size ?? _pagedListPageSize;
    final seasonsKey = '/Shows/$parentId/Seasons?userId=${connection.userId}';
    final childrenKey = '/Items?ParentId=$parentId&userId=${connection.userId}';

    if (isOfflineMode) {
      final cachedSeasons = await cache.get(ServerId(cacheServerId), seasonsKey);
      if (cachedSeasons != null) {
        final allSeasons = _mapItems(_itemsArray(cachedSeasons));
        if (allSeasons.isNotEmpty) {
          final safeOffset = offset.clamp(0, allSeasons.length).toInt();
          final end = (safeOffset + pageSize).clamp(0, allSeasons.length).toInt();
          return LibraryPage<MediaItem>(
            items: allSeasons.sublist(safeOffset, end),
            totalCount: allSeasons.length,
            offset: offset,
          );
        }
      }
      final cached = await cache.get(ServerId(cacheServerId), childrenKey);
      final all = cached == null ? const <MediaItem>[] : _mapItems(_itemsArray(cached));
      final safeOffset = offset.clamp(0, all.length).toInt();
      final end = (safeOffset + pageSize).clamp(0, all.length).toInt();
      final pageItems = all.sublist(safeOffset, end);
      return LibraryPage<MediaItem>(items: pageItems, totalCount: all.length, offset: offset);
    }

    try {
      final seasons = await _http.get(
        '/Shows/${_segment(parentId)}/Seasons',
        queryParameters: {
          'userId': connection.userId,
          'StartIndex': offset.toString(),
          'Limit': pageSize.toString(),
          'EnableTotalRecordCount': 'true',
          'Fields': _browseFields,
          ...jellyfinImageQueryParameters,
        },
        abort: abort,
      );
      if (seasons.statusCode == 200) {
        final data = seasons.data;
        final items = _itemsArray(data);
        final rawTotal = data is Map<String, dynamic> ? data['TotalRecordCount'] : null;
        if (items.isNotEmpty || (rawTotal is int && rawTotal > 0)) {
          return _pagedItems(data, offset: offset, requestedSize: pageSize, map: _mapItems);
        }
      }
    } on MediaServerHttpException {
      // Not a series — fall through to the generic ParentId query.
    }

    final response = await _http.get(
      '/Items',
      queryParameters: {
        'userId': connection.userId,
        'ParentId': parentId,
        'StartIndex': offset.toString(),
        'Limit': pageSize.toString(),
        'EnableTotalRecordCount': 'true',
        'Fields': _episodeRowFields,
        ..._episodeOrderQueryParameters,
        ...jellyfinImageQueryParameters,
      },
      abort: abort,
    );
    throwIfHttpError(response);
    return _pagedItems(response.data, offset: offset, requestedSize: pageSize, map: _mapItems);
  }

  @override
  Future<int?> fetchLatestEpisodeAddedAt(String seriesId, {AbortController? abort}) async =>
      (await fetchRecentlyAddedEpisodes(seriesId, limit: 1, abort: abort)).firstOrNull?.addedAt;

  @override
  Future<List<MediaItem>> fetchRecentlyAddedEpisodes(String seriesId, {required int limit, AbortController? abort}) async {
    final page = await _fetchLibraryContent(
      seriesId,
      LibraryQuery(
        kind: MediaKind.episode,
        limit: limit,
        sort: const LibrarySort(field: 'addedAt'),
      ),
      abort: abort,
      fromSeries: true,
    );
    return page.items;
  }

  Future<LibraryPage<MediaItem>> fetchSeasonEpisodesPage(
    String seriesId,
    String seasonId, {
    int? start,
    int? size,
    AbortController? abort,
  }) async {
    if (isOfflineMode) {
      return fetchChildrenPage(seasonId, start: start, size: size, abort: abort);
    }

    final offset = start ?? 0;
    final pageSize = size ?? _pagedListPageSize;
    final response = await _http.get(
      '/Shows/${_segment(seriesId)}/Episodes',
      queryParameters: {
        'userId': connection.userId,
        'SeasonId': seasonId,
        'StartIndex': offset.toString(),
        'Limit': pageSize.toString(),
        'EnableTotalRecordCount': 'true',
        'IsMissing': 'false',
        'IsVirtualUnaired': 'false',
        'Fields': _episodeRowFields,
        ...jellyfinImageQueryParameters,
      },
      abort: abort,
    );
    throwIfHttpError(response);
    return _pagedItems(response.data, offset: offset, requestedSize: pageSize, map: _mapItems);
  }

  /// Jellyfin folder browsing mirrors Jellyfin Web/Findroid/Swiftfin: query
  /// direct children of the library/folder with `Recursive=false`. This is
  /// distinct from [fetchLibraryPagedContent], which intentionally recurses
  /// through a library to show metadata groupings like albums, artists, shows, etc.
  @override
  Future<List<MediaItem>> fetchLibraryFolders(String libraryId, {void Function(List<MediaItem> itemsSoFar)? onPage}) =>
      _fetchFolderChildren(libraryId, onPage: onPage);

  /// Contents of a Jellyfin folder. Kept separate from [fetchChildren] so the
  /// folder tree can use direct-child semantics even for music libraries —
  /// except for show/season rows, which surface as expandable folders in the
  /// tree but whose children come from the metadata hierarchy.
  ///
  /// [onPage] surfaces the accumulated items (server order) after each
  /// intermediate page so callers can render while pagination continues; it is
  /// never called for single-page listings or the final page (the returned
  /// list covers those).
  @override
  Future<List<MediaItem>> fetchFolderChildren(
    MediaItem folder, {
    String? libraryId,
    String? libraryTitle,
    void Function(List<MediaItem> itemsSoFar)? onPage,
  }) {
    if (folder.kind == MediaKind.show || folder.kind == MediaKind.season) {
      return _fetchChildrenInternal(folder.id, onPage: onPage);
    }
    return _fetchFolderChildren(folder.id, onPage: onPage);
  }

  /// Page through `/Items?ParentId=..&Recursive=false` with the given type
  /// filter. [onRawPage] receives the accumulated rows after each intermediate
  /// page (never for single-page listings or the final page).
  Future<List<Map<String, dynamic>>> _pageFolderQuery(
    String parentId,
    Map<String, String> typeParams,
    String fields, {
    void Function(List<Map<String, dynamic>> rowsSoFar)? onRawPage,
  }) {
    return drainPages<Map<String, dynamic>>(
      (start, size) async {
        final response = await _http.get(
          '/Items',
          queryParameters: {
            'userId': connection.userId,
            'ParentId': parentId,
            'Recursive': 'false',
            'StartIndex': '$start',
            'Limit': '$size',
            'EnableTotalRecordCount': 'true',
            'SortBy': 'SortName',
            'SortOrder': 'Ascending',
            'Fields': fields,
            ...typeParams,
            ...jellyfinImageQueryParameters,
          },
        );
        throwIfHttpError(response);
        return _pagedItems(response.data, offset: start, requestedSize: size, map: (rows) => rows);
      },
      pageSize: _childrenPageSize,
      stopOnShortPage: true,
      onPage: onRawPage,
    );
  }

  Future<List<MediaItem>> _fetchFolderChildren(
    String parentId, {
    void Function(List<MediaItem> itemsSoFar)? onPage,
  }) async {
    final cacheKey = '/Items?ParentId=$parentId&Recursive=false&userId=${connection.userId}';
    if (isOfflineMode) {
      final cached = await cache.get(ServerId(cacheServerId), cacheKey);
      return cached == null ? const [] : _mapItems(_itemsArray(cached));
    }

    // Two parallel queries split by type: attaching UserData to a folder dto
    // makes Jellyfin compute a recursive unplayed count PER FOLDER (measured
    // ~100-200ms each on a real 10.11 server — the dominant cost of folder
    // browsing), and the tree renders no watch state on plain folder rows.
    // Media children keep UserData: leaves resolve it with a cheap lookup and
    // series need it for the unwatched badge. Folders-then-media matches the
    // folders-first ordering the final sort below produces.
    List<Map<String, dynamic>>? folderRows;
    final foldersFuture = _pageFolderQuery(parentId, {
      'IncludeItemTypes': 'Folder,CollectionFolder',
      'EnableUserData': 'false',
    }, _folderRowFields).then((rows) => folderRows = rows);

    final mediaFuture = _pageFolderQuery(
      parentId,
      {'ExcludeItemTypes': 'Folder,CollectionFolder'},
      _folderBrowseFields,
      onRawPage: onPage == null
          ? null
          : (rowsSoFar) {
              // Only emit once the (typically single, fast) folders query has
              // landed so partial snapshots never reorder later.
              final folders = folderRows;
              if (folders == null) return;
              onPage(List<MediaItem>.unmodifiable(_mapItems([...folders, ...rowsSoFar])));
            },
    );

    final results = await Future.wait([foldersFuture, mediaFuture]);
    final allRaw = <Map<String, dynamic>>[...results[0], ...results[1]];

    allRaw.sort((a, b) {
      final folderRank = (_isJellyfinFolderDto(a) ? 0 : 1).compareTo(_isJellyfinFolderDto(b) ? 0 : 1);
      if (folderRank != 0) return folderRank;
      return _jellyfinFolderSortName(a).compareTo(_jellyfinFolderSortName(b));
    });

    try {
      await cache.put(ServerId(cacheServerId), cacheKey, {'Items': allRaw, 'TotalRecordCount': allRaw.length});
    } catch (e, st) {
      appLogger.w('JellyfinClient.fetchFolderChildren cache write failed', error: e, stackTrace: st);
    }
    return _mapItems(allRaw);
  }

  /// All directly-playable descendants of [parentId] (Movies + Episodes +
  /// Audio tracks), recursively expanded. Used by the playback launcher so a
  /// collection containing a Series plays its episodes instead of the
  /// unplayable Series entry, a playlist mixing both comes through the same
  /// path, and an album/artist/audio-playlist expands to its tracks.
  /// Direct browsing keeps using [fetchChildren] / [fetchPlaylistPage]
  /// since those preserve the container shape (Series rows, PlaylistItemId).
  ///
  @override
  Future<List<MediaItem>> fetchPlayableDescendants(String parentId, {AbortController? abort}) async {
    final items = await _fetchAllPlayableDescendants(
      parentId,
      includeItemTypes: _playableDescendantTypes,
      abort: abort,
    );
    abort?.throwIfAborted();
    if (items.isNotEmpty) return items;
    // Jellyfin links music to artists via *tags*, not the folder tree — a
    // MusicArtist is usually not its tracks' ancestor, so the recursive
    // `ParentId` query above comes back empty for tag-only artists (folder-
    // backed artists resolve on the first query and never reach this).
    // Retry once by album-artist credit, tracks only.
    return _fetchAllPlayableDescendants(parentId, includeItemTypes: 'Audio', byAlbumArtist: true, abort: abort);
  }

  /// Playable video descendants for a folder browse row. This includes
  /// Jellyfin's generic `Video` / `MusicVideo` kinds for home-video libraries,
  /// but deliberately excludes `Audio` so folder playback never starts music.
  Future<List<MediaItem>> fetchPlayableFolderDescendants(String parentId, {AbortController? abort}) {
    return _fetchAllPlayableDescendants(parentId, includeItemTypes: _playableFolderDescendantTypes, abort: abort);
  }

  Future<List<MediaItem>> _fetchAllPlayableDescendants(
    String parentId, {
    required String includeItemTypes,
    bool byAlbumArtist = false,
    AbortController? abort,
  }) {
    return drainPages<MediaItem>(
      (start, size) => _fetchPlayableDescendantsPage(
        parentId,
        start: start,
        size: size,
        abort: abort,
        includeItemTypes: includeItemTypes,
        byAlbumArtist: byAlbumArtist,
      ),
      pageSize: _pagedListPageSize,
      abort: abort,
    );
  }

  @override
  Future<LibraryPage<MediaItem>> fetchPlayableDescendantsPage(
    String parentId, {
    int? start,
    int? size,
    AbortController? abort,
  }) {
    return _fetchPlayableDescendantsPage(
      parentId,
      start: start,
      size: size,
      abort: abort,
      includeItemTypes: _playableDescendantTypes,
    );
  }

  Future<LibraryPage<MediaItem>> _fetchPlayableDescendantsPage(
    String parentId, {
    int? start,
    int? size,
    AbortController? abort,
    required String includeItemTypes,
    bool byAlbumArtist = false,
  }) async {
    final offset = start ?? 0;
    final pageSize = size ?? _pagedListPageSize;
    final response = await _http.get(
      '/Items',
      queryParameters: {
        'userId': connection.userId,
        // Tag-linked music artists have no folder descendants; the retry in
        // [fetchPlayableDescendants] expands them by album-artist credit.
        if (byAlbumArtist) 'AlbumArtistIds': parentId else 'ParentId': parentId,
        'Recursive': 'true',
        'IncludeItemTypes': includeItemTypes,
        'StartIndex': offset.toString(),
        'Limit': pageSize.toString(),
        'Fields': _episodeRowFields,
        ..._excludeVirtualItemsQuery,
        ...jellyfinImageQueryParameters,
      },
      abort: abort,
    );
    throwIfHttpError(response);
    return _pagedItems(response.data, offset: offset, requestedSize: pageSize, map: _mapItems);
  }

  /// All episodes of a series in the watch order selected by the
  /// `SettingsService.specialsOrdering` preference:
  ///
  /// - `respectServer` — the response order is preserved. `/Shows/{id}/Episodes`
  /// ignores `SortBy` (only `Random` is honored) and returns Jellyfin's
  /// native watch order: Specials placed into their aired seasons only via
  /// explicit `AirsBefore*` metadata (per the server-wide
  /// `DisplaySpecialsWithinSeasons` setting), unplaced Specials in a leading
  /// season-0 block that never interrupts the regular run.
  /// - `airDate` / `specialsLast` — the assembled list is re-sorted by
  /// [sortEpisodesByWatchOrder] so online next/prev matches downloads and
  /// offline playback (/).
  ///
  /// Paging is stable in every mode: the server materializes the full episode
  /// list before applying `StartIndex`/`Limit`.
  ///
  /// Uses [_queueFields] (`UserData` + `PremiereDate`) instead of the full
  /// browse field set so the response stays small even for shows with thousands
  /// of episodes.
  ///
  /// Paged in [_episodeQueuePageSize] chunks so long-running shows still get
  /// a complete client-side next/previous queue without one huge response.
  @override
  Future<List<MediaItem>?> fetchClientSideEpisodeQueue(String seriesId, {AbortController? abort}) async {
    final all = await drainPages<MediaItem>(
      (start, size) async {
        final response = await _http.get(
          '/Shows/${_segment(seriesId)}/Episodes',
          queryParameters: {
            'userId': connection.userId,
            'Fields': _queueFields,
            'StartIndex': '$start',
            'Limit': '$size',
            'IsMissing': 'false',
            'IsVirtualUnaired': 'false',
            ..._episodeOrderQueryParameters,
            ...jellyfinImageQueryParameters,
          },
          abort: abort,
        );
        abort?.throwIfAborted();
        throwIfHttpError(response);
        return _pagedItems(response.data, offset: start, requestedSize: size, map: _mapItems);
      },
      pageSize: _episodeQueuePageSize,
      abort: abort,
      stopOnShortPage: true,
    );

    abort?.throwIfAborted();
    final ordering = effectiveSpecialsOrdering();
    if (ordering != SpecialsOrdering.respectServer) {
      sortEpisodesByWatchOrder(all, ordering: ordering);
    }
    return all;
  }

  @override
  Future<List<MediaItem>> searchItems(
    String query, {
    int limit = 100,
    AbortController? abort,
    Set<String> excludedLibraryIds = const {},
  }) async {
    // Jellyfin search rows cannot be attributed to a library after the fact:
    // there is no library field, and `ParentId` (which this request does not
    // even ask for) resolves to a season or physical folder, never the owning
    // CollectionFolder. Searching one scoped request per visible library is
    // therefore the only way a hit ever learns which library it came from
    // — and the only way a hidden library can be excluded at all.
    final libraries = await _searchLibraryViews(abort: abort);
    final visible = [
      for (final library in libraries)
        // A photo library holds nothing search surfaces.
        if (!excludedLibraryIds.contains(library.id) && library.kind != MediaKind.photo) library,
    ];
    if (visible.isEmpty) return const [];

    // Each leg keeps the full candidate budget. Splitting it would cap a
    // library that holds every match (two visible libraries, 100 matches in
    // one, would return 50), and the caller's pre-ranking budget guarantee is
    // worth more than the payload saved.
    const concurrency = 3;
    // Legs can overlap: `/Artists` resolves parentId to an *ancestor* filter,
    // so an artist with tracks in two visible music libraries comes back from
    // both. Ranking does not deduplicate, so the first hit wins here — the
    // same merge the Plex search does across its supplemental legs.
    final deduplicated = <String, MediaItem>{};
    var nextLibrary = 0;
    final results = List<List<MediaItem>>.filled(visible.length, const []);
    Future<void> worker() async {
      while (nextLibrary < visible.length) {
        abort?.throwIfAborted();
        final index = nextLibrary++;
        results[index] = await _searchLibrary(visible[index], query, limit: limit, abort: abort);
      }
    }

    await Future.wait(List.generate(visible.length.clamp(0, concurrency), (_) => worker()));
    for (final items in results) {
      for (final item in items) {
        deduplicated.putIfAbsent(item.id, () => item);
      }
    }
    return deduplicated.values.toList();
  }

  /// Search a single library. Results are stamped with it, which is the only
  /// way a Jellyfin search hit ever learns which library it came from.
  Future<List<MediaItem>> _searchLibrary(
    MediaLibrary library,
    String query, {
    required int limit,
    AbortController? abort,
  }) async {
    // MusicAlbum is a folder DTO: requesting UserData or count fields makes
    // small servers compute recursive unplayed/count data per album.
    // Keep albums and Audio leaves on separate requests so albums can disable
    // UserData while tracks retain their cheap direct play-state lookup.
    final itemFutures = library.kind == MediaKind.artist
        ? <Future<List<Map<String, dynamic>>>>[
            _fetchItemsArray('/Items', {
              'userId': connection.userId,
              'SearchTerm': query,
              'Recursive': 'true',
              'Limit': limit.toString(),
              'IncludeItemTypes': 'MusicAlbum',
              'ParentId': library.id,
              'Fields': _musicAlbumRowFields,
              'EnableUserData': 'false',
              'EnableTotalRecordCount': 'false',
              ...jellyfinImageQueryParameters,
            }, abort: abort),
            _fetchItemsArray('/Items', {
              'userId': connection.userId,
              'SearchTerm': query,
              'Recursive': 'true',
              'Limit': limit.toString(),
              'IncludeItemTypes': 'Audio',
              'ParentId': library.id,
              'Fields': _musicTrackRowFields,
              'EnableTotalRecordCount': 'false',
              ...jellyfinImageQueryParameters,
            }, abort: abort),
          ]
        : library.kind == MediaKind.movie && dialect.searchesMovieLibrariesByMediaType
        // Emby answers `IncludeItemTypes=Movie` searches in seconds on large
        // libraries; `MediaTypes=Video` returns the same rows in milliseconds.
        ? <Future<List<Map<String, dynamic>>>>[
            _fetchItemsArray('/Items', {
              'userId': connection.userId,
              'SearchTerm': query,
              'Recursive': 'true',
              'Limit': limit.toString(),
              'MediaTypes': 'Video',
              'ParentId': library.id,
              'Fields': '$_hubRowFields,OriginalTitle,SortName,ProviderIds',
              'EnableTotalRecordCount': 'false',
              ...jellyfinImageQueryParameters,
            }, abort: abort).then(
              (rows) => [
                for (final row in rows)
                  if (row['Type'] == 'Movie') row,
              ],
            ),
          ]
        : <Future<List<Map<String, dynamic>>>>[
            _fetchItemsArray('/Items', {
              'userId': connection.userId,
              'SearchTerm': query,
              'Recursive': 'true',
              'Limit': limit.toString(),
              'IncludeItemTypes': _searchItemTypesFor(library.kind),
              'ParentId': library.id,
              'Fields': '$_hubRowFields,OriginalTitle,SortName,ProviderIds',
              'EnableTotalRecordCount': 'false',
              ...jellyfinImageQueryParameters,
            }, abort: abort),
          ];
    // Artists come from the dedicated /Artists endpoint: `/Items?SearchTerm=`
    // only matches folder-derived MusicArtist rows, so tag-only artists would
    // never appear. It takes parentId and resolves it to an ancestor filter,
    // but only a music library can contain any — asking elsewhere just buys
    // an empty response. Best-effort: a music-endpoint hiccup shouldn't sink
    // the leg's video siblings.
    final artistsFuture = library.kind == MediaKind.artist
        ? _safeFetchItemsArray('/Artists', {
            'userId': connection.userId,
            'searchTerm': query,
            'Limit': limit.toString(),
            'parentId': library.id,
            'EnableTotalRecordCount': 'false',
            ...jellyfinImageQueryParameters,
          }, abort: abort)
        : Future<List<Map<String, dynamic>>>.value(const []);

    final results = await Future.wait([...itemFutures, artistsFuture]);
    abort?.throwIfAborted();
    return [
      for (final item in _mapItems([for (final result in results) ...result]))
        item.copyWith(libraryId: library.id, libraryTitle: library.title),
    ];
  }

  /// Library views a scoped search pass works from: the last load's when warm
  /// (see [_loadedLibraryViews]), otherwise fetched under [abort].
  Future<List<MediaLibrary>> _searchLibraryViews({AbortController? abort}) async {
    var libraries = _loadedLibraryViews;
    if (libraries == null) {
      libraries = await _fetchLibraries(abort: abort);
      // `??=`, not `=`: an explicit library load that started later can finish
      // first, and this older response must not clobber its newer views.
      _loadedLibraryViews ??= libraries;
    }
    abort?.throwIfAborted();
    return libraries;
  }

  /// `/Persons` lists people with no title this user can see and ignores
  /// `parentId`, so every candidate is confirmed against the same `/Items`
  /// query [fetchPersonMediaPage] runs. Hidden libraries can only be honoured
  /// there: the check is scoped to each library that stays visible.
  @override
  Future<List<MediaPerson>> searchPeople(
    String query, {
    int limit = defaultPeopleSearchLimit,
    AbortController? abort,
    Set<String> excludedLibraryIds = const {},
  }) async {
    // Null = one unscoped check per person, which is exact whenever no
    // library that can hold a filmography title is hidden.
    List<MediaLibrary>? checkedLibraries;
    if (excludedLibraryIds.isNotEmpty) {
      final titleLibraries = [
        for (final library in await _searchLibraryViews(abort: abort))
          // Music and photo libraries never hold a Movie or Series.
          if (library.kind != MediaKind.artist && library.kind != MediaKind.photo) library,
      ];
      final visible = [
        for (final library in titleLibraries)
          if (!excludedLibraryIds.contains(library.id)) library,
      ];
      if (visible.isEmpty) return const [];
      if (visible.length < titleLibraries.length) checkedLibraries = visible;
    }

    // Emby's `/Persons` takes 20+ s on a large server, past the search
    // deadline; its `/Items` index answers the same query in milliseconds
    // (see [MediaBrowserDialect.searchesPeopleThroughItems]).
    final viaItems = dialect.searchesPeopleThroughItems;
    final rows = await _fetchItemsArray(viaItems ? '/Items' : '/Persons', {
      'userId': connection.userId,
      'SearchTerm': query,
      if (viaItems) ...{'IncludeItemTypes': 'Person', 'Recursive': 'true'},
      'PersonTypes': 'Actor,Director',
      'Limit': '$_peopleSearchCandidateLimit',
      'EnableImageTypes': 'Primary',
      'ImageTypeLimit': '1',
      'EnableUserData': 'false',
      'EnableTotalRecordCount': 'false',
    }, abort: abort);
    final ranked = rankPeopleSearchResults([for (final row in rows) ?_personFromJson(row)], query, limit: limit);

    const concurrency = 3;
    final found = <MediaPerson>[];
    for (var start = 0; start < ranked.length; start += concurrency) {
      abort?.throwIfAborted();
      final batch = ranked.skip(start).take(concurrency).toList(growable: false);
      final hasMedia = await Future.wait([
        for (final person in batch) _personHasVisibleMedia(person.id, libraries: checkedLibraries, abort: abort),
      ]);
      for (var index = 0; index < batch.length; index++) {
        if (hasMedia[index]) found.add(batch[index]);
      }
    }
    return found;
  }

  MediaPerson? _personFromJson(Map<String, dynamic> json) {
    final id = json['Id'];
    final name = json['Name'];
    if (id is! String || id.isEmpty || name is! String || name.trim().isEmpty) return null;
    final imageTags = json['ImageTags'];
    final primaryTag = imageTags is Map<String, dynamic> ? imageTags['Primary'] : null;
    return MediaPerson(
      id: id,
      name: name,
      // No tagless fallback: a person without a primary image 404s there.
      thumbPath: primaryTag is String && primaryTag.isNotEmpty
          ? _absolutizeImagePath('/Items/${_segment(id)}/Images/Primary?tag=${Uri.encodeComponent(primaryTag)}')
          : null,
      backend: backend,
      serverId: serverId,
      serverName: serverName,
    );
  }

  /// Whether [personId] has a filmography title in any of [libraries], or
  /// anywhere this user can see when [libraries] is null. Libraries are asked
  /// in turn and the first hit ends the walk.
  Future<bool> _personHasVisibleMedia(
    String personId, {
    required List<MediaLibrary>? libraries,
    AbortController? abort,
  }) async {
    if (libraries == null) return _personHasMedia(personId, abort: abort);
    for (final library in libraries) {
      if (await _personHasMedia(personId, parentId: library.id, abort: abort)) return true;
    }
    return false;
  }

  Future<bool> _personHasMedia(String personId, {String? parentId, AbortController? abort}) async {
    final items = await _fetchItemsArray('/Items', {
      'userId': connection.userId,
      'PersonIds': personId,
      'IncludeItemTypes': _personMediaItemTypes,
      'Recursive': 'true',
      'ParentId': ?parentId,
      'Limit': '1',
      'CollapseBoxSetItems': 'false',
      'EnableTotalRecordCount': 'false',
      'EnableImages': 'false',
      'EnableUserData': 'false',
    }, abort: abort);
    return items.isNotEmpty;
  }

  /// Emby can look up indexed provider IDs directly. Jellyfin removed
  /// `anyProviderIdEquals` (silently ignored on 10.11.10), so it instead needs
  /// title searches verified against each candidate's inline `ProviderIds`.
  /// [plexGuid] is a Plex-only hint and has no MediaBrowser meaning.
  ///
  /// Every title runs concurrently and every id-verified candidate of every
  /// title is returned: one movie can sit in both a 4K library and an HD
  /// library as two separate items, and a copy filed under another
  /// language's title is only reachable through that title. Id
  /// verification is the only correctness gate, so a title that hit cannot
  /// make its siblings redundant. [year] narrows the entry's own title to a
  /// ±1 window — `SearchTerm` is a substring match and the first page of a
  /// short title can fill with other shows.
  ///
  /// Jellyfin cannot report season ordering to a non-admin: on 10.11.10,
  /// `/Library/VirtualFolders` returns 403 and Series items omit
  /// `DisplayOrder`. Resolve against an unknown provider rather than guessing
  /// from `ProviderIds`, so only seasons on which TVDB and TMDB agree are gated.
  @override
  Future<List<MediaItem>?> findByExternalIds(
    ExternalIds ids, {
    required MediaKind kind,
    List<String> titles = const [],
    int? year,
    String? plexGuid,
    ExternalSeasonRef? season,
  }) async {
    final itemType = switch (kind) {
      MediaKind.movie => 'Movie',
      MediaKind.show => 'Series',
      _ => null,
    };
    if (itemType == null || !ids.hasAny) return null;

    final seasonIndex = season?.agreedSeason;
    final shouldGateSeason = kind == MediaKind.show && seasonIndex != null && seasonIndex > 1;
    if (backend == MediaBackend.emby && (ids.imdb != null || ids.tmdb != null || ids.tvdb != null)) {
      final matches = await findByExternalIdsBatch([ids], kind: kind);
      if (matches == null) return null;
      return shouldGateSeason ? _keepMatchesWithSeason(matches, seasonIndex) : matches;
    }
    if (titles.isEmpty) return null;
    // Not `seasonIndex`: when the two providers disagree the season number is
    // unusable but the entry is still a sequel, and the ±1 window around a
    // sequel's own year excludes the parent show (its year is season one's).
    final skipYearWindow = season?.isSequel ?? false;

    // The window narrows the entry's own title only; broader forms are meant
    // to reach the parent show, whose year is not the entry's.
    final years = year != null && !skipYearWindow ? '${year - 1},$year,${year + 1}' : null;
    final pages = await Future.wait([
      for (var index = 0; index < titles.length; index++)
        _fetchItemsArray('/Items', {
          'userId': connection.userId,
          'SearchTerm': titles[index],
          'Recursive': 'true',
          'Limit': '50',
          'IncludeItemTypes': itemType,
          'Fields': 'ProviderIds,$_browseFields',
          'years': ?(index == 0 ? years : null),
          ...jellyfinImageQueryParameters,
        }, retry: _libraryLookupRetry),
    ]);
    final seen = <String>{};
    final matches = [
      for (final page in pages)
        for (final item in _mapItems(ExternalIds.jellyfinCandidatesMatching(page, ids)))
          if (seen.add(item.id)) item,
    ];
    if (matches.isEmpty) return const [];

    final kept = shouldGateSeason ? await _keepMatchesWithSeason(matches, seasonIndex) : matches;
    return Future.wait([for (final item in kept) _withLibraryFromAncestors(item)]);
  }

  @override
  Future<List<MediaItem>?> findByExternalIdsBatch(List<ExternalIds> ids, {required MediaKind kind}) async {
    // Emby retains this indexed endpoint. Modern Jellyfin removed the filter;
    // sending it there silently returns unrelated titles, so match locally
    // against a compact, scoped index on that backend instead.
    if (kind != MediaKind.movie && kind != MediaKind.show) return null;
    if (backend != MediaBackend.emby) return _matchDiscoveryIndex(ids, kind);
    final terms = <String>{
      for (final id in ids) ...[
        if (id.imdb != null) 'Imdb.${id.imdb}',
        if (id.tmdb != null) 'Tmdb.${id.tmdb}',
        if (id.tvdb != null) 'Tvdb.${id.tvdb}',
      ],
    };
    if (terms.isEmpty) return null;
    final rows = <Map<String, dynamic>>[];
    var start = 0;
    while (true) {
      final response = await _getItemsResponse('/Items', {
        'userId': connection.userId,
        'AnyProviderIdEquals': terms.join(','),
        'Recursive': 'true',
        'IncludeItemTypes': kind == MediaKind.movie ? 'Movie' : 'Series',
        'StartIndex': '$start',
        'Limit': '100',
        'EnableTotalRecordCount': 'true',
        'Fields': 'ProviderIds,$_baseHubRowFields',
        ...jellyfinImageQueryParameters,
      }, _libraryLookupRetry);
      throwIfHttpError(response);
      final page = _itemsArray(response.data);
      rows.addAll(page);
      start += page.length;
      final data = response.data;
      final total = data is Map ? data['TotalRecordCount'] : null;
      if (page.isEmpty || (total is int && start >= total) || (total == null && page.length < 100)) break;
      if (start >= 1000) throw StateError('Catalog batch exceeded bounded results');
    }
    final verified = _mapItems(
      rows.where((row) => ids.any((id) => ExternalIds.jellyfinCandidatesMatching([row], id).isNotEmpty)).toList(),
    );
    final result = <MediaItem>[];
    var next = 0;
    Future<void> worker() async {
      while (next < verified.length) {
        result.add(await _withLibraryFromAncestors(verified[next++]));
      }
    }

    await Future.wait(List.generate(verified.length.clamp(0, 3), (_) => worker()));
    return result;
  }

  List<MediaItem>? _discoveryIndex;
  Future<List<MediaItem>>? _discoveryIndexRequest;
  DateTime? _discoveryIndexAt;
  String? _discoveryIndexLibraries;

  Future<List<MediaItem>> _loadDiscoveryIndex() async {
    final libraries = (await _searchLibraryViews())
        .where(
          (library) =>
              library.kind == MediaKind.movie || library.kind == MediaKind.show || library.kind == MediaKind.unknown,
        )
        .toList();
    final signature = libraries.map((library) => '${library.id}:${library.updatedAt}').join(',');
    if (_discoveryIndex != null &&
        _discoveryIndexLibraries == signature &&
        DateTime.now().difference(_discoveryIndexAt!) < const Duration(minutes: 15))
      return _discoveryIndex!;
    if (_discoveryIndexRequest != null) return _discoveryIndexRequest!;
    final abort = AbortController();
    final timer = Timer(const Duration(seconds: 15), abort.abort);
    final results = List<List<MediaItem>>.filled(libraries.length, const []);
    var next = 0;
    var indexedRows = 0;
    Future<void> worker() async {
      while (next < libraries.length) {
        final index = next++;
        final library = libraries[index];
        final rows = <MediaItem>[];
        var start = 0;
        while (true) {
          abort.throwIfAborted();
          final response = await _http.get(
            '/Items',
            queryParameters: {
              'userId': connection.userId,
              'ParentId': library.id,
              'Recursive': 'true',
              'IncludeItemTypes': library.kind == MediaKind.movie
                  ? 'Movie'
                  : library.kind == MediaKind.show
                  ? 'Series'
                  : 'Movie,Series',
              'StartIndex': '$start',
              'Limit': '1000',
              'EnableTotalRecordCount': 'true',
              'Fields': 'ProviderIds,SortName,DateCreated',
              'EnableUserData': 'false',
              ...jellyfinImageQueryParameters,
            },
            abort: abort,
          );
          throwIfHttpError(response);
          final page = _itemsArray(response.data);
          indexedRows += page.length;
          if (indexedRows > 50000) {
            abort.abort();
            throw StateError('Discovery index exceeded session size budget');
          }
          rows.addAll(_mapItems(page).map((item) => item.copyWith(libraryId: library.id, libraryTitle: library.title)));
          start += page.length;
          final data = response.data;
          final total = data is Map ? data['TotalRecordCount'] : null;
          if (page.isEmpty || (total is int && start >= total) || (total == null && page.length < 1000)) break;
          if (start >= 30000) throw StateError('Discovery index exceeded bounded library size');
        }
        results[index] = rows;
      }
    }

    final loading = Future.wait(List.generate(libraries.length.clamp(0, 2), (_) => worker())).then((_) {
      abort.throwIfAborted();
      return [for (final rows in results) ...rows];
    });
    _discoveryIndexRequest = Future.any<List<MediaItem>>([
      loading,
      abort.trigger.then<List<MediaItem>>((_) => throw TimeoutException('Discovery index budget exceeded')),
    ]);
    try {
      final items = await _discoveryIndexRequest!;
      _discoveryIndex = items;
      _discoveryIndexAt = DateTime.now();
      _discoveryIndexLibraries = signature;
      return items;
    } finally {
      timer.cancel();
      abort.abort();
      _discoveryIndexRequest = null;
    }
  }

  Future<List<MediaItem>> _matchDiscoveryIndex(List<ExternalIds> ids, MediaKind kind) async {
    final index = await _loadDiscoveryIndex();
    final matches = <String, MediaItem>{
      for (final item in index)
        if (item.kind == kind &&
            ids.any(
              (id) => id.intersects(
                ExternalIds.fromJellyfinProviderIds(
                  Map<String, Object?>.from(item.raw?['ProviderIds'] as Map? ?? const {}),
                ),
              ),
            ))
          item.id: item,
    };
    if (matches.isEmpty) return const [];
    final hydrated = <MediaItem>[];
    final values = matches.values.toList();
    // Only actual matches pay for summaries and per-user state. Unrelated
    // library titles remain a compact, session-local identity/artwork index.
    for (var start = 0; start < values.length; start += 80) {
      final batch = values.skip(start).take(80).toList();
      final rows = await _fetchItemsArray('/Items', {
        'userId': connection.userId,
        'Ids': batch.map((item) => item.id).join(','),
        'IncludeItemTypes': kind == MediaKind.movie ? 'Movie' : 'Series',
        'Limit': '${batch.length}',
        'EnableTotalRecordCount': 'false',
        'Fields': 'ProviderIds,$_baseHubRowFields',
        ...jellyfinImageQueryParameters,
      });
      for (final item in _mapItems(rows)) {
        final original = matches[item.id];
        if (original != null)
          hydrated.add(item.copyWith(libraryId: original.libraryId, libraryTitle: original.libraryTitle));
      }
    }
    return hydrated;
  }

  /// Keep only the series that actually have [seasonIndex]. One
  /// `fetchChildren` per candidate, issued concurrently because the match list
  /// is deliberately never truncated (see
  /// [MediaServerClient.findByExternalIds]).
  Future<List<MediaItem>> _keepMatchesWithSeason(List<MediaItem> items, int seasonIndex) async {
    final kept = await Future.wait([
      for (final item in items)
        fetchChildren(
          item.id,
        ).then((children) => children.any((child) => child.kind == MediaKind.season && child.index == seasonIndex)),
    ]);
    return [
      for (var index = 0; index < items.length; index++)
        if (kept[index]) items[index],
    ];
  }

  /// Best-effort library stamp for items found outside a library context
  /// (the search-based reverse lookup): `/Items/{id}/Ancestors` names the
  /// owning CollectionFolder. One extra request per match (memoized with the
  /// match by the session-level matcher cache); failures return the item
  /// unstamped.
  Future<MediaItem> _withLibraryFromAncestors(MediaItem item) => _stampAncestorLibrary(item, _libraryAncestor(item.id));

  /// Stamps library identity onto an item that lacks it (the download
  /// pipeline's enqueue path). Same ancestors lookup as
  /// [_withLibraryFromAncestors]; failures return the item unstamped.
  @override
  Future<MediaItem> stampLibrary(MediaItem item) => _withLibraryFromAncestors(item);

  /// Applies a settled [_libraryAncestor] lookup, or returns [item] unchanged
  /// when the lookup found nothing.
  Future<MediaItem> _stampAncestorLibrary(MediaItem item, Future<({String? id, String? title})?>? ancestor) async {
    final library = await ancestor;
    if (library == null) return item;
    return item.copyWith(libraryId: library.id, libraryTitle: library.title);
  }

  /// The owning CollectionFolder of one item, from `/Items/{id}/Ancestors` —
  /// the only place either dialect names an item's library. Best-effort:
  /// failures and libraryless items (e.g. playlist-only rows) yield null.
  Future<({String? id, String? title})?> _libraryAncestor(String itemId, {Duration? timeout}) async {
    try {
      final response = await _http.get(
        '/Items/${_segment(itemId)}/Ancestors',
        queryParameters: {'userId': connection.userId},
        timeout: timeout,
      );
      throwIfHttpError(response);
      final data = response.data;
      if (data is List) {
        for (final ancestor in data.whereType<Map<String, dynamic>>()) {
          if (ancestor['Type'] == 'CollectionFolder') {
            return (id: ancestor['Id'] as String?, title: ancestor['Name'] as String?);
          }
        }
      }
    } catch (e) {
      appLogger.d('Jellyfin ancestors lookup failed for $itemId', error: e);
    }
    return null;
  }

  @override
  Future<LibraryPage<MediaItem>> fetchPersonMediaPage(
    String personId, {
    int? start,
    int? size,
    AbortController? abort,
  }) async {
    final offset = start ?? 0;
    final pageSize = size ?? _pagedListPageSize;
    final response = await _http.get(
      '/Items',
      queryParameters: {
        'userId': connection.userId,
        'PersonIds': personId,
        'IncludeItemTypes': _personMediaItemTypes,
        'Recursive': 'true',
        'StartIndex': offset.toString(),
        'Limit': pageSize.toString(),
        'Fields': _browseFields,
        'SortBy': 'PremiereDate,ProductionYear,SortName',
        'SortOrder': 'Descending,Descending,Ascending',
        'CollapseBoxSetItems': 'false',
        ...jellyfinImageQueryParameters,
      },
      abort: abort,
    );
    throwIfHttpError(response);
    return _pagedItems(response.data, offset: offset, requestedSize: pageSize, map: _mapItems);
  }

  /// Not cached: [fetchItem] is the single writer of this endpoint's cache
  /// row, and a person carries none of its detail fields.
  @override
  Future<MediaPersonDetails> fetchPersonDetails(String personId, {AbortController? abort}) async {
    if (isOfflineMode) return MediaPersonDetails.empty;
    final response = await _http.get(
      '/Users/${_segment(connection.userId)}/Items/${_segment(personId)}',
      queryParameters: {'Fields': 'Overview,ProductionLocations'},
      abort: abort,
    );
    throwIfHttpError(response);
    final data = response.data;
    return data is Map<String, dynamic> ? JellyfinMappers.personDetails(data) : MediaPersonDetails.empty;
  }

  @override
  Future<List<MediaItem>> fetchContinueWatching({int? count = 20, Set<String> excludedLibraryIds = const {}}) async {
    final fetchCount = KidsProfileService.instance.continueWatchingFetchCount(count);
    if (excludedLibraryIds.isEmpty) {
      final rows = await _continueWatchingRows(count: fetchCount);
      return _mergeContinueWatchingAndNextUp(
        resume: rows.resume.allowedForProfile(continueWatching: true),
        nextUp: rows.nextUp.allowedForProfile(continueWatching: true),
        limit: count,
      );
    }

    // Resume and Next Up rows name no library, so the caller cannot drop a
    // hidden library's rows. As in [searchItems], asking each visible
    // library on its own is the only way to leave one out, and it stamps every
    // row with the library it came from. Music is skipped: both queries are
    // video-only there.
    var libraries = _loadedLibraryViews;
    if (libraries == null) {
      libraries = await fetchLibraries();
      _loadedLibraryViews ??= libraries;
    }
    final visible = [
      for (final library in libraries)
        if (!excludedLibraryIds.contains(library.id) && library.kind != MediaKind.artist) library,
    ];
    const concurrency = 3;
    final resume = <MediaItem>[];
    final nextUp = <MediaItem>[];
    for (var start = 0; start < visible.length; start += concurrency) {
      final batch = await Future.wait([
        for (final library in visible.skip(start).take(concurrency))
          _continueWatchingRows(count: fetchCount, library: library),
      ]);
      for (final rows in batch) {
        resume.addAll(rows.resume);
        nextUp.addAll(rows.nextUp);
      }
    }
    return _mergeContinueWatchingAndNextUp(
      resume: resume,
      nextUp: nextUp,
      limit: count,
    ).allowedForProfile(continueWatching: true);
  }

  /// Fetch selected libraries individually so every resume row has a trusted
  /// library identity, including when the selection contains every library.
  Future<List<MediaItem>> fetchContinueWatchingForLibraries(
    Set<String> libraryIds, {
    int? count = 20,
    void Function(String libraryId, List<MediaItem> items, bool complete)? onLibrary,
    void Function(String libraryId, Object error)? onFailure,
  }) => fetchContinueWatchingByLibrary(
    includedLibraryIds: libraryIds,
    count: count,
    onLibrary: onLibrary,
    onFailure: onFailure,
  );

  /// A failed library is not evidence that its previous rows disappeared.
  /// Other libraries still publish and the caller is told the pass is partial.
  Future<List<MediaItem>> fetchContinueWatchingByLibrary({
    Set<String>? includedLibraryIds,
    Set<String> excludedLibraryIds = const {},
    int? count = 20,
    bool splitRows = false,
    void Function(String libraryId, List<MediaItem> items, bool complete)? onLibrary,
    void Function(String libraryId, Object error)? onFailure,
  }) async {
    if (includedLibraryIds != null && includedLibraryIds.isEmpty) return const [];
    // Section rows do not reliably carry a library ID. Keep the scoped path
    // when we must enforce library selection, exclusions, or Kids rules.
    if (!dialect.resumeReturnsOnlyStartedItems &&
        includedLibraryIds == null &&
        excludedLibraryIds.isEmpty &&
        !KidsProfileService.instance.isActiveKids &&
        !_embyHomeSectionUnsupported) {
      final native = await _fetchEmbyHomeResumeSection(count: count, splitRows: splitRows);
      if (native != null) return native;
    }
    var libraries = _loadedLibraryViews;
    if (libraries == null) {
      libraries = await fetchLibraries();
      _loadedLibraryViews ??= libraries;
    }
    final visible = [
      for (final library in libraries)
        if ((includedLibraryIds == null || includedLibraryIds.contains(library.id)) &&
            !excludedLibraryIds.contains(library.id) &&
            library.kind != MediaKind.artist)
          library,
    ];
    final resume = <MediaItem>[];
    final nextUp = <MediaItem>[];
    final fetchCount = KidsProfileService.instance.continueWatchingFetchCount(count);
    Object? firstError;
    StackTrace? firstStack;
    var succeeded = 0;
    var next = 0;
    Future<void> worker() async {
      while (next < visible.length) {
        final library = visible[next++];
        try {
          final rows = await _continueWatchingRows(
            count: fetchCount,
            library: library,
            splitRows: splitRows,
            onResume: (items) {
              if (items.isNotEmpty) onLibrary?.call(library.id, items, false);
            },
          );
          resume.addAll(rows.resume);
          nextUp.addAll(rows.nextUp);
          succeeded++;
          onLibrary?.call(
            library.id,
            _mergeContinueWatchingAndNextUp(
              resume: rows.resume,
              nextUp: rows.nextUp,
              limit: count,
              splitRows: splitRows,
            ),
            true,
          );
        } catch (error, stack) {
          if (error is MediaServerHttpException && error.isCancellation) rethrow;
          firstError ??= error;
          firstStack ??= stack;
          onFailure?.call(library.id, error);
          appLogger.w('Continue Watching library failed: ${library.globalKey}', error: error, stackTrace: stack);
        }
      }
    }

    const maxWorkers = 3;
    await Future.wait(List.generate(visible.length.clamp(0, maxWorkers), (_) => worker()));
    if (succeeded == 0 && firstError != null) Error.throwWithStackTrace(firstError!, firstStack!);
    return _mergeContinueWatchingAndNextUp(
      resume: resume,
      nextUp: nextUp,
      limit: count,
      splitRows: splitRows,
    ).allowedForProfile(continueWatching: true);
  }

  /// Fetch Emby Web's server-wide membership and order. Do not enrich dates
  /// or choose one episode per show here: both can change the native shelf.
  Future<List<MediaItem>?> _fetchEmbyHomeResumeSection({required int? count, required bool splitRows}) async {
    if (count != null && count <= 0) return const [];
    final pageSize = (count ?? 100).clamp(12, 100);
    final rows = <MediaItem>[];
    final seen = <String>{};
    var start = 0;
    var resume = 0;
    var nextUp = 0;
    while (true) {
      final response = await _getItemsResponseRaw(paths.embyHomeResumeItems, {
        'Limit': pageSize.toString(),
        if (start > 0) 'StartIndex': start.toString(),
        'Fields': _hubRowFields,
        ...jellyfinImageQueryParameters,
      }, _continueWatchingRetry);
      if (start == 0 && (response.statusCode == 404 || response.statusCode == 405 || response.statusCode == 501)) {
        _embyHomeSectionUnsupported = true;
        return null;
      }
      throwIfHttpError(response);
      final data = response.data;
      if (data is! Map || data['Items'] is! List) {
        throw StateError('Invalid Emby Home resume section response');
      }
      final page = _itemsArray(data);
      if (page.isEmpty) break;
      var advanced = false;
      for (final raw in page) {
        final id = raw['Id']?.toString();
        if (id == null || !seen.add(id)) continue;
        advanced = true;
        final item = _mapItem(raw);
        if (item == null) continue;
        final role = item.kind == MediaKind.episode && (item.viewOffsetMs ?? 0) == 0
            ? HomeProgressRole.nextUp
            : HomeProgressRole.resume;
        final tagged = withHomeProgressRole(item, role);
        if (!showHomeProgress(tagged)) continue;
        rows.add(tagged);
        if (role == HomeProgressRole.nextUp) {
          nextUp++;
        } else {
          resume++;
        }
      }
      // An older server may ignore StartIndex. Don't publish an incomplete
      // shelf as authoritative or erase rows from the previous successful load.
      if (!advanced) throw StateError('Emby Home resume section did not advance pagination');
      start += page.length;
      final total = data['TotalRecordCount'];
      if (total is num && total > 0 ? start >= total : page.length < pageSize) break;
      if (count != null && (splitRows ? resume >= count && nextUp >= count : rows.length >= count)) break;
    }
    return limitHomeProgressRows(rankHomeProgress(rows, embyHomeResumeStream), count, split: splitRows);
  }

  /// The two Continue Watching halves, server-wide or scoped to [library]
  /// (whose rows are then stamped with it).
  Future<({List<MediaItem> resume, List<MediaItem> nextUp})> _continueWatchingRows({
    int? count,
    MediaLibrary? library,
    bool splitRows = false,
    void Function(List<MediaItem>)? onResume,
  }) async {
    final parentId = library?.id;
    List<MediaItem> stamped(List<MediaItem> items, HomeProgressRole role) => [
      for (final item in _rememberHomePlayDates(items))
        withHomeProgressRole(
          library == null ? item : item.copyWith(libraryId: library.id, libraryTitle: library.title),
          role,
        ),
    ];

    if (!dialect.resumeReturnsOnlyStartedItems) {
      // Emby: both shelf halves ride the one hide-aware window request — see
      // [_fetchEmbyProgressWindow].
      final split = _splitEmbyResumeRows(
        await _fetchEmbyProgressWindow(
          parentId: parentId,
          count: count,
          includeNextUp: library?.kind != MediaKind.movie,
          splitRows: splitRows,
          previewFirstPage: library != null,
          retry: _continueWatchingRetry,
        ),
      );
      final resume = stamped(
        rankHomeProgress(_mapItems(split.resume), 'resume'),
        HomeProgressRole.resume,
      ).allowedForProfile(continueWatching: true);
      onResume?.call(resume);
      return (
        resume: resume,
        nextUp: stamped(
          rankHomeProgress(_mapItems(await _stampEmbyNextUpRows(split.nextUp, parentId: parentId)), 'nextUp'),
          HomeProgressRole.nextUp,
        ).allowedForProfile(continueWatching: true),
      );
    }

    final results = await Future.wait([
      _fetchProgressRows(
        paths.resumeItems,
        _resumeItemsQuery(limit: count, parentId: parentId),
        count: count,
      ).then((items) {
        final resume = stamped(
          rankHomeProgress(_mapItems(items), 'resume'),
          HomeProgressRole.resume,
        ).allowedForProfile(continueWatching: true);
        if (resume.isNotEmpty) onResume?.call(resume);
        return resume;
      }),
      _fetchProgressRows(
        '/Shows/NextUp',
        _nextUpQuery(limit: count, parentId: parentId),
        count: count,
        bestEffort: onResume == null,
      ).then(
        (items) async => stamped(
          rankHomeProgress(await _attachSeriesLastPlayed(_mapItems(items)), 'nextUp'),
          HomeProgressRole.nextUp,
        ).allowedForProfile(continueWatching: true),
      ),
    ]);

    return (
      resume: results.first,
      // `/Shows/NextUp` rows carry no series play date, so stamp them with one
      // before the recency merge.
      nextUp: results[1],
    );
  }

  /// Fill a shelf with distinct, permitted series rather than counting raw
  /// episodes. Explicit pages also prevent `count: null` from falling back to
  /// the server's small default response size on the View All route.
  Future<List<Map<String, dynamic>>> _fetchProgressRows(
    String path,
    Map<String, String> query, {
    required int? count,
    bool bestEffort = false,
  }) async {
    final pageSize = (count ?? 200).clamp(1, 200);
    final result = <Map<String, dynamic>>[];
    final seen = <String>{};
    var start = 0;
    while (true) {
      final parameters = {...query, 'Limit': pageSize.toString(), if (start > 0) 'StartIndex': start.toString()};
      final page = bestEffort
          ? await _safeFetchItemsArray(path, parameters, retry: _continueWatchingRetry)
          : await _fetchItemsArray(path, parameters, retry: _continueWatchingRetry);
      if (page.isEmpty) break;
      var added = 0;
      for (final row in page) {
        final id = row['Id']?.toString();
        if (id != null && seen.add(id)) {
          result.add(row);
          added++;
        }
      }
      if (added == 0) throw StateError('Progress endpoint did not advance pagination');
      final visible = _mapItems(result).allowedForProfile(continueWatching: true).where(showHomeProgress);
      final distinct = visible.map((item) => item.seriesGlobalKey ?? item.globalKey).toSet().length;
      if ((count != null && distinct >= count) || page.length < pageSize) break;
      start += page.length;
    }
    return result;
  }

  @override
  Future<List<MediaHub>> fetchGlobalHubs({
    int limit = defaultHubPreviewLimit,
    bool includePlaybackHubs = true,
    HubFetchDiagnostics? diagnostics,
  }) async {
    // Jellyfin doesn't expose a single "hubs" endpoint, so we synthesise the
    // home rows from Latest plus optional playback rows. The richer Plex Discover surface
    // is intentionally left untranslated — see ServerCapabilities.richHubs.
    return _playbackHubSet(
      idPrefix: 'home',
      limit: limit,
      includePlaybackHubs: includePlaybackHubs,
      includeNextUp: true,
      retry: _homeHubRetry,
      latestItemTypes: 'Movie,Series,Episode',
      continueTitle: t.discover.continueWatching,
      nextUpTitle: t.discover.nextUp,
      recentTitle: t.discover.recentlyAdded,
      diagnostics: diagnostics,
    );
  }

  @override
  Future<List<MediaHub>> fetchLibraryHubs(
    String libraryId, {
    required String libraryName,
    int limit = defaultHubPreviewLimit,
    bool includePlaybackHubs = true,
    MediaKind? libraryKind,
    HubFetchDiagnostics? diagnostics,
  }) async {
    // Music libraries get their own hub set. Home passes
    // includePlaybackHubs=false because it already renders the app-level
    // playback shelf; in that mode only fetch Latest Albums. Recently Played
    // and Most Played remain available on the library's Recommended tab.
    // Branched before the Latest request below fires (futures are eager):
    // music needs the slim [_musicAlbumRowFields], not [_browseFields].
    if (libraryKind == MediaKind.artist) {
      return _fetchMusicLibraryHubs(
        libraryId,
        libraryName: libraryName,
        limit: limit,
        includePlaybackHubs: includePlaybackHubs,
        diagnostics: diagnostics,
      );
    }

    // Mirror the Jellyfin web client's per-library "Suggestions" tab:
    // Continue Watching + Next Up (TV libraries) + Recently Added.
    //
    // Issued in parallel so the recommended tab loads in one round-trip.
    // When the caller knows the library kind, skip NextUp for movie libraries;
    // Jellyfin can otherwise spend time scanning TV state only to return [].
    return _playbackHubSet(
      library: (id: libraryId, name: libraryName),
      idPrefix: 'library.$libraryId',
      limit: limit,
      includePlaybackHubs: includePlaybackHubs,
      includeNextUp: libraryKind == null || libraryKind == MediaKind.show,
      retry: _libraryHubRetry,
      continueTitle: t.discover.continueWatchingIn(library: libraryName),
      nextUpTitle: t.discover.nextUpIn(library: libraryName),
      recentTitle: t.discover.recentlyAddedIn(library: libraryName),
      diagnostics: diagnostics,
    );
  }

  String _homeRowKey(String id, int limit) => 'home/latest/${_segment(connection.userId)}/${_segment(id)}/$limit';

  Future<MediaHub?> cachedHomeRow(String id, String name, int limit) async {
    try {
      final data = await cache.getIfFresh(
        ServerId(cacheServerId), _homeRowKey(id, limit), maxAge: const Duration(hours: 6),
      );
      if (data == null) return null;
      final items = _itemsArray(data);
      if (items.isEmpty) return null;
      return JellyfinMappers.syntheticHub(
        mapItem: _libraryRowMapper(id, name),
        identifier: 'library.$id.recent',
        title: t.discover.recentlyAddedIn(library: name),
        type: 'mixed',
        items: items,
        previewLimit: limit,
        serverId: serverId,
        serverName: serverName,
      );
    } catch (e) {
      appLogger.d('Home preview unavailable: $e');
      return null;
    }
  }

  /// Latest + Continue Watching + Next Up row set shared by the home and
  /// per-library surfaces. Both scopes issue the same three requests in the
  /// same order and synthesise the same three rows; they differ only in
  /// [library], the row identifier prefix, the titles, and the transport
  /// policy. The Latest request fires before the [includePlaybackHubs]
  /// short-circuit so callers that only want Recently Added still get it in
  /// one round-trip.
  Future<List<MediaHub>> _playbackHubSet({
    required String idPrefix,
    required int limit,
    required bool includePlaybackHubs,
    required bool includeNextUp,
    required _HubRetryPolicy retry,
    required String continueTitle,
    required String nextUpTitle,
    required String recentTitle,
    ({String id, String name})? library,
    String? latestItemTypes,
    HubFetchDiagnostics? diagnostics,
  }) async {
    final parentId = library?.id;
    final mapItem = library == null ? _mapItem : _libraryRowMapper(library.id, library.name);
    final latestFuture = _safeFetchItemsArray(
      _latestItemsPath,
      {
        'Limit': limit.toString(),
        'ParentId': ?parentId,
        'Fields': _hubRowFields,
        'IncludeItemTypes': ?latestItemTypes,
        ...jellyfinImageQueryParameters,
      },
      retry: retry,
      diagnostics: diagnostics,
    );

    MediaHub hub(String suffix, String title, String type, List<Map<String, dynamic>> items) =>
        JellyfinMappers.syntheticHub(
          mapItem: mapItem,
          identifier: '$idPrefix.$suffix',
          title: title,
          type: type,
          items: items,
          previewLimit: limit,
          serverId: serverId,
          serverName: serverName,
        );

    if (!includePlaybackHubs) {
      final latest = await latestFuture;
      if (PlatformDetector.isDesktopOS() && parentId != null && diagnostics != null &&
          !diagnostics.failed && !diagnostics.cancelled) {
        try {
          await cache.put(ServerId(cacheServerId), _homeRowKey(parentId, limit), {'Items': latest});
        } catch (e) {
          appLogger.d('Could not save Home preview: $e');
        }
      }
      return [hub('recent', recentTitle, 'mixed', latest)].where((h) => h.items.isNotEmpty).toList();
    }

    final Future<List<Map<String, dynamic>>> resumeRowsFuture;
    final Future<List<Map<String, dynamic>>> nextUpRowsFuture;
    if (dialect.resumeReturnsOnlyStartedItems) {
      resumeRowsFuture = _safeFetchItemsArray(
        paths.resumeItems,
        _resumeItemsQuery(limit: limit, parentId: parentId),
        retry: retry,
        diagnostics: diagnostics,
      );
      nextUpRowsFuture = includeNextUp
          ? _safeFetchItemsArray(
              '/Shows/NextUp',
              _nextUpQuery(limit: limit, parentId: parentId),
              retry: retry,
              diagnostics: diagnostics,
            )
          : Future.value(const <Map<String, dynamic>>[]);
    } else {
      // Emby: one hide-aware window request feeds both playback shelves — see
      // [_fetchEmbyProgressWindow].
      final splitFuture = _fetchEmbyProgressWindow(
        parentId: parentId,
        count: limit,
        includeNextUp: includeNextUp,
        retry: retry,
      ).then(_splitEmbyResumeRows);
      resumeRowsFuture = splitFuture.then((split) => split.resume);
      nextUpRowsFuture = includeNextUp
          ? splitFuture.then((split) => _stampEmbyNextUpRows(split.nextUp, parentId: parentId))
          : Future.value(const <Map<String, dynamic>>[]);
    }

    final results = await Future.wait([latestFuture, resumeRowsFuture, nextUpRowsFuture]);

    return KidsProfileService.instance
        .filterHubs([
          // The Emby halves are carved out of the shared window rather than capped by
          // the request, so slice both to the requested preview size the way the
          // server-side queries already do for Jellyfin.
          hub('continue', continueTitle, 'mixed', results[1].take(limit).toList(growable: false)),
          hub('nextup', nextUpTitle, 'episode', results[2].take(limit).toList(growable: false)),
          hub('recent', recentTitle, 'mixed', results.first),
        ])
        .where((hub) => hub.items.isNotEmpty)
        .toList();
  }

  /// Maps rows fetched with `ParentId` = [libraryId] and stamps that library
  /// on them. A MediaBrowser item DTO never names its library (see
  /// [JellyfinMappers.mediaItem]), so without the stamp home cannot order
  /// these rows by the user's library order or tell which library they hide.
  MediaItem? Function(Map<String, dynamic>) _libraryRowMapper(String libraryId, String libraryName) => (json) {
    if (KidsProfileService.instance.isActiveKids) {
      final raw = _mapUnfilteredItem(json);
      if (raw != null) KidsProfileService.instance.withContext(raw, libraryId: libraryId);
    }
    return _mapItem(json)?.copyWith(libraryId: libraryId, libraryTitle: libraryName);
  };

  /// Music-library hub set, mirroring the Jellyfin web client's music
  /// "Suggestions" tab. `/Users/{userId}/Items/Latest` natively groups a
  /// music library's new items into albums; the row carries the
  /// `latestalbums` identifier so [fetchMoreHubItemsPage] expands it with
  /// the same slim album fields. The played rows filter `IsPlayed` so
  /// unplayed tracks (PlayCount 0) never pad them.
  Future<List<MediaHub>> _fetchMusicLibraryHubs(
    String libraryId, {
    required String libraryName,
    required int limit,
    required bool includePlaybackHubs,
    HubFetchDiagnostics? diagnostics,
  }) async {
    final mapItem = _libraryRowMapper(libraryId, libraryName);
    final latestFuture = _safeFetchItemsArray(
      _latestItemsPath,
      _latestAlbumsQuery(limit: limit, parentId: libraryId),
      retry: _libraryHubRetry,
      diagnostics: diagnostics,
    );

    MediaHub latestAlbumsHub(List<Map<String, dynamic>> items) => JellyfinMappers.syntheticHub(
      mapItem: mapItem,
      identifier: 'library.$libraryId.latestalbums',
      title: t.discover.latestAlbumsIn(library: libraryName),
      type: 'album',
      items: items,
      previewLimit: limit,
      serverId: serverId,
      serverName: serverName,
    );

    if (!includePlaybackHubs) {
      return [latestAlbumsHub(await latestFuture)].where((hub) => hub.items.isNotEmpty).toList();
    }
    final results = await Future.wait([
      latestFuture,
      _safeFetchItemsArray(
        '/Items',
        _playedTracksQuery(sortBy: 'DatePlayed', limit: limit, parentId: libraryId),
        retry: _libraryHubRetry,
        diagnostics: diagnostics,
      ),
      _safeFetchItemsArray(
        '/Items',
        _playedTracksQuery(sortBy: 'PlayCount', limit: limit, parentId: libraryId),
        retry: _libraryHubRetry,
        diagnostics: diagnostics,
      ),
    ]);

    return [
      latestAlbumsHub(results.first),
      JellyfinMappers.syntheticHub(
        mapItem: mapItem,
        identifier: 'library.$libraryId.recentlyplayed',
        title: t.discover.recentlyPlayedIn(library: libraryName),
        type: 'track',
        items: results[1],
        previewLimit: limit,
        serverId: serverId,
        serverName: serverName,
      ),
      JellyfinMappers.syntheticHub(
        mapItem: mapItem,
        identifier: 'library.$libraryId.mostplayed',
        title: t.discover.mostPlayedIn(library: libraryName),
        type: 'track',
        items: results[2],
        previewLimit: limit,
        serverId: serverId,
        serverName: serverName,
      ),
    ].where((h) => h.items.isNotEmpty).toList();
  }

  /// Expand a synthetic hub so the detail screen can render beyond its
  /// preview. Recently Added uses the pageable Items endpoint with the same
  /// date-created ordering and media types as Jellyfin's Latest query.
  /// Latest Albums retains the grouped, single-page Latest endpoint.
  /// Continue Watching, Next Up, Recently Played, and Most Played use their
  /// native pageable endpoints. Unknown ids return an empty list.
  @override
  Future<List<MediaItem>> fetchMoreHubItems(String hubId, {int? limit}) async {
    try {
      final page = await fetchMoreHubItemsPage(hubId, start: 0, size: limit ?? 50);
      return page.items;
    } catch (e, st) {
      // A cancelled request says nothing about the hub's contents — let it
      // propagate so the caller classifies the fetch as disrupted, not empty.
      if (e is MediaServerHttpException && e.isCancellation) rethrow;
      appLogger.w('JellyfinClient: failed to fetch hub items for $hubId (treating as empty)', error: e, stackTrace: st);
      return const [];
    }
  }

  @override
  Future<LibraryPage<MediaItem>> fetchMoreHubItemsPage(
    String hubId, {
    int? start,
    int? size,
    AbortController? abort,
  }) async {
    final page = await _fetchMoreHubItemsPage(hubId, start: start, size: size, abort: abort);
    return LibraryPage<MediaItem>(
      items: page.items.allowedForProfile(
        continueWatching: MediaHub(id: hubId, title: '', type: '', items: const []).usesContinueWatchingAction,
      ),
      totalCount: page.totalCount,
      offset: page.offset,
    );
  }

  Future<LibraryPage<MediaItem>> _fetchMoreHubItemsPage(
    String hubId, {
    int? start,
    int? size,
    AbortController? abort,
  }) async {
    final offset = start ?? 0;
    final pageSize = size ?? 50;
    final effectiveLimit = pageSize.toString();
    String? parentId;
    if (hubId.startsWith('library.')) {
      final rest = hubId.substring('library.'.length);
      final dot = rest.lastIndexOf('.');
      if (dot > 0) parentId = rest.substring(0, dot);
    }
    final tail = hubId.split('.').last;
    switch (tail) {
      case 'recent':
        return _safeFetchMediaPage(
          '/Items',
          {
            'userId': connection.userId,
            'ParentId': ?parentId,
            'Recursive': 'true',
            'StartIndex': offset.toString(),
            'Limit': effectiveLimit,
            'EnableTotalRecordCount': 'true',
            'IncludeItemTypes': 'Movie,Series,Episode,Video,MusicVideo,Photo',
            'SortBy': 'DateCreated,SortName,ProductionYear',
            'SortOrder': 'Descending,Descending,Descending',
            'Fields': _hubRowFields,
            ..._excludeVirtualItemsQuery,
            ...jellyfinImageQueryParameters,
          },
          offset: offset,
          requestedSize: pageSize,
          abort: abort,
        );
      case 'latestalbums':
        // Latest groups music into albums but does not expose StartIndex.
        if (offset > 0) return LibraryPage<MediaItem>(items: const [], totalCount: offset, offset: offset);
        return _safeFetchMediaPage(
          _latestItemsPath,
          _latestAlbumsQuery(limit: pageSize, parentId: parentId),
          offset: offset,
          requestedSize: pageSize,
          singlePage: true,
          abort: abort,
        );
      case 'continue':
        if (!dialect.resumeReturnsOnlyStartedItems) {
          // Fetch enough hide-aware pages to reach this half's requested offset.
          final resume = _splitEmbyResumeRows(
            await _fetchEmbyProgressWindow(
              parentId: parentId,
              count: offset + pageSize + 1,
              includeNextUp: false,
              abort: abort,
            ),
          ).resume;
          final window = resume.skip(offset).take(pageSize).toList(growable: false);
          return LibraryPage<MediaItem>(items: _mapItems(window), totalCount: resume.length, offset: offset);
        }
        return _safeFetchMediaPage(
          paths.resumeItems,
          _resumeItemsQuery(
            limit: pageSize,
            parentId: parentId,
            start: offset,
            totalCount: true,
            videoOnly: parentId == null,
          ),
          offset: offset,
          requestedSize: pageSize,
          abort: abort,
        );
      case 'nextup':
        if (dialect.supportsGlobalNextUp) {
          return _safeFetchMediaPage(
            '/Shows/NextUp',
            _nextUpQuery(limit: pageSize, parentId: parentId, start: offset, totalCount: true),
            offset: offset,
            requestedSize: pageSize,
            abort: abort,
          );
        }
        // Emby: only its hide-aware route can establish shelf membership.
        final split = _splitEmbyResumeRows(
          await _fetchEmbyProgressWindow(
            parentId: parentId,
            count: offset + pageSize + 1,
            includeResume: false,
            abort: abort,
          ),
        );
        final rows = await _stampEmbyNextUpRows(split.nextUp, parentId: parentId, abort: abort);
        final window = rows.skip(offset).take(pageSize).toList(growable: false);
        return LibraryPage<MediaItem>(items: _mapItems(window), totalCount: rows.length, offset: offset);
      case 'recentlyplayed':
      case 'mostplayed':
        return _safeFetchMediaPage(
          '/Items',
          _playedTracksQuery(
            sortBy: tail == 'mostplayed' ? 'PlayCount' : 'DatePlayed',
            limit: pageSize,
            parentId: parentId,
            start: offset,
            totalCount: true,
          ),
          offset: offset,
          requestedSize: pageSize,
          abort: abort,
        );
      default:
        return LibraryPage<MediaItem>(items: const [], totalCount: 0, offset: offset);
    }
  }

  Future<LibraryPage<MediaItem>> _safeFetchMediaPage(
    String path,
    Map<String, dynamic> queryParameters, {
    required int offset,
    required int requestedSize,
    bool singlePage = false,
    AbortController? abort,
  }) async {
    try {
      final response = await _http.get(path, queryParameters: queryParameters, abort: abort);
      throwIfHttpError(response);
      await _prepareKidsRows(_itemsArray(response.data), parentId: queryParameters['ParentId']?.toString());
      return _pagedItems(
        response.data,
        offset: offset,
        requestedSize: requestedSize,
        singlePage: singlePage,
        map: _mapItems,
      );
    } catch (e, st) {
      appLogger.w('JellyfinClient: $path failed', error: e, stackTrace: st);
      rethrow;
    }
  }

  @override
  Future<List<MediaHub>> fetchRelatedHubs(String id, {int count = 10}) async {
    final response = await _http.get(
      '/Items/${_segment(id)}/Similar',
      queryParameters: {
        'userId': connection.userId,
        'Limit': count.toString(),
        'Fields': _browseFields,
        ...jellyfinImageQueryParameters,
      },
    );
    throwIfHttpError(response);
    return [
      JellyfinMappers.syntheticHub(
        mapItem: _mapItem,
        identifier: 'item.$id.similar',
        title: t.discover.moreLikeThis,
        type: 'mixed',
        items: _itemsArray(response.data),
        serverId: serverId,
        serverName: serverName,
      ),
    ].where((h) => h.items.isNotEmpty).toList();
  }

  /// Both dialects expose local trailers separately from special features.
  /// Combine them into Luroka's existing extras row, but keep remote/YouTube
  /// trailers out of scope because they are external URLs, not playable items.
  @override
  Future<List<MediaItem>> fetchExtras(String id) async {
    if (isOfflineMode) return const [];

    final results = await Future.wait([
      _safeFetchItemsArray(paths.localTrailers(id), {'userId': connection.userId, ...jellyfinImageQueryParameters}),
      _safeFetchItemsArray(paths.specialFeatures(id), {'userId': connection.userId, ...jellyfinImageQueryParameters}),
    ]);

    return _playableExtrasFromRaw(results.expand((items) => items));
  }

  List<MediaItem> _playableExtrasFromRaw(Iterable<Map<String, dynamic>> rawExtras) {
    final extras = <MediaItem>[];
    final seenIds = <String>{};

    for (final raw in rawExtras) {
      final item = _mapItem(raw);
      if (item == null || !item.kind.isVideo || !seenIds.add(item.id)) continue;
      extras.add(item);
    }

    return extras;
  }

  /// Jellyfin's `/Shows/NextUp` returns the *next* (unwatched) episode for each
  /// series, so those rows have no `LastPlayedDate` of their own and a Series DTO
  /// doesn't expose an aggregated one. To let the Continue Watching shelf
  /// interleave Next Up with resume items by recency, stamp each Next Up episode
  /// with its series' last-watched date, read from the most recently played
  /// episode of that series.
  ///
  /// One `ParentId`-scoped lookup per pending series, not a single server-wide
  /// DatePlayed scan. Jellyfin 12.0-rc3 builds that sort key by OR-ing an item's
  /// own progress with its alternate versions' (`ItemId == e.Id ||
  /// Item.PrimaryVersionId == e.Id`, a known Jellyfin issue), which no index can
  /// serve, so the user's entire UserData table is scanned per sorted row: an
  /// unscoped episode sort measured 5.8s on a 6k-episode rc3 library against
  /// 25ms on 10.10.7, pegging a core for its whole duration. That blew this
  /// call's request budget and starved every other client of the server.
  /// `ParentId` bounds the sort input to one series' episodes — 21 series resolve
  /// in ~0.6s against the same rc3 server. Upstream fixed the order mapper after
  /// rc3 (a known Jellyfin issue); scoping keeps the cost flat on servers that
  /// still carry the regression.
  ///
  /// At most [_seriesLastPlayedLookupLimit] series are enriched. `/Shows/NextUp`
  /// already returns series in last-played-descending order, so the cap keeps the
  /// rows whose dates decide the top of the shelf while bounding total work for
  /// an uncapped `count: null` shelf, which can carry far more series than the
  /// home preview. Rows past the cap reuse a known series date or retain their
  /// backend rank; library-added dates never stand in for viewing activity.
  ///
  /// The batches are sequential and [MediaServerHttpClient] applies a per-call
  /// `timeout` to the connect and receive phases *separately*, so a per-request
  /// budget alone would still let a stalled endpoint hold this best-effort
  /// enrichment for batches × 2 × [_seriesLastPlayedRequestTimeout]. The whole
  /// pass therefore shares one [_seriesLastPlayedBudget] deadline that aborts
  /// in-flight lookups rather than merely gating the next batch: whatever phase a
  /// lookup is stuck in — silent connect, delayed headers, stalled body — the
  /// pass is done within the budget.
  Future<List<MediaItem>> _attachSeriesLastPlayed(List<MediaItem> nextUp) async {
    // Set literal over `nextUp` order: insertion-ordered, so `take` below keeps
    // the most recently played series.
    final pendingSeriesIds = <String>{
      for (final item in nextUp)
        if (item.kind == MediaKind.episode && item.lastViewedAt == null && item.grandparentId != null)
          item.grandparentId!,
    };
    if (pendingSeriesIds.isEmpty) return nextUp;

    final seriesIds = pendingSeriesIds.take(_seriesLastPlayedLookupLimit).toList(growable: false);
    final lastPlayedBySeries = <String, int>{};
    // A timer, not a Stopwatch: fake_async virtualises timers, and the deadline
    // has to fire *into* the in-flight batch, not just before the next one.
    final budgetAbort = AbortController();
    final deadline = Timer(_seriesLastPlayedBudget, budgetAbort.abort);
    try {
      for (var start = 0; start < seriesIds.length; start += _seriesLastPlayedConcurrency) {
        if (budgetAbort.isAborted) break;
        final batch = seriesIds.skip(start).take(_seriesLastPlayedConcurrency);
        final lookups = Future.wait(batch.map((id) => _fetchSeriesLastPlayed(id, budgetAbort)));
        // Aborting only asks the transport to stop, and not every client honours
        // `abortTrigger`. Racing the same deadline here makes the ceiling ours
        // rather than the transport's.
        final played = await Future.any([lookups, budgetAbort.trigger.then((_) => const <(String, int?)>[])]);
        // No-op once `lookups` has won; suppresses the loser's late completion.
        lookups.ignore();
        for (final (seriesId, playedAt) in played) {
          if (playedAt != null) lastPlayedBySeries[seriesId] = playedAt;
        }
      }
    } finally {
      deadline.cancel();
      // Releases any lookup still waiting on the trigger and tells the transport
      // to drop the socket instead of finishing a response nobody reads.
      budgetAbort.abort();
    }
    if (lastPlayedBySeries.isEmpty) return nextUp;

    return [
      for (final item in nextUp)
        if (item.lastViewedAt == null && lastPlayedBySeries[item.grandparentId] != null)
          item.copyWith(lastViewedAt: lastPlayedBySeries[item.grandparentId])
        else
          item,
    ];
  }

  /// Query for the one dedicated-resume-route window that feeds every Emby
  /// playback shelf.
  ///
  /// Emby's route conflates the two shelves Luroka models separately: it returns
  /// the genuinely in-progress items *and* one zero-position next episode per
  /// started series, and no server-side filter separates them (measured on
  /// 4.9.5: `Filters=IsResumable` changes nothing). It is nevertheless the only
  /// listing that honours `HideFromResume` — `/Items?Filters=IsResumable` and
  /// `/Shows/NextUp?SeriesId=` keep returning hidden rows, and no public filter
  /// or `UserData` field exposes the flag — so reading anything else pins a
  /// removed row to the shelf forever. The response is split by
  /// [_splitEmbyResumeRows] instead: previews slice the halves and the see-all
  /// surfaces page them in memory.
  /// Page only the hide-aware route. A fixed window is not a complete shelf:
  /// one half can occupy the entire first page on a large account.
  Future<List<Map<String, dynamic>>> _fetchEmbyProgressWindow({
    String? parentId,
    int? count,
    bool includeResume = true,
    bool includeNextUp = true,
    bool splitRows = false,
    bool previewFirstPage = false,
    _HubRetryPolicy? retry,
    AbortController? abort,
  }) async {
    final result = <Map<String, dynamic>>[];
    final seen = <String>{};
    final resumeSeries = <String>{};
    final nextSeries = <String>{};
    var start = 0;
    while (true) {
      // Home needs a preview from each visible library, not 300 full item
      // DTOs from each one. Grow the next page if one half is sparse.
      final compact = previewFirstPage && count != null && start == 0;
      final pageSize = compact ? (count * (includeNextUp ? 2 : 1)).clamp(16, _embyResumeWindowLimit) : _embyResumeWindowLimit;
      final response = await _getItemsResponse(
        paths.resumeItems,
        _resumeItemsQuery(
          limit: pageSize,
          parentId: parentId,
          start: start == 0 ? null : start,
          totalCount: true,
        ),
        retry,
        abort: abort,
      );
      abort?.throwIfAborted();
      throwIfHttpError(response);
      final page = _itemsArray(response.data);
      if (page.isEmpty) break;
      var added = 0;
      for (final row in page) {
        final id = row['Id']?.toString();
        if (id == null || !seen.add(id)) continue;
        added++;
        result.add(row);
        final data = row['UserData'];
        final position = jellyfinTicksToMs(data is Map<String, dynamic> ? data['PlaybackPositionTicks'] : null) ?? 0;
        final identity = row['Type'] == 'Episode' ? row['SeriesId']?.toString() ?? id : id;
        if (position > 0) {
          if (_mapItem(row)?.hasMeaningfulProgress ?? false) resumeSeries.add(identity);
        } else if (row['Type'] == 'Episode') {
          nextSeries.add(identity);
        }
      }
      // Some older servers ignore StartIndex. Never spin forever or commit a
      // repeated page as proof that the rest of the user's shelf was removed.
      if (added == 0) throw StateError('Resume endpoint did not advance pagination');
      start += page.length;
      final data = response.data;
      final total = data is Map ? data['TotalRecordCount'] : null;
      if (total is num && total > 0 ? start >= total : page.length < pageSize) break;
      if (count != null &&
          (!includeResume || resumeSeries.length >= count) &&
          (!includeNextUp ||
              (splitRows ? nextSeries.length : nextSeries.difference(resumeSeries).length) >= count)) {
        break;
      }
    }
    return result;
  }

  String get _latestItemsPath => '/Users/${_segment(connection.userId)}/Items/Latest';

  /// Resume-route query behind the Continue Watching shelf, hub preview and
  /// see-all page (and, via [_fetchEmbyProgressWindow], Emby's paged shelf).
  /// [start]/[totalCount] are the see-all paging extras; [videoOnly] adds the
  /// `MediaTypes` filter.
  Map<String, String> _resumeItemsQuery({
    int? limit,
    String? parentId,
    int? start,
    bool totalCount = false,
    bool videoOnly = true,
  }) => {
    'userId': connection.userId,
    'ParentId': ?parentId,
    'StartIndex': ?start?.toString(),
    'Limit': ?limit?.toString(),
    'Fields': _hubRowFields,
    if (videoOnly) 'MediaTypes': 'Video',
    'Recursive': 'true',
    'EnableTotalRecordCount': totalCount ? 'true' : 'false',
    ...jellyfinImageQueryParameters,
  };

  /// `/Shows/NextUp` query behind the Next Up shelf, hub preview and see-all
  /// page: resumable episodes are excluded (they belong to the resume shelf)
  /// and the server-side scan is bounded by [_nextUpDateCutoff].
  Map<String, String> _nextUpQuery({int? limit, String? parentId, int? start, bool totalCount = false}) => {
    'userId': connection.userId,
    'ParentId': ?parentId,
    'StartIndex': ?start?.toString(),
    'Limit': ?limit?.toString(),
    'Fields': _hubRowFields,
    'EnableResumable': 'false',
    'NextUpDateCutoff': _nextUpDateCutoff(),
    if (sendNextUpRewatching) 'EnableRewatching': 'true',
    'EnableTotalRecordCount': totalCount ? 'true' : 'false',
    ...jellyfinImageQueryParameters,
  };

  /// `/Users/{id}/Items/Latest` query behind the Latest Albums row and its
  /// see-all page — see [_musicAlbumRowFields] for the slim field set.
  Map<String, String> _latestAlbumsQuery({required int limit, String? parentId}) => {
    'Limit': limit.toString(),
    'ParentId': ?parentId,
    'Fields': _musicAlbumRowFields,
    'EnableUserData': 'false',
    ...jellyfinImageQueryParameters,
  };

  /// `/Items` query behind the Recently Played / Most Played rows and their
  /// see-all pages: played tracks only, descending by [sortBy].
  Map<String, String> _playedTracksQuery({
    required String sortBy,
    required int limit,
    String? parentId,
    int? start,
    bool totalCount = false,
  }) => {
    'userId': connection.userId,
    'ParentId': ?parentId,
    'IncludeItemTypes': 'Audio',
    'Recursive': 'true',
    'Filters': 'IsPlayed',
    'SortBy': sortBy,
    'SortOrder': 'Descending',
    'StartIndex': ?start?.toString(),
    'Limit': limit.toString(),
    'Fields': _musicTrackRowFields,
    'EnableTotalRecordCount': totalCount ? 'true' : 'false',
    ...jellyfinImageQueryParameters,
  };

  /// Split one Emby resume-route window into the two shelves it conflates:
  /// rows with progress are Continue Watching, zero-position episode rows are
  /// each started series' Next Up entry. Both halves keep the server's
  /// recency order.
  ({List<Map<String, dynamic>> resume, List<Map<String, dynamic>> nextUp}) _splitEmbyResumeRows(
    List<Map<String, dynamic>> rows,
  ) {
    final resume = <Map<String, dynamic>>[];
    final nextUp = <Map<String, dynamic>>[];
    for (var index = 0; index < rows.length; index++) {
      final row = {...rows[index], homeProgressRankKey: index, homeProgressStreamKey: embyLegacyResumeStream};
      final userData = row['UserData'];
      final positionMs = jellyfinTicksToMs(userData is Map<String, dynamic> ? userData['PlaybackPositionTicks'] : null);
      if (positionMs != null && positionMs > 0) {
        resume.add(row);
      } else if (row['Type'] == 'Episode') {
        nextUp.add(row);
      }
    }
    return (resume: resume, nextUp: nextUp);
  }

  /// Stamp Emby's zero-position Next Up rows with their series' newest play
  /// date without changing the membership of Emby's server-provided shelf.
  ///
  /// A Next Up episode has never been played, so its own `UserData` carries no
  /// date and the shelf's recency sort would degrade to when the episode was
  /// added to the library. The dates come from one recently-played-episodes
  /// scan ([_fetchRecentlyPlayedSeriesIds]). Missing history is treated as
  /// unknown, not proof that a server-provided Next Up item should be hidden.
  Future<List<Map<String, dynamic>>> _stampEmbyNextUpRows(
    List<Map<String, dynamic>> rows, {
    String? parentId,
    AbortController? abort,
  }) async {
    if (rows.isEmpty) return rows;
    final scannedSeries = await _fetchRecentlyPlayedSeriesIds(
      parentId: parentId,
      abort: abort,
      wantedSeries: {
        for (final row in rows)
          if (row['SeriesId'] is String) row['SeriesId'] as String,
      },
    );
    // Emby's hide-aware resume response is authoritative. History enriches
    // sorting only; a Jellyfin-specific cutoff must never remove its rows.
    final lastPlayedBySeries = {for (final (seriesId, lastPlayed) in scannedSeries) seriesId: lastPlayed};
    return [
      for (final row in rows)
        if (lastPlayedBySeries[row['SeriesId']] case final lastPlayed?)
          {
            ...row,
            // Tolerant read: a dto whose `UserData` is absent or not an object
            // still gets a date rather than raising past the shelf's guards.
            'UserData': {
              ...?(row['UserData'] is Map<String, dynamic> ? row['UserData'] as Map<String, dynamic> : null),
              'LastPlayedDate': lastPlayed,
            },
          }
        else
          row,
    ];
  }

  /// Distinct series ids behind the user's most recently played episodes, newest
  /// first, each paired with its newest play date. Page until the requested
  /// series are dated, the history ends, or the shared deadline expires.
  ///
  /// `Filters=IsPlayed` + `SortBy=DatePlayed` is the only library-wide recency
  /// signal Emby exposes for series: a series dto carries neither a usable
  /// `PlayCount` nor a `DatePlayed` sort key, so the episodes have to supply the
  /// order. Because the rows arrive newest-first, the first row naming a series
  /// *is* that series' newest play, so this one request yields the
  /// timestamp each of [_stampEmbyNextUpRows]'s rows needs — no
  /// per-series enrichment round trip.
  Future<List<(String, String?)>> _fetchRecentlyPlayedSeriesIds({
    String? parentId,
    AbortController? abort,
    required Set<String> wantedSeries,
  }) async {
    final lastPlayedBySeries = <String, String?>{};
    final budgetAbort = AbortController();
    if (abort != null) unawaited(abort.trigger.then((_) => budgetAbort.abort()));
    final deadline = Timer(_seriesLastPlayedBudget, budgetAbort.abort);
    var start = 0;
    final seenEpisodes = <String>{};
    try {
      while (!budgetAbort.isAborted) {
        final fetch = _safeFetchItemsArray(
          '/Items',
          {
            'userId': connection.userId,
            'ParentId': ?parentId,
            'Recursive': 'true',
            'IncludeItemTypes': 'Episode',
            'Filters': 'IsPlayed',
            'SortBy': 'DatePlayed',
            'SortOrder': 'Descending',
            'Limit': '192',
            if (start > 0) 'StartIndex': start.toString(),
            'Fields': 'SeriesId,UserDataLastPlayedDate',
            'EnableImages': 'false',
            'EnableTotalRecordCount': 'false',
          },
          timeout: _seriesLastPlayedRequestTimeout,
          abort: budgetAbort,
          // Best-effort shelf: a timeout or 5xx here must not move the client's
          // active endpoint, which is what every other hub leg also avoids.
          //
          // This [timeout] bounds a single request phase, not the scan: like every
          // per-call timeout it applies to connect and receive independently, so a
          // shared deadline above also bounds the entire multi-page scan.
          //
          // Deliberately *not* the hub retry policy: `_getItemsResponse` ignores
          // `timeout` on the retried path, which would leave this request bounded
          // only by the 15s home / 20s library hub deadline.
          allowEndpointFailover: false,
        );
        final rows = await Future.any([fetch, budgetAbort.trigger.then((_) => <Map<String, dynamic>>[])]);
        fetch.ignore();
        var added = 0;
        for (final row in rows) {
          final id = row['Id']?.toString();
          if (id != null && seenEpisodes.add(id)) added++;
          final seriesId = row['SeriesId'];
          if (seriesId is! String || !wantedSeries.contains(seriesId) || lastPlayedBySeries.containsKey(seriesId)) {
            continue;
          }
          final userData = row['UserData'];
          final date = userData is Map ? userData['LastPlayedDate'] : null;
          if (date is String) lastPlayedBySeries[seriesId] = date;
        }
        if (rows.length < 192 || added == 0 || wantedSeries.every(lastPlayedBySeries.containsKey)) break;
        start += rows.length;
      }
    } on MediaServerHttpException {
      // Keep dates already found when the shared enrichment budget expires.
      abort?.throwIfAborted();
    } finally {
      deadline.cancel();
      budgetAbort.abort();
    }
    abort?.throwIfAborted();
    return [for (final entry in lastPlayedBySeries.entries) (entry.key, entry.value)];
  }

  /// Newest `LastPlayedDate` across [seriesId]'s episodes, or null when the
  /// series has never been played — or when the lookup failed, in which case the
  /// caller reuses a known date or the backend rank rather than `addedAt`.
  ///
  /// Deliberately no `Filters=IsPlayed`: Jellyfin's own NextUp ranks series by
  /// MAX(LastPlayedDate) across every episode, and an episode can carry a
  /// LastPlayedDate while Played==false (started but not finished, or later
  /// marked unwatched). Filtering to IsPlayed would leave those series un-dated.
  /// Null dates sort last under `Descending`, so the single row returned is the
  /// series' newest play whenever it has one. Endpoint failover stays off: a slow
  /// enrichment row must not move the whole client off a working endpoint.
  ///
  /// [budgetAbort] fires when the shared deadline expires. `_safeFetchItemsArray`
  /// rethrows cancellation so paged callers can tell "disrupted" from "empty";
  /// here disrupted *is* undated, which is the intended degradation, so it is
  /// swallowed with every other failure instead of sinking the shelf.
  Future<(String, int?)> _fetchSeriesLastPlayed(String seriesId, AbortController budgetAbort) async {
    try {
      final raw = await _safeFetchItemsArray(
        '/Items',
        {
          'userId': connection.userId,
          'ParentId': seriesId,
          'IncludeItemTypes': 'Episode',
          'Recursive': 'true',
          'SortBy': 'DatePlayed',
          'SortOrder': 'Descending',
          // Only `UserData.LastPlayedDate` is read off the row.
          'Fields': 'UserData',
          'Limit': '1',
          'EnableImages': 'false',
          'EnableTotalRecordCount': 'false',
        },
        abort: budgetAbort,
        timeout: _seriesLastPlayedRequestTimeout,
        allowEndpointFailover: false,
      );
      return (seriesId, _mapItems(raw).firstOrNull?.lastViewedAt);
    } on MediaServerHttpException {
      return (seriesId, null);
    }
  }

  /// Merge Jellyfin's two continue-watching sources into one recency-ordered
  /// shelf. Resume items are deduped first so an in-progress episode wins over
  /// the same series' Next Up entry, then the combined list is ordered by
  /// [orderHomeProgress] (matching `DataAggregationService`) before the
  /// limit is applied — so a recent Next Up episode is never starved by a long
  /// run of older resume items.
  List<MediaItem> _mergeContinueWatchingAndNextUp({
    required List<MediaItem> resume,
    required List<MediaItem> nextUp,
    required int? limit,
    bool splitRows = false,
  }) {
    if (limit != null && limit <= 0) return const [];

    final merged = <MediaItem>[];
    final seenIds = <String>{};
    final seenSeriesIds = <(String, bool)>{};

    // Resume wins on combined legacy shelves. Keep Emby's two roles in a
    // split fetch, just as the native Home endpoint can return both.
    for (final item in [...resume, ...nextUp].where(showHomeProgress)) {
      if (!seenIds.add(item.id)) continue;
      final seriesId = item.kind == MediaKind.episode ? item.grandparentId : null;
      final separateNextUp = !dialect.resumeReturnsOnlyStartedItems && splitRows && isHomeNextUp(item);
      if (seriesId != null && !seenSeriesIds.add((seriesId, separateNextUp))) continue;
      merged.add(item);
    }

    final ranked = [...rankHomeProgress(resume, 'resume'), ...rankHomeProgress(nextUp, 'nextUp')];
    final byId = <String, MediaItem>{};
    for (final item in ranked) {
      byId.putIfAbsent(item.id, () => item);
    }
    final result = orderHomeProgress(_rememberHomePlayDates([for (final item in merged) byId[item.id] ?? item]));

    return limitHomeProgressRows(result, limit, split: splitRows);
  }

  /// GET [path], optionally under a hub-surface transport policy ([retry]):
  /// one whole-request deadline, retries only on immediate connection errors,
  /// and **no endpoint failover** — a slow hub row must not move the whole
  /// client off an otherwise working endpoint (same policy as Plex's three hub
  /// fetches; see [retryTransientMediaServerCall] / [FailoverHttpClient]).
  ///
  /// [timeout] and [allowEndpointFailover] configure the un-retried path only; a
  /// [retry] policy carries its own deadline and always disables failover.
  Future<MediaServerResponse> _getItemsResponse(
    String path,
    Map<String, dynamic> queryParameters,
    _HubRetryPolicy? retry, {
    AbortController? abort,
    Duration? timeout,
    bool allowEndpointFailover = true,
  }) async {
    final response = await _getItemsResponseRaw(
      path,
      queryParameters,
      retry,
      abort: abort,
      timeout: timeout,
      allowEndpointFailover: allowEndpointFailover,
    );
    if (response.statusCode >= 200 && response.statusCode < 300) {
      await _prepareKidsRows(
        _itemsArray(response.data),
        parentId: (queryParameters['ParentId'] ?? queryParameters['parentId'])?.toString(),
      );
    }
    return response;
  }

  final Map<String, Future<({String? id, String? title})?>> _kidsAncestors = {};
  final Map<String, Future<MediaItem?>> _kidsSeries = {};

  /// List DTOs often omit the owning library and episode genres. Resolve those
  /// before applying policy, using bounded batches and per-client single-flight
  /// series/ancestor lookups. Failed lookups leave metadata unknown and hidden.
  Future<void> _prepareKidsRows(List<Map<String, dynamic>> rows, {String? parentId, bool scopedLibrary = false}) async {
    final kids = KidsProfileService.instance;
    if (!kids.isActiveKids || (!kids.hasLibraryRestriction && !kids.animationOnly)) return;
    final owner = kids.activeId;
    final library = parentId == null ? null : _loadedLibraryViews?.where((view) => view.id == parentId).firstOrNull;
    for (var start = 0; start < rows.length; start += 4) {
      if (owner != kids.activeId) return;
      await Future.wait(
        rows.skip(start).take(4).map((raw) async {
          var item = _mapUnfilteredItem(raw);
          if (item == null ||
              !const [MediaKind.movie, MediaKind.show, MediaKind.season, MediaKind.episode].contains(item.kind)) {
            return;
          }
          if (owner != kids.activeId) return;
          item = kids.withContext(item, libraryId: library?.id ?? (scopedLibrary ? parentId : null));
          if (kids.hasLibraryRestriction && item.libraryId == null && !isOfflineMode) {
            final ancestorId = item.grandparentId ?? item.id;
            final ancestor = await _kidsAncestors.putIfAbsent(
              ancestorId,
              () => _libraryAncestor(ancestorId, timeout: const Duration(seconds: 5)),
            );
            if (owner != kids.activeId) return;
            item = kids.withContext(item, libraryId: ancestor?.id);
          }
          if (kids.animationOnly &&
              (item.genres == null || item.genres!.isEmpty) &&
              item.grandparentId != null &&
              !isOfflineMode) {
            final seriesId = item.grandparentId!;
            final series = await _kidsSeries.putIfAbsent(seriesId, () async {
              try {
                final response = await _http.get(
                  '/Users/${_segment(connection.userId)}/Items/${_segment(seriesId)}',
                  queryParameters: {'Fields': 'Genres,OfficialRating,CustomRating'},
                  timeout: const Duration(seconds: 5),
                );
                throwIfHttpError(response);
                return response.data is Map<String, dynamic> ? _mapUnfilteredItem(response.data) : null;
              } catch (_) {
                return null;
              }
            });
            if (owner != kids.activeId) return;
            if (series != null) {
              kids.withContext(series, libraryId: item.libraryId);
              kids.allows(series);
              kids.withContext(item);
            }
          }
        }),
      );
    }
  }

  Future<MediaServerResponse> _getItemsResponseRaw(
    String path,
    Map<String, dynamic> queryParameters,
    _HubRetryPolicy? retry, {
    AbortController? abort,
    Duration? timeout,
    bool allowEndpointFailover = true,
  }) {
    if (retry == null) {
      return _http.get(
        path,
        queryParameters: queryParameters,
        abort: abort,
        timeout: timeout,
        allowEndpointFailover: allowEndpointFailover,
      );
    }
    abort?.throwIfAborted();
    return retryTransientMediaServerCall(
      operation: retry.operation,
      deadline: retry.deadline,
      call: (timeout, attemptAbort) => _http.get(
        path,
        queryParameters: queryParameters,
        timeout: timeout,
        abort: attemptAbort,
        allowEndpointFailover: false,
      ),
    );
  }

  Future<List<Map<String, dynamic>>> _fetchItemsArray(
    String path,
    Map<String, dynamic> queryParameters, {
    _HubRetryPolicy? retry,
    AbortController? abort,
  }) async {
    final response = await _getItemsResponse(path, queryParameters, retry, abort: abort);
    abort?.throwIfAborted();
    throwIfHttpError(response);
    return _itemsArray(response.data);
  }

  @override
  Future<List<Map<String, dynamic>>> _safeFetchItemsArray(
    String path,
    Map<String, dynamic> queryParameters, {
    _HubRetryPolicy? retry,
    AbortController? abort,
    HubFetchDiagnostics? diagnostics,
    Duration? timeout,
    bool allowEndpointFailover = true,
  }) async {
    try {
      final response = await _getItemsResponse(
        path,
        queryParameters,
        retry,
        abort: abort,
        timeout: timeout,
        allowEndpointFailover: allowEndpointFailover,
      );
      abort?.throwIfAborted();
      throwIfHttpError(response);
      final data = response.data;
      if (data is List) {
        return data.whereType<Map<String, dynamic>>().toList();
      }
      return _itemsArray(data);
    } catch (e, st) {
      // A cancelled request says nothing about the endpoint's contents — let
      // it propagate so the caller classifies the fetch as disrupted, not
      // empty.
      if (e is MediaServerHttpException && e.isCancellation) rethrow;
      diagnostics?.recordFailure(e);
      appLogger.w('JellyfinClient: $path failed (treating as empty)', error: e, stackTrace: st);
      return const [];
    }
  }
}
