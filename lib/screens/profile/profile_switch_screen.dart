import 'dart:async';

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:provider/provider.dart';

import '../../connection/connection.dart';
import '../../focus/focusable_button.dart';
import '../../focus/card_focus_scope.dart';
import '../../focus/focusable_wrapper.dart';
import '../../focus/input_mode_tracker.dart';
import '../../i18n/strings.g.dart';
import '../../media/media_backend.dart';
import '../../mixins/mounted_set_state_mixin.dart';
import '../../profiles/active_profile_provider.dart';
import '../../navigation/profile_navigation_scope.dart';
import '../../profiles/profile.dart';
import '../../profiles/profile_activation.dart';
import '../../profiles/profile_avatar.dart';
import '../../profiles/profile_connection.dart';
import '../../profiles/profile_merge.dart';
import '../../services/app_exit_service.dart';
import '../../services/kids_profile_service.dart';
import '../../services/settings_service.dart';
import '../../theme/kids_style.dart';
import '../../utils/error_dialog.dart';
import '../../utils/platform_detector.dart';
import '../../widgets/kids/kids_artwork.dart';
import '../../widgets/kids/kids_atmosphere_picker.dart' show sceneAsset;
import '../../widgets/kids/kids_sky.dart';
import 'kids_profile_screen.dart';
import 'parent_access.dart';
import '../../theme/mono_tokens.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/app_menu.dart';
import '../../widgets/backend_badge.dart';
import '../../widgets/focusable_popup_menu_button.dart';
import '../../widgets/focused_scroll_scaffold.dart';
import '../../widgets/profile_switching_overlay.dart';
import '../../widgets/setting_tile.dart';
import '../libraries/state_messages.dart';
import 'add_local_profile_screen.dart';
import 'pin_entry_dialog.dart';
import 'profile_teardown.dart';
import '../settings/services_settings_screen.dart';
import 'profile_detail_screen.dart';
import 'profile_management_access.dart';

/// Flat picker showing every [Profile] in the system — Plex Home users
/// auto-surfaced from connected accounts, plus user-created locals.
///
/// Each tile shows avatar, name, an Active badge for the current profile,
/// and one backend chip per connection bound to the profile (parent Plex
/// account + any borrowed connections for Plex Home users).
class ProfileSwitchScreen extends StatefulWidget {
  final bool requireSelection;

  const ProfileSwitchScreen({super.key, this.requireSelection = false});

  @override
  State<ProfileSwitchScreen> createState() => _ProfileSwitchScreenState();
}

class _ProfileSwitchScreenState extends State<ProfileSwitchScreen> with MountedSetStateMixin {
  bool _allowPop = false;
  final Map<String, FocusNode> _profileFocusNodes = {};
  final Map<String, FocusNode> _profileMenuFocusNodes = {};
  final Map<String, GlobalKey<AppMenuButtonState<_TileAction>>> _profileMenuKeys = {};
  bool _switching = false;

