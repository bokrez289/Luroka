import 'package:flutter/material.dart';
import 'package:luroka/widgets/app_icon.dart';

import '../../focus/focus_theme.dart';
import '../../focus/focusable_wrapper.dart';
import 'widgets/player_focus_disc.dart';
import 'widgets/tv_playback_layout.dart';

/// A standardized icon button for the video player's control rows.
///
/// Guarantees a 40px tap target without changing the idle appearance. With a
/// [focusNode] it is D-pad/keyboard focusable and shows the player's focus
/// treatment: a solid disc with the icon inverted ([PlayerFocusDisc]), scaled
/// by [FocusTheme.playerControlFocusScale]. With a [label] it becomes a pill
/// showing the icon and the label, and the focus fill follows the pill.
class VideoControlButton extends StatelessWidget {
  final IconData icon;

  final VoidCallback? onPressed;

  /// The color of the icon. Defaults to white, or amber if [isActive] is true.
  final Color? color;

  final double iconSize;

  /// Optional tooltip text shown on hover or long press.
  final String? tooltip;

  /// Optional visible text beside the icon, for an action an icon alone does
  /// not name. Unlike [tooltip] it stays readable under D-pad focus, where a
  /// tooltip never shows. The text ellipsizes to fit, so a labelled button
  /// needs a bounded width (e.g. under `Expanded`); the icon always shows.
  final String? label;

  /// Optional semantic label for screen readers.
  /// If not provided, falls back to [label], then [tooltip].
  final String? semanticLabel;

  /// Optional current value announced after [semanticLabel].
  final String? semanticValue;

  /// Optional checked state for toggle-style controls.
  final bool? checked;

  /// Whether this button represents an active state (e.g., a feature is enabled).
  /// When true, the icon color defaults to amber instead of white.
  final bool isActive;

  /// Optional FocusNode for D-pad/keyboard navigation.
  /// When provided, the button becomes focusable with visual focus indicator.
  final FocusNode? focusNode;

  /// Custom key event handler for focus navigation.
  final KeyEventResult Function(FocusNode, KeyEvent)? onKeyEvent;

  final ValueChanged<bool>? onFocusChange;

  final bool autofocus;
  final bool emphasized;
  final bool autoScroll;
  final bool compact;
  final bool wrapLabel;

  const VideoControlButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.color,
    this.iconSize = 24,
    this.tooltip,
    this.label,
    this.semanticLabel,
    this.semanticValue,
    this.checked,
    this.isActive = false,
    this.focusNode,
    this.onKeyEvent,
    this.onFocusChange,
    this.autofocus = false,
    this.emphasized = false,
    this.autoScroll = false,
    this.compact = false,
    this.wrapLabel = false,
  });

  @override
  Widget build(BuildContext context) {
    final idleColor = color ?? (isActive ? Theme.of(context).colorScheme.primary : Colors.white);
    final label = this.label;
    final scale = compact ? tvPlaybackScale(context) : 1.0;
    final effectiveSemanticLabel = semanticLabel ?? label ?? tooltip;

    Widget caption(String text, Color color) {
      final title = Text(
        text,
        maxLines: !compact && wrapLabel ? 2 : 1,
        softWrap: !compact && wrapLabel,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: color, fontSize: compact ? 15 * scale : 14, fontWeight: FontWeight.w600),
      );
      return compact
          ? FittedBox(fit: BoxFit.scaleDown, alignment: AlignmentDirectional.centerStart, child: title)
          : title;
    }

    Widget button(Color iconColor) => label == null
        ? IconButton(
            icon: AppIcon(icon, fill: 1, color: iconColor, size: iconSize),
            iconSize: iconSize,
            onPressed: onPressed,
            tooltip: tooltip,
            padding: compact ? const EdgeInsets.all(6) : null,
            constraints: BoxConstraints(
              minWidth: emphasized ? (compact ? 56 * scale : 56) : (compact ? 44 * scale : 44),
              minHeight: emphasized ? (compact ? 56 * scale : 56) : 44,
            ),
          )
        : Tooltip(
            message: tooltip ?? label,
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: onPressed,
                customBorder: const StadiumBorder(),
                child: SizedBox(
                  height: emphasized ? 56 : 44 * scale,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: compact ? 9 * scale : 12),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppIcon(icon, fill: 1, color: iconColor, size: iconSize * scale),
                        SizedBox(width: compact ? 4 : 6),
                        Flexible(child: caption(label, iconColor)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );

    if (focusNode != null) {
      return FocusableWrapper(
        focusNode: focusNode,
        onSelect: onPressed,
        onKeyEvent: onKeyEvent,
        onFocusChange: onFocusChange,
        autofocus: autofocus,
        semanticLabel: effectiveSemanticLabel,
        semanticValue: semanticValue,
        checked: checked,
        autoScroll: autoScroll,
        delegateFocusBorder: true,
        focusScale: FocusTheme.playerControlFocusScale,
        child: PlayerFocusDisc(
          iconColor: idleColor,
          isActive: isActive,
          emphasized: emphasized,
          borderRadius: label == null ? null : const BorderRadius.all(Radius.circular(20)),
          builder: (context, iconColor) => button(iconColor),
        ),
      );
    }

    if (effectiveSemanticLabel == null) return button(idleColor);
    return Semantics(
      label: effectiveSemanticLabel,
      value: semanticValue,
      button: true,
      enabled: onPressed != null,
      checked: checked,
      onTap: onPressed,
      excludeSemantics: true,
      child: button(idleColor),
    );
  }
}
