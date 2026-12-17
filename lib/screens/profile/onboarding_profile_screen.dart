import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../connection/connection_registry.dart';
import '../../focus/focusable_button.dart';
import '../../focus/key_event_utils.dart';
import '../../i18n/strings.g.dart';
import '../../navigation/profile_session_screen.dart';
import '../../profiles/active_profile_binder.dart';
import '../../profiles/active_profile_provider.dart';
import '../../profiles/profile.dart';
import '../../profiles/profile_connection.dart';
import '../../profiles/profile_connection_registry.dart';
import '../../profiles/profile_registry.dart';
import '../../services/profile_appearance_service.dart';
import '../../services/app_exit_service.dart';
import '../../utils/error_dialog.dart';
import '../../utils/platform_detector.dart';
import '../../widgets/onboarding_scaffold.dart';
import '../../widgets/studio_profile.dart';
import '../settings/add_connection_screen.dart';
import '../settings/source_libraries_screen.dart';
import '../settings/connection_persistence.dart';
import 'add_local_profile_screen.dart';
import 'parent_access.dart';
import 'profile_name_field.dart';

/// Service authentication has already succeeded. Keep the local identity step
/// explicit, then let the user expand their household or start watching.
class OnboardingProfileScreen extends StatefulWidget {
  const OnboardingProfileScreen({super.key, this.initialPromptHandled = false}) : sessionBuilder = null;

  @visibleForTesting
  const OnboardingProfileScreen.forTesting({super.key, required this.sessionBuilder}) : initialPromptHandled = false;

  final bool initialPromptHandled;
  final WidgetBuilder? sessionBuilder;

  @override
  State<OnboardingProfileScreen> createState() => _OnboardingProfileScreenState();
}

