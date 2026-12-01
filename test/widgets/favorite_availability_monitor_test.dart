import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/ids.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_server_client.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/profiles/active_profile_provider.dart';
import 'package:luroka/providers/hidden_libraries_provider.dart';
import 'package:luroka/providers/multi_server_provider.dart';
import 'package:luroka/services/catalog/catalog_library_matcher.dart';
import 'package:luroka/services/data_aggregation_service.dart';
import 'package:luroka/services/storage_service.dart';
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
  void changed() => notifyListeners();
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Servers extends ChangeNotifier implements MultiServerProvider {
  @override
  List<String> get onlineServerIds => ['server'];
  @override
  MediaServerClient? getClientForServer(ServerId id) => null;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Matcher extends Fake implements CatalogLibraryMatcher {
  bool available = false;
  @override
  void invalidateTitle(CatalogItem item) {}
  @override
  Future<LibraryLookupResult> match(CatalogItem item) async => (
    items: available ? [testMediaItem(id: 'movie', kind: MediaKind.movie, serverId: 'server')] : <MediaItem>[],
    succeededServerIds: {'server'},
    cancelledServerIds: <String>{},
    failedServerIds: <String>{},
    unqueriedServerIds: <String>{},
  );
}

void main() {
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
