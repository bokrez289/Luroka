import '../../i18n/kids_labels.dart';
import '../../focus/focusable_button.dart';
import '../../widgets/kids/kids_avatar.dart';
import 'kids_radio.dart';
import 'dart:io';
import '../../utils/platform_detector.dart';
import '../../widgets/kids/kids_avatar_chooser.dart';
import '../downloads/downloads_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../profiles/active_profile_provider.dart';
import '../../widgets/app_menu.dart';
import '../../widgets/profile_menu.dart';

import '../../i18n/strings.g.dart';
import '../../services/kids_profile_service.dart';
import '../../utils/error_dialog.dart';
import '../../widgets/kids/kids_atmosphere_picker.dart';
import '../../widgets/focused_scroll_scaffold.dart';
import 'profile_switch_screen.dart';

class KidsProfileMenu extends StatelessWidget {
  const KidsProfileMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ActiveProfileProvider>();
    final kids = KidsProfileService.instance;
    final owner = kids.activeId;
    if (owner == null || !kids.isActiveKids) return const SizedBox.shrink();
    return AppMenuButton<String>(
      tooltip: t.kids.profiles,
      icon: KidsAvatar(avatar: kids.avatarFor(owner), size: 38, older: kids.usesAfterglow),
      adaptiveSheet: true,
      anchorAlignment: AppMenuAnchorAlignment.end,
      entriesBuilder: (_) => buildProfileMenuEntries(
        provider: provider,
        isKids: true,
        showDownloads: false,
        showWatchTogether: false,
        showCustomizeHome: false,
      ),
      onSelected: (choice) {
        if (!context.mounted || kids.activeId != owner || !kids.isActiveKids || provider.isBinding) return;
        if (choice == 'switch_profile') {
          Navigator.of(
            context,
            rootNavigator: true,
          ).push(MaterialPageRoute<void>(builder: (_) => const ProfileSwitchScreen()));
        } else if (choice == 'settings') {
          Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const KidsSettingsScreen()));
        }
      },
    );
  }
}

class _KidsHomeOrder extends StatelessWidget {
  const _KidsHomeOrder({required this.owner});
  final String owner;

  String _label(String id) => switch (id) {
    'resume' => t.kidsHome.keepWatching,
    'worlds' => t.kidsUi.labelExploreWorlds,
    'kids.replay' => t.kids.watchAgain,
    'kids.favorites' => t.kids.myFavorites,
    'kids.parentPicks' => t.kidsUi.labelParentPicks,
    'kids.newEpisodes' => t.kids.newEpisodesOfMyShows,
    'movies' => t.kidsShelf.movieShelf,
    'shows' => t.kidsShelf.showShelf,
    'because' => t.kidsUi.labelBecauseYouLove,
    'new' => t.kidsUi.labelNewForYou,
    _ => kidsLabel(id.replaceFirst('kids.collection.', '')),
  };