  @override
  void dispose() {
    for (final node in _profileFocusNodes.values) {
      node.dispose();
    }
    for (final node in _profileMenuFocusNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Watch the whole provider: with the view stream gone it is this
    // screen's only rebuild source, so the old stream+select double-rebuild
    // concern no longer applies.
    final activeProvider = context.watch<ActiveProfileProvider>();
    // Gate on initialization: rendering the not-yet-loaded profile list as
    // real data flashes the "No profiles available" error state on open.
    final loading = !activeProvider.isInitialized;
    final profiles = _visibleProfiles(activeProvider);
    _pruneProfileFocusResources(profiles.map((p) => p.id).toSet());
    final activeId = activeProvider.activeId;
    final family = KidsProfileService.instance.useKidsTheme;
    final canAddProfiles = !loading && !KidsProfileService.instance.isActiveKids;
    final picker = PopScope(
      canPop: !widget.requireSelection || _allowPop,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && widget.requireSelection) {
          unawaited(AppExitService.requestExit());
        }
      },
      child: Stack(
        children: [
          if (family && !loading && profiles.isNotEmpty)
            _familyPicker(profiles, activeProvider)
          else
            FocusedScrollScaffold(
              studio: true,
              centerStudioContent:
                  !loading &&
                  profiles.isNotEmpty &&
                  PlatformDetector.isMobile(context) &&
                  MediaQuery.sizeOf(context).shortestSide >= 600,
              title: Text(t.screens.switchProfile),
              automaticallyImplyLeading: !widget.requireSelection,
              onBackPressed: widget.requireSelection ? () => unawaited(AppExitService.requestExit()) : null,
              slivers: [
                if (!loading && profiles.isNotEmpty)
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(28, 24, 28, 28),
                    sliver: SliverToBoxAdapter(
                      child: KidsEntrance(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              t.kids.whoIsWatching,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 36,
                                fontWeight: FontWeight.w800,
                                height: 1.15,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              t.kids.chooseProfile,
                              textAlign: TextAlign.center,
                              style: TextStyle(color: const Color(0xffc3cde8), fontSize: 17),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                if (!loading && profiles.isNotEmpty) ..._buildSections(profiles, activeProvider, activeId),
                if (canAddProfiles)
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
                    sliver: SliverToBoxAdapter(
                      child: Wrap(
                        spacing: 16,
                        runSpacing: 12,
                        alignment: WrapAlignment.center,
                        children: [
                          _profileAction(Symbols.person_add_rounded, t.household.addProfile, _addLocalProfile),
                          if (!widget.requireSelection && activeId != null)
                            _profileAction(Icons.child_care_outlined, t.kids.addProfile, _addKidsProfile),
                        ],
                      ),
                    ),
                  ),
                if (profiles.isEmpty || loading)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: loading
                        ? const Center(child: CircularProgressIndicator())
                        : EmptyStateWidget(
                            message: t.messages.noProfilesAvailable,
                            subtitle: t.messages.contactAdminForProfiles,
                            icon: Symbols.person_off_rounded,
                          ),
                  ),
                if (!loading && profiles.isNotEmpty && !KidsProfileService.instance.isActiveKids)
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
                    sliver: SliverToBoxAdapter(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 640),
                          child: SettingSwitchTile(
                            key: const ValueKey('profile-switch-auto-login'),
                            pref: SettingsService.autoLoginLastProfile,
                            icon: Icons.login_rounded,
                            title: t.profileStartup.autoLogin,
                            subtitle: t.profileStartup.autoLoginHint,
                            enabled: !_switching,
                          ),
                        ),
                      ),
                    ),
                  ),
                if (!loading &&
                    !KidsProfileService.instance.isActiveKids &&
                    activeProvider.profiles.any((p) => p.isPlexHome))
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                    sliver: SliverToBoxAdapter(
                      child: SwitchListTile.adaptive(
                        key: const ValueKey('show-other-plex-home-profiles'),
                        title: Text(t.onboarding.showOtherPlexHome),
                        subtitle: Text(t.onboarding.showOtherPlexHomeHint),
                        value: activeProvider.showOtherPlexHomeProfiles,
                        onChanged: _switching
                            ? null
                            : (show) async {
                                if (!await ensureParentAccess(context) || !mounted) return;
                                try {
                                  await activeProvider.setShowOtherPlexHomeProfiles(show);
                                } catch (_) {
                                  if (context.mounted) await showErrorDialog(context, t.household.saveFailed);
                                }
                              },
                      ),
                    ),
                  ),
              ],
            ),
          if (_switching) const ProfileSwitchingOverlay(),
        ],
      ),
    );
    return picker;
  }

  Widget _familyPicker(List<Profile> profiles, ActiveProfileProvider provider) {
    final kids = KidsProfileService.instance;
    final id = kids.activeId!;
    final scene = kids.sceneFor(id);
    final older = scene != 'Carousel';
    final tv = PlatformDetector.isTV();
    final tablet = PlatformDetector.isMobile(context) && MediaQuery.sizeOf(context).shortestSide >= 600;
    final accent = older ? cinemaAccent : const Color(0xffffd77a);
    final parentLock =
        !kids.parentPinOptedOut &&
        !(SettingsService.instanceOrNull?.read(SettingsService.kidsAllowExitWithoutParentPin) ?? false);
    Widget avatar(Profile profile, double cell, double diameter) => SizedBox(
      key: ValueKey(profile.id),
      width: cell,
      child: FocusableWrapper(
        focusNode: _profileFocusNode(profile),
        autofocus: profile == profiles.first,
        delegateFocusBorder: true,
        disableScale: KidsStyle.reduceMotion(context),
        focusScale: 1.07,
        onSelect: _switching ? null : () => _switchTo(profile),
        child: Builder(
          builder: (context) {
            final focused = CardFocusScope.maybeOf(context) == true;
            final active = !widget.requireSelection && provider.activeId == profile.id;
            final child = kids.isKids(profile.id);
            final locked = profile.isPinProtected || (!child && parentLock);
            return Semantics(
              selected: active,
              button: true,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _switching ? null : () => _switchTo(profile),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: cinemaBackground,
                        border: Border.all(width: 4, color: focused ? accent : Colors.white30),
                        boxShadow: [
                          BoxShadow(
                            color: focused ? accent.withValues(alpha: .45) : Colors.black38,
                            blurRadius: focused ? 26 : 12,
                          ),
                        ],
                      ),
                      child: ProfileAvatar(
                        profile: profile,
                        avatarUrl: provider.avatarUrlFor(profile.id),
                        size: diameter,
                        showLockBadge: locked,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      profile.displayName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: focused ? accent : Colors.white,
                        fontSize: tv ? 22 : 18,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      active
                          ? t.profiles.active
                          : child
                          ? t.kids.kidsBadge
                          : t.kids.adultBadge,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: active ? accent : Colors.white70,
                        fontWeight: FontWeight.w600,
                        fontSize: tv ? 16 : 14,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );

    return Scaffold(
      backgroundColor: cinemaBackground,
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (older)
            Image.asset(
              sceneAsset(scene),
              fit: BoxFit.cover,
              alignment: const Alignment(.55, 0),
              excludeFromSemantics: true,
            )
          else
            Image.asset(
              'assets/branding/kids-world-${tv || MediaQuery.sizeOf(context).width >= 600 ? 'tv' : 'phone'}.webp',
              fit: BoxFit.cover,
              excludeFromSemantics: true,
            ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  cinemaBackground.withValues(alpha: .24),
                  cinemaBackground.withValues(alpha: .76),
                  cinemaBackground.withValues(alpha: .96),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                if (!widget.requireSelection && Navigator.canPop(context))
                  const Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: BackButton(color: Colors.white),
                  ),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, bounds) {
                      final width = bounds.maxWidth * (tv ? .90 : .94);
                      final portrait = bounds.maxHeight > bounds.maxWidth;
                      final columns =
                          (bounds.maxWidth < 600 || (portrait && profiles.length <= 4)
                                  ? 2
                                  : (width / (tv ? 166 : 180)).floor().clamp(3, 6))
                              .clamp(1, profiles.length);
                      final cell = (width / columns).floorToDouble().clamp(0.0, tv ? 222.0 : 212.0);
                      final diameter = (cell * .72).clamp(0.0, (bounds.maxHeight * .3).clamp(84.0, 152.0));
                      return SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(minHeight: bounds.maxHeight),
                          child: Center(
                            child: Padding(
                              padding: EdgeInsets.only(
                                top: 24,
                                bottom: tablet && !widget.requireSelection && Navigator.canPop(context) ? 72 : 24,
                              ),
                              child: KidsEntrance(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      t.kids.whoIsWatching,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontFamily: older ? 'Inter' : 'Storybook',
                                        fontSize: (width * .075).clamp(24.0, 44.0),
                                        fontWeight: FontWeight.w800,
                                        shadows: const [Shadow(blurRadius: 16, color: Colors.black87)],
                                      ),
                                    ),
                                    SizedBox(height: tv ? 42 : 30),
                                    SizedBox(
                                      width: cell * columns,
                                      child: Wrap(
                                        alignment: WrapAlignment.center,
                                        runSpacing: 22,
                                        children: [for (final profile in profiles) avatar(profile, cell, diameter)],
                                      ),
                                    ),
                                  ],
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
        ],
      ),
    );
  }

  Widget _profileAction(IconData icon, String label, VoidCallback action) => FocusableButton(
    unfocusedOpacity: 1,
    useBackgroundFocus: true,
    onPressed: _switching ? null : action,
    child: OutlinedButton.icon(onPressed: _switching ? null : action, icon: AppIcon(icon, fill: 1), label: Text(label)),
  );

  void _addKidsProfile() {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const KidsProfileScreen()));
  }

  FocusNode _profileFocusNode(Profile profile) {
    return _profileFocusNodes.putIfAbsent(profile.id, () => FocusNode(debugLabel: 'ProfileTile:${profile.id}'));
  }

  FocusNode _profileMenuFocusNode(Profile profile) {
    // Reach the actions explicitly from the tile; spatial up/down traversal
    // should move between profiles rather than into another tile's menu.
    return _profileMenuFocusNodes.putIfAbsent(
      profile.id,
      () => FocusNode(debugLabel: 'ProfileActions:${profile.id}', skipTraversal: true),
    );
  }

  GlobalKey<AppMenuButtonState<_TileAction>> _profileMenuKey(Profile profile) {
    return _profileMenuKeys.putIfAbsent(profile.id, () => GlobalKey<AppMenuButtonState<_TileAction>>());
  }

  void _pruneProfileFocusResources(Set<String> activeIds) {
    // Runs during build. Detach the map entries
    // synchronously so tiles never receive a stale node, but defer the
    // actual dispose to after the frame: on TV the pruned tile's node is
    // often the one holding primary focus (the profile just signed out /
    // deleted), and disposing the focused node mid-build wedges the focus
    // system on DPAD-only devices.
    final removed = <FocusNode>[];
    for (final id in _profileFocusNodes.keys.toList()) {
      if (!activeIds.contains(id)) {
        final node = _profileFocusNodes.remove(id);
        if (node != null) removed.add(node);
      }
    }
    for (final id in _profileMenuFocusNodes.keys.toList()) {
      if (!activeIds.contains(id)) {
        final node = _profileMenuFocusNodes.remove(id);
        if (node != null) removed.add(node);
      }
    }
    for (final id in _profileMenuKeys.keys.toList()) {
      if (!activeIds.contains(id)) {
        _profileMenuKeys.remove(id);
      }
    }
    if (removed.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        for (final node in removed) {
          node.dispose();
        }
      });
    }
  }

  void _openProfileMenu(Profile profile) {
    _profileMenuKeys[profile.id]?.currentState?.showButtonMenu();
  }

  List<Profile> _visibleProfiles(ActiveProfileProvider provider) {
    final profiles = provider.pickerProfiles;
    final localIds = profiles
        .where((p) => p.isLocal && !KidsProfileService.instance.isKids(p.id))
        .map((p) => p.id)
        .toSet();
    return profiles.where((profile) {
      if (!profile.isPlexHome || profile.id == provider.activeId) return true;
      final parent = profile.parentConnectionId;
      final uuid = profile.plexHomeUserUuid;
      if (parent == null || uuid == null || uuid.isEmpty) return true;
      if (visibleProfileConnections(profile, provider.connectionsByProfile[profile.id] ?? const []).isNotEmpty) {
        return true;
      }
      return !localIds.any(
        (id) => (provider.connectionsByProfile[id] ?? const []).any(
          (link) => link.connectionId == parent && link.userIdentifier == uuid,
        ),
      );
    }).toList();
  }

  List<Widget> _buildSections(List<Profile> profiles, ActiveProfileProvider activeProvider, String? activeId) {
    return [_profileList(profiles, activeProvider, activeId, autofocusFirst: true)];
  }

  Widget _profileList(
    List<Profile> profiles,
    ActiveProfileProvider activeProvider,
    String? activeId, {
    required bool autofocusFirst,
  }) {
    // The tile keys and `findChildIndexCallback` below are one mechanism, not
    // two independent safeguards. A refreshed profile source can re-sort this
    // list after first paint; the key stops the sliver handing a tile's
    // Element the next profile's focus node, and the lookup lets it map that
    // key to its new index. Without the lookup the tile is destroyed and
    // re-inflated instead of moved, which keeps primary focus but resets
    // FocusableWrapper's chrome — a focused tile with no highlight.
    final delegate = SliverChildBuilderDelegate(
      (context, index) {
        final profile = profiles[index];
        final isActive = profile.id == activeId;
        final tileRadii = groupItemRadii(context, index, profiles.length);
        final isFirstSelectable = autofocusFirst && index == 0;
        final profileFocusNode = _profileFocusNode(profile);
        final menuFocusNode = _profileMenuFocusNode(profile);
        final menuKey = _profileMenuKey(profile);
        // All tile actions are disabled while a switch is binding: the
        // overlay's barrier blocks pointers but not DPAD key events, and a
        // Manage/Delete flow racing the in-flight switch corrupts state
        // (e.g. a delete confirmation left open when the switch settles).
        final actionsEnabled = !widget.requireSelection && !_switching && !KidsProfileService.instance.isActiveKids;
        final onManage = actionsEnabled ? () => _manageProfile(profile) : null;
        final onIntegrations =
            actionsEnabled &&
                !KidsProfileService.instance.isKids(profile.id) &&
                profileNavigationRegistry.navigator != null
            ? () => _manageIntegrations(profile)
            : null;
        final onDelete = profile.isLocal && actionsEnabled ? () => _deleteProfile(profile) : null;
        final onSignOut = profile.isPlexHome && profile.parentConnectionId != null && actionsEnabled
            ? () => _signOutPlexAccount(profile)
            : null;
        final hasMenu = onManage != null || onIntegrations != null || onDelete != null || onSignOut != null;

        return Padding(
          key: ValueKey(profile.id),
          padding: const EdgeInsets.all(8),
          child: ListenableBuilder(
            listenable: Listenable.merge([profileFocusNode, menuFocusNode]),
            builder: (context, child) {
              final keyboardFocus =
                  InputModeTracker.isKeyboardMode(context) && (profileFocusNode.hasFocus || menuFocusNode.hasFocus);
              final theme = Theme.of(context);
              final focusColor = theme.colorScheme.primary;
              final baseColor = theme.colorScheme.surfaceContainerLow;
              return Card(
                color: keyboardFocus ? Color.alphaBlend(focusColor.withValues(alpha: 0.24), baseColor) : baseColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                  side: BorderSide(color: keyboardFocus ? focusColor : Colors.transparent, width: 3),
                ),
                clipBehavior: Clip.antiAlias,
                child: child,
              );
            },
            child: FocusableWrapper(
              autofocus: isFirstSelectable,
              focusNode: profileFocusNode,
              focusScale: 1.025,
              useBackgroundFocus: false,
              focusColor: Theme.of(context).colorScheme.primary,
              borderRadii: BorderRadius.circular(24),
              enableLongPress: hasMenu,
              onLongPress: hasMenu ? () => _openProfileMenu(profile) : null,
              onNavigateRight: index + 1 < profiles.length
                  ? () => _profileFocusNode(profiles[index + 1]).requestFocus()
                  : hasMenu
                  ? () => menuFocusNode.requestFocus()
                  : null,
              onNavigateLeft: index > 0 ? () => _profileFocusNode(profiles[index - 1]).requestFocus() : null,
              onSelect: _switching ? null : () => _switchTo(profile),
              child: _ProfileTile(
                borderRadius: tileRadii,
                cinematic: true,
                profile: profile,
                avatarUrl: activeProvider.avatarUrlFor(profile.id),
                isActive: isActive && !widget.requireSelection,
                chips: _chipsFor(profile, activeProvider),
                onTap: () => _switchTo(profile),
                onLongPress: hasMenu ? () => _openProfileMenu(profile) : null,
                // Manage available for any profile — adding/removing
                // borrowed connections is supported on plex_home too. Delete
                // stays local-only (Plex Home users are owned by Plex).
                onManage: onManage,
                onIntegrations: onIntegrations,
                onDelete: onDelete,
                onSignOut: onSignOut,
                menuFocusNode: menuFocusNode,
                menuKey: menuKey,
                onMenuNavigateLeft: () => profileFocusNode.requestFocus(),
              ),
            ),
          ),
        );
      },
      childCount: profiles.length,
      findChildIndexCallback: (key) {
        final id = (key as ValueKey<String>).value;
        final index = profiles.indexWhere((profile) => profile.id == id);
        return index < 0 ? null : index;
      },
    );
    final viewportWidth = MediaQuery.sizeOf(context).width;
    final gridWidth = (profiles.length * 220.0).clamp(0.0, (viewportWidth - 40).clamp(0.0, 1000.0));
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: (viewportWidth - gridWidth) / 2),
      sliver: SliverGrid(
        delegate: delegate,
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 230,
          mainAxisExtent: 250 + (MediaQuery.textScalerOf(context).scale(16) / 16 - 1).clamp(0, 3) * 70,
        ),
      ),
    );
  }

  /// Gate Manage/Delete on a non-active, PIN-protected local profile behind
  /// its PIN: without this the picker menu bypasses the lock entirely
  /// ([ProfileDetailScreen] exposes rename, PIN removal, and connection
  /// edits). The active profile already proved its PIN at switch time, and
  /// Plex Home profiles keep their server-side PIN flow. Loops on wrong
  /// entries with the same shake-on-error pattern as activation — see
  /// [showPinEntryDialog].
  Future<bool> _verifyPinForProfileAction(Profile profile) async {
    return ensureProfileManagementAccess(context, profile);
  }

  Future<void> _manageProfile(Profile profile) async {
    final access = FamilyParentAccess(context.read<ActiveProfileProvider>());
    try {
      if (!await ensureProfileManagementAccess(context, profile, familyAccess: access) || !mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ProfileDetailScreen(profile: profile, familyAccess: access),
        ),
      );
    } finally {
      access.dispose();
    }
  }

  Future<void> _manageIntegrations(Profile profile) async {
    if (_switching || KidsProfileService.instance.isKids(profile.id)) return;
    final active = context.read<ActiveProfileProvider>();
    // Switching to an adult in a household with children already verifies the
    // parent PIN as part of activation; avoid prompting for the same PIN twice.
    if ((active.activeId == profile.id || !KidsProfileService.instance.hasKids) &&
        (!await ensureParentAccess(context) || !mounted)) {
      return;
    }
    if (!mounted) return;
    final route = ModalRoute.of(context);
    final rootNavigator = Navigator.of(context, rootNavigator: true);
    if (active.activeId != profile.id) {
      setState(() => _switching = true);
      try {
        if (!await switchProfileFromUi(context, profile) || !mounted || active.activeId != profile.id) return;
      } finally {
        setStateIfMounted(() => _switching = false);
      }
    }
    if (!mounted || route == null || !route.isCurrent || active.activeId != profile.id) return;
    rootNavigator.pop();
    await route.completed;
    if (active.activeId != profile.id) return;
    final navigator = profileNavigationRegistry.navigator;
    if (navigator != null && navigator.mounted) {
      await navigator.push<void>(MaterialPageRoute(builder: (_) => const ServicesSettingsScreen()));
    }
  }

  /// Drop the parent Plex account [profile] hangs off — same effect as
  /// "Forget account" elsewhere in Plex apps. The shared teardown flow
  /// removes the account, its virtual Plex Home profiles, and their
  /// borrowed connections, then routes to auth when nothing selectable
  /// remains.
  Future<void> _signOutPlexAccount(Profile profile) async {
    if (!await ensureParentAccess(context) || !mounted) return;
    final parentId = profile.parentConnectionId;
    if (parentId == null) return;
    await confirmAndSignOutPlexAccount(context, accountConnectionId: parentId);
  }

  Future<void> _deleteProfile(Profile profile) async {
    if (!await _verifyPinForProfileAction(profile)) return;
    if (!mounted) return;
    await confirmAndDeleteProfile(
      context,
      profile: profile,
      title: t.profiles.deleteThisProfileTitle,
      message: t.profiles.deleteThisProfileMessage(displayName: profile.displayName),
    );
  }

  List<_ChipData> _chipsFor(Profile profile, ActiveProfileProvider activeProvider) {
    final chips = <_ChipData>[];
    if (KidsProfileService.instance.isKids(profile.id)) {
      chips.add(_ChipData(backend: null, label: t.kids.kidsBadge));
    }
    // Plex Home profiles implicitly own their parent Plex connection (no
    // join-table row), so prepend it before any borrowed connections. The
    // profile *is* the Home user there, so its own name identifies the user
    // half of the label.
    if (profile.isPlexHome) {
      final parentId = profile.parentConnectionId;
      if (parentId != null) {
        final conn = activeProvider.connectionsById[parentId];
        if (conn != null) chips.add(_chipFor(conn, user: profile.displayName));
      }
    }
    final pcs = visibleProfileConnections(
      profile,
      activeProvider.connectionsByProfile[profile.id] ?? const <ProfileConnection>[],
    );
    for (final pc in pcs) {
      final conn = activeProvider.connectionsById[pc.connectionId];
      if (conn != null) chips.add(_chipFor(conn, user: _plexHomeUserName(activeProvider, conn, pc.userIdentifier)));
    }
    return chips;
  }

  /// A Plex account connection labels itself with the account owner's name,
  /// which under a profile tile reads as the profile being signed in as that
  /// person — wrong for a Plex Home user, and wrong again for a local profile
  /// that borrowed a Home user out of someone else's account.
  ///
  /// Both halves of that relation go through a single translated string so a
  /// locale can order them itself; several put the account first (`ja`, `ko`,
  /// `tr`, `zh`). [user] is null only when the Home cache cannot resolve the
  /// connection's uuid yet, which falls back to naming the account alone.
  _ChipData _chipFor(Connection conn, {required String? user}) {
    return _ChipData(
      backend: conn.backend,
      label: switch (conn) {
        PlexAccountConnection(:final accountLabel) when user != null => t.profiles.plexAccountUserChip(
          user: user,
          account: accountLabel,
        ),
        PlexAccountConnection(:final accountLabel) => t.profiles.plexAccountChip(account: accountLabel),
        _ => conn.displayLabel,
      },
    );
  }

  /// Home user behind a borrowed Plex connection, or null when the live cache
  /// has no match for [userIdentifier] (not loaded yet, or the row predates
  /// the account's current Home membership).
  String? _plexHomeUserName(ActiveProfileProvider activeProvider, Connection conn, String userIdentifier) {
    if (conn is! PlexAccountConnection || userIdentifier.isEmpty) return null;
    final users = activeProvider.plexHomeByConnectionId[conn.id];
    if (users == null) return null;
    for (final user in users) {
      if (user.uuid == userIdentifier) return user.displayName;
    }
    return null;
  }

  Future<void> _addLocalProfile() async {
    if (!await ensureParentAccess(context) || !mounted) return;
    final active = context.read<ActiveProfileProvider>();
    final previousId = active.activeId;
    final created = await Navigator.of(
      context,
    ).push<bool>(MaterialPageRoute(builder: (_) => const AddLocalProfileScreen(offerSwitchAfterCreate: true)));
    if (!mounted || created != true || active.activeId == previousId || active.activeId == null) return;
    if (widget.requireSelection) setState(() => _allowPop = true);
    final route = ModalRoute.of(context);
    if (route != null && route.isCurrent) Navigator.of(context, rootNavigator: true).pop(true);
  }

  Future<void> _switchTo(Profile profile) async {
    if (_switching) return;
    setState(() => _switching = true);
    try {
      final route = ModalRoute.of(context);
      final navigator = Navigator.of(context, rootNavigator: true);
      if (!widget.requireSelection && context.read<ActiveProfileProvider>().activeId == profile.id) {
        if (route != null && route.isCurrent) {
          navigator.pop(true);
          profileNavigationRegistry.showHome();
        }
        return;
      }
      final switched = await switchProfileFromUi(context, profile);
      if (!mounted || !switched) return;
      if (widget.requireSelection) {
        setState(() => _allowPop = true);
      }
      // Pop only when this screen is still the top route. A blind
      // `navigator.pop(true)` after the unbounded switch-await pops
      // whatever is topmost — it can dismiss a confirmation dialog WITH
      // `true` (auto-confirming a delete) or close the wrong screen.
      if (route != null && route.isCurrent) {
        navigator.pop(true);
      }
    } finally {
      setStateIfMounted(() => _switching = false);
    }
  }
}

