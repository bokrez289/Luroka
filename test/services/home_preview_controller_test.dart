import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/media/ids.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_rating.dart';
import 'package:luroka/media/media_server_client.dart';
import 'package:luroka/media/title_copies.dart';
import 'package:luroka/services/home_preview_controller.dart';
import 'package:luroka/services/kids_profile_service.dart';
import 'package:luroka/utils/media_server_http_client.dart';
import '../test_helpers/prefs.dart';

class _Client extends Fake implements MediaServerClient {
  _Client(this.id);
  final String id;
  final requests = <String>[];
  final replies = <Completer<MediaItem?>>[];
  @override
  ServerId get serverId => ServerId(id);
  @override
  Future<MediaItem?> fetchItem(String id) {
    requests.add(id);
    final reply = Completer<MediaItem?>();
    replies.add(reply);
    return reply.future;
  }
}

class _PreviewClient extends _Client implements PreviewMetadataClient {
  _PreviewClient(super.id);
  final aborts = <AbortController>[];
  @override
  Future<MediaItem?> fetchPreviewItem(String id, {required AbortController abort}) {
    aborts.add(abort);
    return Future.any([fetchItem(id), abort.trigger.then<MediaItem?>((_) => null)]);
  }
}

class _BackdropClient extends _Client implements PreviewBackdropClient {
  _BackdropClient(super.id);
  final artRequests = <(String, AbortController, Completer<List<String>>)>[];

  @override
  Future<List<String>> fetchPreviewBackdropPaths(String id, {required AbortController abort}) {
    final reply = Completer<List<String>>();
    artRequests.add((id, abort, reply));
    return reply.future;
  }
}

MediaItem item(String id, {String server = 'server', String? summary}) => MediaItem(
  id: id,
  backend: MediaBackend.plex,
  kind: MediaKind.movie,
  title: id,
  serverId: server,
  summary: summary,
  durationMs: 7200000,
);

