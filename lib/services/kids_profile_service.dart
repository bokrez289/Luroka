import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../media/media_hub.dart';
import '../media/media_item.dart';
import '../media/media_item_types.dart';
import '../media/media_kind.dart';
import '../media/media_library.dart';
import '../profiles/profile.dart';
import '../models/kids_avatar.dart';
import '../models/kids_atmosphere.dart';
import '../models/catalog/catalog_item.dart';
import '../media/mdblist_shelf.dart';
import '../utils/global_key_utils.dart';
import 'base_shared_preferences_service.dart';

class MovieTicket {
  MovieTicket(this.owner, this.key, this.scene, this.seats);
  final String owner, key, scene;
  final List<String> seats;
  bool started = false;
  bool completed = false;
}

/// Device-local parental controls and child-specific preferences.
class KidsProfileService extends ChangeNotifier {
  KidsProfileService._();
  static final instance = KidsProfileService._();
  static const _key = 'luroka_kids_profiles_v1';
  SharedPreferencesWithCache? _prefs;
  Future<void>? _initializing;
  Map<String, dynamic> _data = {};
  String? _activeId;
  final Set<String> _approvedParents = {};
  final Map<String, ({String? libraryId, List<String>? genres, String? rating})> _itemContext = {};
  Future<void>? _writes;
  String _committedJson = '{}';

  Future<void> initialize() {
    if (_prefs != null) return Future.value();
    return _initializing ??= _load();
  }

  Future<void> _load() async {
    final prefs = await BaseSharedPreferencesService.sharedCache();
    final raw = prefs.getString(_key);
    // Malformed policy must not silently turn a child into an adult.
    if (raw != null) _data = Map<String, dynamic>.from(jsonDecode(raw) as Map);
    _committedJson = jsonEncode(_data);
    _prefs = prefs;
  }

  /// Reload restored policy before any restored profile can be selected.
  Future<void> reloadAfterBackupRestore() async {
    await initialize();
    await _writes;
    final raw = _prefs!.getString(_key);
    final restored = raw == null ? <String, dynamic>{} : Map<String, dynamic>.from(jsonDecode(raw) as Map);
    _data = restored;
    _committedJson = jsonEncode(restored);
    _activeId = null;
    _approvedParents.clear();
    _itemContext.clear();
    _flagged.clear();
    notifyListeners();
  }

  Map<String, dynamic> get _children => (_data['children'] as Map?)?.cast<String, dynamic>() ?? {};
  bool get hasKids => _children.isNotEmpty;
  bool isKids(String? id) => id != null && _children.containsKey(id);
  bool get isActiveKids => isKids(_activeId);
  String? get activeId => _activeId;
  int ageFor(String id) => ((_children[id] as Map?)?['maxAge'] as int?) ?? 7;
  bool themeFor(String id) => ((_children[id] as Map?)?['theme'] as bool?) ?? true;
  bool get useKidsTheme => isActiveKids && themeFor(_activeId!);
  bool get isOlderKids => isActiveKids && ageFor(_activeId!) >= 12;

  List<String> favoriteKeys(String id) => _shelfKeys(id, 'favorites');
  List<String> replayKeys(String id) => _shelfKeys(id, 'replays');

  bool approvedOnlyFor(String id) {
    final value = (_children[id] as Map?)?['approvedOnly'];
    return value != null && value != false;
  }

  Map<String, String> approvedTitlesFor(String id) {
    final value = (_children[id] as Map?)?['approvedTitles'];
    return value is Map
        ? Map.unmodifiable({
            for (final entry in value.entries)
              if (entry.key is String && entry.value is String) (entry.key as String): entry.value as String,
          })
        : const {};
  }

  Future<void> setTitleApproval(String child, String parent, String key, {String? title}) async {
    if (_activeId != parent || isActiveKids || !isKids(child) || parentFor(child) != parent) return;
    final titles = {...approvedTitlesFor(child)};
    if (title == null) {
      if (titles.remove(key) == null) return;
    } else {
      final ids = parseGlobalKey(key);
      if (ids == null ||
          ids.ratingKey.isEmpty ||
          key.length > 512 ||
          title.trim().isEmpty ||
          title.length > 512 ||
          (titles.length >= 1000 && !titles.containsKey(key))) {
        throw ArgumentError('Invalid Kids title approval');
      }
      if (titles[key] == title) return;
      titles[key] = title;
    }
    await _updateChild(child, {'approvedTitles': titles, 'passes': passes(child).where((k) => k != key).toList()});
  }

  List<String> _shelfKeys(String id, String field) {
    final value = (_children[id] as Map?)?[field];
    return value is List ? List.unmodifiable(value.whereType<String>()) : const [];
  }

  // Only a linked adult can supply the titles shown outside the approved shelf.
  Map<String, String> offers(String id) {
    final entries = (_children[id] as Map?)?['offers'];
    return entries is Map ? Map<String, String>.from(entries) : {};
  }

  List<String> requests(String id) => _shelfKeys(id, 'requests').where(offers(id).containsKey).toList();
  Future<void> offer(String parent, String id, MediaItem item) async {
    if (parent != activeId ||
        isActiveKids ||
        parentFor(id) != parent ||
        !approvedOnlyFor(id) ||
        item.serverId == null ||
        !(item.isShow || item.isMovie || item.isEpisode))
      return;
    final titles = offers(id);
    if (titles.containsKey(item.globalKey)) {
      titles.remove(item.globalKey);
    } else {
      if (item.displayTitle.trim().isEmpty || item.displayTitle.length > 512 || item.globalKey.length > 512)
        throw ArgumentError('Invalid title');
      titles[item.globalKey] = item.displayTitle;
    }
    final kinds = Map<String, dynamic>.from((_children[id] as Map)['offerKinds'] as Map? ?? {});
    if (titles.containsKey(item.globalKey)) {
      kinds[item.globalKey] = item.kind.name;
    } else {
      kinds.remove(item.globalKey);
    }
    await _updateChild(id, {'offers': titles, 'offerKinds': kinds, 'requests': requests(id)..remove(item.globalKey)});
  }

  Future<void> request(String id, String key) async {
    if (activeId != id ||
        !isActiveKids ||
        !approvedOnlyFor(id) ||
        !offers(id).containsKey(key) ||
        requests(id).contains(key) ||
        hiddenKeys(id).contains(key))
      return;
    await _setChildShelf(id, 'requests', [...requests(id), key]);
  }

