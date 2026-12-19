import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../focus/key_event_utils.dart';
import '../../i18n/strings.g.dart';
import '../../media/library_first_character.dart';
import '../../widgets/clickable_cursor.dart';
import '../../utils/platform_detector.dart';
import 'alpha_jump_helper.dart';

/// Vertical strip of letters for jumping through sorted library items.
///
/// Pre-computes a cumulative index map from [firstCharacters] data so that
/// tapping a letter triggers [onJump] with the item index where that letter
/// begins. Alphabet-sized lists stay complete and compact vertically when
/// needed; larger character sets are thinned to the highest-count letters.
/// Supports both touch (tap/drag) and D-pad (up/down/select) input.
class AlphaJumpBar extends StatefulWidget {
  final List<LibraryFirstCharacter> firstCharacters;
  final void Function(int targetIndex) onJump;
  final bool descending;
  final bool horizontal;
  final VoidCallback? onReset;

  /// The letter currently visible at the top of the grid, derived from the
  /// actual item's sort title by the parent widget.
  final String currentLetter;
  final FocusNode? focusNode;
  final VoidCallback? onNavigateLeft;
  final VoidCallback? onNavigateRight;
  final VoidCallback? onBack;

  const AlphaJumpBar({
    super.key,
    required this.firstCharacters,
    required this.onJump,
    required this.currentLetter,
    this.descending = false,
    this.horizontal = false,
    this.onReset,
    this.focusNode,
    this.onNavigateLeft,
    this.onNavigateRight,
    this.onBack,
  });

  @override
  State<AlphaJumpBar> createState() => _AlphaJumpBarState();
}

class _AlphaJumpBarState extends State<AlphaJumpBar> {
  late AlphaJumpHelper _helper;

  /// Subset of letters actually rendered, filtered by available height.
  List<String> _displayed = const [];

  /// Cached max-letter count from the last layout pass.
  int _lastMaxLetters = -1;

  /// Currently highlighted letter index (for D-pad navigation).
  int _highlightedIndex = 0;

  /// Whether this bar currently has focus (for D-pad mode).
  bool _hasFocus = false;

  /// Debounce timer for keyboard-driven jumps.
  Timer? _debounce;

  /// Minimum vertical space per letter slot.
  static const double _minLetterHeight = 20.0;

  /// Keep canonical alphabet bars complete instead of hiding trailing letters
  /// on shorter TV viewports.
  static const int _maxCompactLetterCount = 27;

  @override
  void initState() {
    super.initState();
    _helper = AlphaJumpHelper(widget.firstCharacters, descending: widget.descending);
    _displayed = _helper.letters;
  }

