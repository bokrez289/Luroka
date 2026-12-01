import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/services/base_shared_preferences_service.dart';
import 'package:luroka/services/storage_service.dart';

import '../test_helpers/prefs.dart';

void main() {
  setUp(resetSharedPreferencesForTest);

  test('catalog favorites survive restart, remain profile scoped and distinguish movie from show', () async {
    final storage = await StorageService.getInstance();
    const movie = CatalogItem(source: CatalogSourceId.tmdb, kind: MediaKind.movie, title: 'Movie', ids: CatalogItemIds(tmdb: 42));
    const show = CatalogItem(source: CatalogSourceId.tmdb, kind: MediaKind.show, title: 'Show', ids: CatalogItemIds(tmdb: 42));
    await Future.wait([
      storage.setCatalogFavorite('a', movie, true),
      storage.setCatalogFavorite('a', show, true),
    ]);
    expect(storage.getCatalogFavorites('b'), isEmpty);
    BaseSharedPreferencesService.resetForTesting();
    final restarted = await StorageService.getInstance();
    expect(restarted.getCatalogFavorites('a').map((item) => item.title), ['Movie', 'Show']);
    await restarted.setCatalogFavorite('a', movie, false);
    expect(restarted.getCatalogFavorites('a').single.title, 'Show');
  });

  test('invalid stored data is not overwritten by a favorite update', () async {
    final storage = await StorageService.getInstance();
    const key = 'user_a_catalog_favorites_v1';
    await storage.prefs.setString(key, '{"future":true}');
    const item = CatalogItem(source: CatalogSourceId.tmdb, kind: MediaKind.movie, title: 'Movie', ids: CatalogItemIds(tmdb: 1));
    await expectLater(storage.setCatalogFavorite('a', item, true), throwsFormatException);
    expect(storage.prefs.getString(key), '{"future":true}');
  });

  test('profile cleanup deletes only that profile’s favorites', () async {
    final storage = await StorageService.getInstance();
    const item = CatalogItem(source: CatalogSourceId.tmdb, kind: MediaKind.movie, title: 'Movie', ids: CatalogItemIds(tmdb: 1));
    await storage.setCatalogFavorite('a', item, true);
    await storage.setCatalogFavorite('b', item, true);
    await storage.clearUserScopedPreferencesForProfile('a');
    expect(storage.getCatalogFavorites('a'), isEmpty);
    expect(storage.getCatalogFavorites('b'), hasLength(1));
  });

  test('Cinemeta IMDb and Seerr TMDb favorites remain independent and match enriched IDs', () async {
    final storage = await StorageService.getInstance();
    const cinemeta = CatalogItem(source: CatalogSourceId.cinemeta, kind: MediaKind.movie, title: 'Movie',
      ids: CatalogItemIds(imdb: 'tt1234567'));
    const seerr = CatalogItem(source: CatalogSourceId.seerr, kind: MediaKind.show, title: 'Show',
      ids: CatalogItemIds(tmdb: 42));
    const enriched = CatalogItem(source: CatalogSourceId.tmdb, kind: MediaKind.movie, title: 'Movie',
      ids: CatalogItemIds(imdb: 'tt1234567', tmdb: 123));
    await storage.setCatalogFavorite('a', cinemeta, true);
    await storage.setCatalogFavorite('a', seerr, true);
    expect(storage.getCatalogFavorites('a'), hasLength(2));
    await storage.setCatalogFavorite('a', enriched, false);
    expect(storage.getCatalogFavorites('a').single.title, 'Show');
    expect(storage.getCatalogFavorites('b'), isEmpty);
  });
}
