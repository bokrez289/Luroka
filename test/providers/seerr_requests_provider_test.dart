import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';
import 'package:luroka/media/ids.dart';
import 'package:luroka/media/library_query.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_server_client.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/models/seerr/seerr_session.dart';
import 'package:luroka/profiles/profile.dart';
import 'package:luroka/providers/hidden_libraries_provider.dart';
import 'package:luroka/providers/seerr_account_provider.dart';
import 'package:luroka/providers/seerr_requests_provider.dart';
import 'package:luroka/services/catalog/catalog_library_matcher.dart';
import 'package:luroka/services/data_aggregation_service.dart';
import 'package:luroka/services/seerr/seerr_auth_service.dart';
import 'package:luroka/utils/media_server_http_client.dart';

import '../test_helpers/http_fixtures.dart';
import '../test_helpers/library_lookup.dart';
import '../test_helpers/media_items.dart';
import '../test_helpers/multi_server_fixtures.dart';
import '../test_helpers/prefs.dart';
import '../test_helpers/profile_stack.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();

  test('ready alerts require the requested season in a visible library and survive reopening', () async {
    resetSharedPreferencesForTest();
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    final stack = await ProfileStack.create();
    addTearDown(stack.dispose);
    final adult = Profile.local(id: 'alice', displayName: 'Alice', createdAt: DateTime(2026));
    final other = Profile.local(id: 'bob', displayName: 'Bob', createdAt: DateTime(2026));
    await stack.active.activate(adult);
    final server = _Server();
    final servers = testMultiServer(clients: [server]).provider;
    final hidden = HiddenLibrariesProvider(storageService: stack.storage, profileId: adult.id);
    addTearDown(hidden.dispose);
    final matcher = _Matcher(servers, server);
    addTearDown(matcher.dispose);
    var status = 2;
    var thirdSeasonStatus = 3;
    List<int>? exactEpisodes;
    var requestsRead = 0;
    final account = SeerrAccountProvider(
      authService: SeerrAuthService(
        httpClientFactory: () => MockClient((request) async {
          switch (request.url.path) {
            case '/api/v1/request':
              requestsRead++;
              return jsonResponse({
                'results': [
                  {
                    'id': 42,
                    'type': 'tv',
                    'status': status == 2 ? 1 : 2,
                    'requestedBy': {'id': 7},
                    'media': {'tmdbId': 11, 'status': status},
                    'seasons': [
                      {'seasonNumber': 2, 'episodeNumbers': ?exactEpisodes},
                      {'seasonNumber': 3, 'status': status == 2 ? 1 : 2},
                    ],
                  },
                  {
                    'id': 43,
                    'type': 'movie',
                    'status': 1,
                    'requestedBy': {'id': 8},
                    'media': {'tmdbId': 11, 'status': 2},
                  },
                ],
                'pageInfo': {'results': 2},
              });
            case '/api/v1/tv/11':
              return jsonResponse({
                'id': 11,
                'name': 'A series',
                'mediaInfo': {
                  'status': status,
                  'seasons': [
                    {'seasonNumber': 1, 'status': 5},
                    {'seasonNumber': 2, 'status': status},
                    {'seasonNumber': 3, 'status': thirdSeasonStatus},
                  ],
                },
              });
            default:
              return jsonResponse({'initialized': true});
          }
        }),
      ),
    );
    addTearDown(account.dispose);
    SeerrRequestsProvider create() =>
        SeerrRequestsProvider(adult.id, account, stack.active, servers, hidden, matcher, stack.storage);
    final requests = create();
    addTearDown(requests.dispose);
    await requests.refresh();
    expect(requests.connected, isFalse);
    expect(requestsRead, 0);

    await account.onActiveProfileChanged(adult.id);
    await account.adoptSession(
      const SeerrSession(
        baseUrl: 'https://seerr.example.com',
        method: SeerrAuthMethod.local,
        identifier: 'alice',
        secret: '',
        cookie: 'test',
        userId: 7,
        permissions: 2,
        displayName: 'Alice',
        instanceLabel: 'Seerr',
        createdAt: 0,
      ),
    );
    await requests.refresh();
    expect(requests.entries.single.progress, RequestProgress.pending);
    expect(requests.searchProgressFor(MediaKind.show, 11), RequestProgress.pending);
    expect(requests.searchProgressFor(MediaKind.movie, 11), isNull);
    expect(requests.entries.single.seasons[3], RequestProgress.pending);
    expect(requests.notices, isEmpty);

    status = 5;
    await requests.refresh();
    expect(requests.entries.single.progress, RequestProgress.availableInSeerr);
    expect(requests.entries.single.seasons, {2: RequestProgress.availableInSeerr, 3: RequestProgress.processing});
    expect(requests.searchProgressFor(MediaKind.show, 11), RequestProgress.processing);
    expect(requests.notices, isEmpty, reason: 'Season 1 is in the library; the request covers Season 2');

    server.hasRequestedSeason = true;
    await requests.refresh();
    final notice = requests.notices.single;
    expect(notice.season, 2);
    expect(notice.target.item.id, 'episode-2');
    expect(notice.entry.playableSeasons[2]?.id, 'season-2');
    expect(requests.singleLibraryTitle(notice.entry)?.id, 'series');
    expect(requests.canArchive(notice.entry), isFalse, reason: 'Season 3 is still processing');
    matcher.secondLibrary = true;
    await requests.refresh();
    expect(requests.singleLibraryTitle(requests.entries.single), isNull);
    matcher.secondLibrary = false;
    await requests.markReady(opened: false, keys: [notice.entry.key(notice.season)]);
    expect(requests.notices, isEmpty);
    expect(requests.unopenedCount, 1);
    final reopened = create();
    addTearDown(reopened.dispose);
    await reopened.refresh();
    expect(reopened.notices, isEmpty);
    expect(reopened.unopenedCount, 1);
    await reopened.clearReady();
    expect(reopened.ready, isEmpty);
    expect(reopened.entries.single.seasons.keys, containsAll([2, 3]));
    final afterClear = create();
    addTearDown(afterClear.dispose);
    await afterClear.refresh();
    expect(afterClear.ready, isEmpty);
    await reopened.clearReady(restore: true);
    expect(reopened.ready.single.season, 2);
    await reopened.markReady(opened: true, keys: [notice.entry.key(notice.season)]);
    expect(reopened.unopenedCount, 0);

    thirdSeasonStatus = 5;
    server.hasThirdSeason = true;
    await reopened.refresh();
    expect(reopened.notices.single.season, 3);
    final finished = reopened.entries.single;
    expect(reopened.searchProgressFor(MediaKind.show, 11), RequestProgress.availableInSeerr);
    expect(reopened.canArchive(finished), isTrue);
    await reopened.archiveCompleted();
    expect(reopened.ready, isEmpty);
    final afterArchive = create();
    addTearDown(afterArchive.dispose);
    await afterArchive.refresh();
    expect(afterArchive.isArchived(afterArchive.entries.single), isTrue);
    await reopened.setArchived(finished, false);
    expect(reopened.ready.map((row) => row.season), [2, 3]);

    exactEpisodes = [4, 5];
    await reopened.refresh();
    expect(reopened.ready.where((row) => row.season == 2), isEmpty, reason: 'Existing episode 2 is not requested');
    expect(reopened.canArchive(reopened.entries.single), isFalse);
    server.availableEpisodeNumbers = [4];
    await reopened.refresh();
    final newEpisode = reopened.notices.singleWhere((row) => row.season == 2);
    expect((newEpisode.season, newEpisode.episode, newEpisode.target.item.id), (2, 4, 'episode-4'));
    await reopened.markReady(opened: true, keys: [newEpisode.entry.key(newEpisode.season, newEpisode.episode)]);
    server.availableEpisodeNumbers = [4, 5];
    await reopened.refresh();
    expect(reopened.notices.singleWhere((row) => row.season == 2).episode, 5);
    expect(reopened.canArchive(reopened.entries.single), isTrue);

    await reopened.setReadyCleared(newEpisode, cleared: true);
    expect(reopened.ready.map((row) => (row.season, row.episode)), [(3, null), (2, 5)]);
    final afterEpisodeClear = create();
    addTearDown(afterEpisodeClear.dispose);
    await afterEpisodeClear.refresh();
    expect(afterEpisodeClear.isReadyCleared(afterEpisodeClear.entries.single, 2, 4), isTrue);
    await reopened.setReadyCleared(newEpisode, cleared: false);
    expect(reopened.ready.any((row) => row.episode == 4), isTrue);

    await hidden.hideLibrary('server:library');
    expect(reopened.ready, isEmpty);
    await stack.active.activate(other);
    expect(reopened.connected, isFalse);
    expect(reopened.entries, isEmpty);
    expect(reopened.notices, isEmpty);
  });
}

