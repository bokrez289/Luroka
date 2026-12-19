import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/media/ids.dart';
import 'package:luroka/media/media_backend.dart';
import 'package:luroka/media/media_hub.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/home_progress.dart';
import 'package:luroka/media/media_library.dart';
import 'package:luroka/media/media_server_client.dart';
import 'package:luroka/media/server_capabilities.dart';
import 'package:luroka/media/library_change_event.dart';
import 'package:luroka/providers/discover_provider.dart';
import 'package:luroka/providers/hidden_libraries_provider.dart';
import 'package:luroka/providers/libraries_provider.dart';
import 'package:luroka/providers/multi_server_provider.dart';
import 'package:luroka/services/data_aggregation_service.dart';
import 'package:luroka/services/library_events/library_event_service.dart';
import 'package:luroka/services/multi_server_manager.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/services/kids_profile_service.dart';
import 'package:luroka/utils/deletion_notifier.dart';
import 'package:luroka/utils/watch_state_notifier.dart';
import 'package:luroka/utils/library_content_notifier.dart';

import '../test_helpers/prefs.dart';
import '../test_helpers/media_items.dart';

MediaItem _item(
  String id, {
  String? parentId,
  String? grandparentId,
  MediaKind kind = MediaKind.episode,
  String serverId = 'server_1',
}) => testMediaItem(
  id: id,
  backend: MediaBackend.plex,
  kind: kind,
  title: id,
  serverId: serverId,
  serverName: 'Server',
  parentId: parentId,
  grandparentId: grandparentId,
);

MediaHub _hub(
  String id, {
  String? identifier,
  String? libraryId,
  List<MediaItem>? items,
  String serverId = 'server_1',
}) => MediaHub(
  id: id,
  title: id,
  type: 'movie',
  identifier: identifier,
  items: items ?? [_item('$id-item', serverId: serverId)],
  size: 1,
  libraryId: libraryId,
  serverId: serverId,
);

/// Counting fake — the provider's fetch-cost policy is the contract under
/// test: a durable watch event must cost exactly one on-deck call and zero hub
/// refetches, progress zero calls, an order change zero calls, and a hidden-set
/// change one full pass.
class _FakeAggregationService extends DataAggregationService {
  _FakeAggregationService(super.serverManager);

  int onDeckCalls = 0;
  int mergeCalls = 0;

  @override
  Future<List<MediaItem>> mergeContinueWatching(
    List<MediaItem> existing,
    List<MediaItem> fresh, {
    int? limit,
    bool splitRows = false,
  }) {
    mergeCalls++;
    return super.mergeContinueWatching(existing, fresh, limit: limit, splitRows: splitRows);
  }
  int hubCalls = 0;
  int? lastOnDeckLimit;
  bool lastSplitRows = false;
  int? lastHubLimit;
  Set<String>? lastOnDeckServerIds;
  Set<String>? lastHubsServerIds;
  Set<String>? onDeckSucceededServerIds;
  Set<String>? hubSucceededServerIds;
  Set<String> onDeckCancelledServerIds = const {};
  Set<String> hubCancelledServerIds = const {};
  Set<String> onDeckFailedServerIds = const {};
  Set<String> hubFailedServerIds = const {};
  List<MediaItem> Function() onDeckResult = () => const [];
  List<MediaHub> Function() hubsResult = () => const [];
  Future<void>? onDeckGate;
  Future<void>? hubGate;
  Completer<void>? onDeckStarted;
  Completer<void>? hubStarted;
  List<MediaHub>? partialHubs;
  List<OnDeckLibraryResult> partialOnDeck = const [];
  void Function(OnDeckLibraryResult)? onDeckPartialCallback;

  @override
  Future<OnDeckAggregationResult> getOnDeckFromAllServers({
    int? limit,
    bool splitRows = false,
    bool Function(MediaItem)? includeProgress,
    Set<String>? hiddenLibraryKeys,
    Set<String>? selectedSourceLibraryKeys,
    void Function(OnDeckLibraryResult result)? onPartialLibrary,
    Set<String>? serverIds,
  }) async {
    onDeckCalls++;
    onDeckPartialCallback = onPartialLibrary;
    lastOnDeckLimit = limit;
    lastSplitRows = splitRows;
    lastOnDeckServerIds = serverIds;
    final started = onDeckStarted;
    if (started != null && !started.isCompleted) started.complete();
    for (final result in partialOnDeck) {
      onPartialLibrary?.call(result);
    }
    final gate = onDeckGate;
    if (gate != null) await gate;
    final items = onDeckResult();
    return (
      items: limitHomeProgressRows(includeProgress == null ? items : items.where(includeProgress).toList(), limit,
          split: splitRows),
      observedItems: [for (final item in items) (item: item, clientScope: null)],
      succeededServerIds: onDeckSucceededServerIds ?? serverIds ?? const {'server_1'},
      cancelledServerIds: onDeckCancelledServerIds,
      failedServerIds: onDeckFailedServerIds,
    );
  }

  @override
  Future<HubAggregationResult> getHubsFromAllServers({
    int? limit,
    Set<String>? hiddenLibraryKeys,
    bool useGlobalHubs = true,
    bool includePlaybackHubs = true,
    Set<String>? serverIds,
    void Function(List<MediaHub>)? onPartialHubs,
  }) async {
    lastHubLimit = limit;
    hubCalls++;
    lastHubsServerIds = serverIds;
    final started = hubStarted;
    if (started != null && !started.isCompleted) started.complete();
    if (partialHubs != null) onPartialHubs?.call(partialHubs!);
    final gate = hubGate;
    if (gate != null) await gate;
    final hubs = hubsResult();
    return (
      hubs: hubs,
      observedItems: [
        for (final hub in hubs)
          for (final item in hub.items) (item: item, clientScope: null),
      ],
      succeededServerIds: hubSucceededServerIds ?? serverIds ?? const {'server_1'},
      cancelledServerIds: hubCancelledServerIds,
      failedServerIds: hubFailedServerIds,
    );
  }
}

class _FakeClient implements MediaServerClient {
  final String serverIdValue;
  final String serverNameValue;
  final List<String> fetchedItemIds = [];
  MediaItem? itemResult;
  final _PushChannel channel = _PushChannel();

  @override
  final Object authenticationSessionId = Object();

  @override
  LibraryEventChannel createLibraryEventChannel() => channel;

  _FakeClient({this.serverIdValue = 'server_1', this.serverNameValue = 'Server'});

  @override
  ServerId get serverId => ServerId(serverIdValue);

  @override
  String? get serverName => serverNameValue;

  @override
  MediaBackend get backend => MediaBackend.plex;

  @override
  ServerCapabilities get capabilities => ServerCapabilities.plex;

