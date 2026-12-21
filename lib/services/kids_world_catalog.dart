import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:path_provider/path_provider.dart';
import 'base_shared_preferences_service.dart';
import '../media/kids_grouped_library_pager.dart';
import '../media/library_query.dart';
import '../media/library_cover.dart';
import '../media/media_item.dart';
import '../media/media_item_types.dart';
import '../media/media_library.dart';
import '../media/media_server_client.dart';
import '../media/studio_titles.dart';
import '../utils/media_server_http_client.dart';
import 'kids_profile_service.dart';

const worldArt = {
  'Animals': 4,
  'Dinosaurs': 5,
  'Funny': 6,
  'Adventure': 7,
  'Magic': 8,
  'Space': 9,
  'Learning': 10,
  'Sleepy': 11,
  'Quick Watch': 12,
  'Because you love…': 26,
  'New adventures': 0,
  'Cosy stories': 2,
  'Made for you': 13,
  'Fast & Fun': 16,
  'Underwater': 17,
  'Heroes': 18,
  'Fairy Tales': 19,
  'Sing Along': 20,
  'Robots': 21,
  'Dragons': 22,
  'Mysteries': 23,
  'Sports': 24,
  'Pirates': 25,
  'My favourites': 26,
  'Watch again': 28,
  'Travel': 27,
  'Watch later': 29,
  '☾ Bedtime': 11,
  '✿ Learning': 10,
  '♡ Together': 13,
};

Map<String, int> exploreWorlds(Map<String, int> counts, bool characters) => {
  for (final key in counts.keys)
    if (worldArt.containsKey(key) &&
        counts[key]! > 0 &&
        !KidsProfileService.collections.contains(key) &&
        !['My favourites', 'Watch again', 'Travel'].contains(key))
      key: worldArt[key]!,
  if (characters) 'cast': 13,
  for (final key in counts.keys.where((s) => s.startsWith('Fits in '))) key: 12,
};

final _quiet = RegExp(r'calm|gentle|sleep|bedtime|relax|lullaby|cosy|cozy|goodnight|soothing', caseSensitive: false);
final _intense = RegExp(r'horror|scary|violence|nightmare|thriller|battle|monster', caseSensitive: false);
bool calmStory(MediaItem m) {
  final words = '${m.title} ${m.grandparentTitle} ${m.summary} ${m.genres} ${m.labels}';
  return _quiet.hasMatch(words) && !_intense.hasMatch(words);
}

int quickDuration(MediaItem item) {
  final ms = item.durationMs ?? 0;
  return ms <= 0 ? 1 << 52 : ms - (item.hasActiveProgress ? item.viewOffsetMs! : 0);
}

bool quickFits(MediaItem item, int minutes) {
  final kids = KidsProfileService.instance;
  if (!kids.isActiveKids) return false;
  final now = DateTime.now();
  final bedtime = kids.minutesToBed(kids.activeId!, now);
  final ms = quickDuration(item);
  return (item.isMovie || item.isEpisode) &&
      ms <= minutes * 60000 &&
      ms <= (kids.remainingMs ?? ms) &&
      (bedtime == null || ms <= bedtime * 60000 - now.second * 1000 - now.millisecond) &&
      (!kids.windingDown || calmStory(item)) &&
      kids.allows(item) &&
      kids.fitsBedtime(item, now);
}

MediaItem? nextShortEpisode(List<MediaItem> episodes, int minutes, {bool complete = true, int seed = 0}) {
  final ordered = episodes.where((m) => m.isEpisode && m.parentIndex != 0).toList()
    ..sort((a, b) {
      final season = (a.parentIndex ?? 1).compareTo(b.parentIndex ?? 1);
      return season != 0 ? season : (a.index ?? 0).compareTo(b.index ?? 0);
    });
  final started = ordered.where((e) => e.hasActiveProgress).toList()
    ..sort((a, b) => b.recencySortKey.compareTo(a.recencySortKey));
  final unseen = ordered.where((e) => !e.isWatched).toList();
  if (started.isNotEmpty) return quickFits(started.first, minutes) ? started.first : null;
  if (unseen.isEmpty) {
    if (!complete) return null;
    ordered.sort((a, b) => (a.lastViewedAt ?? 0).compareTo(b.lastViewedAt ?? 0));
    return ordered.where((e) => quickFits(e, minutes)).firstOrNull;
  }
  if (ordered.any((e) => e.isWatched) &&
      ordered.any((e) => e.labels?.any((s) => s.toLowerCase() == 'standalone') == true)) {
    final choices = unseen.where((e) => quickFits(e, minutes)).toList();
    return choices.isEmpty ? null : choices[Random(seed).nextInt(choices.length)];
  }
  return quickFits(unseen.first, minutes) ? unseen.first : null;
}

