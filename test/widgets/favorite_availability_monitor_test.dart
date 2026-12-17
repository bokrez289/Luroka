import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/focus/input_mode_tracker.dart';
import 'package:luroka/media/ids.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_server_client.dart';
import 'package:luroka/media/media_version.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/models/seerr/seerr_request.dart';
import 'package:luroka/profiles/active_profile_provider.dart';
import 'package:luroka/providers/hidden_libraries_provider.dart';
import 'package:luroka/providers/multi_server_provider.dart';
import 'package:luroka/providers/seerr_requests_provider.dart';
import 'package:luroka/services/catalog/catalog_library_matcher.dart';
import 'package:luroka/services/data_aggregation_service.dart';
import 'package:luroka/services/ready_to_watch_notifications.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/services/storage_service.dart';
import 'package:luroka/screens/seerr_requests_screen.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:luroka/widgets/favorite_availability_monitor.dart';

import '../test_helpers/media_items.dart';
import '../test_helpers/prefs.dart';

class _Active extends ChangeNotifier implements ActiveProfileProvider {
  String? id = 'a';
  @override
  String? get activeId => id;
  @override
  bool get isBinding => false;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Hidden extends ChangeNotifier implements HiddenLibrariesProvider {
  @override
  Future<void> ensureInitialized() async {}
  @override
  bool allowsItem(MediaItem item) => true;
  void changed() => notifyListeners();
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Servers extends ChangeNotifier implements MultiServerProvider {
  _Servers([this.client]);

  final MediaServerClient? client;
  @override
  List<String> get onlineServerIds => ['server'];
  @override
  MediaServerClient? getClientForServer(ServerId id) => client;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Matcher extends Fake implements CatalogLibraryMatcher {
  static final movie = testMediaItem(id: 'movie', kind: MediaKind.movie, serverId: 'server', libraryId: 'movies');
  bool available = false;
  @override
  void invalidateTitle(CatalogItem item) {}
  @override
  Future<LibraryLookupResult> match(CatalogItem item) async => (
    items: available ? [movie] : <MediaItem>[],
    succeededServerIds: {'server'},
    cancelledServerIds: <String>{},
    failedServerIds: <String>{},
    unqueriedServerIds: <String>{},
  );
}

class _PlayableClient extends Fake implements MediaServerClient {
  @override
  bool get isOfflineMode => false;

  @override
  Future<MediaItem?> fetchItem(String id) async =>
      _Matcher.movie.copyWith(mediaVersions: [const MediaVersion(id: 'version')]);
}

class _LibraryDetailObserver extends NavigatorObserver {
  bool opened = false;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (route is! PageRoute<bool>) return;
    opened = true;
    // Observe the TV library route without mounting the full playback detail stack.
    scheduleMicrotask(() => route.navigator?.removeRoute(route));
  }
}

class _OpenedRequest extends ChangeNotifier implements SeerrRequestsProvider {
  static const title = CatalogItem(
    source: CatalogSourceId.seerr,
    kind: MediaKind.movie,
    title: 'Ready film',
    ids: CatalogItemIds(tmdb: 42),
  );
  final target = (item: _Matcher.movie, libraryTitle: _Matcher.movie, versionIndex: null, versionId: null);
  late final entry = SeerrRequestEntry(
    const SeerrRequest(id: 1, status: SeerrRequestStatus.approved),
    title,
    RequestProgress.availableInSeerr,
    {null: target},
  );
  bool cleared = false;
  final openedKeys = <String>[];

  @override
  bool get connected => true;
  @override
  String get profileId => 'a';
  @override
  Object get connection => this;
  @override
  bool get loading => false;
  @override
  bool get updating => false;
  @override
  bool get failed => false;
  @override
  List<SeerrRequestEntry> get entries => [entry];
  @override
  Iterable<ReadyRequest> get ready => [if (!cleared) (entry: entry, season: null, episode: null, target: target)];
  @override
  Iterable<ReadyRequest> get unopened => const [];
  @override
  List<ReadyRequest> get notices => const [];
  @override
  int get unopenedCount => 0;
  @override
  bool isArchived(SeerrRequestEntry entry) => false;
  @override
  bool isReadyCleared(SeerrRequestEntry entry, int? season, [int? episode]) => cleared;
  @override
  bool canPlay(RequestPlayback target) => true;
  @override
  Future<void> markReady({required bool opened, required Iterable<String> keys}) async {
    if (opened) openedKeys.addAll(keys);
  }

  @override
  Future<void> refresh() async {}

  @override
  Future<void> clearReady({bool restore = false}) async {
    cleared = !restore;
    notifyListeners();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets('phone sends a favorite notification when enabled and opens it only for its owner', (tester) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    resetSharedPreferencesForTest();
    SettingsService.resetForTesting();
    await SettingsService.getInstance();
    ReadyToWatchNotifications.debugSupported = true;
    TvDetectionService.debugSetAppleTVOverride(false);
    addTearDown(() {
      ReadyToWatchNotifications.debugSupported = null;
      TvDetectionService.debugSetAppleTVOverride(null);
    });
    const channel = MethodChannel('com.luroka/ready_to_watch_notifications');
    final messenger = tester.binding.defaultBinaryMessenger;
    final notifications = <Map<Object?, Object?>>[];
    Map<String, String>? tap;
    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'allowed':
          return true;
        case 'show':
          notifications.add(call.arguments as Map);
          return true;
        case 'takeOpenedNotification':
          final target = tap;
          tap = null;
          return target;
      }
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    final storage = await StorageService.getInstance();
    await storage.setActiveProfileId('a');
    const favorite = CatalogItem(
      source: CatalogSourceId.cinemeta,
      kind: MediaKind.movie,
      title: 'Favorite film',
      ids: CatalogItemIds(imdb: 'tt1234567'),
    );
    await storage.setCatalogFavorite('a', favorite, true);
    final navigator = GlobalKey<NavigatorState>();
    final routes = _LibraryDetailObserver();
    final requests = _OpenedRequest();
    addTearDown(requests.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<StorageService>.value(value: storage),
          Provider<CatalogLibraryMatcher>.value(value: _Matcher()..available = true),
          ChangeNotifierProvider<ActiveProfileProvider>(create: (_) => _Active()),
          ChangeNotifierProvider<HiddenLibrariesProvider>(create: (_) => _Hidden()),
          ChangeNotifierProvider<MultiServerProvider>(create: (_) => _Servers()),
          ChangeNotifierProvider<SeerrRequestsProvider>.value(value: requests),
        ],
        child: MaterialApp(
          navigatorKey: navigator,
          navigatorObservers: [routes],
          home: Stack(
            children: [
              const Scaffold(body: Text('Home')),
              FavoriteAvailabilityMonitor(profileId: 'a', navigatorKey: navigator),
              SeerrRequestNotices(messengerKey: GlobalKey<ScaffoldMessengerState>(), navigatorKey: navigator),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(notifications, isEmpty);
    expect(storage.getFavoriteAvailability('a')[favorite.identityKey]?.pendingAvailable, isTrue);

    expect(await ReadyToWatchNotifications.toggle(), isTrue);
    await tester.pumpAndSettle();
    expect(notifications.single, {
      'profile': 'a',
      'title': t.seerr.readyToWatch,
      'body': 'Favorite film\n${t.favoriteAvailability.available}',
      'destination': 'favorites',
      'favoriteKey': favorite.identityKey,
    });
    expect(storage.getFavoriteAvailability('a')[favorite.identityKey]?.pendingAvailable, isFalse);

    Future<void> tapAlert(String owner) async {
      tap = {'profile': owner, 'destination': 'favorites', 'favoriteKey': favorite.identityKey};
      ReadyToWatchNotifications.taps.value++;
      await tester.pumpAndSettle();
    }

    await tapAlert('another-profile');
    expect(routes.opened, isFalse);
    await tapAlert('a');
    expect(routes.opened, isTrue);
    expect(notifications, hasLength(1));

    final requestKey = requests.entry.key(null);
    Future<void> tapRequest(String? key) async {
      routes.opened = false;
      tap = {'profile': 'a', 'destination': 'requests', 'requestKey': ?key};
      ReadyToWatchNotifications.taps.value++;
      await tester.pumpAndSettle();
    }

    await tapRequest(requestKey);
    expect(routes.opened, isTrue);
    expect(requests.openedKeys, [requestKey]);

    await tapRequest(null);
    expect(routes.opened, isFalse);
    expect(find.byType(SeerrRequestsScreen), findsOneWidget);
    navigator.currentState!.pop();
    await tester.pumpAndSettle();

    await tapRequest('no-longer-available');
    expect(routes.opened, isFalse);
    expect(find.byType(SeerrRequestsScreen), findsOneWidget);
    expect(find.text(t.seerr.notInYourLibraries), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('clearing the last opened request closes the bell queue and hides the bell', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    tester.view.physicalSize = const Size(960, 540);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final requests = _OpenedRequest();
    addTearDown(requests.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<ActiveProfileProvider>(create: (_) => _Active()),
          ChangeNotifierProvider<HiddenLibrariesProvider>(create: (_) => _Hidden()),
          ChangeNotifierProvider<MultiServerProvider>(create: (_) => _Servers()),
          ChangeNotifierProvider<SeerrRequestsProvider>.value(value: requests),
        ],
        child: InputModeTracker(
          child: MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) {
                  final summary = tvReadyNoticeSummary(context);
                  return summary.hasReady
                      ? TextButton(
                          onPressed: () => unawaited(openTvReadyNotices(context)),
                          child: TvReadyNoticeIcon(count: summary.unread, visible: true),
                        )
                      : const SizedBox.shrink();
                },
              ),
            ),
          ),
        ),
      ),
    );
    expect(tester.widget<TvReadyNoticeIcon>(find.byType(TvReadyNoticeIcon)).count, 0);
    await tester.tap(find.byType(TvReadyNoticeIcon));
    await tester.pumpAndSettle();
    expect(find.text('Ready film'), findsOneWidget);
    expect(find.text(t.seerr.showCleared), findsNothing);
    await tester.tap(find.text(t.seerr.clearReady));
    await tester.pumpAndSettle();
    expect(find.byType(SeerrRequestsScreen), findsNothing);
    expect(find.byType(TvReadyNoticeIcon), findsNothing);
    expect(requests.cleared, isTrue);
  });

