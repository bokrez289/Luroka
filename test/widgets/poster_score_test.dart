import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/media/media_item.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/media/media_rating.dart';
import 'package:luroka/media/media_server_client.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/providers/catalog_sources_provider.dart';
import 'package:luroka/screens/libraries/tv_library_posters.dart';
import 'package:provider/provider.dart';

class _Server extends Fake implements MediaServerClient {
  final detail = Completer<MediaItem>();
  int requests = 0;

  @override
  Future<MediaItem?> fetchItem(String id) {
    requests++;
    return detail.future;
  }
}

class _Catalog extends CatalogSourcesProvider {
  final imdb = Completer<List<MediaRatingSource>>();

  @override
  Future<List<MediaRatingSource>> imdbRatingsForCatalogItem(CatalogItem item) => imdb.future;
}

void main() {
  testWidgets('a mounted poster publishes the server score before IMDb and drops replies after a source change', (
    tester,
  ) async {
    final catalog = _Catalog();
    addTearDown(catalog.dispose);
    final first = _Server();
    final second = _Server();
    const movie = MediaItem.jellyfin(id: '1', serverId: 's', kind: MediaKind.movie, title: 'Movie');
    Future<void> mount(_Server server, MediaItem item, {bool active = true}) => tester.pumpWidget(
      ChangeNotifierProvider<CatalogSourcesProvider>.value(
        value: catalog,
        child: Provider<PosterClientResolver>.value(
          value: (_) => server,
          child: TickerMode(
            enabled: active,
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: PosterScore(item: item, builder: (score) => Text('${score?.value}')),
            ),
          ),
        ),
      ),
    );
    await mount(first, movie, active: false);
    await tester.pump(const Duration(milliseconds: 200));
    expect(first.requests, 0);
    await mount(first, movie);
    await tester.pump(const Duration(milliseconds: 110));
    expect(first.requests, 1);
    first.detail.complete(
      movie.copyWith(
        rating: 7.1,
        raw: {
          'ProviderIds': {'Imdb': 'tt1234567'},
        },
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('7.1'), findsOneWidget);
    await mount(second, movie.copyWith(rating: 8.2));
    expect(find.text('8.2'), findsOneWidget);
    catalog.imdb.complete(const [MediaRatingSource(source: 'imdb', value: 9.0)]);
    await tester.pump(const Duration(milliseconds: 150));
    expect(find.text('8.2'), findsOneWidget);
    expect(second.requests, 0);
  });
}
