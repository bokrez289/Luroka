import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../media/ids.dart';
import '../media/anime_favorites.dart';
import '../media/library_filter_selection.dart';
import '../media/library_query.dart';
import '../media/home_layout.dart';
import '../media/media_kind.dart';
import '../media/studio_sort.dart';
import '../media/title_copies.dart';
import '../models/catalog/catalog_item.dart';

import 'package:uuid/uuid.dart';

import '../profiles/profile.dart';
import '../utils/log_redaction_manager.dart';
import '../utils/app_logger.dart';
import 'base_shared_preferences_service.dart';
import 'catalog/favorite_availability_state.dart';
import 'profile_appearance_service.dart';

enum LibraryPreference { filters, sort, grouping, tab }

class StorageService extends BaseSharedPreferencesService {
  static const String _keyPlexToken = 'plex_token';
  static const String _keyClientId = 'client_identifier';
  static const String _keySelectedLibraryKey = 'selected_library_key';
  static const String _keyLibraryFilters = 'library_filters';
  static const String _keyLibraryOrder = 'library_order';
  static const String _keyCurrentUserUUID = 'current_user_uuid';
  static const String _keyHiddenLibraries = 'hidden_libraries';
  static const String _keyServersList = 'servers_list';
  static const String _keyServerOrder = 'server_order';
  static const String _keyActiveProfileId = 'active_app_profile_id';
  static const String _keyRecentSearches = 'recent_searches';
  static const String _keyHomeLayout = 'custom_home_layout';
  static const String _keyShowOtherPlexHomeProfiles = 'luroka_show_other_plex_home_profiles';

  // The profile session can be replaced while an older session is still
  // writing. Serialize Home changes by actual preference scope, including
  // Plex Home profiles sharing the same underlying user scope.
  final Map<String, Future<void>> _homeLayoutWrites = {};
  final ValueNotifier<(String, int)?> catalogFavoritesChanges = ValueNotifier(null);
  final availabilityRefresh = ValueNotifier<int>(0);
  final Map<String, int> _homeScopeEpochs = {};
  int _homeClearEpoch = 0;
  bool _homeClearPending = false;
  Future<void> _homeClearBarrier = Future<void>.value();

  // Key prefixes for per-id storage
  static const String _prefixServerEndpoint = 'server_endpoint_';
  static const String _prefixLibraryFilters = 'library_filters_';
  static const String _prefixLibrarySort = 'library_sort_';
  static const String _prefixLibraryGrouping = 'library_grouping_';
  static const String _prefixLibraryTab = 'library_tab_';
  static const String _prefixPlexHomeUsers = 'plex_home_users_';
  static const String _prefixProfileLastUsed = 'profile_last_used_';
  // Key groups for bulk clearing
  static const List<String> _credentialKeys = [_keyPlexToken, _keyClientId, _keyCurrentUserUUID];

  static const List<String> _libraryPreferenceKeys = [
    _keyLibraryFilters,
    _keyLibraryOrder,
    _keyHiddenLibraries,
    'selected_source_libraries',
  ];

  StorageService._();

  static Future<StorageService> getInstance() {
    return BaseSharedPreferencesService.initializeInstance(() => StorageService._());
  }

  bool getShowOtherPlexHomeProfiles() => prefs.getBool(_keyShowOtherPlexHomeProfiles) ?? false;

  Future<void> setShowOtherPlexHomeProfiles(bool show) => prefs.setBool(_keyShowOtherPlexHomeProfiles, show);

  @override
  Future<void> onInit() async {
    // Seed known values so logs can redact immediately on startup. Reading
    // the legacy plex_token slot here is acceptable: it's a one-shot
    // redaction-priming read for any tokens lingering from before the
    // migration ran (after migration the slot is empty so this is a no-op).
    // ignore: deprecated_member_use_from_same_package
    LogRedactionManager.registerToken(getPlexToken());
    await _migratePlexHomeUserScopes();
  }

  /// One-time repair for prefs scoped by a full `plex-home-…` profile id.
  /// [parsePlexHomeProfileId] historically rejected real 16-hex home-user
  /// uuids, so `_userPrefix` fell back to the full profile id and wrote
  /// `user_plex-home-{acct}-{uuid}_*` keys instead of the intended
  /// `user_{uuid}_*`. Move them onto the uuid scope. On conflict the
  /// full-id value wins: it is the more recently written one (uuid-scoped
  /// keys can only predate the profiles migration).
  Future<void> _migratePlexHomeUserScopes() async {
    const scopePrefix = 'user_plex-home-';
    final keys = prefs.keys.where((k) => k.startsWith(scopePrefix)).toList(growable: false);
    for (final key in keys) {
      final withoutUserPrefix = key.substring('user_'.length);
      // Profile ids contain no underscores, so the first `_` ends the scope.
      final sep = withoutUserPrefix.indexOf('_');
      if (sep <= 0) continue;
      final parsed = parsePlexHomeProfileId(withoutUserPrefix.substring(0, sep));
      if (parsed == null) continue;
      final newKey = 'user_${parsed.homeUserUuid}_${withoutUserPrefix.substring(sep + 1)}';
      switch (prefs.get(key)) {
        case final List<Object?> v:
          await prefs.setStringList(newKey, v.cast<String>());
        case final String v:
          await prefs.setString(newKey, v);
        case final bool v:
          await prefs.setBool(newKey, v);
        case final int v:
          await prefs.setInt(newKey, v);
        case final double v:
          await prefs.setDouble(newKey, v);
        default:
          continue; // Unknown shape — leave the old key untouched.
      }
      await prefs.remove(key);
    }
  }

  // User-scoped storage for per-profile library settings

