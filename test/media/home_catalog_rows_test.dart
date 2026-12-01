import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/media/home_catalog_rows.dart';
import 'package:luroka/media/home_layout.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/providers/home_layout_provider.dart';
import 'package:luroka/services/catalog/catalog_source.dart';
import 'package:luroka/services/storage_service.dart';

import '../test_helpers/prefs.dart';

class _Source implements CatalogSource {
  final calls = <CatalogRowId>[];
  @override
  CatalogSourceId get id => CatalogSourceId.tmdb;
  @override
  List<CatalogRowId> get supportedRows => [CatalogRowId.trendingMovies, CatalogRowId.trendingShows];
  @override
  Future<CatalogPage> fetchRow(CatalogRowId row, {int page = 1, int limit = 25}) async {
    calls.add(row);
    return CatalogPage(
      items: [CatalogItem(source: id, kind: MediaKind.movie, title: 'Movie', ids: const CatalogItemIds(tmdb: 1))],
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('catalog rows are opt-in, persisted and fetched independently', () async {
    final source = _Source();
    final choices = homeCatalogChoices(source);
    final movie = choices.firstWhere((row) => row.id == 'home.catalog:trendingMovies');
    final imdb = choices.firstWhere((row) => row.id == 'home.catalog:imdb100');
    expect(HomeLayout().isHidden(movie), isTrue);
    final layout = HomeLayout.fromJson(HomeLayout(shown: [homeRowKey(movie)]).toJson());
    expect(layout.isHidden(movie), isFalse);
    expect(layout.isHidden(imdb), isTrue);
    final rows = await loadHomeCatalogRows(source, layout);
    expect(source.calls, [CatalogRowId.trendingMovies]);
    expect(rows.single.id, movie.id);
    expect(rows.single.items.single.title, 'Movie');
    expect(layout.arrange([imdb, movie]), [movie]);
  });

  test('selection and placement are profile scoped', () async {
    resetSharedPreferencesForTest();
    final storage = await StorageService.getInstance();
    final first = HomeLayoutProvider(storage: storage, profileId: 'catalog-a');
    final second = HomeLayoutProvider(storage: storage, profileId: 'catalog-b');
    addTearDown(first.dispose);
    addTearDown(second.dispose);
    final choices = homeCatalogChoices(_Source());
    final movie = choices.firstWhere((row) => row.id == 'home.catalog:trendingMovies');
    final imdb = choices.firstWhere((row) => row.id == 'home.catalog:imdb100');
    await first.setHidden(homeRowKey(imdb), false);
    await first.setHidden(homeRowKey(movie), false);
    await first.moveRow([movie, imdb], homeRowKey(imdb), -1);
    final restored = storage.getHomeLayout('catalog-a');
    expect(restored.arrange([movie, imdb]), [imdb, movie]);
    expect(second.layout.arrange([movie, imdb]), isEmpty);
  });
}
