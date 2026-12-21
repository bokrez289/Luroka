import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/services/kids_catalog_start.dart';
import 'package:luroka/media/kids_grouped_library_pager.dart';
import 'package:luroka/media/library_query.dart';
import 'package:luroka/media/ids.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/media_browser_dialect.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_library.dart';
import 'package:luroka/media/media_server_client.dart';
import 'package:luroka/services/kids_profile_service.dart';
import 'package:luroka/services/kids_world_catalog.dart';
import 'package:luroka/utils/media_server_http_client.dart';
import '../test_helpers/prefs.dart';

class _Library extends Fake implements MediaServerClient, KidsRawLibraryClient {
  @override
  ServerId get serverId => ServerId('s');
  int reads = 0;
  @override
  Future<LibraryPage<MediaItem>> fetchPlayableDescendantsPage(
    String parentId, {
    int? start,
    int? size,
    AbortController? abort,
  }) async {
    reads++;
    final e = MediaItem.plex(
      id: 'e',
      serverId: 's',
      title: 'Tiny',
      grandparentId: parentId,
      kind: MediaKind.episode,
      contentRating: 'G',
      durationMs: 120000,
    );
    return LibraryPage(
      totalCount: 4,
      items: [
        e,
        e.copyWith(id: 'x', contentRating: 'R'),
        e.copyWith(id: 'other', grandparentId: 'different'),
        e.copyWith(id: 'hidden', libraryId: 'hidden'),
      ],
    );
  }

  final offsets = <int>[];
  bool failOnce = false;
  @override
  Future<LibraryPage<MediaItem>> fetchKidsLibraryPage(
    String libraryId, {
    required LibraryQuery query,
    required void Function(int count) onRawCount,
    MediaKind? libraryKind,
    AbortController? abort,
  }) async {
    final offset = query.offset;
    offsets.add(offset);
    if (failOnce && offset == 300) {
      failOnce = false;
      throw StateError('temporary failure');
    }
    final count = (1201 - offset).clamp(0, query.limit);
    onRawCount(count);
    return LibraryPage(
      offset: offset,
      totalCount: 1201,
      items: [
        for (var i = offset; i < offset + count; i++)
          if (i >= 150)
            MediaItem.plex(
              id: '$i',
              kind: MediaKind.movie,
              title: 'Quest $i',
              contentRating: i == 300 ? 'R' : 'G',
              genres: const ['Comedy'],
              summary: i == 1200 ? 'A dinosaur visits a zoo.' : null,
            ),
      ],
    );
  }
}

