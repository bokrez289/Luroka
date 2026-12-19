import 'dart:async';

import 'package:flutter/foundation.dart';

import '../media/home_layout.dart';
import '../media/media_hub.dart';
import '../media/media_item.dart';
import '../media/media_kind.dart';
import '../media/home_progress.dart';
import '../media/mdblist_shelf.dart';
import '../utils/global_key_utils.dart';
import '../utils/watch_state_notifier.dart';
import '../mixins/disposable_change_notifier_mixin.dart';
import '../services/storage_service.dart';
import '../utils/app_logger.dart';

/// Lives in the keyed profile session. Writes always use the captured owner,
/// even if another profile becomes active while persistence is in flight.
class HomeLayoutProvider extends ChangeNotifier with DisposableChangeNotifierMixin {
  HomeLayoutProvider({required StorageService storage, required this.profileId}) : _storage = storage {
    _watchSubscription = WatchStateNotifier().stream.listen(_onWatchEvent);
    if (profileId != null) {
      _layout = storage.getHomeLayout(profileId!);
      _writes = storage
          .migrateLegacyHomeSpotlight(profileId!)
          .then<void>(
            (_) {},
            onError: (Object error, StackTrace stack) {
              appLogger.w('Could not migrate the Home Spotlight preference', error: error, stackTrace: stack);
            },
          );
    }
  }

  final StorageService _storage;
  final String? profileId;
  final previewExtras = ValueNotifier<(List<MediaHub>, List<MediaItem>)>((const [], const []));
  HomeLayout _layout = HomeLayout();
  Future<void> _writes = Future.value();
  late final StreamSubscription<WatchStateEvent> _watchSubscription;

  @override
  void dispose() {
    previewExtras.dispose();
    _watchSubscription.cancel();
    super.dispose();
  }

  void _onWatchEvent(WatchStateEvent event) {
    if (event.changeType != WatchStateChangeType.progressUpdate || (event.viewOffset ?? 0) <= 0) return;
    final keys = {event.globalKey, for (final id in event.parentChain) buildGlobalKey(event.serverId, id)};
    if (!_layout.hiddenProgress.any(keys.contains)) return;
    unawaited(
      _mutate((current) => current.copyWith(hiddenProgress: current.hiddenProgress.difference(keys))).catchError((
        Object error,
        StackTrace stack,
      ) {
        appLogger.w('Could not restore a hidden Home item after playback', error: error, stackTrace: stack);
      }),
    );
  }

  Future<void> hideProgressItem(MediaItem item) => _mutate((current) {
    if (item.serverId == null || item.id.isEmpty) return current;
    final key = isHomeNextUp(item) ? item.seriesGlobalKey ?? item.globalKey : item.globalKey;
    return current.copyWith(hiddenProgress: {...current.hiddenProgress, key});
  });

  HomeLayout get layout => _layout;
  bool isPinned(MediaItem item) => _layout.pins.any((pin) => pin.globalKey == item.globalKey);

  Future<void> _mutate(HomeLayout Function(HomeLayout current) update) {
    final result = _writes.then((_) async {
      final owner = profileId;
      if (isDisposed || owner == null) return;
      final next = await _storage.updateHomeLayout(owner, update);
      if (isDisposed) return;
      _layout = next;
      safeNotifyListeners();
    });
    // A failed write reaches its caller without poisoning subsequent edits.
    _writes = result.then<void>((_) {}, onError: (Object _, StackTrace _) {});
    return result;
  }

  Future<void> setHidden(String key, bool hidden) => _mutate((current) {
    final keys = {...current.hidden};
    hidden ? keys.add(key) : keys.remove(key);
    final shown = {...current.shown};
    hidden ? shown.remove(key) : shown.add(key);
    return current.copyWith(hidden: keys, shown: shown);
  });

  MdblistSort? mdblistSort(String id) {
    if (profileId == null) return null;
    final saved = _storage.getLibraryPreferenceOverride(
      'explore:mdblist:$id',
      LibraryPreference.sort,
      profileId: profileId!,
    );
    if (saved case {'key': final String key, 'descending': final bool descending}) {
      if (const {'titleSort', 'year', 'rating'}.contains(key)) return (key: key, descending: descending);
    }
    return null;
  }

  Future<void> setMdblistSort(String id, MdblistSort? sort) async {
    if (isDisposed || profileId == null || !MdblistShelf.isValidId(id)) return;
    final section = 'explore:mdblist:$id';
    if (sort == null) {
      await _storage.resetLibraryPreference(section, LibraryPreference.sort, profileId: profileId!);
    } else {
      await _storage.saveLibrarySort(section, sort.key, descending: sort.descending, profileId: profileId);
    }
  }

