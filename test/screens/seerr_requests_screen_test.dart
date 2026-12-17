import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/focus/input_mode_tracker.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/ids.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_rating.dart';
import 'package:luroka/media/media_server_client.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/models/catalog/catalog_metadata.dart';
import 'package:luroka/models/seerr/seerr_request.dart';
import 'package:luroka/providers/seerr_requests_provider.dart';
import 'package:luroka/screens/seerr_requests_screen.dart';
import 'package:luroka/services/seerr/seerr_client.dart';
import 'package:luroka/services/storage_service.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:luroka/widgets/optimized_media_image.dart';
import 'package:provider/provider.dart';

import '../test_helpers/media_items.dart';
import '../test_helpers/multi_server_fixtures.dart';
import '../test_helpers/prefs.dart';

void main() {
  testWidgets('My Requests manages local availability watches without a personal request', (tester) async {
    resetSharedPreferencesForTest();
    TvDetectionService.debugSetAppleTVOverride(true);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    final storage = await StorageService.getInstance();
    await storage.setActiveProfileId('alex');
    await storage.setAvailabilityWatch(
      'alex',
      const CatalogItem(
        source: CatalogSourceId.seerr,
        kind: MediaKind.movie,
        title: 'Subscribed movie',
        ids: CatalogItemIds(tmdb: 77),
      ),
      true,
    );
    final requests = _Requests()..entries.clear();
    addTearDown(requests.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<StorageService>.value(value: storage),
          ChangeNotifierProvider<SeerrRequestsProvider>.value(value: requests),
        ],
        child: const InputModeTracker(child: MaterialApp(home: SeerrRequestsScreen())),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(t.seerr.watchingAvailability), findsOneWidget);
    await tester.tap(find.text('Subscribed movie'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.seerr.stopWatching).last);
    await tester.pumpAndSettle();
    expect(storage.availabilityWatches('alex'), isEmpty);
    expect(find.text('Subscribed movie'), findsNothing);
  });

  for (final tv in [false, true]) {
    testWidgets('ready queue uses playable slots on ${tv ? 'TV' : 'mobile'}', (tester) async {
      TvDetectionService.debugSetAppleTVOverride(tv);
      addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = tv ? const Size(960, 540) : const Size(320, 700);
      addTearDown(tester.view.reset);
      final requests = _Requests()..addReadyMovie();
      final server = _WatchServer();
      final servers = testMultiServer(clients: [server]).provider;
      addTearDown(requests.dispose);
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: servers),
            ChangeNotifierProvider<SeerrRequestsProvider>.value(value: requests),
          ],
          child: InputModeTracker(
            child: MaterialApp(
              theme: monoTheme(MonoPalette.dark).copyWith(platform: TargetPlatform.android),
              home: const SeerrRequestsScreen(readyOnly: true),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(t.seerr.watchNow), findsNWidgets(2));
      expect(find.text(t.seerr.statusProcessing), findsNothing);
      expect(find.text('A show'), findsOneWidget);
      expect(find.text('Ready film'), findsOneWidget);
      expect(find.text('A ready film synopsis.'), findsOneWidget);
      for (final element in find.byType(OptimizedMediaImage).evaluate()) {
        final poster = element.widget as OptimizedMediaImage;
        expect(poster.width, tv ? 98 : 76);
        expect(poster.height, tv ? 147 : 114);
      }
      if (tv) {
        void expectFocus(Finder label) {
          expect(FocusManager.instance.primaryFocus!.rect.contains(tester.getCenter(label)), isTrue);
        }

        final seasonActions = find.byKey(ValueKey(requests.entries.first.key(2)));
        final mark = find.descendant(of: seasonActions, matching: find.text(t.mediaMenu.markAsWatched));
        expectFocus(find.text(t.seerr.watchNow).first);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pumpAndSettle();
        expectFocus(find.text(t.mediaMenu.viewDetails).first);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pumpAndSettle();
        expectFocus(mark);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expectFocus(find.text(t.seerr.watchNow).last);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
        await tester.pumpAndSettle();
        expectFocus(find.text(t.seerr.watchNow).first);

        server.fail = true;
        await tester.tap(mark);
        await tester.pumpAndSettle();
        expect(find.text(t.seerr.requestChangeFailed), findsOneWidget);
        expect(requests.cleared, isEmpty);
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();
        server.fail = false;
        await tester.tap(mark);
        await tester.pumpAndSettle();
        expect(server.watched, ['s2']);
        expect(find.text('A show'), findsNothing);
        expect(find.text('Ready film'), findsOneWidget);
        expectFocus(find.text(t.seerr.watchNow));

        await tester.tap(find.text(t.common.clear));
        await tester.pumpAndSettle();
        expect(find.text('Ready film'), findsNothing);
        expect(server.watched, ['s2']);
        await tester.tap(find.text(t.seerr.showCleared));
        await tester.pumpAndSettle();
        await tester.tap(find.text(t.seerr.restoreRequest).last);
        await tester.pumpAndSettle();
        await tester.tap(find.text(t.seerr.readyToWatch).last);
        await tester.pumpAndSettle();
        expect(find.text('Ready film'), findsOneWidget);
        expect(find.text('A show'), findsNothing);
      } else {
        expect(find.byType(Card), findsNWidgets(2));
        expect(find.text(t.mediaMenu.viewDetails).hitTestable(), findsNWidgets(2));
        for (final card in find.byType(Card).evaluate()) {
          expect(
            find.descendant(
              of: find.byElementPredicate((element) => element == card),
              matching: find.text(t.seerr.watchNow),
            ),
            findsOneWidget,
          );
        }
        expect(find.text('${t.discover.director}: Jane Smith'), findsOneWidget);
        expect(find.text('7.8'), findsOneWidget);
        final movieCard = find.byKey(ValueKey(requests.entries.last.key(null)));
        await tester.tap(find.descendant(of: movieCard, matching: find.byTooltip(t.common.options)));
        await tester.pumpAndSettle();
        await tester.tap(find.text(t.common.clear));
        await tester.pumpAndSettle();
        expect(find.text('Ready film'), findsNothing);
        expect(find.text('A show'), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
    });
  }

  for (final tv in [false, true]) {
    testWidgets('My Requests groups exact episodes and preserves actions on ${tv ? 'TV' : 'mobile'}', (tester) async {
      TvDetectionService.debugSetAppleTVOverride(tv);
      addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = tv ? const Size(960, 540) : const Size(320, 700);
      addTearDown(tester.view.reset);
      final requests = _Requests()..addExactRequest();
      addTearDown(requests.dispose);
      await tester.pumpWidget(
        ChangeNotifierProvider<SeerrRequestsProvider>.value(
          value: requests,
          child: InputModeTracker(
            child: MaterialApp(
              theme: monoTheme(MonoPalette.dark).copyWith(platform: TargetPlatform.android),
              home: const SeerrRequestsScreen(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final scroll = find.byType(CustomScrollView).first;
      final show = find.byKey(const ValueKey(1));
      expect(find.descendant(of: show, matching: find.text(t.seerr.watchNow)), findsOneWidget);
      expect(find.text(t.common.seasonNumber(number: 2)), findsOneWidget);
      expect(find.text(t.common.seasonNumber(number: 3)), findsOneWidget);
      expect(find.text(t.seerr.statusProcessing), findsWidgets);
      final poster = tester.widget<OptimizedMediaImage>(
        find.descendant(of: show, matching: find.byType(OptimizedMediaImage)),
      );
      expect(poster.width, tv ? 98 : 76);
      expect(poster.height, tv ? 147 : 114);
      if (tv) {
        final details = find.descendant(of: show, matching: find.text(t.mediaMenu.viewDetails));
        expect(FocusManager.instance.primaryFocus!.rect.contains(tester.getCenter(details)), isTrue);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expect(
          FocusManager.instance.primaryFocus!.rect.contains(tester.getCenter(find.text(t.seerr.watchNow).first)),
          isTrue,
        );
      }

      final exact = find.byKey(const ValueKey(6));
      expect(
        find.descendant(of: exact, matching: find.text(t.seerr.seasonEpisode(season: 4, episode: 2))),
        findsOneWidget,
      );
      expect(
        find.descendant(of: exact, matching: find.text(t.seerr.seasonEpisode(season: 4, episode: 5))),
        findsOneWidget,
      );
      expect(find.descendant(of: exact, matching: find.text(t.seerr.watchNow)), findsOneWidget);
      expect(find.descendant(of: exact, matching: find.text(t.seerr.statusProcessing)), findsOneWidget);
      expect(find.descendant(of: exact, matching: find.text('4K')), findsOneWidget);
      expect(find.descendant(of: exact, matching: find.text(t.seerr.archiveRequest)), findsNothing);
      final pending = find.byKey(const ValueKey(2));
      final cancel = find.text(t.seerr.cancelRequest);
      Future<void> startCancellation() async {
        await tester.scrollUntilVisible(
          pending,
          140,
          scrollable: find.descendant(of: scroll, matching: find.byType(Scrollable)).first,
        );
        await tester.pumpAndSettle();
        if (!tv) {
          await tester.tap(find.descendant(of: pending, matching: find.byTooltip(t.common.options)));
          await tester.pumpAndSettle();
        }
        await tester.ensureVisible(cancel);
        await tester.pumpAndSettle();
        await tester.tap(cancel);
        await tester.pumpAndSettle();
      }

      await startCancellation();
      expect(requests.actions, isEmpty);
      await tester.tap(find.text(t.common.cancel));
      await tester.pumpAndSettle();
      expect(requests.actions, isEmpty);
      await startCancellation();
      await tester.tap(find.widgetWithText(FilledButton, t.seerr.cancelRequest));
      await tester.pumpAndSettle();
      expect(requests.actions, [SeerrRequestAction.cancel]);

      final declined = find.byKey(const ValueKey(3));
      await tester.scrollUntilVisible(
        declined,
        150,
        scrollable: find.descendant(of: scroll, matching: find.byType(Scrollable)).first,
      );
      await tester.pumpAndSettle();
      expect(find.text(t.seerr.requestDeclined), findsOneWidget);
      if (!tv) {
        await tester.tap(find.descendant(of: declined, matching: find.byTooltip(t.common.options)));
        await tester.pumpAndSettle();
      }
      final archive = find.text(t.seerr.archiveRequest);
      await tester.ensureVisible(archive);
      await tester.pumpAndSettle();
      await tester.tap(archive);
      await tester.pumpAndSettle();
      expect(requests.archived, {3});
      if (!tv) {
        await tester.tap(find.byTooltip(t.common.options).first);
        await tester.pumpAndSettle();
      }
      await tester.tap(find.text(t.seerr.showArchived));
      await tester.pumpAndSettle();
      expect(find.text(t.seerr.requestDeclined), findsOneWidget);
      if (!tv) {
        await tester.tap(find.descendant(of: declined, matching: find.byTooltip(t.common.options)));
        await tester.pumpAndSettle();
      }
      await tester.tap(find.text(t.seerr.restoreRequest));
      await tester.pumpAndSettle();
      expect(requests.archived, isEmpty);
      expect(tester.takeException(), isNull);
    });
  }
}

class _Requests extends ChangeNotifier implements SeerrRequestsProvider {
  @override
  String get profileId => 'alex';
  final actions = <SeerrRequestAction>[];
  final cleared = <String>{};
  final archived = <int>{};
  final episode = testMediaItem(id: 'ep', kind: MediaKind.episode, title: 'The episode');

  @override
  bool get connected => true;
  @override
  Object get connection => this;
  @override
  bool get loading => false;
  @override
  bool get updating => false;
  @override
  bool get failed => false;
  @override
  bool canPlay(RequestPlayback target) => true;
  @override
  bool isArchived(SeerrRequestEntry entry) => archived.contains(entry.request.id);
  @override
  bool isReadyCleared(SeerrRequestEntry entry, int? season, [int? episode]) =>
      cleared.contains(entry.key(season, episode));
  @override
  Future<void> setReadyCleared(ReadyRequest row, {required bool cleared}) async {
    final key = row.entry.key(row.season, row.episode);
    if (cleared) {
      this.cleared.add(key);
    } else {
      this.cleared.remove(key);
    }
    notifyListeners();
  }

  @override
  bool canArchive(SeerrRequestEntry entry) => entry.request.id == 3;
  @override
  Future<void> setArchived(SeerrRequestEntry entry, bool value) async {
    if (value) {
      archived.add(entry.request.id);
    } else {
      archived.remove(entry.request.id);
    }
    notifyListeners();
  }

  @override
  Uri? webPage(SeerrRequestEntry? entry) => null;
  @override
  Future<void> refresh() async {}

  @override
  late final entries = [
    SeerrRequestEntry(
      const SeerrRequest(id: 1, status: SeerrRequestStatus.approved),
      const CatalogItem(
        source: CatalogSourceId.seerr,
        kind: MediaKind.show,
        title: 'A show',
        ids: CatalogItemIds(tmdb: 1),
      ),
      RequestProgress.partiallyAvailable,
      {2: (item: episode, libraryTitle: episode, versionIndex: null, versionId: null)},
      seasons: const {2: RequestProgress.availableInSeerr, 3: RequestProgress.processing},
      playableSeasons: {2: testMediaItem(id: 's2', kind: MediaKind.season, serverId: 'server')},
    ),
    for (final (id, progress, status) in [
      (2, RequestProgress.pending, SeerrRequestStatus.pending),
      (3, RequestProgress.declined, SeerrRequestStatus.declined),
      (4, RequestProgress.failed, SeerrRequestStatus.failed),
    ])
      SeerrRequestEntry(
        SeerrRequest(id: id, status: status),
        CatalogItem(
          source: CatalogSourceId.seerr,
          kind: MediaKind.movie,
          title: 'Film $id',
          ids: CatalogItemIds(tmdb: id),
        ),
        progress,
        const {},
      ),
  ];

  void addReadyMovie() {
    final movie = testMediaItem(id: 'ready', kind: MediaKind.movie, title: 'Ready film');
    entries.add(
      SeerrRequestEntry(
        const SeerrRequest(id: 5, status: SeerrRequestStatus.approved),
        const CatalogItem(
          source: CatalogSourceId.seerr,
          kind: MediaKind.movie,
          title: 'Ready film',
          ids: CatalogItemIds(tmdb: 5),
          overview: 'A ready film synopsis.',
          credits: [CatalogCredit(name: 'Jane Smith', role: CatalogCreditRole.director)],
          ratings: [MediaRatingSource(source: 'imdb', value: 7.8)],
        ),
        RequestProgress.availableInSeerr,
        {null: (item: movie, libraryTitle: movie, versionIndex: null, versionId: null)},
      ),
    );
  }

  void addExactRequest() {
    entries.insert(
      1,
      SeerrRequestEntry(
        const SeerrRequest(
          id: 6,
          status: SeerrRequestStatus.approved,
          is4k: true,
          seasons: [
            SeerrRequestSeason(seasonNumber: 4, episodeNumbers: [2, 5]),
          ],
        ),
        const CatalogItem(
          source: CatalogSourceId.seerr,
          kind: MediaKind.show,
          title: 'Mixed availability',
          ids: CatalogItemIds(tmdb: 6),
        ),
        RequestProgress.processing,
        const {},
        seasons: const {4: RequestProgress.processing},
        episodePlayback: {
          (season: 4, episode: 2): (item: episode, libraryTitle: episode, versionIndex: 1, versionId: '4k'),
        },
      ),
    );
  }

  @override
  bool allows(SeerrRequestEntry entry, SeerrRequestAction action) =>
      entry.request.id == 2 && action == SeerrRequestAction.cancel;

  @override
  Future<void> manage(SeerrRequestEntry entry, SeerrRequestAction action, {List<int> seasons = const []}) async {
    actions.add(action);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _WatchServer implements MediaServerClient {
  final watched = <String>[];
  bool fail = false;

  @override
  ServerId get serverId => ServerId('server');
  @override
  Future<void> markWatched(MediaItem item) async {
    if (fail) throw StateError('Cannot mark watched');
    watched.add(item.id);
  }

  @override
  void close() {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
