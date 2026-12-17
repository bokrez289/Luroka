import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/focus/input_mode_tracker.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/profiles/active_profile_provider.dart';
import 'package:luroka/providers/catalog_sources_provider.dart';
import 'package:luroka/screens/settings/tmdb_settings_screen.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:provider/provider.dart';

class _AdultProfile extends ChangeNotifier implements ActiveProfileProvider {
  @override
  String get activeId => 'owner';

  @override
  bool get isBinding => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Catalog extends CatalogSourcesProvider {
  _Catalog() : super(enablePublicCatalog: false);

  String? submitted;

  @override
  Future<void> connectTmdb(String credential) async {
    submitted = credential;
    throw StateError('Test rejection');
  }
}

void main() {
  for (final size in [const Size(960, 540), const Size(390, 844), const Size(768, 1024), const Size(1024, 768)]) {
    final tv = size == const Size(960, 540);
    final tablet = size.shortestSide >= 600;
    testWidgets('Discovery setup positions the form and submits only a nonblank key at $size', (tester) async {
      TvDetectionService.debugSetAppleTVOverride(tv);
      addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
      final catalog = _Catalog();
      addTearDown(catalog.dispose);
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<CatalogSourcesProvider>.value(value: catalog),
            ChangeNotifierProvider<ActiveProfileProvider>(create: (_) => _AdultProfile()),
          ],
          child: InputModeTracker(
            child: MaterialApp(
              theme: monoTheme(tv ? MonoPalette.lurokaAmethyst : MonoPalette.light).copyWith(
                platform: tablet ? TargetPlatform.iOS : null,
              ),
              home: const TmdbSettingsScreen(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final field = find.byType(TextField);
      final phoneSetup = find.widgetWithText(FilledButton, t.auth.setUpWithPhone);
      final connect = find.widgetWithText(FilledButton, t.lurokaDiscovery.connect);
      final header = find.byKey(const ValueKey('integration_header_tmdb'));
      expect(find.text(t.lurokaDiscovery.setupIntro), findsOneWidget);
      if (tv) {
        expect(tester.getSize(header).width, 620);
        expect(tester.getTopLeft(header).dx, 40);
        expect(find.text(t.lurokaDiscovery.attribution), findsOneWidget);
        expect(field, findsNothing);
        expect(phoneSetup, findsOneWidget);
        expect(FocusManager.instance.primaryFocus!.rect.contains(tester.getCenter(phoneSetup)), isTrue);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
        await tester.pumpAndSettle();
      } else {
        expect(phoneSetup, findsNothing);
        if (tablet) {
          expect(tester.getCenter(header).dx, closeTo(size.width / 2, 1));
          expect(tester.getTopLeft(field).dx, closeTo(tester.getTopLeft(header).dx, 1));
        }
      }

      expect(tester.widget<TextField>(field).obscureText, isTrue);
      expect(tester.widget<FilledButton>(connect).onPressed, isNull);
      if (tv) {
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
        await tester.pumpAndSettle();
      }
      await tester.enterText(field, '  ');
      await tester.pumpAndSettle();
      expect(tester.widget<FilledButton>(connect).onPressed, isNull);
      await tester.enterText(field, '  test-key  ');
      await tester.pumpAndSettle();
      expect(tester.widget<FilledButton>(connect).onPressed, isNotNull);
      if (tv) {
        await tester.testTextInput.receiveAction(TextInputAction.done);
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
      } else {
        await tester.ensureVisible(connect);
        await tester.tap(connect);
      }
      await tester.pumpAndSettle();
      expect(catalog.submitted, 'test-key');
      expect(find.text(t.lurokaDiscovery.invalidKey), findsOneWidget);
    });
  }
}
