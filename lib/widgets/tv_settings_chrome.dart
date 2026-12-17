import 'package:flutter/material.dart';

import '../focus/focusable_button.dart';
import '../i18n/strings.g.dart';
import '../utils/app_identity.dart';
import 'luroka_mark.dart';

/// Only settings opened from the TV workspace inherit its navigation and chrome.
class TvSettingsNavigation extends InheritedWidget {
  const TvSettingsNavigation({super.key, this.open, this.subpage = false, required super.child});

  final Future<Object?> Function(BuildContext, WidgetBuilder, String)? open;
  final bool subpage;

  static TvSettingsNavigation? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<TvSettingsNavigation>();

  static Future<T?> push<T>(BuildContext context, WidgetBuilder builder, String title) async {
    final workspace = context.getInheritedWidgetOfExactType<TvSettingsNavigation>();
    final open = workspace?.open;
    if (open == null) return Navigator.of(context).push<T>(MaterialPageRoute(builder: builder));
    return await open(context, builder, title) as T?;
  }

  @override
  bool updateShouldNotify(TvSettingsNavigation oldWidget) => subpage != oldWidget.subpage || open != oldWidget.open;
}

EdgeInsets tvSettingsInsets(double width) => EdgeInsets.symmetric(horizontal: (width * .049).clamp(24.0, 94.0));

BoxDecoration tvSettingsBackdrop(ThemeData theme) => BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [theme.scaffoldBackgroundColor, theme.colorScheme.surface],
  ),
);

class TvSettingsHeader extends StatelessWidget {
  const TvSettingsHeader({
    super.key,
    required this.path,
    this.advanced = false,
    this.onMode,
    this.onSearch,
    this.onBack,
    this.onDown,
    this.backFocus,
    this.simpleFocus,
    this.advancedFocus,
    this.searchFocus,
  });

  final List<String> path;
  final bool advanced;
  final ValueChanged<bool>? onMode;
  final VoidCallback? onSearch, onBack, onDown;
  final FocusNode? backFocus, simpleFocus, advancedFocus, searchFocus;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final title = path.last;
    final parent = path.length > 1 ? path[path.length - 2] : t.common.back;
    final textScale = MediaQuery.textScalerOf(context).scale(16) / 16;
    return LayoutBuilder(
      builder: (context, bounds) {
        final compact = bounds.maxWidth < 760 * textScale;
        final showParent = onBack != null && path.length > 1 && bounds.maxWidth >= 630 * textScale;
        final showBrand = !compact && (onBack == null || onMode == null || bounds.maxWidth >= 1000 * textScale);
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 58),
              child: Row(
                children: [
                  const LurokaMark(size: 30),
                  if (showBrand) ...[
                    const SizedBox(width: 10),
                    Text(
                      AppIdentity.name.toUpperCase(),
                      style: theme.textTheme.titleLarge?.copyWith(letterSpacing: 2, fontWeight: FontWeight.w700),
                    ),
                    Container(
                      width: 1,
                      height: 28,
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      color: colors.outlineVariant,
                    ),
                  ] else
                    const SizedBox(width: 8),
                  if (onBack != null)
                    FocusableButton(
                      focusNode: backFocus,
                      onPressed: onBack,
                      onNavigateDown: onDown,
                      child: showParent
                          ? TextButton.icon(
                              onPressed: onBack,
                              icon: const BackButtonIcon(),
                              style: TextButton.styleFrom(foregroundColor: colors.onSurfaceVariant),
                              label: ConstrainedBox(
                                constraints: BoxConstraints(maxWidth: bounds.maxWidth * .19),
                                child: Text(parent),
                              ),
                            )
                          : IconButton(tooltip: parent, onPressed: onBack, icon: const BackButtonIcon()),
                    ),
                  if (showParent)
                    Icon(
                      rtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
                      size: 19,
                      color: colors.onSurfaceVariant,
                    ),
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: Text(
                        title,
                        key: const ValueKey('tv-settings-page-title'),
                        style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  if (onMode case final onMode?) ...[
                    const SizedBox(width: 8),
                    DecoratedBox(
                      decoration: ShapeDecoration(
                        color: colors.surfaceContainerLowest,
                        shape: StadiumBorder(side: BorderSide(color: colors.outlineVariant)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Row(
                          children: [
                            for (final mode in [false, true])
                              Semantics(
                                selected: advanced == mode,
                                child: FocusableButton(
                                  focusNode: mode ? advancedFocus : simpleFocus,
                                  onNavigateDown: onDown,
                                  onPressed: () => onMode(mode),
                                  child: TextButton(
                                    style: TextButton.styleFrom(
                                      backgroundColor: advanced == mode ? colors.primary : null,
                                      foregroundColor: advanced == mode ? colors.onPrimary : colors.onSurfaceVariant,
                                      padding: EdgeInsets.symmetric(horizontal: compact ? 8 : 16),
                                    ),
                                    onPressed: () => onMode(mode),
                                    child: ConstrainedBox(
                                      constraints: BoxConstraints(maxWidth: bounds.maxWidth * .17),
                                      child: Text(
                                        mode ? t.settings.advanced : t.tvSettingsV2.simple,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  if (onSearch case final onSearch?) ...[
                    const SizedBox(width: 8),
                    FocusableButton(
                      focusNode: searchFocus,
                      onPressed: onSearch,
                      onNavigateDown: onDown,
                      child: compact
                          ? IconButton(
                              tooltip: t.lurokaWorkspace.searchSettings,
                              onPressed: onSearch,
                              icon: const Icon(Icons.search_rounded),
                            )
                          : Tooltip(
                              message: t.lurokaWorkspace.searchSettings,
                              child: OutlinedButton.icon(
                                onPressed: onSearch,
                                icon: const Icon(Icons.search_rounded),
                                label: ConstrainedBox(
                                  constraints: BoxConstraints(maxWidth: bounds.maxWidth * .14),
                                  child: Text(t.common.search),
                                ),
                              ),
                            ),
                    ),
                  ],
                ],
              ),
            ),
            const Divider(height: 1),
          ],
        );
      },
    );
  }
}
