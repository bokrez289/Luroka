import 'package:flutter/material.dart' show Brightness;
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/providers/theme_provider.dart';
import 'package:luroka/services/settings_service.dart';
import 'package:luroka/theme/mono_theme.dart';
import '../test_helpers/prefs.dart';

void main() {
  setUp(resetSharedPreferencesForTest);
  test('eight distinct presets, five night and three daylight, with a dark default', () async {
    final service = await SettingsService.getInstance();
    expect(ThemeMode.cinemaDark, hasLength(5));
    expect(ThemeMode.cinemaLight, hasLength(3));
    expect(ThemeMode.presets.map((m) => ThemeProvider.paletteFor(m)!.accent).toSet(), hasLength(8));
    expect(service.read(SettingsService.themeMode), ThemeMode.lurokaElectric);
    expect(ThemeMode.cinemaDark, containsAll([ThemeMode.lurokaElectric, ThemeMode.oled]));
    expect(ThemeProvider.paletteFor(ThemeMode.oled)!.bg.computeLuminance(), 0);
  });

  test('older free presets keep their brightness and remain intact in storage', () async {
    final service = await SettingsService.getInstance();
    for (final mode in ThemeMode.values) {
      if (mode == ThemeMode.system || mode.isSupporterPerk || ThemeMode.presets.contains(mode)) continue;
      await service.write(SettingsService.themeMode, mode);
      final choice = ThemeProvider.resolveStored(service, unlocked: false);
      expect(ThemeMode.presets, contains(choice.mode), reason: mode.name);
      expect(choice.palette!.brightness, ThemeProvider.paletteFor(mode)!.brightness, reason: mode.name);
      expect(service.read(SettingsService.themeMode), mode);
    }
  });

  for (final mode in ThemeMode.cinemaDark) {
    test('${mode.name} persists and has readable TV text and controls', () async {
      final settings = await SettingsService.getInstance();
      await settings.write(SettingsService.themeMode, mode);
      expect(settings.read(SettingsService.themeMode), mode);
      expect(ThemeProvider.paletteFor(mode)!.brightness, Brightness.dark);
      expect(mode.isSupporterPerk, isFalse);
      final palette = ThemeProvider.paletteFor(mode)!;
      final theme = monoTheme(palette);
      double contrast(double a, double b) => ((a > b ? a : b) + .05) / ((a < b ? a : b) + .05);
      expect(contrast(palette.text.computeLuminance(), palette.bg.computeLuminance()), greaterThan(7));
      expect(contrast(palette.textMuted.computeLuminance(), palette.surface.computeLuminance()), greaterThan(4.5));
      expect(MonoPalette.contrastRatio(palette.accent, palette.surface), greaterThan(4.5));
      expect(
        contrast(theme.colorScheme.onPrimary.computeLuminance(), palette.accent.computeLuminance()),
        greaterThan(4.5),
      );
    });
  }

  for (final mode in ThemeMode.cinemaLight) {
    test('${mode.name} is a free light theme and its selection persists', () async {
      final settings = await SettingsService.getInstance();
      await settings.write(SettingsService.themeMode, mode);
      expect(settings.read(SettingsService.themeMode), mode);
      expect(mode.isSupporterPerk, isFalse);
      expect(ThemeProvider.paletteFor(mode)!.brightness, Brightness.light);
    });
  }
}
