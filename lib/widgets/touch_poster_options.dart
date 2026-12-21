import 'package:flutter/material.dart';

import '../i18n/strings.g.dart';
import '../services/settings_service.dart';
import 'settings_builder.dart';
import 'setting_tile.dart';
import '../utils/platform_detector.dart';

Future<void> showPosterLayout(BuildContext context, Pref<int> sizePref) async {
  if (!PlatformDetector.isTV()) return showTouchPosterOptions(context, sizePref: sizePref);
  await showDialog<void>(context: context, builder: (_) => _TvPosterLayout(sizePref));
}

class _TvPosterLayout extends StatefulWidget {
  const _TvPosterLayout(this.sizePref);
  final Pref<int> sizePref;

  @override
  State<_TvPosterLayout> createState() => _TvPosterLayoutState();
}

class _TvPosterLayoutState extends State<_TvPosterLayout> {
  final sizeFocus = FocusNode(debugLabel: 'poster_size');

  @override
  void initState() {
    super.initState();
    // The node attaches during this frame; asking before attach loses focus on
    // callers that push the dialog from a key handler.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) sizeFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    sizeFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Dialog(
    child: SizedBox(
      width: 440,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SettingStepperTile<int>(
              focusNode: sizeFocus,
              pref: widget.sizePref,
              icon: Icons.grid_view_rounded,
              title: t.tvSettingsV2.posterSize,
              values: const [1, 2, 3, 4, 5],
              label: (value) => '$value / 5',
            ),
            SettingSwitchTile(
              pref: SettingsService.posterDetails,
              icon: Icons.subtitles_outlined,
              title: t.posterDetails.title,
            ),
          ],
        ),
      ),
    ),
  );
}

class TouchPosterSizePicker extends StatelessWidget {
  const TouchPosterSizePicker({super.key, required this.current, required this.onSelected});
  final int current;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          leading: const Icon(Icons.grid_view_rounded),
          title: Text(t.tvSettingsV2.posterSize),
          trailing: Text('$current / 5'),
        ),
        Wrap(
          spacing: 8,
          children: [
            for (int size = 1; size <= 5; size++)
              IconButton.filledTonal(
                key: ValueKey('touch-poster-size-$size'),
                tooltip: '$size / 5',
                isSelected: size == current,
                onPressed: () => onSelected(size),
                icon: SizedBox(
                  width: 32,
                  height: 48,
                  child: Center(
                    child: Container(
                      width: 10 + size * 4.0,
                      height: 15 + size * 6.0,
                      decoration: BoxDecoration(
                        color: current == size ? colors.primary : colors.outline,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

Future<void> showTouchPosterOptions(
  BuildContext context, {
  Pref<int> sizePref = SettingsService.libraryDensity,
  List<({IconData icon, String label, VoidCallback action})> actions = const [],
}) async {
  final settings = SettingsService.instance;
  final action = await showModalBottomSheet<VoidCallback>(
    context: context,
    useSafeArea: true,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) => SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 12),
        child: SettingsBuilder(
          prefs: [sizePref, SettingsService.posterDetails, SettingsService.favoritesPreview],
          builder: (context) {
            final current = settings.read(sizePref);
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TouchPosterSizePicker(current: current, onSelected: (size) => settings.write(sizePref, size)),
                SwitchListTile(
                  key: const ValueKey('touch-poster-details'),
                  secondary: const Icon(Icons.subtitles_outlined),
                  title: Text(t.posterDetails.title),
                  value: settings.read(SettingsService.posterDetails),
                  onChanged: (value) => settings.write(SettingsService.posterDetails, value),
                ),
                if (sizePref == SettingsService.favoritesPosterSize)
                  SwitchListTile(
                    key: const ValueKey('favorites-preview-toggle'),
                    secondary: const Icon(Icons.preview_outlined),
                    title: Text(t.themeEditor.preview),
                    value: settings.read(SettingsService.favoritesPreview),
                    onChanged: (value) => settings.write(SettingsService.favoritesPreview, value),
                  ),
                if (actions.isNotEmpty) const Divider(),
                for (final entry in actions)
                  ListTile(
                    leading: Icon(entry.icon),
                    title: Text(entry.label),
                    onTap: () => Navigator.pop(context, entry.action),
                  ),
              ],
            );
          },
        ),
      ),
    ),
  );
  if (context.mounted) action?.call();
}