// Keep recent pages local to this authenticated client and child.
final _episodePages = Expando<Map<String, (DateTime, List<MediaItem>, bool)>>();
Stream<(List<MediaItem>, bool)> quickEpisodes(
  MediaServerClient client,
  MediaItem show,
  String owner,
  AbortController abort,
  bool Function() active,
) async* {
  final kids = KidsProfileService.instance;
  final scope = client.cacheServerId;
  final key = jsonEncode([
    owner,
    scope,
    show.globalKey,
    show.libraryId,
    show.leafCount,
    show.viewedLeafCount,
    show.lastViewedAt,
  ]);
  final cache = _episodePages[client] ??= {};
  bool current() =>
      active() &&
      !abort.isAborted &&
      kids.activeId == owner &&
      client.cacheServerId == scope &&
      show.serverId == client.serverId.value &&
      kids.allows(show);
  if (!current()) return;
  final previous = cache[key];
  if (previous != null && DateTime.now().difference(previous.$1) < const Duration(minutes: 3)) {
    yield (kids.filter(previous.$2), previous.$3);
    return;
  }
  final episodes = <MediaItem>[];
  for (int start = 0; current(); start += 80) {
    final page = await client.fetchPlayableDescendantsPage(show.id, start: start, size: 80, abort: abort);
    if (!current()) return;
    for (final e in page.items) {
      if (!e.isEpisode ||
          e.grandparentId != show.id ||
          e.serverId != show.serverId ||
          e.libraryId != null && e.libraryId != show.libraryId)
        continue;
      final safe = kids.allowedItem(kids.withContext(e, libraryId: show.libraryId));
      if (safe != null)
        episodes.add(
          show.labels?.any((s) => s.toLowerCase() == 'standalone') == true
              ? safe.copyWith(labels: [...?safe.labels, 'standalone'])
              : safe,
        );
    }
    final done = start + 80 >= page.totalCount;
    yield (List<MediaItem>.of(episodes), done);
    // Bound a single visit to five pages per series, even with mostly blocked rows.
    final pilotFound = show.viewedLeafCount == 0 && episodes.any((e) => e.parentIndex == 1 && e.index == 1);
    if (done || pilotFound || episodes.any((e) => e.hasActiveProgress) || start >= 320) {
      if (cache.length >= 32) cache.remove(cache.keys.first);
      cache[key] = (DateTime.now(), episodes, done);
      break;
    }
  }
}

class KidsWorldCache {
  KidsWorldCache(String owner, String server, MediaLibrary library)
    : key = jsonEncode([owner, server, library.globalKey, library.kind.name]);
  final String key;
  bool fresh = false;
  Future<File> file() async {
    final dir = await getApplicationCacheDirectory();
    return File('${dir.path}/kids-worlds-v2-${key.hashCode}.json');
  }

  Future<List<MediaItem>> read(MediaLibrary lib) async {
    try {
      final f = await file();
      if (!await f.exists()) return [];
      final age = DateTime.now().difference(await f.lastModified());
      if (age.isNegative || age > const Duration(hours: 12)) return [];
      final data = jsonDecode(await f.readAsString());
      if (data['scope'] != key) return [];
      final items = (data['items'] as List)
          .map((v) => MediaItem.fromJson(v))
          .where((m) => m.libraryId == lib.id && m.serverId == lib.serverId && m.kind == lib.kind)
          .toList();
      fresh = age < const Duration(minutes: 3) && items.isNotEmpty;
      return items;
    } catch (_) {
      return [];
    }
  }

  Future<void> write(List<MediaItem> items) async {
    try {
      final f = await file();
      final temp = File('${f.path}.${DateTime.now().microsecondsSinceEpoch}');
      final data = items.map(snapshot).toList();
      await temp.writeAsString(jsonEncode({'scope': key, 'items': data}));
      await temp.rename(f.path);
    } catch (_) {
      /* A cache failure must not discard live results. */
    }
  }

