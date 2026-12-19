import 'dart:async';

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../screens/settings/settings_utils.dart';
import '../services/settings_service.dart';
import '../services/settings_mutation_service.dart';
import '../utils/error_dialog.dart';
import '../utils/platform_detector.dart';
import '../focus/focusable_button.dart';
import 'app_icon.dart';
import 'focusable_list_tile.dart';
import 'settings_section.dart';
import 'settings_workspace_scope.dart';
import 'tv_settings_chrome.dart';

/// Reactive setting tiles bound to a [Pref] via [SettingsService.listenable].
/// Eliminates the field-mirror + setState + manual reload pattern that used to
/// surround every settings row.

/// Shared commit path for every tile: persist [value] under [pref], then hand
/// it to the tile's optional [onAfterWrite] callback.
///
/// `onChanged` returns a future nobody awaits, so a declining effect has to be
/// reported here — thrown past this point it becomes an unhandled async error.
Future<void> _writeAndNotify<T>(
  BuildContext context,
  Pref<T> pref,
  T value,
  FutureOr<void> Function(T)? onAfterWrite,
) async {
  final failure = await const SettingsMutationService().write(context, pref, value);
  if (failure != null && context.mounted) unawaited(showErrorDialog(context, failure.display));
  if (onAfterWrite != null) await onAfterWrite(value);
}

/// Shared scaffold for the tiles that render a tappable settings row: same
/// leading icon, title style and row density everywhere. [trailing] defaults
/// to the chevron used by every row that opens a dialog.
class _SettingRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback onTap;
  final FocusNode? focusNode;
  final String? settingId;
  final bool subtitleIsValue;

  const _SettingRow({
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.trailing,
    this.focusNode,
    this.settingId,
    this.subtitleIsValue = false,
  });

  @override
  Widget build(BuildContext context) {
    final workspace = SettingsWorkspaceScope.maybeOf(context);
    final unified = TvSettingsNavigation.maybeOf(context) != null;
    final compact = PlatformDetector.isTV() && (workspace != null || unified);
    final theme = Theme.of(context);
    final description = subtitle is Text && !(unified && subtitleIsValue) ? (subtitle as Text).data ?? '' : '';
    return WorkspaceSettingRow(
      settingId: settingId,
      title: title,
      description: description,
      child: FocusableListTile(
        focusNode: focusNode,
        leading: AppIcon(icon, fill: 1),
        title: Text(title),
        subtitle: compact && subtitleIsValue
            ? null
            : compact && subtitle != null
            ? DefaultTextStyle.merge(maxLines: 2, overflow: TextOverflow.ellipsis, child: subtitle!)
            : subtitle,
        trailing: compact && subtitleIsValue
            ? SizedBox(
                width: unified ? 128 : 190,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Flexible(
                      child: DefaultTextStyle.merge(
                        maxLines: unified ? 2 : 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontSize: unified ? 12 : 13),
                        child: subtitle ?? const SizedBox.shrink(),
                      ),
                    ),
                    const SizedBox(width: 6),
                    trailing ?? const AppIcon(Symbols.chevron_right_rounded, size: 18, fill: 1),
                  ],
                ),
              )
            : trailing ?? const AppIcon(Symbols.chevron_right_rounded, fill: 1),
        onTap: onTap,
      ),
    );
  }
}

/// SwitchListTile bound to a [Pref<bool>].
class SettingSwitchTile extends StatelessWidget {
  final Pref<bool> pref;
  final IconData icon;
  final String title;
  final String? subtitle;
  final FutureOr<void> Function(bool)? onAfterWrite;
  final bool enabled;
  final FocusNode? focusNode;

  const SettingSwitchTile({
    super.key,
    required this.pref,
    required this.icon,
    required this.title,
    this.subtitle,
    this.onAfterWrite,
    this.enabled = true,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: SettingsService.instance.listenable(pref),
      builder: (_, value, _) => WorkspaceSettingRow(
        settingId: pref.key,
        title: title,
        description: subtitle ?? '',
        child: FocusableSwitchListTile(
          focusNode: focusNode,
          secondary: AppIcon(icon, fill: 1),
          title: Text(title),
          subtitle: subtitle == null
              ? null
              : PlatformDetector.isMobile(context)
              ? Text(subtitle!, softWrap: true)
              : Text(subtitle!, maxLines: 2, overflow: TextOverflow.ellipsis),
          value: value,
          onChanged: enabled ? (v) => _writeAndNotify(context, pref, v, onAfterWrite) : null,
        ),
      ),
    );
  }
}