class _ProfileTile extends StatelessWidget {
  final bool cinematic;
  final Profile profile;
  final String? avatarUrl;
  final bool isActive;
  final BorderRadius borderRadius;
  final List<_ChipData> chips;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final VoidCallback? onManage;
  final VoidCallback? onIntegrations;
  final VoidCallback? onDelete;
  final VoidCallback? onSignOut;
  final FocusNode menuFocusNode;
  final GlobalKey<AppMenuButtonState<_TileAction>> menuKey;
  final VoidCallback onMenuNavigateLeft;

  const _ProfileTile({
    this.cinematic = false,
    required this.profile,
    required this.avatarUrl,
    required this.isActive,
    required this.borderRadius,
    required this.chips,
    required this.onTap,
    this.onLongPress,
    this.onManage,
    this.onIntegrations,
    this.onDelete,
    this.onSignOut,
    required this.menuFocusNode,
    required this.menuKey,
    required this.onMenuNavigateLeft,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasMenu = onManage != null || onIntegrations != null || onDelete != null || onSignOut != null;
    if (cinematic) {
      final child = KidsProfileService.instance.isKids(profile.id);
      return InkWell(
        canRequestFocus: false,
        onTap: onTap,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(
                height: 32,
                child: Row(
                  children: [
                    if (isActive)
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.check_circle_rounded, size: 15, color: theme.colorScheme.onPrimaryContainer),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  t.profiles.active,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: theme.colorScheme.onPrimaryContainer,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    if (!isActive) const Spacer(),
                    if (hasMenu)
                      _ProfileActionsButton(
                        menuKey: menuKey,
                        focusNode: menuFocusNode,
                        onNavigateLeft: onMenuNavigateLeft,
                        onSelected: _handleAction,
                        actions: [
                          if (onManage != null) _TileAction.manage,
                          if (onIntegrations != null) _TileAction.integrations,
                          if (onDelete != null) _TileAction.delete,
                          if (onSignOut != null) _TileAction.signOut,
                        ],
                      ),
                  ],
                ),
              ),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) => Center(
                    child: ProfileAvatar(
                      profile: profile,
                      avatarUrl: avatarUrl,
                      size: (constraints.maxHeight - 8).clamp(48, 128),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                profile.displayName,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: theme.colorScheme.onSurface, fontWeight: FontWeight.w700, fontSize: 19),
              ),
              const SizedBox(height: 8),
              if (KidsProfileService.instance.hasKids)
                Text(
                  child ? t.kids.kidsBadge : t.kids.adultBadge,
                  style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontWeight: FontWeight.w600),
                )
              else
                _ConnectionChips(chips: chips),
            ],
          ),
        ),
      );
    }
    return InkWell(
      canRequestFocus: false,
      onTap: onTap,
      onLongPress: onLongPress,
      borderRadius: borderRadius,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ProfileAvatar(profile: profile, size: 44, avatarUrl: avatarUrl),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                mainAxisSize: .min,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(profile.displayName, style: theme.textTheme.titleMedium, overflow: .ellipsis),
                      ),
                      if (isActive) ...[
                        const SizedBox(width: 8),
                        // Plain inline indicator instead of a boxed badge: a
                        // filled pill fights the tile's own focus fill.
                        AppIcon(Symbols.check_circle_rounded, fill: 1, size: 16, color: tokens(context).textMuted),
                        const SizedBox(width: 4),
                        Text(
                          t.profiles.active,
                          style: theme.textTheme.labelMedium?.copyWith(color: tokens(context).textMuted),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  _ConnectionChips(chips: chips),
                ],
              ),
            ),
            if (hasMenu)
              _ProfileActionsButton(
                menuKey: menuKey,
                focusNode: menuFocusNode,
                onNavigateLeft: onMenuNavigateLeft,
                onSelected: _handleAction,
                actions: [
                  if (onManage != null) _TileAction.manage,
                  if (onIntegrations != null) _TileAction.integrations,
                  if (onDelete != null) _TileAction.delete,
                  if (onSignOut != null) _TileAction.signOut,
                ],
              )
            else if (!isActive)
              const Padding(padding: .only(left: 8), child: AppIcon(Symbols.chevron_right_rounded, fill: 1)),
          ],
        ),
      ),
    );
  }

  void _handleAction(_TileAction action) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      switch (action) {
        case _TileAction.manage:
          onManage?.call();
          break;
        case _TileAction.integrations:
          onIntegrations?.call();
          break;
        case _TileAction.delete:
          onDelete?.call();
          break;
        case _TileAction.signOut:
          onSignOut?.call();
          break;
      }
    });
  }
}

