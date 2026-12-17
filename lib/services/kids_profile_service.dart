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

/// Device-local parental controls. Connections and server watch state remain
/// shared; this store owns only Luroka's restrictions and viewing exclusions.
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
    await _setChildShelf(child, 'approvedTitles', titles);
  }

  List<String> _shelfKeys(String id, String field) {
    final value = (_children[id] as Map?)?[field];
    return value is List ? List.unmodifiable(value.whereType<String>()) : const [];
  }

  bool isFavorite(MediaItem item) => isActiveKids && favoriteKeys(_activeId!).contains(item.globalKey);

  Future<void> toggleFavorite(MediaItem item, String owner) async {
    if (_activeId != owner || !isActiveKids || item.serverId == null || !(item.isMovie || item.isShow) || !allows(item)) {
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
    _activeId = id;
    _approvedParents.clear();
    _itemContext.clear();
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
    bool updateTimeLimits = false,
    int? dailyWatchMinutes,
    int? bedtimeStart,
    int? bedtimeEnd,
  }) async {
    if ((approvedOnly != null || approvedTitles != null) && (isActiveKids || _activeId != parentId)) {
      throw StateError('The linked parent must manage title approvals');
    }
    if (!hasParentPin && !parentPinOptedOut) throw StateError('Choose a parent PIN setting first');
    if (isKids(parentId) || id == parentId) throw ArgumentError('An adult parent is required');
    if (!const [0, 7, 12, 16].contains(maxAge)) throw ArgumentError('Unsupported age group');
    if (updateTimeLimits &&
        ((dailyWatchMinutes != null && (dailyWatchMinutes < 1 || dailyWatchMinutes > 1440)) ||
            (bedtimeStart == null) != (bedtimeEnd == null) ||
            (bedtimeStart != null && (bedtimeStart < 0 || bedtimeStart >= 1440)) ||
            (bedtimeEnd != null && (bedtimeEnd < 0 || bedtimeEnd >= 1440)) ||
            (bedtimeStart != null && bedtimeStart == bedtimeEnd))) {
      throw ArgumentError('Invalid Kids time limits');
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
            'dailyWatchMinutes': updateTimeLimits ? dailyWatchMinutes : dailyWatchMinutesFor(id),
            'bedtimeStart': updateTimeLimits ? bedtimeStart : bedtimeStartFor(id),
            'bedtimeEnd': updateTimeLimits ? bedtimeEnd : bedtimeEndFor(id),
          }..removeWhere(
            (key, _) =>
                (key == 'mdblist' || (key == 'approvedTitles' && approvedTitles == null)) && parentFor(id) != parentId,
          ),
    };
    _approvedParents.clear();
    _itemContext.clear();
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

  bool allows(MediaItem item) {
    if (!isActiveKids) return true;
    item = withContext(item);
    if (!libraryAllowed(item.serverId, item.libraryId)) return false;
    if (animationOnly && !(item.genres?.any((genre) => genre.trim().toLowerCase() == 'animation') ?? false)) {
      return false;
    }
    if (!const [MediaKind.movie, MediaKind.show, MediaKind.season, MediaKind.episode].contains(item.kind)) return false;
    if (approvedOnlyFor(_activeId!)) {
      final id = switch (item.kind) {
        MediaKind.episode => item.grandparentId,
        MediaKind.season => item.grandparentId ?? item.parentId,
        _ => item.id,
      };
      final titles = (_children[_activeId] as Map?)?['approvedTitles'];
      if (item.serverId == null ||
          id == null ||
          id.isEmpty ||
          titles is! Map ||
          titles['${item.serverId}:$id'] is! String) {
        return false;
      }
    }
    final maximum = ageFor(_activeId!);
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
    final allowed = age != null ? age <= ageFor(_activeId!) : inherited || (unrated && allowUnrated);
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
    _writes = null;
    _committedJson = '{}';
  }
}

extension KidsFilteredItems on Iterable<MediaItem> {
  List<MediaItem> allowedForProfile({bool continueWatching = false}) =>
      KidsProfileService.instance.filter(this, continueWatching: continueWatching);
}
