import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

import '../../focus/input_mode_tracker.dart';
import '../../i18n/strings.g.dart';
import '../../providers/theme_provider.dart';
import '../../services/settings_mutation_service.dart';
import '../../services/settings_service.dart' as settings;
import '../../services/supporter/supporter_mode.dart';
import '../../services/supporter/supporter_service.dart';
import '../../theme/mono_theme.dart';
import '../../theme/mono_tokens.dart';
import '../../utils/error_dialog.dart';
import '../../utils/platform_detector.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/focusable_list_tile.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/mobile_settings_preview.dart';
import '../../widgets/tv_settings_preview.dart';
import '../../widgets/palette_swatch.dart';
import '../../widgets/settings_page.dart';
import '../../widgets/settings_section.dart';
import '../../widgets/tv_settings_chrome.dart';
import '../../widgets/supporter_sheet.dart';
import 'custom_theme_editor_screen.dart';
import 'settings_utils.dart';

/// Whether this build carries the perk UI at all. Release builds without a
/// Supporter mode compile the custom tile and the editor out. Debug and
/// profile builds keep the code so tests can drive it; runtime availability
/// still hides it there.
const _perksCompiled = supporterBuildMode != SupporterMode.off || !kReleaseMode;

/// Appearance → Theme: the cinema presets and, where available, the custom editor.
///
/// A pick applies at once, so the screen itself previews it. A locked perk
/// opens the Supporter sheet first and applies only if that unlocked it.
class ThemeSettingsScreen extends StatelessWidget {
  const ThemeSettingsScreen({super.key, this.openSupporterSheet = showSupporterSheet});

  /// Offers the Supporter purchase for a locked perk and completes when the
  /// sheet closes.
  final Future<void> Function(BuildContext context) openSupporterSheet;

  @override
  Widget build(BuildContext context) {
    // Hosts the Supporter sheet a locked perk opens; content builds below the
    // host so the sheet finds it instead of falling back to a modal route.
    return OverlaySheetHost(canPop: true, child: Builder(builder: _buildContent));
  }

