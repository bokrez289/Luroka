import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/focus/input_mode_tracker.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/providers/theme_provider.dart';
import 'package:luroka/screens/settings/custom_theme_editor_screen.dart';
import 'package:luroka/screens/settings/theme_settings_screen.dart';
import 'package:luroka/services/settings_service.dart' as settings;
import 'package:luroka/services/supporter/supporter_mode.dart';
import 'package:luroka/services/supporter/supporter_service.dart';
import 'package:luroka/theme/mono_theme.dart';
import 'package:luroka/utils/platform_detector.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

import '../../test_helpers/prefs.dart';

class _Harness {
  _Harness(this.supporter, this.theme);
  final SupporterService supporter;
  final ThemeProvider theme;
  int sheetOpened = 0;
  settings.ThemeMode get stored => settings.SettingsService.instance.read(settings.SettingsService.themeMode);
}

Finder _tile(settings.ThemeMode mode) => find.byKey(ValueKey(mode));
bool _checked(settings.ThemeMode mode) => find
    .descendant(of: _tile(mode), matching: find.byIcon(Symbols.radio_button_checked_rounded))
    .evaluate().isNotEmpty;

settings.ThemeMode? _focusedTile() {
  settings.ThemeMode? found;
  FocusManager.instance.primaryFocus?.context?.visitAncestorElements((element) {
    final key = element.widget.key;
    if (key is ValueKey<settings.ThemeMode>) found = key.value;
    return found == null;
  });
  return found;
}

Future<_Harness> _mount(WidgetTester tester, SupporterAvailability availability,
    {bool buy = false, bool keyboard = false, bool mobile = false}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = mobile ? const Size(390, 844) : const Size(960, 540);
  addTearDown(tester.view.reset);
  final supporter = SupporterService.forTesting(availability: availability);
  final theme = ThemeProvider(supporter: supporter);
  addTearDown(supporter.dispose);
  addTearDown(theme.dispose);
  final harness = _Harness(supporter, theme);
  Future<void> openSheet(BuildContext context) async {
    harness.sheetOpened++;
    if (buy) {
      await settings.SettingsService.instance.write(settings.SettingsService.supporterEntitlementCached, true);
      await supporter.init();
    }
  }
  final navigator = GlobalKey<NavigatorState>();
  Widget picker() => ThemeSettingsScreen(openSupporterSheet: openSheet);
  await tester.pumpWidget(InputModeTracker(child: MultiProvider(providers: [
    ChangeNotifierProvider<SupporterService>.value(value: supporter),
    ChangeNotifierProvider<ThemeProvider>.value(value: theme),
  ], child: Consumer<ThemeProvider>(builder: (_, provider, _) => MaterialApp(
    navigatorKey: navigator,
    theme: provider.lightTheme.copyWith(platform: mobile ? TargetPlatform.android : TargetPlatform.linux),
    darkTheme: provider.darkTheme.copyWith(platform: mobile ? TargetPlatform.android : TargetPlatform.linux),
    themeMode: provider.materialThemeMode,
    home: keyboard ? const Scaffold(body: Text('launcher')) : picker(),
  )))));
  await tester.pumpAndSettle();
  if (keyboard) {
    InputModeTracker.reportNonPointerInput();
    await tester.pump();
    unawaited(navigator.currentState!.push(MaterialPageRoute<void>(builder: (_) => picker())));
    await tester.pumpAndSettle();
  }
  return harness;
}