  @override
  Widget build(BuildContext context) {
    final kids = KidsProfileService.instance;
    Future<void> save(List<String>? order) async {
      try {
        await kids.setHomeOrder(owner, order);
      } catch (_) {
        if (context.mounted) await showErrorDialog(context, t.kids.saveFailed);
      }
    }

    return ListenableBuilder(
      listenable: kids,
      builder: (context, _) {
        final rows = kids.homeRowsFor(owner);
        Widget arrow(int i, int delta) {
          final next = i + delta;
          final enabled = next >= 0 && next < rows.length;
          void move() {
            final updated = rows.toList();
            updated.insert(next, updated.removeAt(i));
            save(updated);
            WidgetsBinding.instance.addPostFrameCallback((_) {
              final focus = FocusManager.instance.primaryFocus?.context;
              if (focus != null && context.mounted && ModalRoute.of(context)?.isCurrent == true) {
                Scrollable.ensureVisible(focus, alignment: .5);
              }
            });
          }

          return FocusableButton(
            key: ValueKey('${rows[i]}:$delta'),
            autofocus: i == 0 && delta == 1,
            onPressed: enabled ? move : null,
            unfocusedOpacity: 1,
            child: IconButton(
              tooltip: delta < 0 ? t.homeLayout.moveUp : t.homeLayout.moveDown,
              icon: Icon(delta < 0 ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded),
              onPressed: enabled ? move : null,
            ),
          );
        }

        return FocusedScrollScaffold(
          title: Text(t.homeLayout.rows),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    for (var i = 0; i < rows.length; i++)
                      ListTile(
                        key: ValueKey(rows[i]),
                        leading: Text('${i + 1}'),
                        title: Text(_label(rows[i])),
                        trailing: Row(mainAxisSize: MainAxisSize.min, children: [arrow(i, -1), arrow(i, 1)]),
                      ),
                    TextButton(onPressed: () => save(null), child: Text(t.settings.resetToDefault)),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Kids may personalize their own appearance, but cannot edit restrictions.
class KidsSettingsScreen extends StatelessWidget {
  const KidsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: KidsProfileService.instance,
    builder: (context, _) {
      final kids = KidsProfileService.instance;
      final id = kids.activeId;
      final older = id != null && kids.isActiveKids && kids.themeFor(id) && kids.olderLayoutFor(id);
      void openOrder() =>
          Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => _KidsHomeOrder(owner: id!)));
      return FocusedScrollScaffold(
        title: Text(t.kids.title),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(24),
            sliver: SliverList.list(
              children: [
                if (id != null && kids.isKids(id) && kids.themeFor(id)) ...[
                  if (older) ...[
                    AfterglowPicker(
                      autofocus: PlatformDetector.isTV(),
                      scene: kids.sceneFor(id),
                      onChanged: (value) async {
                        try {
                          await kids.setPresentation(id, scene: value);
                        } catch (_) {
                          if (context.mounted) await showErrorDialog(context, t.kids.saveFailed);
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                  ],
                  FocusableButton(
                    onPressed: openOrder,
                    borderRadius: 16,
                    unfocusedOpacity: 1,
                    child: ListTile(
                      leading: const Icon(Icons.swap_vert_rounded),
                      title: Text(t.homeLayout.rows),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: openOrder,
                    ),
                  ),
                  const SizedBox(height: 12),
                  KidsAtmospherePicker(
                    value: kids.atmosphereFor(id),
                    scene: kids.sceneFor(id),
                    onChanged: (choice) async {
                      try {
                        await kids.setActiveAtmosphere(choice);
                      } catch (_) {
                        if (context.mounted) await showErrorDialog(context, t.kids.saveFailed);
                      }
                    },
                  ),
                  const SizedBox(height: 24),
                ],
                if (id != null && kids.isActiveKids && kids.radioKeys(id).isNotEmpty)
                  ListTile(
                    leading: const Icon(Icons.headphones_rounded),
                    title: Text(t.kidsUi.labelKidsRadio),
                    subtitle: Text(t.kidsUi.labelMusicAndStoriesPickedByAParent),
                    onTap: () =>
                        Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => KidsRadio(child: id))),
                  ),
                if (id != null && kids.isKids(id) && !PlatformDetector.isAppleTV())
                  ListTile(
                    leading: const Icon(Icons.flight_rounded),
                    title: Text(t.kidsUi.labelTravelMyDownloads),
                    onTap: () => Navigator.of(context).push(DownloadsScreen.route()),
                  ),
                if (id != null && kids.isActiveKids && kids.approvedOnlyFor(id))
                  for (final entry in kids.offers(id).entries)
                    if (!kids.hiddenKeys(id).contains(entry.key) && !kids.approvedTitlesFor(id).containsKey(entry.key))
                      ListTile(
                        title: Text(entry.value),
                        subtitle: Text(
                          kids.requests(id).contains(entry.key)
                              ? t.kidsUi.labelWaitingForAParent
                              : t.kidsUi.labelAskAParent,
                        ),
                        onTap: kids.requests(id).contains(entry.key)
                            ? null
                            : () async {
                                try {
                                  await kids.request(id, entry.key);
                                } catch (_) {
                                  if (context.mounted) await showErrorDialog(context, t.kids.saveFailed);
                                }
                              },
                      ),
                Text(t.kids.manageFromAdult),
                const SizedBox(height: 24),
                FilledButton(
                  autofocus: !older || !PlatformDetector.isTV(),
                  onPressed: () => Navigator.of(
                    context,
                    rootNavigator: true,
                  ).push(MaterialPageRoute(builder: (_) => const ProfileSwitchScreen())),
                  child: Text(t.kids.switchProfile),
                ),
                if (id != null && kids.isKids(id) && kids.themeFor(id)) ...[
                  const SizedBox(height: 28),
                  DropdownButtonFormField<String>(
                    initialValue: kids.layoutFor(id),
                    isExpanded: true,
                    decoration: InputDecoration(labelText: t.kidsUi.labelHomeStyle),
                    items: [
                      for (final name in ['Auto', 'Little kids', 'Kids', 'Older kids'])
                        DropdownMenuItem(value: name, child: Text(kidsLabel(name))),
                    ],
                    onChanged: (v) async {
                      try {
                        await kids.setPresentation(id, layout: v);
                      } catch (_) {
                        if (context.mounted) await showErrorDialog(context, t.kids.saveFailed);
                      }
                    },
                  ),
                  if (!older) ...[
                    ListTile(title: Text(t.kidsUi.labelCarousel), leading: Icon(Icons.view_carousel_outlined)),
                    const SizedBox(height: 20),
                    DropdownButtonFormField<String>(
                      isExpanded: true,
                      initialValue: kids.companionFor(id),
                      decoration: InputDecoration(labelText: t.kidsUi.labelMyCompanion),
                      items: [
                        for (final name in KidsProfileService.companions)
                          DropdownMenuItem(value: name, child: Text(kidsLabel(name))),
                      ],
                      onChanged: (value) async {
                        try {
                          await kids.setPresentation(id, companion: value);
                        } catch (_) {
                          if (context.mounted) await showErrorDialog(context, t.kids.saveFailed);
                        }
                      },
                    ),
                  ],
                  const SizedBox(height: 12),
                  if (Platform.isAndroid)
                    SwitchListTile(
                      title: Text(t.kidsUi.labelReadFocusedTitlesAloud),
                      value: kids.narrateFor(id),
                      onChanged: (v) async {
                        try {
                          await kids.setPresentation(id, narrate: v);
                        } catch (_) {
                          if (context.mounted) await showErrorDialog(context, t.kids.saveFailed);
                        }
                      },
                    ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    initialValue: kids.accessoryFor(id),
                    isExpanded: true,
                    decoration: InputDecoration(labelText: t.kidsUi.labelHomeAvatarAccessory),
                    items: [
                      for (final name in KidsProfileService.accessories)
                        DropdownMenuItem(value: name, child: Text(kidsLabel(name))),
                    ],
                    onChanged: (v) async {
                      try {
                        await kids.setPresentation(id, accessory: v);
                      } catch (_) {
                        if (context.mounted) await showErrorDialog(context, t.kids.saveFailed);
                      }
                    },
                  ),
                  const SizedBox(height: 18),
                  Center(
                    child: KidsAvatar(
                      avatar: kids.avatarFor(id),
                      size: 124,
                      outfit: kids.outfitFor(id),
                      dye: kids.dyeFor(id),
                    ),
                  ),
                  for (final outfit in [true, false]) ...[
                    const SizedBox(height: 20),
                    DropdownButtonFormField<String>(
                      isExpanded: true,
                      decoration: InputDecoration(labelText: outfit ? t.kidsUi.labelOutfit : t.kidsUi.labelColour),
                      initialValue: outfit ? kids.outfitFor(id) : kids.dyeFor(id),
                      items: [
                        for (final option in outfit ? KidsProfileService.outfits : KidsProfileService.dyes)
                          DropdownMenuItem(value: option, child: Text(kidsLabel(option))),
                      ],
                      onChanged: (v) async {
                        try {
                          await kids.setPresentation(id, outfit: outfit ? v : null, dye: outfit ? null : v);
                        } catch (_) {
                          if (context.mounted) await showErrorDialog(context, t.kids.saveFailed);
                        }
                      },
                    ),
                  ],
                  const SizedBox(height: 24),
                  KidsAvatarChooser(
                    value: kids.avatarFor(id),
                    older: kids.olderLayoutFor(id),
                    onChanged: (choice) async {
                      try {
                        await kids.setActiveAvatar(id, choice);
                      } catch (_) {
                        if (context.mounted) await showErrorDialog(context, t.kids.saveFailed);
                      }
                    },
                  ),
                  const SizedBox(height: 24),
                ],
              ],
            ),
          ),
        ],
      );
    },
  );
}