/// Standard settings row that navigates to another screen.
class SettingNavigationTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final WidgetBuilder? destinationBuilder;
  final VoidCallback? onTap;
  final FocusNode? focusNode;
  final IconData trailingIcon;
  final String? settingId;

  const SettingNavigationTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.destinationBuilder,
    this.onTap,
    this.focusNode,
    this.trailingIcon = Symbols.chevron_right_rounded,
    this.settingId,
  }) : assert(destinationBuilder != null || onTap != null);

  @override
  Widget build(BuildContext context) {
    return _SettingRow(
      focusNode: focusNode,
      settingId: settingId,
      icon: icon,
      title: title,
      subtitle: subtitle != null ? Text(subtitle!) : null,
      trailing: AppIcon(trailingIcon, fill: 1),
      onTap: onTap ?? () => TvSettingsNavigation.push(context, destinationBuilder!, title),
    );
  }
}

/// ListTile that opens [showNumericInputDialog] and writes back.
class SettingNumberTile extends StatelessWidget {
  final Pref<int> pref;
  final IconData icon;
  final String title;
  final String Function(int) subtitleBuilder;
  final String labelText;
  final String suffixText;
  final VoidCallback? onTap;
  final FutureOr<void> Function(int)? onAfterWrite;

  const SettingNumberTile({
    super.key,
    required this.pref,
    required this.icon,
    required this.title,
    required this.subtitleBuilder,
    required this.labelText,
    required this.suffixText,
    this.onTap,
    this.onAfterWrite,
  });

  @override
  Widget build(BuildContext context) {
    final bounds = SettingsService.numericBounds(pref);
    if (bounds == null) throw StateError('A numeric setting must declare its bounds');
    return ValueListenableBuilder<int>(
      valueListenable: SettingsService.instance.listenable(pref),
      builder: (_, value, _) => _SettingRow(
        settingId: pref.key,
        subtitleIsValue: true,
        icon: icon,
        title: title,
        subtitle: Text(subtitleBuilder(value)),
        onTap:
            onTap ??
            () => showNumericInputDialog(
              context: context,
              title: title,
              labelText: labelText,
              suffixText: suffixText,
              min: bounds.$1.toInt(),
              max: bounds.$2.toInt(),
              currentValue: value,
              onSave: (v) => _writeAndNotify(context, pref, v, onAfterWrite),
            ),
      ),
    );
  }
}

/// ListTile that opens [showSelectionDialog] and writes the chosen value.
class SettingSelectionTile<T> extends StatelessWidget {
  final Pref<T> pref;
  final IconData icon;
  final String title;
  final String Function(T) subtitleBuilder;
  final List<DialogOption<T>> options;
  final FutureOr<void> Function(T)? onAfterWrite;

  const SettingSelectionTile({
    super.key,
    required this.pref,
    required this.icon,
    required this.title,
    required this.subtitleBuilder,
    required this.options,
    this.onAfterWrite,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<T>(
      valueListenable: SettingsService.instance.listenable(pref),
      builder: (_, value, _) => _SettingRow(
        settingId: pref.key,
        subtitleIsValue: true,
        icon: icon,
        title: title,
        subtitle: Text(subtitleBuilder(value)),
        onTap: () async {
          final picked = await showSelectionDialog<T>(
            context: context,
            title: title,
            options: options,
            currentValue: value,
          );
          // Null = dismissed; a picked option's value may itself be null
          // (nullable prefs use a "same as default" option).
          if (picked == null) return;
          if (context.mounted) await _writeAndNotify(context, pref, picked.value, onAfterWrite);
        },
      ),
    );
  }
}

/// ListTile that opens [showChecklistDialog] for a pref holding the
/// *unchecked* option values, so an option added later starts checked. The
/// subtitle lists the checked options, then [description].
class SettingChecklistTile extends StatelessWidget {
  final Pref<List<String>> uncheckedPref;
  final IconData icon;
  final String title;
  final String description;
  final List<DialogOption<String>> options;

  /// Options that are always checked and cannot be unchecked.
  final Set<String> locked;

