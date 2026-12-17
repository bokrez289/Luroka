import 'dart:convert';

import 'media_hub.dart';
import 'media_item.dart';
import 'home_progress.dart';
import 'mdblist_shelf.dart';
import 'media_kind.dart';
import 'show_episode_state.dart';
import 'title_copies.dart' show foldTitle;

const homeContinueWatchingId = 'continue_watching';
const homeNextUpId = 'home.nextup';
const homePinnedCollectionsId = 'custom_pinned_collections';
const homeStudiosId = 'custom_studios';
const homeUpcomingEpisodesId = 'home.upcoming_episodes';
const homeTonightId = 'home.tonight';

enum HomeSpotlightSource { forYou, trending, continueWatching }
enum UpcomingEpisodesSource { favorites, previouslyWatched, both, watchedFavorites }

/// Includes library identity: split hubs from two libraries may share an identifier.
String homeRowKey(MediaHub hub) => jsonEncode([hub.serverId, hub.libraryId, hub.identifier ?? hub.id]);

String get homeContinueWatchingKey =>
    homeRowKey(const MediaHub(id: homeContinueWatchingId, title: '', type: 'mixed', items: []));
String get homeNextUpKey => homeRowKey(const MediaHub(id: homeNextUpId, title: '', type: 'mixed', items: []));

/// Seasonal recommendation shelves are optional by default, while ordinary
/// server recommendations and recently-added shelves remain visible.
bool isSeasonalHomeRow(MediaHub hub) {
  final text = '${hub.title} ${hub.identifier ?? ''}'.replaceAll(RegExp(r'[._/\-]'), ' ');
  return RegExp(
        r"\b(christmas|xmas|halloween|thanksgiving|holiday|holidays|valentine|easter|new year|santa(?:['’]?s)?\s+(?:nice|naughty)\s+list)\b",
        caseSensitive: false,
      ).hasMatch(text) ||
      RegExp(r'\boh\s*[,!–-]?\s*the\s+horror\b', caseSensitive: false).hasMatch(text);
}

List<MediaHub> buildHomeRows({
  required List<MediaHub> hubs,
  required List<MediaItem> onDeck,
  required List<MediaItem> pins,
  required String continueWatchingTitle,
  required String pinnedTitle,
  List<MediaItem> studios = const [],
  String studiosTitle = 'Studios',
  bool hasMoreContinueWatching = false,
  bool splitContinueWatching = false,
  bool hasMoreNextUp = false,
  String nextUpTitle = 'Next Up',
  bool includeEmpty = false,
  List<MediaItem> upcomingEpisodes = const [],
  String upcomingTitle = 'Upcoming episodes',
  bool includeUpcomingPlaceholder = false,
}) {
  final resume = splitContinueWatching ? onDeck.where((item) => !isHomeNextUp(item)).toList() : onDeck;
  final nextUp = splitContinueWatching ? onDeck.where(isHomeNextUp).toList() : const <MediaItem>[];
  return [
    if (includeEmpty || resume.isNotEmpty || hasMoreContinueWatching)
      MediaHub(
        id: homeContinueWatchingId,
        title: continueWatchingTitle,
        type: 'mixed',
        items: resume,
        size: resume.length + (hasMoreContinueWatching ? 1 : 0),
        more: hasMoreContinueWatching,
      ),
    if (splitContinueWatching && (includeEmpty || nextUp.isNotEmpty || hasMoreNextUp))
      MediaHub(
        id: homeNextUpId,
        title: nextUpTitle,
        type: 'mixed',
        items: nextUp,
        size: nextUp.length + (hasMoreNextUp ? 1 : 0),
        more: hasMoreNextUp,
      ),
    if (includeEmpty || pins.isNotEmpty)
      MediaHub(id: homePinnedCollectionsId, title: pinnedTitle, type: 'collection', items: pins, size: pins.length),
    if (includeEmpty || studios.isNotEmpty)
      MediaHub(id: homeStudiosId, title: studiosTitle, type: 'studio', items: studios, size: studios.length),
    if (upcomingEpisodes.isNotEmpty || includeUpcomingPlaceholder)
      MediaHub(id: homeUpcomingEpisodesId, title: upcomingTitle, type: 'episode', items: upcomingEpisodes),
    ...hubs.where((hub) => includeEmpty || hub.items.isNotEmpty),
  ];
}