Future<void> _tapVisible(WidgetTester tester, Finder finder) async {
  if (finder.evaluate().isEmpty && find.byKey(const ValueKey('mobile-theme-choices')).evaluate().isNotEmpty) {
    await tester.scrollUntilVisible(finder, 300, scrollable: find.descendant(
      of: find.byKey(const ValueKey('mobile-theme-choices')), matching: find.byType(Scrollable)).first);
    await tester.pumpAndSettle();
  }
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  setUp(() async {
    resetSharedPreferencesForTest();
    settings.SettingsService.resetForTesting();
    final service = await settings.SettingsService.getInstance();
    await service.write(settings.SettingsService.themeMode, settings.ThemeMode.lurokaCoral);
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  testWidgets('only the eight current presets are offered on one page', (tester) async {
    await _mount(tester, SupporterAvailability.hidden);
    for (final mode in settings.ThemeMode.values) {
      expect(_tile(mode), settings.ThemeMode.presets.contains(mode) ? findsOneWidget : findsNothing, reason: mode.name);
    }
    expect(_checked(settings.ThemeMode.lurokaCoral), isTrue);
    expect(find.byKey(const ValueKey('more-themes')), findsNothing);
  });

  testWidgets('theme changes apply immediately and survive navigation back', (tester) async {
    final harness = await _mount(tester, SupporterAvailability.hidden, keyboard: true);
    await _tapVisible(tester, _tile(settings.ThemeMode.lurokaPatina));
    expect(harness.stored, settings.ThemeMode.lurokaPatina);
    expect(harness.theme.activePalette, MonoPalette.lurokaPatina);
    expect(_checked(settings.ThemeMode.lurokaPatina), isTrue);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(harness.theme.activePalette, MonoPalette.lurokaPatina);
    expect(find.text('launcher'), findsOneWidget);
  });

  testWidgets('Graphite and Frost keep the original theme IDs and remain free', (tester) async {
    final harness = await _mount(tester, SupporterAvailability.hidden);
    expect(find.text('Graphite'), findsOneWidget);
    expect(find.text('Frost'), findsOneWidget);
    expect(find.text('Electric'), findsOneWidget);
    expect(find.text('OLED'), findsOneWidget);
    for (final mode in [settings.ThemeMode.dark, settings.ThemeMode.light]) {
      await _tapVisible(tester, _tile(mode));
      expect(harness.stored, mode);
      expect(harness.theme.activePalette, ThemeProvider.paletteFor(mode));
      expect(_checked(mode), isTrue);
    }
    expect(harness.sheetOpened, 0);
  });

  testWidgets('locked theme is marked and a purchase applies it', (tester) async {
    await settings.SettingsService.instance.write(settings.SettingsService.customThemePalette, MonoPalette.plum);
    final harness = await _mount(tester, SupporterAvailability.purchasable, buy: true);
    expect(find.descendant(of: _tile(settings.ThemeMode.custom), matching: find.byIcon(Symbols.lock_rounded)), findsOneWidget);
    await _tapVisible(tester, _tile(settings.ThemeMode.custom));
    expect(harness.sheetOpened, 1);
    expect(harness.stored, settings.ThemeMode.custom);
    expect(harness.theme.activePalette, MonoPalette.plum);
    expect(_checked(settings.ThemeMode.custom), isTrue);
    expect(find.byIcon(Symbols.lock_rounded), findsNothing);
  });

  testWidgets('declining unlock preserves the old theme and custom editor is protected', (tester) async {
    final harness = await _mount(tester, SupporterAvailability.purchasable);
    await _tapVisible(tester, _tile(settings.ThemeMode.custom));
    expect(harness.stored, settings.ThemeMode.lurokaCoral);
    await _tapVisible(tester, find.byKey(const ValueKey('theme_edit_custom')));
    expect(harness.sheetOpened, 2);
    expect(find.byType(CustomThemeEditorScreen), findsNothing);
  });

  testWidgets('saved locked theme remains saved and is identified in the picker', (tester) async {
    await settings.SettingsService.instance.write(settings.SettingsService.customThemePalette, MonoPalette.plum);
    await settings.SettingsService.instance.write(settings.SettingsService.themeMode, settings.ThemeMode.custom);
    final harness = await _mount(tester, SupporterAvailability.purchasable);
    expect(harness.theme.themeMode, settings.ThemeMode.lurokaElectric);
    expect(harness.stored, settings.ThemeMode.custom);
    expect(find.descendant(of: _tile(settings.ThemeMode.custom), matching: find.text(t.themeEditor.savedLocked)), findsOneWidget);
  });

  testWidgets('custom editor starts from the active or saved palette', (tester) async {
    final harness = await _mount(tester, SupporterAvailability.free);
    await _tapVisible(tester, _tile(settings.ThemeMode.custom));
    expect(tester.widget<CustomThemeEditorScreen>(find.byType(CustomThemeEditorScreen)).initialPalette, MonoPalette.lurokaCoral);
    expect(harness.stored, settings.ThemeMode.lurokaCoral);
    await tester.pageBack();
    await tester.pumpAndSettle();
    final saved = MonoPalette.forest.withColor(MonoPaletteSlot.accent, const Color(0xFFFF00AA));
    await settings.SettingsService.instance.write(settings.SettingsService.customThemePalette, saved);
    await tester.pumpAndSettle();
    await _tapVisible(tester, find.byKey(const ValueKey('theme_edit_custom')));
    expect(tester.widget<CustomThemeEditorScreen>(find.byType(CustomThemeEditorScreen)).initialPalette, saved);
  });

  testWidgets('TV remote lands on the replacement for a retired theme', (tester) async {
    TvDetectionService.debugSetAppleTVOverride(true);
    addTearDown(() => TvDetectionService.debugSetAppleTVOverride(null));
    await settings.SettingsService.instance.write(settings.SettingsService.themeMode, settings.ThemeMode.lurokaNocturne);
    final harness = await _mount(tester, SupporterAvailability.free, keyboard: true);
    expect(harness.theme.themeMode, settings.ThemeMode.dark);
    expect(harness.stored, settings.ThemeMode.lurokaNocturne);
    expect(_focusedTile(), settings.ThemeMode.dark);
    expect(_checked(settings.ThemeMode.dark), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(harness.stored, settings.ThemeMode.lurokaCoral);
  });

  testWidgets('mobile marks a locked saved theme and updates its live preview', (tester) async {
    await settings.SettingsService.instance.write(settings.SettingsService.customThemePalette, MonoPalette.plum);
    await settings.SettingsService.instance.write(settings.SettingsService.themeMode, settings.ThemeMode.custom);
    final harness = await _mount(tester, SupporterAvailability.purchasable, buy: true, mobile: true);
    final tile = _tile(settings.ThemeMode.custom);
    await tester.scrollUntilVisible(tile, 300, scrollable: find.descendant(
      of: find.byKey(const ValueKey('mobile-theme-choices')), matching: find.byType(Scrollable)).first);
    await tester.pumpAndSettle();
    expect(find.descendant(of: tile, matching: find.byIcon(Symbols.lock_rounded)), findsOneWidget);
    expect(find.descendant(of: tile, matching: find.text(t.themeEditor.savedLocked)), findsOneWidget);
    await _tapVisible(tester, tile);
    expect(harness.sheetOpened, 1);
    expect(harness.theme.activePalette, MonoPalette.plum);
    expect(find.descendant(of: tile, matching: find.byIcon(Symbols.lock_rounded)), findsNothing);
    final preview = tester.widget<DecoratedBox>(find.byKey(const ValueKey('mobile-mini-home-preview')));
    expect((preview.decoration as BoxDecoration).color, MonoPalette.plum.bg);
    expect(tester.takeException(), isNull);
  });
}