  String? offerKind(String id, String key) => ((_children[id] as Map?)?['offerKinds'] as Map?)?[key] as String?;
  List<String> passes(String id) => _shelfKeys(id, 'passes');
  Future<void> review(String parent, String id, String key, bool approve, {bool once = false}) async {
    if (activeId != parent || isActiveKids || parentFor(id) != parent || !requests(id).contains(key)) return;
    final titles = offers(id);
    final kind = offerKind(id, key);
    if (once && kind != 'movie' && kind != 'episode') throw ArgumentError('Choose a movie or episode');
    final approvals = {...approvedTitlesFor(id)};
    if (approve && !once) {
      if (parseGlobalKey(key) == null || approvals.length >= 1000 && !approvals.containsKey(key))
        throw ArgumentError('Invalid approval');
      approvals[key] = titles[key]!;
    }
    await _updateChild(id, {
      'requests': requests(id)..remove(key),
      'offers': titles..remove(key),
      'offerKinds': Map<String, dynamic>.from((_children[id] as Map)['offerKinds'] as Map? ?? {})..remove(key),
      'approvedTitles': approvals,
      if (approve) 'sent': {...sentKeys(id), key}.toList(),
      if (approve && once) 'passes': {...passes(id), key}.toList(),
    });
  }

  Future<void> _updateChild(String id, Map<String, dynamic> changes) async {
    _data['children'] = {
      ..._children,
      id: {...Map<String, dynamic>.from(_children[id] as Map), ...changes},
    };
    await _save();
  }

  // Spend before opening so simultaneous launches cannot reuse a pass.
  Future<bool> claimPlayback(MediaItem item) async {
    if (!allows(item)) return false;
    final id = activeId;
    if (id == null || !isActiveKids || !approvedOnlyFor(id) || !passes(id).contains(item.globalKey)) return true;
    await _setChildShelf(id, 'passes', passes(id).where((key) => key != item.globalKey).toList());
    return activeId == id && isActiveKids;
  }

  List<String> radioKeys(String id) => _shelfKeys(id, 'radio');
  Future<void> toggleRadio(String parent, String id, MediaItem item) async {
    if (parent != activeId ||
        isActiveKids ||
        parentFor(id) != parent ||
        item.kind != MediaKind.track ||
        item.serverId == null)
      return;
    await _toggleKey(id, 'radio', item.globalKey);
  }

  List<String> sentKeys(String id) => _shelfKeys(id, 'sent');
  List<String> hiddenKeys(String id) => _shelfKeys(id, 'hidden');
  static const collections = ['Watch later', '☾ Bedtime', '✿ Learning', '♡ Together'];
  String _collectionField(String name) => 'collection:${name == collections.first ? '★ Cinema' : name}';
  List<String> collectionKeys(String id, String name) => _shelfKeys(id, _collectionField(name));

  Future<void> toggleCollection(String owner, String name, MediaItem item) async {
    if (owner != activeId || !isActiveKids || !collections.contains(name) || !allows(item)) return;
    await _toggleKey(owner, _collectionField(name), item.globalKey);
  }

  String cinemaFor(String id) => (_children[id] as Map?)?['cinemaScene'] as String? ?? 'Moonlight';
  bool cinemaIntroFor(String id) => (_children[id] as Map?)?['cinemaIntro'] != false;
  Future<void> allowCinemaIntro(String child, String parent, bool value) async {
    if (isActiveKids || activeId != parent || parentFor(child) != parent) return;
    await _setChildShelf(child, 'cinemaIntro', value);
  }

  Future<void> setCinema(String id, String scene) async {
    if (isActiveKids && activeId == id) await _setChildShelf(id, 'cinemaScene', scene);
  }

  List<Map> nights(String id) =>
      ((_children[id] as Map?)?['movieNights'] as List? ?? const []).whereType<Map>().toList();
  Future<void> rememberNight(String owner, MediaItem movie, List<String> seats) async {
    if (!isActiveKids || owner != activeId || !allows(movie)) return;
    await _setChildShelf(owner, 'movieNights', [
      {'key': movie.globalKey, 'date': DateTime.now().toIso8601String(), 'seats': seats},
      ...nights(owner).take(29),
    ]);
  }

  Future<void> rateNight(String owner, String date, int score) async {
    if (!isActiveKids || owner != activeId || score < 0 || score > 2) return;
    await _setChildShelf(owner, 'movieNights', [
      for (final n in nights(owner))
        if (n['date'] == date) {...n, 'rating': score} else n,
    ]);
  }

  Future<void> parentPick(String parent, String child, MediaItem item, {required bool hide}) async {
    if (activeId != parent ||
        isActiveKids ||
        parentFor(child) != parent ||
        item.serverId == null ||
        !(item.isMovie || item.isShow))
      return;
    await _toggleKey(child, hide ? 'hidden' : 'sent', item.globalKey);
  }

  Future<void> _toggleKey(String id, String field, String key) async {
    final keys = _shelfKeys(id, field).toSet();
    if (!keys.remove(key)) keys.add(key);
    await _setChildShelf(id, field, keys.toList());
  }

  bool isFavorite(MediaItem item) => isActiveKids && favoriteKeys(_activeId!).contains(item.globalKey);

  Future<void> toggleFavorite(MediaItem item, String owner) async {
    if (_activeId != owner ||
        !isActiveKids ||
        item.serverId == null ||
        !(item.isMovie || item.isShow) ||
        !allows(item)) {
      return;
    }
    final keys = favoriteKeys(owner);
    await _setChildShelf(
      owner,
      'favorites',
      keys.contains(item.globalKey) ? keys.where((key) => key != item.globalKey).toList() : [item.globalKey, ...keys],
    );
  }

  Future<void> recordCompleted(MediaItem item, String owner) async {
    if (_activeId != owner ||
        !isActiveKids ||
        item.serverId == null ||
        !(item.isMovie || item.isEpisode) ||
        !allows(item)) {
      return;
    }
    final keys = replayKeys(owner);
    if (keys.firstOrNull == item.globalKey) return;
    await _setChildShelf(owner, 'replays', [item.globalKey, ...keys.where((key) => key != item.globalKey).take(399)]);
  }

  Iterable<String> childrenOf(String parent) => _children.keys.where((id) => parentFor(id) == parent);

  ({MdblistShelf shelf, List<CatalogItem> items, int updatedAt})? mdblistFor(String id) {
    final record = (_children[id] as Map?)?['mdblist'];
    if (record is! Map) return null;
    final shelf = MdblistShelf.fromJson(record['shelf']);
    final items = record['items'];
    final updatedAt = record['updatedAt'];
    if (shelf == null || items is! List || updatedAt is! int) return null;
    try {
      return (
        shelf: shelf,
        items: [
          for (final item in items.take(100).whereType<Map>()) CatalogItem.fromJson(Map<String, Object?>.from(item)),
        ],
        updatedAt: updatedAt,
      );
    } on Object {
      return null;
    }
  }

  Future<void> setMdblistShelf(String child, String parent, MdblistShelf? shelf, List<CatalogItem> items) async {
    if (_activeId != parent || isActiveKids || !isKids(child) || parentFor(child) != parent) return;
    await _setChildShelf(
      child,
      'mdblist',
      shelf == null
          ? null
          : {
              'shelf': MdblistShelf(shelf.id, shelf.name, home: true).toJson(),
              'items': [
                for (final item in items.take(100))
                  {
                    'source': item.source.name,
                    'kind': item.kind.id,
                    'title': item.title,
                    if (item.year != null) 'year': item.year,
                    'ids': item.ids.toJson(),
                  },
              ],
              'updatedAt': DateTime.now().millisecondsSinceEpoch,
            },
    );
  }