  /// Returns the scope identifier for the active profile, or `null` if no
  /// profile is active.
  ///
  /// For Plex Home profiles (id format `plex-home-{connId}-{homeUserUuid}`)
  /// the scope is the home-user UUID — keeps per-user library prefs working
  /// the same way the legacy `currentUserUUID` did. For local profiles, the
  /// full profile id is the scope.
  String? activeUserScope() => _activeUserScope();

  String userScopeForProfileId(String profileId) => profileUserScope(profileId);

  String? _activeUserScope() {
    final id = getActiveProfileId();
    if (id == null) return null;
    return profileUserScope(id);
  }

  /// Returns `'user_{scope}_'` for the active profile, or `''` if no
  /// profile is active.
  String get _userPrefix {
    final scope = _activeUserScope();
    return scope != null ? 'user_${scope}_' : '';
  }

  String _userPrefixForProfileId(String profileId) => 'user_${userScopeForProfileId(profileId)}_';

  /// Scope prefix for a write: the explicit [profileId] when given, otherwise
  /// the active profile's (or `''` when none is active).
  String _prefixFor(String? profileId) => profileId == null ? _userPrefix : _userPrefixForProfileId(profileId);

  List<CatalogItem> getCatalogFavorites(String profileId) => _catalogList(profileId, 'catalog_favorites_v1');

  List<CatalogItem> availabilityWatches(String profileId) => _catalogList(profileId, 'availability_watches_v1');

  List<CatalogItem> _catalogList(String profileId, String list) {
    final raw = prefs.get('${_userPrefixForProfileId(profileId)}$list');
    if (raw == null) return [];
    if (raw is! String) throw const FormatException('Invalid catalog favorites');
    final decoded = jsonDecode(raw);
    if (decoded is! List) throw const FormatException('Invalid catalog favorites');
    return decoded.map((value) {
      if (value is! Map) throw const FormatException('Invalid catalog favorite');
      final item = CatalogItem.fromJson(value.cast<String, Object?>());
      if (!canFavoriteCatalogItem(item)) {
        throw const FormatException('Invalid catalog favorite identity');
      }
      return item;
    }).toList();
  }

  static bool canFavoriteCatalogItem(CatalogItem item) =>
      (item.kind == MediaKind.movie || item.kind == MediaKind.show) && item.ids.toExternalIds().hasCatalogIds;

  static bool sameCatalogFavorite(CatalogItem a, CatalogItem b) =>
      a.kind == b.kind &&
      !contradicts(a.ids.toExternalIds(), b.ids.toExternalIds()) &&
      a.ids.toExternalIds().intersects(b.ids.toExternalIds());

  Future<void> setCatalogFavorite(String profileId, CatalogItem item, bool favorite) =>
      _updateCatalogList(profileId, 'catalog_favorites_v1', item, favorite);

  Future<void> setAvailabilityWatch(String profileId, CatalogItem item, bool enabled) =>
      _updateCatalogList(profileId, 'availability_watches_v1', item, enabled);

  Future<void> _updateCatalogList(String profileId, String list, CatalogItem item, bool enabled) {
    if (!canFavoriteCatalogItem(item)) {
      return Future.error(ArgumentError('Catalog favorite requires a movie or show with a catalog ID'));
    }
    final scope = userScopeForProfileId(profileId);
    final epoch = _homeScopeEpochs[scope] ?? 0;
    final clearEpoch = _homeClearEpoch;
    return _serializeHomeLayout(profileId, () async {
      if ((_homeScopeEpochs[scope] ?? 0) != epoch || _homeClearEpoch != clearEpoch) {
        throw StateError('Profile was cleared');
      }
      final items = _catalogList(profileId, list);
      items.removeWhere((entry) => sameCatalogFavorite(entry, item));
      if (enabled) items.add(item);
      final key = '${_userPrefixForProfileId(profileId)}$list';
      final previous = prefs.getString(key);
      try {
        await prefs.setString(key, jsonEncode([for (final entry in items) entry.toJson()]));
      } catch (error, stack) {
        try {
          if (previous == null) {
            await prefs.remove(key);
          } else {
            await prefs.setString(key, previous);
          }
        } catch (_) {}
        Error.throwWithStackTrace(error, stack);
      }
      catalogFavoritesChanges.value = (profileId, (catalogFavoritesChanges.value?.$2 ?? 0) + 1);
    });
  }

  /// Reads a profile-owned snapshot. Invalid data is rejected, not replaced.
  Map<String, FavoriteAvailabilityState> getFavoriteAvailability(String profileId) {
    final raw = prefs.get('${_userPrefixForProfileId(profileId)}catalog_availability_v1');
    if (raw == null) return {};
    if (raw is! String) throw const FormatException('Invalid favorite availability');
    final value = jsonDecode(raw);
    if (value is! Map) throw const FormatException('Invalid favorite availability');
    return value.map((key, entry) {
      if (key is! String || entry is! Map) throw const FormatException('Invalid favorite availability');
      return MapEntry(key, FavoriteAvailabilityState.fromJson(entry.cast<String, Object?>()));
    });
  }

  /// Serializes observations with profile deletion and favorite writes.
  Future<void> saveFavoriteAvailability(
    String profileId,
    Map<String, FavoriteAvailabilityState> states, {
    required bool Function() isCurrent,
  }) {
    final scope = userScopeForProfileId(profileId);
    final epoch = _homeScopeEpochs[scope] ?? 0;
    final clearEpoch = _homeClearEpoch;
    return _serializeHomeLayout(profileId, () async {
      if (!isCurrent() || (_homeScopeEpochs[scope] ?? 0) != epoch || _homeClearEpoch != clearEpoch) return;
      // Do not silently overwrite a damaged snapshot.
      getFavoriteAvailability(profileId);
      await prefs.setString(
        '${_userPrefixForProfileId(profileId)}catalog_availability_v1',
        jsonEncode({for (final entry in states.entries) entry.key: entry.value.toJson()}),
      );
    });
  }

