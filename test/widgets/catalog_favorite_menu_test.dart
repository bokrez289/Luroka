import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/screens/trailer_player_screen.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/services/storage_service.dart';
import 'package:luroka/widgets/catalog_context_menu.dart';

import '../test_helpers/prefs.dart';
import '../test_helpers/theme.dart';

void main() {
  testWidgets('catalog trailer opens the in-app player with alternate videos', (tester) async {
    const channel = MethodChannel('com.luroka/trailers');
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    final attempted = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'resolve') throw PlatformException(code: 'unavailable');
      if (call.method == 'openEmbedded') attempted.add(call.arguments['key'] as String);
      return false;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    resetSharedPreferencesForTest();
    await SettingsService.getInstance();
    LocaleSettings.setLocaleSync(AppLocale.en);
    const item = CatalogItem(
      source: CatalogSourceId.seerr,
      kind: MediaKind.movie,
      title: 'Catalog film',
      ids: CatalogItemIds(tmdb: 42),
      trailerUrl: 'https://youtu.be/abcdefghijk',
      alternateTrailerUrls: ['https://youtu.be/12345678901'],
    );
    await tester.pumpWidget(TranslationProvider(
      child: MaterialApp(
        theme: ThemeData(extensions: const [testMonoTokens]),
        home: Scaffold(body: Builder(builder: (context) => TextButton(
          onPressed: () => showCatalogItemMenu(context, item),
          child: const Text('Open menu'),
        ))),
      ),
    ));
    await tester.tap(find.text('Open menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.explore.detail.watchTrailer));
    await tester.pumpAndSettle();
    final player = tester.widget<TrailerPlayerScreen>(find.byType(TrailerPlayerScreen));
    expect(player.url, item.trailerUrl);
    expect(player.alternatives, item.alternateTrailerUrls);
    expect(attempted, ['abcdefghijk', '12345678901']);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  for (final source in [CatalogSourceId.tmdb, CatalogSourceId.cinemeta, CatalogSourceId.seerr]) {
  testWidgets('$source card menu saves and removes a profile favorite', (tester) async {
    resetSharedPreferencesForTest();
    await SettingsService.getInstance();
    final storage = await StorageService.getInstance();
    await storage.setActiveProfileId('home-profile');
    LocaleSettings.setLocaleSync(AppLocale.en);
    final item = CatalogItem(
      source: source,
      kind: MediaKind.movie,
      title: 'Home catalog title',
      ids: source == CatalogSourceId.cinemeta ? const CatalogItemIds(imdb: 'tt1234567') : const CatalogItemIds(tmdb: 42),
    );
    await tester.pumpWidget(TranslationProvider(
      child: MaterialApp(theme: ThemeData(extensions: const [testMonoTokens]), home: Scaffold(body: Builder(
        builder: (context) => TextButton(
          onPressed: () => showCatalogItemMenu(context, item),
          child: const Text('Open menu'),
        ),
      ))),
    ));
    await tester.tap(find.text('Open menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.rateSheet.addFavorite));
    await tester.pumpAndSettle();
    expect(storage.getCatalogFavorites('home-profile').single.title, item.title);
    await tester.tap(find.text('Open menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.rateSheet.removeFavorite));
    await tester.pumpAndSettle();
    expect(storage.getCatalogFavorites('home-profile'), isEmpty);
  });
  }
}