  static Map<String, dynamic> snapshot(MediaItem item) {
    const fields = {
      'backend',
      'id',
      'kind',
      'title',
      'originalTitle',
      'titleSort',
      'summary',
      'contentRating',
      'year',
      'durationMs',
      'viewCount',
      'lastViewedAt',
      'viewOffsetMs',
      'leafCount',
      'viewedLeafCount',
      'addedAt',
      'genres',
      'collections',
      'labels',
      'libraryId',
      'serverId',
      'thumbPath',
      'artPath',
      'guid',
    };
    final map = item.toJson()..removeWhere((k, _) => !fields.contains(k));
    // Keep only server-relative artwork; the active client supplies authentication.
    for (final field in ['thumbPath', 'artPath']) {
      final path = libraryCoverImagePath(map[field] as String?, item.backend);
      if (path == null || !path.startsWith('/') || path.startsWith('//')) {
        map.remove(field);
        continue;
      }
      final uri = Uri.parse(path);
      final tag = uri.queryParameters['tag'];
      map[field] = tag == null ? uri.path : Uri(path: uri.path, queryParameters: {'tag': tag}).toString();
    }
    final advisory = item.raw?['contentAdvisory'];
    if (advisory != null) map['raw'] = {'contentAdvisory': '$advisory'};
    if (item.roles != null)
      map['roles'] = [
        for (final role in item.roles!) {'role': role.role, 'tag': role.tag},
      ];
    return map;
  }

  static Future<void> report(String owner, List<String> errors) async {
    try {
      final prefs = await BaseSharedPreferencesService.sharedCache();
      await prefs.setString(
        'kids_world_scan:$owner',
        [DateTime.now().toLocal().toString().split('.').first, ...errors].join('\n'),
      );
    } catch (_) {
      /* Diagnostics are optional. */
    }
  }

  static Future<String?> diagnostics(String owner) async =>
      (await BaseSharedPreferencesService.sharedCache()).getString('kids_world_scan:$owner');
}

/// Worlds starts with Home, then indexes the rest of each permitted library.
/// Advance by raw rows: a completely filtered page is not the end of a library.
Stream<List<MediaItem>> worldLibraryPages(
  MediaServerClient client,
  MediaLibrary library,
  AbortController abort,
  bool Function() current,
) async* {
  final kids = KidsProfileService.instance;
  var offset = 0;
  while (!abort.isAborted && current() && kids.allowsLibrary(library)) {
    final query = LibraryQuery(kind: library.kind, offset: offset, limit: 150, includeMovieIdentity: true);
    int? raw;
    Future<LibraryPage<MediaItem>> request() async {
      raw = null;
      final page = client is KidsRawLibraryClient
          ? await (client as KidsRawLibraryClient).fetchKidsLibraryPage(
              library.id,
              query: query,
              libraryKind: library.kind,
              abort: abort,
              onRawCount: (n) => raw = n,
            )
          : await client.fetchLibraryPagedContent(library.id, query: query, libraryKind: library.kind, abort: abort);
      if ((raw ?? page.items.length) == 0 && offset < page.totalCount) {
        throw StateError('Incomplete library page');
      }
      return page;
    }

    late final LibraryPage<MediaItem> page;
    try {
      page = await request();
    } catch (_) {
      if (abort.isAborted || !current()) return;
      await Future<void>.delayed(const Duration(milliseconds: 450));
      if (abort.isAborted || !current() || !kids.allowsLibrary(library)) return;
      page = await request();
    }
    if (abort.isAborted || !current() || !kids.allowsLibrary(library)) return;
    final count = raw ?? page.items.length;
    final safe = kids.filter(
      page.items
          .where((item) => item.kind == library.kind)
          .map((item) => kids.withContext(item.copyWith(serverId: library.serverId), libraryId: library.id)),
    );
    if (safe.isNotEmpty) yield safe;
    offset += count;
    if (count <= 0 || offset >= page.totalCount) return;
  }
}

class KidsWorldCatalog {
  KidsWorldCatalog(this.owner);
  final String owner;
  var _titles = StudioTitles();
  void replace(Iterable<MediaItem> all) {
    _titles = StudioTitles();
    _byKey.clear();
    _added.clear();
    items.clear();
    groups.clear();
    characters.clear();
    add(all);
  }

