import 'dart:async';
import 'dart:convert';
import 'package:luroka/media/ids.dart';

import 'package:drift/native.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:luroka/connection/connection.dart';
import 'package:luroka/database/app_database.dart';
import 'package:luroka/exceptions/media_server_exceptions.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/home_progress.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_library.dart';
import 'package:luroka/media/media_hub.dart';
import 'package:luroka/media/server_capabilities.dart';
import 'package:luroka/media/media_person.dart';
import 'package:luroka/media/media_server_client.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/search_hit.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/providers/multi_server_provider.dart';
import 'package:luroka/services/catalog/catalog_library_matcher.dart';
import 'package:luroka/services/data_aggregation_service.dart';
import 'package:luroka/services/jellyfin_client.dart';
import 'package:luroka/services/jellyfin_api_cache.dart';
import 'package:luroka/services/multi_server_manager.dart';
import 'package:luroka/services/plex_api_cache.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/utils/external_ids.dart';
import 'package:luroka/utils/media_hub_ordering.dart';
import 'package:luroka/utils/media_server_http_client.dart';
import 'package:luroka/utils/media_server_timeouts.dart';

import '../test_helpers/backend_client_fixtures.dart';
import '../test_helpers/media_items.dart';
import '../test_helpers/prefs.dart';

JellyfinConnection _conn() => testJellyfinConnection(
  userName: 'edde',
  accessToken: 'tok-abc',
  deviceId: 'dev-xyz',
  createdAt: DateTime.fromMillisecondsSinceEpoch(0),
);

http.Response _json(Object body) => http.Response(jsonEncode(body), 200, headers: {'content-type': 'application/json'});

/// Minimal client with independently configurable library and search outcomes.
/// A `hang*` leg never answers until its abort fires, like a server that
/// accepted the connection and stopped responding.
class _LibrariesClient implements MediaServerClient {
  _LibrariesClient(
    this.serverId, {
    this.error,
    this.libraries = const [],
    this.searchError,
    this.searchResults = const [],
    this.peopleError,
    this.peopleResults = const [],
    this.hangLibraries = false,
    this.hangSearch = false,
    this.hangPeople = false,
  });

  @override
  final ServerId serverId;

  @override
  final String serverName = 'Server';

  final Object? error;
  final List<MediaLibrary> libraries;
  final Object? searchError;
  final List<MediaItem> searchResults;
  final Object? peopleError;
  final List<MediaPerson> peopleResults;
  final bool hangLibraries;
  final bool hangSearch;
  final bool hangPeople;
  Set<String>? lastExcludedLibraryIds;
  Set<String>? lastPeopleExcludedLibraryIds;
  AbortController? lastSearchAbort;
  AbortController? lastPeopleAbort;

  static Future<void> _hangUntilAborted(AbortController? abort) async {
    await (abort?.trigger ?? Completer<void>().future);
    abort!.throwIfAborted();
  }

  @override
  Future<List<MediaLibrary>> fetchLibraries() async {
    if (hangLibraries) await Completer<void>().future;
    if (error != null) throw error!;
    return libraries;
  }

  @override
  Future<List<MediaItem>> searchItems(
    String query, {
    int limit = 100,
    AbortController? abort,
    Set<String> excludedLibraryIds = const {},
  }) async {
    lastExcludedLibraryIds = excludedLibraryIds;
    lastSearchAbort = abort;
    if (hangSearch) await _hangUntilAborted(abort);
    abort?.throwIfAborted();
    if (searchError != null) throw searchError!;
    return searchResults;
  }

  @override
  Future<List<MediaPerson>> searchPeople(
    String query, {
    int limit = defaultPeopleSearchLimit,
    AbortController? abort,
    Set<String> excludedLibraryIds = const {},
  }) async {
    lastPeopleExcludedLibraryIds = excludedLibraryIds;
    lastPeopleAbort = abort;
    if (hangPeople) await _hangUntilAborted(abort);
    abort?.throwIfAborted();
    if (peopleError != null) throw peopleError!;
    return peopleResults;
  }