  const SettingChecklistTile({
    super.key,
    required this.uncheckedPref,
    required this.icon,
    required this.title,
    required this.description,
    required this.options,
    this.locked = const {},
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<String>>(
      valueListenable: SettingsService.instance.listenable(uncheckedPref),
      builder: (_, unchecked, _) {
        final checked = [
          for (final option in options)
            if (locked.contains(option.value) || !unchecked.contains(option.value)) option,
        ];
        return _SettingRow(
          settingId: uncheckedPref.key,
          subtitleIsValue: true,
          icon: icon,
          title: title,
          subtitle: Text('${checked.map((option) => option.title).join(', ')} · $description'),
          onTap: () => showChecklistDialog<String>(
            context: context,
            title: title,
            options: options,
            checked: {for (final option in checked) option.value},
            locked: locked,
            onSave: (values) => _writeAndNotify(context, uncheckedPref, [
              for (final option in options)
                if (!values.contains(option.value)) option.value,
            ], null),
          ),
        );
      },
    );
  }
}

/// ListTile that opens [showRegexInputDialog] for a [Pref<String>].
class SettingRegexTile extends StatelessWidget {
  final Pref<String> pref;
  final IconData icon;
  final String title;
  final String subtitle;
  final String defaultValue;
  final FutureOr<void> Function(String)? onAfterWrite;

  const SettingRegexTile({
    super.key,
    required this.pref,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.defaultValue,
    this.onAfterWrite,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: SettingsService.instance.listenable(pref),
      builder: (_, value, _) => _SettingRow(
        settingId: pref.key,
        icon: icon,
        title: title,
        subtitle: Text(subtitle),
        onTap: () => showRegexInputDialog(
          context: context,
          title: title,
          currentValue: value,
          defaultValue: defaultValue,
          onSave: (v) => _writeAndNotify(context, pref, v, onAfterWrite),
        ),
      ),
    );
  }
}

/// SegmentedSetting bound to a [Pref<T>].
class SettingSegmentedTile<T> extends StatelessWidget {
  final Pref<T> pref;
  final IconData icon;
  final String title;
  final String? subtitle;
  final List<ButtonSegment<T>> segments;
  final FutureOr<void> Function(T)? onAfterWrite;

  const SettingSegmentedTile({
    super.key,
    required this.pref,
    required this.icon,
    required this.title,
    this.subtitle,
    required this.segments,
    this.onAfterWrite,
  });

  @override
  Widget build(BuildContext context) {
    if (PlatformDetector.isTV()) {
      return SettingStepperTile<T>(
        pref: pref,
        icon: icon,
        title: title,
        subtitle: subtitle,
        values: [for (final segment in segments) segment.value],
        label: (value) {
          final label = segments.firstWhere((s) => s.value == value).label;
          return label is Text ? label.data ?? '$value' : '$value';
        },
        onAfterWrite: onAfterWrite,
      );
    }
    return ValueListenableBuilder<T>(
      valueListenable: SettingsService.instance.listenable(pref),
      builder: (_, value, _) => WorkspaceSettingRow(
        settingId: pref.key,
        title: title,
        description: subtitle ?? '',
        child: SegmentedSetting<T>(
          icon: icon,
          title: title,
          subtitle: subtitle,
          segments: segments,
          selected: value,
          onChanged: (v) => _writeAndNotify(context, pref, v, onAfterWrite),
        ),
      ),
    );
  }
}

/// One focus target per row. Left/right changes a bounded value; OK cycles.
/// Writes are serialized by disabling the row during persistence.
class SettingStepperTile<T> extends StatelessWidget {
  const SettingStepperTile({
    super.key,
    required this.pref,
    required this.icon,
    required this.title,
    required this.values,
    required this.label,
    this.subtitle,
    this.onAfterWrite,
    this.focusNode,
  });
  final Pref<T> pref;
  final IconData icon;
  final String title;
  final String? subtitle;
  final List<T> values;
  final String Function(T) label;
  final FutureOr<void> Function(T)? onAfterWrite;
  final FocusNode? focusNode;
  @override
  Widget build(BuildContext context) => ValueListenableBuilder<T>(
    valueListenable: SettingsService.instance.listenable(pref),
    builder: (context, value, _) => SettingStepper<T>(
      settingId: pref.key,
      icon: icon,
      title: title,
      subtitle: subtitle,
      values: values,
      value: value,
      label: label,
      focusNode: focusNode,
      onChanged: (next) => _writeAndNotify(context, pref, next, onAfterWrite),
    ),
  );
}

/// The same inline control for profile preferences and unsaved setup choices.
class SettingStepper<T> extends StatefulWidget {
  const SettingStepper({
    super.key,
    this.settingId,
    required this.icon,
    required this.title,
    required this.values,
    required this.value,
    required this.label,
    required this.onChanged,
    this.subtitle,
    this.focusNode,
    this.compact = false,
  });

  final bool compact;
  final String? settingId;
  final IconData icon;
  final String title;
  final List<T> values;
  final T value;
  final String Function(T) label;
  final FutureOr<void> Function(T)? onChanged;
  final String? subtitle;
  final FocusNode? focusNode;