  final items = <MediaItem>[];
  final recentMovies = <MediaItem>[];
  final recentShows = <MediaItem>[];
  final _added = <String, int>{};
  List<MediaItem> copiesFor(MediaItem item) => _titles.copiesFor(item);
  final _byKey = <String, MediaItem>{};
  bool contains(String key) => _byKey.containsKey(key);
  final groups = <String, List<MediaItem>>{};
  final characters = <String, List<MediaItem>>{};
  Map<String, int>? _counts;
  Map<String, int> get counts => _counts ??= _rankedCounts();
  Map<String, int> _rankedCounts() {
    final kids = KidsProfileService.instance;
    final likes = {...kids.favoriteKeys(owner), ...kids.replayKeys(owner)};
    final scores = {for (final e in groups.entries) e.key: e.value.where((m) => likes.contains(m.globalKey)).length};
    final names = groups.keys.toList()
      ..sort((a, b) {
        final score = scores[b]!.compareTo(scores[a]!);
        return score != 0 ? score : a.compareTo(b);
      });
    return {for (final name in names) name: groups[name]!.length};
  }

  static final _themes = {
    'Funny': RegExp('comedy|funny|humou?r|slapstick|hilarious|comic|mischief|comedies'),
    'Adventure': RegExp('adventure|explor|quest|journey|expedition|treasure|rescue|voyage'),
    'Animals': RegExp(
      r'\b(animal|wildlife|pupp(y|ies)|kitten|zoo|pet|dog|cat|bear|lion|tiger|panda|penguin|horse|pony|bunny|rabbit|elephant|monkey|bird|fish|whale|fox|wolf|mouse|pig|paw patrol|jungle|safari|dolphin)s?\b',
    ),
    'Magic': RegExp('fantasy|magic|fairy|enchanted|wizard|witchcraft|princess|dragon|unicorn|sorcer'),
    'Dinosaurs': RegExp('dinosaur|jurassic|prehistoric|cretaceous|tyrannosaur|t-rex|triceratops'),
    'Space': RegExp(
      r'\b(space|planet|astronaut|galaxy|alien|rocket|cosmos|spaceship|intergalactic|solar system|star wars)s?\b',
    ),
    'Learning': RegExp('education|documentary|science(?! fiction)|history|nature|math|alphabet|learn|geography'),
    'Fast & Fun': RegExp(r'\b(cars?|racing|vehicles?|trucks?|trains?|motorsport|racecar|railway)\b'),
    'Underwater': RegExp('underwater|ocean|marine life|dolphin|coral reef|submarine|mermaid|whale|undersea'),
    'Heroes': RegExp('superhero|super hero|rescue|heroes|superpower|saves the day'),
    'Fairy Tales': RegExp('fairy tale|fairytale|princess|enchanted|castle|fairies'),
    'Sing Along': RegExp('musical|sing.along|songs|dancing|dance|music video'),
    'Robots': RegExp('robot|android|cyborg|artificial intelligence'),
    'Dragons': RegExp('dragon|mythical creature|griffin|wyvern'),
    'Mysteries': RegExp('mystery|mysteries|detective|puzzle|sleuth|investigat'),
    'Sports': RegExp(r'\b(sports?|football|soccer|basketball|baseball|hockey|olympic|athlete|tournament)\b'),
    'Pirates': RegExp('pirate|treasure island|buccaneer|sailing|treasure map'),
    'Sleepy': RegExp('sleep|bedtime|lullaby|goodnight|sweet dreams|relaxing'),
  };

  void add(Iterable<MediaItem> batch, {bool collections = true}) {
    final kids = KidsProfileService.instance;
    if (kids.activeId != owner || !kids.isActiveKids) return;
    final safe = kids.filter(batch);
    for (final item in safe) {
      _byKey[item.globalKey] = item;
      // A slim Home copy must not erase the library date. Episodes rank their show.
      final key = item.isEpisode ? item.seriesGlobalKey : item.globalKey;
      final date = item.addedAt ?? 0;
      if (key != null && date > (_added[key] ?? 0)) _added[key] = date;
    }
    _titles.addAll(safe);
    final remaining = kids.remainingMs;
    for (final item in _titles.items.skip(items.length)) {
      items.add(item);
      if (item.isShow || (item.isMovie || item.isEpisode) && quickDuration(item) <= 1800000) {
        (groups['Quick Watch'] ??= []).add(item);
      }
      final words = [
        item.displayTitle,
        item.originalTitle,
        ...?item.genres,
        ...?item.collections,
        ...?item.labels,
        item.summary,
      ].join(' ').toLowerCase();
      for (final entry in _themes.entries) {
        if (entry.value.hasMatch(words)) (groups[entry.key] ??= []).add(item);
      }
      final ms = item.durationMs ?? 0;
      if (!item.isShow && ms > 0) {
        if (remaining != null && ms <= remaining) (groups['Fits in ${remaining ~/ 60000} minutes'] ??= []).add(item);
      }
      for (final role in item.roles ?? []) {
        final name = role.role?.trim();
        if (name != null && name.isNotEmpty) (characters[name] ??= []).add(item);
      }
    }
    if (collections) {
      rebuildCollections();
    } else {
      _refreshSaved(kids);
    }
  }