enum TvLibraryLayout { quickMenu, cinemaShelf, posterGallery }

/// Local presentation preferences, independent of upstream's fetch/watch state.
class HomeLayout {
  HomeLayout({
    Iterable<String> order = const [],
    Iterable<String> hidden = const [],
    Iterable<String> shown = const [],
    Iterable<MediaItem> pins = const [],
    this.splitContinueWatching = false,
    this.tvLibraryLayout = TvLibraryLayout.quickMenu,
    this.spotlightSource = HomeSpotlightSource.trending,
    this.upcomingEpisodesEnabled = false,
    this.tonightEnabled = true,
    this.upcomingEpisodesSource = UpcomingEpisodesSource.favorites,
    Iterable<String> studioOrder = const [],
    Iterable<String> hiddenStudios = const [],
    Iterable<String> hiddenProgress = const [],
    Map<String, String> hiddenUpcoming = const {},
    Map<String, List<String>> hiddenUpcomingAliases = const {},
    Iterable<MdblistShelf> mdblistShelves = const [],
  }) : order = List.unmodifiable(order.toSet()),
       hidden = Set.unmodifiable(hidden),
       shown = Set.unmodifiable(shown),
       pins = List.unmodifiable(pins),
       studioOrder = List.unmodifiable(studioOrder.toSet()),
       hiddenStudios = Set.unmodifiable(hiddenStudios),
       hiddenProgress = Set.unmodifiable(hiddenProgress),
       hiddenUpcoming = Map.unmodifiable(hiddenUpcoming),
       hiddenUpcomingAliases = Map.unmodifiable({
         for (final entry in hiddenUpcomingAliases.entries) entry.key: List<String>.unmodifiable(entry.value),
       }),
       mdblistShelves = List.unmodifiable(mdblistShelves);

  final List<String> order;
  final Set<String> hidden;
  final Set<String> shown;
  final List<MediaItem> pins;
  final bool splitContinueWatching;
  final TvLibraryLayout tvLibraryLayout;
  final HomeSpotlightSource spotlightSource;
  final bool upcomingEpisodesEnabled;
  final bool tonightEnabled;
  final UpcomingEpisodesSource upcomingEpisodesSource;
  final List<String> studioOrder;
  final Set<String> hiddenStudios;
  final Set<String> hiddenProgress;
  final Map<String, String> hiddenUpcoming;
  final Map<String, List<String>> hiddenUpcomingAliases;

  Set<String> get hiddenUpcomingKeys => {
    ...hiddenUpcoming.keys,
    for (final key in hiddenUpcoming.keys) ...?hiddenUpcomingAliases[key],
  };

  List<MediaItem> visibleUpcoming(List<MediaItem> sorted, {Set<String> pendingHides = const {}}) {
    final selected = <String>{};
    final releases = <(String, String?, String), List<int>>{};
    final visible = <MediaItem>[];
    for (final item in sorted) {
      final key = item.raw?['upcomingShowKey'];
      if (key is! String || hiddenUpcoming.containsKey(key) || pendingHides.contains(key)) continue;
      // A double release can arrive under conflicting provider keys. Collapse only
      // identical displayed batches, without changing either series' library identity.
      final batch = item.raw?['upcomingEpisodes'] as List<ScheduledEpisode>?;
      final title = batch != null && batch.length > 1 ? foldTitle(item.displayTitle) : '';
      final episodes = batch == null
          ? '${item.parentIndex}:${item.index}'
          : (batch.map((episode) => episode.key).toList()..sort()).join(',');
      final release = (title.isEmpty ? key : 'batch:$title', item.originallyAvailableAt, episodes);
      final matches = releases.putIfAbsent(release, () => []);
      final show = item.raw?['upcomingShow'];
      final index = matches.where((i) {
        final previous = visible[i].raw?['upcomingShow'];
        return show is! MediaItem || previous is! MediaItem || show.year == null ||
            previous.year == null || show.year == previous.year;
      }).firstOrNull;
      if (index != null) {
        final first = visible[index];
        if (first.raw?['upcomingShowKey'] == key) continue;
        final aliases = {
          ...?first.raw?['upcomingIdentityKeys'] as List<String>?,
          ...?item.raw?['upcomingIdentityKeys'] as List<String>?,
          key,
        };
        visible[index] = first.copyWith(raw: {...?first.raw, 'upcomingIdentityKeys': aliases.toList()});
        continue;
      }
      if (selected.length >= 32 && !selected.contains(key)) continue;
      selected.add(key);
      matches.add(visible.length);
      visible.add(item);
    }
    return visible;
  }
  final List<MdblistShelf> mdblistShelves;

