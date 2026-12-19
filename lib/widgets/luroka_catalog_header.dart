import 'package:flutter/material.dart';

import '../focus/focusable_button.dart';
import '../i18n/strings.g.dart';
import 'options_chips_bar.dart';

class LurokaCatalogHeader extends StatelessWidget {
  const LurokaCatalogHeader({
    super.key,
    required this.options,
    required this.count,
    required this.loading,
    this.countIsLowerBound = false,
    this.activeFilters = const [],
    this.onClearFilters,
    this.trailing,
  });
  final List<OptionsChipDescriptor> options;
  final int count;
  final bool loading;
  final bool countIsLowerBound;
  final List<({String label, VoidCallback remove})> activeFilters;
  final VoidCallback? onClearFilters;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  flex: MediaQuery.sizeOf(context).width >= 700 ? 4 : 1,
                  child: loading && count == 0
                      ? const SizedBox.shrink()
                      : Text(
                          '${t.discover.titleCount(n: count)}${countIsLowerBound ? '+' : ''}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelMedium?.copyWith(color: colors.onSurfaceVariant),
                        ),
                ),
                for (final (index, option) in options.indexed)
                  Flexible(
                    child: Tooltip(
                      message: option.label,
                      child: FocusableButton(
                        key: option.anchorKey,
                        focusNode: option.focusNode,
                        onPressed: option.onPressed,
                        onNavigateDown: option.onNavigateDown,
                        onNavigateUp: option.onNavigateUp,
                        onBack: option.onBack,
                        child: index == 0 && options.length == 2 && MediaQuery.sizeOf(context).width < 600
                            ? IconButton(onPressed: option.onPressed, icon: Icon(option.icon))
                            : TextButton.icon(
                                onPressed: option.onPressed,
                                style: TextButton.styleFrom(
                                  foregroundColor: colors.onSurface,
                                  padding: const EdgeInsets.symmetric(horizontal: 6),
                                ),
                                icon: Icon(option.icon, size: 17),
                                label: Text(
                                  option.label,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                                ),
                              ),
                      ),
                    ),
                  ),
                ?trailing,
              ],
            ),
          ),
          if (activeFilters.isNotEmpty)
            SizedBox(
              height: 38 * (MediaQuery.textScalerOf(context).scale(12) / 12).clamp(1, 2),
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  for (final filter in activeFilters)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 6),
                      child: InputChip(
                        label: Text(filter.label, maxLines: 1, overflow: TextOverflow.ellipsis),
                        onDeleted: filter.remove,
                        visualDensity: VisualDensity.compact,
                        labelStyle: Theme.of(context).textTheme.labelSmall,
                      ),
                    ),
                  if (onClearFilters != null) TextButton(onPressed: onClearFilters, child: Text(t.common.clear)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