  Future<void> _setChildShelf(String id, String field, Object? value) async {
    final child = Map<String, dynamic>.from(_children[id] as Map);
    if (value == null) {
      child.remove(field);
    } else {
      child[field] = value;
    }
    _data['children'] = {..._children, id: child};
    await _save();
  }

  bool quietSceneryFor(String id) => ((_children[id] as Map?)?['quietScenery'] as bool?) ?? ageFor(id) >= 12;
  KidsAtmosphere atmosphereFor(String id) => KidsAtmosphere.fromId((_children[id] as Map?)?['atmosphere'] as String?);

  /// Children may change only their own cosmetic appearance, never policy.
  static const outfits = ['Original', 'Sailor', 'Explorer', 'Pyjamas'];
  static const dyes = ['Original', 'Lagoon', 'Peach', 'Lilac'];
  String outfitFor(String id) => (_children[id] as Map?)?['outfit'] as String? ?? 'Original';
  String dyeFor(String id) => (_children[id] as Map?)?['dye'] as String? ?? 'Original';
  static const companions = ['Fox', 'Bear', 'Owl', 'Panda', 'Cat', 'Dog'];
  String companionFor(String id) => (_children[id] as Map?)?['companion'] as String? ?? 'Fox';
  static const afterglow = ['Rooftops', 'Moonrise', 'Sunlit Coast'];
  static const scenes = ['Carousel', ...afterglow];
  static const recentRows = ['recentMovies', 'recentShows'];
  List<String> recentRowsFor(String id) {
    final saved = (_children[id] as Map?)?['recentRows'];
    return saved is List ? saved.whereType<String>().where(recentRows.contains).toSet().toList() : recentRows;
  }

  List<String> homeRowsFor(String id, {bool defaults = false}) {
    final rows = [
      'resume',
      'worlds',
      ...recentRowsFor(id),
      'kids.replay',
      'kids.favorites',
      for (final name in collections) 'kids.collection.$name',
      'kids.parentPicks',
      'kids.newEpisodes',
      'movies',
      'shows',
      'because',
      'new',
    ];
    final saved = (_children[id] as Map?)?['homeRows'];
    if (defaults || saved is! List) return rows;
    return {...saved.whereType<String>().where(rows.contains), ...rows}.toList();
  }

  bool hasHomeOrder(String id) => (_children[id] as Map?)?['homeRows'] is List;

  Future<void> setHomeOrder(String owner, List<String>? order) async {
    if (!isActiveKids || owner != activeId) return;
    final allowed = homeRowsFor(owner, defaults: true);
    if (order != null && (order.length != allowed.length || !order.toSet().containsAll(allowed))) return;
    await _setChildShelf(owner, 'homeRows', order?.toList());
  }

  bool olderLayoutFor(String id, {int? age}) => switch (layoutFor(id)) {
    'Older kids' => true,
    'Little kids' || 'Kids' => false,
    _ => (age ?? ageFor(id)) >= 12,
  };
  String afterglowFor(String id) {
    final scene = (_children[id] as Map?)?['scene'];
    return scene is String && afterglow.contains(scene) ? scene : afterglow.first;
  }

  String sceneFor(String id) => olderLayoutFor(id) ? afterglowFor(id) : scenes.first;
  bool get usesAfterglow => isActiveKids && olderLayoutFor(_activeId!);
  static const accessories = ['None', 'Crown', 'Flower', 'Star', 'Headphones'];
  String accessoryFor(String id) => (_children[id] as Map?)?['accessory'] as String? ?? 'None';
  static const sensitivities = {
    'Scary scenes': ['horror', 'scary', 'frightening', 'nightmare'],
    'Violence': ['violence', 'violent', 'gore', 'bloodshed'],
    'Strong language': ['strong language', 'profanity', 'swearing'],
    'Mature themes': ['mature themes', 'sexual content', 'nudity'],
    'Flashing lights': ['flashing lights', 'strobe', 'photosensitive'],
    'Intense scenes': ['intense scenes', 'disturbing', 'upsetting'],
    'Sexual content': ['sex scene', 'sexual', 'nudity', 'erotic'],
    'Alcohol and drugs': [
      'drugs',
      'alcohol',
      'drinking',
      'substance abuse',
      'intoxication',
      'methamphetamine',
      'cocaine',
      'heroin ',
    ],
    'Emotional distress': ['bereavement', 'grief', 'death of', 'trauma', 'emotional distress'],
  };
  static const severityNames = ['None', 'Mild', 'Moderate', 'Strong'];
  static List<String> contentClues(CatalogItem metadata) {
    final text = [metadata.overview, ...?metadata.genres].join(' ').toLowerCase();
    return [
      for (final entry in sensitivities.entries)
        if (entry.value.any(text.contains)) entry.key,
    ];
  }

  Map guideFor(String child) => (_children[child] as Map?)?['guide'] as Map? ?? const {};
  Map reportsFor(String child) => guideFor(child)['reports'] as Map? ?? const {};
  bool get needsLocalRatingFilter => isActiveKids && (allowUnrated || reportsFor(_activeId!).isNotEmpty);

  Future<void> queueFamilyReview(String owner, Iterable<MediaItem> items) async {
    if (!isActiveKids || activeId != owner) return;
    final guide = guideFor(owner);
    final reports = reportsFor(owner);
    final added = <String, dynamic>{};
    for (final item in items) {
      if (added.length + reports.length >= 1000) break;
      if (item.serverId == null ||
          !item.isMovie && !item.isShow ||
          reports.containsKey(item.globalKey) ||
          !libraryAllowed(item.serverId, item.libraryId) ||
          (ratingAge(item.contentRating) != null && guide['verifiedOnly'] != true))
        continue;
      added[item.globalKey] = {'title': item.displayTitle, 'server': item.contentRating, 'year': item.year};
    }
    if (added.isNotEmpty) {
      await _setChildShelf(owner, 'guide', {
        ...guide,
        'reports': {...reports, ...added},
      });
    }
  }

  Future<void> updateGuide(
    String child,
    String parent, {
    bool? verifiedOnly,
    Map<String, int>? limits,
    String? key,
    Map<String, dynamic>? report,
  }) async {
    if (activeId != parent || isActiveKids || parentFor(child) != parent) throw StateError('Parent required');
    final guide = Map<String, dynamic>.from(guideFor(child));
    if (verifiedOnly != null) guide['verifiedOnly'] = verifiedOnly;
    if (limits != null) {
      if (limits.entries.any((e) => !sensitivities.containsKey(e.key) || e.value < 0 || e.value > 3)) {
        throw ArgumentError('Invalid content limit');
      }
      guide['limits'] = limits;
    }
    if (key != null && report != null) guide['reports'] = {...reportsFor(child), key: report};
    await _setChildShelf(child, 'guide', guide);
  }

