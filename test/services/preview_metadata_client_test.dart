import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:drift/native.dart';
import 'package:luroka/database/app_database.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_rating.dart';
import 'package:luroka/services/poster_ratings.dart';
import 'package:luroka/services/plex_api_cache.dart';
import 'package:luroka/services/jellyfin_api_cache.dart';
import 'package:luroka/utils/media_server_http_client.dart';

import '../test_helpers/backend_client_fixtures.dart';

void main() {
  setUp(() {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    PlexApiCache.initialize(db);
    JellyfinApiCache.initialize(db);
    addTearDown(db.close);
  });
  test('Emby previews request lightweight fields and full details still fetch separately', () async {
    final requests = <Uri>[];
    final client = testEmbyClient(
      handler: (request) async {
        requests.add(request.url);
        return http.Response(
          jsonEncode({'Id': '1', 'Name': 'Movie', 'Type': 'Movie', 'Overview': 'Summary'}),
          200,
          headers: {'content-type': 'application/json'},
        );
      },
    );
    addTearDown(client.close);
    final preview = await client.fetchPreviewItem('1', abort: AbortController());
    expect(preview?.summary, 'Summary');
    expect(requests.single.queryParameters['Fields'], isNot(contains('MediaSources')));
    expect(requests.single.queryParameters['Fields'], isNot(contains('Trickplay')));
    expect(requests.single.queryParameters['Fields'], contains('ProviderIds'));
    await client.fetchItem('1');
    expect(requests, hasLength(2));
    expect(requests.last.queryParameters['Fields'], contains('MediaSources'));
  });

  for (final hasId in [true, false]) {
    test('Emby batches visible posters and matches out-of-order scores (IMDb ID: $hasId)', () async {
      final requests = <Uri>[];
      final client = testEmbyClient(
        handler: (request) async {
          requests.add(request.url);
          return http.Response(
            jsonEncode({
              'Items': [
                {'Id': '2', 'Name': 'Second', 'Type': 'Movie', 'CommunityRating': 6.3},
                {
                  'Id': '1',
                  'Name': 'Movie',
                  'Type': 'Movie',
                  'CommunityRating': 7.1,
                  if (hasId) 'ProviderIds': {'Imdb': 'tt1234567'},
                },
              ],
            }),
            200,
            headers: {'content-type': 'application/json'},
          );
        },
      );
      addTearDown(client.close);
      final ratings = PosterRatings((item) async {
        expect(item.ids.imdb, 'tt1234567');
        return const [MediaRatingSource(source: 'imdb', value: 8.5)];
      }, () => true);
      final item = MediaItem(id: '1', kind: MediaKind.movie, backend: MediaBackend.emby, serverId: client.serverId);
      final other = item.copyWith(id: '2');
      await Future.wait([
        for (final movie in [item, other, item])
          ratings.load(movie, client, (row) => row.ratings?.firstOrNull, () => true, (_) {}),
      ]);
      final query = requests.single.queryParameters;
      expect(requests.single.path, '/Items');
      expect(query['Ids'], '1,2');
      expect(query['userId'], 'user-1');
      expect(query['Fields'], contains('ProviderIds'));
      expect(query['Fields'], isNot(contains('MediaSources')));
      expect(ratings.cached(item, client)?.value, hasId ? 8.5 : 7.1);
      expect(ratings.cached(other, client)?.value, 6.3);
    });
  }

  test('Emby poster batches ignore recycled cards and isolate accounts on one server', () async {
    final requests = <String>[];
    final ratings = PosterRatings((_) async => [], () => false);
    final movie = MediaItem(id: '1', kind: MediaKind.movie, backend: MediaBackend.emby, serverId: 'srv-1');
    final clients = [
      for (final user in ['a', 'b'])
        testEmbyClient(
          connection: testEmbyConnection(userId: user),
          handler: (request) async {
            final query = request.url.queryParameters;
            requests.add('${query['userId']}:${query['Ids']}');
            return http.Response(
              jsonEncode({
                'Items': [
                  {'Id': '1', 'Name': 'Movie', 'Type': 'Movie', 'CommunityRating': user == 'a' ? 6.1 : 7.3},
                ],
              }),
              200,
              headers: {'content-type': 'application/json'},
            );
          },
        ),
    ];
    for (final client in clients) {
      addTearDown(client.close);
    }
    var active = true;
    final pending = Future.wait([
      for (final client in clients) ratings.load(movie, client, (row) => row.ratings?.firstOrNull, () => true, (_) {}),
      ratings.load(movie.copyWith(id: '2'), clients.first, (_) => null, () => active, (_) => fail('stale')),
    ]);
    await Future<void>.delayed(const Duration(milliseconds: 105));
    active = false;
    await pending;
    expect(requests, unorderedEquals(['a:1', 'b:1']));
    expect(ratings.cached(movie, clients.first)?.value, 6.1);
    expect(ratings.cached(movie, clients.last)?.value, 7.3);
  });

  test('Plex previews disable extras and preserve server and library identity', () async {
    final requests = <Uri>[];
    final client = testPlexClient(
      handler: (request) async {
        requests.add(request.url);
        return http.Response(
          jsonEncode({
            'MediaContainer': {
              'librarySectionID': 7,
              'Metadata': [
                {'ratingKey': '1', 'type': 'movie', 'title': 'Movie', 'summary': 'Summary'},
              ],
            },
          }),
          200,
          headers: {'content-type': 'application/json'},
        );
      },
    );
    addTearDown(client.close);
    final preview = await client.fetchPreviewItem('1', abort: AbortController());
    expect(preview?.summary, 'Summary');
    expect(preview?.libraryId, '7');
    expect(preview?.serverId, 'server-1');
    expect(requests.single.queryParameters['includeExtras'], '0');
    expect(requests.single.queryParameters['includeOnDeck'], '0');
  });

  test('Plex preview alternatives use distinct server artwork paths and cap the fallback list', () async {
    final requests = <Uri>[];
    final client = testPlexClient(
      handler: (request) async {
        requests.add(request.url);
        return http.Response(
          jsonEncode({
            'MediaContainer': {
              'Metadata': [
                {'thumb': 'https://other.invalid/image'},
                {'thumb': '//other.invalid/image'},
                {'thumb': '/library/art/1'},
                {'thumb': '/library/art/1'},
                {'key': '/library/art/2'},
                {'thumb': '/library/art/3'},
                {'thumb': '/library/art/4'},
                {'thumb': '/library/art/5'},
              ],
            },
          }),
          200,
          headers: {'content-type': 'application/json'},
        );
      },
    );
    addTearDown(client.close);
    expect(await client.fetchPreviewBackdropPaths('1', abort: AbortController()), [
      '/library/art/1',
      '/library/art/2',
      '/library/art/3',
      '/library/art/4',
    ]);
    expect(requests.single.path, '/library/metadata/1/arts');
  });

  test('concurrent Emby Live TV probes share one request but later probes refresh', () async {
    var calls = 0;
    final gate = Completer<void>();
    final client = testEmbyClient(
      handler: (request) async {
        calls++;
        await gate.future;
        return http.Response('{"Items":[],"TotalRecordCount":0}', 200);
      },
    );
    addTearDown(client.close);
    final first = client.hasLiveTv();
    final second = client.hasLiveTv();
    gate.complete();
    await Future.wait([first, second]);
    expect(calls, 1);
    await client.hasLiveTv();
    expect(calls, 2);
  });
}
