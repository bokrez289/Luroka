import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'tv_edge_menu.dart';

import '../i18n/strings.g.dart';
import '../utils/desktop_window_padding.dart';
import '../utils/platform_detector.dart';
import 'app_icon.dart';
import 'tv_header.dart';
import '../focus/focusable_wrapper.dart';
import '../theme/luroka_motion.dart';
import '../theme/mono_tokens.dart';
import '../navigation/navigation_tabs.dart';
import '../services/kids_profile_service.dart';
import '../theme/kids_style.dart';
import 'kids/kids_artwork.dart';

/// TV-only horizontal destination dock. Focus movement is independent from
/// activation. On Home, Down returns to the page and only Select opens a tab.
///
/// The chrome is a floating stadium: a translucent surface with a hairline
/// border, and a selection pill that glides between destinations behind the
/// tabs — the remote user reads "where am I" from the pill and "what will I
/// land on" from the focus fill.
class TvNavigationDock extends StatefulWidget {
  const TvNavigationDock({
    super.key,
    required this.tabs,
    required this.selected,
    required this.onSelected,
    required this.onContent,
    this.onLibraryPicker,
    this.onWorlds,
    this.onFocusWithin,
    this.trailing,
    this.onNavigateToTrailing,
  });
  final List<NavigationTab> tabs;
  final NavigationTabId selected;
  final ValueChanged<NavigationTabId> onSelected;
  final VoidCallback onContent;
  final VoidCallback? onLibraryPicker;
  final VoidCallback? onWorlds;
  final ValueChanged<bool>? onFocusWithin;
  final Widget? trailing;
  final VoidCallback? onNavigateToTrailing;
  @override
  State<TvNavigationDock> createState() => TvNavigationDockState();
}

class TvNavigationDockState extends State<TvNavigationDock> {
  final Map<NavigationTabId, FocusNode> _nodes = {};
  final _worlds = FocusNode(debugLabel: 'tv_dock_worlds');
  final Map<NavigationTabId, GlobalKey> _itemKeys = {};
  final GlobalKey _rowKey = GlobalKey(debugLabel: 'tv_dock_row');
  NavigationTabId? _focused;

  /// Measured geometry of the selection pill in the row's coordinate space.
  /// Null until the first post-frame measurement; the pill stays hidden so a
  /// cold start never flashes an indicator at a guessed position.
  ({double start, double width})? _pill;

  FocusNode _node(NavigationTabId id) => _nodes.putIfAbsent(id, () => FocusNode(debugLabel: 'tv_dock_${id.name}'));

  GlobalKey _itemKey(NavigationTabId id) =>
      _itemKeys.putIfAbsent(id, () => GlobalKey(debugLabel: 'tv_dock_item_${id.name}'));

  void focusActiveItem({bool home = false, NavigationTabId? target}) {
    if (widget.tabs.isEmpty) return;
    final preferred = target ?? widget.selected;
    final id = !home && widget.tabs.any((tab) => tab.id == preferred) ? preferred : widget.tabs.first.id;
    _node(id).requestFocus();
  }

  void _activate(NavigationTabId id) {
    if (id == widget.selected) {
      widget.onContent();
    } else {
      widget.onSelected(id);
    }
  }

  void focusLastItem() {
    if (widget.tabs.isNotEmpty) _node(widget.tabs.last.id).requestFocus();
  }

