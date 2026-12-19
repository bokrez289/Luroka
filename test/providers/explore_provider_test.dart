import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_hub.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/services/catalog/catalog_library_matcher.dart';
import 'package:luroka/services/data_aggregation_service.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/providers/catalog_sources_provider.dart';
import 'package:luroka/providers/explore_provider.dart';
import 'package:luroka/services/catalog/catalog_source.dart';
import 'package:luroka/services/catalog/seerr_catalog_source.dart';
import 'package:luroka/models/seerr/seerr_media.dart';
import 'package:luroka/utils/external_ids.dart';

/// Minimal controllable source: rows resolve immediately unless [gate] is
/// set, in which case fetches park on completers the test releases.
class _FakeSource implements CatalogSource {
  _FakeSource(this.id, {this.rows = const [CatalogRowId.watchlist, CatalogRowId.trendingMovies]});

  @override
  final CatalogSourceId id;
  final List<CatalogRowId> rows;
  final watchlist = WatchlistChangeNotifier();

  bool gate = false;
  final pending = <Completer<CatalogPage>>[];
  final fetches = <CatalogRowId, int>{};
  final failedRows = <CatalogRowId>{};

  CatalogPage _page(CatalogRowId row) => CatalogPage(
    items: [
      CatalogItem(
        source: id,
        kind: MediaKind.movie,
        title: '${id.name}:${row.name}',
        ids: const CatalogItemIds(tmdb: 1),
      ),
    ],
  );

  @override
  Future<CatalogPage> fetchRow(CatalogRowId row, {int page = 1, int limit = 25}) {
    fetches[row] = (fetches[row] ?? 0) + 1;
    if (failedRows.contains(row)) throw StateError('${row.name} failed');
    if (gate) {
      final completer = Completer<CatalogPage>();
      pending.add(completer);
      return completer.future;
    }
    return Future.value(_page(row));
  }

  void releaseAll() {
    for (final completer in pending) {
      completer.complete(const CatalogPage(items: []));
    }
    pending.clear();
  }

  @override
  String get displayName => id.name;
  @override
  List<CatalogRowId> get supportedRows => rows;
  @override
  bool get supportsWatchlist => true;
  @override
  Listenable get watchlistChanges => watchlist;
  @override
  Future<List<CatalogItem>> search(String query, {int limit = 30}) async => const [];
  @override
  Future<CatalogDetail> fetchDetail(CatalogItem item, {int castLimit = 20, int relatedLimit = 20}) async =>
      CatalogDetail(item: item);
  @override
  Future<void> ensureWatchlistLoaded() async {}
  @override
  bool? isOnWatchlist(MediaKind kind, CatalogItemIds ids) => null;
  @override
  Future<CatalogItemIds?> resolveItemIds(MediaKind kind, ExternalIds external) async => null;
  @override
  Future<void> addToWatchlist(MediaKind kind, CatalogItemIds ids) async {}
  @override
  Future<void> removeFromWatchlist(MediaKind kind, CatalogItemIds ids) async {}
  @override
  void dispose() => watchlist.dispose();
}

class _Seerr extends _FakeSource implements SeerrCatalogSource {
  _Seerr() : super(CatalogSourceId.seerr, rows: const [CatalogRowId.trending]);

  int loads = 0;
  @override
  bool canRequest(MediaKind kind) => true;