  @override
  void didUpdateWidget(AlphaJumpBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.firstCharacters != widget.firstCharacters || oldWidget.descending != widget.descending) {
      _helper = AlphaJumpHelper(widget.firstCharacters, descending: widget.descending);
      _lastMaxLetters = -1; // force recompute in next layout
      _displayed = _helper.letters;
      _clampHighlight();
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _clampHighlight() {
    if (_displayed.isNotEmpty) {
      _highlightedIndex = _highlightedIndex.clamp(widget.onReset == null ? 0 : -1, _displayed.length - 1);
    } else {
      _highlightedIndex = 0;
    }
  }

  /// Recompute [_displayed] if the available letter count changed.
  void _updateDisplayed(double availableHeight) {
    final maxLetters = (availableHeight / _minLetterHeight).floor();
    if (maxLetters == _lastMaxLetters) return;
    _lastMaxLetters = maxLetters;
    _displayed = _helper.letters.length <= _maxCompactLetterCount
        ? _helper.letters
        : _helper.displayLetters(maxLetters);
    _clampHighlight();
  }

  /// Find the nearest displayed letter at or before [letter] in the full list.
  /// Returns an empty string when [letter] is empty so callers can render an
  /// "unhighlighted" state — important for the Jellyfin filter UX where no
  /// letter is selected by default.
  String _nearestDisplayed(String letter) {
    if (letter.isEmpty) return '';
    if (_displayed.isEmpty) return letter;
    if (_displayed.contains(letter)) return letter;
    final pos = _helper.letters.indexOf(letter);
    if (pos < 0) return _displayed.first;
    String result = _displayed.first;
    for (final dl in _displayed) {
      final dlPos = _helper.letters.indexOf(dl);
      if (dlPos <= pos) result = dl;
    }
    return result;
  }

  void _jumpToLetter(String letter) {
    final index = _helper.indexForLetter(letter);
    if (index != null) {
      widget.onJump(index);
    }
  }

  /// Schedule a debounced jump to the currently highlighted letter.
  void _debouncedJump() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 150), () {
      if (_highlightedIndex >= 0 && _highlightedIndex < _displayed.length) {
        _jumpToLetter(_displayed[_highlightedIndex]);
      }
    });
  }

  /// Resolves a vertical drag position to a displayed-letter index.
  int _letterIndexFromDy(double dy, double totalHeight) {
    if (_displayed.isEmpty) return 0;
    final index = (dy / totalHeight * _displayed.length).floor();
    return index.clamp(0, _displayed.length - 1);
  }

  KeyEventResult _handleKeyEvent(FocusNode _, KeyEvent event) {
    final selectResult = handleOneShotSelect(event, () {
      if (_highlightedIndex == -1) {
        widget.onReset?.call();
      } else if (_highlightedIndex < _displayed.length) {
        _jumpToLetter(_displayed[_highlightedIndex]);
      }
    });
    if (selectResult != KeyEventResult.ignored) return selectResult;
    if (widget.onBack != null) {
      final backResult = handleBackKeyAction(event, widget.onBack!);
      if (backResult != KeyEventResult.ignored) return backResult;
    }

    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }

    if (widget.horizontal &&
        (event.logicalKey == LogicalKeyboardKey.arrowUp || event.logicalKey == LogicalKeyboardKey.arrowDown)) {
      widget.onBack?.call();
      return KeyEventResult.handled;
    }
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final previous = rtl ? LogicalKeyboardKey.arrowRight : LogicalKeyboardKey.arrowLeft;
    final next = rtl ? LogicalKeyboardKey.arrowLeft : LogicalKeyboardKey.arrowRight;
    if (event.logicalKey == (widget.horizontal ? previous : LogicalKeyboardKey.arrowUp)) {
      if (_highlightedIndex > (widget.onReset == null ? 0 : -1)) {
        setState(() => _highlightedIndex--);
        if (!PlatformDetector.isTV()) _debouncedJump();
      } else if (widget.horizontal && !rtl) {
        widget.onNavigateLeft?.call();
      }
      return KeyEventResult.handled;
    }
    if (event.logicalKey == (widget.horizontal ? next : LogicalKeyboardKey.arrowDown)) {
      if (_highlightedIndex < _displayed.length - 1) {
        setState(() => _highlightedIndex++);
        if (!PlatformDetector.isTV()) _debouncedJump();
      } else if (widget.horizontal && rtl) {
        widget.onNavigateLeft?.call();
      }
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
      widget.onNavigateLeft?.call();
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowRight && widget.onNavigateRight != null) {
      widget.onNavigateRight!();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Focus(
      focusNode: widget.focusNode,
      onKeyEvent: _handleKeyEvent,
      onFocusChange: (hasFocus) {
        setState(() {
          _hasFocus = hasFocus;
          if (hasFocus) {
            final displayed = _nearestDisplayed(widget.currentLetter);
            final idx = _displayed.indexOf(displayed);
            // Selecting the active letter again resets the filter.
            if (idx >= 0) {
              _highlightedIndex = idx;
            } else if (widget.horizontal) {
              _highlightedIndex = 0;
            }
          }
        });
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (widget.horizontal) {
            _updateDisplayed(constraints.maxWidth);
            final current = _nearestDisplayed(widget.currentLetter);
            final size = constraints.maxHeight.clamp(20.0, 40.0);
            final resetFocused = _hasFocus && _highlightedIndex == -1;
            return Semantics(
              label: t.accessibility.alphabetNavigation,
              container: true,
              explicitChildNodes: true,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: _hasFocus ? colorScheme.surfaceContainerHighest : null,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    if (widget.onReset != null)
                      Flexible(
                        flex: 2,
                        fit: FlexFit.tight,
                        child: Semantics(
                          button: true,
                          selected: current.isEmpty,
                          child: GestureDetector(
                            onTap: widget.onReset,
                            child: Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: resetFocused ? colorScheme.primary : null,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  t.libraries.all,
                                  style: TextStyle(
                                    fontSize: size * .42,
                                    fontWeight: FontWeight.w600,
                                    color: resetFocused
                                        ? colorScheme.onPrimary
                                        : current.isEmpty
                                        ? colorScheme.primary
                                        : colorScheme.onSurface,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    for (final (i, letter) in _displayed.indexed)
                      Expanded(
                        child: Builder(
                          builder: (context) {
                            final active = _hasFocus ? _highlightedIndex == i : letter == current;
                            return Semantics(
                              button: true,
                              selected: active,
                              child: GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () => _jumpToLetter(letter),
                                child: Center(
                                  child: Container(
                                    width: size,
                                    height: size,
                                    alignment: Alignment.center,
                                    decoration: active
                                        ? BoxDecoration(shape: BoxShape.circle, color: colorScheme.primary)
                                        : null,
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        letter,
                                        maxLines: 1,
                                        style: TextStyle(
                                          fontSize: size * .42,
                                          fontWeight: active ? FontWeight.bold : FontWeight.w500,
                                          color: active ? colorScheme.onPrimary : colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            );
          }
          _updateDisplayed(constraints.maxHeight);

          if (_displayed.isEmpty) return const SizedBox.shrink();

          final currentLetter = _nearestDisplayed(widget.currentLetter);
          final letterSlotHeight = constraints.maxHeight / _displayed.length;
          final markerSize = (letterSlotHeight - 2).clamp(10.0, PlatformDetector.isTV() ? 24.0 : 18.0).toDouble();
          final fontSize = (letterSlotHeight * (PlatformDetector.isTV() ? 0.72 : 0.58))
              .clamp(PlatformDetector.isTV() ? 10.0 : 7.0, PlatformDetector.isTV() ? 14.0 : 10.0)
              .toDouble();

          return Semantics(
            container: true,
            explicitChildNodes: true,
            label: t.accessibility.alphabetNavigation,
            child: ClickableCursor(
              child: GestureDetector(
                excludeFromSemantics: true,
                behavior: HitTestBehavior.opaque,
                onTapUp: (details) {
                  final idx = _letterIndexFromDy(details.localPosition.dy, constraints.maxHeight);
                  setState(() => _highlightedIndex = idx);
                  _jumpToLetter(_displayed[idx]);
                },
                onVerticalDragUpdate: (details) {
                  final idx = _letterIndexFromDy(details.localPosition.dy, constraints.maxHeight);
                  if (idx != _highlightedIndex) {
                    setState(() => _highlightedIndex = idx);
                    if (PlatformDetector.isMobile(context)) {
                      _debouncedJump();
                    } else {
                      _jumpToLetter(_displayed[idx]);
                    }
                  }
                },
                child: Container(
                  width: PlatformDetector.isTV() ? 32 : 20,
                  decoration: BoxDecoration(
                    color: _hasFocus ? colorScheme.surfaceContainerHighest : colorScheme.surface.withValues(alpha: 0.7),
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                  ),
                  foregroundDecoration: _hasFocus
                      ? BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: colorScheme.primary, width: 1.5),
                        )
                      : null,
                  child: Column(
                    mainAxisAlignment: .spaceEvenly,
                    children: List.generate(_displayed.length, (i) {
                      final letter = _displayed[i];
                      final isCurrent = letter == currentLetter && !_hasFocus;
                      final isHighlighted = _hasFocus && i == _highlightedIndex;

                      BoxDecoration? decoration;
                      if (isHighlighted) {
                        decoration = BoxDecoration(color: colorScheme.primary, shape: BoxShape.circle);
                      } else if (isCurrent) {
                        decoration = BoxDecoration(
                          color: colorScheme.primary.withValues(alpha: 0.3),
                          shape: BoxShape.circle,
                        );
                      }

                      Color letterColor;
                      if (isHighlighted) {
                        letterColor = colorScheme.onPrimary;
                      } else if (isCurrent) {
                        letterColor = colorScheme.primary;
                      } else {
                        letterColor = colorScheme.onSurface;
                      }

                      return Semantics(
                        button: true,
                        selected: isCurrent || isHighlighted,
                        label: letter,
                        excludeSemantics: true,
                        onTap: () {
                          setState(() => _highlightedIndex = i);
                          _jumpToLetter(letter);
                        },
                        child: SizedBox(
                          height: letterSlotHeight,
                          child: Center(
                            child: Container(
                              width: markerSize,
                              height: markerSize,
                              decoration: decoration,
                              alignment: .center,
                              child: Text(
                                letter,
                                textScaler: TextScaler.noScaling,
                                style: TextStyle(
                                  fontSize: fontSize,
                                  height: 1,
                                  fontWeight: (isCurrent || isHighlighted) ? FontWeight.bold : FontWeight.normal,
                                  color: letterColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