  static int? guideAge(Map report) {
    final ratings = (report['ratings'] as List? ?? const []).whereType<String>();
    int? age = report['parentAge'] as int?;
    for (final rating in ratings) {
      final value = ratingAge(rating);
      if (value != null && (age == null || value > age)) age = value;
    }
    return age;
  }

  static bool needsReview(Map report) {
    if (report['mismatch'] == true) return true;
    final labels = [if (report['server'] != null) report['server'], ...?report['ratings'] as List?];
    final ages = labels.map((value) => ratingAge(value as String?)).toSet();
    return guideAge(report) == null ||
        ages.contains(null) ||
        ages.length > 1 ||
        (report['clues'] as List? ?? const []).isNotEmpty;
  }

  // A show report applies to seasons and episodes even on a direct playback request.
  int? _guideAgeFor(MediaItem item) {
    final guide = guideFor(_activeId!);
    if (guide.isEmpty || item.kind == MediaKind.track) return null;
    final limits = guide['limits'] as Map? ?? const {};
    final reports = reportsFor(_activeId!);
    int? strictest;
    for (final key in [
      item.globalKey,
      if (item.parentId != null) '${item.serverId}:${item.parentId}',
      if (item.grandparentId != null) '${item.serverId}:${item.grandparentId}',
    ]) {
      final report = reports[key] as Map?;
      if (report == null) continue;
      if (report['mismatch'] == true) return 99;
      if (key == item.globalKey && report['year'] != null && item.year != null && item.year != report['year'])
        return 99;
      final server = report['server'] as String?;
      if (!isUnrated(server) && (ratingAge(server) ?? 99) > ageFor(_activeId!)) return 99;
      final age = guideAge(report);
      if (report['reviewed'] != true && (report['ratings'] as List? ?? const []).any((v) => ratingAge(v) == null))
        return 99;
      if (guide['verifiedOnly'] == true &&
          key == item.globalKey &&
          !isUnrated(item.contentRating) &&
          item.contentRating != server &&
          ratingAge(item.contentRating) != age)
        return 99;
      if (report['blocked'] == true ||
          (guide['verifiedOnly'] == true && needsReview(report) && report['reviewed'] != true))
        return 99;
      final levels = report['levels'] as Map? ?? const {};
      for (final clue in report['clues'] as List? ?? const []) {
        if (avoidFor(_activeId!).contains(clue) || (limits.containsKey(clue) && !levels.containsKey(clue))) return 99;
      }
      if (limits.entries.any((limit) => (levels[limit.key] as int? ?? 0) > limit.value)) return 99;
      if (age != null && (strictest == null || age > strictest)) strictest = age;
    }
    if (guide['verifiedOnly'] == true && strictest == null) return 99;
    return strictest;
  }

  List<String> avoidFor(String id) => _shelfKeys(id, 'avoid');
  final _flagged = <String>{};
  bool _sensitive(MediaItem item) {
    final avoid = (_children[_activeId] as Map?)?['avoid'];
    final limits = guideFor(_activeId!)['limits'] as Map? ?? const {};
    if ((avoid is! List || avoid.isEmpty) && limits.isEmpty) return false;
    final text = [item.title, item.summary, ...?item.genres, item.raw?['contentAdvisory']].join(' ').toLowerCase();
    if (avoid is List && avoid.any((key) => sensitivities[key]?.any(text.contains) ?? false))
      _flagged.add(item.globalKey);
    for (final limit in limits.entries) {
      for (final term in sensitivities[limit.key] ?? const <String>[]) {
        if (!text.contains(term)) continue;
        // Never infer that an unspecified advisory is mild.
        final level = text.contains('mild $term') && !text.replaceAll('mild $term', '').contains(term) ? 1 : 3;
        if (level > limit.value) _flagged.add(item.globalKey);
      }
    }
    return _flagged.contains(item.globalKey) ||
        _flagged.contains('${item.serverId}:${item.grandparentId}') ||
        _flagged.contains('${item.serverId}:${item.parentId}');
  }

  String layoutFor(String id) => (_children[id] as Map?)?['layout'] as String? ?? 'Auto';
  int tabletPosterSizeFor(String id) {
    final value = (_children[id] as Map?)?['tabletPosterSize'];
    return value is int && value >= 1 && value <= 5 ? value : 3;
  }
  bool narrateFor(String id) => (_children[id] as Map?)?['narrate'] == true;
  Future<void> setPresentation(
    String owner, {
    String? scene,
    String? companion,
    String? layout,
    int? tabletPosterSize,
    bool? narrate,
    String? accessory,
    String? outfit,
    String? dye,
  }) async {
    if (owner != activeId || !isActiveKids) return;
    if (tabletPosterSize != null && tabletPosterSize >= 1 && tabletPosterSize <= 5) {
      return _setChildShelf(owner, 'tabletPosterSize', tabletPosterSize);
    }
    if (scene != null && scenes.contains(scene)) return _setChildShelf(owner, 'scene', scene);
    if (companion != null && companions.contains(companion)) return _setChildShelf(owner, 'companion', companion);
    if (outfit != null && outfits.contains(outfit)) return _setChildShelf(owner, 'outfit', outfit);
    if (dye != null && dyes.contains(dye)) return _setChildShelf(owner, 'dye', dye);
    if (accessory != null && accessories.contains(accessory)) await _setChildShelf(owner, 'accessory', accessory);
    if (layout != null && const ['Auto', 'Little kids', 'Kids', 'Older kids'].contains(layout))
      await _setChildShelf(owner, 'layout', layout);
    if (narrate != null && owner == activeId) await _setChildShelf(owner, 'narrate', narrate);
  }

  Future<void> setActiveAvatar(String owner, KidsAvatarKind avatar) async {
    if (!isActiveKids || activeId != owner) return;
    await _setChildShelf(owner, 'avatar', avatar.name);
  }

  Future<void> setActiveAtmosphere(KidsAtmosphere value) async {
    final id = _activeId;
    if (id == null || !isKids(id)) throw StateError('An active kids profile is required');
    final child = Map<String, dynamic>.from(_children[id] as Map);
    _data['children'] = {
      ..._children,
      id: {...child, 'atmosphere': value.name},
    };
    await _save();
  }