  Future<void> setMdblistShelf(MdblistShelf shelf) => _mutate((current) {
    if (!MdblistShelf.isValidId(shelf.id) || shelf.name.trim().isEmpty) return current;
    final shelves = {for (final saved in current.mdblistShelves) saved.id: saved};
    final wasOnHome = shelves[shelf.id]?.home == true;
    if (shelf.home || shelf.discover) {
      shelves[shelf.id] = shelf;
    } else {
      shelves.remove(shelf.id);
    }
    final key = homeRowKey(MediaHub(id: shelf.homeRowId, title: '', type: 'mixed', items: const []));
    return current.copyWith(
      mdblistShelves: shelves.values,
      hidden: !wasOnHome && shelf.home ? current.hidden.difference({key}) : current.hidden,
    );
  });

  HomeLayout _withSplitProgress(HomeLayout current, bool? split) {
    if (split != true || current.order.contains(homeNextUpKey)) {
      return current.copyWith(splitContinueWatching: split);
    }
    final order = List<String>.of(current.order);
    final resumeIndex = order.indexOf(homeContinueWatchingKey);
    if (resumeIndex >= 0) order.insert(resumeIndex + 1, homeNextUpKey);
    return current.copyWith(splitContinueWatching: split, order: order);
  }

  Future<void> setSplitContinueWatching(bool split, {bool reveal = false}) => _mutate(
    (current) => _withSplitProgress(
      current,
      split,
    ).copyWith(hidden: split && reveal ? current.hidden.difference({homeNextUpKey}) : null),
  );

  Future<void> setSpotlightSource(HomeSpotlightSource source) =>
      _mutate((current) => current.copyWith(spotlightSource: source));

  Future<void> setUpcomingEpisodes({bool? enabled, UpcomingEpisodesSource? source, bool reveal = false}) => _mutate(
    (current) => current.copyWith(
      upcomingEpisodesEnabled: enabled,
      upcomingEpisodesSource: source,
      hidden: reveal && enabled == true && !current.upcomingEpisodesEnabled
          ? current.hidden.difference({
              homeRowKey(const MediaHub(id: homeUpcomingEpisodesId, title: '', type: 'episode', items: [])),
            })
          : null,
    ),
  );

  Future<void> setUpcomingHidden(String key, {String? title, List<String> identityKeys = const []}) =>
      _mutate((current) {
        final hidden = {...current.hiddenUpcoming};
        final aliases = {...current.hiddenUpcomingAliases};
        if (title == null) {
          hidden.remove(key);
          aliases.remove(key);
        } else {
          hidden[key] = title;
          if (identityKeys.isNotEmpty) aliases[key] = identityKeys;
        }
        return current.copyWith(hiddenUpcoming: hidden, hiddenUpcomingAliases: aliases);
      });

  Future<void> setTonightEnabled(bool enabled) => _mutate((current) => current.copyWith(tonightEnabled: enabled));

  Future<void> setTvLibraryLayout(TvLibraryLayout layout) =>
      _mutate((current) => current.copyWith(tvLibraryLayout: layout));

  Future<void> setGuideChoices({
    HomeSpotlightSource? spotlight,
    bool? splitProgress,
    TvLibraryLayout? tvLibraryLayout,
    Iterable<String>? studioOrder,
    Iterable<String>? hiddenStudios,
  }) => _mutate(
    (current) => _withSplitProgress(current, splitProgress).copyWith(
      spotlightSource: spotlight,
      tvLibraryLayout: tvLibraryLayout,
      studioOrder: studioOrder,
      hiddenStudios: hiddenStudios,
    ),
  );

  Future<void> setStudios({required Iterable<String> order, required Iterable<String> hidden}) =>
      _mutate((current) => current.copyWith(studioOrder: order, hiddenStudios: hidden));

  Future<void> moveRow(List<MediaHub> availableRows, String key, int offset) =>
      _moveRow(availableRows, key, (from) => from + offset);

  Future<void> moveRowToTop(List<MediaHub> availableRows, String key) => _moveRow(availableRows, key, (_) => 0);

  Future<void> _moveRow(List<MediaHub> availableRows, String key, int Function(int) destination) => _mutate((current) {
    final keys = current.arrange(availableRows, includeHidden: true).map(homeRowKey).toSet().toList();
    final from = keys.indexOf(key);
    final to = destination(from);
    if (from < 0 || to < 0 || to >= keys.length || from == to) return current;
    keys.insert(to, keys.removeAt(from));
    // Preserve rows from temporarily disconnected servers for their return.
    return current.copyWith(order: [...keys, ...current.order.where((key) => !keys.contains(key))]);
  });