  HomeLayout getHomeLayout(String profileId) {
    final data = _readJsonMap('${_userPrefixForProfileId(profileId)}$_keyHomeLayout');
    return data == null ? HomeLayout() : HomeLayout.fromJson(data);
  }

  Set<String> getSeerrRequestMarks(String profileId, String account) =>
      (_getStringList('${_userPrefixForProfileId(profileId)}seerr_requests_v1_$account') ?? const <String>[]).toSet();

  Future<void> addSeerrRequestMarks(
    String profileId,
    String account,
    Set<String> marks, {
    Set<String> remove = const {},
    required bool Function() isCurrent,
  }) {
    final scope = userScopeForProfileId(profileId);
    final epoch = _homeScopeEpochs[scope] ?? 0;
    final clearEpoch = _homeClearEpoch;
    return _serializeHomeLayout(profileId, () async {
      if (!isCurrent() || (_homeScopeEpochs[scope] ?? 0) != epoch || _homeClearEpoch != clearEpoch) return;
      final key = '${_userPrefixForProfileId(profileId)}seerr_requests_v1_$account';
      final updated = {...getSeerrRequestMarks(profileId, account), ...marks}..removeAll(remove);
      await _setStringList(key, updated.toList());
    });
  }

  Future<T> _serializeHomeLayout<T>(String profileId, Future<T> Function() operation) {
    final scope = userScopeForProfileId(profileId);
    final prior = _homeLayoutWrites[scope];
    final Future<T> result;
    if (prior == null && !_homeClearPending) {
      try {
        result = operation();
      } catch (error, stack) {
        return Future<T>.error(error, stack);
      }
    } else {
      result = Future.wait([?prior, if (_homeClearPending) _homeClearBarrier]).then((_) => operation());
    }
    final settled = result.then<void>((_) {}, onError: (Object error, StackTrace stack) {});
    _homeLayoutWrites[scope] = settled;
    unawaited(
      settled.then((_) {
        if (identical(_homeLayoutWrites[scope], settled)) _homeLayoutWrites.remove(scope);
      }),
    );
    return result;
  }

  Future<void> saveHomeLayout(String profileId, HomeLayout layout) => _serializeHomeLayout(
    profileId,
    () => _setJsonMap('${_userPrefixForProfileId(profileId)}$_keyHomeLayout', layout.toJson()),
  );

  /// Applies a read-modify-write against the latest persisted profile layout.
  Future<HomeLayout> updateHomeLayout(String profileId, HomeLayout Function(HomeLayout) update) =>
      _serializeHomeLayout(profileId, () async {
        final next = update(getHomeLayout(profileId));
        await _setJsonMap('${_userPrefixForProfileId(profileId)}$_keyHomeLayout', next.toJson());
        return next;
      });

  /// Version 1 Home layouts predate Spotlight sources. Record their existing
  /// Trending behavior explicitly, without dropping unknown fields or
  /// rewriting malformed/newer data. Safe to repeat and to race with edits.
  Future<void> migrateLegacyHomeSpotlight(String profileId) => _migrateLegacyHomeSpotlight(profileId);

  Future<void> _migrateLegacyHomeSpotlight(String profileId, {bool Function()? isCurrent}) =>
      _serializeHomeLayout(profileId, () async {
        if (isCurrent != null && !isCurrent()) return;
        final key = '${_userPrefixForProfileId(profileId)}$_keyHomeLayout';
        final exists = prefs.containsKey(key);
        Map<String, dynamic>? current;
        if (exists) {
          final raw = prefs.get(key);
          if (raw is! String) return;
          try {
            final decoded = jsonDecode(raw);
            if (decoded is! Map<String, dynamic>) return;
            current = decoded;
          } catch (_) {
            return;
          }
        }
        if (current?.containsKey('spotlightSource') == true) return;
        final version = current?['version'];
        if (version != null && (version is! int || version > 2)) return;
        await _setJsonMap(key, {...?current, 'version': 2, 'spotlightSource': HomeSpotlightSource.trending.name});
      });

  /// Best-effort boot migration for known profiles. Later-discovered Plex
  /// Home users are migrated when their own profile session is opened.
  Future<void> migrateKnownHomeSpotlights(Iterable<String> profileIds) {
    final ids = profileIds.where((id) => id.isNotEmpty).toSet();
    final clearEpoch = _homeClearEpoch;
    final scopeEpochs = {
      for (final id in ids) userScopeForProfileId(id): _homeScopeEpochs[userScopeForProfileId(id)] ?? 0,
    };
    return () async {
      for (final id in ids) {
        final scope = userScopeForProfileId(id);
        bool current() => _homeClearEpoch == clearEpoch && (_homeScopeEpochs[scope] ?? 0) == scopeEpochs[scope];
        if (!current()) continue;
        try {
          await _migrateLegacyHomeSpotlight(id, isCurrent: current);
        } catch (error, stack) {
          appLogger.w('Could not migrate a profile Home Spotlight preference', error: error, stackTrace: stack);
        }
      }
    }();
  }

  /// Called only by explicit new-profile creation, never by activation or
  /// restore. Existing and unrecognized profiles keep the legacy default.
  Future<bool> initializeNewProfileHome(String profileId) => _serializeHomeLayout(profileId, () async {
    final key = '${_userPrefixForProfileId(profileId)}$_keyHomeLayout';
    if (prefs.containsKey(key)) return false;
    await _setJsonMap(key, HomeLayout(spotlightSource: HomeSpotlightSource.forYou).toJson());
    return true;
  });

  /// Compensate failed profile creation without erasing a later user edit.
  Future<void> removeNewProfileHomeIfUnchanged(String profileId) => _serializeHomeLayout(profileId, () async {
    final key = '${_userPrefixForProfileId(profileId)}$_keyHomeLayout';
    final original = jsonEncode(HomeLayout(spotlightSource: HomeSpotlightSource.forYou).toJson());
    if (prefs.getString(key) == original) await prefs.remove(key);
  });