  @override
  void close() {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _GatedStampClient extends _LibrariesClient {
  _GatedStampClient(super.serverId, {required super.searchResults});
  final gate = Completer<void>();
  int inFlight = 0;
  int peak = 0;

  @override
  Future<MediaItem> stampLibrary(MediaItem item) async {
    inFlight++;
    if (inFlight > peak) peak = inFlight;
    await gate.future;
    inFlight--;
    return item.copyWith(libraryId: 'movies');
  }
}

MediaPerson _person(String id, String name, {required String serverId}) =>
    MediaPerson(id: id, name: name, backend: MediaBackend.plex, serverId: ServerId(serverId));

/// Hit identities in rank order: a title's id, or `person:<id>`.
List<String> _hitIds(SearchAggregationResult result) => [
  for (final hit in result.hits)
    switch (hit) {
      MediaSearchHit(:final item) => item.id,
      PersonSearchHit(:final person) => 'person:${person.id}',
    },
];

/// Per-library hub client whose fetches are held open individually, so a test
/// can observe exactly when the fan-out starts each library.
class _GatedHubsClient implements MediaServerClient {
  _GatedHubsClient(this.libraries);

  final List<MediaLibrary> libraries;
  final started = <String>[];
  final _gates = <String, Completer<List<MediaHub>>>{};

  @override
  MediaBackend get backend => MediaBackend.jellyfin;

  void complete(String libraryId) {
    _gates[libraryId]!.complete([
      MediaHub(
        id: '$libraryId.recent',
        title: libraryId,
        type: 'mixed',
        items: const [],
        size: 0,
        libraryId: libraryId,
      ),
    ]);
  }

  @override
  ServerId get serverId => ServerId('server-1');

  @override
  String get serverName => 'Server';

  @override
  ServerCapabilities get capabilities => ServerCapabilities.jellyfin;

  @override
  Future<List<MediaLibrary>> fetchLibraries() async => libraries;

  @override
  Future<List<MediaHub>> fetchLibraryHubs(
    String libraryId, {
    String? libraryName,
    int limit = defaultHubPreviewLimit,
    bool includePlaybackHubs = true,
    MediaKind? libraryKind,
    HubFetchDiagnostics? diagnostics,
  }) {
    started.add(libraryId);
    return (_gates[libraryId] = Completer<List<MediaHub>>()).future;
  }

  @override
  void close() {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Covers the remaining cross-server [DataAggregationService] fan-out surface;
/// single-server calls now go through the per-server client context.
void main() {
  late AppDatabase db;
  late MultiServerManager manager;
  late DataAggregationService service;

  setUp(() {
    resetSharedPreferencesForTest();
    SettingsService.resetForTesting();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    PlexApiCache.initialize(db);
    JellyfinApiCache.initialize(db);
    manager = MultiServerManager();
    service = DataAggregationService(manager);
  });

  tearDown(() async {
    manager.dispose();
    await db.close();
  });

  test('Emby Home keeps native membership and order for combined and split shelves', () async {
    final requests = <Uri>[];
    Map<String, Object?> row(String id, {bool next = false, String? played}) => {
      'Id': id,
      'Name': id,
      'Type': 'Episode',
      'SeriesId': id,
      'UserData': {'PlaybackPositionTicks': next ? 0 : 600000000, 'LastPlayedDate': ?played},
    };
    final client = testEmbyClient(
      handler: (request) async {
        requests.add(request.url);
        expect(request.url.path, '/Users/user-1/Sections/resume/Items');
        return _json({
          'Items': [
            row('bass'),
            row('heart'),
            row('cia', played: '2026-11-19T00:00:00Z'),
            row('fullmetal', next: true, played: '2020-01-01T00:00:00Z'),
            row('stuart', next: true, played: '2019-01-01T00:00:00Z'),
            row('black-clover', next: true, played: '2026-11-20T00:00:00Z'),
            row('tokyo-revengers', next: true),
          ],
          'TotalRecordCount': 7,
        });
      },
    );
    manager.debugRegisterClientForTesting(client);
    final combined = await service.getOnDeckFromAllServers(limit: 5);
    expect(combined.items.map((item) => item.id), ['bass', 'heart', 'cia', 'fullmetal', 'stuart']);
    final split = await service.getOnDeckFromAllServers(limit: 2, splitRows: true);
    expect(split.items.where(isHomeNextUp).map((item) => item.id), ['fullmetal', 'stuart']);
    expect(split.items.where((item) => !isHomeNextUp(item)).map((item) => item.id), ['bass', 'heart']);
    expect(requests, hasLength(2));
  });

  test('Emby retains both progress roles for a series with or without explicit source selection', () async {
    final client = testEmbyClient(
      handler: (request) async {
        if (request.url.path.endsWith('/Views')) {
          return _json({
            'Items': [
              {'Id': 'tv', 'Name': 'TV', 'CollectionType': 'tvshows'},
            ],
          });
        }
        if (request.url.queryParameters['Filters'] == 'IsPlayed') return _json({'Items': []});
        return _json({
          'Items': [
            for (final (id, position) in [('resume', 600000000), ('next', 0)])
              {
                'Id': id,
                'Name': id,
                'Type': 'Episode',
                'SeriesId': 'same-series',
                'SeriesName': 'Same Show',
                'UserData': {'PlaybackPositionTicks': position},
              },
          ],
        });
      },
    );
    manager.debugRegisterClientForTesting(client);
    for (final selection in [
      null,
      {'srv-1:tv'},
    ]) {
      final result = await service.getOnDeckFromAllServers(
        limit: 1,
        splitRows: true,
        selectedSourceLibraryKeys: selection,
      );
      expect(result.items.where(isHomeNextUp).single.id, 'next');
      expect(result.items.where((item) => !isHomeNextUp(item)).single.id, 'resume');
    }
  });

  test('Emby native shelf refills after hidden entries consume the first preview', () async {
    final client = testEmbyClient(
      handler: (request) async {
        final limit = int.parse(request.url.queryParameters['Limit']!);
        final start = int.parse(request.url.queryParameters['StartIndex'] ?? '0');
        return _json({
          'Items': [
            for (var i = start; i < 20 && i < start + limit; i++)
              {
                'Id': '$i',
                'Name': 'Movie $i',
                'Type': 'Movie',
                'UserData': {'PlaybackPositionTicks': 600000000},
              },
          ],
          'TotalRecordCount': 20,
        });
      },
    );
    manager.debugRegisterClientForTesting(client);
    final result = await service.getOnDeckFromAllServers(
      limit: 3,
      splitRows: true,
      includeProgress: (item) => int.parse(item.id) >= 16,
    );
    expect(result.items.map((item) => item.id), ['16', '17', '18']);
  });

  test('Emby native repeated page is marked failed rather than authoritative', () async {
    final client = testEmbyClient(
      handler: (_) async => _json({
        'Items': [
          for (var i = 0; i < 12; i++)
            {
              'Id': '$i',
              'Name': 'Movie $i',
              'Type': 'Movie',
              'UserData': {'PlaybackPositionTicks': 600000000},
            },
        ],
        'TotalRecordCount': 24,
      }),
    );
    manager.debugRegisterClientForTesting(client);
    final result = await service.getOnDeckFromAllServers(limit: 3, splitRows: true);
    expect(result.succeededServerIds, isEmpty);
    expect(result.failedServerIds, {'srv-1'});
  });

  test('Emby Home falls back only when the native section is unsupported', () async {
    var sectionRequests = 0;
    final client = testEmbyClient(
      handler: (request) async {
        if (request.url.path.endsWith('/Sections/resume/Items')) {
          sectionRequests++;
          return http.Response('', 404);
        }
        if (request.url.path.endsWith('/Views')) {
          return _json({
            'Items': [
              {'Id': 'movies', 'Name': 'Movies', 'CollectionType': 'movies'},
            ],
          });
        }
        expect(request.url.path, '/Users/user-1/Items/Resume');
        expect(request.url.queryParameters['ParentId'], 'movies');
        return _json({
          'Items': [
            {
              'Id': 'movie',
              'Name': 'Movie',
              'Type': 'Movie',
              'UserData': {'PlaybackPositionTicks': 600000000},
            },
          ],
        });
      },
    );
    manager.debugRegisterClientForTesting(client);
    for (var i = 0; i < 2; i++) {
      final result = await service.getOnDeckFromAllServers(limit: 5);
      expect(result.items.map((item) => item.id), ['movie']);
    }
    expect(sectionRequests, 1);
  });

  test('Emby Home does not replace an empty or temporarily failed native shelf with legacy rows', () async {
    var status = 200;
    final client = testEmbyClient(
      handler: (request) async {
        expect(request.url.path, '/Users/user-1/Sections/resume/Items');
        return status == 200 ? _json({'Items': []}) : http.Response('', status);
      },
    );
    manager.debugRegisterClientForTesting(client);
    final empty = await service.getOnDeckFromAllServers(limit: 12);
    expect(empty.items, isEmpty);
    expect(empty.succeededServerIds, {'srv-1'});
    status = 503;
    final failed = await service.getOnDeckFromAllServers(limit: 12);
    expect(failed.failedServerIds, {'srv-1'});
    status = 200;
    final recovered = await service.getOnDeckFromAllServers(limit: 12);
    expect(recovered.succeededServerIds, {'srv-1'});
  });

  /// Registers a Plex server whose `/hubs` answers a single Continue Watching
  /// hub built from [rows]; [metadata] answers `/library/metadata/<ratingKey>`
  /// for the keys it recognises. Any other request is an unexpected one.
  /// Returns the URLs the server was asked for.
  List<Uri> registerContinueWatchingPlex(
    List<Map<String, Object?>> rows, {
    Map<String, Object?>? Function(String ratingKey)? metadata,
  }) {
    final requests = <Uri>[];
    final client = testPlexClient(
      serverId: ServerId('plex-1'),
      serverName: 'Plex',
      handler: (req) async {
        requests.add(req.url);
        if (req.url.path == '/hubs') {
          return _json({
            'MediaContainer': {
              'Hub': [
                {
                  'key': '/hubs/home/continueWatching',
                  'title': 'Continue Watching',
                  'type': 'mixed',
                  'hubIdentifier': 'home.continue',
                  'size': rows.length,
                  'Metadata': rows,
                },
              ],
            },
          });
        }
        if (metadata != null && req.url.path.startsWith('/library/metadata/')) {
          final entry = metadata(req.url.pathSegments.last);
          if (entry != null) {
            return _json({
              'MediaContainer': {
                'Metadata': [entry],
              },
            });
          }
        }
        return http.Response('unexpected request', 500);
      },
    );
    addTearDown(client.close);
    manager.debugRegisterClientForTesting(client);
    return requests;
  }

  test('Continue Watching refills after duplicate copies consume the first candidate window', () async {
    final counts = <int>[];
    final client = testPlexClient(
      serverId: ServerId('plex-1'),
      handler: (request) async {
        if (request.url.path == '/hubs') {
          final count = int.parse(request.url.queryParameters['count']!);
          counts.add(count);
          final rows = [
            for (var i = 0; i < 6; i++)
              {
                'ratingKey': '$i',
                'type': 'movie',
                'title': i < 3 ? 'Duplicate' : 'Movie $i',
                'guid': 'plex://movie/${i < 3 ? 'same' : i}',
                'lastViewedAt': 100 - i,
              },
          ].take(count).toList();
          return _json({
            'MediaContainer': {
              'Hub': [
                {'hubIdentifier': 'home.continue', 'type': 'movie', 'size': rows.length, 'Metadata': rows},
              ],
            },
          });
        }
        return _json({
          'MediaContainer': {'Metadata': <Object>[]},
        });
      },
    );
    manager.debugRegisterClientForTesting(client);
    final result = await service.getOnDeckFromAllServers(limit: 3);
    expect(result.items.map((item) => item.id), ['0', '3', '4']);
    expect(counts, [3, 6]);
  });

  test('Continue Watching refills Plex selected libraries even with no explicit hidden libraries', () async {
    final client = testPlexClient(
      serverId: ServerId('plex-1'),
      handler: (request) async {
        if (request.url.path == '/library/sections') {
          return _json({
            'MediaContainer': {
              'Directory': [
                {'key': '1', 'title': 'Excluded', 'type': 'movie'},
                {'key': '2', 'title': 'Selected', 'type': 'movie'},
              ],
            },
          });
        }
        if (request.url.path == '/hubs') {
          final count = int.parse(request.url.queryParameters['count']!);
          return _json({
            'MediaContainer': {
              'Hub': [
                {
                  'hubIdentifier': 'home.continue',
                  'type': 'movie',
                  'Metadata': [
                    {'ratingKey': 'hidden', 'type': 'movie', 'title': 'Hidden', 'librarySectionID': 1},
                    if (count > 1) {'ratingKey': 'visible', 'type': 'movie', 'title': 'Visible', 'librarySectionID': 2},
                  ],
                },
              ],
            },
          });
        }
        return _json({'MediaContainer': {}});
      },
    );
    manager.debugRegisterClientForTesting(client);
    final result = await service.getOnDeckFromAllServers(limit: 1, selectedSourceLibraryKeys: {'plex-1:2'});
    expect(result.failedServerIds, isEmpty);
    expect(result.items.map((item) => item.id), ['visible']);
  });

  for (final backend in ['plex', 'jellyfin', 'emby']) {
    test('$backend offline expected-server misses expire and reveal copies after recovery', () async {
      var requests = 0;
      Future<http.Response> respond(http.Request request) async {
        requests++;
        if (backend == 'plex') {
          return _json({
            'MediaContainer': {
              'Metadata': request.url.path == '/library/all'
                  ? [
                      {
                        'ratingKey': 'recovered',
                        'type': 'movie',
                        'title': 'Recovered Movie',
                        'guid': 'com.plexapp.agents.themoviedb://42?lang=en',
                      },
                    ]
                  : <Object>[],
              'Hub': <Object>[],
            },
          });
        }
        return request.url.path.endsWith('/Ancestors')
            ? _json(<Object>[])
            : _json({
                'Items': [
                  {
                    'Id': 'recovered',
                    'Type': 'Movie',
                    'Name': 'Recovered Movie',
                    'ProviderIds': {'Tmdb': '42'},
                  },
                ],
              });
      }

      final MediaServerClient client = switch (backend) {
        'plex' => testPlexClient(serverId: ServerId(backend), handler: respond),
        'emby' => testEmbyClient(
          connection: testEmbyConnection(machineId: backend),
          handler: respond,
        ),
        _ => testJellyfinClient(
          connection: testJellyfinConnection(machineId: backend),
          handler: respond,
        ),
      };
      manager.debugRegisterClientForTesting(client, online: false);
      final multiServer = MultiServerProvider(manager, service)
        ..setExpectedVisibleServerIds({backend})
        ..setVisibleServerIds({});
      var now = DateTime.utc(2026, 7, 28);
      final matcher = CatalogLibraryMatcher.withClock(multiServer, () => now);
      addTearDown(() {
        matcher.dispose();
        multiServer.dispose();
      });
      const item = CatalogItem(
        source: CatalogSourceId.trakt,
        kind: MediaKind.movie,
        title: 'Recovered Movie',
        ids: CatalogItemIds(tmdb: 42),
      );

      final offline = await matcher.match(item);
      expect(offline.items, isEmpty);
      expect(offline.succeededServerIds, isEmpty);
      expect(offline.unqueriedServerIds, {backend});
      manager.debugRegisterClientForTesting(client);
      now = now.add(CatalogLibraryMatcher.negativeTtl - const Duration(seconds: 1));
      expect((await matcher.match(item)).unqueriedServerIds, {backend});
      expect(requests, 0);

      now = now.add(const Duration(seconds: 1));
      final recovered = await matcher.match(item);
      expect(recovered.items.single.id, 'recovered');
      expect(recovered.items.single.serverId, backend);
      expect(recovered.succeededServerIds, {backend});
      expect(recovered.unqueriedServerIds, isEmpty);
    });
  }

  group('external-id query coverage', () {
    for (final query in [
      (
        name: 'Plex-only guid',
        ids: const ExternalIds(),
        titles: const ['Night on the Galactic Railroad'],
        plexGuid: 'plex://movie/5d776b59ad5437001f79c6f8',
        succeeded: {'plex'},
        plexPaths: ['/library/all'],
        mediaBrowserPaths: <String>[],
      ),
      (
        name: 'external id without title',
        ids: const ExternalIds(tmdb: 34523),
        titles: const <String>[],
        plexGuid: null,
        succeeded: {'plex', 'emby'},
        plexPaths: ['/library/all'],
        mediaBrowserPaths: <String>[],
      ),
      (
        name: 'external id and native title',
        ids: const ExternalIds(tmdb: 34523),
        titles: const ['銀河鉄道の夜'],
        plexGuid: null,
        succeeded: {'plex', 'jellyfin', 'emby'},
        plexPaths: ['/library/all', '/hubs/search'],
        mediaBrowserPaths: ['/Items'],
      ),
      (
        name: 'title without a verifiable identity',
        ids: const ExternalIds(),
        titles: const ['Night on the Galactic Railroad'],
        plexGuid: null,
        succeeded: <String>{},
        plexPaths: <String>[],
        mediaBrowserPaths: <String>[],
      ),
    ]) {
      test('${query.name} counts only executed backend lookups as successful misses', () async {
        final requests = <String, List<String>>{'plex': [], 'jellyfin': [], 'emby': []};
        final plex = testPlexClient(
          serverId: ServerId('plex'),
          handler: (request) async {
            requests['plex']!.add(request.url.path);
            return _json({
              'MediaContainer': {'Metadata': <Object>[], 'Hub': <Object>[]},
            });
          },
        );
        final jellyfin = testJellyfinClient(
          connection: testJellyfinConnection(machineId: 'jellyfin'),
          handler: (request) async {
            requests['jellyfin']!.add(request.url.path);
            return _json({'Items': <Object>[]});
          },
        );
        final emby = testEmbyClient(
          connection: testEmbyConnection(machineId: 'emby'),
          handler: (request) async {
            requests['emby']!.add(request.url.path);
            expect(request.url.queryParameters['AnyProviderIdEquals'], 'Tmdb.34523');
            return _json({'Items': <Object>[]});
          },
        );
        for (final client in <MediaServerClient>[plex, jellyfin, emby]) {
          manager.debugRegisterClientForTesting(client);
        }

        final result = await service.findByExternalIdsAcrossServers(
          query.ids,
          kind: MediaKind.movie,
          serverIds: {'plex', 'jellyfin', 'emby'},
          titles: query.titles,
          plexGuid: query.plexGuid,
        );

        expect(result.items, isEmpty);
        expect(result.succeededServerIds, query.succeeded);
        expect(result.unqueriedServerIds, {'plex', 'jellyfin', 'emby'}.difference(query.succeeded));
        expect(result.failedServerIds, isEmpty);
        expect(result.cancelledServerIds, isEmpty);
        expect(requests['plex'], query.plexPaths);
        expect(requests['jellyfin'], query.mediaBrowserPaths);
        expect(requests['emby'], query.ids.tmdb == null ? <String>[] : ['/Items']);
      });
    }

    test('unsupported media kinds are unqueried, not successful empty answers', () async {
      Future<http.Response> unexpected(http.Request request) async => fail('Unexpected lookup: ${request.url}');
      final clients = <MediaServerClient>[
        testPlexClient(serverId: ServerId('plex'), handler: unexpected),
        testJellyfinClient(
          connection: testJellyfinConnection(machineId: 'jellyfin'),
          handler: unexpected,
        ),
        testEmbyClient(
          connection: testEmbyConnection(machineId: 'emby'),
          handler: unexpected,
        ),
      ];
      for (final client in clients) {
        manager.debugRegisterClientForTesting(client);
      }
      final result = await service.findByExternalIdsAcrossServers(
        const ExternalIds(tmdb: 42),
        kind: MediaKind.episode,
        titles: const ['Pilot'],
        serverIds: {'plex', 'jellyfin', 'emby'},
      );
      expect(result.items, isEmpty);
      expect(result.succeededServerIds, isEmpty);
      expect(result.unqueriedServerIds, {'plex', 'jellyfin', 'emby'});
      expect(result.failedServerIds, isEmpty);
      expect(result.cancelledServerIds, isEmpty);
    });

    test('cancellation, HTTP failure and unavailable clients remain distinct from successful misses', () async {
      manager.debugRegisterClientForTesting(
        testPlexClient(serverId: ServerId('cancelled'), handler: (_) async => throw http.RequestAbortedException()),
      );
      manager.debugRegisterClientForTesting(
        testJellyfinClient(
          connection: testJellyfinConnection(machineId: 'failed'),
          handler: (_) async => http.Response('Unauthorized', 401),
        ),
      );
      manager.debugRegisterClientForTesting(
        testEmbyClient(
          connection: testEmbyConnection(machineId: 'miss'),
          handler: (_) async => _json({'Items': <Object>[]}),
        ),
      );

      final result = await service.findByExternalIdsAcrossServers(
        const ExternalIds(tmdb: 34523),
        kind: MediaKind.movie,
        titles: const ['Night on the Galactic Railroad'],
        serverIds: {'cancelled', 'failed', 'miss', 'clientless'},
      );

      expect(result.items, isEmpty);
      expect(result.succeededServerIds, {'miss'});
      expect(result.failedServerIds, {'failed'});
      expect(result.cancelledServerIds, {'cancelled'});
      expect(result.unqueriedServerIds, {'clientless'});
    });
  });

  group('DataAggregationService cross-server aggregation', () {
    test('getMediaLibrariesFromAllServers returns empty when no clients connected', () async {
      final result = await service.getMediaLibrariesFromAllServers();
      expect(result.libraries, isEmpty);
      expect(result.succeededServerIds, isEmpty);
    });
    test('per-library hub fan-out refills a free slot instead of waiting for the batch', () async {
      // Old shape: batches of three separated by `Future.wait`, so the 4th
      // library could not start until ALL of the first three had answered and
      // one slow row stalled every row queued behind it (#1784). A sliding
      // window keeps the same peak concurrency with no head-of-line blocking.
      final client = _GatedHubsClient([
        for (var i = 1; i <= 4; i++)
          MediaLibrary(
            id: 'lib-$i',
            backend: MediaBackend.jellyfin,
            title: 'Library $i',
            kind: MediaKind.movie,
            serverId: ServerId('server-1'),
          ),
      ]);
      manager.debugRegisterClientForTesting(client);

      final partial = <List<String?>>[];
      final pending = service.getHubsFromAllServers(
        useGlobalHubs: false,
        includePlaybackHubs: false,
        onPartialHubs: (hubs) => partial.add(hubs.map((hub) => hub.libraryId).toList()),
      );
      await pumpEventQueue();

      expect(client.started, ['lib-1', 'lib-2', 'lib-3'], reason: 'concurrency stays at 3');

      // Free exactly one slot. The 4th library must take it immediately, while
      // its two batch-mates are still in flight.
      client.complete('lib-1');
      await pumpEventQueue();

      expect(client.started, ['lib-1', 'lib-2', 'lib-3', 'lib-4']);
      expect(partial.single, ['lib-1'], reason: 'a slow library must not hold the first row');

      // Finish out of order — hub order must still follow library order.
      client.complete('lib-4');
      client.complete('lib-3');
      client.complete('lib-2');

      final result = await pending;
      expect(result.hubs.map((hub) => hub.libraryId), ['lib-1', 'lib-2', 'lib-3', 'lib-4']);
    });

    test('searchAcrossServers and getOnDeckFromAllServers return empty when no clients', () async {
      final search = await service.searchAcrossServers('hello');
      expect(search.hits, isEmpty);
      expect(search.candidates, isEmpty);
      expect(search.people, isEmpty);
      expect(search.succeededServerIds, isEmpty);
      expect(search.cancelledServerIds, isEmpty);
      expect(search.failedServerIds, isEmpty);
      final onDeck = await service.getOnDeckFromAllServers();
      expect(onDeck.items, isEmpty);
      expect(onDeck.succeededServerIds, isEmpty);
    });

    test('classifies cancelled per-server failures apart from settled ones', () async {
      // A cancelled fetch (our own client torn down mid-request) says nothing
      // about the server's content; consumers use cancelledServerIds to keep
      // a disrupted pass from being committed as authoritative. A settled
      // failure (server down) lands in neither set.
      manager.debugRegisterClientForTesting(
        _LibrariesClient(
          ServerId('ok'),
          libraries: [MediaLibrary(id: '1', backend: MediaBackend.plex, title: 'Movies', serverId: ServerId('ok'))],
        ),
      );
      manager.debugRegisterClientForTesting(
        _LibrariesClient(
          ServerId('torn-down'),
          error: MediaServerHttpException(type: MediaServerHttpErrorType.cancelled, message: 'HTTP client is closing'),
        ),
      );
      manager.debugRegisterClientForTesting(
        _LibrariesClient(
          ServerId('down'),
          error: MediaServerHttpException(type: MediaServerHttpErrorType.connectionError, message: 'refused'),
        ),
      );

      final result = await service.getMediaLibrariesFromAllServers();

      expect(result.libraries.map((l) => l.title), ['Movies']);
      expect(result.succeededServerIds, {'ok'});
      expect(result.cancelledServerIds, {'torn-down'});
    });

    test('search classifies successful, cancelled, and failed servers independently', () async {
      final item = testMediaItem(
        id: 'show-1',
        backend: MediaBackend.plex,
        kind: MediaKind.show,
        title: 'Target',
        serverId: 'ok',
      );
      manager.debugRegisterClientForTesting(_LibrariesClient(ServerId('ok'), searchResults: [item]));
      manager.debugRegisterClientForTesting(
        _LibrariesClient(
          ServerId('cancelled'),
          searchError: MediaServerHttpException(type: MediaServerHttpErrorType.cancelled, message: 'superseded search'),
        ),
      );
      manager.debugRegisterClientForTesting(
        _LibrariesClient(
          ServerId('failed'),
          searchError: MediaServerHttpException(type: MediaServerHttpErrorType.connectionError, message: 'refused'),
        ),
      );

      final result = await service.searchAcrossServers('Target');

      expect(_hitIds(result), ['show-1']);
      expect(result.succeededServerIds, {'ok'});
      expect(result.cancelledServerIds, {'cancelled'});
      expect(result.failedServerIds, {'failed'});
    });

    test('a server that stops answering fails search on its own at the per-server deadline', () {
      fakeAsync((async) {
        final item = testMediaItem(
          id: 'show-1',
          backend: MediaBackend.plex,
          kind: MediaKind.show,
          title: 'Target',
          serverId: 'ok',
        );
        manager.debugRegisterClientForTesting(_LibrariesClient(ServerId('ok'), searchResults: [item]));
        final hung = _LibrariesClient(ServerId('hung'), hangSearch: true, hangPeople: true);
        manager.debugRegisterClientForTesting(hung);

        SearchAggregationResult? result;
        service.searchAcrossServers('Target').then((r) => result = r);
        async.elapse(MediaServerTimeouts.searchServerDeadline - const Duration(seconds: 1));
        expect(result, isNull, reason: 'a slow server is still waited for inside its deadline');

        async.elapse(const Duration(seconds: 1));
        expect(_hitIds(result!), ['show-1']);
        expect(result!.succeededServerIds, {'ok'});
        expect(result!.failedServerIds, {'hung'}, reason: 'a missed deadline is a failure, not a cancellation');
        expect(result!.cancelledServerIds, isEmpty);
        expect(hung.lastSearchAbort?.isAborted, isTrue, reason: 'the abandoned request is torn down');
        expect(hung.lastPeopleAbort?.isAborted, isTrue);
      });
    });

    test('a stalled people search costs the server its people, never its titles', () {
      fakeAsync((async) {
        final item = testMediaItem(
          id: 'movie-1',
          backend: MediaBackend.plex,
          kind: MediaKind.movie,
          title: 'Target',
          serverId: 'plex',
        );
        manager.debugRegisterClientForTesting(
          _LibrariesClient(ServerId('plex'), searchResults: [item], hangPeople: true),
        );

        SearchAggregationResult? result;
        service.searchAcrossServers('Target').then((r) => result = r);
        async.elapse(MediaServerTimeouts.searchServerDeadline);

        expect(_hitIds(result!), ['movie-1']);
        expect(result!.people, isEmpty);
        expect(result!.succeededServerIds, {'plex'});
      });
    });

    test('a superseded search still cancels a server inside its deadline', () {
      fakeAsync((async) {
        final hung = _LibrariesClient(ServerId('hung'), hangSearch: true);
        manager.debugRegisterClientForTesting(hung);
        final abort = AbortController();

        Object? error;
        SearchAggregationResult? result;
        service
            .searchAcrossServers('Target', abort: abort)
            .then<void>(
              (r) => result = r,
              onError: (Object e) {
                error = e;
              },
            );
        async.flushMicrotasks();
        abort.abort();
        async.flushMicrotasks();

        expect(hung.lastSearchAbort?.isAborted, isTrue);
        expect(result, isNull);
        expect(error, isA<MediaServerHttpException>().having((e) => e.isCancellation, 'isCancellation', isTrue));
      });
    });

    test('a server that stops answering its library list fails on its own at the per-server deadline', () {
      fakeAsync((async) {
        manager.debugRegisterClientForTesting(
          _LibrariesClient(
            ServerId('ok'),
            libraries: [MediaLibrary(id: '1', backend: MediaBackend.plex, title: 'Movies', serverId: ServerId('ok'))],
          ),
        );
        manager.debugRegisterClientForTesting(_LibrariesClient(ServerId('hung'), hangLibraries: true));

        LibraryAggregationResult? result;
        service.getMediaLibrariesFromAllServers().then((r) => result = r);
        async.elapse(MediaServerTimeouts.libraryListServerDeadline - const Duration(seconds: 1));
        expect(result, isNull);

        async.elapse(const Duration(seconds: 1));
        expect(result!.libraries.map((l) => l.title), ['Movies']);
        expect(result!.succeededServerIds, {'ok'});
        expect(result!.failedServerIds, {'hung'});
      });
    });

    test('searchAcrossServers drops hidden-library results and keeps unattributed ones', () async {
      final visible = testMediaItem(
        id: 'visible-1',
        backend: MediaBackend.plex,
        kind: MediaKind.movie,
        title: 'Target',
        serverId: 'plex',
        libraryId: '1',
      );
      final hidden = testMediaItem(
        id: 'hidden-1',
        backend: MediaBackend.plex,
        kind: MediaKind.movie,
        title: 'Target',
        serverId: 'plex',
        libraryId: '2',
      );
      // Plex search asks for external media, and shared rows carry no local
      // section. The user cannot have hidden a library that isn't theirs, so
      // an unattributed row must survive the filter.
      final unattributed = testMediaItem(
        id: 'shared-1',
        backend: MediaBackend.plex,
        kind: MediaKind.movie,
        title: 'Target',
        serverId: 'plex',
      );
      manager.debugRegisterClientForTesting(
        _LibrariesClient(ServerId('plex'), searchResults: [visible, hidden, unattributed]),
      );

      final result = await service.searchAcrossServers('Target', hiddenLibraryKeys: {'plex:2'});

      expect(_hitIds(result), unorderedEquals(['visible-1', 'shared-1']));
      expect(result.succeededServerIds, {'plex'});
    });

    test('hidden-library results are dropped before the ranking limit is spent', () async {
      // The hidden row is the exact-title match, so it outranks the visible
      // one. Filtering after ranking would let it consume the single slot and
      // return nothing at all.
      final hidden = testMediaItem(
        id: 'hidden-1',
        backend: MediaBackend.plex,
        kind: MediaKind.movie,
        title: 'Target',
        serverId: 'plex',
        libraryId: '2',
      );
      final visible = testMediaItem(
        id: 'visible-1',
        backend: MediaBackend.plex,
        kind: MediaKind.movie,
        title: 'Target Sequel',
        serverId: 'plex',
        libraryId: '1',
      );
      manager.debugRegisterClientForTesting(_LibrariesClient(ServerId('plex'), searchResults: [hidden, visible]));

      final result = await service.searchAcrossServers('Target', limit: 1, hiddenLibraryKeys: {'plex:2'});

      expect(_hitIds(result), ['visible-1']);
    });

    test('selected sources exclude other servers and libraries even before inventory loads', () async {
      final wanted = testMediaItem(id: 'wanted', title: 'Target', serverId: 'a', libraryId: 'movies');
      final otherLibrary = testMediaItem(id: 'other-library', title: 'Target', serverId: 'a', libraryId: 'private');
      final otherServer = testMediaItem(id: 'other-server', title: 'Target', serverId: 'b', libraryId: 'movies');
      manager.debugRegisterClientForTesting(_LibrariesClient(ServerId('a'), searchResults: [wanted, otherLibrary]));
      manager.debugRegisterClientForTesting(_LibrariesClient(ServerId('b'), searchResults: [otherServer]));
      final result = await service.searchAcrossServers('Target', selectedSourceLibraries: {'a:movies'});
      expect(_hitIds(result), ['wanted']);
      expect(result.candidates.map((item) => item.id), ['wanted']);
      expect(result.succeededServerIds, {'a'});
    });

    test('Plex fills missing title categories from hubs, deduplicates and respects hidden sections', () async {
      var hubCalls = 0;
      final episode = {
        'ratingKey': 'ep',
        'type': 'episode',
        'title': 'Bug',
        'librarySectionID': 7,
        'grandparentRatingKey': 'show',
      };
      final client = testPlexClient(
        serverId: ServerId('plex-1'),
        serverName: 'Plex',
        handler: (request) async {
          if (request.url.path == '/hubs/search') {
            hubCalls++;
            return _json({
              'MediaContainer': {
                'Hub': [
                  {
                    'type': 'movie',
                    'Metadata': [
                      {'type': 'movie', 'ratingKey': 'movie', 'title': 'Bug', 'librarySectionID': 7},
                      {'type': 'movie', 'ratingKey': 'private', 'title': 'Bug', 'librarySectionID': 8},
                    ],
                  },
                  {
                    'type': 'episode',
                    'Metadata': [
                      episode,
                      episode,
                      {...episode, 'ratingKey': 'hidden', 'librarySectionID': 8},
                    ],
                  },
                ],
              },
            });
          }
          return _json({
            'MediaContainer': {
              'SearchResult': [
                if (request.url.queryParameters['searchTypes'] != 'people' &&
                    request.url.queryParameters['query'] == 'Bug')
                  {'Metadata': episode},
              ],
            },
          });
        },
      );
      addTearDown(client.close);
      manager.debugRegisterClientForTesting(client);
      for (final query in ['Bug', 'Bu']) {
        final result = await service.searchAcrossServers(query, hiddenLibraryKeys: {'plex-1:8'});
        expect(_hitIds(result), unorderedEquals(['ep', 'movie']));
        expect(result.candidates.singleWhere((item) => item.kind == MediaKind.episode).grandparentId, 'show');
      }
      expect(hubCalls, 2);
    });

    test('Plex search retains an unstamped hit when its resolved library is selected', () async {
      final client = testPlexClient(
        serverId: ServerId('plex-1'),
        serverName: 'Plex',
        handler: (request) async {
          if (request.url.path == '/library/search') {
            final people = request.url.queryParameters['searchTypes'] == 'people';
            return _json({
              'MediaContainer': {
                'SearchResult': people
                    ? []
                    : [
                        {
                          'Metadata': {'ratingKey': 'movie-1', 'type': 'movie', 'title': 'Target'},
                        },
                      ],
              },
            });
          }
          if (request.url.path == '/library/metadata/movie-1') {
            return _json({
              'MediaContainer': {
                'librarySectionID': 7,
                'librarySectionTitle': 'Movies',
                'Metadata': [
                  {'ratingKey': 'movie-1', 'type': 'movie', 'title': 'Target'},
                ],
              },
            });
          }
          return http.Response('unexpected request', 500);
        },
      );
      manager.debugRegisterClientForTesting(client);
      final result = await service.searchAcrossServers('Target', selectedSourceLibraries: {'plex-1:7'});
      expect(_hitIds(result), ['movie-1']);
      expect(result.candidates.single.libraryGlobalKey, 'plex-1:7');
    });

    test('known results appear while missing library identities resolve with bounded concurrency', () async {
      final known = testMediaItem(id: 'known', title: 'Target', serverId: 'a', libraryId: 'movies');
      final missing = [for (var i = 0; i < 12; i++) testMediaItem(id: '$i', title: 'Target $i', serverId: 'a')];
      final client = _GatedStampClient(ServerId('a'), searchResults: [known, ...missing]);
      manager.debugRegisterClientForTesting(client);
      final updates = <SearchAggregationResult>[];
      final search = service.searchAcrossServers(
        'Target',
        selectedSourceLibraries: {'a:movies'},
        onProgress: updates.add,
      );
      await Future<void>.delayed(Duration.zero);
      expect(updates, isNotEmpty);
      expect(_hitIds(updates.first), ['known']);
      expect(client.inFlight, 6);
      client.gate.complete();
      final result = await search;
      expect(result.candidates, hasLength(13));
      expect(client.peak, 6);
    });

    test('candidates keeps rows the ranked limit dropped, minus hidden ones', () async {
      // The search screen's kind filter re-ranks `candidates`, so a kind
      // crowded out of the trimmed `items` must still be present there — but
      // a hidden library's rows must not be.
      final movie = testMediaItem(
        id: 'movie-1',
        backend: MediaBackend.plex,
        kind: MediaKind.movie,
        title: 'Target',
        serverId: 'plex',
        libraryId: '1',
      );
      final episode = testMediaItem(
        id: 'episode-1',
        backend: MediaBackend.plex,
        kind: MediaKind.episode,
        title: 'Target Sequel',
        serverId: 'plex',
        libraryId: '1',
      );
      final hidden = testMediaItem(
        id: 'hidden-1',
        backend: MediaBackend.plex,
        kind: MediaKind.track,
        title: 'Target',
        serverId: 'plex',
        libraryId: '2',
      );
      manager.debugRegisterClientForTesting(
        _LibrariesClient(ServerId('plex'), searchResults: [movie, episode, hidden]),
      );

      final result = await service.searchAcrossServers('Target', limit: 1, hiddenLibraryKeys: {'plex:2'});

      expect(_hitIds(result), ['movie-1']);
      expect(result.candidates.map((item) => item.id), unorderedEquals(['movie-1', 'episode-1']));
    });

    test('each server is told only about its own hidden libraries', () async {
      // Global keys are cross-server; a backend that scopes its search needs
      // the bare library ids it actually owns, and none of its neighbour's.
      final alpha = _LibrariesClient(ServerId('alpha'));
      final beta = _LibrariesClient(ServerId('beta'));
      manager.debugRegisterClientForTesting(alpha);
      manager.debugRegisterClientForTesting(beta);

      await service.searchAcrossServers('Target', hiddenLibraryKeys: {'alpha:1', 'alpha:9', 'beta:1'});

      expect(alpha.lastExcludedLibraryIds, {'1', '9'});
      expect(beta.lastExcludedLibraryIds, {'1'});
      // People span libraries, so each backend drops hidden-only people itself
      // and needs the same scoping.
      expect(alpha.lastPeopleExcludedLibraryIds, {'1', '9'});
      expect(beta.lastPeopleExcludedLibraryIds, {'1'});
    });

    test('a failed or cancelled people search keeps that server\'s titles and success', () async {
      final failingPeople = testMediaItem(
        id: 'movie-a',
        backend: MediaBackend.plex,
        kind: MediaKind.movie,
        title: 'Target',
        serverId: 'a',
      );
      final cancelledPeople = testMediaItem(
        id: 'movie-b',
        backend: MediaBackend.plex,
        kind: MediaKind.movie,
        title: 'Target',
        serverId: 'b',
      );
      manager.debugRegisterClientForTesting(
        _LibrariesClient(
          ServerId('a'),
          searchResults: [failingPeople],
          peopleError: MediaServerHttpException(type: MediaServerHttpErrorType.connectionError, message: 'refused'),
        ),
      );
      manager.debugRegisterClientForTesting(
        _LibrariesClient(
          ServerId('b'),
          searchResults: [cancelledPeople],
          peopleError: MediaServerHttpException(type: MediaServerHttpErrorType.cancelled, message: 'closing'),
        ),
      );

      final result = await service.searchAcrossServers('Target');

      expect(_hitIds(result), unorderedEquals(['movie-a', 'movie-b']));
      expect(result.people, isEmpty);
      expect(result.succeededServerIds, {'a', 'b'});
      expect(result.failedServerIds, isEmpty);
      expect(result.cancelledServerIds, isEmpty);
    });

    test('titles and people rank on one scale', () async {
      // An exact title outranks a person whose name merely contains the
      // query; a person whose name is the query outranks a loose title.
      manager.debugRegisterClientForTesting(
        _LibrariesClient(
          ServerId('plex'),
          searchResults: [
            testMediaItem(
              id: 'oppenheimer',
              backend: MediaBackend.plex,
              kind: MediaKind.movie,
              title: 'Oppenheimer',
              serverId: 'plex',
            ),
            testMediaItem(
              id: 'waltz-with-bashir',
              backend: MediaBackend.plex,
              kind: MediaKind.movie,
              title: 'Waltz with Bashir',
              serverId: 'plex',
            ),
          ],
          peopleResults: [
            _person('38906', 'Brianna Oppenheimer', serverId: 'plex'),
            _person('38797', 'Christoph Waltz', serverId: 'plex'),
          ],
        ),
      );

      final byTitle = await service.searchAcrossServers('Oppenheimer');
      final byPerson = await service.searchAcrossServers('Christoph Waltz');

      expect(_hitIds(byTitle).take(2), ['oppenheimer', 'person:38906']);
      expect(_hitIds(byPerson).first, 'person:38797');
      expect(byPerson.people.map((person) => person.id), unorderedEquals(['38906', '38797']));
    });

    test('a query only people match still returns hits', () async {
      manager.debugRegisterClientForTesting(
        _LibrariesClient(ServerId('plex'), peopleResults: [_person('38797', 'Christoph Waltz', serverId: 'plex')]),
      );

      final result = await service.searchAcrossServers('Christoph Waltz');

      expect(_hitIds(result), ['person:38797']);
      expect(result.candidates, isEmpty);
      expect(result.succeededServerIds, {'plex'});
    });

    test('no hidden libraries passes an empty exclusion set', () async {
      final client = _LibrariesClient(ServerId('alpha'));
      manager.debugRegisterClientForTesting(client);

      await service.searchAcrossServers('Target');

      expect(client.lastExcludedLibraryIds, isEmpty);
    });

    test('searchAcrossServers overfetches and ranks before trimming across backends', () async {
      final plexRequests = <Uri>[];
      final jellyfinRequests = <Uri>[];

      final plexClient = testPlexClient(
        serverId: ServerId('plex-1'),
        serverName: 'Plex',
        httpClient: MockClient((req) async {
          plexRequests.add(req.url);
          if (req.url.path == '/library/search' && req.url.queryParameters['searchTypes'] == 'people') {
            return _json({
              'MediaContainer': {'SearchResult': <Object>[]},
            });
          }
          if (req.url.path == '/library/search') {
            return _json({
              'MediaContainer': {
                'SearchResult': [
                  {
                    'score': 100,
                    'Metadata': {'ratingKey': 'plex-movie', 'type': 'movie', 'title': 'Spider Man Returns'},
                  },
                ],
              },
            });
          }
          return http.Response('unexpected request', 500);
        }),
      );
      addTearDown(plexClient.close);
      manager.debugRegisterClientForTesting(plexClient);

      final jellyfinClient = JellyfinClient.forTesting(
        connection: _conn(),
        httpClient: MockClient((req) async {
          jellyfinRequests.add(req.url);
          if (req.url.path == '/Users/user-1/Views') {
            return _json({
              'Items': [
                {'Id': 'shows', 'Name': 'Shows', 'CollectionType': 'tvshows'},
              ],
            });
          }
          if (req.url.path == '/Items') {
            return _json({
              'Items': [
                {'Id': 'jf-show', 'Type': 'Series', 'Name': 'Spider‑Man'},
              ],
            });
          }
          if (req.url.path == '/Persons') {
            return _json({'Items': <Object>[]});
          }
          return http.Response('unexpected request', 500);
        }),
      );
      addTearDown(jellyfinClient.close);
      manager.debugRegisterJellyfinClientForTesting(jellyfinClient);

      final results = await service.searchAcrossServers('Spider Man', limit: 1);

      expect(_hitIds(results), ['jf-show']);
      // The winning hit carries the library it was found in — a scoped
      // request per visible library is the only way a Jellyfin search row
      // ever learns its library (#1970).
      final winner = (results.hits.single as MediaSearchHit).item;
      expect(winner.libraryId, 'shows');
      expect(winner.libraryTitle, 'Shows');
      final plexTitleRequest = plexRequests.singleWhere(
        (url) => url.path == '/library/search' && url.queryParameters['searchTypes'] != 'people',
      );
      expect(plexTitleRequest.queryParameters['query'], 'Spider Man');
      expect(plexTitleRequest.queryParameters['limit'], '100');
      expect(plexTitleRequest.queryParameters['searchTypes'], 'movies,tv,music,otherVideos');
      // Jellyfin search is always library-scoped: each visible library gets
      // its own /Items request with the full candidate budget, and a video
      // library issues no /Artists leg.
      final jfItemsRequest = jellyfinRequests.singleWhere((url) => url.path == '/Items');
      expect(jfItemsRequest.queryParameters['Limit'], '100');
      expect(jfItemsRequest.queryParameters['SearchTerm'], 'Spider Man');
      expect(jfItemsRequest.queryParameters['ParentId'], 'shows');
      expect(jellyfinRequests.where((url) => url.path == '/Artists'), isEmpty);
    });

    test('getOnDeckFromAllServers forwards preview limit to clients', () async {
      final captured = registerContinueWatchingPlex([
        {'ratingKey': 'movie-1', 'type': 'movie', 'title': 'Movie 1'},
      ]);

      final result = await service.getOnDeckFromAllServers(limit: 21);

      expect(result.items.map((item) => item.id), ['movie-1']);
      expect(result.succeededServerIds, {'plex-1'});
      expect(captured.single.path, '/hubs');
      expect(captured.single.queryParameters['count'], '21');
    });

    test('getOnDeckFromAllServers filters hidden Plex continue-watching libraries', () async {
      registerContinueWatchingPlex([
        {
          'ratingKey': 'movie-visible',
          'type': 'movie',
          'title': 'Visible Movie',
          'lastViewedAt': 100,
          'librarySectionID': 1,
        },
        {
          'ratingKey': 'movie-hidden',
          'type': 'movie',
          'title': 'Hidden Movie',
          'lastViewedAt': 200,
          'librarySectionID': 2,
        },
      ]);

      final result = await service.getOnDeckFromAllServers(limit: 10, hiddenLibraryKeys: {'plex-1:2'});

      expect(result.items.map((item) => item.id), ['movie-visible']);
      expect(result.succeededServerIds, {'plex-1'});
    });

    test('getOnDeckFromAllServers hides duplicate show entries by stable show ids', () async {
      var failIdentity = false;
      registerContinueWatchingPlex(
        [
          {
            'ratingKey': 'old-episode',
            'type': 'episode',
            'title': 'Episode 1',
            'grandparentRatingKey': 'old-show',
            'grandparentTitle': 'Shared Show',
            'guid': 'plex://episode/shared-episode-1',
            'lastViewedAt': 100,
            'librarySectionID': 1,
          },
          {
            'ratingKey': 'new-episode',
            'type': 'episode',
            'title': 'Episode 2',
            'grandparentRatingKey': 'new-show',
            'grandparentTitle': 'Shared Show',
            'guid': 'plex://episode/shared-episode-2',
            'lastViewedAt': 200,
            'librarySectionID': 2,
          },
        ],
        metadata: (ratingKey) {
          if (failIdentity) return null;
          if (ratingKey != 'old-show' && ratingKey != 'new-show') return null;
          return {
            'ratingKey': ratingKey,
            'type': 'show',
            'title': 'Shared Show',
            'Guid': [
              {'id': 'tvdb://12345'},
            ],
          };
        },
      );

      final result = await service.getOnDeckFromAllServers(limit: 10);

      expect(result.items.map((item) => item.id), ['new-episode']);
      expect(result.succeededServerIds, {'plex-1'});
      failIdentity = true;
      final refreshed = await service.getOnDeckFromAllServers(limit: 10);
      expect(refreshed.items.map((item) => item.id), ['new-episode']);
    });

    test('getOnDeckFromAllServers prefers the locally last-played duplicate sibling', () async {
      // Two libraries carry the same show (1080p + 4K, matched by tvdb id);
      // the server syncs watch state so lastViewedAt favours neither
      // reliably. The locally recorded play must decide the surviving card —
      // and it must keep the winner in the group's original shelf slot,
      // ahead of the unrelated movie sorted between the two episodes (#1492).
      registerContinueWatchingPlex(
        [
          {
            'ratingKey': 'hd-episode',
            'type': 'episode',
            'title': 'Episode 1',
            'grandparentRatingKey': 'hd-show',
            'grandparentTitle': 'Shared Show',
            'guid': 'plex://episode/shared-episode-hd',
            'lastViewedAt': 200,
            'librarySectionID': 1,
          },
          {'ratingKey': 'movie-between', 'type': 'movie', 'title': 'Unrelated Movie', 'lastViewedAt': 150},
          {
            'ratingKey': 'uhd-episode',
            'type': 'episode',
            'title': 'Episode 1',
            'grandparentRatingKey': 'uhd-show',
            'grandparentTitle': 'Shared Show',
            'guid': 'plex://episode/shared-episode-uhd',
            'lastViewedAt': 100,
            'librarySectionID': 2,
          },
        ],
        metadata: (ratingKey) {
          if (ratingKey != 'hd-show' && ratingKey != 'uhd-show') return null;
          return {
            'ratingKey': ratingKey,
            'type': 'show',
            'title': 'Shared Show',
            'Guid': [
              {'id': 'tvdb://12345'},
            ],
          };
        },
      );

      // The user last played something in the 4K library's show tree.
      final settings = await SettingsService.getInstance();
      await settings.write(SettingsService.localLastPlayedAt, {'plex-1:uhd-show': 999999});

      final result = await service.getOnDeckFromAllServers(limit: 10);

      // uhd-episode wins the duplicate group and takes the group's slot
      // (before the movie); without local history hd-episode (newest
      // lastViewedAt) would have survived.
      expect(result.items.map((item) => item.id), ['uhd-episode', 'movie-between']);
    });

    test('getOnDeckFromAllServers prefers a duplicate recorded by item key', () async {
      registerContinueWatchingPlex(
        [
          {
            'ratingKey': 'movie-hd',
            'type': 'movie',
            'title': 'Shared Movie',
            'guid': 'plex://movie/shared-movie',
            'lastViewedAt': 200,
            'librarySectionID': 1,
          },
          {
            'ratingKey': 'movie-uhd',
            'type': 'movie',
            'title': 'Shared Movie',
            'guid': 'plex://movie/shared-movie',
            'lastViewedAt': 100,
            'librarySectionID': 2,
          },
        ],
        metadata: (ratingKey) {
          if (ratingKey != 'movie-hd' && ratingKey != 'movie-uhd') return null;
          return {
            'ratingKey': ratingKey,
            'type': 'movie',
            'title': 'Shared Movie',
            'Guid': [
              {'id': 'tmdb://777'},
            ],
          };
        },
      );

      final settings = await SettingsService.getInstance();
      await settings.write(SettingsService.localLastPlayedAt, {'plex-1:movie-uhd': 999999});

      final result = await service.getOnDeckFromAllServers(limit: 10);

      expect(result.items.map((item) => item.id), ['movie-uhd']);
    });

    test('getOnDeckFromAllServers keeps duplicate titles without stable ids', () async {
      registerContinueWatchingPlex(
        [
          {
            'ratingKey': 'old-unmatched',
            'type': 'episode',
            'title': 'Episode 1',
            'grandparentRatingKey': 'old-unmatched-show',
            'grandparentTitle': 'Shared Show',
            'guid': 'com.plexapp.agents.none://old-unmatched',
            'lastViewedAt': 100,
          },
          {
            'ratingKey': 'new-unmatched',
            'type': 'episode',
            'title': 'Episode 2',
            'grandparentRatingKey': 'new-unmatched-show',
            'grandparentTitle': 'Shared Show',
            'guid': 'com.plexapp.agents.none://new-unmatched',
            'lastViewedAt': 200,
          },
        ],
        metadata: (ratingKey) {
          if (ratingKey != 'old-unmatched-show' && ratingKey != 'new-unmatched-show') return null;
          return {'ratingKey': ratingKey, 'type': 'show', 'title': 'Shared Show'};
        },
      );

      final result = await service.getOnDeckFromAllServers(limit: 10);

      expect(result.items.map((item) => item.id), ['new-unmatched', 'old-unmatched']);
      expect(result.succeededServerIds, {'plex-1'});
    });

    test('per-library hubs skip playback rows and fetch in bounded batches', () async {
      final captured = <Uri>[];
      var activeLatest = 0;
      var maxActiveLatest = 0;

      final client = JellyfinClient.forTesting(
        connection: _conn(),
        httpClient: MockClient((req) async {
          captured.add(req.url);
          if (req.url.path == '/Users/user-1/Views') {
            return _json({
              'Items': [
                {'Id': 'lib-1', 'Name': 'Lib 1', 'CollectionType': 'movies'},
                {'Id': 'lib-2', 'Name': 'Lib 2', 'CollectionType': 'movies'},
                {'Id': 'lib-3', 'Name': 'Lib 3', 'CollectionType': 'tvshows'},
                {'Id': 'lib-4', 'Name': 'Lib 4', 'CollectionType': 'tvshows'},
              ],
            });
          }
          if (req.url.path == '/Users/user-1/Items/Latest') {
            activeLatest++;
            if (activeLatest > maxActiveLatest) maxActiveLatest = activeLatest;
            try {
              await Future<void>.delayed(const Duration(milliseconds: 10));
              final parentId = req.url.queryParameters['ParentId']!;
              return _json({
                'Items': [
                  {'Id': 'item-$parentId', 'Type': 'Movie', 'Name': 'Latest $parentId'},
                ],
              });
            } finally {
              activeLatest--;
            }
          }
          return http.Response('unexpected request', 500);
        }),
      );
      addTearDown(client.close);
      manager.debugRegisterJellyfinClientForTesting(client);

      final result = await service.getHubsFromAllServers(useGlobalHubs: false, includePlaybackHubs: false);
      final hubs = result.hubs;

      expect(result.succeededServerIds, {'srv-1'});
      expect(hubs.map((h) => h.identifier), [
        'library.lib-1.recent',
        'library.lib-2.recent',
        'library.lib-3.recent',
        'library.lib-4.recent',
      ]);
      expect(hubs.map((h) => h.items.single.id), ['item-lib-1', 'item-lib-2', 'item-lib-3', 'item-lib-4']);
      expect(maxActiveLatest, lessThanOrEqualTo(3));
      expect(captured.where((uri) => uri.path == '/UserItems/Resume' || uri.path == '/Shows/NextUp'), isEmpty);
      expect(
        captured.where((uri) => uri.path == '/Users/user-1/Items/Latest').map((uri) => uri.queryParameters['ParentId']),
        ['lib-1', 'lib-3', 'lib-2', 'lib-4'],
      );
      expect(
        captured.where((uri) => uri.path == '/Users/user-1/Items/Latest').map((uri) => uri.queryParameters['Limit']),
        everyElement(defaultHubPreviewLimit.toString()),
      );
    });

    test('global home layout falls back to per-library hubs for Jellyfin', () async {
      final captured = <Uri>[];

      final client = JellyfinClient.forTesting(
        connection: _conn(),
        httpClient: MockClient((req) async {
          captured.add(req.url);
          if (req.url.path == '/Users/user-1/Views') {
            return _json({
              'Items': [
                {'Id': 'movies', 'Name': 'Movies', 'CollectionType': 'movies'},
                {'Id': 'shows', 'Name': 'Shows', 'CollectionType': 'tvshows'},
              ],
            });
          }
          if (req.url.path == '/Users/user-1/Items/Latest') {
            final parentId = req.url.queryParameters['ParentId'];
            return switch (parentId) {
              'movies' => _json({
                'Items': [
                  {'Id': 'movie-1', 'Type': 'Movie', 'Name': 'Latest Movie'},
                ],
              }),
              'shows' => _json({
                'Items': [
                  {'Id': 'show-1', 'Type': 'Series', 'Name': 'Latest Show'},
                ],
              }),
              _ => http.Response('mixed latest should not be requested', 500),
            };
          }
          return http.Response('unexpected request', 500);
        }),
      );
      addTearDown(client.close);
      manager.debugRegisterJellyfinClientForTesting(client);

      final result = await service.getHubsFromAllServers(useGlobalHubs: true, includePlaybackHubs: false);
      final hubs = result.hubs;

      expect(result.succeededServerIds, {'srv-1'});
      expect(hubs.map((h) => h.identifier), ['library.movies.recent', 'library.shows.recent']);
      expect(hubs.map((h) => h.items.single.id), ['movie-1', 'show-1']);
      expect(captured.where((uri) => uri.path == '/Users/user-1/Views'), hasLength(1));
      expect(
        captured.where((uri) => uri.path == '/Users/user-1/Items/Latest').map((uri) => uri.queryParameters['ParentId']),
        ['movies', 'shows'],
      );
      expect(
        captured.where((uri) => uri.path == '/Users/user-1/Items/Latest').map((uri) => uri.queryParameters['Limit']),
        everyElement(defaultHubPreviewLimit.toString()),
      );
    });

    test('per-library home rows include clip and music libraries and skip photo (#1476)', () async {
      final captured = <Uri>[];

      final client = JellyfinClient.forTesting(
        connection: _conn(),
        httpClient: MockClient((req) async {
          captured.add(req.url);
          if (req.url.path == '/Users/user-1/Views') {
            return _json({
              'Items': [
                {'Id': 'movies', 'Name': 'Movies', 'CollectionType': 'movies'},
                {'Id': 'mv', 'Name': 'Music Videos', 'CollectionType': 'musicvideos'},
                {'Id': 'home-vids', 'Name': 'Home Videos', 'CollectionType': 'homevideos'},
                {'Id': 'music', 'Name': 'Music', 'CollectionType': 'music'},
                {'Id': 'photos', 'Name': 'Photos', 'CollectionType': 'photos'},
              ],
            });
          }
          if (req.url.path == '/Users/user-1/Items/Latest') {
            final parentId = req.url.queryParameters['ParentId'];
            return switch (parentId) {
              'movies' => _json({
                'Items': [
                  {'Id': 'movie-1', 'Type': 'Movie', 'Name': 'Latest Movie'},
                ],
              }),
              'mv' => _json({
                'Items': [
                  {'Id': 'mv-1', 'Type': 'MusicVideo', 'Name': 'Latest Music Video'},
                ],
              }),
              'home-vids' => _json({
                'Items': [
                  {'Id': 'vid-1', 'Type': 'Video', 'Name': 'Latest Home Video'},
                ],
              }),
              'music' => _json({
                'Items': [
                  {'Id': 'album-1', 'Type': 'MusicAlbum', 'Name': 'Latest Album'},
                ],
              }),
              _ => http.Response('latest should not be requested for $parentId', 500),
            };
          }
          // Music library's played-track rows — empty so only the Latest
          // Albums hub survives.
          if (req.url.path == '/Items' && req.url.queryParameters['Filters'] == 'IsPlayed') {
            return _json({'Items': const <Object>[]});
          }
          return http.Response('unexpected request', 500);
        }),
      );
      addTearDown(client.close);
      manager.debugRegisterJellyfinClientForTesting(client);

      final result = await service.getHubsFromAllServers(useGlobalHubs: true, includePlaybackHubs: false);
      final hubs = result.hubs;

      expect(result.succeededServerIds, {'srv-1'});
      expect(hubs.map((h) => h.identifier), [
        'library.movies.recent',
        'library.mv.recent',
        'library.home-vids.recent',
        'library.music.latestalbums',
      ]);
      expect(hubs[1].items.single.kind, MediaKind.clip);
      expect(hubs[3].items.single.kind, MediaKind.album);
      expect(
        captured.where((uri) => uri.path == '/Users/user-1/Items/Latest').map((uri) => uri.queryParameters['ParentId']),
        ['movies', 'mv', 'home-vids', 'music'],
      );
      expect(
        captured.where((uri) => uri.path == '/Items' && uri.queryParameters['Filters'] == 'IsPlayed'),
        isEmpty,
        reason: 'the home screen excludes playback-derived music rows',
      );
      // Music Latest returns album FOLDER dtos — count/user-data fields would
      // each cost a recursive per-album COUNT query (#1552).
      final musicLatest = captured.singleWhere(
        (uri) => uri.path == '/Users/user-1/Items/Latest' && uri.queryParameters['ParentId'] == 'music',
      );
      expect(musicLatest.queryParameters['Fields'], 'PremiereDate,OriginalTitle,SortName,DateCreated');
      expect(musicLatest.queryParameters['EnableUserData'], 'false');
      // Video Latest rows carry the same risk: `/Items/Latest` groups a TV
      // library by series, so the rows are Series FOLDER dtos and the count
      // fields cost a per-row COUNT each (#1784). Watch state survives via
      // UserData.UnplayedItemCount, so the hub row set asks for neither.
      final movieLatest = captured.singleWhere(
        (uri) => uri.path == '/Users/user-1/Items/Latest' && uri.queryParameters['ParentId'] == 'movies',
      );
      expect(movieLatest.queryParameters['Fields'], 'Overview,DateCreated');
      expect(movieLatest.queryParameters.containsKey('EnableUserData'), isFalse);
    });

    test('MediaBrowser per-library home rows follow the user library order across servers (#2669)', () async {
      Future<http.Response> respond(http.Request req) async {
        if (req.url.path == '/Users/user-1/Views') {
          return _json({
            'Items': [
              {'Id': 'movies', 'Name': 'Movies', 'CollectionType': 'movies'},
              {'Id': 'music', 'Name': 'Music', 'CollectionType': 'music'},
            ],
          });
        }
        if (req.url.path == '/Users/user-1/Items/Latest') {
          final parentId = req.url.queryParameters['ParentId'];
          return _json({
            'Items': [
              {'Id': 'latest-$parentId', 'Type': parentId == 'music' ? 'MusicAlbum' : 'Movie', 'Name': 'Latest'},
            ],
          });
        }
        return http.Response('unexpected request', 500);
      }

      final jellyfin = testJellyfinClient(
        connection: testJellyfinConnection(machineId: 'jellyfin'),
        handler: respond,
      );
      final emby = testEmbyClient(
        connection: testEmbyConnection(machineId: 'emby'),
        handler: respond,
      );
      addTearDown(jellyfin.close);
      addTearDown(emby.close);
      manager.debugRegisterJellyfinClientForTesting(jellyfin);
      manager.debugRegisterJellyfinClientForTesting(emby);

      final hubs = (await service.getHubsFromAllServers(useGlobalHubs: true, includePlaybackHubs: false)).hubs;
      MediaLibrary library(String serverId, String id) =>
          MediaLibrary(id: id, backend: MediaBackend.jellyfin, title: id, serverId: ServerId(serverId));
      // Interleaved across servers and against each server's own view order.
      sortMediaHubsByLibraryOrder(hubs, [
        library('emby', 'music'),
        library('jellyfin', 'movies'),
        library('emby', 'movies'),
        library('jellyfin', 'music'),
      ]);

      expect(hubs.map((hub) => '${hub.serverId} ${hub.identifier}'), [
        'emby library.music.latestalbums',
        'jellyfin library.movies.recent',
        'emby library.movies.recent',
        'jellyfin library.music.latestalbums',
      ]);
    });

    test('music library recommendations retain recently and most-played rows', () async {
      final captured = <Uri>[];
      final client = JellyfinClient.forTesting(
        connection: _conn(),
        httpClient: MockClient((req) async {
          captured.add(req.url);
          if (req.url.path == '/Users/user-1/Items/Latest') {
            return _json([
              {'Id': 'album-1', 'Type': 'MusicAlbum', 'Name': 'Latest Album'},
            ]);
          }
          if (req.url.path == '/Items' && req.url.queryParameters['Filters'] == 'IsPlayed') {
            final sortBy = req.url.queryParameters['SortBy'];
            return _json({
              'Items': [
                {
                  'Id': sortBy == 'DatePlayed' ? 'recent-track' : 'most-played-track',
                  'Type': 'Audio',
                  'Name': sortBy == 'DatePlayed' ? 'Recent Track' : 'Most Played Track',
                },
              ],
            });
          }
          return http.Response('unexpected request', 500);
        }),
      );
      addTearDown(client.close);

      final hubs = await client.fetchLibraryHubs(
        'music',
        libraryName: 'Music',
        libraryKind: MediaKind.artist,
        includePlaybackHubs: true,
      );

      expect(hubs.map((hub) => hub.identifier), [
        'library.music.latestalbums',
        'library.music.recentlyplayed',
        'library.music.mostplayed',
      ]);
      final playedQueries = captured
          .where((uri) => uri.path == '/Items' && uri.queryParameters['Filters'] == 'IsPlayed')
          .toList();
      expect(playedQueries.map((uri) => uri.queryParameters['SortBy']), ['DatePlayed', 'PlayCount']);
      // Audio LEAF dtos: UserData stays (cheap, drives play state); the
      // folder count fields and Overview are dropped.
      expect(playedQueries.map((uri) => uri.queryParameters['Fields']).toSet(), {
        'UserData,PremiereDate,OriginalTitle,SortName',
      });
    });

    test('Plex home layout keeps promoted hubs instead of splitting by preview libraries', () async {
      final captured = <Uri>[];

      final client = testPlexClient(
        serverId: ServerId('plex-1'),
        serverName: 'Plex',
        promotedHubKey: '/hubs/promoted',
        httpClient: MockClient((req) async {
          captured.add(req.url);
          if (req.url.path == '/library/sections') {
            return _json({
              'MediaContainer': {
                'Directory': [
                  {'key': '2', 'type': 'show', 'title': 'TV Shows'},
                ],
              },
            });
          }
          if (req.url.path == '/hubs/sections/2') {
            return _json({
              'MediaContainer': {'Hub': []},
            });
          }
          if (req.url.path == '/library/sections/2/recentlyAdded') {
            return _json({
              'MediaContainer': {'size': 0, 'Metadata': []},
            });
          }
          if (req.url.path == '/hubs/promoted') {
            return _json({
              'MediaContainer': {
                'Hub': [
                  {
                    'key': '/hubs/home/recentlyAdded?type=2',
                    'title': 'Recently Added TV',
                    'type': 'mixed',
                    'hubIdentifier': 'home.television.recent',
                    'size': 7,
                    'more': true,
                    'Metadata': [
                      for (var i = 1; i <= 7; i++)
                        {
                          'ratingKey': 'show-$i',
                          'type': 'show',
                          'title': 'Show $i',
                          'librarySectionID': i,
                          'librarySectionTitle': 'Library $i',
                        },
                    ],
                  },
                ],
              },
            });
          }
          return http.Response('unexpected request', 500);
        }),
      );
      addTearDown(client.close);
      manager.debugRegisterClientForTesting(client);

      final result = await service.getHubsFromAllServers(useGlobalHubs: true, includePlaybackHubs: false);
      final hubs = result.hubs;

      expect(result.succeededServerIds, {'plex-1'});
      expect(hubs, hasLength(1));
      expect(hubs.single.title, 'Recently Added TV');
      expect(hubs.single.identifier, 'home.television.recent');
      expect(hubs.single.libraryId, isNull);
      expect(hubs.single.items, hasLength(7));
      expect(captured.map((uri) => uri.path), [
        '/library/sections',
        '/hubs/promoted',
        '/hubs/sections/2',
        '/library/sections/2/recentlyAdded',
      ]);
      expect(
        captured.singleWhere((uri) => uri.path == '/hubs/promoted').queryParameters['count'],
        defaultHubPreviewLimit.toString(),
      );
    });

    test('Plex includes recent rows from each visible library beyond the per-row item limit', () async {
      final client = testPlexClient(
        serverId: ServerId('plex-1'),
        promotedHubKey: '/hubs/promoted',
        httpClient: MockClient((req) async {
          if (req.url.path == '/library/sections') {
            return _json({
              'MediaContainer': {
                'Directory': [
                  for (var i = 1; i <= 3; i++) {'key': '$i', 'type': 'show', 'title': 'Shows $i'},
                ],
              },
            });
          }
          if (req.url.path == '/hubs/promoted') {
            return _json({
              'MediaContainer': {'Hub': []},
            });
          }
          if (req.url.path.startsWith('/hubs/sections/')) {
            final id = req.url.path.split('/').last;
            return _json({
              'MediaContainer': {
                'Hub': [
                  {
                    'key': '/library/sections/$id/recentlyAdded',
                    'title': 'Recently Added in Shows $id',
                    'type': 'show',
                    'hubIdentifier': 'tv.recent',
                    'size': 1,
                    'Metadata': [
                      {'ratingKey': 'show-$id', 'type': 'show', 'title': 'Show $id'},
                    ],
                  },
                ],
              },
            });
          }
          return http.Response('unexpected request', 500);
        }),
      );
      addTearDown(client.close);
      manager.debugRegisterClientForTesting(client);
      final result = await service.getHubsFromAllServers(limit: 1, hiddenLibraryKeys: {'plex-1:2'});
      expect(result.hubs.map((hub) => hub.libraryId), ['1', '3']);
      expect(result.hubs.map((hub) => hub.items.single.id), ['show-1', 'show-3']);
    });

    test('Plex recent shelves replace overlapping promoted rows and group episodes by show', () async {
      final client = testPlexClient(
        serverId: ServerId('plex-1'),
        promotedHubKey: '/hubs/promoted',
        httpClient: MockClient((req) async {
          if (req.url.path == '/library/sections') {
            return _json({
              'MediaContainer': {
                'Directory': [
                  {'key': '2', 'type': 'show', 'title': 'Shows'},
                ],
              },
            });
          }
          final episodes = [
            for (var i = 1; i <= 3; i++)
              {
                'ratingKey': 'ep-$i',
                'type': 'episode',
                'title': 'Episode $i',
                'grandparentRatingKey': 'show',
                'grandparentTitle': 'Series',
                'grandparentThumb': '/show/poster',
                'librarySectionID': 2,
              },
          ];
          if (req.url.path == '/hubs/promoted' || req.url.path == '/hubs/sections/2') {
            return _json({
              'MediaContainer': {
                'Hub': [
                  {
                    'key': '/library/sections/2/recentlyAdded',
                    'title': 'Recently Added',
                    'type': 'episode',
                    'hubIdentifier': 'tv.recentlyadded',
                    'size': 3,
                    'Metadata': episodes,
                  },
                ],
              },
            });
          }
          return http.Response('unexpected', 500);
        }),
      );
      addTearDown(client.close);
      manager.debugRegisterClientForTesting(client);
      final result = await service.getHubsFromAllServers();
      expect(result.hubs, hasLength(1));
      expect(result.hubs.single.items, hasLength(1));
      expect(result.hubs.single.items.single.id, 'show');
      expect(result.hubs.single.items.single.kind, MediaKind.show);
      expect(result.hubs.single.items.single.thumbPath, '/show/poster');
    });

    test('Plex fetches recent items directly if a library hub omits them', () async {
      final client = testPlexClient(
        serverId: ServerId('plex-1'),
        promotedHubKey: '/hubs/promoted',
        httpClient: MockClient((req) async {
          switch (req.url.path) {
            case '/library/sections':
              return _json({
                'MediaContainer': {
                  'Directory': [
                    {'key': '2', 'type': 'show', 'title': 'TV Shows'},
                  ],
                },
              });
            case '/hubs/promoted':
            case '/hubs/sections/2':
              return _json({
                'MediaContainer': {'Hub': []},
              });
            case '/library/sections/2/recentlyAdded':
              return _json({
                'MediaContainer': {
                  'size': 1,
                  'Metadata': [
                    {'ratingKey': 'new-show', 'type': 'show', 'title': 'New'},
                  ],
                },
              });
            default:
              return http.Response('unexpected request', 500);
          }
        }),
      );
      addTearDown(client.close);
      manager.debugRegisterClientForTesting(client);
      final result = await service.getHubsFromAllServers(limit: 1);
      expect(result.hubs.single.libraryId, '2');
      expect(result.hubs.single.items.single.id, 'new-show');
      expect(result.hubs.single.items.single.libraryId, '2');
    });

    test('Plex home layout appends music library hubs the promoted endpoint excludes', () async {
      final captured = <Uri>[];

      final client = testPlexClient(
        serverId: ServerId('plex-1'),
        serverName: 'Plex',
        promotedHubKey: '/hubs/promoted',
        httpClient: MockClient((req) async {
          captured.add(req.url);
          if (req.url.path == '/library/sections') {
            return _json({
              'MediaContainer': {
                'Directory': [
                  {'key': '1', 'type': 'movie', 'title': 'Movies'},
                  {'key': '9', 'type': 'artist', 'title': 'Music'},
                ],
              },
            });
          }
          if (req.url.path == '/hubs/promoted') {
            return _json({
              'MediaContainer': {
                'Hub': [
                  {
                    'key': '/hubs/home/recentlyAdded?type=1',
                    'title': 'Recently Added Movies',
                    'type': 'movie',
                    'hubIdentifier': 'home.movies.recent',
                    'size': 1,
                    'Metadata': [
                      {'ratingKey': 'movie-1', 'type': 'movie', 'title': 'Movie', 'librarySectionID': 1},
                    ],
                  },
                ],
              },
            });
          }
          if (req.url.path == '/hubs/sections/1') {
            return _json({
              'MediaContainer': {'Hub': []},
            });
          }
          if (req.url.path == '/library/sections/1/recentlyAdded') {
            return _json({
              'MediaContainer': {'size': 0, 'Metadata': []},
            });
          }
          if (req.url.path == '/hubs/sections/9') {
            return _json({
              'MediaContainer': {
                'Hub': [
                  {
                    'key': '/library/sections/9/recentlyAdded',
                    'title': 'Recently Added Music',
                    'type': 'album',
                    'hubIdentifier': 'music.recent',
                    'size': 1,
                    'Metadata': [
                      {'ratingKey': 'album-1', 'type': 'album', 'title': 'Album', 'librarySectionID': 9},
                    ],
                  },
                ],
              },
            });
          }
          return http.Response('unexpected request', 500);
        }),
      );
      addTearDown(client.close);
      manager.debugRegisterClientForTesting(client);

      final result = await service.getHubsFromAllServers(useGlobalHubs: true, includePlaybackHubs: false);
      final hubs = result.hubs;

      expect(result.succeededServerIds, {'plex-1'});
      expect(hubs.map((h) => h.identifier), ['home.movies.recent', 'music.recent']);
      expect(hubs[1].items.single.kind, MediaKind.album);
      expect(captured.where((uri) => uri.path.startsWith('/hubs/sections/')).map((uri) => uri.path), [
        '/hubs/sections/1',
        '/hubs/sections/9',
      ]);
    });

    test('Plex server with a failed global leg is not marked succeeded by the optional music append', () async {
      // /hubs/promoted failures are recorded in diagnostics and returned as []
      // (never thrown), so only the success accounting separates "promoted
      // hubs are gone" from "promoted hubs are empty". Counting the optional
      // music leg as server success let DiscoverProvider replace every cached
      // movie/TV home row with the lone music row.
      final client = testPlexClient(
        serverId: ServerId('plex-1'),
        serverName: 'Plex',
        promotedHubKey: '/hubs/promoted',
        httpClient: MockClient((req) async {
          if (req.url.path == '/library/sections') {
            return _json({
              'MediaContainer': {
                'Directory': [
                  {'key': '1', 'type': 'movie', 'title': 'Movies'},
                  {'key': '9', 'type': 'artist', 'title': 'Music'},
                ],
              },
            });
          }
          if (req.url.path == '/hubs/promoted') {
            return http.Response('server error', 500);
          }
          if (req.url.path == '/hubs/sections/9') {
            return _json({
              'MediaContainer': {
                'Hub': [
                  {
                    'key': '/library/sections/9/recentlyAdded',
                    'title': 'Recently Added Music',
                    'type': 'album',
                    'hubIdentifier': 'music.recent',
                    'size': 1,
                    'Metadata': [
                      {'ratingKey': 'album-1', 'type': 'album', 'title': 'Album', 'librarySectionID': 9},
                    ],
                  },
                ],
              },
            });
          }
          return http.Response('unexpected request', 500);
        }),
      );
      addTearDown(client.close);
      manager.debugRegisterClientForTesting(client);

      final result = await service.getHubsFromAllServers(useGlobalHubs: true, includePlaybackHubs: false);

      expect(result.succeededServerIds, isEmpty, reason: 'the optional music leg must not vouch for the server');
      expect(result.failedServerIds, {'plex-1'});
      // The music rows that did arrive are still delivered.
      expect(result.hubs.map((h) => h.identifier), ['music.recent']);
    });
  });
}
