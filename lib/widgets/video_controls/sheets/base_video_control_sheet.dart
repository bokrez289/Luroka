import 'package:flutter/material.dart';

import '../../../widgets/bottom_sheet_page_scaffold.dart';
import '../../../widgets/settings_surface.dart';
import '../../../utils/platform_detector.dart';
import '../../../focus/dpad_navigator.dart';
import '../../../focus/key_event_utils.dart';
import '../../../i18n/strings.g.dart';
import '../../overlay_sheet.dart';

/// Base class for video control bottom sheets providing common UI structure
class BaseVideoControlSheet extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;
  final Color? iconColor;
  final VoidCallback? onBack;
  final Widget? action;
  final bool compactPlayerSurface;
  final bool phonePopover;

  const BaseVideoControlSheet({
    super.key,
    required this.title,
    required this.icon,
    required this.child,
    this.iconColor,
    this.onBack,
    this.action,
    this.compactPlayerSurface = false,
    this.phonePopover = false,
  });

  @override
  Widget build(BuildContext context) {
    if (phonePopover) {
      final theme = Theme.of(context);
      final landscape = MediaQuery.orientationOf(context) == Orientation.landscape;
      return Theme(
        data: theme.copyWith(
          listTileTheme: theme.listTileTheme.copyWith(
            minTileHeight: 44,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
            horizontalTitleGap: 10,
            minLeadingWidth: 22,
            titleTextStyle: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
            subtitleTextStyle: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        ),
        child: Focus(
          canRequestFocus: false,
          skipTraversal: true,
          onKeyEvent: (_, event) => onBack != null && event.logicalKey.isBackKey
              ? handleBackKeyAction(event, onBack!)
              : KeyEventResult.ignored,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 12, end: 4),
                child: Row(
                  children: [
                    if (onBack != null)
                      IconButton(onPressed: onBack, tooltip: t.common.back, icon: const BackButtonIcon())
                    else if (landscape) ...[
                      Icon(icon, size: 19, color: theme.colorScheme.primary),
                      const SizedBox(width: 8),
                    ],
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                    IconButton(
                      onPressed: OverlaySheetController.of(context).close,
                      tooltip: t.common.close,
                      icon: const Icon(Icons.close, size: 18),
                    ),
                  ],
                ),
              ),
              if (landscape) ...[
                const Divider(height: 1),
                Expanded(
                  child: ScrollConfiguration(
                    behavior: _PhonePanelScrolling(theme.colorScheme.onSurfaceVariant),
                    child: Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: child),
                  ),
                ),
              ] else
                Flexible(child: child),
            ],
          ),
        ),
      );
    }
    Widget page = BottomSheetPageScaffold(
      title: title,
      icon: icon,
      iconColor: iconColor ?? Theme.of(context).colorScheme.primary,
      onBack: onBack,
      action: action,
      titleStyle: const TextStyle(fontSize: 18, fontWeight: .bold),
      showHeaderBorder: false,
      showHeaderDivider: true,
      child: child,
    );
    if (!compactPlayerSurface) return SettingsSurface(child: page);
    final source = Theme.of(context);
    final scheme = source.colorScheme;
    page = Theme(
      data: source.copyWith(
        colorScheme: scheme,
        textTheme: source.textTheme.apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface),
        listTileTheme: source.listTileTheme.copyWith(
          dense: true,
          minTileHeight: 48,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
          titleTextStyle: TextStyle(color: scheme.onSurface, fontSize: 15, fontWeight: FontWeight.w600),
          subtitleTextStyle: TextStyle(color: scheme.onSurfaceVariant, fontSize: 12),
        ),
      ),
      child: SettingsSurfaceScope(
        largeTargets: false,
        focusOutline: PlatformDetector.isTV(),
        child: Material(
          color: scheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          clipBehavior: Clip.antiAlias,
          child: page,
        ),
      ),
    );
    return page;
  }
}

class _PhonePanelScrolling extends MaterialScrollBehavior {
  const _PhonePanelScrolling(this.thumbColor);

  final Color thumbColor;

  @override
  Widget buildScrollbar(BuildContext context, Widget child, ScrollableDetails details) {
    if (axisDirectionToAxis(details.direction) != Axis.vertical) return child;
    return RawScrollbar(
      controller: details.controller,
      thumbVisibility: true,
      interactive: false,
      thumbColor: thumbColor.withValues(alpha: .5),
      radius: const Radius.circular(3),
      thickness: 3,
      crossAxisMargin: 1,
      mainAxisMargin: 4,
      child: child,
    );
  }
}