  Map<String, dynamic> getLibraryCoverRecipes({required String? profileId}) =>
      _readJsonMap('${profileId == null ? '' : _userPrefixForProfileId(profileId)}library_cover_recipes_v1') ?? {};

  Future<void> saveLibraryCoverRecipes(Map<String, Object?> recipes, {required String? profileId}) =>
      _setJsonMap('${profileId == null ? '' : _userPrefixForProfileId(profileId)}library_cover_recipes_v1', recipes);

  AnimeFavoritesRules getAnimeFavoritesRules(String profileId) =>
      AnimeFavoritesRules.fromJson(_readJsonMap('${_userPrefixForProfileId(profileId)}anime_favorites_v1'));

  Future<void> saveAnimeFavoritesRules(String profileId, AnimeFavoritesRules rules) =>
      _setJsonMap('${_userPrefixForProfileId(profileId)}anime_favorites_v1', rules.toJson());

  bool getFavoritesHideWatched(String profileId) =>
      prefs.getBool('${_userPrefixForProfileId(profileId)}favorites_hide_watched') ?? false;

  Future<void> setFavoritesHideWatched(String profileId, bool value) async {
    await prefs.setBool('${_userPrefixForProfileId(profileId)}favorites_hide_watched', value);
  }

  static String _prefPrefix(LibraryPreference preference) => switch (preference) {
    LibraryPreference.filters => _prefixLibraryFilters,
    LibraryPreference.sort => _prefixLibrarySort,
    LibraryPreference.grouping => _prefixLibraryGrouping,
    LibraryPreference.tab => _prefixLibraryTab,
  };

  /// Read [baseKey] from the [prefix]-scoped slot, adopting the legacy
  /// unscoped value once: the scoped key wins; otherwise the unscoped value is
  /// copied into it and the unscoped key removed. [read]/[write] carry the
  /// per-type codec. Adoption is skipped when [prefix] is empty (no scope to
  /// migrate into) or [allowLegacyAdoption] is false (a scope other than the
  /// active profile's, which must not steal legacy prefs).
  T? _readScopedWithLegacyMigration<T extends Object>(
    String baseKey, {
    required String prefix,
    required T? Function(String key) read,
    required void Function(String key, T value) write,
    bool allowLegacyAdoption = true,
  }) {
    final scopedKey = '$prefix$baseKey';
    final value = read(scopedKey);
    if (value != null || prefix.isEmpty || !allowLegacyAdoption) return value;
    final legacy = read(baseKey);
    if (legacy != null) {
      write(scopedKey, legacy);
      prefs.remove(baseKey);
    }
    return legacy;
  }

  /// Read a string with user-scoped key, migrating from legacy key if needed.
  String? _getScopedString(String baseKey) => _readScopedWithLegacyMigration<String>(
    baseKey,
    prefix: _userPrefix,
    read: readNullableString,
    write: prefs.setString,
  );

  // Per-Server Endpoint URL (for multi-server connection caching)
  Future<void> saveServerEndpoint(ServerId serverId, String url) async {
    await prefs.setString('$_prefixServerEndpoint$serverId', url);
    LogRedactionManager.registerServerUrl(url);
  }

  String? getServerEndpoint(ServerId serverId) {
    return readNullableString('$_prefixServerEndpoint$serverId');
  }

  Future<void> clearServerEndpoint(ServerId serverId) async {
    await prefs.remove('$_prefixServerEndpoint$serverId');
  }

  // Plex.tv Token — read once by [ConnectionBootstrap.migrateLegacyPlexAccount]
  // on the upgrade run. The new pipeline stores Plex account tokens on
  // [PlexAccountConnection.accountToken] in [ConnectionRegistry].
  @Deprecated(
    'Read PlexAccountConnection.accountToken from ConnectionRegistry instead. '
    'Only ConnectionBootstrap.migrateLegacyPlexAccount may use this.',
  )
  String? getPlexToken() {
    return readNullableString(_keyPlexToken);
  }

  /// Drop the legacy `plex_token` slot. Called by
  /// [ConnectionBootstrap.migrateLegacyPlexAccount] after the token has
  /// been moved into a [PlexAccountConnection] row, so a later sign-out
  /// doesn't get resurrected on next launch (the migration would
  /// otherwise see the orphaned token and re-create the connection).
  Future<void> clearLegacyPlexToken() async {
    await prefs.remove(_keyPlexToken);
  }

  /// Return the persisted device identifier, generating and saving a UUID on
  /// first call. Used by Plex's `X-Plex-Client-Identifier` header so plex.tv
  /// sees the same device across launches; not Plex-specific in itself —
  /// Jellyfin's `DeviceId` header reuses the same value too.
  Future<String> getOrCreateClientIdentifier() async {
    final existing = readNullableString(_keyClientId);
    if (existing != null && existing.isNotEmpty) return existing;
    final generated = const Uuid().v4();
    await prefs.setString(_keyClientId, generated);
    return generated;
  }

  // Clear all credentials
  Future<void> clearCredentials() async {
    await Future.wait([..._credentialKeys.map((k) => prefs.remove(k)), clearMultiServerData()]);
    LogRedactionManager.clearTrackedValues();
  }

  // Selected Library Key (replaces index-based selection)
  Future<void> saveSelectedLibraryKey(String key, {String? profileId}) async {
    final prefix = _prefixFor(profileId);
    await prefs.setString('$prefix$_keySelectedLibraryKey', key);
  }

  String? getSelectedLibraryKey() {
    return _getScopedString(_keySelectedLibraryKey);
  }

  Future<void> clearSelectedLibraryKey({required String profileId, void Function()? checkCurrent}) =>
      _resetScopedPreference(_keySelectedLibraryKey, profileId: profileId, checkCurrent: checkCurrent);