  Widget _buildContent(BuildContext context) {
    final theme = context.watch<ThemeProvider>();
    final supporter = context.watch<SupporterService>();
    final showPerks = _perksCompiled && supporter.isAvailable;
    final locked = !supporter.isUnlocked;
    final current = theme.themeMode;
    final lockedStored = theme.lockedStoredThemeMode;
    final customPalette = theme.customPalette;
    // D-pad/keyboard users land on the theme in use, like the selection
    // dialogs; autofocus only acts when the tile first builds.
    final focusSelected = InputModeTracker.isKeyboardMode(context, listen: false);
    const darkModes = settings.ThemeMode.cinemaDark;
    const lightModes = settings.ThemeMode.cinemaLight;
    final focusMode =
        settings.ThemeMode.presets.contains(current) || (showPerks && current == settings.ThemeMode.custom)
        ? current
        : darkModes.first;
    final mobile = PlatformDetector.isMobile(context);

    _ThemeOptionTile option(settings.ThemeMode mode) => _ThemeOptionTile(
      mode: mode,
      palette: ThemeProvider.paletteFor(mode, customPalette: customPalette),
      selected: current == mode,
      autofocus: focusSelected && focusMode == mode,
      locked: locked && mode.isSupporterPerk,
      // The radio follows what paints; the saved-but-locked choice says it
      // is kept, so losing the entitlement doesn't read as losing the theme.
      subtitle: mode == lockedStored
          ? t.themeEditor.savedLocked
          : mode == settings.ThemeMode.custom && customPalette == null
          ? t.themeEditor.customEmpty
          : null,
      onTap: () => _choose(context, mode),
    );

    final children = <Widget>[
      if (mobile)
        _MobileThemeGrid(
          title: t.lurokaThemes.darkThemes,
          modes: darkModes,
          current: current,
          onChoose: (mode) => unawaited(_choose(context, mode)),
        )
      else
        SettingsGroup(title: t.lurokaThemes.darkThemes, children: [for (final mode in darkModes) option(mode)]),
      if (mobile)
        _MobileThemeGrid(
          title: t.lurokaThemes.lightThemes,
          modes: lightModes,
          current: current,
          onChoose: (mode) => unawaited(_choose(context, mode)),
        )
      else
        SettingsGroup(title: t.lurokaThemes.lightThemes, children: [for (final mode in lightModes) option(mode)]),
      if (showPerks)
        SettingsGroup(
          title: t.themeEditor.custom,
          children: [
            option(settings.ThemeMode.custom),
            FocusableListTile(
              key: const ValueKey('theme_edit_custom'),
              leading: const AppIcon(Symbols.edit_rounded, fill: 1),
              title: Text(t.themeEditor.editCustom),
              subtitle: Text(t.themeEditor.editCustomDescription),
              trailing: AppIcon(locked ? Symbols.lock_rounded : Symbols.chevron_right_rounded, fill: 1),
              onTap: () => _editCustom(context),
            ),
          ],
        ),
      const SizedBox(height: 24),
    ];
    if (mobile) {
      final size = MediaQuery.sizeOf(context);
      final tablet = PlatformDetector.isTablet(context);
      if (tablet && size.width >= 900 && size.width > size.height) {
        return SettingsPage(
          title: Text(t.settings.theme),
          previewHeader: const MobileSettingsPreviewFrame(categoryId: 'appearance'),
          children: children,
        );
      }
      return Scaffold(
        appBar: AppBar(title: Text(t.settings.theme)),
        body: SafeArea(
          top: false,
          child: Column(
            children: [
              if (size.height >= 500)
                if (tablet)
                  const MobileSettingsPreviewFrame(categoryId: 'appearance')
                else
                  SizedBox(
                    height: 140,
                    child: MobileSettingsPreview(categoryId: 'appearance', themeName: themeModeLabel(current)),
                  ),
              Expanded(
                child: ListView(key: const ValueKey('mobile-theme-choices'), children: children),
              ),
            ],
          ),
        ),
      );
    }
    return SettingsPage(
      title: Text(t.settings.theme),
      previewHeader: TvSettingsNavigation.maybeOf(context)?.subpage == true && MediaQuery.sizeOf(context).width >= 800
          ? const TvSettingsPreviewPanel(categoryId: 'appearance', help: AlwaysStoppedAnimation(null), pinned: true)
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(t.tvSettingsV2.previewLive, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 12),
                const Flexible(child: MiniHomePreview(showEmptyExample: true)),
              ],
            ),
      children: children,
    );
  }

  /// Applies [mode]. A locked perk first offers the Supporter sheet; Custom
  /// with no saved palette opens the editor instead, which applies it on Save.
  Future<void> _choose(BuildContext context, settings.ThemeMode mode) async {
    if (!await _ensureUnlocked(context, mode) || !context.mounted) return;
    if (mode == settings.ThemeMode.custom && context.read<ThemeProvider>().customPalette == null) {
      await _openEditor(context);
      return;
    }
    final failure = await const SettingsMutationService().write(context, settings.SettingsService.themeMode, mode);
    if (failure != null && context.mounted) unawaited(showErrorDialog(context, failure.display));
  }

  Future<void> _editCustom(BuildContext context) async {
    if (!await _ensureUnlocked(context, settings.ThemeMode.custom) || !context.mounted) return;
    await _openEditor(context);
  }

  /// Whether [mode] is usable now. A locked perk opens the Supporter sheet and
  /// answers from the entitlement once the sheet closes.
  Future<bool> _ensureUnlocked(BuildContext context, settings.ThemeMode mode) async {
    if (!mode.isSupporterPerk) return true;
    final supporter = context.read<SupporterService>();
    if (supporter.isUnlocked) return true;
    await openSupporterSheet(context);
    return supporter.isUnlocked;
  }
}