class _Matcher extends CatalogLibraryMatcher {
  _Matcher(super.servers, this.server);
  final _Server server;
  bool secondLibrary = false;

  @override
  Future<LibraryLookupResult> match(CatalogItem item) async => libraryLookupResult(
    [server.series, if (secondLibrary) server.series.copyWith(id: 'another-series', libraryId: 'other-library')],
    succeeded: {'server'},
  );
}

class _Server implements MediaServerClient {
  bool hasRequestedSeason = false;
  bool hasThirdSeason = false;
  List<int> availableEpisodeNumbers = [];
  final series = testMediaItem(id: 'series', kind: MediaKind.show, serverId: 'server').copyWith(libraryId: 'library');

  @override
  ServerId get serverId => ServerId('server');

  @override
  bool get isOfflineMode => false;

  @override
  Future<List<MediaItem>> fetchChildren(String parentId) async => [
    for (final number in [1, if (hasRequestedSeason) 2, if (hasThirdSeason) 3])
      testMediaItem(id: 'season-$number', kind: MediaKind.season, serverId: 'server').copyWith(index: number),
  ];

  @override
  Future<LibraryPage<MediaItem>> fetchPlayableDescendantsPage(
    String parentId, {
    int? start,
    int? size,
    AbortController? abort,
  }) async {
    final season = int.parse(parentId.split('-').last);
    final episodes = [season, if (season == 2) ...availableEpisodeNumbers];
    return LibraryPage(
      items: [
        for (final episode in episodes)
          testMediaItem(id: 'episode-$episode', kind: MediaKind.episode, serverId: 'server').copyWith(index: episode),
      ],
      totalCount: episodes.length,
    );
  }

  @override
  void close() {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