  void _refreshSaved(KidsProfileService kids) {
    _counts = null;
    final name = KidsProfileService.collections.first;
    groups[name] = [for (final key in kids.collectionKeys(owner, name).reversed) ?_byKey[key]];
    groups['My favourites'] = [for (final key in kids.favoriteKeys(owner)) ?_byKey[key]];
    refreshReplays();
  }

  void refreshReplays() {
    _counts = null;
    groups['Watch again'] = [for (final key in KidsProfileService.instance.replayKeys(owner)) ?_byKey[key]];
  }

  void rebuildCollections() {
    final kids = KidsProfileService.instance;
    if (kids.activeId != owner || !kids.isActiveKids) return;
    recentMovies.clear();
    recentShows.clear();
    final dates = <String, int>{};
    for (final item in items) {
      if (!item.isMovie && !item.isShow) continue;
      final date = copiesFor(item).fold<int>(0, (n, copy) => max(n, _added[copy.globalKey] ?? 0));
      if (date == 0) continue;
      dates[item.globalKey] = date;
      (item.isMovie ? recentMovies : recentShows).add(item);
    }
    for (final row in [recentMovies, recentShows]) {
      row.sort((a, b) => dates[b.globalKey]!.compareTo(dates[a.globalKey]!));
    }
    final watched = kids.replayKeys(owner).toSet();
    _refreshSaved(kids);
    final favorites = kids.favoriteKeys(owner).toSet();
    Set<String> genres(Set<String> keys) => {
      for (final m in items)
        if (keys.contains(m.globalKey)) ...?m.genres,
    };
    final liked = genres(favorites);
    final familiar = genres({...watched, ...favorites});
    final fresh =
        items.where((m) => !m.isWatched && !watched.contains(m.globalKey) && !favorites.contains(m.globalKey)).toList()
          ..sort((a, b) => (b.addedAt ?? 0).compareTo(a.addedAt ?? 0));
    groups['Because you love…'] = fresh.where((m) => m.genres?.any(liked.contains) == true).take(32).toList();
    final sent = kids.sentKeys(owner).toSet();
    groups['Made for you'] = fresh
        .where((m) => m.genres?.any(familiar.contains) == true || sent.contains(m.globalKey))
        .take(32)
        .toList();
    groups['New adventures'] = fresh.where((m) => m.addedAt != null).take(32).toList();
    groups['Cosy stories'] = items.where(calmStory).toList();
    final parent = kids.parentFor(owner);
    final viewers = {owner, if (parent != null) ...kids.childrenOf(parent)};
    final now = DateTime.now();
    final together = kids.familyMovies(items, viewers, now);
    final calm = RegExp('horror|scary|violence|nightmare|thriller|battle|monster', caseSensitive: false);
    final auto = [
      items.where(
        (i) =>
            i.isMovie &&
            (i.durationMs ?? 0) > 0 &&
            i.durationMs! <= 1800000 &&
            kids.fitsBedtime(i, now) &&
            !calm.hasMatch('${i.title} ${i.summary} ${i.genres}'),
      ),
      groups['Learning'] ?? <MediaItem>[],
      together,
    ];
    for (final (n, name) in KidsProfileService.collections.skip(1).indexed) {
      final keys = kids.collectionKeys(owner, name).toSet();
      final seen = <String>{};
      groups[name] = [
        ...items.where((i) => keys.contains(i.globalKey)),
        ...auto[n],
      ].where((i) => seen.add(i.globalKey)).toList();
    }
  }
}