  Set<String>? librariesFor(String id) => ((_children[id] as Map?)?['libraries'] as List?)?.cast<String>().toSet();
  bool animationOnlyFor(String id) => ((_children[id] as Map?)?['animationOnly'] as bool?) ?? false;
  bool allowUnratedFor(String id) => ((_children[id] as Map?)?['allowUnrated'] as bool?) ?? false;
  int? dailyWatchMinutesFor(String id) => (_children[id] as Map?)?['dailyWatchMinutes'] as int?;
  List<String> learningKeys(String id) => _shelfKeys(id, 'learning');
  int? learningStartFor(String id) => (_children[id] as Map?)?['learningStart'] as int?;
  int? learningEndFor(String id) => (_children[id] as Map?)?['learningEnd'] as int?;
  bool learningNow(String id, DateTime now) {
    final start = learningStartFor(id), end = learningEndFor(id);
    if (start == null || end == null) return false;
    final minute = now.hour * 60 + now.minute;
    return start < end ? minute >= start && minute < end : minute >= start || minute < end;
  }

  bool learningAllows(String id, MediaItem item, DateTime now) {
    if (!learningNow(id, now)) return true;
    final keys = learningKeys(id);
    return keys.contains(item.globalKey) ||
        ((item.isEpisode || item.kind == MediaKind.season) &&
            (keys.contains('${item.serverId}:${item.grandparentId}') ||
                (item.kind == MediaKind.season && keys.contains('${item.serverId}:${item.parentId}'))));
  }

  Future<void> toggleLearning(String parent, String id, MediaItem item) async {
    if (parent != activeId ||
        isActiveKids ||
        parentFor(id) != parent ||
        item.serverId == null ||
        !(item.isShow || item.isMovie))
      return;
    await _toggleKey(id, 'learning', item.globalKey);
  }

  int? storageFor(String id) => (_children[id] as Map?)?['storageGiB'] as int?;
  int? remainingMs;
  int? weekendFor(String id) => (_children[id] as Map?)?['weekend'] as int?;
  int? budgetFor(String id, DateTime now) => (now.weekday >= 6 ? weekendFor(id) : null) ?? dailyWatchMinutesFor(id);
  bool autoplayFor(String id) => (_children[id] as Map?)?['autoplay'] != false;
  bool fitMoviesFor(String id) => (_children[id] as Map?)?['fitMovies'] == true;
  int? minutesToBed(String id, DateTime now) {
    final start = bedtimeStartFor(id);
    if (start == null) return null;
    if (isBedtime(id, now)) return 0;
    return (start - now.hour * 60 - now.minute) % 1440;
  }

  bool get windingDown => isActiveKids && (minutesToBed(_activeId!, DateTime.now()) ?? 1440) <= 30;
  bool get permitsAutoplay => !isActiveKids || (autoplayFor(_activeId!) && !windingDown);
  bool fitsBedtime(MediaItem item, DateTime now) {
    if (!isActiveKids || !fitMoviesFor(_activeId!) || item.kind != MediaKind.movie) return true;
    final minutes = minutesToBed(_activeId!, now);
    if (minutes == null) return true;
    final duration = item.durationMs;
    return duration != null && duration > 0 && duration <= minutes * 60000 - now.second * 1000 - now.millisecond;
  }

  int? bedtimeStartFor(String id) => (_children[id] as Map?)?['bedtimeStart'] as int?;
  int? bedtimeEndFor(String id) => (_children[id] as Map?)?['bedtimeEnd'] as int?;

  /// Local clock minutes; a bedtime may cross midnight.
  bool isBedtime(String id, DateTime now) {
    final start = bedtimeStartFor(id), end = bedtimeEndFor(id);
    if (start == null || end == null || start == end) return false;
    final minute = now.hour * 60 + now.minute;
    return start < end ? minute >= start && minute < end : minute >= start || minute < end;
  }

  bool get hasLibraryRestriction => isActiveKids && librariesFor(_activeId!) != null;
  bool get animationOnly => isActiveKids && animationOnlyFor(_activeId!);
  bool get allowUnrated => isActiveKids && allowUnratedFor(_activeId!);
  bool libraryAllowed(String? serverId, String? libraryId) {
    if (!hasLibraryRestriction) return true;
    return serverId != null && libraryId != null && librariesFor(_activeId!)!.contains('$serverId:$libraryId');
  }

  bool allowsLibrary(MediaLibrary library) =>
      !isActiveKids ||
      ((library.kind == MediaKind.movie || library.kind == MediaKind.show) &&
          libraryAllowed(library.serverId, library.id));

  /// Retain trusted library/genre metadata from scoped server responses for
  /// sparse episodes and subsequent direct lookups. Never carries across users.
  MediaItem withContext(MediaItem item, {String? libraryId}) {
    if (!isActiveKids) return libraryId == null ? item : item.copyWith(libraryId: libraryId);
    final own = _itemContext[item.globalKey];
    final parent =
        _itemContext['${item.serverId}:${item.grandparentId}'] ?? _itemContext['${item.serverId}:${item.parentId}'];
    final resolved = item.copyWith(
      libraryId: libraryId ?? item.libraryId ?? own?.libraryId ?? parent?.libraryId,
      genres: item.genres?.isNotEmpty == true ? item.genres : own?.genres ?? parent?.genres,
    );
    _itemContext[item.globalKey] = (
      libraryId: resolved.libraryId,
      genres: resolved.genres,
      rating: _strictestRating(item.contentRating, own?.rating),
    );
    if (_itemContext.length > 4096) _itemContext.remove(_itemContext.keys.first);
    return resolved;
  }

  // Sparse cached rows must not downgrade a stricter classification already
  // observed in this profile session. Profile/policy changes clear the cache.
  static String? _strictestRating(String? first, String? second) {
    if (isUnrated(first)) return second ?? first;
    if (isUnrated(second)) return first;
    final a = ratingAge(first), b = ratingAge(second);
    if (a == null) return first;
    if (b == null) return second;
    return a >= b ? first : second;
  }

  KidsAvatarKind avatarFor(String id) => KidsAvatarKind.fromId((_children[id] as Map?)?['avatar'] as String?);
  String? parentFor(String id) => (_children[id] as Map?)?['parentId'] as String?;

  /// Viewing activity belongs to the active person. A parent may also view the
  /// activity of their explicitly linked children; shared server credentials
  /// do not grant access to another adult's local history.
  bool canViewActivity({required String? viewerId, required String? targetId}) {
    if (viewerId == null || targetId == null || isKids(viewerId)) return false;
    return targetId == viewerId || (isKids(targetId) && parentFor(targetId) == viewerId);
  }

  bool hideKidsFor(String? id) => ((_data['hideKids'] as Map?)?[id] as bool?) ?? false;
  bool hasHideKidsPreference(String id) => (_data['hideKids'] as Map?)?.containsKey(id) ?? false;
  bool get hasParentPin => (_data['parentPin'] as String?)?.isNotEmpty ?? false;

  /// An explicit opt-out is distinct from a missing or damaged PIN.
  bool get parentPinOptedOut => !hasParentPin && _data['parentPinOptedOut'] == true;
  bool verifyParentPin(String pin) => hasParentPin && verifyPin(pin, _data['parentPin'] as String);

