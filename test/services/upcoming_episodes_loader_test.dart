import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/home_layout.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/show_episode_state.dart';
import 'package:luroka/media/ids.dart';
import 'package:luroka/media/media_server_client.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/services/catalog/catalog_source.dart';
import 'package:luroka/services/catalog/cinemeta_catalog_source.dart';
import 'package:luroka/services/catalog/tmdb_catalog_source.dart';
import 'package:luroka/services/seerr/seerr_client.dart';
import 'package:luroka/services/upcoming_episodes_loader.dart';
import 'package:luroka/utils/external_ids.dart';

class _Server extends Fake implements MediaServerClient {
  final ids = Completer<ExternalIds>();
  int idRequests = 0;
  @override
  ServerId get serverId => ServerId('server');
  @override
  Future<ExternalIds> fetchExternalIds(String itemId) {
    idRequests++;
    return ids.future;
  }
}

class _ScheduleSource extends Fake implements CinemetaCatalogSource {
  ShowSchedule schedule = const ShowSchedule();
  int requests = 0;
  String? lastImdb;
  @override
  Future<ShowSchedule> fetchShowSchedule(String imdb) async {
    requests++;
    lastImdb = imdb;
    return schedule;
  }
}

class _Tmdb extends Fake implements TmdbCatalogSource {
  int requests = 0;
  final next = ScheduledEpisode(season: 2, number: 1, released: DateTime(2099, 1, 2));
  @override
  Future<({int tmdbId, ScheduledEpisode? episode})?> fetchNextEpisode(
    ExternalIds ids, {
    required bool Function() isCurrent,
  }) async {
    expect(isCurrent(), isTrue);
    requests++;
    return (tmdbId: ids.tmdb ?? 42, episode: next);
  }
}

class _Seerr extends Fake implements SeerrClient {
  int requests = 0;
  @override
  Future<ScheduledEpisode?> fetchNextEpisode(int tmdbId) async {
    expect(tmdbId, 42);
    requests++;
    return ScheduledEpisode(season: 2, number: 1, released: DateTime(2099, 1, 2));
  }
}

class _Watchlist extends Fake implements CatalogSource {
  final pages = <int>[];
  @override
  Future<CatalogPage> fetchRow(CatalogRowId row, {int page = 1, int limit = 25}) async {
    expect(row, CatalogRowId.watchlist);
    expect(limit, 25);
    pages.add(page);
    return CatalogPage(
      items: [
        for (var i = 0; i < limit; i++)
          CatalogItem(
            source: CatalogSourceId.plex,
            kind: page == 1 ? MediaKind.movie : MediaKind.show,
            title: '$page/$i',
            ids: CatalogItemIds(tmdb: page * limit + i),
          ),
      ],
      hasMore: page < 3,
    );
  }
}

