import 'package:flutter/material.dart';

import '../../../focus/dpad_navigator.dart';
import '../../../focus/focusable_button.dart';
import '../../../focus/key_event_utils.dart';
import '../../../i18n/strings.g.dart';
import '../../overlay_sheet.dart';
import '../../settings_surface.dart';
import '../../tv_surface.dart';

double tvPlayerDrawerWidth(BuildContext context) => TvSurfaceLayout.side.constraints(context).maxWidth;

class TvPlayerDrawerTabs extends StatefulWidget {
  final List<String> labels;
  final List<Widget> pages;
  final int initialIndex;
  final bool autofocus;

  const TvPlayerDrawerTabs({
    super.key,
    required this.labels,
    required this.pages,
    this.initialIndex = 0,
    this.autofocus = false,
  });

  @override
  State<TvPlayerDrawerTabs> createState() => _TvPlayerDrawerTabsState();
}

class _TvPlayerDrawerTabsState extends State<TvPlayerDrawerTabs> with SingleTickerProviderStateMixin {
  late final _tabs = TabController(length: widget.labels.length, vsync: this, initialIndex: widget.initialIndex);
  final _tabStripFocus = FocusNode(debugLabel: 'TV drawer tabs', canRequestFocus: false, skipTraversal: true);

  @override
  void initState() {
    super.initState();
    if (!widget.autofocus) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _tabStripFocus.traversalDescendants.elementAtOrNull(widget.initialIndex)?.requestFocus();
    });
  }

  @override
  void dispose() {
    _tabs.dispose();
    _tabStripFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Focus(
        focusNode: _tabStripFocus,
        child: TabBar(
          controller: _tabs,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          onTap: (_) => setState(() {}),
          tabs: [for (final label in widget.labels) Tab(text: label)],
        ),
      ),
      const SizedBox(height: 8),
      Expanded(
        child: Align(alignment: Alignment.topCenter, child: widget.pages[_tabs.index]),
      ),
    ],
  );
}

/// Shared frame for the TV player options. The overlay supplies its fixed height.
class TvPlayerDrawer extends StatelessWidget {
  final String title;
  final Widget child;
  final VoidCallback? onBack;

  const TvPlayerDrawer({super.key, required this.title, required this.child, this.onBack});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final back = onBack ?? () => OverlaySheetController.popAdaptive(context);
    return Theme(
      data: theme.copyWith(
        focusColor: scheme.primary.withValues(alpha: .18),
        listTileTheme: theme.listTileTheme.copyWith(
          minTileHeight: 48,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          titleTextStyle: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          subtitleTextStyle: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      child: SettingsSurfaceScope(
        largeTargets: false,
        focusOutline: true,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
            child: Focus(
              canRequestFocus: false,
              skipTraversal: true,
              onKeyEvent: (_, event) => onBack != null && event.logicalKey.isBackKey
                  ? handleBackKeyAction(event, back)
                  : KeyEventResult.ignored,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                        ),
                      ),
                      FocusableButton(
                        onPressed: back,
                        child: TextButton(
                          onPressed: back,
                          style: TextButton.styleFrom(foregroundColor: scheme.onSurface),
                          child: Text(t.common.back),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 12),
                  Expanded(
                    child: Align(alignment: Alignment.topCenter, child: child),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