class _OnboardingProfileScreenState extends State<OnboardingProfileScreen> {
  final _name = TextEditingController();
  final _nameFocus = FocusNode(debugLabel: 'Onboarding:Name');
  final _continueFocus = FocusNode(debugLabel: 'Onboarding:Continue');
  final _startFocus = FocusNode(debugLabel: 'Onboarding:Start');
  final _avatarFocus = <ProfileAvatarPreset, FocusNode>{
    for (final preset in profileAvatarGallery) preset: FocusNode(debugLabel: 'Onboarding:Avatar:${preset.name}'),
  };
  ProfileAvatarPreset _preset = ProfileAvatarPreset.portraitSunrise;
  bool _ready = false;
  bool _busy = false;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    final profile = context.read<ActiveProfileProvider>().active;
    if (profile == null) return;
    _initialized = true;
    _name.text = profile.displayName;
    _preset = ProfileAppearanceService.instance.presetFor(profile.id) ?? _preset;
  }

  @override
  void dispose() {
    _name.dispose();
    _nameFocus.dispose();
    _continueFocus.dispose();
    _startFocus.dispose();
    for (final node in _avatarFocus.values) {
      node.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (_busy || _name.text.trim().isEmpty) return;
    final active = context.read<ActiveProfileProvider>();
    final source = active.active;
    if (source == null) return;
    setState(() => _busy = true);
    try {
      final profiles = context.read<ProfileRegistry>();
      Profile profile;
      if (source.isLocal) {
        profile = source.copyWith(displayName: _name.text.trim());
        await profiles.rename(profile.id, profile.displayName);
        // Reload the already-unlocked identity rather than activating it again
        // (which would require repeating its local or parent PIN).
        await active.reloadFromStorage();
      } else {
        // Fallback for accounts whose authenticated UUID was unavailable: the
        // existing Plex picker has already checked this Home user's PIN. Copy
        // only that selected identity, never infer an owner from ordering.
        final links = context.read<ProfileConnectionRegistry>();
        final parentId = source.parentConnectionId;
        if (parentId == null) throw StateError('Missing Plex account');
        final connection = await context.read<ConnectionRegistry>().get(parentId);
        final parentLink = await links.get(source.id, parentId);
        if (connection == null || (source.plexProtected && parentLink?.hasToken != true)) {
          throw StateError('Plex Home identity is not authenticated');
        }
        profile = Profile.local(
          id: 'local-${const Uuid().v4()}',
          displayName: _name.text.trim(),
          avatarThumbUrl: source.avatarThumbUrl,
          createdAt: DateTime.now(),
        );
        if (!mounted) return;
        await persistAndBindConnection(
          context: context,
          connection: connection,
          firstRunProfile: profile,
          bindToProfile: ProfileConnection(
            profileId: profile.id,
            connectionId: parentId,
            userIdentifier: source.plexHomeUserUuid!,
            userToken: parentLink?.userToken,
            tokenAcquiredAt: parentLink?.tokenAcquiredAt,
          ),
        );
      }
      await ProfileAppearanceService.instance.choosePreset(profile.id, _preset);
      if (!mounted) return;
      FocusScope.of(context).unfocus();
      setState(() => _ready = true);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _startFocus.requestFocus();
      });
    } catch (_) {
      if (mounted) await showErrorDialog(context, t.household.saveFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _add({required bool service}) async {
    if (_busy || !await ensureParentAccess(context) || !mounted) return;
    final profile = context.read<ActiveProfileProvider>().active;
    if (profile == null) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            service ? AddConnectionScreen(targetProfile: profile, onboarding: true) : const AddLocalProfileScreen(),
      ),
    );
    if (mounted) setState(() {});
  }

  Future<void> _finish() async {
    if (_busy) return;
    final active = context.read<ActiveProfileProvider>();
    final profile = active.active;
    if (profile == null) return;
    setState(() => _busy = true);
    try {
      final links = await context.read<ProfileConnectionRegistry>().listForProfile(profile.id);
      if (links.isEmpty) {
        if (mounted) await showErrorDialog(context, t.household.connectionRequired);
        return;
      }
      if (!mounted) return;
      final sourcesChosen = await Navigator.of(
        context,
      ).push<bool>(MaterialPageRoute(builder: (_) => SourceLibrariesScreen(profileId: profile.id, firstRun: true)));
      if (!mounted || sourcesChosen != true) return;
      await ProfileAppearanceService.instance.markPersonalizationPending(profile.id);
      await ProfileAppearanceService.instance.completeSetup();
      if (!mounted) return;
      context.read<ActiveProfileBinder>().start();
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder:
              widget.sessionBuilder ?? (_) => ProfileSessionScreen(initialPromptHandled: widget.initialPromptHandled),
        ),
      );
    } catch (_) {
      if (mounted) await showErrorDialog(context, t.household.saveFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _edit() {
    if (_busy) return;
    setState(() => _ready = false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _nameFocus.requestFocus();
    });
  }

  void _back() {
    if (_busy) return;
    if (_ready) {
      _edit();
    } else {
      AppExitService.requestExit();
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<ActiveProfileProvider>().active;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        // Back from the optional step edits the profile; it must never silently
        // mark setup complete or enter an unconfigured session.
        if (!didPop) _back();
      },
      child: Focus(
        canRequestFocus: false,
        onKeyEvent: (_, event) => handleBackKeyAction(event, _back),
        child: OnboardingScaffold(
          title: _ready ? t.onboarding.readyTitle : t.onboarding.profileTitle,
          description: _ready ? t.onboarding.readyHint : t.onboarding.profileHint,
          progress: _ready ? 3 : 2,
          preview: StudioProfilePreview(name: _name.text.trim(), preset: _preset, showName: _ready),
          child: Builder(
            builder: (context) {
              final theme = Theme.of(context);
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: _ready
                    ? [
                        Row(
                          children: [
                            Icon(Icons.check_circle_outline_rounded, color: theme.colorScheme.primary),
                            const SizedBox(width: 8),
                            Expanded(child: Text(t.onboarding.connected, style: theme.textTheme.titleMedium)),
                          ],
                        ),
                        const SizedBox(height: 20),
                        _action(t.onboarding.addService, Icons.add_link_rounded, () => _add(service: true)),
                        const SizedBox(height: 12),
                        _action(t.household.addProfile, Icons.person_add_alt_1_rounded, () => _add(service: false)),
                        const SizedBox(height: 12),
                        _action(t.onboarding.editProfile, Icons.edit_outlined, _edit),
                        const SizedBox(height: 28),
                        FocusableButton(
                          focusNode: _startFocus,
                          unfocusedOpacity: 1,
                          borderRadius: 12,
                          onPressed: _busy ? null : _finish,
                          child: FilledButton.icon(
                            key: const ValueKey('onboarding-start-watching'),
                            onPressed: _busy ? null : _finish,
                            icon: const Icon(Icons.arrow_forward_rounded),
                            label: Text(t.profiles.continueButton),
                          ),
                        ),
                      ]
                    : [
                        Text(t.profiles.profileNameLabel, style: theme.textTheme.labelLarge),
                        const SizedBox(height: 8),
                        ProfileNameField(
                          controller: _name,
                          focusNode: _nameFocus,
                          hintText: t.profiles.profileNameHint,
                          onChanged: () => setState(() {}),
                          onNavigateDown: PlatformDetector.isTV() ? () => _avatarFocus[_preset]!.requestFocus() : null,
                        ),
                        const SizedBox(height: 14),
                        Text(t.household.avatarGallery, style: theme.textTheme.labelLarge),
                        const SizedBox(height: 12),
                        StudioAvatarGrid(
                          keyPrefix: 'onboarding-avatar',
                          selected: _preset,
                          nodes: _avatarFocus,
                          above: _nameFocus,
                          below: _name.text.trim().isNotEmpty && profile != null ? _continueFocus : null,
                          onSelect: _busy ? null : (preset) => setState(() => _preset = preset),
                        ),
                        const SizedBox(height: 14),
                        FocusableButton(
                          focusNode: _continueFocus,
                          unfocusedOpacity: 1,
                          borderRadius: 12,
                          onNavigateUp: PlatformDetector.isTV() ? () => _avatarFocus[_preset]!.requestFocus() : null,
                          onPressed: _busy || _name.text.trim().isEmpty || profile == null ? null : _save,
                          child: FilledButton.icon(
                            key: const ValueKey('onboarding-profile-continue'),
                            onPressed: _busy || _name.text.trim().isEmpty || profile == null ? null : _save,
                            iconAlignment: IconAlignment.end,
                            icon: const Icon(Icons.arrow_forward_rounded, size: 19),
                            label: Text(t.profiles.continueButton),
                          ),
                        ),
                      ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _action(String label, IconData icon, VoidCallback onPressed) =>
      StudioChoice(label: label, leading: Icon(icon), onPressed: _busy ? null : onPressed);
}