void main() {
  final show = MediaItem.plex(id: 'show', kind: MediaKind.show, title: 'Show', serverId: 'server');

  test('disabled never fetches and cancellation stops further requests', () async {
    var calls = 0;
    final gate = Completer<UpcomingShowSchedule?>();
    final loader = UpcomingEpisodesLoader(
      fetchSchedule: (_) {
        calls++;
        return gate.future;
      },
    );
    expect(await loader.load(enabled: false, shows: [show]), isEmpty);
    expect(calls, 0);
    final result = loader.load(
      enabled: true,
      shows: [for (var index = 0; index < 10; index++) show.copyWith(id: '$index')],
    );
    expect(calls, 4);
    loader.cancel();
    gate.complete((ids: const ExternalIds(imdb: 'tt1'), schedule: const ShowSchedule()));
    expect(await result, isEmpty);
    expect(calls, 4);
  });

  test('cancelled ownership does not start the external schedule request', () async {
    final server = _Server();
    final source = _ScheduleSource();
    var current = true;
    final result = fetchUpcomingShowSchedule(show: show, client: server, source: source, isCurrent: () => current);
    current = false;
    server.ids.complete(const ExternalIds(imdb: 'tt1234567'));
    expect(await result, isNull);
    expect(source.requests, 0);
  });

  test('uses the IMDb ID already provided by the owning library', () async {
    final server = _Server();
    final source = _ScheduleSource();
    final item = MediaItem.jellyfin(
      id: 'series',
      kind: MediaKind.show,
      serverId: 'server',
      raw: {
        'ProviderIds': {'Imdb': 'tt1234567'},
      },
    );
    final result = await fetchUpcomingShowSchedule(show: item, client: server, source: source, isCurrent: () => true);
    expect(result?.ids.imdb, 'tt1234567');
    expect(source.lastImdb, 'tt1234567');
    expect(server.idRequests, 0);
  });

  test('legacy hides skip schedule providers after a library ID lookup', () async {
    final server = _Server();
    final source = _ScheduleSource();
    final result = fetchUpcomingShowSchedule(
      show: show,
      client: server,
      source: source,
      isCurrent: () => true,
      isHidden: (ids) => ids.imdb == 'tt1234567',
    );
    server.ids.complete(const ExternalIds(imdb: 'tt1234567'));
    expect(await result, isNull);
    expect(source.requests, 0);
    expect(server.idRequests, 1);
  });

  test('a hidden library copy skips schedule and watch work until restored', () async {
    final date = DateTime(2026, 12, 8);
    var fetched = 0;
    var watchChecks = 0;
    final loader = UpcomingEpisodesLoader(
      now: () => date,
      fetchSchedule: (_) async {
        fetched++;
        return (
          ids: const ExternalIds(imdb: 'tt1234567'),
          schedule: ShowSchedule(episodes: [ScheduledEpisode(season: 1, number: 1, released: date)]),
        );
      },
    );
    final hidden = {'item:${show.globalKey}'};
    Future<List<MediaItem>> load() => loader.load(
      enabled: true,
      shows: [show],
      isHidden: (show, ids) => upcomingIdentityKeys(show, ids).any(hidden.contains),
      readLibraryEpisodes: (_, _) async {
        watchChecks++;
        return [];
      },
    );
    expect(await load(), isEmpty);
    expect((fetched, watchChecks), (0, 0));
    hidden.clear();
    expect(await load(), hasLength(1));
    expect((fetched, watchChecks), (1, 1));
  });

  test('Home reuses the schedule found in Details within the same client scope', () async {
    final server = _Server();
    final source = _ScheduleSource();
    final cache = HomeShowSchedules();
    addTearDown(cache.dispose);
    final schedule = ShowSchedule(
      episodes: [ScheduledEpisode(season: 12, number: 8, released: DateTime(2099, 12, 10))],
    );
    cache.remember(show, server, (
      ids: const ExternalIds(imdb: 'tt1234567', tmdb: 42),
      schedule: schedule,
    ), details: true);
    final result = await fetchUpcomingShowSchedule(
      show: show,
      client: server,
      source: source,
      cache: cache,
      isCurrent: () => true,
    );
    expect(result?.schedule, same(schedule));
    expect(server.idRequests, 0);
    expect(source.requests, 0);
    expect(cache.read(show, _Server()), isNull);
    final copy = MediaItem.jellyfin(
      id: 'alternate-copy',
      kind: MediaKind.show,
      serverId: 'server',
      raw: {
        'ProviderIds': {'Tmdb': '42'},
      },
    );
    expect(cache.read(copy, server)?.schedule, same(schedule));
    expect(cache.read(copy, _Server()), isNull);
    expect(
      cache.read(
        copy.copyWith(
          raw: {
            'ProviderIds': {'Tmdb': '42', 'Imdb': 'tt7654321'},
          },
        ),
        server,
      ),
      isNull,
    );
  });

  test('verified watch history from Details is scoped and can be removed', () {
    final server = _Server();
    final cache = HomeShowSchedules();
    addTearDown(cache.dispose);
    final visible = show.copyWith(libraryId: 'tv');
    cache.rememberWatchHistory(show, server, watched: true);
    expect(cache.watchedShows((_) => server), isEmpty, reason: 'unknown library must not bypass source settings');
    cache.rememberWatchHistory(visible, server, watched: true);
    expect(cache.watchedShows((_) => server), [visible]);
    expect(cache.watchedShows((_) => _Server()), isEmpty);
    cache.rememberWatchHistory(visible, server, watched: false);
    expect(cache.watchedShows((_) => server), isEmpty);
  });

  test('tries TMDB only when Cinemeta lacks an upcoming episode; uses Seerr if TMDB is disconnected', () async {
    final server = _Server();
    final source = _ScheduleSource();
    final tmdb = _Tmdb();
    final seerr = _Seerr();
    final item = MediaItem.jellyfin(
      id: 'series',
      kind: MediaKind.show,
      serverId: 'server',
      raw: {
        'ProviderIds': {'Imdb': 'tt1234567', 'Tmdb': '42'},
      },
    );
    Future<UpcomingShowSchedule?> lookup(TmdbCatalogSource? configuredTmdb) => fetchUpcomingShowSchedule(
      show: item,
      client: server,
      source: source,
      tmdb: configuredTmdb,
      seerr: seerr,
      isCurrent: () => true,
    );
    final result = await lookup(tmdb);
    expect(result?.ids.tmdb, 42);
    expect(result?.schedule.episodes.single, tmdb.next);
    expect(tmdb.requests, 1);
    expect(seerr.requests, 0);

    source.schedule = ShowSchedule(episodes: [tmdb.next]);
    expect((await lookup(tmdb))?.schedule, source.schedule);
    expect(tmdb.requests, 1);

    source.schedule = const ShowSchedule();
    final tmdbOnly = item.copyWith(
      raw: {
        'ProviderIds': {'Tmdb': '42'},
      },
    );
    server.ids.complete(const ExternalIds());
    final seerrResult = await fetchUpcomingShowSchedule(
      show: tmdbOnly,
      client: server,
      source: source,
      seerr: seerr,
      isCurrent: () => true,
    );
    expect(seerrResult?.ids.imdb, isNull);
    expect(seerrResult?.ids.tmdb, 42);
    expect(seerrResult?.schedule.episodes.single.season, 2);
    expect(source.requests, 2);
    expect(seerr.requests, 1);
    expect(server.idRequests, 1);

    final serverWithImdb = _Server()..ids.complete(const ExternalIds(imdb: 'tt1234567'));
    source.schedule = ShowSchedule(episodes: [tmdb.next]);
    final fromCinemeta = await fetchUpcomingShowSchedule(
      show: tmdbOnly,
      client: serverWithImdb,
      source: source,
      seerr: seerr,
      isCurrent: () => true,
    );
    expect(fromCinemeta?.schedule, source.schedule);
    expect(seerr.requests, 1);
  });

  test('skips movie-only Watchlist pages and includes every show on later pages', () async {
    final watchlist = _Watchlist();
    final pages = await upcomingWatchlistPages(watchlist, isCurrent: () => true).toList();
    expect(watchlist.pages, [1, 2, 3]);
    expect(pages.map((items) => items.length), [25, 25]);
    expect(pages.first.first.title, '2/0');
  });

  test('shows an early result while library discovery is pending and still prefers the final library order', () async {
    final remaining = Completer<List<MediaItem>>();
    final earlyShows = StreamController<List<MediaItem>>();
    final early = show.copyWith(serverId: 'other');
    final calls = <String>[];
    final update = Completer<void>();
    final loader = UpcomingEpisodesLoader(
      now: () => DateTime(2026, 1, 1),
      fetchSchedule: (item) async {
        calls.add(item.globalKey);
        return (
          ids: const ExternalIds(imdb: 'tt1', tmdb: 42),
          schedule: ShowSchedule(episodes: [ScheduledEpisode(season: 1, number: 1, released: DateTime(2026, 1, 2))]),
        );
      },
    );
    final results = loader.load(
      enabled: true,
      shows: const [],
      remainingShows: remaining.future,
      earlyShows: earlyShows.stream,
      onProgress: (items) {
        if (!update.isCompleted) {
          expect(items.single.serverId, 'other');
          update.complete();
        }
      },
    );
    earlyShows.add([early]);
    await update.future;
    expect(calls, [early.globalKey]);
    remaining.complete([show, early]);
    expect((await results).single.serverId, 'server');
    expect(calls, [early.globalKey, show.globalKey]);
    await earlyShows.close();
  });

  test('looks past the first 90 candidates before selecting the nearest 32 shows', () async {
    var calls = 0;
    final loader = UpcomingEpisodesLoader(
      now: () => DateTime(2026, 1, 1),
      fetchSchedule: (_) async {
        calls++;
        return (
          ids: ExternalIds(imdb: 'tt$calls'),
          schedule: ShowSchedule(
            episodes: [
              ScheduledEpisode(season: 1, number: 3, released: DateTime(2026, 1, 5)),
              ScheduledEpisode(season: 1, number: 2, released: DateTime(2026, 1, calls == 120 ? 1 : 2)),
            ],
          ),
        );
      },
    );
    final shows = [for (var i = 0; i < 120; i++) show.copyWith(id: '$i')];
    final result = await loader.load(enabled: true, shows: shows);
    expect(calls, shows.length);
    expect(result.first.parentId, '119');
    final visible = HomeLayout().visibleUpcoming(result);
    expect(visible, hasLength(32));
    expect(HomeLayout().visibleUpcoming([result.first, ...result]), visible);
    final firstKey = visible.first.raw!['upcomingShowKey'] as String;
    final hidden = HomeLayout(hiddenUpcoming: {firstKey: 'Hidden show'}).visibleUpcoming(result);
    expect(hidden, hasLength(32));
    expect(hidden, isNot(contains(visible.first)));
    expect(hidden.last, result[32]);
    expect(HomeLayout().visibleUpcoming(result, pendingHides: {firstKey}), hidden);
    expect(result.every((item) => item.index == 2), isTrue);
  });

  test('checks every streamed show before the last library finishes paging', () async {
    final remaining = Completer<List<MediaItem>>();
    final pages = StreamController<List<MediaItem>>();
    final allStarted = Completer<void>();
    final shows = [for (var i = 0; i < 20; i++) show.copyWith(id: '$i')];
    final requested = <String>[];
    final loader = UpcomingEpisodesLoader(fetchSchedule: (item) async {
      requested.add(item.id);
      if (requested.length == shows.length) allStarted.complete();
      return null;
    });
    final result = loader.load(enabled: true, shows: [], remainingShows: remaining.future, earlyShows: pages.stream);
    pages.add(shows.sublist(0, 10));
    pages.add(shows.sublist(10));
    try {
      await allStarted.future.timeout(const Duration(seconds: 2));
    } finally {
      remaining.complete(shows);
      await pages.close();
      await result;
    }
    expect(requested, shows.map((item) => item.id));
  });

  test('previously watched episodes resolve and deduplicate by server and show', () {
    final episode = MediaItem.plex(
      id: 'ep',
      kind: MediaKind.episode,
      serverId: 'server',
      grandparentId: 'series',
      grandparentTitle: 'Series',
    );
    final candidates = upcomingShowCandidates(
      source: UpcomingEpisodesSource.previouslyWatched,
      favorites: [show],
      watched: [
        episode,
        episode.copyWith(id: 'ep2'),
        episode.copyWith(serverId: 'other'),
      ],
    );
    expect(candidates.map((item) => item.globalKey), ['server:series', 'other:series']);
    expect(candidates.every((item) => item.kind == MediaKind.show), isTrue);
    expect(upcomingShowCandidates(source: UpcomingEpisodesSource.favorites, favorites: [show], watched: [episode]), [
      show,
    ]);
    final both = upcomingShowCandidates(
      source: UpcomingEpisodesSource.both,
      favorites: [
        show,
        show.copyWith(id: 'series', serverId: 'server'),
      ],
      watched: [episode],
    );
    expect(both.map((item) => item.globalKey), [show.globalKey, 'server:series']);
  });

  test('watched favorites require progress on the same server and show', () {
    final direct = show.copyWith(id: 'direct', viewCount: 1);
    final episode = MediaItem.plex(id: 'ep', kind: MediaKind.episode, serverId: 'server', grandparentId: 'show');
    final result = upcomingShowCandidates(
      source: UpcomingEpisodesSource.watchedFavorites,
      favorites: [
        show,
        direct,
        show.copyWith(id: 'unwatched'),
        show.copyWith(id: 'other-server', serverId: 'server'),
      ],
      watched: [
        episode,
        episode.copyWith(grandparentId: 'other-server', serverId: 'other'),
        show.copyWith(id: 'not-favorite'),
      ],
    );
    expect(result.map((item) => item.globalKey), ['server:show', 'server:direct']);
  });

  test('reuses a cached schedule without requesting it again', () async {
    var calls = 0;
    final loader = UpcomingEpisodesLoader(
      now: () => DateTime(2026, 1, 1),
      fetchSchedule: (_) async {
        calls++;
        return (
          ids: const ExternalIds(imdb: 'tt1'),
          schedule: ShowSchedule(episodes: [ScheduledEpisode(season: 1, number: 1, released: DateTime(2026, 1, 2))]),
        );
      },
    );
    expect(await loader.load(enabled: true, shows: [show]), hasLength(1));
    expect(await loader.load(enabled: true, shows: [show]), hasLength(1));
    expect(calls, 1);
    expect(await loader.load(enabled: false, shows: [show]), isEmpty);
    expect(calls, 1);
  });

  test('publishes an available show even if the first request is slow, then stops on cancellation', () async {
    final pending = Completer<UpcomingShowSchedule?>();
    final updates = <List<MediaItem>>[];
    final loader = UpcomingEpisodesLoader(
      now: () => DateTime(2026, 1, 1),
      fetchSchedule: (item) async {
        if (item.id == show.id) return pending.future;
        return (
          ids: const ExternalIds(imdb: 'tt1'),
          schedule: ShowSchedule(episodes: [ScheduledEpisode(season: 1, number: 1, released: DateTime(2026, 1, 3))]),
        );
      },
    );
    final result = loader.load(
      enabled: true,
      shows: [
        show,
        show.copyWith(id: 'second'),
      ],
      onProgress: updates.add,
    );
    await Future<void>.delayed(Duration.zero);
    expect(updates.single.single.parentId, 'second');
    loader.cancel();
    pending.complete((
      ids: const ExternalIds(imdb: 'tt2'),
      schedule: ShowSchedule(episodes: [ScheduledEpisode(season: 1, number: 2, released: DateTime(2026, 1, 2))]),
    ));
    expect(await result, isEmpty);
    expect(updates, hasLength(1));
  });

  test('a faster duplicate may appear early but the preferred server copy wins', () async {
    final pending = Completer<UpcomingShowSchedule?>();
    final schedule = (
      ids: const ExternalIds(imdb: 'tt1'),
      schedule: ShowSchedule(episodes: [ScheduledEpisode(season: 1, number: 1, released: DateTime(2026, 1, 2))]),
    );
    final updates = <List<MediaItem>>[];
    final loader = UpcomingEpisodesLoader(
      now: () => DateTime(2026, 1, 1),
      fetchSchedule: (item) async => item.serverId == show.serverId ? pending.future : schedule,
    );
    final result = loader.load(
      enabled: true,
      shows: [
        show,
        show.copyWith(serverId: 'other'),
      ],
      onProgress: updates.add,
    );
    await Future<void>.delayed(Duration.zero);
    expect(updates.single.single.serverId, 'other');
    pending.complete(schedule);
    expect((await result).single.serverId, 'server');
    expect(updates.last.single.serverId, 'server');
  });

  test('reading a cached schedule does not extend its expiry', () async {
    var now = DateTime(2026, 1, 1);
    var calls = 0;
    final loader = UpcomingEpisodesLoader(
      now: () => now,
      fetchSchedule: (_) async {
        calls++;
        return (
          ids: const ExternalIds(imdb: 'tt1'),
          schedule: ShowSchedule(episodes: [ScheduledEpisode(season: 1, number: 1, released: DateTime(2026, 1, 3))]),
        );
      },
    );
    await loader.load(enabled: true, shows: [show]);
    now = now.add(UpcomingEpisodesLoader.cacheLifetime - const Duration(hours: 1));
    await loader.load(enabled: true, shows: [show]);
    expect(calls, 1);
    now = now.add(const Duration(hours: 2));
    await loader.load(enabled: true, shows: [show]);
    expect(calls, 2);
  });

  test('a library ID can link copies from different schedule providers', () async {
    final loader = UpcomingEpisodesLoader(
      now: () => DateTime(2026, 1, 1),
      fetchSchedule: (item) async => (
        ids: item.id == 'copy' ? const ExternalIds(imdb: 'tt100') : const ExternalIds(tmdb: 42),
        schedule: ShowSchedule(episodes: [ScheduledEpisode(season: 1, number: 1, released: DateTime(2026, 1, 2))]),
      ),
    );
    final rows = await loader.load(enabled: true, shows: [
      show.copyWith(raw: {'Guid': [{'id': 'imdb://tt100'}]}),
      show.copyWith(id: 'copy'),
    ]);
    expect(rows, hasLength(1));
  });

  test('disjoint provider copies share one double-release poster without merging remakes', () async {
    final loader = UpcomingEpisodesLoader(
      now: () => DateTime(2026, 12, 14),
      fetchSchedule: (item) async => (
        ids: item.id == 'copy' ? const ExternalIds(tmdb: 42) : const ExternalIds(),
        schedule: ShowSchedule(episodes: [
          for (final n in item.id == 'partial' ? [4] : [3, 4])
            ScheduledEpisode(season: 6, number: n, released: DateTime(2026, 12, 15)),
        ]),
      ),
    );
    final series = show.copyWith(title: 'Only Murders in the Building', year: 2021);
    final result = await loader.load(enabled: true, shows: [
      series, series.copyWith(id: 'copy', serverId: 'other'), series.copyWith(id: 'partial'),
      series.copyWith(id: 'remake', year: 2024),
    ]);
    expect(result.map((row) => row.parentId), unorderedEquals(['show', 'remake']));
    expect(HomeLayout().visibleUpcoming(result), hasLength(2));
    final first = result.firstWhere((row) => row.parentId == 'show');
    expect(first.raw!['upcomingIdentityKeys'], contains('tmdb:42'));
    expect(first.raw!['upcomingEpisodes'], hasLength(2));
  });

  test('Home shows a repeated S6 E3–E4 batch once despite conflicting provider keys', () async {
    final loader = UpcomingEpisodesLoader(
      now: () => DateTime(2026, 12, 14),
      fetchSchedule: (item) async => (
        ids: ExternalIds(imdb: 'tt${item.id}'),
        schedule: ShowSchedule(episodes: [
          for (final n in [3, 4]) ScheduledEpisode(season: 6, number: n, released: DateTime(2026, 12, 15)),
        ]),
      ),
    );
    final series = show.copyWith(title: 'Only Murders in the Building', year: 2021);
    final rows = await loader.load(enabled: true, shows: [
      series.copyWith(id: '1'), show.copyWith(id: '2', title: 'CIA'), series.copyWith(id: '3'),
    ]);
    expect(rows, hasLength(3));
    final visible = HomeLayout().visibleUpcoming(rows);
    expect(visible.map((row) => row.parentId), ['1', '2']);
    expect(visible.first.raw!['upcomingEpisodes'], hasLength(2));
    expect(visible.first.raw!['upcomingIdentityKeys'], contains('imdb:tt3'));
  });

  test('deduplicates copies and groups every same-day episode onto one poster', () async {
    final schedule = ShowSchedule(
      episodes: [
        ScheduledEpisode(season: 3, number: 6, released: DateTime(2026, 1, 2, 12)),
        ScheduledEpisode(season: 3, number: 5, released: DateTime(2026, 1, 2, 12)),
        ScheduledEpisode(season: 3, number: 5, released: DateTime(2026, 1, 2, 12)),
        ScheduledEpisode(season: 3, number: 7, released: DateTime(2026, 1, 9)),
      ],
    );
    final loader = UpcomingEpisodesLoader(
      now: () => DateTime(2026, 1, 1),
      fetchSchedule: (item) async => (
        ids: switch (item.id) {
          'different' => const ExternalIds(imdb: 'tt2'),
          'copy' => const ExternalIds(tmdb: 42),
          _ => const ExternalIds(imdb: 'tt1', tmdb: 42),
        },
        schedule: schedule,
      ),
    );
    final updates = <List<MediaItem>>[];
    final result = await loader.load(
      enabled: true,
      shows: [
        show,
        show.copyWith(id: 'copy', serverId: 'other'),
        show.copyWith(id: 'different'),
      ],
      onProgress: updates.add,
    );
    expect(result.map((item) => item.parentId), unorderedEquals(['show', 'different']));
    for (final item in result) {
      final episodes = item.raw!['upcomingEpisodes'] as List<ScheduledEpisode>;
      expect(episodes.map((episode) => episode.number), [5, 6]);
    }
    expect(updates.last, hasLength(2));
  });

  test('a release today does not hide episodes airing tomorrow', () async {
    final loader = UpcomingEpisodesLoader(
      now: () => DateTime(2026, 11, 17, 20),
      fetchSchedule: (_) async => (
        ids: const ExternalIds(imdb: 'tt1'),
        schedule: ShowSchedule(
          episodes: [
            ScheduledEpisode(season: 1, number: 1, released: DateTime(2026, 11, 17)),
            ScheduledEpisode(season: 1, number: 2, released: DateTime(2026, 11, 18)),
            ScheduledEpisode(season: 1, number: 3, released: DateTime(2026, 11, 19)),
          ],
        ),
      ),
    );
    expect((await loader.load(enabled: true, shows: [show])).map((item) => item.index), [1, 2]);
  });

  test('removing watched episodes shrinks a same-day group and advances to the next release', () async {
    final today = DateTime(2026, 11, 17);
    final first = MediaItem.plex(
      id: 'one', kind: MediaKind.episode, grandparentId: show.id, serverId: show.serverId,
      parentIndex: 1, index: 1, viewCount: 1,
    );
    final second = first.copyWith(id: 'two', index: 2, viewCount: 0);
    final loader = UpcomingEpisodesLoader(
      now: () => today,
      fetchSchedule: (_) async => (
        ids: const ExternalIds(imdb: 'tt1'),
        schedule: ShowSchedule(episodes: [
          ScheduledEpisode(season: 1, number: 1, released: today),
          ScheduledEpisode(season: 1, number: 2, released: today),
          ScheduledEpisode(season: 1, number: 3, released: DateTime(2026, 11, 21)),
        ]),
      ),
    );
    final results = await loader.load(
      enabled: true, shows: [show],
      readLibraryEpisodes: (_, _) async => [first, second],
    );
    expect(results.single.index, 2);
    expect(results.single.raw?['upcomingEpisodes'], isNull);
    loader.rememberEpisodeChange(second.withWatchedFlag(true));
    expect(loader.refreshWatchState()!.single.index, 3);
    loader.rememberEpisodeChange(first.withWatchedFlag(false));
    expect(loader.refreshWatchState()!.single.index, 1);
  });

  test('watching a same-day release updates both the displayed snapshot and the in-flight refresh', () async {
    final now = DateTime(2026, 12, 8);
    final main = show.copyWith(guid: 'plex://show/shared');
    final copy = main.copyWith(id: 'copy');
    final loader = UpcomingEpisodesLoader(
      now: () => now,
      fetchSchedule: (_) async => (
        ids: const ExternalIds(imdb: 'tt1'),
        schedule: ShowSchedule(episodes: [
          ScheduledEpisode(season: 6, number: 1, released: now),
          ScheduledEpisode(season: 6, number: 2, released: now),
        ]),
      ),
    );
    final first = MediaItem.plex(
      id: 'first', kind: MediaKind.episode, grandparentId: show.id, serverId: show.serverId,
      parentIndex: 6, index: 1, viewCount: 0,
    );
    final second = first.copyWith(id: 'second', index: 2);
    Future<List<MediaItem>> readEpisodes(MediaItem _, List<ScheduledEpisode> _) async => [first, second];
    await loader.load(enabled: true, shows: [main, copy], readLibraryEpisodes: readEpisodes);
    final pending = Completer<List<MediaItem>>();
    final episodeCheck = Completer<List<MediaItem>>();
    final progress = Completer<void>();
    final refresh = loader.load(
      enabled: true,
      shows: [main, copy],
      remainingShows: pending.future,
      readLibraryEpisodes: (_, _) => episodeCheck.future,
      onProgress: (_) {
        if (!progress.isCompleted) progress.complete();
      },
    );
    try {
      loader.rememberEpisodeChange(first.copyWith(id: 'first-in-copy', grandparentId: copy.id).withWatchedFlag(true));
      expect(loader.refreshWatchState()!.single.index, 2);
      episodeCheck.complete([first, second]);
      await progress.future;
      loader.rememberEpisodeChange(second.withWatchedFlag(true));
      expect(loader.refreshWatchState(), isEmpty);
    } finally {
      if (!episodeCheck.isCompleted) episodeCheck.complete([first, second]);
      pending.complete([main, copy]);
    }
    expect(await refresh, isEmpty);
  });

  test('release days stay in calendar order across shows', () async {
    final loader = UpcomingEpisodesLoader(
      now: () => DateTime(2026, 11, 17, 20),
      fetchSchedule: (item) async => (
        ids: const ExternalIds(),
        schedule: ShowSchedule(
          episodes: [
            if (item.id == 'later')
              ScheduledEpisode(season: 1, number: 1, released: DateTime(2026, 11, 20))
            else ...[
              ScheduledEpisode(season: 1, number: 1, released: DateTime(2026, 11, 17)),
              ScheduledEpisode(season: 1, number: 2, released: DateTime(2026, 11, 18)),
            ],
          ],
        ),
      ),
    );
    final items = await loader.load(
      enabled: true,
      shows: [
        show.copyWith(id: 'later'),
        show,
      ],
    );
    expect(items.map((item) => (item.parentId, item.index)), [('show', 1), ('show', 2), ('later', 1)]);
  });

  test('all-show candidates include each library before filling the bounded sample', () {
    final first = [for (var i = 0; i < 90; i++) show.copyWith(id: 'a$i')];
    final second = [for (var i = 0; i < 90; i++) show.copyWith(id: 'b$i')];
    final candidates = interleaveUpcomingLibraries([first, second]);
    expect(candidates, hasLength(180));
    expect(candidates.take(4).map((item) => item.id), ['a0', 'b0', 'a1', 'b1']);
    final recent = interleaveUpcomingLibraries([first, second], recency: {first.last.globalKey: 10});
    expect(recent, hasLength(180));
    expect(recent.take(3).map((item) => item.id), ['a89', 'a0', 'b0']);
  });

  test('verified duplicate copies do not use slots in the 90-show scan', () async {
    final anchor = show.copyWith(
      raw: {
        'Guid': [
          {'id': 'imdb://tt100'},
        ],
      },
    );
    final copies = [for (var i = 0; i < 100; i++) anchor.copyWith(id: 'copy-$i')];
    final chicago = show.copyWith(id: 'chicago');
    final found = interleaveUpcomingLibraries([
      [...copies, chicago],
    ]);
    expect(found.map((item) => item.id), ['copy-0', 'chicago']);
    final calls = <String>[];
    final loader = UpcomingEpisodesLoader(
      fetchSchedule: (show) async {
        calls.add(show.id);
        return null;
      },
    );
    await loader.load(enabled: true, shows: [...copies, chicago]);
    expect(calls, ['copy-0', 'chicago']);
  });
}