  /// Remove only the selected library override, never another library's map.
  Future<void> resetLibraryPreference(
    String sectionId,
    LibraryPreference preference, {
    required String profileId,
    void Function()? checkCurrent,
  }) =>
      _resetScopedPreference('${_prefPrefix(preference)}$sectionId', profileId: profileId, checkCurrent: checkCurrent);

  Future<void> _resetScopedPreference(
    String baseKey, {
    required String profileId,
    void Function()? checkCurrent,
  }) async {
    // A reset must not resurrect the legacy slot through read-time adoption.
    checkCurrent?.call();
    if (getActiveProfileId() == profileId && prefs.containsKey(baseKey)) {
      await prefs.remove(baseKey);
      checkCurrent?.call();
    }
    await prefs.remove('${_userPrefixForProfileId(profileId)}$baseKey');
  }

  Object? getLibraryPreferenceOverride(String sectionId, LibraryPreference preference, {required String profileId}) {
    final key = '${_userPrefixForProfileId(profileId)}${_prefPrefix(preference)}$sectionId';
    return switch (preference) {
      // Filters persist as a clause array (older builds wrote a map; the
      // decoder migrates both), so this one cannot go through _readJsonMap.
      LibraryPreference.filters => () {
        final raw = readNullableString(key);
        if (raw == null) return null;
        final clauses = decodeLibraryFilterSelection(raw);
        return clauses.isEmpty ? null : clauses;
      }(),
      LibraryPreference.sort => _readJsonMap(key, legacyStringOk: true),
      LibraryPreference.grouping || LibraryPreference.tab => readNullableString(key),
    };
  }

  // Library filters (stored as a JSON array of clauses)
  Future<void> saveLibraryFilters(List<LibraryFilter> filters, {String? sectionId, String? profileId}) async {
    final baseKey = sectionId != null ? '$_prefixLibraryFilters$sectionId' : _keyLibraryFilters;
    final jsonString = encodeLibraryFilterSelection(filters);
    final prefix = _prefixFor(profileId);
    await prefs.setString('$prefix$baseKey', jsonString);
  }

  List<LibraryFilter> getLibraryFilters({String? sectionId, bool legacyGlobalFallback = true}) {
    final baseKey = sectionId != null ? '$_prefixLibraryFilters$sectionId' : _keyLibraryFilters;

    // Prefer per-library filters when available
    var jsonString = _getScopedString(baseKey);
    if (jsonString == null && sectionId != null && legacyGlobalFallback) {
      // Legacy support: fall back to global filters if present. Surfaces
      // that are not a library (e.g. the downloads tabs) pass
      // legacyGlobalFallback: false so a stale global filter cannot leak
      // into their restored selection.
      jsonString = _getScopedString(_keyLibraryFilters);
    }
    if (jsonString == null) return const [];
    return decodeLibraryFilterSelection(jsonString);
  }

  // Library Sort (per-library, stored individually with descending flag)
  /// Studio browsing remembers sorts across studios and restarts, separately
  /// for All / Movies / TV Shows and within the active profile's preference scope.
  StudioSort getStudioSort({MediaKind? kind}) {
    final key = 'studio_sort_${kind?.name ?? 'all'}';
    final saved = readNullableString('$_userPrefix$key') ?? readNullableString('${_userPrefix}studio_sort_all');
    return StudioSort.values.where((value) => value.name == saved && value.availableFor(kind)).firstOrNull ??
        StudioSort.titleAscending;
  }

  Future<void> saveStudioSort(StudioSort sort, {MediaKind? kind}) async {
    if (!sort.availableFor(kind)) return;
    await prefs.setString('${_userPrefix}studio_sort_${kind?.name ?? 'all'}', sort.name);
  }

  StudioSort getFavoritesSort({MediaKind? kind}) {
    final saved =
        readNullableString('${_userPrefix}favorites_sort_${kind?.name ?? 'all'}') ??
        readNullableString('${_userPrefix}favorites_sort_all');
    return StudioSort.values
            .where((value) => value.name == saved && value != StudioSort.recentlyAddedEpisode)
            .firstOrNull ??
        StudioSort.titleAscending;
  }

  Future<void> saveFavoritesSort(StudioSort sort, {MediaKind? kind}) async {
    if (sort == StudioSort.recentlyAddedEpisode) return;
    await prefs.setString('${_userPrefix}favorites_sort_${kind?.name ?? 'all'}', sort.name);
  }

  Future<void> saveLibrarySort(String sectionId, String sortKey, {bool descending = false, String? profileId}) async {
    final sortData = {'key': sortKey, 'descending': descending};
    final prefix = _prefixFor(profileId);
    await _setJsonMap('$prefix$_prefixLibrarySort$sectionId', sortData);
  }

  Map<String, dynamic>? getLibrarySort(String sectionId) => _readScopedWithLegacyMigration<Map<String, dynamic>>(
    '$_prefixLibrarySort$sectionId',
    prefix: _userPrefix,
    read: (key) => _readJsonMap(key, legacyStringOk: true),
    write: _setJsonMap,
  );

  /// Remove a stored sort for [sectionId], including the legacy unscoped
  /// slot so a cleared sort cannot resurrect through read-time adoption.
  Future<void> clearLibrarySort(String sectionId) async {
    await prefs.remove('$_userPrefix$_prefixLibrarySort$sectionId');
    await prefs.remove('$_prefixLibrarySort$sectionId');
  }

  // Library Grouping (per-library, e.g., 'movies', 'shows', 'seasons', 'episodes')
  Future<void> saveLibraryGrouping(String sectionId, String grouping, {String? profileId}) async {
    final prefix = _prefixFor(profileId);
    await prefs.setString('$prefix$_prefixLibraryGrouping$sectionId', grouping);
  }