class _ProfileActionsButton extends StatelessWidget {
  final GlobalKey<AppMenuButtonState<_TileAction>> menuKey;
  final FocusNode focusNode;
  final VoidCallback onNavigateLeft;
  final ValueChanged<_TileAction> onSelected;
  final List<_TileAction> actions;

  const _ProfileActionsButton({
    required this.menuKey,
    required this.focusNode,
    required this.onNavigateLeft,
    required this.onSelected,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return FocusablePopupMenuButton<_TileAction>(
      menuKey: menuKey,
      focusNode: focusNode,
      semanticLabel: t.profiles.manage,
      onNavigateLeft: onNavigateLeft,
      icon: const AppIcon(Symbols.more_vert_rounded, fill: 1),
      tooltip: t.profiles.manage,
      onSelected: onSelected,
      itemBuilder: (_) => [for (final action in actions) AppMenuItem(value: action, label: action.label)],
    );
  }
}

extension _TileActionLabel on _TileAction {
  String get label {
    return switch (this) {
      _TileAction.manage => t.profiles.manage,
      _TileAction.integrations => t.profileIntegrations.manage,
      _TileAction.delete => t.profiles.delete,
      _TileAction.signOut => t.profiles.signOut,
    };
  }
}

enum _TileAction { manage, integrations, delete, signOut }

class _ConnectionChips extends StatelessWidget {
  final List<_ChipData> chips;

  const _ConnectionChips({required this.chips});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (chips.isEmpty) {
      return Text(t.profiles.noConnections, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error));
    }
    // Plain muted metadata instead of boxed chips: any filled pill fights the
    // tile's own focus fill (and the opaque theme surfaces read as dark holes
    // on it), so the connections render like the app's other meta rows.
    return Wrap(
      spacing: 12,
      runSpacing: 4,
      children: [
        for (final c in chips)
          Row(
            mainAxisSize: .min,
            children: [
              if (c.backend != null)
                BackendBadge(backend: c.backend!, size: 12)
              else
                const Icon(Icons.child_care, size: 14),
              const SizedBox(width: 5),
              // Account labels are often an email address, and an entry in a
              // Wrap gets unbounded main-axis space — without this the row
              // overflows the tile instead of ellipsizing.
              Flexible(
                child: Text(
                  c.label,
                  style: theme.textTheme.labelSmall?.copyWith(color: tokens(context).textMuted),
                  overflow: .ellipsis,
                ),
              ),
            ],
          ),
      ],
    );
  }
}

class _ChipData {
  final MediaBackend? backend;
  final String label;
  const _ChipData({required this.backend, required this.label});
}
