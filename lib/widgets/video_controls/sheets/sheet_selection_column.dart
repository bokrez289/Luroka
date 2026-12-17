import 'dart:async';

import 'package:flutter/material.dart';

import '../../../utils/scroll_utils.dart';
import '../../../widgets/overlay_sheet.dart';
import 'sheet_column_header.dart';
import 'base_video_control_sheet.dart';
import 'player_quick_choice.dart';

/// Per-row handle handed to [SheetSelectionColumn.itemBuilder].
abstract class SheetSelectionColumnScope {
  /// Key for the row at [index]. Only the first row is keyed, so the one-time
  /// initial scroll can measure a real item height.
  Key? keyFor(int index);

  FocusNode? focusNodeFor(int index);
  bool get quickTiles;

  /// Runs an async selection: re-entrant taps are ignored while one is in
  /// flight, a progress bar is shown meanwhile, and the sheet is closed once
  /// [action] completes.
  void runExclusive(Future<void> Function() action);
}

/// Shared scaffold for the selectable columns inside the video control sheets:
/// an optional header, a one-shot scroll to the selected row, the async
/// selection guard, the scrolling list, and an optional footer.
class SheetSelectionColumn extends StatefulWidget {
  /// Header text, or null to omit the header entirely.
  final String? headerLabel;
  final int itemCount;

  /// Row to scroll into view on first build; ignored when null or <= 0.
  final int? initialIndex;
  final Widget Function(BuildContext context, int index, SheetSelectionColumnScope scope) itemBuilder;
  final List<Widget> footer;
  final bool closeOnSelection;
  final bool focusSelected;
  final bool pinFirst;
  final String? quickTrayTitle;
  final String? quickTrayDetailsLabel;
  final bool scrollFooter;

  const SheetSelectionColumn({
    super.key,
    this.headerLabel,
    required this.itemCount,
    required this.initialIndex,
    required this.itemBuilder,
    this.footer = const [],
    this.closeOnSelection = true,
    this.focusSelected = false,
    this.pinFirst = false,
    this.quickTrayTitle,
    this.quickTrayDetailsLabel,
    this.scrollFooter = false,
  });

  @override
  State<SheetSelectionColumn> createState() => _SheetSelectionColumnState();
}

class _SheetSelectionColumnState extends State<SheetSelectionColumn> implements SheetSelectionColumnScope {
  final _initialScroll = InitialItemScrollController();
  final _selectedFocus = FocusNode(debugLabel: 'PlayerSelectedOption');
  bool _selectionPending = false;
  late final int _openingIndex;

  @override
  void initState() {
    super.initState();
    _openingIndex = (widget.initialIndex ?? 0).clamp(0, widget.itemCount > 0 ? widget.itemCount - 1 : 0);
    if (!widget.focusSelected) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final target = _selectedFocus.context;
        if (!mounted || target == null || !_selectedFocus.canRequestFocus) return;
        _selectedFocus.requestFocus();
        Scrollable.ensureVisible(target);
      });
    });
  }

  @override
  void dispose() {
    _initialScroll.dispose();
    _selectedFocus.dispose();
    super.dispose();
  }

  @override
  Key? keyFor(int index) => index == 0 ? _initialScroll.firstItemKey : null;

  @override
  FocusNode? focusNodeFor(int index) => widget.focusSelected && index == _openingIndex ? _selectedFocus : null;

  @override
  bool get quickTiles => widget.quickTrayTitle != null;

  @override
  void runExclusive(Future<void> Function() action) => unawaited(_select(action));

  Future<void> _select(Future<void> Function() action) async {
    if (_selectionPending) return;
    setState(() => _selectionPending = true);
    try {
      await action();
      if (mounted && widget.closeOnSelection) OverlaySheetController.of(context).close();
    } finally {
      if (mounted) setState(() => _selectionPending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.quickTrayTitle case final title?) return _buildQuickTray(context, title);
    if (!widget.focusSelected) _initialScroll.maybeScrollTo(widget.initialIndex);

    return Column(
      mainAxisSize: .min,
      children: [
        if (widget.headerLabel != null) SheetColumnHeader(label: widget.headerLabel!),
        // Reserve the bar's 2px unconditionally: growing the column mid-tap
        // would nudge a content-sized sheet, and the host eases that as a twitch.
        SizedBox(height: 2, child: _selectionPending ? const LinearProgressIndicator(minHeight: 2) : null),
        if (widget.pinFirst && widget.itemCount > 0) widget.itemBuilder(context, 0, this),
        Flexible(
          child: widget.focusSelected
              ? SingleChildScrollView(
                  child: Column(
                    children: [
                      for (var index = widget.pinFirst ? 1 : 0; index < widget.itemCount; index++)
                        widget.itemBuilder(context, index, this),
                    ],
                  ),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  controller: _initialScroll.controller,
                  itemCount: widget.itemCount + (widget.scrollFooter ? widget.footer.length : 0),
                  itemBuilder: (context, index) => index < widget.itemCount
                      ? widget.itemBuilder(context, index, this)
                      : widget.footer[index - widget.itemCount],
                ),
        ),
        if (!widget.scrollFooter) ...widget.footer,
      ],
    );
  }

  Widget _buildQuickTray(BuildContext context, String title) {
    return LayoutBuilder(
      builder: (context, bounds) {
        final minimumWidth = MediaQuery.textScalerOf(context).scale(96);
        final slots = ((bounds.maxWidth - 16) / minimumWidth).floor().clamp(2, 4);
        final showDetails = widget.itemCount > slots || widget.footer.isNotEmpty;
        final count = showDetails ? slots - 1 : slots;
        final indices = {for (var index = 0; index < count && index < widget.itemCount; index++) index};
        final selected = widget.initialIndex;
        if (selected != null && selected >= 0 && selected < widget.itemCount && !indices.contains(selected)) {
          indices.remove(indices.last);
          indices.add(selected);
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 2, child: _selectionPending ? const LinearProgressIndicator(minHeight: 2) : null),
              const SizedBox(height: 5),
              IntrinsicHeight(
                child: Row(
                  spacing: 5,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final index in indices) Expanded(child: widget.itemBuilder(context, index, this)),
                    if (showDetails)
                      Expanded(
                        child: PlayerQuickChoice(
                          key: const ValueKey('phone_player_all_choices'),
                          label: widget.quickTrayDetailsLabel!,
                          indicator: const Icon(Icons.chevron_right_rounded, size: 15),
                          onTap: () => unawaited(
                            OverlaySheetController.of(context).push<void>(
                              builder: (context) => BaseVideoControlSheet(
                                title: title,
                                icon: Icons.tune_rounded,
                                phonePopover: true,
                                onBack: OverlaySheetController.of(context).pop,
                                child: SheetSelectionColumn(
                                  initialIndex: widget.initialIndex,
                                  itemCount: widget.itemCount,
                                  itemBuilder: widget.itemBuilder,
                                  footer: widget.footer,
                                  scrollFooter: true,
                                  closeOnSelection: widget.closeOnSelection,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