  for (final (count, watch) in [(1, false), (2, false), (1, true)]) {
    testWidgets('TV opens details from $count alerts and returns to the inbox (watch: $watch)', (tester) async {
      TvDetectionService.debugSetAppleTVOverride(true);
      addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(960, 540);
      addTearDown(tester.view.reset);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      resetSharedPreferencesForTest();
      LocaleSettings.setLocaleSync(AppLocale.en);
      final storage = await StorageService.getInstance();
      await storage.setActiveProfileId('a');
      for (var index = 0; index < count; index++) {
        await (watch ? storage.setAvailabilityWatch : storage.setCatalogFavorite)(
          'a',
          CatalogItem(
            source: CatalogSourceId.cinemeta,
            kind: MediaKind.movie,
            title: 'Favorite ${index + 1}',
            ids: CatalogItemIds(tmdb: index + 1),
          ),
          true,
        );
      }
      final active = _Active();
      final hidden = _Hidden();
      final servers = _Servers(_PlayableClient());
      final matcher = _Matcher()..available = true;
      final notices = TvFavoriteReadyNotices();
      final navigator = GlobalKey<NavigatorState>();
      final routes = _LibraryDetailObserver();
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider<StorageService>.value(value: storage),
            Provider<CatalogLibraryMatcher>.value(value: matcher),
            ChangeNotifierProvider<ActiveProfileProvider>.value(value: active),
            ChangeNotifierProvider<HiddenLibrariesProvider>.value(value: hidden),
            ChangeNotifierProvider<MultiServerProvider>.value(value: servers),
            ChangeNotifierProvider.value(value: notices),
          ],
          child: InputModeTracker(
            child: MaterialApp(
              navigatorKey: navigator,
              navigatorObservers: [routes],
              home: Stack(
                children: [
                  Scaffold(
                    body: Builder(
                      builder: (context) {
                        final summary = tvReadyNoticeSummary(context);
                        return summary.hasReady
                            ? TextButton(
                                onPressed: () => unawaited(openTvReadyNotices(context)),
                                child: TvReadyNoticeIcon(count: summary.unread, visible: true),
                              )
                            : const SizedBox.shrink();
                      },
                    ),
                  ),
                  FavoriteAvailabilityMonitor(profileId: 'a', navigatorKey: navigator),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsNothing);
      expect(tester.widget<TvReadyNoticeIcon>(find.byType(TvReadyNoticeIcon)).count, count);
      await tester.tap(find.byType(TvReadyNoticeIcon));
      await tester.pumpAndSettle();
      final selected = find.text(count == 1 ? 'Favorite 1' : 'Favorite 2');
      expect(selected, findsOneWidget);
      if (count > 1) await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(routes.opened, isTrue);
      expect(selected.hitTestable(), findsOneWidget);
      expect(FocusManager.instance.primaryFocus!.rect.contains(tester.getCenter(selected)), isTrue);
      expect(find.text(t.seerr.watchNow), findsNothing);
      await tester.tap(find.text(t.common.close).hitTestable());
      await tester.pumpAndSettle();
      expect(find.byType(TvReadyNoticeIcon), findsNothing);
      expect(storage.getFavoriteAvailability('a').values.every((state) => !state.pendingAvailable), isTrue);
      await tester.pumpWidget(const SizedBox.shrink());
      active.dispose();
      hidden.dispose();
      servers.dispose();
      notices.dispose();
    });
  }

  for (final count in [1, 3]) {
    testWidgets('$count newly available favorites produce one alert and acknowledge on close', (tester) async {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      resetSharedPreferencesForTest();
      LocaleSettings.setLocaleSync(AppLocale.en);
      final storage = await StorageService.getInstance();
      await storage.setActiveProfileId('a');
      const favorite = CatalogItem(
        source: CatalogSourceId.cinemeta,
        kind: MediaKind.movie,
        title: 'Favorite film',
        ids: CatalogItemIds(imdb: 'tt1234567'),
      );
      await storage.setCatalogFavorite('a', favorite, true);
      for (var i = 1; i < count; i++) {
        await storage.setCatalogFavorite(
          'a',
          CatalogItem(
            source: favorite.source,
            kind: favorite.kind,
            title: 'Another favorite $i',
            ids: CatalogItemIds(tmdb: i),
          ),
          true,
        );
      }
      final active = _Active();
      final hidden = _Hidden();
      final servers = _Servers();
      final matcher = _Matcher();
      final navigator = GlobalKey<NavigatorState>();
      final homeFocus = FocusNode();
      addTearDown(homeFocus.dispose);
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider<StorageService>.value(value: storage),
            Provider<CatalogLibraryMatcher>.value(value: matcher),
            ChangeNotifierProvider<ActiveProfileProvider>.value(value: active),
            ChangeNotifierProvider<HiddenLibrariesProvider>.value(value: hidden),
            ChangeNotifierProvider<MultiServerProvider>.value(value: servers),
          ],
          child: MaterialApp(
            navigatorKey: navigator,
            home: Stack(
              children: [
                Scaffold(
                  body: TextButton(autofocus: true, focusNode: homeFocus, onPressed: () {}, child: const Text('Home')),
                ),
                FavoriteAvailabilityMonitor(profileId: 'a', navigatorKey: navigator),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(t.favoriteAvailability.available), findsNothing);
      matcher.available = true;
      hidden.changed();
      await tester.pumpAndSettle();
      expect(
        find.text(count == 1 ? t.favoriteAvailability.available : t.favoriteAvailability.availableCount(count: count)),
        findsOneWidget,
      );
      expect(find.text(count == 1 ? t.mediaMenu.viewDetails : t.favoriteAvailability.viewFavorites), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(homeFocus.hasFocus, isTrue);
      hidden.changed();
      await tester.pumpAndSettle();
      expect(find.text(t.favoriteAvailability.available), findsNothing);
      expect(find.byType(AlertDialog), findsNothing);
      expect(storage.getFavoriteAvailability('a').values.where((state) => state.pendingAvailable), isEmpty);
      expect(storage.getFavoriteAvailability('a')[favorite.identityKey]?.pendingAvailable, isFalse);
      await tester.pumpWidget(const SizedBox.shrink());
      active.dispose();
      hidden.dispose();
      servers.dispose();
    });
  }
}