  @override
  Future<({CatalogItem item, SeerrMediaInfo? media})> requestTitle(MediaKind kind, int tmdbId) async {
    loads++;
    return (
      item: CatalogItem(
        kind: kind,
        title: 'Enriched',
        source: id,
        ids: CatalogItemIds(tmdb: tmdbId, imdb: 'tt1234567'),
        genres: const ['Adventure'],
      ),
      media: null,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeHubSource extends _FakeSource implements CatalogHubSource {
  _FakeHubSource(super.id) : super(rows: const [CatalogRowId.watchlist]);

  final hubPageFetches = <int>[];
  int hubFetches = 0;
  int hubFailuresRemaining = 0;
  bool returnEmptyHubs = false;
  CatalogHubStyle? hubStyle;
  int? hubTotalResults;

  CatalogItem _hubItem(String title) => CatalogItem(
    source: id,
    kind: MediaKind.movie,
    title: title,
    ids: const CatalogItemIds(plex: 'plex-hub-item'),
  );

  @override
  Future<List<CatalogHub>> fetchHubs({int limit = 25}) async {
    hubFetches++;
    if (hubFailuresRemaining > 0) {
      hubFailuresRemaining--;
      throw StateError('hub fetch failed');
    }
    if (returnEmptyHubs) return const [];
    return [
      CatalogHub(
        id: 'trending-plex',
        title: 'Trending on Plex',
        style: hubStyle,
        page: CatalogPage(items: [_hubItem('Initial Recommendation')], hasMore: true, totalResults: hubTotalResults),
      ),
    ];
  }

  @override
  Future<CatalogPage> fetchHub(String id, {int page = 1, int limit = 25}) async {
    hubPageFetches.add(page);
    return CatalogPage(items: [_hubItem('Recommendation Page $page')], hasMore: page == 1);
  }
}

/// Drives [activeSource] directly; the real provider derives it from the
/// account providers, which is irrelevant to ExploreProvider's contract.
class _FakeSourcesProvider extends CatalogSourcesProvider {
  CatalogSource? _current;

  void setActive(CatalogSource? source) {
    _current = source;
    notifyListeners();
  }

  @override
  CatalogSource? get activeSource => _current;
}

class _Matcher implements CatalogLibraryMatcher {
  Completer<LibraryLookupResult>? pending;
  bool noCopies = false;
  bool serverUnavailable = false;
  int otherChecks = 0;
  int checks = 0;
  @override
  Future<LibraryLookupResult> match(CatalogItem item) async {
    checks++;
    if (serverUnavailable) {
      return (
        items: <MediaItem>[],
        succeededServerIds: <String>{},
        failedServerIds: <String>{'server'},
        cancelledServerIds: <String>{},
        unqueriedServerIds: <String>{},
      );
    }
    return pending?.future ??
        (
          items: noCopies
              ? <MediaItem>[]
              : [MediaItem(id: 'local', backend: MediaBackend.jellyfin, kind: item.kind, title: item.title)],
          succeededServerIds: <String>{'server'},
          failedServerIds: <String>{},
          cancelledServerIds: <String>{},
          unqueriedServerIds: <String>{},
        );
  }

  @override
  Future<LibraryLookupResult> matchOtherSources(CatalogItem item) {
    otherChecks++;
    return match(item);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<void> _pumpMicrotasks() async {
  for (var i = 0; i < 5; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  test('Seerr preview adding an IMDb ID preserves the selected poster and its local match', () async {
    final source = _Seerr();
    final sources = _FakeSourcesProvider()..setActive(source);
    final explore = ExploreProvider(sources, matcher: _Matcher());
    addTearDown(() {
      explore.dispose();
      sources.dispose();
      source.dispose();
    });
    await explore.load();
    final before = explore.rowHubs.single.hub.items.single;
    await explore.checkItemAvailability(before);
    await Future.wait([explore.enrichPreview(before), explore.enrichPreview(before)]);
    final after = explore.rowHubs.single.hub.items.single;
    expect(source.loads, 1);
    expect(after.globalKey, before.globalKey);
    expect(after.genres, ['Adventure']);
    expect(after.raw?['lurokaAvailable'], isTrue);
    expect(explore.tvPreview(after).raw?['lurokaAvailable'], isTrue);
  });

  test('Home marks matched titles and keeps unmatched Cinemeta posters under the Discover filter', () async {
    final sources = _FakeSourcesProvider();
    final matcher = _Matcher();
    final explore = ExploreProvider(sources, matcher: matcher)..availableOnly = true;
    addTearDown(explore.dispose);
    addTearDown(sources.dispose);
    Future<MediaItem> homeItem(String imdb) async {
      final item = CatalogItem(
        source: CatalogSourceId.cinemeta, kind: MediaKind.movie, title: 'Movie', ids: CatalogItemIds(imdb: imdb),
      ).toMediaItem();
      final rows = await explore.matchHomeCatalogRows([
        MediaHub(id: 'home.catalog:imdb100', title: 'IMDb', type: 'mixed', items: [item]),
      ], current: () => true);
      return rows.single.items.single;
    }
    expect((await homeItem('tt1234567')).raw?['lurokaAvailable'], true);
    matcher.noCopies = true;
    final missing = await homeItem('tt2345678');
    expect(missing.raw?['lurokaAvailable'], isNull);
    expect(missing.thumbPath, 'https://images.metahub.space/poster/small/tt2345678/img');
  });
  test('bulk availability stops when all servers fail rather than querying every title', () async {
    final sources = _FakeSourcesProvider();
    final matcher = _Matcher()..serverUnavailable = true;
    final explore = ExploreProvider(sources, matcher: matcher, libraryOnly: true);
    addTearDown(explore.dispose);
    addTearDown(sources.dispose);
    final items = [
      for (var i = 0; i < 50; i++)
        CatalogItem(
          source: CatalogSourceId.trakt,
          kind: MediaKind.movie,
          title: 'Movie $i',
          ids: CatalogItemIds(tmdb: i + 1),
        ).toMediaItem(),
    ];
    expect(await explore.librarySearchResults(items), isEmpty);
    expect(matcher.checks, lessThanOrEqualTo(6));
    expect(explore.availabilityIncomplete, isTrue);
  });
  test('Discover includes unmatched titles by default and filters to selected libraries on demand', () async {
    final sources = _FakeSourcesProvider();
    final matcher = _Matcher()..noCopies = true;
    final explore = ExploreProvider(sources, matcher: matcher);
    final source = _FakeSource(CatalogSourceId.trakt, rows: const [CatalogRowId.trendingMovies]);
    addTearDown(explore.dispose);
    addTearDown(sources.dispose);
    addTearDown(source.dispose);
    sources.setActive(source);
    await _pumpMicrotasks();
    expect(explore.availableOnly, isFalse);
    expect(explore.rowHubs.single.hub.items, hasLength(1));
    await explore.setAvailableOnly(true);
    expect(explore.availableOnly, isTrue);
    expect(matcher.otherChecks, 0);
    expect(explore.rowHubs, isEmpty);
    await explore.setAvailableOnly(false);
    expect(explore.availableOnly, isFalse);
    expect(explore.rowHubs.single.hub.items, hasLength(1));
  });
  test('library-only discovery never exposes unmatched catalog entries and keeps exact playable copies', () async {
    final sources = _FakeSourcesProvider();
    final matcher = _Matcher()..noCopies = true;
    final explore = ExploreProvider(sources, matcher: matcher, libraryOnly: true);
    final source = _FakeSource(CatalogSourceId.trakt, rows: const [CatalogRowId.trendingMovies]);
    addTearDown(() {
      explore.dispose();
      sources.dispose();
      source.dispose();
    });
    sources.setActive(source);
    await _pumpMicrotasks();
    expect(explore.rowHubs, isEmpty);
    matcher.noCopies = false;
    await explore.load();
    await _pumpMicrotasks();
    final item = explore.rowHubs.single.hub.items.single;
    expect(item.id, 'local');
    expect(item.backend, MediaBackend.jellyfin);
    expect((item.raw?['lurokaCopies'] as List<MediaItem>).single.id, 'local');
    await explore.setAvailableOnly(false);
    expect(explore.availableOnly, isTrue);
  });
  test('available filter badges verified matches and rejects matches from a previous source', () async {
    final sources = _FakeSourcesProvider();
    final matcher = _Matcher();
    final explore = ExploreProvider(sources, matcher: matcher);
    final first = _FakeSource(CatalogSourceId.trakt, rows: const [CatalogRowId.trendingMovies]);
    final second = _FakeSource(CatalogSourceId.mal, rows: const [CatalogRowId.popularAnime]);
    addTearDown(() {
      explore.dispose();
      sources.dispose();
      first.dispose();
      second.dispose();
    });
    sources.setActive(first);
    await _pumpMicrotasks();
    await explore.setAvailableOnly(true);
    expect(explore.rowHubs.single.hub.items.single.raw?['lurokaAvailable'], isTrue);
    expect(explore.rowHubs.single.hub.items.single.id, isNot('local'));

    await explore.load();
    await _pumpMicrotasks();
    matcher.pending = Completer<LibraryLookupResult>();
    await explore.setAvailableOnly(false);
    // Clear the previous lookup with a refresh before starting a pending wave.
    final loading = explore.load();
    await loading;
    final checking = explore.setAvailableOnly(true);
    await _pumpMicrotasks();
    sources.setActive(second);
    await _pumpMicrotasks();
    matcher.pending!.complete((
      items: <MediaItem>[],
      succeededServerIds: <String>{'server'},
      failedServerIds: <String>{},
      cancelledServerIds: <String>{},
      unqueriedServerIds: <String>{},
    ));
    await checking;
    expect(explore.availableOnly, isTrue);
    expect(explore.rowHubs, isEmpty);
  });

  test('Seerr Discover rows report whether the scoped library check found a match', () async {
    final sources = _FakeSourcesProvider();
    final matcher = _Matcher()..noCopies = true;
    final explore = ExploreProvider(sources, matcher: matcher);
    final source = _FakeSource(CatalogSourceId.seerr, rows: const [CatalogRowId.trendingMovies]);
    addTearDown(explore.dispose);
    addTearDown(sources.dispose);
    addTearDown(source.dispose);
    sources.setActive(source);
    await _pumpMicrotasks();
    expect(explore.rowHubs.single.hub.items.single.raw?['lurokaAvailable'], isFalse);

    matcher.noCopies = false;
    await explore.load();
    await _pumpMicrotasks();
    expect(explore.rowHubs.single.hub.items.single.raw?['lurokaAvailable'], isTrue);
  });

  group('ExploreProvider', () {
    late _FakeSourcesProvider sources;
    late ExploreProvider explore;

    setUp(() {
      LocaleSettings.setLocaleSync(AppLocale.en);
      sources = _FakeSourcesProvider();
      explore = ExploreProvider(sources);
      addTearDown(() {
        explore.dispose();
        sources.dispose();
      });
    });

    test('source switch during an in-flight load starts the new load instead of coalescing', () async {
      final slow = _FakeSource(CatalogSourceId.trakt)..gate = true;
      final fast = _FakeSource(CatalogSourceId.mal, rows: const [CatalogRowId.popularAnime]);
      addTearDown(() {
        slow.dispose();
        fast.dispose();
      });

      sources.setActive(slow);
      await _pumpMicrotasks();
      expect(explore.isLoading, isTrue);
      expect(slow.pending, isNotEmpty);

      // Switch while the old source's rows are still parked.
      sources.setActive(fast);
      await _pumpMicrotasks();

      expect(explore.state, ExploreLoadState.loaded);
      expect(explore.rowHubs.single.row, CatalogRowId.popularAnime);
      expect(explore.rowHubs.single.hub.items.single.title, 'mal:popularAnime');

      // The stale pass completing must not clobber the new source's state.
      slow.releaseAll();
      await _pumpMicrotasks();
      expect(explore.state, ExploreLoadState.loaded);
      expect(explore.rowHubs.single.row, CatalogRowId.popularAnime);
    });

    test('provider-defined hubs retain their titles and page through View All', () async {
      final source = _FakeHubSource(CatalogSourceId.plex);
      addTearDown(source.dispose);

      sources.setActive(source);
      await _pumpMicrotasks();

      expect(explore.state, ExploreLoadState.loaded);
      expect(explore.rowHubs, hasLength(2));
      final providerHub = explore.rowHubs.last;
      expect(providerHub.row, isNull);
      expect(providerHub.providerHubId, 'trending-plex');
      expect(providerHub.hub.title, 'Trending on Plex');
      expect(providerHub.hub.items.single.title, 'Initial Recommendation');
      expect(providerHub.hub.more, isTrue);

      final allItems = await explore.loadAllForHub(providerHub);

      expect(source.hubPageFetches, [1, 2]);
      expect(allItems.map((item) => item.title), ['Recommendation Page 1', 'Recommendation Page 2']);
    });

    test('null and shelf styles retain the existing shelf appearance', () async {
      final source = _FakeHubSource(CatalogSourceId.plex);
      addTearDown(source.dispose);
      sources.setActive(source);
      await _pumpMicrotasks();

      final unstyled = explore.rowHubs.last;
      expect(unstyled.style, isNull);

      source.hubStyle = CatalogHubStyle.shelf;
      await explore.load();
      final shelf = explore.rowHubs.last;

      expect(shelf.style, CatalogHubStyle.shelf);
      expect(shelf.hub.title, unstyled.hub.title);
      expect(shelf.hub.type, unstyled.hub.type);
      expect(shelf.hub.items.map((item) => item.title), unstyled.hub.items.map((item) => item.title));
      expect(shelf.hub.more, unstyled.hub.more);
    });

    test('availability platform hubs are skipped instead of rendered as title posters', () async {
      final source = _FakeHubSource(CatalogSourceId.plex)..hubStyle = CatalogHubStyle.availabilityPlatforms;
      addTearDown(source.dispose);
      sources.setActive(source);
      await _pumpMicrotasks();

      expect(explore.rowHubs, hasLength(1));
      expect(explore.rowHubs.single.row, CatalogRowId.watchlist);
      expect(explore.rowHubs.single.hub.items.single.title, 'plex:watchlist');
      expect(explore.rowHubs.where((hub) => hub.providerHubId != null), isEmpty);
    });

    test('provider totalResults reaches the rendered hub without replacing its loaded items', () async {
      final source = _FakeHubSource(CatalogSourceId.plex)..hubTotalResults = 347;
      addTearDown(source.dispose);
      sources.setActive(source);
      await _pumpMicrotasks();

      final providerHub = explore.rowHubs.last;
      expect(providerHub.totalResults, 347);
      expect(providerHub.hub.size, 347);
      expect(providerHub.hub.items, hasLength(1));
    });

    test('mutation during the initial load is caught up by ensureFresh', () async {
      final source = _FakeSource(CatalogSourceId.trakt)..gate = true;
      addTearDown(source.dispose);

      sources.setActive(source);
      await _pumpMicrotasks();
      expect(source.pending, hasLength(2));

      // A watchlist mutation lands while the full load is still in flight:
      // the pages about to land were fetched pre-mutation.
      source.watchlist.notify();
      source.gate = false;
      source.releaseAll();
      await _pumpMicrotasks();
      expect(explore.state, ExploreLoadState.loaded);

      final refetchesBefore = source.fetches[CatalogRowId.watchlist] ?? 0;
      explore.ensureFresh();
      await _pumpMicrotasks();
      expect(source.fetches[CatalogRowId.watchlist], refetchesBefore + 1);
    });

    test('empty successful hubs do not mask every fixed row failing', () async {
      final source = _FakeHubSource(CatalogSourceId.plex)
        ..failedRows.add(CatalogRowId.watchlist)
        ..returnEmptyHubs = true;
      addTearDown(source.dispose);

      sources.setActive(source);
      await _pumpMicrotasks();

      expect(explore.state, ExploreLoadState.error);
      expect(explore.rowHubs, isEmpty);
    });

    test('mutation retries provider hubs after a partial refresh failure', () async {
      final source = _FakeHubSource(CatalogSourceId.plex);
      addTearDown(source.dispose);
      sources.setActive(source);
      await _pumpMicrotasks();
      expect(source.hubFetches, 1);

      source.hubFailuresRemaining = 1;
      source.watchlist.notify();
      explore.ensureFresh();
      await _pumpMicrotasks();
      expect(source.hubFetches, 2);

      // The successful row did not mark the mutation epoch covered while the
      // parallel hub refresh failed, so a subsequent freshness pass retries.
      explore.ensureFresh();
      await _pumpMicrotasks();
      expect(source.hubFetches, 3);
    });
  });
}