  String? getLibraryGrouping(String sectionId) {
    return _getScopedString('$_prefixLibraryGrouping$sectionId');
  }

  // Library Tab (per-library, saves last selected tab name)
  Future<void> saveLibraryTab(String sectionId, String tabName, {String? profileId}) async {
    final prefix = _prefixFor(profileId);
    await prefs.setString('$prefix$_prefixLibraryTab$sectionId', tabName);
  }

  String? getLibraryTab(String sectionId) {
    // Older builds stored this as an int; `readNullableString` drops a value it
    // cannot read and falls back to null, which is the correct behaviour here.
    return readNullableString('$_userPrefix$_prefixLibraryTab$sectionId');
  }

  // Hidden Libraries (stored as JSON array of library section IDs)
  Future<void> saveHiddenLibraries(Set<String> libraryKeys) async {
    await _setStringList('$_userPrefix$_keyHiddenLibraries', libraryKeys.toList());
  }

  Future<void> saveHiddenLibrariesForProfile(String profileId, Set<String> libraryKeys) async {
    await _setStringList('${_userPrefixForProfileId(profileId)}$_keyHiddenLibraries', libraryKeys.toList());
  }

  /// Null preserves existing installations' all-sources behavior. An empty
  /// selection is distinct from no preference and excludes every library.
  Set<String>? getSelectedSourceLibraries({String? profileId}) {
    final prefix = profileId == null ? _userPrefix : _userPrefixForProfileId(profileId);
    final raw = readNullableString('${prefix}selected_source_libraries');
    return raw == null ? null : _decodeStringSet(raw);
  }

  Future<void> saveSelectedSourceLibraries(Set<String> keys, {String? profileId}) =>
      _setStringList('${_prefixFor(profileId)}selected_source_libraries', keys.toList());

  Set<String> getHiddenLibraries() {
    final jsonString = _getScopedString(_keyHiddenLibraries);
    return _decodeStringSet(jsonString);
  }

  Set<String> getHiddenLibrariesForProfile(String profileId) => _decodeStringSet(
    _readScopedWithLegacyMigration<String>(
      _keyHiddenLibraries,
      prefix: _userPrefixForProfileId(profileId),
      read: readNullableString,
      write: prefs.setString,
      // Only the active profile may adopt the legacy unscoped value. Otherwise
      // merely opening another profile's scoped provider could steal legacy
      // preferences into the wrong scope.
      allowLegacyAdoption: getActiveProfileId() == profileId,
    ),
  );

  Set<String> _decodeStringSet(String? jsonString) {
    if (jsonString == null) return {};

    try {
      final list = json.decode(jsonString) as List<dynamic>;
      return list.map((e) => e.toString()).toSet();
    } catch (e) {
      return {};
    }
  }

  // Clear library preferences (scoped to current user, plus the legacy
  // unscoped slots when a user scope is active).
  Future<void> clearLibraryPreferences() async {
    final prefixes = <String>{_userPrefix, ''};
    await Future.wait([
      for (final prefix in prefixes) ...[
        ..._libraryPreferenceKeys.map((k) => prefs.remove('$prefix$k')),
        prefs.remove('$prefix$_keySelectedLibraryKey'),
        _clearKeysWithPrefix('$prefix$_prefixLibrarySort'),
        _clearKeysWithPrefix('$prefix$_prefixLibraryFilters'),
        _clearKeysWithPrefix('$prefix$_prefixLibraryGrouping'),
        _clearKeysWithPrefix('$prefix$_prefixLibraryTab'),
      ],
    ]);
  }

  /// Clear library preferences for [serverId] within [profileId]'s user scope.
  ///
  /// Library-specific preferences are keyed by `serverId:libraryId`, so when a
  /// profile loses access to a server those entries must go too. Otherwise a
  /// later re-add of the same physical server revives old hidden/order/filter
  /// choices.
  Future<void> clearLibraryPreferencesForServer(
    ServerId serverId, {
    required String profileId,
    bool includeLegacy = false,
  }) async {
    final prefixes = <String>{_userPrefixForProfileId(profileId), if (includeLegacy) ''};
    await Future.wait(prefixes.map((prefix) => _clearLibraryPreferencesForServerPrefix(prefix, serverId)));
  }

  /// Clear [serverId] library preferences from every user scope and legacy
  /// unscoped storage. Used when no remaining profile has access to the server.
  Future<void> clearLibraryPreferencesForServerEverywhere(ServerId serverId) async {
    await Future.wait([
      _clearLibraryPreferencesForServerPrefix('', serverId),
      _filterServerEntriesFromAllStringListKeys(_keyLibraryOrder, serverId),
      _filterServerEntriesFromAllStringListKeys(_keyHiddenLibraries, serverId),
      _clearServerSelectedLibraryKeysEverywhere(serverId),
      _clearServerPerLibraryKeysEverywhere(_prefixLibrarySort, serverId),
      _clearServerPerLibraryKeysEverywhere(_prefixLibraryFilters, serverId),
      _clearServerPerLibraryKeysEverywhere(_prefixLibraryGrouping, serverId),
      _clearServerPerLibraryKeysEverywhere(_prefixLibraryTab, serverId),
    ]);
  }

  Future<void> _clearLibraryPreferencesForServerPrefix(String prefix, ServerId serverId) async {
    await Future.wait([
      _filterServerEntriesFromStringList('$prefix$_keyLibraryOrder', serverId),
      _filterServerEntriesFromStringList('$prefix$_keyHiddenLibraries', serverId),
      _clearSelectedLibraryForServer('$prefix$_keySelectedLibraryKey', serverId),
      _clearKeysWithPrefixForServer('$prefix$_prefixLibrarySort', serverId),
      _clearKeysWithPrefixForServer('$prefix$_prefixLibraryFilters', serverId),
      _clearKeysWithPrefixForServer('$prefix$_prefixLibraryGrouping', serverId),
      _clearKeysWithPrefixForServer('$prefix$_prefixLibraryTab', serverId),
    ]);
  }