void main() {
  final kids = KidsProfileService.instance;
  const lib = MediaLibrary(
    id: 'films',
    serverId: 's',
    backend: MediaBackend.plex,
    title: 'Films',
    kind: MediaKind.movie,
  );
  setUp(() async {
    resetSharedPreferencesForTest();
    kids.resetForTesting();
    await kids.initialize();
    await kids.setParentPin('4321');
    await kids.setChild('child', parentId: 'adult', maxAge: 7, allowedLibraries: {'s:films'});
    kids.selectProfile('child');
  });
  tearDown(kids.resetForTesting);
  test('reopening Worlds restores posters without the previous server URL or credentials', () {
    final movie = MediaItem.jellyfin(
      id: 'abc',
      kind: MediaKind.movie,
      title: 'Movie',
      thumbPath: 'https://old-host/jellyfin/Items/abc/Images/Primary?tag=123&api_key=secret',
      artPath: 'https://old-host/jellyfin/Items/abc/Images/Backdrop/0?token=secret&other=secret',
    );
    final cached = KidsWorldCache.snapshot(movie);
    expect(cached.toString(), isNot(contains('secret')));
    expect(cached.toString(), isNot(contains('old-host')));
    final restored = MediaItem.fromJson(cached);
    expect(restored.thumbPath, '/Items/abc/Images/Primary?tag=123');
    expect(restored.artPath, '/Items/abc/Images/Backdrop/0');
    final emby = MediaItem.jellyfin(
      dialect: MediaBrowserDialect.emby,
      id: '42',
      kind: MediaKind.movie,
      title: 'Family movie',
      thumbPath: 'https://old-host/emby/Items/42/Images/Primary?tag=abc&api_key=old-user',
    );
    final reopened = MediaItem.fromJson(KidsWorldCache.snapshot(emby));
    expect(reopened.backend, MediaBackend.emby);
    expect(reopened.thumbPath, '/Items/42/Images/Primary?tag=abc');
    final plex = MediaItem.plex(
      id: '5',
      kind: MediaKind.movie,
      title: 'Movie',
      thumbPath: '/library/metadata/5/thumb/123?X-Plex-Token=secret',
    );
    expect(MediaItem.fromJson(KidsWorldCache.snapshot(plex)).thumbPath, '/library/metadata/5/thumb/123');
  });
  test('Watch again follows completion order during the scan, including episodes', () async {
    final catalog = KidsWorldCatalog('child');
    final movie = MediaItem.plex(
      id: 'movie',
      kind: MediaKind.movie,
      title: 'Movie',
      serverId: 's',
      libraryId: 'films',
      contentRating: 'G',
    );
    final episode = movie.copyWith(id: 'episode', title: 'Episode', kind: MediaKind.episode, grandparentId: 'show');
    await kids.recordCompleted(movie, 'child');
    await kids.recordCompleted(episode, 'child');
    catalog.add([movie], collections: false);
    expect(catalog.groups['Watch again']!.single.id, 'movie');
    catalog.add([episode], collections: false);
    expect(catalog.groups['Watch again']!.map((m) => m.id), ['episode', 'movie']);
    catalog.replace([movie, episode.copyWith(contentRating: 'R')]);
    expect(catalog.groups['Watch again']!.single.id, 'movie');
  });
  test('episode pages are scoped, filtered, reused and cancelled', () async {
    final client = _Library();
    final show = MediaItem.plex(
      id: 'show',
      kind: MediaKind.show,
      serverId: 's',
      libraryId: 'films',
      title: 'Tiny',
      contentRating: 'G',
    );
    final abort = AbortController();
    Stream<(List<MediaItem>, bool)> read() => quickEpisodes(client, show, 'child', abort, () => true);
    expect((await read().single).$1.single.id, 'e');
    expect((await read().single).$1.single.libraryId, 'films');
    expect(client.reads, 1);
    abort.abort();
    expect(await read().isEmpty, isTrue);
  });
  test('saved shows and hearts appear during the scan and are rechecked on refresh', () async {
    final catalog = KidsWorldCatalog('child');
    final show = MediaItem.plex(
      id: 'series',
      kind: MediaKind.show,
      serverId: 's',
      libraryId: 'films',
      contentRating: 'G',
      title: 'Ocean robots',
    );
    await kids.toggleFavorite(show, 'child');
    await kids.toggleCollection('child', 'Watch later', show);
    catalog.add([show], collections: false);
    for (final group in ['Quick Watch', 'Robots', 'My favourites', 'Watch later']) {
      expect(catalog.groups[group]!.single.id, show.id);
    }
    catalog.replace([show.copyWith(contentRating: 'R')]);
    expect(catalog.groups['Watch later'], isEmpty);
    expect(catalog.groups['My favourites'], isEmpty);
    expect(catalog.groups.containsKey('Quick Watch'), isFalse);
  });
  test('Quick Watch resumes, respects episode order and avoids replaying the newest first', () {
    final first = MediaItem.plex(
      id: 'ep1',
      kind: MediaKind.episode,
      serverId: 's',
      libraryId: 'films',
      contentRating: 'G',
      grandparentId: 'series',
      parentIndex: 1,
      index: 1,
      title: 'Pilot',
      durationMs: 1200000,
    );
    final second = first.copyWith(id: 'ep2', index: 2, durationMs: 420000);
    expect(nextShortEpisode([second, first], 10), isNull);
    expect(nextShortEpisode([second, first], 30)?.id, 'ep1');
    final resumed = first.copyWith(viewOffsetMs: 840000);
    expect(nextShortEpisode([second, resumed], 10)?.id, 'ep1');
    expect(nextShortEpisode([second, resumed], 5), isNull);
    final seen = first.copyWith(viewCount: 1, lastViewedAt: 123);
    expect(nextShortEpisode([second, seen], 10)?.id, 'ep2');
    expect(nextShortEpisode([second.copyWith(viewCount: 1, lastViewedAt: 234), seen], 30)?.id, 'ep1');
    expect(nextShortEpisode([seen], 30, complete: false), isNull);
    expect(quickFits(second.copyWith(contentRating: 'R'), 30), isFalse);
  });
  test('retry resumes the failed offset, and snapshots separate children and server users', () async {
    final client = _Library()..failOnce = true;
    final pages = await worldLibraryPages(client, lib, AbortController(), () => true).toList();
    expect(client.offsets.take(4), [0, 150, 300, 300]);
    expect(pages.last.last.id, '1200');
    final key = KidsWorldCache('child', 's/user', lib).key;
    expect(KidsWorldCache('other', 's/user', lib).key, isNot(key));
    expect(KidsWorldCache('child', 's/other', lib).key, isNot(key));
  });
  test('smart groups preserve manual additions and exclude mature matches', () async {
    final catalog = KidsWorldCatalog('child');
    final movie = MediaItem.plex(
      id: 'a',
      kind: MediaKind.movie,
      title: 'Ocean robots',
      serverId: 's',
      libraryId: 'films',
      contentRating: 'G',
      genres: const ['Education'],
      durationMs: 600000,
    );
    final extra = movie.copyWith(id: 'b', title: 'Racing cars', genres: const ['Action'], durationMs: 7200000);
    await kids.toggleCollection('child', '✿ Learning', extra);
    catalog.add([movie, extra, movie.copyWith(id: 'adult', contentRating: 'R')]);
    for (final group in ['☾ Bedtime', 'Underwater', 'Robots', 'Learning']) {
      expect(catalog.groups[group]!.single.id, 'a');
    }
    expect(catalog.groups['✿ Learning']!.map((i) => i.id), ['b', 'a']);
    expect(catalog.groups['Fast & Fun']!.single.id, 'b');
    expect(catalog.groups['♡ Together'], hasLength(2));
    expect(catalog.groups['Watch later'], isEmpty);
    await kids.toggleCollection('child', 'Watch later', extra);
    catalog.rebuildCollections();
    expect(catalog.groups['Watch later']!.single.id, 'b');
    final cached = KidsWorldCache.snapshot(
      movie.copyWith(thumbPath: '/image?token=secret', raw: {'token': 'secret', 'contentAdvisory': 'violence'}),
    );
    expect(cached.toString(), isNot(contains('secret')));
    expect(MediaItem.fromJson(cached).raw?['contentAdvisory'], 'violence');
  });
  test('Home and Movies share page requests and re-check blocks before using cached results', () async {
    final client = _Library();
    final first = KidsCatalogStart.read(client, lib, 'child');
    final batch = await KidsCatalogStart.read(client, lib, 'child');
    expect((await first).items.first.id, '150');
    expect(batch.next, 192);
    expect(client.offsets, [0, 48, 96, 144]);
    kids.selectProfile('adult');
    expect((await KidsCatalogStart.read(client, lib, 'child')).items, isEmpty);
    await kids.updateGuide('child', 'adult', key: 's:150', report: {'title': 'Quest 150', 'blocked': true});
    kids.selectProfile('child');
    expect((await KidsCatalogStart.read(client, lib, 'child')).items.first.id, '151');
    expect(client.offsets, [0, 48, 96, 144]);
  });
  test('Worlds reaches the last of 1201 titles beyond empty pages, without restricted or duplicate entries', () async {
    final library = _Library();
    final worlds = KidsWorldCatalog('child');
    await for (final page in worldLibraryPages(library, lib, AbortController(), () => true)) {
      worlds.add(page);
      worlds.add(page);
    }
    expect(library.offsets.last, 1200);
    expect(worlds.groups['Funny'], hasLength(1050));
    expect(worlds.groups['Animals']!.single.id, '1200');
    expect(worlds.groups['Dinosaurs']!.single.id, '1200');
    expect(worlds.items.any((m) => m.id == '300'), isFalse);
  });
  test('closing Worlds stops further server pages', () async {
    final abort = AbortController();
    final library = _Library();
    await for (final _ in worldLibraryPages(library, lib, abort, () => true)) {
      abort.abort();
    }
    expect(library.offsets, [0, 150]);
  });
}
