import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/media/ids.dart';
import 'package:luroka/media/mdblist_shelf.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_server_client.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/navigation/navigation_tabs.dart';
import 'package:luroka/services/catalog/catalog_library_matcher.dart';
import 'package:luroka/services/data_aggregation_service.dart';
import 'package:luroka/services/kids_home_shelves.dart';
import 'package:luroka/services/kids_profile_service.dart';
import 'package:luroka/utils/media_server_http_client.dart';

import '../test_helpers/multi_server_fixtures.dart';
import '../test_helpers/prefs.dart';

class _Server extends Fake implements MediaServerClient, LatestEpisodeAddedClient {
  final rows = <String, MediaItem>{};
  List<MediaItem> recent = [];
  final seriesRequested = <String>[];
  @override
  ServerId get serverId => ServerId('server');
  @override
  String get serverName => 'Testing';
  @override
  MediaBackend get backend => MediaBackend.plex;
  @override
  bool get isOfflineMode => false;
  @override
  void close() {}
  @override
  Future<MediaItem?> fetchItem(String id) async => rows[id];
  @override
  Future<List<MediaItem>> fetchRecentlyAddedEpisodes(
    String seriesId, {
    required int limit,
    AbortController? abort,
  }) async {
    seriesRequested.add(seriesId);
    return recent;
  }
}

class _Matcher extends Fake implements CatalogLibraryMatcher {
  final copies = <String, List<MediaItem>>{};
  @override
  Future<LibraryLookupResult> match(CatalogItem item) async => (
    items: copies[item.title] ?? const [],
    succeededServerIds: {'server'},
    failedServerIds: <String>{},
    unqueriedServerIds: <String>{},
    cancelledServerIds: <String>{},
  );
}

void main() {
  final kids = KidsProfileService.instance;
  setUp(() async {
    resetSharedPreferencesForTest();
    kids.resetForTesting();
    await kids.initialize();
    await kids.setParentPin('1234');
    await kids.setChild('child', parentId: 'parent', maxAge: 7, allowedLibraries: {'server:kids'});
    await kids.setChild('sibling', parentId: 'parent', maxAge: 7);
    kids.selectProfile('parent');
  });
  tearDown(kids.resetForTesting);

  test('shelves stay profile-local and publish only allowed copies and new unwatched episodes', () async {
    final server = _Server();
    final manager = testMultiServer(clients: [server]);
    final matcher = _Matcher();
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    MediaItem item(String id, {MediaKind kind = MediaKind.movie, String rating = 'G', String library = 'kids'}) =>
        MediaItem(
          id: id,
          title: id,
          serverId: 'server',
          backend: MediaBackend.plex,
          kind: kind,
          libraryId: library,
          contentRating: rating,
        );
    final movie = item('replay');
    final show = item('show', kind: MediaKind.show);
    final episode = item('new', kind: MediaKind.episode).copyWith(grandparentId: show.id, addedAt: now);
    final finished = episode.copyWith(id: 'finished');
    final old = episode.copyWith(id: 'old', addedAt: now - const Duration(days: 31).inSeconds);
    final mature = episode.copyWith(id: 'mature', contentRating: 'TV-MA');
    final picked = item('picked');
    final otherLibrary = item('other', library: 'adult');
    final staleRating = item('stale');
    server.rows.addEntries(
      [
        movie,
        show,
        episode,
        finished,
        picked,
        otherLibrary,
        staleRating.copyWith(contentRating: 'R'),
      ].map((item) => MapEntry(item.id, item)),
    );
    server.recent = [episode, old, finished, mature, episode.copyWith(grandparentId: 'another-show')];
    matcher.copies.addAll({
      'Family movie': [otherLibrary, picked],
      'Stale rating': [staleRating],
    });

    CatalogItem entry(String title, int id) => CatalogItem(
      source: CatalogSourceId.mdblist,
      kind: MediaKind.movie,
      title: title,
      ids: CatalogItemIds(tmdb: id),
    );
    final entries = [entry('Family movie', 1), entry('Stale rating', 2), entry('Missing', 3)];
    await kids.setMdblistShelf('child', 'parent', const MdblistShelf('12', 'Family night', home: true), entries);
    expect(kids.mdblistFor('child')?.items.map((item) => item.title), entries.map((item) => item.title));
    kids.selectProfile('child');
    await kids.setMdblistShelf('child', 'parent', null, const []);
    expect(kids.mdblistFor('child')?.shelf.name, 'Family night');
    await kids.toggleFavorite(show, 'child');
    await kids.toggleFavorite(otherLibrary, 'child');
    await kids.recordCompleted(movie, 'child');
    await kids.recordCompleted(finished, 'child');
    await kids.recordCompleted(mature, 'child');
    await kids.reloadAfterBackupRestore();
    kids.selectProfile('child');

    Future<KidsHomeShelves> load(String profile) => loadKidsHomeShelves(
      child: profile,
      servers: manager.provider,
      hidden: null,
      matcher: matcher,
      abort: AbortController(),
      current: () => true,
    );
    final shelves = await load('child');
    expect(shelves.replay.map((item) => item.id), ['finished', 'replay']);
    expect(shelves.favorites.map((item) => item.id), ['show']);
    expect(shelves.episodes.map((item) => item.id), ['new']);
    expect(shelves.parentPicks.map((item) => item.id), ['picked']);
    expect(server.seriesRequested, ['show']);
    expect(
      NavigationTab.getVisibleTabs(isOffline: false).map((tab) => tab.id),
      isNot(contains(NavigationTabId.explore)),
    );

    kids.selectProfile('parent');
    await kids.setTitleApproval('child', 'parent', picked.globalKey, title: picked.displayTitle);
    await kids.setChild('child', parentId: 'parent', maxAge: 7, approvedOnly: true);
    kids.selectProfile('child');
    final approved = await load('child');
    expect(approved.parentPicks.map((item) => item.id), ['picked']);
    expect(approved.favorites, isEmpty);

    kids.selectProfile('sibling');
    final sibling = await load('sibling');
    expect([...sibling.replay, ...sibling.favorites, ...sibling.episodes, ...sibling.parentPicks], isEmpty);
    await kids.toggleFavorite(show, 'child');
    expect(kids.favoriteKeys('child'), ['server:show']);
    expect(kids.favoriteKeys('sibling'), isEmpty);
  });
}