  HomeLayout copyWith({
    Iterable<String>? order,
    Iterable<String>? hidden,
    Iterable<String>? shown,
    Iterable<MediaItem>? pins,
    bool? splitContinueWatching,
    TvLibraryLayout? tvLibraryLayout,
    HomeSpotlightSource? spotlightSource,
    bool? upcomingEpisodesEnabled,
    bool? tonightEnabled,
    UpcomingEpisodesSource? upcomingEpisodesSource,
    Iterable<String>? studioOrder,
    Iterable<String>? hiddenStudios,
    Iterable<String>? hiddenProgress,
    Map<String, String>? hiddenUpcoming,
    Map<String, List<String>>? hiddenUpcomingAliases,
    Iterable<MdblistShelf>? mdblistShelves,
  }) => HomeLayout(
    order: order ?? this.order,
    hidden: hidden ?? this.hidden,
    shown: shown ?? this.shown,
    pins: pins ?? this.pins,
    splitContinueWatching: splitContinueWatching ?? this.splitContinueWatching,
    tvLibraryLayout: tvLibraryLayout ?? this.tvLibraryLayout,
    spotlightSource: spotlightSource ?? this.spotlightSource,
    upcomingEpisodesEnabled: upcomingEpisodesEnabled ?? this.upcomingEpisodesEnabled,
    tonightEnabled: tonightEnabled ?? this.tonightEnabled,
    upcomingEpisodesSource: upcomingEpisodesSource ?? this.upcomingEpisodesSource,
    studioOrder: studioOrder ?? this.studioOrder,
    hiddenStudios: hiddenStudios ?? this.hiddenStudios,
    hiddenProgress: hiddenProgress ?? this.hiddenProgress,
    hiddenUpcoming: hiddenUpcoming ?? this.hiddenUpcoming,
    hiddenUpcomingAliases: hiddenUpcomingAliases ?? this.hiddenUpcomingAliases,
    mdblistShelves: mdblistShelves ?? this.mdblistShelves,
  );

  bool isHidden(MediaHub hub) =>
      hidden.contains(homeRowKey(hub)) ||
      ((hub.id.startsWith('home.catalog:') || (!hub.id.startsWith('home.mdblist:') && isSeasonalHomeRow(hub))) &&
          !shown.contains(homeRowKey(hub)));

  bool isProgressHidden(MediaItem item) => hiddenProgress.contains(item.globalKey) ||
      (item.seriesGlobalKey != null && hiddenProgress.contains(item.seriesGlobalKey));

  List<T> arrangeStudios<T>(Iterable<T> studios, String Function(T) keyOf) {
    final positions = {for (final (index, key) in studioOrder.indexed) key: index};
    final indexed = studios.indexed.where((entry) => !hiddenStudios.contains(keyOf(entry.$2))).toList();
    indexed.sort((a, b) {
      final comparison = (positions[keyOf(a.$2)] ?? studioOrder.length).compareTo(
        positions[keyOf(b.$2)] ?? studioOrder.length,
      );
      return comparison == 0 ? a.$1.compareTo(b.$1) : comparison;
    });
    return [for (final entry in indexed) entry.$2];
  }

  List<MediaHub> arrange(List<MediaHub> rows, {bool includeHidden = false}) {
    final positions = {for (final (index, key) in order.indexed) key: index};
    final indexed = rows.indexed.where((entry) => includeHidden || !isHidden(entry.$2)).toList();
    indexed.sort((a, b) {
      final comparison = (positions[homeRowKey(a.$2)] ?? order.length).compareTo(
        positions[homeRowKey(b.$2)] ?? order.length,
      );
      return comparison == 0 ? a.$1.compareTo(b.$1) : comparison;
    });
    return List.unmodifiable(indexed.map((entry) => entry.$2));
  }