  // Library Order (stored as JSON list of library keys)
  Future<void> saveLibraryOrder(List<String> libraryKeys, {String? profileId}) async {
    final prefix = _prefixFor(profileId);
    await _setStringList('$prefix$_keyLibraryOrder', libraryKeys);
  }

  List<String>? getLibraryOrder() => _readScopedWithLegacyMigration<List<String>>(
    _keyLibraryOrder,
    prefix: _userPrefix,
    read: _getStringList,
    write: _setStringList,
  );

  Future<void> clearLibraryOrder({required String profileId, void Function()? checkCurrent}) =>
      _resetScopedPreference(_keyLibraryOrder, profileId: profileId, checkCurrent: checkCurrent);

  // Recent searches (scoped to the active profile when available)
  List<String> getRecentSearches() => _getStringList('$_userPrefix$_keyRecentSearches') ?? const [];

  Future<void> saveRecentSearches(List<String> queries) async {
    await _setStringList('$_userPrefix$_keyRecentSearches', queries);
  }

  Future<void> clearRecentSearches() async {
    await prefs.remove('$_userPrefix$_keyRecentSearches');
  }

  // Current User UUID — read once by [ConnectionBootstrap._promoteActiveProfileFromLegacy]
  // on the upgrade run, then cleared. Replaced by
  // [getActiveProfileId] / [setActiveProfileId].
  @Deprecated(
    'Use setActiveProfileId / getActiveProfileId. '
    'Only ConnectionBootstrap._promoteActiveProfileFromLegacy may read this.',
  )
  String? getCurrentUserUUID() {
    return readNullableString(_keyCurrentUserUUID);
  }

  /// Clears the legacy `currentUserUUID` slot. Used by the upgrade migration.
  Future<void> clearCurrentUserUUID() async {
    await prefs.remove(_keyCurrentUserUUID);
  }

  // Clear all user-related data (for logout)
  Future<void> clearUserData() async {
    await Future.wait([clearCredentials(), clearLibraryPreferences()]);
  }

  // Multi-Server Support Methods
  //
  // Servers now live on [PlexAccountConnection.servers] in
  // [ConnectionRegistry]. The legacy `servers_list` JSON slot is read once
  // by [ConnectionBootstrap.migrateLegacyPlexAccount] and then dropped.

  /// Get legacy servers list as JSON string. Use [ConnectionRegistry] for
  /// fresh data; this exists only for the boot-time migration.
  @Deprecated(
    'Read PlexAccountConnection.servers from ConnectionRegistry. '
    'Only ConnectionBootstrap.migrateLegacyPlexAccount may use this.',
  )
  String? getServersListJson() {
    return readNullableString(_keyServersList);
  }

  /// Clear the legacy servers list.
  Future<void> clearServersList() async {
    if (prefs.containsKey(_keyServersList)) await prefs.remove(_keyServersList);
  }

  Future<void> clearMultiServerData() async {
    await Future.wait([clearServersList(), clearServerOrder(), _clearKeysWithPrefix(_prefixServerEndpoint)]);
  }

  /// Clear legacy server order.
  Future<void> clearServerOrder() async {
    await prefs.remove(_keyServerOrder);
  }

  // Active app-level profile (kids mode / multi-user gating)

  String? getActiveProfileId() => readNullableString(_keyActiveProfileId);

  Future<void> setActiveProfileId(String id) async {
    await prefs.setString(_keyActiveProfileId, id);
  }

  Future<void> clearActiveProfileId() async {
    await prefs.remove(_keyActiveProfileId);
  }

  // Per-connection Plex Home users cache. Plex Home profiles are not
  // persisted as Profile rows — they're fetched live by [PlexHomeService]
  // and cached here so the picker can paint immediately on cold start.
  // Stored as a JSON list of [PlexHomeUser] payloads, no TTL — the service
  // refreshes in the background via stale-while-revalidate.
  Future<void> savePlexHomeUsersCache(String connectionId, List<Map<String, dynamic>> users) async {
    await prefs.setString('$_prefixPlexHomeUsers$connectionId', json.encode(users));
  }

  String? getPlexHomeUsersCacheJson(String connectionId) {
    return readNullableString('$_prefixPlexHomeUsers$connectionId');
  }

  Future<void> clearPlexHomeUsersCache(String connectionId) async {
    await prefs.remove('$_prefixPlexHomeUsers$connectionId');
  }

  Future<void> clearAllPlexHomeUsersCache() async {
    await _clearKeysWithPrefix(_prefixPlexHomeUsers);
  }

  // `lastUsedAt` for ordering and future filtering of profiles by recency
  // (currently surfaced via `Profile.lastUsedAt`). Stored separately so it
  // works for both DB-backed local profiles and virtual Plex Home profiles
  // (which don't have a Profile row to update).
  Future<void> markProfileUsed(String profileId, DateTime at) async {
    await prefs.setInt('$_prefixProfileLastUsed$profileId', at.millisecondsSinceEpoch);
  }

  DateTime? getProfileLastUsed(String profileId) {
    final ms = readNullableInt('$_prefixProfileLastUsed$profileId');
    return ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
  }

  Future<void> clearAllProfileLastUsed() async {
    await _clearKeysWithPrefix(_prefixProfileLastUsed);
  }

  Future<void> clearProfileLastUsed(String profileId) async {
    await prefs.remove('$_prefixProfileLastUsed$profileId');
  }

  /// Remove every user-scoped pref under [profileId]'s scope. For Plex Home
  /// profiles the scope is the home-user uuid, which is shared by any borrow
  /// of the same home user — only call when that user's access is being torn
  /// down entirely (profile delete / account sign-out).
  Future<void> clearUserScopedPreferencesForProfile(String profileId) {
    final scope = userScopeForProfileId(profileId);
    _homeScopeEpochs.update(scope, (value) => value + 1, ifAbsent: () => 1);
    return _serializeHomeLayout(profileId, () => _clearKeysWithPrefix(_userPrefixForProfileId(profileId)));
  }