  Future<void> setPinned(MediaItem item, bool pinned, {bool reveal = false}) => _mutate((current) {
    if (item.kind != MediaKind.collection || item.serverId?.isNotEmpty != true || item.id.isEmpty) return current;
    return current.copyWith(
      hidden: pinned && reveal
          ? current.hidden.difference({
              homeRowKey(const MediaHub(id: homePinnedCollectionsId, title: '', type: 'collection', items: [])),
            })
          : null,
      pins: [
        for (final pin in current.pins)
          if (pin.globalKey != item.globalKey) pin,
        if (pinned) item,
      ],
    );
  });

  Future<void> changeOption(String key, String field, Object? value) => _mutate((current) {
    final options = {...current.options};
    final next = HomeRowOptions.fromJson({...?options[key]?.toJson(), field: value});
    if (next.toJson().isEmpty) {
      options.remove(key);
    } else {
      options[key] = next;
    }
    return current.copyWith(options: options);
  });

  Future<void> setArtwork(String key, bool episodes) => _mutate((current) {
    final old = current.options[key];
    return current.copyWith(
      options: {
        ...current.options,
        key: HomeRowOptions.fromJson({
          ...?old?.toJson(),
          'safeArt': !episodes,
          if (episodes) 'style': HomeCardStyle.landscape.name,
        }),
      },
    );
  });

  Future<void> reorderPins(int from, int to) => _mutate((current) {
    final pins = [...current.pins];
    if (from >= pins.length || to >= pins.length) return current;
    pins.insert(to, pins.removeAt(from));
    return current.copyWith(pins: pins);
  });

  Future<void> restoreArrangement(HomeLayout before) => _mutate(
    (current) => current.copyWith(
      order: before.order,
      hidden: before.hidden,
      shown: before.shown,
      options: before.options,
      splitContinueWatching: before.splitContinueWatching,
      upcomingEpisodesEnabled: before.upcomingEpisodesEnabled,
      upcomingEpisodesSource: before.upcomingEpisodesSource,
      spotlightSource: before.spotlightSource,
      hiddenUpcoming: before.hiddenUpcoming,
      hiddenUpcomingAliases: before.hiddenUpcomingAliases,
      pins: before.pins,
    ),
  );

  Future<void> applyPreset(HomePreset preset, List<MediaHub> rows) => _mutate((current) {
    final eligible = rows
        .where(
          (row) =>
              (!row.id.startsWith('home.catalog:') && !row.id.startsWith('home.mix:')) ||
              !current.isHidden(row) ||
              (preset == HomePreset.discovery &&
                  const {
                    'home.catalog:trendingMovies',
                    'home.catalog:trendingShows',
                    'home.mix:inspired',
                  }.contains(row.id)),
        )
        .toList();
    bool discovery(MediaHub row) =>
        row.id.startsWith('home.catalog:') || row.id.startsWith('home.mdblist:') || row.id.startsWith('home.mix:');
    bool show(MediaHub row) => switch (preset) {
      HomePreset.minimal => row.id == homeContinueWatchingId || row.id == homeNextUpId || row.isRecentlyAddedHub,
      HomePreset.library => !discovery(row) && !isSeasonalHomeRow(row),
      HomePreset.discovery => discovery(row) || !isSeasonalHomeRow(row),
      HomePreset.studio => !isSeasonalHomeRow(row),
    };
    final keys = eligible.map(homeRowKey).toSet();
    final ordered = [
      if (preset == HomePreset.discovery) ...eligible.where(discovery),
      ...eligible.where((row) => preset != HomePreset.discovery || !discovery(row)),
    ];
    return current.copyWith(
      order: [...ordered.map(homeRowKey), ...current.order.where((k) => !keys.contains(k))],
      hidden: {...current.hidden.difference(keys), ...eligible.where((row) => !show(row)).map(homeRowKey)},
      shown: {...current.shown.difference(keys), ...eligible.where(show).map(homeRowKey)},
      spotlightSource: switch (preset) {
        HomePreset.minimal => HomeSpotlightSource.continueWatching,
        HomePreset.discovery => HomeSpotlightSource.trending,
        _ => HomeSpotlightSource.forYou,
      },
    );
  });

  Future<void> resetRows() => _mutate((current) => current.copyWith(order: [], hidden: [], shown: []));
}