  Map<String, dynamic> toJson() => {
    'version': 2,
    'order': order,
    'hidden': hidden.toList(),
    'shown': shown.toList(),
    'splitContinueWatching': splitContinueWatching,
    'spotlightSource': spotlightSource.name,
    'upcomingEpisodesEnabled': upcomingEpisodesEnabled,
    if (!tonightEnabled) 'tonightEnabled': false,
    'upcomingEpisodesSource': upcomingEpisodesSource.name,
    'studioOrder': studioOrder,
    'hiddenStudios': hiddenStudios.toList(),
    'hiddenProgress': hiddenProgress.toList(),
    if (tvLibraryLayout != TvLibraryLayout.quickMenu) 'tvLibraryLayout': tvLibraryLayout.name,
    if (hiddenUpcoming.isNotEmpty) 'hiddenUpcoming': hiddenUpcoming,
    if (hiddenUpcomingAliases.isNotEmpty) 'hiddenUpcomingAliases': hiddenUpcomingAliases,
    if (mdblistShelves.isNotEmpty) 'mdblistShelves': [for (final shelf in mdblistShelves) shelf.toJson()],
    // Only display/navigation metadata; never retain raw server responses.
    'pins': [for (final pin in pins) _pinSnapshot(pin).toJson()],
  };

  factory HomeLayout.fromJson(Map<String, dynamic> json) {
    Iterable<String> strings(Object? value) =>
        value is List ? value.whereType<String>().where((s) => s.isNotEmpty) : [];
    final pins = <MediaItem>[];
    final seen = <String>{};
    final shelves = <String, MdblistShelf>{};
    if (json['mdblistShelves'] case final List entries) {
      for (final entry in entries) {
        if (MdblistShelf.fromJson(entry) case final shelf?) shelves[shelf.id] = shelf;
      }
    }
    if (json['pins'] case final List entries) {
      for (final entry in entries) {
        if (entry is! Map<String, dynamic>) continue;
        try {
          final item = MediaItem.fromJson(entry);
          if (item.kind == MediaKind.collection &&
              item.id.isNotEmpty &&
              item.serverId?.isNotEmpty == true &&
              seen.add(item.globalKey)) {
            pins.add(_pinSnapshot(item));
          }
        } catch (_) {
          // A malformed pin must not discard other valid preferences.
        }
      }
    }
    return HomeLayout(
      order: strings(json['order']),
      hidden: strings(json['hidden']),
      shown: strings(json['shown']),
      pins: pins,
      splitContinueWatching: json['splitContinueWatching'] == true,
      tvLibraryLayout: TvLibraryLayout.values.asNameMap()[json['tvLibraryLayout']] ?? TvLibraryLayout.quickMenu,
      spotlightSource:
          HomeSpotlightSource.values.where((value) => value.name == json['spotlightSource']).firstOrNull ??
          HomeSpotlightSource.trending,
      upcomingEpisodesEnabled: json['upcomingEpisodesEnabled'] == true,
      tonightEnabled: json['tonightEnabled'] != false,
      // Retire the old unbounded-looking choice without disabling the row for
      // people who already selected it.
      upcomingEpisodesSource: json['upcomingEpisodesSource'] == 'allShows' ? UpcomingEpisodesSource.both : UpcomingEpisodesSource.values
              .where((value) => value.name == json['upcomingEpisodesSource']).firstOrNull ??
          UpcomingEpisodesSource.favorites,
      studioOrder: strings(json['studioOrder']),
      hiddenStudios: strings(json['hiddenStudios']),
      hiddenProgress: strings(json['hiddenProgress']),
      hiddenUpcoming: {
        if (json['hiddenUpcoming'] case final Map entries)
          for (final entry in entries.entries)
            if (entry.key is String && entry.value is String) entry.key as String: entry.value as String,
      },
      hiddenUpcomingAliases: {
        if (json['hiddenUpcomingAliases'] case final Map entries)
          for (final entry in entries.entries)
            if (entry.key is String) entry.key as String: strings(entry.value).toList(),
      },
      mdblistShelves: shelves.values,
    );
  }

  static MediaItem _pinSnapshot(MediaItem item) => MediaItem(
    id: item.id,
    backend: item.backend,
    kind: MediaKind.collection,
    title: item.title,
    thumbPath: item.thumbPath,
    artPath: item.artPath,
    libraryId: item.libraryId,
    libraryTitle: item.libraryTitle,
    serverId: item.serverId,
    serverName: item.serverName,
  );
}