  Rect? libraryAnchorRect() {
    final box = _itemKeys[NavigationTabId.libraries]?.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  void focusLibraries() => _node(NavigationTabId.libraries).requestFocus();

  /// Measures the selected tab's box relative to the tab row.
  ///
  /// The row lives inside the horizontal scroll view, so the difference of
  /// the two global positions is scroll-independent and survives scrolling.
  /// RTL mirrors the row, so the distance from the leading edge is measured
  /// against the edge [PositionedDirectional] measures from.
  void _measurePill() {
    if (!mounted) return;
    final rowBox = _rowKey.currentContext?.findRenderObject() as RenderBox?;
    final tabBox = _itemKeys[widget.selected]?.currentContext?.findRenderObject() as RenderBox?;
    if (rowBox == null || tabBox == null || !rowBox.hasSize || !tabBox.hasSize) {
      if (_pill != null) setState(() => _pill = null);
      return;
    }
    final rowLeft = rowBox.localToGlobal(Offset.zero).dx;
    final tabLeft = tabBox.localToGlobal(Offset.zero).dx;
    final fromVisualLeft = tabLeft - rowLeft;
    final start = Directionality.of(context) == TextDirection.rtl
        ? rowBox.size.width - fromVisualLeft - tabBox.size.width
        : fromVisualLeft;
    final next = (start: start, width: tabBox.size.width);
    final previous = _pill;
    if (previous == null || (previous.start - next.start).abs() > 0.5 || (previous.width - next.width).abs() > 0.5) {
      setState(() => _pill = next);
    }
  }

  @override
  void didUpdateWidget(TvNavigationDock oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected || oldWidget.tabs != widget.tabs) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _measurePill());
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _measurePill());
  }

  @override
  void dispose() {
    _worlds.dispose();
    for (final node in _nodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (PlatformDetector.isTV() && KidsProfileService.instance.isActiveKids) {
      return ListenableBuilder(listenable: KidsProfileService.instance, builder: (context, _) => _dock(context));
    }
    return _dock(context);
  }

  Widget _dock(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final kids = KidsProfileService.instance.isActiveKids;
    final afterglow =
        PlatformDetector.isTV() &&
        KidsProfileService.instance.usesAfterglow &&
        KidsProfileService.instance.useKidsTheme;
    final accent = afterglow ? cinemaAccent : colors.primary;
    final focusedColor = accent.withValues(alpha: 0.20);
    final focusDuration = afterglow ? KidsStyle.motion(context, 180) : LurokaMotion.of(context, LurokaMotion.fast);
    final pill = _pill;
    // The transparent macOS titlebar puts the traffic lights over the dock's
    // leading edge; reserve their space (it collapses in fullscreen, when
    // the lights auto-hide). MediaQuery-free read at build time.
    final macStartInset = Platform.isMacOS ? DesktopWindowPadding.macOSLeftCurrent : 0.0;
    return Focus(
      canRequestFocus: false,
      onFocusChange: widget.onFocusWithin,
      child: TvHeader(
        child: Padding(
          padding: EdgeInsetsDirectional.only(start: TvHeader.inset + macStartInset, end: TvHeader.inset),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: LayoutBuilder(
              builder: (context, constraints) => Row(
                children: [
                  // The edge menu opens by D-pad-left on TV; a mouse has no
                  // such gesture, so desktop gets a visible trigger. The
                  // menu carries entries that are not tabs (Studios, Watch
                  // Together), so it must stay reachable with a pointer.
                  if (PlatformDetector.isDesktopOS())
                    FocusableWrapper(
                      disableScale: true,
                      borderRadius: 20,
                      semanticLabel: t.tvEdgeMenu.title,
                      onSelect: () => TvEdgeMenuHost.open(context),
                      onNavigateRight: widget.tabs.isEmpty ? null : () => _node(widget.tabs.first.id).requestFocus(),
                      child: const Padding(padding: EdgeInsets.all(8), child: Icon(Icons.menu_rounded, size: 22)),
                    ),
                  if (constraints.maxWidth >= 800 && !kids) const TvHeaderBrand(),
                  if (constraints.maxWidth >= 800 && kids) ...[
                    Text(
                      t.kids.title,
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2.8,
                        fontSize: 17,
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(width: 22),
                  ],
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          // The selection pill sits behind the tabs and glides
                          // between them; it is inside the scroll content, so
                          // it moves with the row when the destinations scroll.
                          if (pill != null && !kids)
                            AnimatedPositionedDirectional(
                              start: pill.start + pill.width * .25,
                              width: pill.width * .5,
                              bottom: 0,
                              height: 3,
                              duration: LurokaMotion.of(context, LurokaMotion.base),
                              curve: LurokaMotion.curve,
                              child: Container(
                                key: const Key('tv_dock_selection_pill'),
                                decoration: BoxDecoration(
                                  color: accent,
                                  borderRadius: BorderRadius.circular(MonoTokens.radiusFull),
                                ),
                              ),
                            )
                          else
                            const SizedBox.shrink(),
                          Row(
                            key: _rowKey,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              for (final (index, tab) in widget.tabs.indexed) ...[
                                if (tab.id == NavigationTabId.search && widget.onWorlds != null)
                                  FocusableWrapper(
                                    focusNode: _worlds,
                                    focusColor: accent,
                                    semanticLabel: t.kidsUi.labelWorlds,
                                    disableScale: true,
                                    borderRadius: 20,
                                    onSelect: widget.onWorlds!,
                                    onNavigateDown: widget.onContent,
                                    onNavigateLeft: index > 0 ? _node(widget.tabs[index - 1].id).requestFocus : null,
                                    onNavigateRight: _node(tab.id).requestFocus,
                                    child: ListenableBuilder(
                                      listenable: _worlds,
                                      builder: (_, _) => AnimatedContainer(
                                        duration: focusDuration,
                                        decoration: BoxDecoration(
                                          color: _worlds.hasFocus ? focusedColor : Colors.transparent,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
                                        child: Text(
                                          t.kidsUi.labelWorlds,
                                          style: TextStyle(
                                            fontSize: 14,
                                            height: 1.35,
                                            color: colors.onSurface.withValues(alpha: _worlds.hasFocus ? 1 : .62),
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 3),
                                  child: FocusableWrapper(
                                    focusNode: _node(tab.id),
                                    focusColor: afterglow ? accent : null,
                                    semanticLabel: tab.getLabel(),
                                    checked: tab.id == widget.selected,
                                    borderRadius: MonoTokens.radiusFull,
                                    disableScale: true,
                                    autoScroll: true,
                                    scrollAlignment: 0.5,
                                    descendantsAreFocusable: false,
                                    onSelect: tab.id == NavigationTabId.libraries && widget.onLibraryPicker != null
                                        ? widget.onLibraryPicker
                                        : () => _activate(tab.id),
                                    enableLongPress:
                                        tab.id == NavigationTabId.libraries && widget.onLibraryPicker != null,
                                    onLongPress: tab.id == NavigationTabId.libraries ? widget.onLibraryPicker : null,
                                    onNavigateDown:
                                        tab.id == NavigationTabId.search ||
                                            (!kids && widget.selected == NavigationTabId.discover)
                                        ? widget.onContent
                                        : () => _activate(tab.id),
                                    onNavigateUp: () {},
                                    onNavigateLeft: widget.onWorlds != null && tab.id == NavigationTabId.search
                                        ? _worlds.requestFocus
                                        : index > 0
                                        ? _node(widget.tabs[index - 1].id).requestFocus
                                        : () => TvEdgeMenuHost.open(context),
                                    onNavigateRight: index < widget.tabs.length - 1
                                        ? widget.onWorlds != null && widget.tabs[index + 1].id == NavigationTabId.search
                                              ? _worlds.requestFocus
                                              : _node(widget.tabs[index + 1].id).requestFocus
                                        : widget.onNavigateToTrailing ?? () {},
                                    onFocusChange: (focus) => setState(
                                      () => _focused = focus
                                          ? tab.id
                                          : _focused == tab.id
                                          ? null
                                          : _focused,
                                    ),
                                    child: AnimatedContainer(
                                      key: _itemKey(tab.id),
                                      duration: focusDuration,
                                      curve: LurokaMotion.curve,
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: _focused == tab.id ? focusedColor : Colors.transparent,
                                        borderRadius: BorderRadius.circular(MonoTokens.radiusFull),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (tab.id == NavigationTabId.search)
                                            AppIcon(
                                              tab.icon,
                                              size: 18,
                                              fill: tab.id == widget.selected ? 1 : 0,
                                              color: colors.onSurface.withValues(
                                                alpha: tab.id == widget.selected ? 1 : 0.62,
                                              ),
                                            ),
                                          if (tab.id != NavigationTabId.search)
                                            Text(
                                              tab.getLabel(),
                                              maxLines: 1,
                                              style: TextStyle(
                                                fontSize: 14,
                                                height: 1.35,
                                                fontWeight: FontWeight.w600,
                                                color: colors.onSurface.withValues(
                                                  alpha: tab.id == widget.selected ? 1 : 0.62,
                                                ),
                                              ),
                                            ),
                                          if (tab.id == NavigationTabId.libraries &&
                                              widget.onLibraryPicker != null) ...[
                                            const SizedBox(width: 5),
                                            Icon(Icons.expand_more_rounded, size: 18, color: colors.onSurface),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (widget.trailing != null) ...[const SizedBox(width: 8), widget.trailing!],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