  void selectProfile(String? id) {
    if (_activeId == id) return;
    remainingMs = null;
    _activeId = id;
    _approvedParents.clear();
    _itemContext.clear();
    _flagged.clear();
    notifyListeners();
  }

  Future<void> _save() {
    final encoded = jsonEncode(_data);
    final previous = _writes;
    final write = () async {
      if (previous != null) await previous;
      final prefs = _prefs;
      try {
        if (prefs == null) throw StateError('Parental controls are not initialized');
        await prefs.setString(_key, encoded);
        _committedJson = encoded;
      } catch (_) {
        if (jsonEncode(_data) == encoded) {
          _data = Map<String, dynamic>.from(jsonDecode(_committedJson) as Map);
          _approvedParents.clear();
          notifyListeners();
        }
        rethrow;
      }
    }();
    late final Future<void> queued;
    queued = write.catchError((Object _) {}).whenComplete(() {
      if (identical(_writes, queued)) _writes = null;
    });
    _writes = queued;
    notifyListeners();
    return write;
  }

  Future<void> setParentPin(String pin) async {
    if (!RegExp(r'^\d{4}$').hasMatch(pin)) throw ArgumentError('A four-digit PIN is required');
    _data['parentPin'] = computePinHash(pin);
    _data.remove('parentPinOptedOut');
    await _save();
  }

  Future<void> disableParentPin() async {
    if (isActiveKids) throw StateError('An adult session is required');
    _data.remove('parentPin');
    _data['parentPinOptedOut'] = true;
    _approvedParents.clear();
    await _save();
  }

  Future<void> setChild(
    String id, {
    required String parentId,
    required int maxAge,
    bool theme = true,
    bool? quietScenery,
    KidsAtmosphere? atmosphere,
    KidsAvatarKind? avatar,
    Set<String>? allowedLibraries,
    bool? restrictLibraries,
    bool? animationOnly,
    bool? allowUnrated,
    bool? approvedOnly,
    Map<String, String>? approvedTitles,
    List<String>? hiddenTitles,
    Map<String, dynamic>? restoredGuide,
    List<String>? recentRows,
    String? scene,
    String? companion,
    List<String>? avoid,
    bool updateTimeLimits = false,
    int? dailyWatchMinutes,
    int? weekend,
    int? storageGiB,
    int? learningStart,
    int? learningEnd,
    List<String>? learning,
    bool autoplay = true,
    bool fitMovies = false,
    int? bedtimeStart,
    int? bedtimeEnd,
  }) async {
    if ((recentRows != null ||
            learning != null ||
            learningStart != null ||
            learningEnd != null ||
            avoid != null ||
            hiddenTitles != null ||
            restoredGuide != null ||
            approvedOnly != null ||
            approvedTitles != null) &&
        (isActiveKids || _activeId != parentId)) {
      throw StateError('The linked parent must manage title approvals');
    }
    if (!hasParentPin && !parentPinOptedOut) throw StateError('Choose a parent PIN setting first');
    if (isKids(parentId) || id == parentId) throw ArgumentError('An adult parent is required');
    if (!const [0, 7, 12, 16].contains(maxAge)) throw ArgumentError('Unsupported age group');
    if (updateTimeLimits &&
        ((storageGiB != null && (storageGiB < 1 || storageGiB > 1024)) ||
            ((learningStart == null) != (learningEnd == null)) ||
            (learningStart != null && (learningStart < 0 || learningStart >= 1440 || learningStart == learningEnd)) ||
            (learningEnd != null && (learningEnd < 0 || learningEnd >= 1440)) ||
            (weekend != null && (weekend < 1 || weekend > 1440)) ||
            (dailyWatchMinutes != null && (dailyWatchMinutes < 1 || dailyWatchMinutes > 1440)) ||
            (bedtimeStart == null) != (bedtimeEnd == null) ||
            (bedtimeStart != null && (bedtimeStart < 0 || bedtimeStart >= 1440)) ||
            (bedtimeEnd != null && (bedtimeEnd < 0 || bedtimeEnd >= 1440)) ||
            (bedtimeStart != null && bedtimeStart == bedtimeEnd))) {
      throw ArgumentError('Invalid Kids time limits');
    }
    final recent = recentRows?.where(KidsProfileService.recentRows.contains).toSet().toList();
    final order = hasHomeOrder(id) && recent != null && !listEquals(recent, recentRowsFor(id)) ? homeRowsFor(id) : null;
    if (order != null) {
      final index = order.indexWhere(KidsProfileService.recentRows.contains);
      order.removeWhere(KidsProfileService.recentRows.contains);
      order.insertAll(index < 0 ? order.length : index, recent!);
    }
    _data['children'] = {
      ..._children,
      id:
          {
            ...?(_children[id] as Map?)?.cast<String, dynamic>(),
            'parentId': parentId,
            'maxAge': maxAge,
            'theme': theme,
            'quietScenery': quietScenery ?? (_children.containsKey(id) ? quietSceneryFor(id) : maxAge >= 12),
            'atmosphere': (atmosphere ?? atmosphereFor(id)).name,
            'avatar': (avatar ?? avatarFor(id)).name,
            'libraries': restrictLibraries == false ? null : allowedLibraries?.toList() ?? librariesFor(id)?.toList(),
            'animationOnly': animationOnly ?? animationOnlyFor(id),
            'allowUnrated': allowUnrated ?? allowUnratedFor(id),
            'approvedOnly': approvedOnly ?? approvedOnlyFor(id),
            'approvedTitles': ?approvedTitles,
            'guide': ?restoredGuide,
            if (scene != null && scenes.contains(scene)) 'scene': scene,
            'recentRows': ?recent,
            'homeRows': ?order,
            if (companion != null && companions.contains(companion)) 'companion': companion,
            if (learning != null) 'learning': learning,
            if (updateTimeLimits) ...{
              'storageGiB': storageGiB,
              'learningStart': learningStart,
              'learningEnd': learningEnd,
              'weekend': weekend,
              'autoplay': autoplay,
              'fitMovies': fitMovies,
            },
            if (avoid != null) 'avoid': avoid,
            if (hiddenTitles != null) 'hidden': hiddenTitles,
            'dailyWatchMinutes': updateTimeLimits ? dailyWatchMinutes : dailyWatchMinutesFor(id),
            'bedtimeStart': updateTimeLimits ? bedtimeStart : bedtimeStartFor(id),
            'bedtimeEnd': updateTimeLimits ? bedtimeEnd : bedtimeEndFor(id),
          }..removeWhere(
            (key, _) =>
                (const {'passes', 'sent', 'offers', 'requests', 'offerKinds', 'radio'}.contains(key) ||
                    (key == 'guide' && restoredGuide == null) ||
                    key == 'mdblist' ||
                    (key == 'approvedTitles' && approvedTitles == null)) &&
                parentFor(id) != parentId,
          ),
    };
    _approvedParents.clear();
    _itemContext.clear();
    _flagged.clear();
    await _save();
  }