  Future<void> deleteLocalProfilePreferences(String profileId, {String? settingsKey}) {
    final scope = userScopeForProfileId(profileId);
    _homeScopeEpochs.update(scope, (value) => value + 1, ifAbsent: () => 1);
    return _serializeHomeLayout(profileId, () {
      final prefix = _userPrefixForProfileId(profileId);
      return ProfileAppearanceService.instance.deleteProfileAppearance(profileId, {
        '$_prefixProfileLastUsed$profileId',
        ?settingsKey,
        ...prefs.keys.where((key) => key.startsWith(prefix)),
      });
    });
  }

  /// Remove user-scoped prefs for every scope (full logout).
  Future<void> clearAllUserScopedPreferences() {
    _homeClearEpoch++;
    final pending = [_homeClearBarrier, ..._homeLayoutWrites.values];
    final result = Future.wait(pending).then((_) => _clearKeysWithPrefix('user_'));
    _homeClearPending = true;
    final settled = result.then<void>((_) {}, onError: (Object error, StackTrace stack) {});
    _homeClearBarrier = settled;
    unawaited(settled.then((_) {
      if (identical(_homeClearBarrier, settled)) _homeClearPending = false;
    }));
    return result;
  }

  // Private helper methods

  /// Helper to read and decode JSON `List<String>` from preferences
  List<String>? _getStringList(String key) {
    final jsonString = readNullableString(key);
    if (jsonString == null) return null;

    try {
      final decoded = json.decode(jsonString) as List<dynamic>;
      return decoded.map((e) => e.toString()).toList();
    } catch (e) {
      return null;
    }
  }

  /// Helper to read and decode JSON Map from preferences
  ///
  /// [key] - The preference key to read
  /// [legacyStringOk] - If true, returns {'key': value, 'descending': false}
  /// when value is a plain string (for legacy library sort)
  Map<String, dynamic>? _readJsonMap(String key, {bool legacyStringOk = false}) {
    final jsonString = readNullableString(key);
    if (jsonString == null) return null;

    return decodeJsonStringToMap(jsonString, legacyStringOk: legacyStringOk);
  }

  Future<void> _clearKeysWithPrefix(String prefix) async {
    final keys = prefs.keys.where((k) => k.startsWith(prefix)).toList(growable: false);
    await Future.wait(keys.map((k) => prefs.remove(k)));
  }

  bool _belongsToServer(String value, ServerId serverId) => value.startsWith('$serverId:');

  Future<void> _filterServerEntriesFromStringList(String key, ServerId serverId) async {
    final values = _getStringList(key);
    if (values == null || values.isEmpty) return;
    final filtered = values.where((value) => !_belongsToServer(value, serverId)).toList(growable: false);
    if (filtered.length == values.length) return;
    if (filtered.isEmpty) {
      await prefs.remove(key);
    } else {
      await _setStringList(key, filtered);
    }
  }

  /// Run [op] over every slot holding [baseKey]: the legacy unscoped key plus
  /// each `user_{scope}_{baseKey}` variant.
  Future<void> _forEachScopedKey(String baseKey, Future<void> Function(String key) op) async {
    final keys = prefs.keys
        .where((key) => key == baseKey || (key.startsWith('user_') && key.endsWith('_$baseKey')))
        .toList(growable: false);
    await Future.wait(keys.map(op));
  }

  Future<void> _filterServerEntriesFromAllStringListKeys(String baseKey, ServerId serverId) =>
      _forEachScopedKey(baseKey, (key) => _filterServerEntriesFromStringList(key, serverId));

  Future<void> _clearSelectedLibraryForServer(String key, ServerId serverId) async {
    final selected = readNullableString(key);
    if (selected != null && _belongsToServer(selected, serverId)) {
      await prefs.remove(key);
    }
  }

  Future<void> _clearServerSelectedLibraryKeysEverywhere(ServerId serverId) =>
      _forEachScopedKey(_keySelectedLibraryKey, (key) => _clearSelectedLibraryForServer(key, serverId));

  Future<void> _clearKeysWithPrefixForServer(String keyPrefix, ServerId serverId) async {
    final serverPrefix = '$serverId:';
    final keys = prefs.keys
        .where((key) => key.startsWith(keyPrefix) && key.substring(keyPrefix.length).startsWith(serverPrefix))
        .toList(growable: false);
    await Future.wait(keys.map((key) => prefs.remove(key)));
  }

  Future<void> _clearServerPerLibraryKeysEverywhere(String basePrefix, ServerId serverId) async {
    final serverPrefix = '$serverId:';
    final scopedMarker = '_$basePrefix';
    final keys = prefs.keys
        .where((key) {
          if (key.startsWith(basePrefix)) {
            return key.substring(basePrefix.length).startsWith(serverPrefix);
          }
          if (!key.startsWith('user_')) return false;
          final markerIndex = key.lastIndexOf(scopedMarker);
          if (markerIndex == -1) return false;
          final suffix = key.substring(markerIndex + scopedMarker.length);
          return suffix.startsWith(serverPrefix);
        })
        .toList(growable: false);
    await Future.wait(keys.map((key) => prefs.remove(key)));
  }

  // Public JSON helpers for reducing boilerplate

  Future<void> _setJsonMap(String key, Map<String, dynamic> data) async {
    final jsonString = json.encode(data);
    await prefs.setString(key, jsonString);
  }

  /// Save a string list as JSON array
  Future<void> _setStringList(String key, List<String> list) async {
    final jsonString = json.encode(list);
    await prefs.setString(key, jsonString);
  }
}
