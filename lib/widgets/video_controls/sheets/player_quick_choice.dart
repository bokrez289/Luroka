import 'package:flutter/material.dart';

/// One choice in the phone player's horizontal tray. The surrounding selector
/// owns the action and selection state, just as it does for the list rows.
class PlayerQuickChoice extends StatelessWidget {
  final String label;
  final String? detail;
  final bool selected;
  final Widget? indicator;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const PlayerQuickChoice({
    super.key,
    required this.label,
    this.detail,
    this.selected = false,
    this.indicator,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(9),
      side: BorderSide(color: selected ? colors.primary : colors.outlineVariant),
    );
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? colors.primary.withValues(alpha: .16) : colors.surfaceContainerHigh,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          onLongPress: onLongPress,
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      if (detail != null && detail!.isNotEmpty)
                        Text(
                          detail!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant),
                        ),
                    ],
                  ),
                ),
                if (indicator != null)
                  indicator!
                else if (selected)
                  Icon(Icons.check_rounded, color: colors.primary, size: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