class _MobileThemeGrid extends StatelessWidget {
  const _MobileThemeGrid({required this.title, required this.modes, required this.current, required this.onChoose});
  final String title;
  final List<settings.ThemeMode> modes;
  final settings.ThemeMode current;
  final ValueChanged<settings.ThemeMode> onChoose;

  @override
  Widget build(BuildContext context) {
    final scale = (MediaQuery.textScalerOf(context).scale(14) / 14).clamp(1.0, 2.0);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, bounds) {
              final columns = (bounds.maxWidth / (136 * scale)).floor().clamp(1, 3);
              return Column(
                children: [
                  for (var start = 0; start < modes.length; start += columns)
                    Padding(
                      padding: EdgeInsets.only(top: start == 0 ? 0 : 10),
                      child: Row(
                        children: [
                          for (final mode in modes.skip(start).take(columns)) ...[
                            if (mode != modes[start]) const SizedBox(width: 10),
                            Expanded(child: _card(context, mode)),
                          ],
                        ],
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, settings.ThemeMode mode) {
    final palette = ThemeProvider.paletteFor(mode)!;
    final selected = mode == current;
    return Semantics(
      key: ValueKey(mode),
      selected: selected,
      button: true,
      child: Material(
        color: palette.bg,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: selected ? palette.accent : palette.outline, width: selected ? 2.5 : 1),
        ),
        child: InkWell(
          onTap: () => onChoose(mode),
          child: Column(
            children: [
              SizedBox(height: 88, width: double.infinity, child: PaletteSwatch.preview(palette)),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 4, 10, 11),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        themeModeLabel(mode),
                        style: Theme.of(
                          context,
                        ).textTheme.labelLarge?.copyWith(color: palette.text, fontWeight: FontWeight.w700),
                      ),
                    ),
                    Icon(
                      selected ? Icons.check_circle_rounded : Icons.circle_outlined,
                      color: palette.accent,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The editor starts from the saved Custom palette, or the first time from a
/// copy of the theme on screen.
Future<void> _openEditor(BuildContext context) async {
  if (_perksCompiled) {
    final theme = context.read<ThemeProvider>();
    final initial = theme.customPalette ?? theme.activePalette;
    await TvSettingsNavigation.push<void>(
      context,
      (_) => CustomThemeEditorScreen(initialPalette: initial),
      t.themeEditor.title,
    );
  }
}

class _ThemeOptionTile extends StatelessWidget {
  const _ThemeOptionTile({
    required this.mode,
    required this.palette,
    required this.selected,
    required this.autofocus,
    required this.locked,
    required this.onTap,
    this.subtitle,
  });

  final settings.ThemeMode mode;

  /// Null draws System's Light/Dark split, or an empty slot for a Custom
  /// theme that has no palette yet.
  final MonoPalette? palette;
  final bool selected;
  final bool autofocus;
  final bool locked;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return FocusableListTile(
      key: ValueKey(mode),
      leading: palette == null && mode == settings.ThemeMode.custom
          ? const _EmptySwatch()
          : PaletteSwatch(palette: palette, aspectRatio: 1.75),
      title: Text(themeModeLabel(mode)),
      subtitle: subtitle == null ? null : Text(subtitle!),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (locked)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Semantics(
                label: t.themeEditor.locked,
                child: const AppIcon(Symbols.lock_rounded, fill: 1, size: 20),
              ),
            ),
          AppIcon(
            selected ? Symbols.radio_button_checked_rounded : Symbols.radio_button_unchecked_rounded,
            fill: 1,
            color: selected ? primary : null,
          ),
        ],
      ),
      autofocus: autofocus,
      onTap: onTap,
    );
  }
}

class _EmptySwatch extends StatelessWidget {
  const _EmptySwatch();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: tokens(context).outline),
      ),
      child: const AppIcon(Symbols.add_rounded, fill: 1, size: 20),
    );
  }
}
