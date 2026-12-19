import 'package:flutter/material.dart';

import 'settings_surface.dart';

/// Shared presentations for remote-driven TV windows.
enum TvSurfaceLayout {
  compact,
  side,
  workspace,
  detail;

  bool get isRounded => this == compact || this == workspace;

  Alignment alignment(BuildContext context) =>
      this == side ? AlignmentDirectional.centerEnd.resolve(Directionality.of(context)) : Alignment.center;

  BoxConstraints constraints(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final scale = MediaQuery.textScalerOf(context);
    return switch (this) {
      compact => BoxConstraints.tightFor(width: (size.width * .85).clamp(0, 520)).copyWith(maxHeight: size.height * .8),
      side => BoxConstraints.tightFor(
        width: (size.width / 3).clamp(scale.scale(280), double.infinity).clamp(0, size.width * .53),
        height: size.height,
      ),
      workspace => BoxConstraints.tightFor(width: (size.width * .76).clamp(0, 1100), height: size.height * .86),
      detail => BoxConstraints.tightFor(width: size.width, height: size.height),
    };
  }
}

class TvSurfaceStyle extends StatelessWidget {
  final TvSurfaceLayout layout;
  final Widget child;

  const TvSurfaceStyle({super.key, required this.layout, required this.child});

  static TvSurfaceLayout? layoutOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_TvSurfaceScope>()?.layout;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Theme(
      data: theme.copyWith(
        focusColor: colors.primary.withValues(alpha: .16),
        dialogTheme: theme.dialogTheme.copyWith(
          insetPadding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(layout.isRounded ? 14 : 0)),
          backgroundColor: colors.surface,
          surfaceTintColor: Colors.transparent,
        ),
        listTileTheme: theme.listTileTheme.copyWith(
          titleTextStyle: layout == TvSurfaceLayout.side
              ? theme.textTheme.bodyLarge?.copyWith(fontSize: 14)
              : theme.listTileTheme.titleTextStyle,
          minTileHeight: 48,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      child: _TvSurfaceScope(
        layout: layout,
        child: SettingsSurfaceScope(largeTargets: false, focusOutline: true, child: child),
      ),
    );
  }
}

class _TvSurfaceScope extends InheritedWidget {
  final TvSurfaceLayout layout;

  const _TvSurfaceScope({required this.layout, required super.child});

  @override
  bool updateShouldNotify(_TvSurfaceScope oldWidget) => oldWidget.layout != layout;
}