  @override
  State<SettingStepper<T>> createState() => _SettingStepperState<T>();
}

class _SettingStepperState<T> extends State<SettingStepper<T>> {
  int? _pendingIndex;
  int _revision = 0;

  Future<void> _change(int delta, {bool cycle = false}) async {
    final change = widget.onChanged;
    final posterSize =
        widget.settingId == SettingsService.libraryDensity.key ||
        widget.settingId == SettingsService.discoverPosterSize.key ||
        widget.settingId == SettingsService.favoritesPosterSize.key ||
        widget.settingId == SettingsService.studioPosterSize.key ||
        widget.settingId == SettingsService.homePosterSize.key;
    if (change == null || (_pendingIndex != null && !posterSize)) return;
    final index = _pendingIndex ?? widget.values.indexOf(widget.value);
    final next = cycle ? (index + delta) % widget.values.length : (index + delta).clamp(0, widget.values.length - 1);
    if (next == index) return;
    // Profile writes are serialized. Capture each press now, even while the previous size is saving.
    final revision = ++_revision;
    setState(() => _pendingIndex = next);
    try {
      await change(widget.values[next]);
    } finally {
      if (mounted && revision == _revision) setState(() => _pendingIndex = null);
    }
  }

  @override
  Widget build(BuildContext context) => WorkspaceSettingRow(
    settingId: widget.settingId,
    title: widget.title,
    description: widget.subtitle ?? '',
    child: FocusableButton(
      focusNode: widget.focusNode,
      unfocusedOpacity: widget.compact ? 1 : .6,
      borderRadius: 12,
      onNavigateLeft: () => _change(-1),
      onNavigateRight: () => _change(1),
      onPressed: widget.onChanged == null ? null : () => _change(1, cycle: true),
      child: InkWell(
        onTap: widget.onChanged == null ? null : () => _change(1, cycle: true),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: widget.compact ? 6 : 16,
            vertical: widget.compact
                ? 4
                : PlatformDetector.isTV() && MediaQuery.sizeOf(context).width < 1200
                ? 10
                : 16,
          ),
          child: LayoutBuilder(
            builder: (context, bounds) {
              final smallTv = widget.compact || (PlatformDetector.isTV() && MediaQuery.sizeOf(context).width < 1200);
              final inline = bounds.maxWidth >= (smallTv ? 270 : 400);
              final label = Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: widget.compact ? 5 : 8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: .4)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.chevron_left_rounded, size: 18),
                    Flexible(
                      child: Text(
                        widget.label(_pendingIndex == null ? widget.value : widget.values[_pendingIndex!]),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: smallTv ? 12 : 14),
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded, size: 18),
                  ],
                ),
              );
              return Row(
                children: [
                  AppIcon(widget.icon, size: widget.compact ? 20 : 24, color: ListTileTheme.of(context).iconColor),
                  SizedBox(width: widget.compact ? 10 : 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: widget.compact
                              ? Theme.of(context).textTheme.titleSmall
                              : settingsOptionTitleStyle(context),
                        ),
                        if (widget.subtitle != null)
                          Text(widget.subtitle!, style: Theme.of(context).textTheme.bodySmall),
                        if (!inline) ...[const SizedBox(height: 8), SizedBox(width: 180, child: label)],
                      ],
                    ),
                  ),
                  if (inline) SizedBox(width: smallTv ? 128 : 170, child: label),
                ],
              );
            },
          ),
        ),
      ),
    ),
  );
}

/// ListTile that opens [showColorInputDialog] for a hex-string [Pref].
/// Trailing widget is a small color swatch.
class SettingColorTile extends StatelessWidget {
  final Pref<String> pref;
  final IconData icon;
  final String title;
  final String? subtitle;
  final FutureOr<void> Function(String hex)? onAfterWrite;

  const SettingColorTile({
    super.key,
    required this.pref,
    required this.icon,
    required this.title,
    this.subtitle,
    this.onAfterWrite,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: SettingsService.instance.listenable(pref),
      builder: (_, hex, _) => _SettingRow(
        icon: icon,
        title: title,
        subtitle: subtitle != null ? Text(subtitle!) : null,
        trailing: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: hexToColor(hex),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
          ),
        ),
        onTap: () => showColorInputDialog(
          context: context,
          title: title,
          currentHex: hex,
          onSave: (v) => _writeAndNotify(context, pref, v, onAfterWrite),
        ),
      ),
    );
  }
}