  Future<void> removeProfile(String id) async {
    _data['children'] = {..._children}..remove(id);
    _data['dismissed'] = {...?(_data['dismissed'] as Map?)}..remove(id);
    _data['watched'] = {...?(_data['watched'] as Map?)}..remove(id);
    _data['hideKids'] = {...?(_data['hideKids'] as Map?)}..remove(id);
    await _save();
  }

  Future<void> setHideKids(String id, bool value) async {
    _data['hideKids'] = {...?(_data['hideKids'] as Map?), id: value};
    await _save();
  }

  /// Unknown/unrated values fail closed. Numeric IMDb scores are never
  /// interpreted as age classifications. Explicit country prefixes are
  /// accepted only for supported classification systems.
  static int? ratingAge(String? rating) {
    if (rating == null) return null;
    var value = rating.trim().toUpperCase();
    final separator = value.indexOf('/');
    if (separator >= 0) {
      final country = value.substring(0, separator).toLowerCase();
      value = value.substring(separator + 1);
      if (!(_countryRatings[country]?.contains(value) ?? false)) return null;
    }
    return _ratingAges[value];
  }

  static const _ratingAges = <String, int>{
    'G': 0,
    'TV-Y': 0,
    'TV-G': 0,
    'U': 0,
    'FSK 0': 0,
    '0': 0,
    'TV-Y7': 7,
    'TV-Y7-FV': 7,
    'PG': 7,
    'TV-PG': 7,
    'FSK 6': 6,
    '6': 6,
    '12': 12,
    '12A': 12,
    'FSK 12': 12,
    'PG-13': 13,
    'TV-14': 14,
    '14A': 14,
    '15': 15,
    'MA15+': 15,
    'M': 15,
    '16': 16,
    'FSK 16': 16,
    'R': 17,
    '18A': 18,
    '18': 18,
    'FSK 18': 18,
    'TV-MA': 18,
    'NC-17': 18,
    'R18+': 18,
  };

  static const _usRatings = [
    'G',
    'PG',
    'PG-13',
    'R',
    'NC-17',
    'TV-Y',
    'TV-Y7',
    'TV-Y7-FV',
    'TV-G',
    'TV-PG',
    'TV-14',
    'TV-MA',
  ];
  static const _ukRatings = ['U', 'PG', '12', '12A', '15', '18'];
  static const _countryRatings = {
    'us': _usRatings,
    'usa': _usRatings,
    'gb': _ukRatings,
    'uk': _ukRatings,
    'de': ['0', '6', '12', '16', '18', 'FSK 0', 'FSK 6', 'FSK 12', 'FSK 16', 'FSK 18'],
    'au': ['G', 'PG', 'M', 'MA15+', 'R18+'],
    'ca': ['G', 'PG', '14A', '18A', 'R'],
  };

  /// Query hints keep adult-only first pages from making a kids library look
  /// empty. Results are still checked locally; server filtering is not trusted
  /// as the access boundary.
  List<String> get allowedRatingValues => [
    for (final entry in _ratingAges.entries)
      if (entry.value <= ageFor(_activeId ?? '')) entry.key,
    for (final country in _countryRatings.entries)
      for (final rating in country.value)
        if (_ratingAges[rating]! <= ageFor(_activeId ?? '')) ...[
          '${country.key}/$rating',
          '${country.key.toUpperCase()}/$rating',
        ],
  ];

  List<MediaItem> familyMovies(
    Iterable<MediaItem> items,
    Set<String> viewers,
    DateTime now, {
    bool includeEpisodes = false,
  }) {
    final owner = activeId;
    if (owner == null || !isActiveKids || !viewers.contains(owner)) return [];
    var result = items
        .where((m) => (m.isMovie || includeEpisodes && m.isEpisode) && allows(m) && fitsBedtime(m, now))
        .toList();
    for (final id in viewers) {
      if (!isKids(id) || parentFor(id) != parentFor(owner) || isBedtime(id, now)) return [];
      if (id == owner) continue;
      // Evaluate siblings in isolation: never switch profiles or share cached ratings.
      final policy = KidsProfileService._()
        .._data = _data
        .._activeId = id;
      result = result
          .where((m) => policy.allows(m) && policy.fitsBedtime(m, now) && !passes(id).contains(m.globalKey))
          .toList();
      policy.dispose();
    }
    return result;
  }

  bool allows(MediaItem item) {
    if (!isActiveKids) return true;
    item = withContext(item);
    if (!libraryAllowed(item.serverId, item.libraryId)) return false;
    if (animationOnly && !(item.genres?.any((genre) => genre.trim().toLowerCase() == 'animation') ?? false)) {
      return false;
    }
    final radio =
        item.kind == MediaKind.track && item.serverId != null && radioKeys(_activeId!).contains(item.globalKey);
    if (!radio && !const [MediaKind.movie, MediaKind.show, MediaKind.season, MediaKind.episode].contains(item.kind))
      return false;
    if (_sensitive(item) || !learningAllows(_activeId!, item, DateTime.now())) return false;
    final hidden = (_children[_activeId] as Map?)?['hidden'];
    if (hidden is List &&
        (hidden.contains(item.globalKey) ||
            (item.grandparentId != null && hidden.contains('${item.serverId}:${item.grandparentId}')) ||
            (item.parentId != null && hidden.contains('${item.serverId}:${item.parentId}'))))
      return false;
    if (!radio && approvedOnlyFor(_activeId!)) {
      final id = switch (item.kind) {
        MediaKind.episode => item.grandparentId,
        MediaKind.season => item.grandparentId ?? item.parentId,
        _ => item.id,
      };
      final titles = (_children[_activeId] as Map?)?['approvedTitles'];
      final exact =
          (item.isMovie || item.isEpisode) &&
          (passes(_activeId!).contains(item.globalKey) || (titles is Map && titles[item.globalKey] is String));
      if (item.serverId == null ||
          (!exact && (id == null || id.isEmpty || titles is! Map || titles['${item.serverId}:$id'] is! String))) {
        return false;
      }
    }
    final maximum = ageFor(_activeId!);
    final guideAge = _guideAgeFor(item);
    if (guideAge != null && guideAge > maximum) return false;
    final knownRatings = [
      _itemContext[item.globalKey]?.rating,
      if (item.kind == MediaKind.season || item.kind == MediaKind.episode) ...[
        _itemContext['${item.serverId}:${item.grandparentId}']?.rating,
        _itemContext['${item.serverId}:${item.parentId}']?.rating,
      ],
    ];
    // A child/season's permissive label cannot override its series or a known
    // stricter item record. This also applies when unrated content is enabled.
    if (knownRatings.any(
      (rating) => !isUnrated(rating) && (ratingAge(rating) == null || ratingAge(rating)! > maximum),
    )) {
      _approvedParents.remove(item.globalKey);
      return false;
    }
    final age = ratingAge(item.contentRating);
    final parentContext =
        _itemContext['${item.serverId}:${item.grandparentId}'] ?? _itemContext['${item.serverId}:${item.parentId}'];
    final parentRating = parentContext?.rating;
    if (isUnrated(item.contentRating) && parentRating != null && !isUnrated(parentRating)) {
      final parentAge = ratingAge(parentRating);
      if (parentAge == null || parentAge > ageFor(_activeId!)) return false;
    }
    // Unrated series descendants may inherit from an already verified parent.
    // An explicit unknown classification is never inherited.
    final inherited =
        isUnrated(item.contentRating) &&
        (item.kind == MediaKind.season || item.kind == MediaKind.episode) &&
        [
          item.grandparentId,
          item.parentId,
        ].whereType<String>().any((id) => _approvedParents.contains('${item.serverId}:$id'));
    final unrated = isUnrated(item.contentRating);
    final allowed = age != null ? age <= maximum : inherited || (unrated && (allowUnrated || guideAge != null));
    if (allowed && (item.kind == MediaKind.show || item.kind == MediaKind.season)) {
      _approvedParents.add(item.globalKey);
    } else if (!allowed && (item.kind == MediaKind.show || item.kind == MediaKind.season)) {
      _approvedParents.remove(item.globalKey);
    }
    return allowed;
  }

