import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/services/base_shared_preferences_service.dart';
import 'package:luroka/services/catalog/catalog_source.dart';
import 'package:luroka/services/catalog/community_ratings.dart';
import 'package:luroka/services/catalog/tmdb_catalog_source.dart';
import 'package:luroka/services/sensitive_prefs.dart';
import 'package:luroka/utils/app_logger.dart';
import 'package:luroka/utils/external_ids.dart';
import '../../test_helpers/prefs.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(resetSharedPreferencesForTest);

  test('family guide resolves IMDb IDs, filters countries and caches the movie and TV certificates', () async {
    final paths = <String>[];
    final source = TmdbCatalogSource(
      'test',
      httpClient: MockClient((request) async {
        paths.add(request.url.path);
        final body = switch (request.url.path) {
          '/3/find/tt222' => {
            'movie_results': [
              {'id': 222},
            ],
          },
          '/3/movie/222/release_dates' => {
            'id': 222,
            'results': [
              {
                'iso_3166_1': 'US',
                'release_dates': [
                  {'certification': 'PG'},
                  {'certification': 'PG-13'},
                ],
              },
              {
                'iso_3166_1': 'GB',
                'release_dates': [
                  {'certification': '12A'},
                ],
              },
              {
                'iso_3166_1': 'FR',
                'release_dates': [
                  {'certification': 'U'},
                ],
              },
            ],
          },
          '/3/tv/333/content_ratings' => {
            'id': 333,
            'results': [
              {'iso_3166_1': 'DE', 'rating': '6'},
            ],
          },
          _ => throw StateError('Unexpected URL'),
        };
        return http.Response(jsonEncode(body), 200);
      }),
    );
    addTearDown(source.dispose);
    for (var i = 0; i < 2; i++) {
      expect(await source.familyCertifications(MediaKind.movie, const CatalogItemIds(imdb: 'tt222')), [
        'US/PG',
        'US/PG-13',
        'GB/12A',
      ]);
      expect(await source.familyCertifications(MediaKind.show, const CatalogItemIds(tmdb: 333)), ['DE/6']);
    }
    expect(paths, hasLength(3));
  });

  test('matches an IMDb TV ID to a dated next episode, and stops when the owner changes', () async {
    final paths = <String>[];
    var current = true;
    final source = TmdbCatalogSource(
      'test-key',
      httpClient: MockClient((request) async {
        paths.add(request.url.path);
        final body = switch (request.url.path) {
          '/3/find/tt1' => {
            'tv_results': [
              {'id': 42},
            ],
          },
          '/3/find/tt2' => {
            'tv_results': [
              {'id': 43},
            ],
          },
          '/3/tv/42' => {
            'id': 42,
            'next_episode_to_air': {
              'season_number': 2,
              'episode_number': 3,
              'air_date': '2099-01-02',
              'name': 'Next episode',
            },
          },
          _ => throw StateError('Unexpected URL'),
        };
        if (request.url.path == '/3/find/tt2') current = false;
        return http.Response(jsonEncode(body), 200);
      }),
    );
    addTearDown(source.dispose);
    final result = await source.fetchNextEpisode(const ExternalIds(imdb: 'tt1'), isCurrent: () => current);
    expect(result?.tmdbId, 42);
    expect(result?.episode?.key, '2:3');
    expect(result?.episode?.released, DateTime(2099, 1, 2));
    expect(await source.fetchNextEpisode(const ExternalIds(imdb: 'tt2'), isCurrent: () => current), isNull);
    expect(paths, ['/3/find/tt1', '/3/tv/42', '/3/find/tt2']);
  });

  test('weekly movie feed paginates, excludes adult titles, attributes TMDb and caches without secrets', () async {
    var requests = 0;
    final source = TmdbCatalogSource(
      'test-private-key',
      httpClient: MockClient((request) async {
        requests++;
        expect(request.url.path, '/3/trending/movie/week');
        expect(request.url.queryParameters['page'], '2');
        expect(request.url.queryParameters['api_key'], 'test-private-key');
        return http.Response(
          jsonEncode({
            'page': 2,
            'total_pages': 3,
            'total_results': 60,
            'results': [
              {
                'id': 1,
                'title': 'A movie',
                'vote_average': 7.2,
                'release_date': '2025-01-02',
                'poster_path': '/poster.jpg',
              },
              {'id': 2, 'title': 'Adult', 'adult': true},
            ],
          }),
          200,
        );
      }),
    );
    addTearDown(source.dispose);
    final page = await source.fetchRow(CatalogRowId.trendingMovies, page: 2);
    expect(page.items.single.title, 'A movie');
    expect(page.items.single.ratings!.single.source, 'tmdb');
    expect(page.items.single.year, 2025);
    expect(page.hasMore, isTrue);
    await source.fetchRow(CatalogRowId.trendingMovies, page: 2);
    expect(requests, 1);
    final prefs = await BaseSharedPreferencesService.sharedCache();
    expect(prefs.keys.join(), isNot(contains('test-private-key')));
    for (final key in prefs.keys) {
      expect('${prefs.get(key)}', isNot(contains('test-private-key')));
    }
    expect(isSensitivePrefKey('luroka_tmdb_credential'), isTrue);
  });

  test('credential validation is uncached and token uses an authorization header', () async {
    var requests = 0;
    final source = TmdbCatalogSource(
      'test.read.token',
      httpClient: MockClient((request) async {
        requests++;
        expect(request.url.queryParameters.containsKey('api_key'), isFalse);
        expect(request.headers['Authorization'], 'Bearer test.read.token');
        return http.Response('{"success":true}', 200);
      }),
    );
    addTearDown(source.dispose);
    await source.validate();
    await source.validate();
    expect(requests, 2);
  });

  test('transport failures never expose the credential', () async {
    final source = TmdbCatalogSource(
      'private-secret',
      httpClient: MockClient((request) async {
        throw http.ClientException('private-secret', request.url);
      }),
    );
    addTearDown(source.dispose);
    await expectLater(
      source.fetchRow(CatalogRowId.trendingMovies),
      throwsA(predicate((error) => !error.toString().contains('private-secret'))),
    );
  });

  test('TMDb HTTP failure logs its status without the credential', () async {
    MemoryLogOutput.clearLogs();
    final source = TmdbCatalogSource(
      'private-secret',
      httpClient: MockClient((_) async => http.Response('private-secret', 429)),
    );
    addTearDown(source.dispose);
    await expectLater(source.fetchRow(CatalogRowId.trendingMovies), throwsStateError);
    final entries = MemoryLogOutput.getLogs().map((entry) => '${entry.message} ${entry.error}').join('\n');
    expect(entries, contains('TMDb request failed with HTTP 429'));
    expect(entries, isNot(contains('private-secret')));
  });

  test('IMDb score is accepted only for the requested IMDb identity and cached', () async {
    var requests = 0;
    final source = TmdbCatalogSource(
      'test-key',
      httpClient: MockClient((request) async {
        requests++;
        expect(request.url.host, 'v3-cinemeta.strem.io');
        expect(request.url.queryParameters, isEmpty);
        expect(request.headers.containsKey('Authorization'), isFalse);
        return http.Response('{"meta":{"imdb_id":"tt1234","imdbRating":"8.3"}}', 200);
      }),
    );
    addTearDown(source.dispose);
    final scores = await source.fetchCommunityRatings(MediaKind.movie, const CatalogItemIds(imdb: 'tt1234'));
    expect(scores.single.source, 'imdb');
    expect(scores.single.value, 8.3);
    await source.fetchCommunityRatings(MediaKind.movie, const CatalogItemIds(imdb: 'tt1234'));
    expect(requests, 1);
  });

  test('mismatched identity or invalid IMDb score cannot become a badge', () async {
    final source = TmdbCatalogSource(
      'test-key',
      httpClient: MockClient((request) async => http.Response('{"meta":{"imdb_id":"tt9999","imdbRating":"8.3"}}', 200)),
    );
    addTearDown(source.dispose);
    expect(await source.fetchCommunityRatings(MediaKind.show, const CatalogItemIds(imdb: 'tt1234')), isEmpty);
  });

  test('TVDB-only shows resolve to IMDb without guessing the title', () async {
    final paths = <String>[];
    final source = TmdbCatalogSource(
      'test-key',
      httpClient: MockClient((request) async {
        paths.add(request.url.path);
        if (request.url.path == '/3/find/123') {
          expect(request.url.queryParameters['external_source'], 'tvdb_id');
          return http.Response('{"tv_results":[{"id":456}]}', 200);
        }
        if (request.url.path == '/3/tv/456/external_ids') {
          return http.Response('{"imdb_id":"tt1234"}', 200);
        }
        expect(request.url.path, '/meta/series/tt1234.json');
        return http.Response('{"meta":{"id":"tt1234","imdbRating":"8.3"}}', 200);
      }),
    );
    addTearDown(source.dispose);
    final ratings = await source.fetchCommunityRatings(MediaKind.show, const CatalogItemIds(tvdb: 123));
    expect(ratings.single.value, 8.3);
    expect(paths.length, 3);
  });

  test('ambiguous TVDB matches do not produce an IMDb rating', () async {
    final source = TmdbCatalogSource(
      'test-key',
      httpClient: MockClient((_) async => http.Response('{"tv_results":[{"id":1},{"id":2}]}', 200)),
    );
    addTearDown(source.dispose);
    expect(await source.fetchCommunityRatings(MediaKind.show, const CatalogItemIds(tvdb: 123)), isEmpty);
  });

  test('temporary IMDb HTTP failure is retried by the community loader', () async {
    var requests = 0;
    final source = TmdbCatalogSource(
      'test-key',
      httpClient: MockClient((_) async {
        requests++;
        return requests == 1
            ? http.Response('', 503)
            : http.Response('{"meta":{"id":"tt1234","imdbRating":"8.3"}}', 200);
      }),
    );
    addTearDown(source.dispose);
    final loader = CommunityRatingsLoader();
    Stream<List<dynamic>> load() =>
        loader.load(MediaKind.show, [source], (_) async => const CatalogItemIds(imdb: 'tt1234'));
    expect(await load().toList(), isEmpty);
    expect((await load().toList()).single.single.value, 8.3);
    expect(requests, 2);
  });
}