void main() {
  test(
    'Emby shows the synopsis while IMDb uses the preview identity',
    () => fakeAsync((clock) {
      final client = _PreviewClient('server');
      final rating = Completer<MediaRatingSource?>();
      String? imdb;
      final controller = HomePreviewController(
        resolveClient: (_) => client,
        lookupImdb: (row, _, _) {
          imdb = libraryItemExternalIds(row).imdb;
          return rating.future;
        },
      );
      final movie = MediaItem(id: 'movie', kind: MediaKind.movie, backend: MediaBackend.emby, serverId: 'server');
      controller.select(movie, rowTitle: 'Movies');
      clock.elapse(const Duration(milliseconds: 300));
      client.replies.single.complete(
        movie.copyWith(
          summary: 'Plot',
          raw: {
            'ProviderIds': {'Imdb': 'tt1234567'},
          },
        ),
      );
      clock.flushMicrotasks();
      expect(imdb, 'tt1234567');
      expect(controller.value!.item.summary, 'Plot');
      rating.complete(const MediaRatingSource(source: 'imdb', value: 8.5));
      clock.flushMicrotasks();
      expect(controller.value!.item.ratings!.single.value, 8.5);
      controller.dispose();
    }),
  );

  test(
    'upcoming previews request the real series and preserve the release identity',
    () => fakeAsync((clock) {
      final client = _Client('server');
      final controller = HomePreviewController(resolveClient: (_) => client);
      const show = MediaItem.plex(id: 'series', kind: MediaKind.show, title: 'Series', serverId: 'server');
      const release = MediaItem.plex(
        id: 'upcoming:series:2026',
        kind: MediaKind.episode,
        title: 'Pilot',
        serverId: 'server',
        raw: {'upcomingShow': show},
      );
      controller.select(release, rowTitle: 'Upcoming');
      clock.elapse(const Duration(milliseconds: 300));
      expect(client.requests, ['series']);
      client.replies.single.complete(show.copyWith(summary: 'Premise'));
      clock.flushMicrotasks();
      expect(controller.value!.item.id, release.id);
      expect(controller.value!.item.summary, 'Premise');
      controller.dispose();
    }),
  );

  test(
    'TV Home switches art early and shows server backdrops before IMDb completes',
    () => fakeAsync((clock) {
      final client = _Client('server');
      final rating = Completer<MediaRatingSource?>();
      final controller = HomePreviewController(
        resolveClient: (_) => client,
        preferBackdrops: true,
        lookupImdb: (_, _, _) => rating.future,
      );
      controller.select(item('a'), rowTitle: 'Movies');
      controller.select(item('b'), rowTitle: 'Movies');
      clock.elapse(const Duration(milliseconds: 40));
      controller.select(item('c'), rowTitle: 'Movies');
      clock.elapse(const Duration(milliseconds: 40));
      expect(controller.value!.artwork.id, 'a');
      clock.elapse(const Duration(milliseconds: 40));
      expect(controller.value!.artwork.id, 'c');
      expect(client.requests, isEmpty);
      clock.elapse(const Duration(milliseconds: 140));
      expect(client.requests, ['c']);
      client.replies.single.complete(item('c').copyWith(artPath: '/wide'));
      clock.flushMicrotasks();
      expect(controller.value!.artwork.artPath, '/wide');
      controller.select(item('d'), rowTitle: 'Movies');
      controller.setActive(false);
      rating.complete(null);
      clock.elapse(const Duration(seconds: 1));
      expect(controller.value!.item.id, 'd');
      expect(controller.value!.artwork.id, 'c');
      expect(client.requests, ['c']);
      controller.dispose();
    }),
  );

  test(
    'studio samples wait for settled focus and discard late results from a different studio',
    () => fakeAsync((clock) {
      final requests = <(String, Completer<List<MediaItem>>)>[];
      final controller = HomePreviewController(
        resolveClient: (_) => null,
        lookupStudio: (key, abort) {
          final response = Completer<List<MediaItem>>();
          requests.add((key, response));
          return response.future;
        },
      );
      MediaItem studio(String key) => item(key).copyWith(kind: MediaKind.collection, raw: {'customStudio': key});
      controller.select(studio('Disney+'), rowTitle: 'Studios');
      clock.elapse(const Duration(milliseconds: 100));
      expect(requests, isEmpty);
      controller.select(studio('Netflix'), rowTitle: 'Studios');
      clock.elapse(const Duration(milliseconds: 220));
      controller.select(studio('Prime Video'), rowTitle: 'Studios');
      clock.elapse(const Duration(milliseconds: 220));
      expect(requests.map((request) => request.$1), ['Netflix', 'Prime Video']);
      requests.first.$2.complete([item('Netflix title')]);
      requests.last.$2.complete([item('Prime title')]);
      clock.flushMicrotasks();
      expect(controller.value!.item.id, 'Prime Video');
      expect(controller.value!.studioTitles.single.id, 'Prime title');
      controller.dispose();
    }),
  );

  test(
    'catalog artwork is only requested after server alternatives are exhausted',
    () => fakeAsync((clock) {
      final client = _BackdropClient('server');
      final catalogRequests = <(String, MediaKind)>[];
      final controller = HomePreviewController(
        resolveClient: (_) => client,
        lookupCatalogBackdrop: (_, id, kind, isCurrent) async {
          expect(isCurrent(), isTrue);
          catalogRequests.add((id, kind));
          return 'https://images.metahub.space/wide';
        },
      );
      final movie = item('movie', summary: 'Movie');
      controller.select(movie, rowTitle: 'Recent');
      unawaited(controller.loadBackdropAlternatives(movie));
      client.artRequests.single.$3.complete(['/server-backdrop']);
      clock.flushMicrotasks();
      expect(controller.value!.artwork.resolvedBackdropPaths, ['/server-backdrop']);
      expect(catalogRequests, isEmpty);

      unawaited(controller.loadBackdropAlternatives(movie));
      clock.flushMicrotasks();
      expect(catalogRequests, [('movie', MediaKind.movie)]);
      expect(controller.value!.artwork.resolvedBackdropPaths, [
        '/server-backdrop',
        'https://images.metahub.space/wide',
      ]);
      unawaited(controller.loadBackdropAlternatives(movie));
      clock.flushMicrotasks();
      expect(catalogRequests, hasLength(1));
      expect(client.artRequests, hasLength(1));
      controller.dispose();
    }),
  );

  test(
    'alternative backdrops use the episode series and discard replies after focus changes',
    () => fakeAsync((clock) {
      final client = _BackdropClient('server');
      final controller = HomePreviewController(resolveClient: (_) => client);
      const episode = MediaItem.plex(
        id: 'episode',
        kind: MediaKind.episode,
        title: 'Episode',
        serverId: 'server',
        grandparentId: 'series',
        grandparentArtPath: '/primary',
        thumbPath: '/spoiler',
      );
      final movie = item('movie', summary: 'Movie');
      controller.select(episode, rowTitle: 'Recent');
      unawaited(controller.loadBackdropAlternatives(episode));
      final (id, abort, reply) = client.artRequests.single;
      expect(id, 'series');
      controller.select(movie, rowTitle: 'Recent');
      expect(abort.isAborted, isTrue);
      reply.complete(['/stale']);
      clock.flushMicrotasks();
      expect(controller.value!.item.id, 'movie');

      controller.select(episode, rowTitle: 'Recent');
      unawaited(controller.loadBackdropAlternatives(episode));
      client.artRequests.last.$3.complete(['/wide']);
      clock.flushMicrotasks();
      expect(controller.value!.artwork.resolvedGrandparentBackdropPaths, ['/primary', '/wide']);
      expect(controller.value!.item.resolvedGrandparentBackdropPaths, ['/primary']);
      controller.dispose();
    }),
  );

  test('TV browse hydrates a missing movie logo once even when the synopsis and runtime are present', () {
    fakeAsync((clock) {
      final client = _Client('server');
      final controller = HomePreviewController(resolveClient: (_) => client, includeMovieLogo: true);
      final movie = item('movie', summary: 'Full synopsis').copyWith(clearLogoPath: '');
      controller.select(movie, rowTitle: 'Movies');
      clock.elapse(const Duration(milliseconds: 220));
      expect(client.requests, ['movie']);
      client.replies.single.complete(movie.copyWith(clearLogoPath: '/movie/logo'));
      clock.flushMicrotasks();
      expect(controller.value!.item.clearLogoPath, '/movie/logo');
      controller.clear();
      controller.select(movie, rowTitle: 'Movies');
      clock.elapse(const Duration(milliseconds: 220));
      expect(controller.value!.item.clearLogoPath, '/movie/logo');
      expect(client.requests, ['movie']);
      controller.dispose();
    });
  });

  test(
    'Home prefers a resolved IMDb rating while retaining server-score provenance',
    () => fakeAsync((clock) {
      final client = _Client('server');
      final requested = <String>[];
      final controller = HomePreviewController(
        resolveClient: (_) => client,
        includeShowMetadata: true,
        lookupImdb: (item, _, current) async {
          requested.add(item.id);
          return const MediaRatingSource(source: 'imdb', value: 7.6);
        },
      );
      final episode = MediaItem.plex(
        id: 'ep',
        kind: MediaKind.episode,
        serverId: 'server',
        grandparentId: 'show',
        grandparentTitle: 'Show',
        ratings: const [MediaRatingSource(source: 'audience', value: 8)],
      );
      controller.select(episode, rowTitle: 'Continue Watching');
      clock.elapse(const Duration(milliseconds: 220));
      client.replies.single.complete(episode.copyWith(genres: ['Drama']));
      clock.flushMicrotasks();
      expect(requested, ['show']);
      expect(controller.value!.item.ratings!.map((rating) => rating.source), ['imdb', 'audience']);
      controller.dispose();
    }),
  );

  test(
    'a late IMDb reply cannot replace a newer Home selection',
    () => fakeAsync((clock) {
      final client = _Client('server');
      final rating = Completer<MediaRatingSource?>();
      final controller = HomePreviewController(resolveClient: (_) => client, lookupImdb: (_, _, _) => rating.future);
      controller.select(item('a'), rowTitle: 'Movies');
      clock.elapse(const Duration(milliseconds: 220));
      client.replies.single.complete(item('a', summary: 'A'));
      clock.flushMicrotasks();
      controller.select(item('b'), rowTitle: 'Movies');
      rating.complete(const MediaRatingSource(source: 'imdb', value: 8.5));
      clock.flushMicrotasks();
      expect(controller.value!.item.id, 'b');
      expect(controller.value!.item.ratings, isNull);
      controller.dispose();
    }),
  );

  test(
    'Home enriches an episode from its series without losing playback identity',
    () => fakeAsync((clock) {
      final client = _Client('server');
      final controller = HomePreviewController(resolveClient: (_) => client, includeShowMetadata: true);
      final episode = MediaItem.plex(
        id: 'episode',
        kind: MediaKind.episode,
        title: 'Episode',
        serverId: 'server',
        grandparentId: 'series',
        grandparentTitle: 'Series',
        parentIndex: 1,
        index: 2,
        summary: 'Episode synopsis',
        durationMs: 3600000,
        viewOffsetMs: 5000,
      );
      controller.select(episode, rowTitle: 'Continue Watching', usesContinueWatchingAction: true);
      clock.elapse(const Duration(milliseconds: 220));
      expect(client.requests, ['episode']);
      client.replies[0].complete(episode);
      clock.flushMicrotasks();
      expect(client.requests, ['episode', 'series']);
      client.replies[1].complete(
        MediaItem.plex(
          id: 'series',
          kind: MediaKind.show,
          title: 'Series',
          serverId: 'server',
          genres: ['Drama'],
          directors: ['Director'],
          ratings: const [MediaRatingSource(source: 'imdb', value: 8.4)],
        ),
      );
      clock.flushMicrotasks();
      final result = controller.value!.item;
      expect(result.id, 'episode');
      expect(result.viewOffsetMs, 5000);
      expect(result.summary, 'Episode synopsis');
      expect(result.genres, ['Drama']);
      expect(result.directors, ['Director']);
      expect(result.ratings!.single.source, 'imdb');
      controller.dispose();
    }),
  );

  test(
    'preview deadline cancels the transport',
    () => fakeAsync((clock) {
      final client = _PreviewClient('server');
      final controller = HomePreviewController(
        resolveClient: (_) => client,
        requestTimeout: const Duration(seconds: 1),
      );
      controller.select(item('a'), rowTitle: 'Movies');
      clock.elapse(const Duration(milliseconds: 220));
      clock.elapse(const Duration(seconds: 1));
      expect(client.aborts.single.isAborted, isTrue);
      expect(controller.value!.item.id, 'a');
      controller.dispose();
      clock.flushMicrotasks();
    }),
  );
  test(
    'new selection cancels preview transport and starts the settled successor',
    () => fakeAsync((clock) {
      final client = _PreviewClient('server');
      final controller = HomePreviewController(resolveClient: (_) => client);
      controller.select(item('a'), rowTitle: 'Movies');
      clock.elapse(const Duration(milliseconds: 220));
      controller.select(item('b'), rowTitle: 'Movies');
      expect(client.aborts.first.isAborted, isTrue);
      clock.elapse(const Duration(milliseconds: 220));
      expect(client.requests, ['a', 'b']);
      controller.dispose();
      expect(client.aborts.last.isAborted, isTrue);
      clock.flushMicrotasks();
    }),
  );
  test('kids previews remove a stale safe hero when fresh metadata is mature', () async {
    resetSharedPreferencesForTest();
    final kids = KidsProfileService.instance;
    kids.resetForTesting();
    addTearDown(kids.resetForTesting);
    await kids.initialize();
    await kids.setParentPin('1234');
    await kids.setChild('child', parentId: 'adult', maxAge: 7);
    kids.selectProfile('child');
    fakeAsync((clock) {
      final client = _Client('server');
      final controller = HomePreviewController(resolveClient: (_) => client);
      final stale = item('movie').copyWith(contentRating: 'G');
      controller.select(stale, rowTitle: 'Movies');
      clock.elapse(const Duration(milliseconds: 220));
      client.replies.single.complete(stale.copyWith(contentRating: 'R'));
      clock.flushMicrotasks();
      expect(controller.value, isNull);
      controller.select(stale, rowTitle: 'Movies');
      expect(controller.value, isNull);
      controller.dispose();
    });
  });
  test(
    'studio previews hydrate attributed ratings even with an existing synopsis and runtime',
    () => fakeAsync((clock) {
      final client = _Client('server');
      final controller = HomePreviewController(resolveClient: (_) => client, includeRatings: true);
      final source = item('studio', summary: 'Already present').copyWith(viewOffsetMs: 1234);
      controller.select(source, rowTitle: 'Studio');
      clock.elapse(const Duration(milliseconds: 220));
      expect(client.requests, ['studio']);
      client.replies.single.complete(
        source.copyWith(
          year: 2025,
          rating: 8.3,
          viewOffsetMs: 0,
          ratings: const [MediaRatingSource(source: 'imdb', value: 8.3)],
        ),
      );
      clock.flushMicrotasks();
      expect(controller.value!.item.ratings!.single.source, 'imdb');
      expect(controller.value!.item.ratings!.single.value, 8.3);
      expect(controller.value!.item.year, 2025);
      expect(controller.value!.item.viewOffsetMs, 1234);
      controller.select(source, rowTitle: 'Studio');
      clock.elapse(const Duration(seconds: 1));
      expect(client.requests, ['studio']);
      expect(controller.value!.item.ratings!.single.source, 'imdb');
      controller.dispose();
    }),
  );

  test(
    'an episode with a synopsis still hydrates missing season/episode identity',
    () => fakeAsync((clock) {
      final client = _Client('server');
      final controller = HomePreviewController(resolveClient: (_) => client);
      final episode = MediaItem(
        id: 'episode',
        backend: MediaBackend.plex,
        kind: MediaKind.episode,
        title: 'Episode title',
        summary: 'Already present',
        serverId: 'server',
      ).copyWith(viewOffsetMs: 90000);
      controller.select(episode, rowTitle: 'Continue Watching');
      clock.elapse(const Duration(milliseconds: 220));
      expect(client.requests, ['episode']);
      client.replies.single.complete(
        episode.copyWith(parentIndex: 2, index: 4, grandparentTitle: 'Series', durationMs: 2700000),
      );
      clock.flushMicrotasks();
      expect(controller.value!.item.parentIndex, 2);
      expect(controller.value!.item.index, 4);
      expect(controller.value!.item.grandparentTitle, 'Series');
      expect(controller.value!.item.viewOffsetMs, 90000);
      controller.dispose();
    }),
  );

  test(
    'text updates immediately; artwork and metadata wait for settled focus',
    () => fakeAsync((clock) {
      final client = _Client('server');
      final controller = HomePreviewController(resolveClient: (_) => client);
      controller.select(item('a'), rowTitle: 'Movies');
      controller.select(item('b'), rowTitle: 'Movies');
      controller.select(item('c'), rowTitle: 'Movies');
      expect(controller.value!.item.id, 'c');
      expect(controller.value!.artwork.id, 'a');
      clock.elapse(const Duration(milliseconds: 219));
      expect(client.requests, isEmpty);
      clock.elapse(const Duration(milliseconds: 1));
      expect(client.requests, ['c']);
      expect(controller.value!.artwork.id, 'c');
      client.replies.single.complete(item('c', summary: 'A full synopsis'));
      clock.flushMicrotasks();
      expect(controller.value!.item.summary, 'A full synopsis');
      controller.dispose();
    }),
  );

  test(
    'one outstanding fetch; an old reply never overwrites a newer episode/movie selection',
    () => fakeAsync((clock) {
      final client = _Client('server');
      final controller = HomePreviewController(resolveClient: (_) => client);
      controller.select(item('a'), rowTitle: 'Movies');
      clock.elapse(const Duration(milliseconds: 220));
      controller.select(item('b'), rowTitle: 'Continue Watching');
      clock.elapse(const Duration(milliseconds: 220));
      expect(client.requests, ['a']);
      client.replies[0].complete(item('a', summary: 'Old description'));
      clock.flushMicrotasks();
      expect(controller.value!.item.id, 'b');
      expect(controller.value!.item.summary, isNull);
      expect(client.requests, ['a', 'b']);
      client.replies[1].complete(item('b', summary: 'Current description'));
      clock.flushMicrotasks();
      expect(controller.value!.item.summary, 'Current description');
      controller.dispose();
    }),
  );

  test(
    'cached descriptive metadata cannot resurrect old progress, and cache is server qualified',
    () => fakeAsync((clock) {
      final a = _Client('a');
      final b = _Client('b');
      final controller = HomePreviewController(resolveClient: (item) => item.serverId == 'a' ? a : b);
      controller.select(item('same', server: 'a'), rowTitle: 'Movies');
      clock.elapse(const Duration(milliseconds: 220));
      a.replies.single.complete(item('same', server: 'a', summary: 'Server A').copyWith(viewOffsetMs: 0));
      clock.flushMicrotasks();
      controller.select(item('same', server: 'b'), rowTitle: 'Movies');
      clock.elapse(const Duration(milliseconds: 220));
      expect(controller.value!.item.summary, isNull);
      b.replies.single.complete(item('same', server: 'b', summary: 'Server B'));
      clock.flushMicrotasks();
      controller.select(item('same', server: 'a').copyWith(viewOffsetMs: 12345), rowTitle: 'Movies');
      expect(controller.value!.item.summary, 'Server A');
      expect(controller.value!.item.viewOffsetMs, 12345);
      clock.elapse(const Duration(milliseconds: 220));
      expect(a.requests, ['same']);
      controller.dispose();
    }),
  );

  test(
    'existing summaries require no request; hidden or disposed Home does no new work',
    () => fakeAsync((clock) {
      final client = _Client('server');
      final controller = HomePreviewController(resolveClient: (_) => client);
      controller.select(item('full', summary: 'Already present'), rowTitle: 'Movies');
      clock.elapse(const Duration(milliseconds: 220));
      expect(client.requests, isEmpty);
      controller.select(item('missing'), rowTitle: 'Movies');
      controller.setActive(false);
      clock.elapse(const Duration(seconds: 1));
      expect(client.requests, isEmpty);
      controller.setActive(true);
      clock.elapse(const Duration(milliseconds: 220));
      expect(client.requests, ['missing']);
      controller.dispose();
      client.replies.single.complete(item('missing', summary: 'Late reply'));
      clock.flushMicrotasks();
    }),
  );

  test(
    'an uncancellable request keeps the gate until it settles',
    () => fakeAsync((clock) {
      final client = _Client('server');
      final controller = HomePreviewController(
        resolveClient: (_) => client,
        requestTimeout: const Duration(seconds: 1),
      );
      controller.select(item('a'), rowTitle: 'Movies');
      clock.elapse(const Duration(milliseconds: 220));
      controller.select(item('b'), rowTitle: 'Movies');
      clock.elapse(const Duration(milliseconds: 220));
      clock.elapse(const Duration(seconds: 1));
      expect(client.requests, ['a']);
      client.replies[0].complete(item('a', summary: 'Too late'));
      clock.flushMicrotasks();
      expect(client.requests, ['a', 'b']);
      expect(controller.value!.item.id, 'b');
      client.replies[1].complete(item('b', summary: 'Current'));
      clock.flushMicrotasks();
      expect(controller.value!.item.summary, 'Current');
      controller.dispose();
    }),
  );

  test(
    'replies for the wrong server or item are ignored',
    () => fakeAsync((clock) {
      final client = _Client('server');
      final controller = HomePreviewController(resolveClient: (_) => client);
      controller.select(item('a'), rowTitle: 'Movies');
      clock.elapse(const Duration(milliseconds: 220));
      client.replies.single.complete(item('a', server: 'another', summary: 'Wrong server'));
      clock.flushMicrotasks();
      expect(controller.value!.item.summary, isNull);
      controller.dispose();
    }),
  );
}
