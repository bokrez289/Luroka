import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/media/home_layout.dart';
import 'package:luroka/media/home_progress.dart';
import 'package:luroka/media/ids.dart';
import 'package:luroka/utils/watch_state_notifier.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/media_hub.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/mdblist_shelf.dart';
import 'package:luroka/providers/home_layout_provider.dart';
import 'package:luroka/services/storage_service.dart';

import '../test_helpers/prefs.dart';

MediaHub row(String id, {String server = 'server', String? library}) => MediaHub(
  id: id,
  identifier: 'recent.$id',
  serverId: server,
  libraryId: library,
  title: id,
  type: 'movie',
  items: const [],
);

MediaItem collection(String server, {String id = 'collection'}) => MediaItem(
  id: id,
  backend: MediaBackend.jellyfin,
  kind: MediaKind.collection,
  title: 'Cinema',
  serverId: server,
  libraryId: 'movies',
  raw: const {'privateToken': 'must-not-persist'},
);

void main() {
  test('studio preferences hide and order brands while preserving newly added brands', () {
    final layout = HomeLayout(studioOrder: ['bbc', 'netflix'], hiddenStudios: ['netflix']);
    expect(layout.arrangeStudios(['netflix', 'itv', 'bbc'], (key) => key), ['bbc', 'itv']);
    final restored = HomeLayout.fromJson(layout.toJson());
    expect(restored.hiddenStudios, {'netflix'});
    expect(restored.studioOrder, ['bbc', 'netflix']);
  });
  setUp(resetSharedPreferencesForTest);

  test('MDBList shelves keep independent destinations and stay in the owning profile', () async {
    final storage = await StorageService.getInstance();
    final first = HomeLayoutProvider(storage: storage, profileId: 'lists-a');
    final second = HomeLayoutProvider(storage: storage, profileId: 'lists-b');
    addTearDown(first.dispose);
    addTearDown(second.dispose);
    const shelf = MdblistShelf('external:12', 'Christmas movies', home: true, discover: true);
    await first.setMdblistShelf(shelf);
    expect(second.layout.mdblistShelves, isEmpty);
    final restored = storage.getHomeLayout('lists-a').mdblistShelves.single;
    expect(restored.toJson(), shelf.toJson());
    final hub = MediaHub(id: shelf.homeRowId, title: shelf.name, type: 'mixed', items: []);
    expect(first.layout.isHidden(hub), isFalse);
    await first.setHidden(homeRowKey(hub), true);
    await first.setMdblistShelf(const MdblistShelf('external:12', 'Christmas movies', home: true));
    expect(first.layout.isHidden(hub), isTrue);
    expect(first.layout.mdblistShelves.single.discover, isFalse);
    await first.setMdblistShelf(const MdblistShelf('external:12', 'Christmas movies'));
    expect(storage.getHomeLayout('lists-a').mdblistShelves, isEmpty);
  });

  test('Tonight defaults on for existing profiles and can be disabled per profile', () async {
    final storage = await StorageService.getInstance();
    final first = HomeLayoutProvider(storage: storage, profileId: 'tonight-a');
    final second = HomeLayoutProvider(storage: storage, profileId: 'tonight-b');
    addTearDown(first.dispose);
    addTearDown(second.dispose);
    expect(HomeLayout.fromJson({'version': 2}).tonightEnabled, isTrue);
    expect(first.layout.tonightEnabled, isTrue);
    await first.setTonightEnabled(false);
    expect(storage.getHomeLayout('tonight-a').tonightEnabled, isFalse);
    expect(second.layout.tonightEnabled, isTrue);
  });

  test('hidden progress is profile scoped, survives reload and returns after playback', () async {
    final storage = await StorageService.getInstance();
    final first = HomeLayoutProvider(storage: storage, profileId: 'hide-a');
    final second = HomeLayoutProvider(storage: storage, profileId: 'hide-b');
    addTearDown(first.dispose);
    addTearDown(second.dispose);
    final episode = withHomeProgressRole(MediaItem.jellyfin(id: 'ep',
      kind: MediaKind.episode, serverId: 'server', grandparentId: 'show'), HomeProgressRole.nextUp);
    await first.hideProgressItem(episode);
    expect(storage.getHomeLayout('hide-a').isProgressHidden(episode), isTrue);
    expect(second.layout.isProgressHidden(episode), isFalse);
    WatchStateNotifier().notify(WatchStateEvent(itemId: 'ep', serverId: ServerId('server'),
      changeType: WatchStateChangeType.progressUpdate, parentChain: ['show'], viewOffset: 1000));
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(first.layout.isProgressHidden(episode), isFalse);
  });

  test('TV library layout defaults to Quick Menu and remains scoped to the profile', () async {
    final storage = await StorageService.getInstance();
    final first = HomeLayoutProvider(storage: storage, profileId: 'tv-layout-a');
    final second = HomeLayoutProvider(storage: storage, profileId: 'tv-layout-b');
    addTearDown(first.dispose);
    addTearDown(second.dispose);
    expect(first.layout.tvLibraryLayout, TvLibraryLayout.quickMenu);
    await first.setGuideChoices(tvLibraryLayout: TvLibraryLayout.cinemaShelf);
    expect(storage.getHomeLayout('tv-layout-a').tvLibraryLayout, TvLibraryLayout.cinemaShelf);
    expect(second.layout.tvLibraryLayout, TvLibraryLayout.quickMenu);
    await first.setTvLibraryLayout(TvLibraryLayout.quickMenu);
    expect(storage.getHomeLayout('tv-layout-a').tvLibraryLayout, TvLibraryLayout.quickMenu);
    expect(HomeLayout.fromJson({'tvLibraryLayout': 'legacy'}).tvLibraryLayout, TvLibraryLayout.quickMenu);
  });

  test('upcoming preferences default off and remain scoped to the profile', () async {
    final storage = await StorageService.getInstance();
    final first = HomeLayoutProvider(storage: storage, profileId: 'upcoming-a');
    final second = HomeLayoutProvider(storage: storage, profileId: 'upcoming-b');
    addTearDown(first.dispose);
    addTearDown(second.dispose);
    expect(first.layout.upcomingEpisodesEnabled, isFalse);
    expect(first.layout.upcomingEpisodesSource, UpcomingEpisodesSource.favorites);
    await first.setUpcomingEpisodes(enabled: true, source: UpcomingEpisodesSource.previouslyWatched);
    expect(storage.getHomeLayout('upcoming-a').upcomingEpisodesEnabled, isTrue);
    expect(storage.getHomeLayout('upcoming-a').upcomingEpisodesSource, UpcomingEpisodesSource.previouslyWatched);
    expect(second.layout.upcomingEpisodesEnabled, isFalse);
    await first.setUpcomingHidden('imdb:tt123', title: 'Fire Country', identityKeys: ['item:fire-country', 'tmdb:123']);
    expect(storage.getHomeLayout('upcoming-a').hiddenUpcoming, {'imdb:tt123': 'Fire Country'});
    expect(storage.getHomeLayout('upcoming-a').hiddenUpcomingKeys, {'imdb:tt123', 'item:fire-country', 'tmdb:123'});
    expect(storage.getHomeLayout('upcoming-b').hiddenUpcoming, isEmpty);
    await first.setUpcomingHidden('imdb:tt123');
    expect(storage.getHomeLayout('upcoming-a').hiddenUpcoming, isEmpty);
    expect(storage.getHomeLayout('upcoming-a').hiddenUpcomingKeys, isEmpty);
    expect(HomeLayout.fromJson({'hiddenUpcoming': {'tmdb:123': 'Fire Country'}}).hiddenUpcomingKeys, {'tmdb:123'});
    expect(HomeLayout.fromJson({'upcomingEpisodesSource': 'unknown'}).upcomingEpisodesSource,
        UpcomingEpisodesSource.favorites);
    expect(HomeLayout.fromJson({'upcomingEpisodesSource': 'allShows'}).upcomingEpisodesSource,
        UpcomingEpisodesSource.both);
    await first.setUpcomingEpisodes(source: UpcomingEpisodesSource.watchedFavorites);
    expect(storage.getHomeLayout('upcoming-a').upcomingEpisodesSource, UpcomingEpisodesSource.watchedFavorites);
    expect(storage.getHomeLayout('upcoming-b').upcomingEpisodesSource, UpcomingEpisodesSource.favorites);
    for (final source in UpcomingEpisodesSource.values) {
      expect(HomeLayout.fromJson(HomeLayout(upcomingEpisodesSource: source).toJson()).upcomingEpisodesSource, source);
    }
  });

  test('default order is stable; custom order hides exact server/library rows and appends new ones', () {
    final a = row('latest', library: 'a');
    final b = row('latest', library: 'b');
    final c = row('latest', server: 'another', library: 'a');
    final newRow = row('new');
    expect(HomeLayout().arrange([a, b, c]), [a, b, c]);
    final layout = HomeLayout(order: [homeRowKey(c), homeRowKey(b)], hidden: [homeRowKey(a)]);
    expect(layout.arrange([a, b, c, newRow]), [c, b, newRow]);
    expect(layout.arrange([a, b, c], includeHidden: true), [c, b, a]);
  });

  test('splitting inserts Next Up once and keeps its later customized position', () async {
    final storage = await StorageService.getInstance();
    final provider = HomeLayoutProvider(storage: storage, profileId: 'split-order');
    addTearDown(provider.dispose);
    final other = row('other');
    final rows = buildHomeRows(hubs: [other], onDeck: [], pins: [], continueWatchingTitle: 'Continue',
      pinnedTitle: 'Pins', splitContinueWatching: true, includeEmpty: true);
    await provider.moveRow(rows.where((row) => row.id != homeNextUpId).toList(), homeContinueWatchingKey, 1);
    await provider.setSplitContinueWatching(true);
    expect(provider.layout.order.indexOf(homeNextUpKey), provider.layout.order.indexOf(homeContinueWatchingKey) + 1);
    await provider.moveRow(rows, homeNextUpKey, -1);
    final customized = provider.layout.order;
    await provider.setSplitContinueWatching(false);
    await provider.setGuideChoices(splitProgress: true);
    expect(provider.layout.order, customized);
    expect(storage.getHomeLayout('split-order').order, customized);
    expect(storage.getHomeLayout('other-profile').order, isEmpty);
  });

  test('holiday shelves default hidden and can be enabled and persisted', () async {
    final storage = await StorageService.getInstance();
    final provider = HomeLayoutProvider(storage: storage, profileId: 'p');
    addTearDown(provider.dispose);
    final holiday = row('Christmas movies');
    final regular = row('Recently added');
    expect(provider.layout.arrange([holiday, regular]), [regular]);
    await provider.setHidden(homeRowKey(holiday), false);
    expect(storage.getHomeLayout('p').arrange([holiday, regular]), [holiday, regular]);
    await provider.resetRows();
    expect(provider.layout.arrange([holiday, regular]), [regular]);
  });

  test('Plex seasonal horror promotion is hidden without hiding ordinary horror libraries', () {
    final layout = HomeLayout();
    expect(layout.isHidden(row('Oh, the Horror!')), isTrue);
    expect(layout.isHidden(row('Recently Added in Horror')), isFalse);
  });

  test('Santa list promotions default to hidden but respect an explicit opt-in', () {
    for (final title in ['Santa Nice List', "Santa's Nice List", 'Santa’s Naughty List']) {
      final shelf = row(title);
      expect(HomeLayout().isHidden(shelf), isTrue);
      expect(HomeLayout(shown: [homeRowKey(shelf)]).isHidden(shelf), isFalse);
    }
    expect(HomeLayout().isHidden(row('Recently Added in Santa Fe')), isFalse);
  });

  test('rapid edits serialize without dropping pins, visibility, or row order', () async {
    final storage = await StorageService.getInstance();
    final provider = HomeLayoutProvider(storage: storage, profileId: 'p1');
    addTearDown(provider.dispose);
    final a = row('a');
    final b = row('b');
    await Future.wait([
      provider.setHidden(homeRowKey(a), true),
      provider.moveRow([a, b], homeRowKey(b), -1),
      provider.setPinned(collection('server'), true),
    ]);
    final restored = HomeLayoutProvider(storage: storage, profileId: 'p1');
    addTearDown(restored.dispose);
    expect(restored.layout.hidden, {homeRowKey(a)});
    expect(restored.layout.order, [homeRowKey(b), homeRowKey(a)]);
    expect(restored.layout.pins.single.id, 'collection');
    expect(jsonEncode(storage.getHomeLayout('p1').toJson()), isNot(contains('must-not-persist')));
  });

  test('writes stay with the captured profile after an active-profile switch', () async {
    final storage = await StorageService.getInstance();
    await storage.setActiveProfileId('p1');
    final first = HomeLayoutProvider(storage: storage, profileId: 'p1');
    final second = HomeLayoutProvider(storage: storage, profileId: 'p2');
    addTearDown(first.dispose);
    addTearDown(second.dispose);
    final write = first.setHidden('a', true);
    await storage.setActiveProfileId('p2');
    await write;
    await second.setPinned(collection('server'), true);
    expect(storage.getHomeLayout('p1').hidden, {'a'});
    expect(storage.getHomeLayout('p1').pins, isEmpty);
    expect(storage.getHomeLayout('p2').hidden, isEmpty);
    expect(storage.getHomeLayout('p2').pins, hasLength(1));
  });

  test('pins with the same item id on different servers are independent; reset keeps pins', () async {
    final storage = await StorageService.getInstance();
    final provider = HomeLayoutProvider(storage: storage, profileId: 'p1');
    addTearDown(provider.dispose);
    final a = collection('a');
    final b = collection('b');
    await provider.setPinned(a, true);
    await provider.setPinned(b, true);
    await provider.setPinned(a, true);
    expect(provider.layout.pins.map((pin) => pin.globalKey).toSet(), {a.globalKey, b.globalKey});
    await provider.setHidden('row', true);
    await provider.resetRows();
    expect(provider.layout.hidden, isEmpty);
    expect(provider.layout.order, isEmpty);
    expect(provider.layout.pins, hasLength(2));
    await provider.setPinned(a, false);
    expect(provider.layout.pins.single.globalKey, b.globalKey);
  });

  test('disconnected row positions survive edits and return in the chosen order', () async {
    final storage = await StorageService.getInstance();
    final a = row('a');
    final b = row('b');
    final c = row('c');
    await storage.saveHomeLayout('p', HomeLayout(order: [homeRowKey(c), homeRowKey(a), homeRowKey(b)]));
    final provider = HomeLayoutProvider(storage: storage, profileId: 'p');
    addTearDown(provider.dispose);
    await provider.moveRow([a, b], homeRowKey(b), -1);
    expect(provider.layout.arrange([a, b, c]), [b, a, c]);
    expect(provider.layout.order, contains(homeRowKey(c)));
  });

  test('moves a late MDBList row directly to the top without dropping disconnected rows', () async {
    final storage = await StorageService.getInstance();
    final libraries = [for (var index = 0; index < 120; index++) row('library-$index')];
    const saved = MdblistShelf('external:12', 'Christmas movies', home: true);
    final shelf = MediaHub(id: saved.homeRowId, title: saved.name, type: 'mixed', items: []);
    final disconnected = homeRowKey(row('disconnected'));
    await storage.saveHomeLayout('p', HomeLayout(order: [disconnected], mdblistShelves: [saved]));
    final provider = HomeLayoutProvider(storage: storage, profileId: 'p');
    addTearDown(provider.dispose);

    await provider.moveRowToTop([...libraries, shelf], homeRowKey(shelf));
    expect(provider.layout.arrange([...libraries, shelf]), [shelf, ...libraries]);
    expect(storage.getHomeLayout('p').order.last, disconnected);
  });

  test('bad pin data is skipped while valid rows and pins survive', () {
    final pin = collection('server');
    final layout = HomeLayout.fromJson({
      'order': ['first', 7, 'first'],
      'hidden': ['hidden', null],
      'pins': [
        null,
        {'backend': 'unknown'},
        pin.toJson(),
        pin.toJson(),
      ],
    });
    expect(layout.order, ['first']);
    expect(layout.hidden, {'hidden'});
    expect(layout.pins, hasLength(1));
    expect(layout.pins.single.raw, isNull);
  });

  test('profile cleanup removes custom layout and anonymous sessions cannot write', () async {
    final storage = await StorageService.getInstance();
    final provider = HomeLayoutProvider(storage: storage, profileId: 'p');
    final anonymous = HomeLayoutProvider(storage: storage, profileId: null);
    addTearDown(provider.dispose);
    addTearDown(anonymous.dispose);
    await anonymous.setHidden('anonymous', true);
    expect(anonymous.layout.hidden, isEmpty);
    await provider.setHidden('row', true);
    await storage.clearUserScopedPreferencesForProfile('p');
    expect(storage.getHomeLayout('p').hidden, isEmpty);
  });

  test('combined is the default and split preference is persisted per profile', () async {
    final storage = await StorageService.getInstance();
    final first = HomeLayoutProvider(storage: storage, profileId: 'p1');
    final second = HomeLayoutProvider(storage: storage, profileId: 'p2');
    addTearDown(first.dispose);
    addTearDown(second.dispose);
    expect(first.layout.splitContinueWatching, isFalse);
    await first.setSplitContinueWatching(true);
    expect(storage.getHomeLayout('p1').splitContinueWatching, isTrue);
    expect(second.layout.splitContinueWatching, isFalse);
    await first.setHidden(homeNextUpKey, true);
    await first.setSplitContinueWatching(false);
    await first.setSplitContinueWatching(true);
    expect(first.layout.hidden, contains(homeNextUpKey));
  });

  test('Spotlight keeps legacy defaults and saves new choices per profile', () async {
    final storage = await StorageService.getInstance();
    final legacy = HomeLayout.fromJson({
      'version': 1,
      'hidden': ['old'],
    });
    expect(legacy.spotlightSource, HomeSpotlightSource.trending);
    expect(HomeLayout.fromJson({'spotlightSource': 'unknown'}).spotlightSource, HomeSpotlightSource.trending);
    final first = HomeLayoutProvider(storage: storage, profileId: 'old');
    addTearDown(first.dispose);
    await storage.initializeNewProfileHome('new');
    final second = HomeLayoutProvider(storage: storage, profileId: 'new');
    addTearDown(second.dispose);
    expect(first.layout.spotlightSource, HomeSpotlightSource.trending);
    expect(second.layout.spotlightSource, HomeSpotlightSource.forYou);
    await second.setSpotlightSource(HomeSpotlightSource.continueWatching);
    await storage.initializeNewProfileHome('new');
    expect(storage.getHomeLayout('new').spotlightSource, HomeSpotlightSource.continueWatching);
    expect(first.layout.spotlightSource, HomeSpotlightSource.trending);
  });

  test('failed profile setup removes only its untouched Spotlight default', () async {
    final storage = await StorageService.getInstance();
    expect(await storage.initializeNewProfileHome('failed'), isTrue);
    await storage.removeNewProfileHomeIfUnchanged('failed');
    expect(storage.getHomeLayout('failed').spotlightSource, HomeSpotlightSource.trending);
    expect(await storage.initializeNewProfileHome('edited'), isTrue);
    await storage.saveHomeLayout('edited', HomeLayout(spotlightSource: HomeSpotlightSource.continueWatching));
    await storage.removeNewProfileHomeIfUnchanged('edited');
    expect(storage.getHomeLayout('edited').spotlightSource, HomeSpotlightSource.continueWatching);
  });
}
