import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/media/media_kind.dart';
import 'package:luroka/models/catalog/catalog_item.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/services/storage_service.dart';
import 'package:luroka/widgets/catalog_context_menu.dart';

import '../test_helpers/prefs.dart';
import '../test_helpers/theme.dart';

void main() {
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