  /// Missing ratings and explicit unrated markers are distinct from an
  /// unrecognized country classification. The latter is always hidden.
  static bool isUnrated(String? value) =>
      value == null ||
      const {'', 'NR', 'UR', 'UNRATED', 'NOT RATED', 'UNRATED/NOT RATED'}.contains(value.trim().toUpperCase());

  MediaItem? allowedItem(MediaItem? item) => item != null && allows(item) ? item : null;
  List<MediaItem> _preparePolicyContext(Iterable<MediaItem> items) {
    final snapshot = items.toList();
    // A mixed response can list episodes before their series. Classifications
    // must not depend on server ordering or which shelf is filtered first.
    for (final item in snapshot) {
      withContext(item);
    }
    for (final item in snapshot) {
      if (item.kind == MediaKind.show || item.kind == MediaKind.season) allows(item);
    }
    return snapshot;
  }

  List<MediaItem> filter(Iterable<MediaItem> items, {bool continueWatching = false}) {
    if (!isActiveKids && (!continueWatching || !hideKidsFor(_activeId))) {
      return items is List<MediaItem> ? items : items.toList();
    }
    final snapshot = isActiveKids ? _preparePolicyContext(items) : items;
    return snapshot
        .where((item) => allows(item) && (!continueWatching || !isHiddenFromContinueWatching(item)))
        .toList();
  }

  List<MediaHub> filterHubs(Iterable<MediaHub> hubs) {
    if (!isActiveKids && !hideKidsFor(_activeId)) return hubs is List<MediaHub> ? hubs : hubs.toList();
    if (isActiveKids) {
      hubs = hubs.toList();
      _preparePolicyContext(hubs.expand((hub) => hub.items));
    }
    return hubs
        .map((hub) => hub.copyWith(items: filter(hub.items, continueWatching: hub.usesContinueWatchingAction)))
        .where((hub) => hub.items.isNotEmpty || (!isActiveKids && !hub.usesContinueWatchingAction))
        .toList();
  }

  static String titleKey(MediaItem item) =>
      '${item.serverId}:${item.kind == MediaKind.episode
          ? item.grandparentId ?? item.parentId ?? item.id
          : item.kind == MediaKind.season
          ? item.parentId ?? item.id
          : item.id}';

  /// Capture the child owner before awaiting persistence. Full-series keys
  /// suppress the next episode as well as the episode the child just watched.
  Future<void> recordPlayback(MediaItem item) async {
    final owner = _activeId;
    if (!isKids(owner)) return;
    // Intentionally playing the title again puts it back on this child's shelf.
    final dismissed = {...?(_data['dismissed'] as Map?)};
    final removed = {...?((dismissed[owner] as List?)?.cast<String>())};
    final restored = removed.remove(titleKey(item));
    if (restored) {
      dismissed[owner] = removed.toList();
      _data['dismissed'] = dismissed;
    }
    final watched = {...?(_data['watched'] as Map?)};
    final keys = {...?((watched[owner] as List?)?.cast<String>())};
    if (!keys.add(titleKey(item)) && !restored) return;
    watched[owner] = keys.toList();
    _data['watched'] = watched;
    await _save();
  }

  bool isHiddenFromContinueWatching(MediaItem item) {
    if (isActiveKids) return ((_data['dismissed'] as Map?)?[_activeId] as List?)?.contains(titleKey(item)) ?? false;
    if (!hideKidsFor(_activeId)) return false;
    final watched = _data['watched'] as Map?;
    final key = titleKey(item);
    return _children.keys.any((id) => (watched?[id] as List?)?.contains(key) ?? false);
  }

  Future<void> dismissFromKidsShelf(MediaItem item, String owner) async {
    if (!isActiveKids || activeId != owner || !allows(item)) return;
    final dismissed = {...?(_data['dismissed'] as Map?)};
    dismissed[owner] = {...?((dismissed[owner] as List?)?.cast<String>()), titleKey(item)}.toList();
    _data['dismissed'] = dismissed;
    await _save();
  }

  int? continueWatchingFetchCount(int? requested) {
    if (requested == null || isActiveKids || !hideKidsFor(_activeId)) return requested;
    final watched = _data['watched'] as Map?;
    final excluded = <String>{for (final id in _children.keys) ...?((watched?[id] as List?)?.cast<String>())};
    return requested + excluded.length.clamp(0, 500);
  }

  Future<void> clearWatched() async {
    _data.remove('watched');
    for (final child in _children.values.whereType<Map>()) {
      child.remove('movieNights');
    }
    await _save();
  }

  List<String> viewingExclusionsFor(String id) =>
      List.unmodifiable(((_data['watched'] as Map?)?[id] as List?)?.cast<String>() ?? const <String>[]);

  Future<void> restoreViewingExclusions(String id, List<String> keys) async {
    if (!isKids(id) || isActiveKids) throw StateError('An adult must restore a kids profile');
    _data['watched'] = {...?(_data['watched'] as Map?), id: keys.toSet().toList()};
    await _save();
  }

  Future<void> clear() async {
    await initialize();
    _data = {};
    _approvedParents.clear();
    _itemContext.clear();
    _flagged.clear();
    await _save();
  }

  @visibleForTesting
  void resetForTesting() {
    _data = {};
    _activeId = null;
    _prefs = null;
    _initializing = null;
    _approvedParents.clear();
    _itemContext.clear();
    _flagged.clear();
    _writes = null;
    _committedJson = '{}';
  }
}

extension KidsFilteredItems on Iterable<MediaItem> {
  List<MediaItem> allowedForProfile({bool continueWatching = false}) =>
      KidsProfileService.instance.filter(this, continueWatching: continueWatching);
}
