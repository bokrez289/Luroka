import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../i18n/strings.g.dart';
import '../../media/media_item.dart';
import '../../profiles/active_profile_provider.dart';
import '../../services/kids_profile_service.dart';
import '../../utils/dialogs.dart';
import '../../utils/error_dialog.dart';
import '../../widgets/dialog_action_button.dart';
import '../../widgets/focusable_list_tile.dart';
import 'parent_access.dart';

Future<void> approveTitleForKids(BuildContext context, MediaItem item) async {
  final active = context.read<ActiveProfileProvider?>();
  final parent = active?.activeId;
  final generation = active?.identityMutationGeneration;
  final kids = KidsProfileService.instance;
  if (parent == null ||
      kids.isActiveKids ||
      kids.activeId != parent ||
      item.serverId == null ||
      kids.childrenOf(parent).isEmpty) {
    return;
  }
  bool current() =>
      context.mounted &&
      active?.activeId == parent &&
      active?.isBinding != true &&
      active?.identityMutationGeneration == generation &&
      kids.activeId == parent;
  if (!await ensureParentAccess(context) || !context.mounted || !current()) return;

  final selection = await showScopedDialog<({String child, bool allow})>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(t.kids.approveForKids),
      scrollable: true,
      content: SizedBox(
        width: 400,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.displayTitle),
            for (final (index, profile)
                in active!.profiles.where((profile) => kids.parentFor(profile.id) == parent).indexed)
              FocusableCheckboxListTile(
                autofocus: index == 0,
                title: Text(profile.displayName),
                value: kids.approvedTitlesFor(profile.id).containsKey(item.globalKey),
                onChanged: (value) => Navigator.of(context).pop((child: profile.id, allow: value == true)),
              ),
          ],
        ),
      ),
      actions: [DialogActionButton(label: t.common.cancel, onPressed: () => Navigator.pop(context))],
    ),
  );
  if (selection == null || !current()) return;
  try {
    await kids.setTitleApproval(
      selection.child,
      parent,
      item.globalKey,
      title: selection.allow ? item.displayTitle : null,
    );
  } catch (_) {
    if (context.mounted && current()) await showErrorDialog(context, t.kids.saveFailed);
  }
}

Future<void> manageKidsApprovedTitles(BuildContext context, String child, String parent) async {
  final kids = KidsProfileService.instance;
  await showScopedDialog<void>(
    context: context,
    builder: (context) => ListenableBuilder(
      listenable: kids,
      builder: (context, _) {
        final titles = kids.activeId == parent && kids.parentFor(child) == parent
            ? kids.approvedTitlesFor(child).entries.toList()
            : <MapEntry<String, String>>[];
        titles.sort((a, b) => a.value.toLowerCase().compareTo(b.value.toLowerCase()));
        return AlertDialog(
          title: Text(t.kids.approvedTitles),
          content: SizedBox(
            width: 420,
            height: 300,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.kids.approvedOnlyHint),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView.builder(
                    itemCount: titles.length,
                    itemBuilder: (context, index) {
                      final title = titles[index];
                      return FocusableListTile(
                        key: ValueKey(title.key),
                        title: Text(title.value),
                        trailing: const Icon(Icons.remove_circle_outline),
                        onTap: () async {
                          final confirmed = await showConfirmDialog(
                            context,
                            title: t.common.delete,
                            message: title.value,
                            confirmText: t.common.delete,
                            isDestructive: true,
                          );
                          if (!confirmed || !context.mounted) return;
                          try {
                            await kids.setTitleApproval(child, parent, title.key);
                          } catch (_) {
                            if (context.mounted) await showErrorDialog(context, t.kids.saveFailed);
                          }
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          actions: [DialogActionButton(label: t.common.close, onPressed: () => Navigator.pop(context))],
        );
      },
    ),
  );
}