  @override
  Future<MediaItem?> fetchItem(String id, {bool useCache = true}) async {
    fetchedItemIds.add(id);
    return itemResult;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _PushChannel implements LibraryEventChannel {
  final _events = StreamController<LibraryChangeEvent>.broadcast();

  @override
  Stream<LibraryChangeEvent> get events => _events.stream;

  void emit(LibraryChangeEvent event) => _events.add(event);

  @override
  void start() {}

  @override
  void stop() {}

  @override
  void dispose() => unawaited(_events.close());
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeClient client;
  late MultiServerManager manager;
  late _FakeAggregationService aggregation;
  late MultiServerProvider multiServer;
  late HiddenLibrariesProvider hiddenLibraries;
  late LibrariesProvider libraries;
  late DiscoverProvider provider;
  late List<(String, List<MediaItem>)> shelfSyncs;
  bool isBinding = false;
  bool playbackActive = false;
  late DateTime currentTime;

  Future<void> initializeFixture() async {
    resetSharedPreferencesForTest();
    SettingsService.resetForTesting();
    await SettingsService.getInstance();
    isBinding = false;
    playbackActive = false;
    currentTime = DateTime(2026, 1, 1, 12);
    shelfSyncs = [];

    client = _FakeClient();
    manager = MultiServerManager()..debugRegisterClientForTesting(client);
    aggregation = _FakeAggregationService(manager);
    multiServer = MultiServerProvider(manager, aggregation);
    hiddenLibraries = HiddenLibrariesProvider();
    await hiddenLibraries.ensureInitialized();
    libraries = LibrariesProvider();
    provider = DiscoverProvider(
      multiServer,
      hiddenLibraries,
      libraries,
      profileId: 'profile-a',
      isProfileBinding: () => isBinding,
      isRefreshBlocked: () => playbackActive,
      now: () => currentTime,
      syncSystemShelf: (owner, items) async => shelfSyncs.add((owner, List<MediaItem>.of(items))),
    );
  }

  void disposeFixture() {
    provider.dispose();
    libraries.dispose();
    hiddenLibraries.dispose();
    multiServer.dispose();
  }

  setUp(initializeFixture);
  tearDown(disposeFixture);

  test('Home and Continue Watching publish only selected sources with stable row identities', () async {
    final a = _item('selected', serverId: 'server_1').copyWith(libraryId: 'movies');
    final b = _item('other', serverId: 'server_2').copyWith(libraryId: 'movies');
    aggregation.onDeckResult = () => [a, b];
    aggregation.hubsResult = () => [
      _hub('mixed', items: [a, b]),
    ];
    await hiddenLibraries.setSelectedSourceLibraries({'server_1:movies'});
    await provider.load();
    expect(provider.onDeck.map((item) => item.id), ['selected']);
    expect(provider.hubs.single.items.map((item) => item.id), ['selected']);
    final rows = provider.hubs;
    expect(identical(provider.hubs, rows), isTrue, reason: 'source filtering must not rebuild TV rails on every read');
    await hiddenLibraries.setSelectedSourceLibraries({'server_2:movies'});
    expect(provider.onDeck.map((item) => item.id), ['other']);
    expect(provider.hubs.single.items.map((item) => item.id), ['other']);
  });

  test('switching to split rows refreshes only playback data and keeps an independent preview for each row', () async {
    aggregation.onDeckResult = () => [
      for (var i = 0; i < 20; i++) withHomeProgressRole(_item('resume-$i'), HomeProgressRole.resume),
      for (var i = 0; i < 20; i++) withHomeProgressRole(_item('next-$i'), HomeProgressRole.nextUp),
    ];
    await provider.load();
    expect(provider.onDeck, hasLength(32));
    expect(provider.onDeck.where(isHomeNextUp), hasLength(16));
    expect(aggregation.lastSplitRows, isTrue);
    final hubCalls = aggregation.hubCalls;
    provider.setSplitHomeProgress(true);
    await provider.refreshContinueWatching(coalesce: true);
    expect(aggregation.lastSplitRows, isTrue);
    expect(aggregation.hubCalls, hubCalls);
    expect(provider.onDeck.where(isHomeNextUp), hasLength(16));
    expect(provider.onDeck.where((item) => !isHomeNextUp(item)), hasLength(16));
    expect(provider.hasMoreContinueWatching, isTrue);
    expect(provider.hasMoreNextUp, isTrue);
  });

  test('explicitly selecting all sources reloads unstamped rows even when hidden libraries did not change', () async {
    aggregation.onDeckResult = () => [_item('native')];
    await provider.load();
    expect(provider.onDeck.single.id, 'native');
    final calls = aggregation.onDeckCalls;
    aggregation.onDeckResult = () => [_item('scoped').copyWith(libraryId: 'tv')];
    await hiddenLibraries.setSelectedSourceLibraries({'server_1:tv'});
    await provider.activeLoad;
    expect(aggregation.onDeckCalls, calls + 1);
    expect(provider.onDeck.single.id, 'scoped');
  });

  test('changing hidden progress refills the preview before applying its limit', () async {
    final rows = [for (var i = 0; i <= 16; i++) _item('episode-$i')];
    aggregation.onDeckResult = () => rows;
    await provider.load();
    provider.setHiddenHomeProgress(rows.take(16).map((item) => item.globalKey).toSet());
    await provider.refreshContinueWatching(coalesce: true);
    expect(provider.onDeck.map((item) => item.id), ['episode-16']);
    expect(provider.hasMoreContinueWatching, isFalse);
  });

  test('single-item refresh retains Next Up provenance and starting playback moves it to resume', () async {
    final next = withHomeProgressRole(_item('next'), HomeProgressRole.nextUp);
    aggregation.onDeckResult = () => [next];
    await provider.load();
    client.itemResult = _item('next');
    await provider.updateItem(next);
    expect(isHomeNextUp(provider.onDeck.single), isTrue);
    client.itemResult = _item('next').copyWith(viewOffsetMs: 5000);
    await provider.updateItem(next);
    expect(homeProgressRole(provider.onDeck.single), HomeProgressRole.nextUp);
    client.itemResult = _item('next').copyWith(viewOffsetMs: 30000);
    await provider.updateItem(next);
    expect(homeProgressRole(provider.onDeck.single), HomeProgressRole.resume);
  });

  test('favoriting a recently added item keeps its selected library and shelf position', () async {
    final first = _item('first').copyWith(libraryId: 'movies', libraryTitle: 'Movies', addedAt: 100);
    final second = _item('second').copyWith(libraryId: 'movies');
    aggregation.hubsResult = () => [
      _hub('recentlyAdded', items: [first, second]),
    ];
    await hiddenLibraries.setSelectedSourceLibraries({'server_1:movies'});
    await provider.load();
    // The single-item endpoint returns the new favorite state but no Home
    // library attribution, as can happen with Emby.
    client.itemResult = _item('first').copyWith(isFavorite: true);
    await provider.updateItem(first);
    final items = provider.hubs.single.items;
    expect(items.map((item) => item.id), ['first', 'second']);
    expect(items.first.isFavorite, isTrue);
    expect(items.first.libraryId, 'movies');
    expect(items.first.libraryTitle, 'Movies');
    expect(items.first.addedAt, 100);
  });

  test('changing split mode during Home loading schedules the correct follow-up', () async {
    final gate = Completer<void>();
    final started = Completer<void>();
    aggregation.onDeckGate = gate.future;
    aggregation.onDeckStarted = started;
    aggregation.onDeckResult = () => [
      for (var i = 0; i < 20; i++) withHomeProgressRole(_item('resume-$i'), HomeProgressRole.resume),
      withHomeProgressRole(_item('next'), HomeProgressRole.nextUp),
    ];
    final initial = provider.load();
    await started.future;
    provider.setSplitHomeProgress(true);
    gate.complete();
    await initial;
    await provider.refreshContinueWatching(coalesce: true);
    expect(aggregation.lastSplitRows, isTrue);
    expect(provider.onDeck.where(isHomeNextUp).map((item) => item.id), ['next']);
  });

  test('kids Home receives the first safe library row while another request is still pending', () async {
    final kids = KidsProfileService.instance;
    kids.resetForTesting();
    await kids.initialize();
    await kids.setParentPin('1234');
    await kids.setChild('child', parentId: 'adult', maxAge: 7);
    kids.selectProfile('child');
    addTearDown(kids.resetForTesting);
    final gate = Completer<void>();
    aggregation.onDeckGate = gate.future;
    aggregation.hubGate = gate.future;
    final movie = _item('child-movie', kind: MediaKind.movie).copyWith(contentRating: 'G');
    aggregation.partialHubs = [
      _hub('recent', items: [movie]),
    ];
    aggregation.hubsResult = () => aggregation.partialHubs!;
    final load = provider.load();
    for (var i = 0; i < 20 && provider.hubs.isEmpty; i++) {
      await Future<void>.delayed(Duration.zero);
    }
    expect(provider.hubs.single.items.single.id, 'child-movie');
    expect(provider.areHubsLoading, isTrue);
    gate.complete();
    await load;
    expect(provider.hubs.single.items.single.id, 'child-movie');
  });

  test('regular Home publishes available library rows before the full pass completes', () async {
    final gate = Completer<void>();
    aggregation.onDeckGate = gate.future;
    aggregation.hubGate = gate.future;
    aggregation.partialHubs = [
      _hub('recent', items: [_item('early', kind: MediaKind.movie)]),
    ];
    aggregation.hubsResult = () => aggregation.partialHubs!;
    final load = provider.load();
    for (var i = 0; i < 20 && provider.hubs.isEmpty; i++) {
      await Future<void>.delayed(Duration.zero);
    }
    expect(provider.hubs.single.items.single.id, 'early');
    expect(provider.areHubsLoading, isTrue);
    gate.complete();
    await load;
    expect(provider.hubs.single.items.single.id, 'early');
    expect(provider.areHubsLoading, isFalse);
  });

  test('completed Home library rows do not wait for a stalled Continue Watching request', () async {
    final gate = Completer<void>();
    aggregation.onDeckGate = gate.future;
    aggregation.hubsResult = () => [
      _hub('recent-shows', items: [_item('show', kind: MediaKind.show)]),
    ];
    final load = provider.load();
    for (var i = 0; i < 30 && provider.areHubsLoading; i++) {
      await Future<void>.delayed(Duration.zero);
    }
    expect(provider.hubs.single.items.single.id, 'show');
    expect(provider.areHubsLoading, isFalse);
    expect(provider.isLoading, isTrue);
    gate.complete();
    await load;
    expect(provider.hubs.single.id, 'recent-shows');
  });

  test('a failed library row does not erase the prior show row during a partial refresh', () async {
    aggregation.hubsResult = () => [_hub('movies'), _hub('recent-shows')];
    await provider.load();
    aggregation.hubsResult = () => [_hub('movies')];
    aggregation.hubFailedServerIds = {'server_1'};
    await provider.load();
    expect(provider.hubs.map((hub) => hub.id), containsAll(['movies', 'recent-shows']));
  });

  test('partial Continue Watching failure does not re-merge when no old rows need retaining', () async {
    final fresh = _item('fresh').copyWith(libraryId: 'fast');
    aggregation.onDeckFailedServerIds = {'server_1'};
    aggregation.partialOnDeck = [
      (serverId: 'server_1', libraryId: 'fast', items: [fresh], complete: false),
    ];
    aggregation.onDeckResult = () => [fresh];
    await provider.load();
    expect(provider.onDeck.map((item) => item.id), ['fresh']);
    expect(aggregation.mergeCalls, 0);
  });

  test('warm Continue Watching commits once and retains failed libraries until recovery', () async {
    final oldFast = _item('old-fast').copyWith(libraryId: 'fast');
    final oldSlow = _item('old-slow').copyWith(libraryId: 'slow');
    final newFast = _item('new-fast').copyWith(libraryId: 'fast');
    final recovered = _item('recovered').copyWith(libraryId: 'slow');
    aggregation.onDeckResult = () => [oldFast, oldSlow];
    await provider.load();

    final gate = Completer<void>();
    aggregation.onDeckGate = gate.future;
    aggregation.onDeckStarted = Completer<void>();
    aggregation.partialOnDeck = [
      (serverId: 'server_1', libraryId: 'fast', items: [newFast], complete: true),
    ];
    aggregation.onDeckFailedServerIds = {'server_1'};
    aggregation.onDeckResult = () => [newFast];
    final refresh = provider.refreshContinueWatching();
    await aggregation.onDeckStarted!.future;
    expect(provider.onDeck.map((item) => item.id), ['old-fast', 'old-slow']);
    gate.complete();
    await refresh;
    expect(provider.onDeck.map((item) => item.id), containsAll(['new-fast', 'old-slow']));

    aggregation.onDeckGate = null;
    aggregation.onDeckFailedServerIds = {};
    aggregation.partialOnDeck = [
      (serverId: 'server_1', libraryId: 'fast', items: <MediaItem>[], complete: true),
      (serverId: 'server_1', libraryId: 'slow', items: [recovered], complete: true),
    ];
    aggregation.onDeckResult = () => [recovered];
    await provider.refreshContinueWatching();
    expect(provider.onDeck.map((item) => item.id), ['recovered']);
  });

  test('failed library survives temporary eviction by an incomplete preview', () async {
    final old = _item('keep-slow').copyWith(libraryId: 'slow', lastViewedAt: 1);
    aggregation.onDeckResult = () => [old];
    await provider.load();
    final gate = Completer<void>();
    aggregation.onDeckGate = gate.future;
    aggregation.onDeckStarted = Completer<void>();
    aggregation.partialOnDeck = [
      (
        serverId: 'server_1',
        libraryId: 'fast',
        items: [for (var i = 0; i < 30; i++) _item('partial-$i').copyWith(libraryId: 'fast', lastViewedAt: 100 + i)],
        complete: false,
      ),
      (serverId: 'server_1', libraryId: 'fast', items: <MediaItem>[], complete: true),
    ];
    aggregation.onDeckFailedServerIds = {'server_1'};
    aggregation.onDeckResult = () => [];
    final refresh = provider.refreshContinueWatching();
    await aggregation.onDeckStarted!.future;
    gate.complete();
    await refresh;
    expect(provider.onDeck.map((item) => item.id), contains('keep-slow'));
  });

  test('late Continue Watching callbacks respect current source selection and binding', () async {
    final gate = Completer<void>();
    aggregation.onDeckGate = gate.future;
    aggregation.onDeckStarted = Completer<void>();
    final load = provider.load();
    await aggregation.onDeckStarted!.future;
    final callback = aggregation.onDeckPartialCallback!;
    await hiddenLibraries.setSelectedSourceLibraries({'server_1:allowed'});
    callback((
      serverId: 'server_1',
      libraryId: 'hidden',
      items: [_item('private').copyWith(libraryId: 'hidden')],
      complete: true,
    ));
    expect(provider.onDeck, isEmpty);
    isBinding = true;
    callback((
      serverId: 'server_1',
      libraryId: 'allowed',
      items: [_item('previous-profile').copyWith(libraryId: 'allowed')],
      complete: true,
    ));
    expect(provider.onDeck, isEmpty);
    gate.complete();
    await load;
  });

  test('shelf size defaults to 16 and refetches 32/48 with a Continue Watching probe', () async {
    aggregation.onDeckResult = () => List.generate(80, (i) => _item('episode-$i'));
    aggregation.hubsResult = () => [_hub('recent')];
    for (final count in [16, 32, 48]) {
      if (count != 16) await SettingsService.instance.write(SettingsService.homeShelfItemCount, count);
      await provider.load();
      expect(aggregation.lastOnDeckLimit, count + 1);
      expect(aggregation.lastHubLimit, count);
      expect(provider.onDeck, hasLength(count));
      expect(provider.hasMoreContinueWatching, isTrue);
    }
  });

  test('load publishes on-deck and hubs; concurrent calls coalesce', () async {
    aggregation.onDeckResult = () => [_item('a')];
    aggregation.hubsResult = () => [_hub('hub-1')];

    // Three synchronous calls: one in-flight pass plus at most one trailing
    // pass (a request arriving mid-load must observe its own fresh fetch).
    await Future.wait([provider.load(), provider.load(), provider.load()]);

    expect(provider.onDeck.map((i) => i.id), ['a']);
    expect(provider.hubs.map((h) => h.id), ['hub-1']);
    expect(provider.isLoading, isFalse);
    expect(provider.areHubsLoading, isFalse);
    expect(provider.errorMessage, isNull);
    expect(aggregation.onDeckCalls, 2);
    expect(aggregation.hubCalls, 2);
  });

  test('a failed in-flight pass still runs one coalesced trailing pass', () async {
    final gate = Completer<void>();
    aggregation.onDeckGate = gate.future;
    aggregation.onDeckStarted = Completer<void>();
    aggregation.onDeckResult = () {
      if (aggregation.onDeckCalls == 1) throw Exception('first pass failed');
      return [_item('recovered')];
    };
    aggregation.hubsResult = () => [_hub('hub-1')];

    final first = provider.load();
    await aggregation.onDeckStarted!.future;
    final coalesced = provider.load();
    gate.complete();
    await Future.wait([first, coalesced]);

    expect(aggregation.onDeckCalls, 2);
    expect(aggregation.hubCalls, 2);
    expect(provider.onDeck.map((item) => item.id), ['recovered']);
    expect(provider.errorMessage, isNull);
  });

  test('dispose during an in-flight coalesced load prevents trailing work and commits', () async {
    final scoped = DiscoverProvider(
      multiServer,
      hiddenLibraries,
      libraries,
      profileId: 'profile-a',
      isProfileBinding: () => isBinding,
    );
    final gate = Completer<void>();
    aggregation.onDeckGate = gate.future;
    aggregation.hubGate = gate.future;
    aggregation.onDeckStarted = Completer<void>();
    aggregation.hubStarted = Completer<void>();
    aggregation.onDeckResult = () => [_item('late')];
    aggregation.hubsResult = () => [_hub('late-hub')];

    final first = scoped.load();
    await Future.wait([aggregation.onDeckStarted!.future, aggregation.hubStarted!.future]);
    final coalesced = scoped.load();
    scoped.dispose();
    gate.complete();
    await Future.wait([first, coalesced]);

    expect(aggregation.onDeckCalls, 1);
    expect(aggregation.hubCalls, 1);
    expect(scoped.onDeck, isEmpty);
    expect(scoped.hubs, isEmpty);
    expect(scoped.loadGeneration, 0);

    await scoped.load();
    await scoped.syncToOnlineServers({'server_1'});
    expect(aggregation.onDeckCalls, 1);
    expect(aggregation.hubCalls, 1);
  });

  test('limits the preview row and probes for more', () async {
    aggregation.onDeckResult = () => [for (var i = 0; i < 30; i++) _item('item-$i')];

    await provider.load();

    expect(provider.onDeck, hasLength(DiscoverProvider.continueWatchingPreviewLimit));
    expect(provider.hasMoreContinueWatching, isTrue);
  });

  test('filters playback-progress hubs that duplicate the continue watching row', () async {
    aggregation.hubsResult = () => [
      _hub('keep'),
      _hub('cw', identifier: 'home.continue'),
      _hub('od', identifier: 'home.ondeck'),
      _hub('nu', identifier: 'home.nextup'),
    ];

    await provider.load();

    expect(provider.hubs.map((h) => h.id), ['keep']);
  });

  test('watched and unwatched events refresh continue watching only', () async {
    aggregation.onDeckResult = () => [_item('ep-1', parentId: 'season-1')];
    aggregation.hubsResult = () => [_hub('hub-1')];
    await provider.load();
    final onDeckCallsBefore = aggregation.onDeckCalls;
    final hubCallsBefore = aggregation.hubCalls;

    WatchStateNotifier().notifyWatched(item: _item('ep-1', parentId: 'season-1'));
    await pumpEventQueue();

    expect(aggregation.onDeckCalls, onDeckCallsBefore + 1);
    expect(aggregation.hubCalls, hubCallsBefore);

    WatchStateNotifier().notifyWatched(item: _item('ep-1', parentId: 'season-1'), isNowWatched: false);
    await pumpEventQueue();

    expect(aggregation.onDeckCalls, onDeckCallsBefore + 2);
    expect(aggregation.hubCalls, hubCallsBefore);
  });

  test('full, background, and delta publication forward the profile owner', () async {
    aggregation.onDeckResult = () => [_item('full')];
    aggregation.hubsResult = () => [_hub('hub')];
    await provider.load();
    await pumpEventQueue();
    expect(shelfSyncs, isNotEmpty);
    expect(shelfSyncs.every((sync) => sync.$1 == 'profile-a'), isTrue);

    shelfSyncs.clear();
    aggregation.onDeckResult = () => [_item('refresh')];
    await provider.refreshContinueWatching();
    await pumpEventQueue();
    expect(shelfSyncs.map((sync) => sync.$1), ['profile-a']);

    shelfSyncs.clear();
    aggregation.onDeckSucceededServerIds = {'server_2'};
    aggregation.hubSucceededServerIds = {'server_2'};
    aggregation.onDeckResult = () => [_item('delta', serverId: 'server_2')];
    aggregation.hubsResult = () => [_hub('delta-hub', serverId: 'server_2')];
    await provider.syncToOnlineServers({'server_1', 'server_2'});
    await pumpEventQueue();
    expect(shelfSyncs.map((sync) => sync.$1), ['profile-a']);
  });

  test('null profile owner never publishes to the system shelf', () async {
    final calls = <String>[];
    final ownerless = DiscoverProvider(
      multiServer,
      hiddenLibraries,
      libraries,
      profileId: null,
      isProfileBinding: () => isBinding,
      syncSystemShelf: (owner, items) async => calls.add(owner),
    );
    addTearDown(ownerless.dispose);
    aggregation.onDeckResult = () => [_item('private')];
    aggregation.hubsResult = () => [_hub('hub')];

    await ownerless.load();
    await pumpEventQueue();

    expect(calls, isEmpty);
  });

  test('each shelf drain pass publishes online server sources before shelf items', () async {
    final events = <String>[];
    final sourceClients = <List<MediaServerClient>>[];
    final scoped = DiscoverProvider(
      multiServer,
      hiddenLibraries,
      libraries,
      profileId: 'profile-a',
      isProfileBinding: () => isBinding,
      syncSystemShelf: (owner, items) async => events.add('sync:$owner'),
      syncServerSources: (owner, clients) async {
        events.add('sources:$owner');
        sourceClients.add(clients);
      },
    );
    addTearDown(scoped.dispose);
    aggregation.onDeckResult = () => [_item('a')];
    aggregation.hubsResult = () => [_hub('hub-1')];

    await scoped.load();
    await pumpEventQueue();

    expect(events, isNotEmpty);
    expect(events.length.isEven, isTrue);
    for (var i = 0; i < events.length; i += 2) {
      expect(events[i], 'sources:profile-a');
      expect(events[i + 1], 'sync:profile-a');
    }
    expect(sourceClients.first.single, same(client));
  });

  test('sub-threshold progress patches the row without refetching', () async {
    final playing = _item('ep-1').copyWith(durationMs: 100000, viewOffsetMs: 10000, viewCount: 0);
    aggregation.onDeckResult = () => [playing, for (var i = 2; i <= 21; i++) _item('ep-$i')];
    aggregation.hubsResult = () => [_hub('hub-1')];
    await provider.load();
    await pumpEventQueue();
    shelfSyncs.clear();
    final onDeckCallsBefore = aggregation.onDeckCalls;
    final hubCallsBefore = aggregation.hubCalls;

    WatchStateNotifier().notifyProgress(item: playing, viewOffset: 30000, duration: 100000);
    await pumpEventQueue();

    expect(provider.onDeck.first.viewOffsetMs, 30000);
    expect(provider.onDeck.first.isWatched, isFalse);
    expect(provider.onDeck, hasLength(DiscoverProvider.continueWatchingPreviewLimit));
    expect(provider.hasMoreContinueWatching, isTrue);
    expect(aggregation.onDeckCalls, onDeckCallsBefore);
    expect(aggregation.hubCalls, hubCallsBefore);
    expect(shelfSyncs, hasLength(1));
    expect(shelfSyncs.single.$1, 'profile-a');
    expect(shelfSyncs.single.$2.first.viewOffsetMs, 30000);
  });

  test('watched-threshold progress refreshes continue watching only', () async {
    final playing = _item('ep-1').copyWith(durationMs: 100000, viewOffsetMs: 80000);
    aggregation.onDeckResult = () => [playing];
    aggregation.hubsResult = () => [_hub('hub-1')];
    await provider.load();
    final onDeckCallsBefore = aggregation.onDeckCalls;
    final hubCallsBefore = aggregation.hubCalls;

    WatchStateNotifier().notifyProgress(item: playing, viewOffset: 95000, duration: 100000);
    await pumpEventQueue();

    expect(aggregation.onDeckCalls, onDeckCallsBefore + 1);
    expect(aggregation.hubCalls, hubCallsBefore);
  });

  test('removal event drops the row immediately, then refreshes in background', () async {
    aggregation.onDeckResult = () => [_item('ep-1'), _item('ep-2')];
    await provider.load();
    final onDeckCallsBefore = aggregation.onDeckCalls;
    final hubCallsBefore = aggregation.hubCalls;

    var sawImmediateRemoval = false;
    provider.addListener(() {
      if (provider.onDeck.length == 1 && provider.onDeck.single.id == 'ep-2') {
        sawImmediateRemoval = true;
      }
    });
    aggregation.onDeckResult = () => [_item('ep-2')];

    WatchStateNotifier().notifyRemovedFromContinueWatching(item: _item('ep-1'));
    await pumpEventQueue();

    expect(sawImmediateRemoval, isTrue);
    expect(provider.onDeck.map((i) => i.id), ['ep-2']);
    expect(aggregation.onDeckCalls, onDeckCallsBefore + 1);
    expect(aggregation.hubCalls, hubCallsBefore);
  });

  test('watched event drops the row immediately, before the refetch answers', () async {
    aggregation.onDeckResult = () => [_item('ep-1'), _item('ep-2')];
    await provider.load();

    // A finished item has no business on the shelf, so the row must go now
    // rather than a round trip later — and it must not come back if the
    // backend is still returning it (#1812).
    var sawImmediateRemoval = false;
    provider.addListener(() {
      if (provider.onDeck.length == 1 && provider.onDeck.single.id == 'ep-2') {
        sawImmediateRemoval = true;
      }
    });
    aggregation.onDeckResult = () => [_item('ep-2')];

    WatchStateNotifier().notifyWatched(item: _item('ep-1'));
    await pumpEventQueue();

    expect(sawImmediateRemoval, isTrue);
    expect(provider.onDeck.map((i) => i.id), ['ep-2']);
  });

  test('marking a show watched drops its on-deck episode', () async {
    aggregation.onDeckResult = () => [_item('ep-1', parentId: 'season-1', grandparentId: 'show-1'), _item('ep-2')];
    await provider.load();
    aggregation.onDeckResult = () => [_item('ep-2')];

    WatchStateNotifier().notifyWatched(item: _item('show-1', kind: MediaKind.show));
    await pumpEventQueue();

    expect(provider.onDeck.map((i) => i.id), ['ep-2']);
  });

  test('threshold-crossing progress drops the row too', () async {
    aggregation.onDeckResult = () => [_item('ep-1'), _item('ep-2')];
    await provider.load();
    aggregation.onDeckResult = () => [_item('ep-2')];

    WatchStateNotifier().notifyProgress(item: _item('ep-1'), viewOffset: 95000, duration: 100000);
    await pumpEventQueue();

    expect(provider.onDeck.map((i) => i.id), ['ep-2']);
  });

  test('unwatched event evicts nothing', () async {
    aggregation.onDeckResult = () => [_item('ep-1'), _item('ep-2')];
    await provider.load();

    var sawShorterList = false;
    provider.addListener(() {
      if (provider.onDeck.length < 2) sawShorterList = true;
    });

    WatchStateNotifier().notifyWatched(item: _item('ep-1'), isNowWatched: false);
    await pumpEventQueue();

    expect(sawShorterList, isFalse);
    expect(provider.onDeck.map((i) => i.id), ['ep-1', 'ep-2']);
  });

  test('deletion drops the item from on-deck and hubs, then refreshes continue watching only', () async {
    aggregation.onDeckResult = () => [_item('ep-1'), _item('ep-2')];
    aggregation.hubsResult = () => [
      _hub('hub-1', items: [_item('ep-1'), _item('other')]),
    ];
    await provider.load();
    final onDeckCallsBefore = aggregation.onDeckCalls;
    final hubCallsBefore = aggregation.hubCalls;

    var sawImmediateRemoval = false;
    provider.addListener(() {
      if (provider.onDeck.length == 1 && provider.onDeck.single.id == 'ep-2') {
        sawImmediateRemoval = true;
      }
    });
    aggregation.onDeckResult = () => [_item('ep-2')];

    DeletionNotifier().notifyDeletedItem(item: _item('ep-1'));
    await pumpEventQueue();

    expect(sawImmediateRemoval, isTrue);
    expect(provider.onDeck.map((i) => i.id), ['ep-2']);
    expect(provider.hubs.single.items.map((i) => i.id), ['other']);
    expect(aggregation.onDeckCalls, onDeckCallsBefore + 1);
    expect(aggregation.hubCalls, hubCallsBefore);
  });

  testWidgets('service push eviction obeys playback and cooldown reconciliation', (tester) async {
    // Futures and stream listeners must belong to the widget test's fake clock.
    disposeFixture();
    await initializeFixture();
    aggregation.onDeckResult = () => [
      _item('episode', grandparentId: 'show'),
      _item('episode', grandparentId: 'show', serverId: 'server_2'),
      _item('survivor'),
    ];
    aggregation.hubsResult = () => [
      _hub(
        'hub',
        items: [
          _item('episode', grandparentId: 'show'),
          _item('survivor'),
        ],
      ),
    ];
    await provider.load();
    final service = LibraryEventService(manager)..sync();
    addTearDown(service.dispose);
    client.channel.emit(
      LibraryChangeEvent(serverId: ServerId('server_1'), itemsRemoved: true, removedItemIds: const {'show'}),
    );
    await tester.pump();
    expect(provider.onDeck.map((item) => item.globalKey), ['server_2:episode', 'server_1:survivor']);
    expect(provider.hubs.single.items.map((item) => item.id), ['survivor']);
    expect(aggregation.onDeckCalls, 1, reason: 'the deletion fan-out must not bypass the coarse cooldown');
    expect(aggregation.hubCalls, 1);
    await tester.pump(const Duration(seconds: 4));
    expect(aggregation.onDeckCalls, 1);

    playbackActive = true;
    await tester.pump(const Duration(minutes: 3));
    expect(aggregation.onDeckCalls, 1, reason: 'expiry does not authorize network work during playback');
    expect(aggregation.hubCalls, 1);
    aggregation.onDeckResult = () => [_item('replacement')];
    aggregation.hubsResult = () => [_hub('reconciled')];
    playbackActive = false;
    await tester.pump(const Duration(seconds: 16));
    await tester.pump();
    expect(aggregation.onDeckCalls, 2);
    expect(aggregation.hubCalls, 2);
    expect(provider.onDeck.single.id, 'replacement');
    expect(provider.hubs.single.id, 'reconciled');
    await tester.pump(const Duration(minutes: 3));
    expect(aggregation.onDeckCalls, 2, reason: 'one coalesced reconciliation, not a second deletion follow-up');
  });

  for (final removalCount in [25, 26]) {
    testWidgets('service batch of $removalCount removals has one paced reconciliation', (tester) async {
      disposeFixture();
      await initializeFixture();
      aggregation.onDeckResult = () => [_item('removed'), _item('survivor')];
      await provider.load();
      final service = LibraryEventService(manager)..sync();
      addTearDown(service.dispose);
      client.channel.emit(
        LibraryChangeEvent(
          serverId: ServerId('server_1'),
          itemsRemoved: true,
          removedItemIds: {'removed', for (var i = 1; i < removalCount; i++) 'unloaded-$i'},
        ),
      );
      await tester.pump();
      expect(provider.onDeck.map((item) => item.id), removalCount == 25 ? ['survivor'] : ['removed', 'survivor']);
      expect(aggregation.onDeckCalls, 1);
      aggregation.onDeckResult = () => [_item('survivor')];
      await tester.pump(const Duration(seconds: 4));
      await tester.pump(const Duration(minutes: 2, seconds: 1));
      await tester.pump();
      expect(provider.onDeck.single.id, 'survivor');
      expect(aggregation.onDeckCalls, 2);
      expect(aggregation.hubCalls, 2);
    });
  }

  test('deleting an ancestor removes its episodes from continue watching', () async {
    aggregation.onDeckResult = () => [_item('ep-1', grandparentId: 'show-1'), _item('ep-2')];
    await provider.load();
    aggregation.onDeckResult = () => [_item('ep-2')];

    DeletionNotifier().notifyDeletedItem(item: _item('show-1', kind: MediaKind.show));
    await pumpEventQueue();

    expect(provider.onDeck.map((i) => i.id), ['ep-2']);
  });

  test('download-only deletion leaves lists untouched and triggers no refetch', () async {
    aggregation.onDeckResult = () => [_item('ep-1')];
    aggregation.hubsResult = () => [
      _hub('hub-1', items: [_item('ep-1')]),
    ];
    await provider.load();
    final onDeckCallsBefore = aggregation.onDeckCalls;
    final hubCallsBefore = aggregation.hubCalls;

    DeletionNotifier().notifyDeletedItem(item: _item('ep-1'), isDownloadOnly: true);
    await pumpEventQueue();

    expect(provider.onDeck.map((i) => i.id), ['ep-1']);
    expect(provider.hubs.single.items.map((i) => i.id), ['ep-1']);
    expect(aggregation.onDeckCalls, onDeckCallsBefore);
    expect(aggregation.hubCalls, hubCallsBefore);
  });

  test('a deletion evicts only the emitting server\'s copy of a colliding id', () async {
    // Plex rating keys are small sequential integers, so two servers
    // routinely hold the same raw id; push removals made deletion an
    // automated event (#1646) and must not evict the other server's item.
    aggregation.onDeckResult = () => [_item('42', serverId: 'server_1'), _item('42', serverId: 'server_2')];
    aggregation.hubsResult = () => [
      _hub(
        'hub-1',
        items: [
          _item('42', serverId: 'server_1'),
          _item('42', serverId: 'server_2'),
        ],
      ),
    ];
    await provider.load();

    // The deletion's follow-up Continue Watching refresh refetches from the
    // server, whose truth no longer contains server_2's copy.
    aggregation.onDeckResult = () => [_item('42', serverId: 'server_1')];
    DeletionNotifier().notifyDeletedItem(item: _item('42', serverId: 'server_2'));
    await pumpEventQueue();

    expect(provider.onDeck.map((i) => i.serverId), ['server_1']);
    expect(provider.hubs.single.items.map((i) => i.serverId), ['server_1']);
  });

  test('a watched event evicts only the emitting server\'s copy of a colliding id', () async {
    aggregation.onDeckResult = () => [_item('42', serverId: 'server_1'), _item('42', serverId: 'server_2')];
    await provider.load();

    // Hold the trailing refresh open so the immediate eviction is observable.
    final gate = Completer<void>();
    aggregation.onDeckGate = gate.future;
    aggregation.onDeckStarted = Completer<void>();

    WatchStateNotifier().notifyWatched(item: _item('42', serverId: 'server_1'));
    await aggregation.onDeckStarted!.future;

    expect(provider.onDeck.map((item) => item.globalKey), ['server_2:42']);

    gate.complete();
    await pumpEventQueue();
  });

  test('library order change re-sorts hubs without any refetch', () async {
    aggregation.hubsResult = () => [_hub('hub-lib2', libraryId: 'lib-2'), _hub('hub-lib1', libraryId: 'lib-1')];
    await provider.load();
    expect(provider.hubs.map((h) => h.id), ['hub-lib2', 'hub-lib1']);
    final hubCallsBefore = aggregation.hubCalls;

    MediaLibrary lib(String id) => MediaLibrary(id: id, backend: MediaBackend.plex, title: id, serverId: 'server_1');
    await libraries.updateLibraryOrder([lib('lib-1'), lib('lib-2')]);
    await pumpEventQueue();

    expect(provider.hubs.map((h) => h.id), ['hub-lib1', 'hub-lib2']);
    expect(aggregation.hubCalls, hubCallsBefore);
  });

  test('hidden-library change triggers exactly one full reload', () async {
    await provider.load();
    final onDeckCallsBefore = aggregation.onDeckCalls;
    final hubCallsBefore = aggregation.hubCalls;

    await hiddenLibraries.hideLibrary('server_1:lib-1');
    await pumpEventQueue();

    expect(aggregation.onDeckCalls, onDeckCallsBefore + 1);
    expect(aggregation.hubCalls, hubCallsBefore + 1);
  });

  test('refreshContinueWatching never flips states or surfaces errors', () async {
    aggregation.onDeckResult = () => [_item('a')];
    await provider.load();

    aggregation.onDeckResult = () => throw Exception('server down');
    await provider.refreshContinueWatching();

    expect(provider.onDeck.map((i) => i.id), ['a']);
    expect(provider.errorMessage, isNull);
    expect(provider.isLoading, isFalse);
  });

  test('load failure surfaces the error and ends both loading states', () async {
    aggregation.onDeckResult = () => throw Exception('boom');

    await provider.load();

    expect(provider.errorMessage, contains('boom'));
    expect(provider.isLoading, isFalse);
    expect(provider.areHubsLoading, isFalse);
  });

  test('no servers while the profile binder runs stays loading instead of erroring', () async {
    final emptyManager = MultiServerManager();
    final emptyAggregation = _FakeAggregationService(emptyManager);
    final emptyMultiServer = MultiServerProvider(emptyManager, emptyAggregation);
    addTearDown(emptyMultiServer.dispose);
    final binderProvider = DiscoverProvider(
      emptyMultiServer,
      hiddenLibraries,
      libraries,
      profileId: 'profile-a',
      isProfileBinding: () => isBinding,
    );
    addTearDown(binderProvider.dispose);

    isBinding = true;
    await binderProvider.load();
    expect(binderProvider.isLoading, isTrue);
    expect(binderProvider.errorMessage, isNull);

    isBinding = false;
    await binderProvider.load();
    expect(binderProvider.isLoading, isFalse);
    expect(binderProvider.errorMessage, isNotNull);
  });

  test('nothing is fetched while the profile binder runs (#2599)', () async {
    // A profile switch mounts the new session while the shared Plex client
    // still carries the previous user's token: a fetch here returns that
    // user's rows, and a pass still in flight at settle swallows the prime.
    isBinding = true;
    await provider.load();
    await provider.refreshContinueWatching();

    expect(aggregation.onDeckCalls, 0);
    expect(aggregation.hubCalls, 0);
    expect(provider.isLoading, isTrue);
    expect(provider.areHubsLoading, isTrue);
    expect(provider.isLoadInFlight, isFalse, reason: 'the settle prime must not ride along with a skipped pass');
    expect(shelfSyncs, isEmpty);

    isBinding = false;
    aggregation.onDeckResult = () => [_item('rebound')];
    aggregation.hubsResult = () => [_hub('rebound-hub')];
    await provider.load();

    expect(provider.onDeck.map((i) => i.id), ['rebound']);
    expect(provider.hubs.map((h) => h.id), ['rebound-hub']);
  });

  test('a rebind of the active profile keeps loaded content on screen', () async {
    aggregation.onDeckResult = () => [_item('a')];
    aggregation.hubsResult = () => [_hub('hub-1')];
    await provider.load();

    isBinding = true;
    await provider.load();
    await provider.refreshContinueWatching();

    expect(aggregation.onDeckCalls, 1);
    expect(aggregation.hubCalls, 1);
    expect(provider.isLoading, isFalse);
    expect(provider.areHubsLoading, isFalse);
    expect(provider.onDeck.map((i) => i.id), ['a']);
    expect(provider.hubs.map((h) => h.id), ['hub-1']);
  });

  // A pass in which zero servers succeeded is never authoritative: it must
  // not wipe existing content, and it may only commit "loaded, empty" when
  // the failure is settled (no cancellations, binder not running). The
  // sign-in empty-flash regression: a rebind tore down the client mid-fetch,
  // the aborted pass committed loaded-empty, and the screen flashed
  // "no content available" until the follow-up load landed.

  test('zero-success pass with cancellations stays loading instead of committing empty', () async {
    aggregation.onDeckSucceededServerIds = const {};
    aggregation.hubSucceededServerIds = const {};
    aggregation.onDeckCancelledServerIds = const {'server_1'};
    aggregation.hubCancelledServerIds = const {'server_1'};

    await provider.load();

    expect(provider.isLoading, isTrue);
    expect(provider.areHubsLoading, isTrue);
    expect(provider.errorMessage, isNull);
    expect(provider.loadGeneration, 0);

    // The guaranteed follow-up load lands the real content.
    aggregation.onDeckSucceededServerIds = null;
    aggregation.hubSucceededServerIds = null;
    aggregation.onDeckCancelledServerIds = const {};
    aggregation.hubCancelledServerIds = const {};
    aggregation.onDeckResult = () => [_item('a')];
    aggregation.hubsResult = () => [_hub('hub-1')];
    await provider.load();

    expect(provider.onDeck.map((i) => i.id), ['a']);
    expect(provider.hubs.map((h) => h.id), ['hub-1']);
    expect(provider.isLoading, isFalse);
    expect(provider.areHubsLoading, isFalse);
  });

  test('zero-success pass during profile binding stays loading (no cancellations)', () async {
    // A bind that starts mid-pass: every fetch failed while the binder was
    // wiring servers, with no cancellation marker.
    final gate = Completer<void>();
    aggregation.onDeckGate = gate.future;
    aggregation.hubGate = gate.future;
    aggregation.onDeckStarted = Completer<void>();
    aggregation.onDeckSucceededServerIds = const {};
    aggregation.hubSucceededServerIds = const {};

    final pass = provider.load();
    await aggregation.onDeckStarted!.future;
    isBinding = true;
    gate.complete();
    await pass;

    expect(provider.isLoading, isTrue);
    expect(provider.areHubsLoading, isTrue);
    expect(provider.errorMessage, isNull);
  });

  test('settled zero-success pass with no prior content commits loaded-empty', () async {
    // Locks the no-eternal-spinner constraint: a genuinely dead server
    // outside any disruption window keeps today's empty state.
    aggregation.onDeckSucceededServerIds = const {};
    aggregation.hubSucceededServerIds = const {};

    await provider.load();

    expect(provider.isLoading, isFalse);
    expect(provider.areHubsLoading, isFalse);
    expect(provider.onDeck, isEmpty);
    expect(provider.hubs, isEmpty);
    expect(provider.errorMessage, isNull);
  });

  test('totally failed refresh keeps previous content instead of wiping it', () async {
    aggregation.onDeckResult = () => [_item('a')];
    aggregation.hubsResult = () => [_hub('hub-1')];
    await provider.load();
    final generationBefore = provider.loadGeneration;

    aggregation.onDeckSucceededServerIds = const {};
    aggregation.hubSucceededServerIds = const {};
    aggregation.onDeckResult = () => const [];
    aggregation.hubsResult = () => const [];
    await provider.load();

    expect(provider.onDeck.map((i) => i.id), ['a']);
    expect(provider.hubs.map((h) => h.id), ['hub-1']);
    expect(provider.isLoading, isFalse);
    expect(provider.areHubsLoading, isFalse);
    // No new data: a failed pass must not reset the hero carousel.
    expect(provider.loadGeneration, generationBefore);

    // The kept content does not count as covering the failed servers — the
    // next status emission refetches them.
    aggregation.onDeckSucceededServerIds = null;
    aggregation.hubSucceededServerIds = null;
    aggregation.onDeckResult = () => [_item('b')];
    final callsBefore = aggregation.onDeckCalls;
    await provider.syncToOnlineServers({'server_1'});
    expect(aggregation.onDeckCalls, greaterThan(callsBefore));
  });

  group('manual refresh reports what actually happened (#1829)', () {
    test('a zero-success refresh reports failure while keeping the rows visible', () async {
      aggregation.onDeckResult = () => [_item('a')];
      aggregation.hubsResult = () => [_hub('hub-1')];
      await provider.load();

      aggregation.onDeckSucceededServerIds = const {};
      aggregation.hubSucceededServerIds = const {};
      aggregation.onDeckFailedServerIds = const {'server_1'};
      aggregation.hubFailedServerIds = const {'server_1'};
      aggregation.onDeckResult = () => const [];
      aggregation.hubsResult = () => const [];

      expect(await provider.refreshNow(), DiscoverRefreshOutcome.failed);
      // Retained content still renders: the error is surfaced by the caller as
      // a snackbar, never by blanking the screen.
      expect(provider.onDeck.map((i) => i.id), ['a']);
      expect(provider.hubs.map((h) => h.id), ['hub-1']);
      expect(provider.errorMessage, isNull);
    });

    test('a partly failed refresh is degraded, not a success', () async {
      aggregation.onDeckResult = () => [_item('a')];
      aggregation.hubsResult = () => [_hub('hub-1')];
      await provider.load();

      aggregation.hubFailedServerIds = const {'server_2'};
      expect(await provider.refreshNow(), DiscoverRefreshOutcome.degraded);
    });

    test('a cancelled refresh is not reported as a failure', () async {
      aggregation.onDeckSucceededServerIds = const {};
      aggregation.hubSucceededServerIds = const {};
      aggregation.onDeckCancelledServerIds = const {'server_1'};
      aggregation.hubCancelledServerIds = const {'server_1'};

      expect(await provider.refreshNow(), DiscoverRefreshOutcome.cancelled);
    });

    test('a fully successful refresh reports success', () async {
      aggregation.onDeckResult = () => [_item('a')];
      aggregation.hubsResult = () => [_hub('hub-1')];

      expect(await provider.refreshNow(), DiscoverRefreshOutcome.refreshed);
    });

    test('a server that failed one leg stays eligible for retry', () async {
      aggregation.onDeckResult = () => [_item('a')];
      aggregation.hubsResult = () => [_hub('hub-1')];
      // Succeeded and failed are unions, so one server can appear in both;
      // loaded ids must exclude it or syncToOnlineServers never retries.
      aggregation.hubFailedServerIds = const {'server_1'};
      await provider.load();

      final callsBefore = aggregation.hubCalls;
      await provider.syncToOnlineServers({'server_1'});
      expect(aggregation.hubCalls, greaterThan(callsBefore));
    });

    test('a zero-success background refresh retains rows and stays silent', () async {
      aggregation.onDeckResult = () => [_item('a')];
      await provider.load();

      aggregation.onDeckSucceededServerIds = const {};
      aggregation.onDeckFailedServerIds = const {'server_1'};
      aggregation.onDeckResult = () => const [];
      await provider.refreshContinueWatching();

      // Previously this wiped the row outright.
      expect(provider.onDeck.map((i) => i.id), ['a']);
      expect(provider.errorMessage, isNull);
      expect(provider.isLoading, isFalse);
    });
  });

  test('a disrupted half is independent: on-deck commits while hubs stay loading', () async {
    aggregation.onDeckResult = () => [_item('a')];
    aggregation.hubSucceededServerIds = const {};
    aggregation.hubCancelledServerIds = const {'server_1'};

    await provider.load();

    expect(provider.isLoading, isFalse);
    expect(provider.onDeck.map((i) => i.id), ['a']);
    expect(provider.areHubsLoading, isTrue);
    expect(provider.hubs, isEmpty);
  });

  test('updateItem qualifies same bare ids by source server without fan-out', () async {
    final serverOneItem = _item('shared-id', serverId: 'server_1').copyWith(title: 'Server One Original');
    final serverTwoItem = _item('shared-id', serverId: 'server_2').copyWith(title: 'Server Two Original');
    final serverTwoClient = _FakeClient(serverIdValue: 'server_2', serverNameValue: 'Server Two');
    manager.debugRegisterClientForTesting(serverTwoClient);

    aggregation.onDeckResult = () => [serverOneItem, serverTwoItem];
    aggregation.hubsResult = () => [
      _hub('hub-1', serverId: 'server_1', items: [serverOneItem]),
      _hub('hub-2', serverId: 'server_2', items: [serverTwoItem]),
    ];
    await provider.load();
    final onDeckCallsBefore = aggregation.onDeckCalls;
    final hubCallsBefore = aggregation.hubCalls;
    final source = provider.hubs
        .expand((hub) => hub.items)
        .singleWhere((item) => item.globalKey == serverTwoItem.globalKey);
    final updated = serverTwoItem.copyWith(title: 'Server Two Refreshed');
    serverTwoClient.itemResult = updated;

    await provider.updateItem(source);

    // The old bare-id aggregation path fetched every server. The source item
    // must instead select one client and leave both full-list fetch surfaces
    // untouched.
    expect(client.fetchedItemIds, isEmpty);
    expect(serverTwoClient.fetchedItemIds, ['shared-id']);
    expect(aggregation.onDeckCalls, onDeckCallsBefore);
    expect(aggregation.hubCalls, hubCallsBefore);

    final onDeckByKey = {for (final item in provider.onDeck) item.globalKey: item};
    final hubItemsByKey = {for (final item in provider.hubs.expand((hub) => hub.items)) item.globalKey: item};
    expect(onDeckByKey[serverOneItem.globalKey], same(serverOneItem));
    expect(onDeckByKey[serverTwoItem.globalKey], same(updated));
    expect(hubItemsByKey[serverOneItem.globalKey], same(serverOneItem));
    expect(hubItemsByKey[serverTwoItem.globalKey], same(updated));
  });

  test('syncToOnlineServers reloads for mid-session connects only', () async {
    aggregation.onDeckResult = () => [_item('a')];
    await provider.load();
    final onDeckCallsBefore = aggregation.onDeckCalls;

    // Same server set → already covered, no fetch.
    await provider.syncToOnlineServers({'server_1'});
    expect(aggregation.onDeckCalls, onDeckCallsBefore);

    // New server mid-session → one delta fetch scoped to it.
    await provider.syncToOnlineServers({'server_1', 'server_2'});
    expect(aggregation.onDeckCalls, onDeckCallsBefore + 1);

    // During profile binding the startup priming owns loading — waves are
    // ignored so the hub fan-out doesn't run once per wave.
    isBinding = true;
    await provider.syncToOnlineServers({'server_1', 'server_2', 'server_3'});
    expect(aggregation.onDeckCalls, onDeckCallsBefore + 1);
  });

  test('mid-session connect delta-fetches only the new server and merges', () async {
    aggregation.onDeckResult = () => [_item('a')];
    aggregation.hubsResult = () => [_hub('hub-1')];
    await provider.load();
    final generationBefore = provider.loadGeneration;

    aggregation.onDeckResult = () => [_item('b', serverId: 'server_2')];
    aggregation.hubsResult = () => [_hub('hub-2', serverId: 'server_2')];
    await provider.syncToOnlineServers({'server_1', 'server_2'});

    // The fetch fanned out to the new server only…
    expect(aggregation.lastOnDeckServerIds, {'server_2'});
    expect(aggregation.lastHubsServerIds, {'server_2'});
    // …and merged into the loaded state instead of replacing it.
    expect(provider.onDeck.map((i) => i.id), containsAll(['a', 'b']));
    expect(provider.hubs.map((h) => h.id), containsAll(['hub-1', 'hub-2']));
    // A delta behaves like a background refresh: no hero carousel reset.
    expect(provider.loadGeneration, generationBefore);

    // Already merged → the next emission with the same set is a no-op.
    final callsAfterDelta = aggregation.onDeckCalls;
    await provider.syncToOnlineServers({'server_1', 'server_2'});
    expect(aggregation.onDeckCalls, callsAfterDelta);
  });

  test('a Continue Watching refresh waits for an active reconnect delta', () async {
    aggregation.onDeckResult = () => [_item('initial')];
    await provider.load();
    final gate = Completer<void>();
    aggregation.onDeckGate = gate.future;
    aggregation.onDeckStarted = Completer<void>();
    final before = aggregation.onDeckCalls;
    final delta = provider.syncToOnlineServers({'server_1', 'server_2'});
    await aggregation.onDeckStarted!.future;
    final refresh = provider.refreshContinueWatching();
    await Future<void>.delayed(Duration.zero);
    expect(aggregation.onDeckCalls, before + 1, reason: 'refresh must not duplicate a running library fan-out');
    gate.complete();
    await Future.wait([delta, refresh]);
    expect(aggregation.onDeckCalls, before + 2, reason: 'the requested refresh still runs after the delta');
  });

  test('passive Continue Watching refreshes share a running refresh without replaying it', () async {
    aggregation.onDeckResult = () => [_item('initial')];
    await provider.load();
    final gate = Completer<void>();
    aggregation.onDeckGate = gate.future;
    aggregation.onDeckStarted = Completer<void>();
    final before = aggregation.onDeckCalls;
    final first = provider.refreshContinueWatching();
    await aggregation.onDeckStarted!.future;
    final second = provider.refreshContinueWatching(coalesce: true);
    gate.complete();
    await Future.wait([first, second]);
    expect(aggregation.onDeckCalls, before + 1);
    await provider.refreshContinueWatching(coalesce: true);
    expect(aggregation.onDeckCalls, before + 1, reason: 'a completed pass stays fresh on passive re-entry');
  });

  test('passive refresh shares an active full Home load', () async {
    final gate = Completer<void>();
    aggregation.onDeckGate = gate.future;
    aggregation.onDeckStarted = Completer<void>();
    final load = provider.load();
    await aggregation.onDeckStarted!.future;
    final refresh = provider.refreshContinueWatching(coalesce: true);
    gate.complete();
    await Future.wait([load, refresh]);
    expect(aggregation.onDeckCalls, 1);
    await provider.refreshContinueWatching(coalesce: true);
    expect(aggregation.onDeckCalls, 1, reason: 'initial Home results seed passive freshness');
    await provider.refreshContinueWatching();
    expect(aggregation.onDeckCalls, 2, reason: 'explicit refresh bypasses freshness');
  });

  test('online-server deltas arriving mid-pass are unioned into one trailing pass', () async {
    aggregation.onDeckResult = () => [_item('a')];
    aggregation.hubsResult = () => [_hub('hub-1')];
    await provider.load();
    final onDeckCallsBefore = aggregation.onDeckCalls;
    final hubCallsBefore = aggregation.hubCalls;

    final gate = Completer<void>();
    aggregation.onDeckGate = gate.future;
    aggregation.hubGate = gate.future;
    aggregation.onDeckStarted = Completer<void>();
    aggregation.hubStarted = Completer<void>();
    aggregation.onDeckResult = () => [_item('new', serverId: 'server_2')];
    aggregation.hubsResult = () => [_hub('new-hub', serverId: 'server_2')];

    final firstDelta = provider.syncToOnlineServers({'server_1', 'server_2'});
    await Future.wait([aggregation.onDeckStarted!.future, aggregation.hubStarted!.future]);
    final trailingDelta = provider.syncToOnlineServers({'server_1', 'server_2', 'server_3'});

    gate.complete();
    await Future.wait([firstDelta, trailingDelta]);

    expect(aggregation.onDeckCalls, onDeckCallsBefore + 2);
    expect(aggregation.hubCalls, hubCallsBefore + 2);
    expect(aggregation.lastOnDeckServerIds, {'server_3'});
    expect(aggregation.lastHubsServerIds, {'server_3'});
  });

  test('full load partial hub failure retries hubs without refetching continue watching', () async {
    aggregation.onDeckResult = () => [_item('a')];
    aggregation.hubsResult = () => const [];
    aggregation.hubSucceededServerIds = const {};
    await provider.load();
    final onDeckCallsBefore = aggregation.onDeckCalls;
    final hubCallsBefore = aggregation.hubCalls;

    aggregation.hubsResult = () => [_hub('hub-1')];
    aggregation.hubSucceededServerIds = const {'server_1'};
    await provider.syncToOnlineServers({'server_1'});

    expect(aggregation.onDeckCalls, onDeckCallsBefore);
    expect(aggregation.hubCalls, hubCallsBefore + 1);
    expect(aggregation.lastHubsServerIds, {'server_1'});
    expect(provider.hubs.map((h) => h.id), ['hub-1']);
  });

  test('delta partial hub failure retries only the missing surface', () async {
    aggregation.onDeckResult = () => [_item('a')];
    aggregation.hubsResult = () => [_hub('hub-1')];
    await provider.load();

    aggregation.onDeckResult = () => [_item('b', serverId: 'server_2')];
    aggregation.hubsResult = () => const [];
    aggregation.hubSucceededServerIds = const {};
    await provider.syncToOnlineServers({'server_1', 'server_2'});
    final onDeckCallsAfterPartial = aggregation.onDeckCalls;
    final hubCallsAfterPartial = aggregation.hubCalls;

    aggregation.hubsResult = () => [_hub('hub-2', serverId: 'server_2')];
    aggregation.hubSucceededServerIds = const {'server_2'};
    await provider.syncToOnlineServers({'server_1', 'server_2'});

    expect(aggregation.onDeckCalls, onDeckCallsAfterPartial);
    expect(aggregation.hubCalls, hubCallsAfterPartial + 1);
    expect(aggregation.lastHubsServerIds, {'server_2'});
    expect(provider.onDeck.map((i) => i.id), containsAll(['a', 'b']));
    expect(provider.hubs.map((h) => h.id), containsAll(['hub-1', 'hub-2']));
  });

  test('delta failure keeps the loaded state and retries on the next emission', () async {
    aggregation.onDeckResult = () => [_item('a')];
    aggregation.hubsResult = () => [_hub('hub-1')];
    await provider.load();
    final callsBefore = aggregation.onDeckCalls;

    aggregation.onDeckResult = () => throw Exception('flaky connect');
    await provider.syncToOnlineServers({'server_1', 'server_2'});
    expect(provider.onDeck.map((i) => i.id), ['a']);
    expect(provider.errorMessage, isNull);
    expect(provider.isLoading, isFalse);

    // The failed id was not marked loaded, so the next emission retries it.
    aggregation.onDeckResult = () => [_item('b', serverId: 'server_2')];
    await provider.syncToOnlineServers({'server_1', 'server_2'});
    expect(aggregation.onDeckCalls, callsBefore + 2);
    expect(provider.onDeck.map((i) => i.id), containsAll(['a', 'b']));
  });

  test('dispose unregisters the online-servers listener', () {
    final before = multiServer.onlineServersListenerCount;
    final extra = DiscoverProvider(
      multiServer,
      hiddenLibraries,
      libraries,
      profileId: 'profile-a',
      isProfileBinding: () => isBinding,
    );
    expect(multiServer.onlineServersListenerCount, before + 1);

    extra.dispose();
    expect(multiServer.onlineServersListenerCount, before);
  });

  test('loadGeneration bumps only when a pass lands first content', () async {
    aggregation.onDeckResult = () => [_item('a')];
    final initial = provider.loadGeneration;

    await provider.load();
    expect(provider.loadGeneration, initial + 1, reason: 'initial load resets the hero');

    await provider.refreshContinueWatching();
    expect(provider.loadGeneration, initial + 1);

    // A background full pass with existing content swaps silently: no hero
    // reset, no focus steal, even when the list content changed.
    aggregation.onDeckResult = () => [_item('b')];
    await provider.load();
    expect(provider.loadGeneration, initial + 1, reason: 'refetch with existing content is silent');

    // Content drains, then returns: the recovery pass is fresh content again.
    aggregation.onDeckResult = () => const [];
    await provider.load();
    expect(provider.loadGeneration, initial + 1);
    aggregation.onDeckResult = () => [_item('c')];
    await provider.load();
    expect(provider.loadGeneration, initial + 2, reason: 'recovery from empty resets the hero');
  });

  group('refreshIfStale (#1646)', () {
    test('fresh hubs skip the reload; stale hubs run one full pass', () async {
      expect(provider.hasFreshHome, isFalse);
      aggregation.onDeckResult = () => [_item('a')];
      aggregation.hubsResult = () => [_hub('hub-1')];
      await provider.load();

      // Exactly staleAfter old is still fresh; staleness requires *older*.
      currentTime = currentTime.add(DiscoverProvider.staleAfter);
      expect(provider.hasFreshHome, isTrue);
      expect(provider.refreshIfStale(), isFalse);
      await pumpEventQueue();
      expect(aggregation.hubCalls, 1);
      expect(aggregation.onDeckCalls, 1);

      currentTime = currentTime.add(const Duration(seconds: 1));
      expect(provider.hasFreshHome, isFalse);
      expect(provider.refreshIfStale(), isTrue);
      await pumpEventQueue();
      expect(aggregation.hubCalls, 2);
      expect(aggregation.onDeckCalls, 2);
    });

    test('a hub list that never committed is not stale', () async {
      // Initial load, error retry, and reconnect are owned by other hooks;
      // the staleness check must not turn every tab-shown into a retry loop.
      currentTime = currentTime.add(const Duration(hours: 1));
      expect(provider.refreshIfStale(), isFalse);
      await pumpEventQueue();
      expect(aggregation.hubCalls, 0);
      expect(aggregation.onDeckCalls, 0);
    });

    test('reports busy during an in-flight pass without queueing a trailing one', () async {
      final gate = Completer<void>();
      aggregation.hubGate = gate.future;
      aggregation.hubStarted = Completer<void>();
      aggregation.onDeckResult = () => [_item('a')];
      aggregation.hubsResult = () => [_hub('hub-1')];

      final first = provider.load();
      await aggregation.hubStarted!.future;
      currentTime = currentTime.add(const Duration(hours: 1));
      expect(provider.refreshIfStale(), isTrue);

      gate.complete();
      await first;
      await pumpEventQueue();
      expect(aggregation.hubCalls, 1, reason: 'a busy refreshIfStale must not queue a duplicate pass (#1784)');
    });

    test('stale hubs behind a busy delta pass still queue the full reload', () async {
      aggregation.onDeckResult = () => [_item('a')];
      aggregation.hubsResult = () => [_hub('hub-1')];
      await provider.load();
      expect(aggregation.hubCalls, 1);

      currentTime = currentTime.add(const Duration(minutes: 16));
      // A newly-online server's delta merge is in flight. It never refetches
      // the already-loaded servers' hubs, so it must not satisfy staleness.
      final gate = Completer<void>();
      aggregation.hubGate = gate.future;
      aggregation.hubStarted = Completer<void>();
      final delta = provider.syncToOnlineServers(const {'server_1', 'server_2'});
      await aggregation.hubStarted!.future;

      expect(provider.refreshIfStale(), isTrue, reason: 'stale hubs queue the full pass behind the delta');
      gate.complete();
      await delta;
      await pumpEventQueue();
      expect(aggregation.hubCalls, 3, reason: 'the queued full pass refetched the stale hubs');
    });

    test('a pass that kept the previous hubs stays stale and retries', () async {
      aggregation.onDeckResult = () => [_item('a')];
      aggregation.hubsResult = () => [_hub('hub-1')];
      await provider.load();

      currentTime = currentTime.add(const Duration(minutes: 16));
      aggregation.hubSucceededServerIds = {};
      aggregation.hubFailedServerIds = {'server_1'};
      expect(provider.refreshIfStale(), isTrue);
      await pumpEventQueue();
      expect(aggregation.hubCalls, 2);
      expect(provider.hubs.map((h) => h.id), ['hub-1'], reason: 'an all-failed hub pass keeps the previous hubs');

      // The kept-previous pass did not stamp freshness, so the next check retries.
      aggregation.hubSucceededServerIds = null;
      aggregation.hubFailedServerIds = const {};
      expect(provider.refreshIfStale(), isTrue);
      await pumpEventQueue();
      expect(aggregation.hubCalls, 3);
    });
  });

  group('server push refresh (#1646)', () {
    DiscoverProvider pushProvider({bool Function()? isRefreshBlocked, Duration cooldown = Duration.zero}) {
      final scoped = DiscoverProvider(
        multiServer,
        hiddenLibraries,
        libraries,
        profileId: 'profile-a',
        isProfileBinding: () => isBinding,
        now: () => currentTime,
        isRefreshBlocked: isRefreshBlocked,
        libraryEventDebounce: const Duration(milliseconds: 40),
        libraryEventBlockedRetry: const Duration(milliseconds: 40),
        libraryEventCooldown: cooldown,
      );
      addTearDown(() {
        if (!scoped.isDisposed) scoped.dispose();
      });
      return scoped;
    }

    Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 120));

    test('a sustained event stream is rate-limited to the cooldown', () async {
      aggregation.onDeckResult = () => [_item('a')];
      aggregation.hubsResult = () => [_hub('hub-1')];
      final scoped = pushProvider(cooldown: const Duration(milliseconds: 500));
      await scoped.load();
      expect(aggregation.hubCalls, 1);

      // The committed load credited the cooldown, so a push landing right
      // after it defers to the trailing edge instead of refetching content
      // the provider just committed.
      LibraryContentNotifier().notifyChanged(LibraryChangeEvent(serverId: ServerId('server_1'), itemsAdded: true));
      await settle();
      expect(aggregation.hubCalls, 1, reason: 'a just-committed pull pass absorbs the immediate push pass');
      await Future<void>.delayed(const Duration(milliseconds: 700));
      expect(aggregation.hubCalls, 2, reason: 'the change still lands as the trailing pass');

      // Quiet period: the trailing pass's own window expires with nothing
      // latched, so the stream stays at two passes.
      await Future<void>.delayed(const Duration(milliseconds: 700));
      expect(aggregation.hubCalls, 2, reason: 'no further passes without new events');

      // A burst after a quiet period refreshes promptly and coalesces.
      for (var i = 0; i < 3; i++) {
        LibraryContentNotifier().notifyChanged(LibraryChangeEvent(serverId: ServerId('server_1'), itemsAdded: true));
      }
      await settle();
      expect(aggregation.hubCalls, 3, reason: 'the first burst after a quiet period runs one prompt pass');

      // A bulk import keeps emitting: events inside the fresh window latch
      // one trailing pass instead of fanning out per batch.
      for (var i = 0; i < 3; i++) {
        LibraryContentNotifier().notifyChanged(LibraryChangeEvent(serverId: ServerId('server_1'), itemsAdded: true));
      }
      await settle();
      expect(aggregation.hubCalls, 3, reason: 'events inside the cooldown must not fan out');
      await Future<void>.delayed(const Duration(milliseconds: 700));
      expect(aggregation.hubCalls, 4, reason: 'exactly one trailing pass once the cooldown expires');
    });

    test('a change event runs one debounced full pass; a burst coalesces', () async {
      aggregation.onDeckResult = () => [_item('a')];
      aggregation.hubsResult = () => [_hub('hub-1')];
      final scoped = pushProvider();
      await scoped.load();
      expect(aggregation.hubCalls, 1);

      // Three servers reporting in quick succession collapse into one pass.
      for (var i = 0; i < 3; i++) {
        LibraryContentNotifier().notifyChanged(LibraryChangeEvent(serverId: ServerId('server_$i'), itemsAdded: true));
      }
      await settle();
      expect(aggregation.hubCalls, 2);
      expect(aggregation.onDeckCalls, 2);
    });

    test('an event with no changes is ignored', () async {
      aggregation.onDeckResult = () => [_item('a')];
      final scoped = pushProvider();
      await scoped.load();
      final hubCallsBefore = aggregation.hubCalls;

      LibraryContentNotifier().notifyChanged(LibraryChangeEvent(serverId: ServerId('server_1')));
      await settle();
      expect(aggregation.hubCalls, hubCallsBefore);
    });

    test('active playback defers the refresh until it ends', () async {
      aggregation.onDeckResult = () => [_item('a')];
      aggregation.hubsResult = () => [_hub('hub-1')];
      var playbackActive = true;
      final scoped = pushProvider(isRefreshBlocked: () => playbackActive);
      await scoped.load();
      expect(aggregation.hubCalls, 1);

      LibraryContentNotifier().notifyChanged(LibraryChangeEvent(serverId: ServerId('server_1'), itemsAdded: true));
      await settle();
      expect(aggregation.hubCalls, 1, reason: 'the playback path must stay quiet');

      playbackActive = false;
      await settle();
      expect(aggregation.hubCalls, 2, reason: 'the deferred refresh runs once playback ends');
    });

    test('dispose cancels the pending push refresh', () async {
      aggregation.onDeckResult = () => [_item('a')];
      aggregation.hubsResult = () => [_hub('hub-1')];
      final scoped = pushProvider();
      await scoped.load();

      LibraryContentNotifier().notifyChanged(LibraryChangeEvent(serverId: ServerId('server_1'), itemsAdded: true));
      scoped.dispose();
      await settle();
      expect(aggregation.hubCalls, 1);
    });
  });
}
