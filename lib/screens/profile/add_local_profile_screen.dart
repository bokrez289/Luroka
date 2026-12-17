import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../focus/focusable_button.dart';
import '../../focus/key_event_utils.dart';
import '../../i18n/strings.g.dart';
import '../../mixins/controller_disposer_mixin.dart';
import '../../profiles/profile.dart';
import '../../profiles/profile_activation.dart';
import '../../profiles/profile_registry.dart';
import '../../utils/error_dialog.dart';
import '../../utils/platform_detector.dart';
import '../../widgets/onboarding_scaffold.dart';
import '../../widgets/studio_profile.dart';
import '../../widgets/tv_settings_chrome.dart';
import '../settings/add_connection_screen.dart';
import 'pin_entry_dialog.dart';
import 'pin_status_row.dart';
import 'profile_name_field.dart';
import '../../services/kids_profile_service.dart';
import '../../services/profile_appearance_service.dart';
import '../../services/storage_service.dart';
import 'kids_settings_screen.dart';
import '../../profiles/profile_connection_registry.dart';
import 'profile_picture_screen.dart';

/// Create a local "Luroka" profile — name + optional 4-digit PIN.
///
/// On save, routes into [AddConnectionScreen] so the user can either add
/// a brand-new Plex/Jellyfin connection to this profile or borrow one from
/// an existing profile. Profiles with zero connections are stored but
/// blocked from activation.
class AddLocalProfileScreen extends StatefulWidget {
  const AddLocalProfileScreen({super.key, this.offerSwitchAfterCreate = false});

  final bool offerSwitchAfterCreate;

  @override
  State<AddLocalProfileScreen> createState() => _AddLocalProfileScreenState();
}

class _AddLocalProfileScreenState extends State<AddLocalProfileScreen> with ControllerDisposerMixin {
  late final TextEditingController _nameController = createTextEditingController();
  final _nameFocus = FocusNode(debugLabel: 'AddLocalProfile:Name');
  final _setPinFocus = FocusNode(debugLabel: 'AddLocalProfile:SetPin');
  final _continueFocus = FocusNode(debugLabel: 'AddLocalProfile:Continue');
  final _cancelFocus = FocusNode(debugLabel: 'AddLocalProfile:Cancel');
  final _switchFocus = FocusNode(debugLabel: 'AddLocalProfile:SwitchCreated');
  String? _pinHash;
  bool _saving = false;
  Profile? _createdProfile;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    if (PlatformDetector.isTV()) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _nameFocus.requestFocus();
      });
    }
  }

  @override
  void dispose() {
    _nameFocus.dispose();
    _setPinFocus.dispose();
    _continueFocus.dispose();
    _cancelFocus.dispose();
    _switchFocus.dispose();
    super.dispose();
  }

  Future<void> _setPin() async {
    final pin = await captureAndConfirmPin(
      context,
      onMismatch: (ctx) => showErrorDialog(ctx, t.profiles.pinsDontMatch),
    );
    if (pin == null || !mounted) return;
    setState(() => _pinHash = computePinHash(pin));
  }

  void _clearPin() => setState(() => _pinHash = null);

  Future<void> _saveAndContinue() async {
    if (_saving || KidsProfileService.instance.isActiveKids) return;
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    setState(() => _saving = true);

    try {
      final registry = context.read<ProfileRegistry>();
      final profile = Profile.local(
        id: _createdProfile?.id ?? 'local-${const Uuid().v4()}',
        displayName: name,
        pinHash: _pinHash,
        sortOrder: _createdProfile?.sortOrder ?? DateTime.now().millisecondsSinceEpoch,
        createdAt: _createdProfile?.createdAt ?? DateTime.now(),
      );
      final isNew = _createdProfile == null;
      await registry.upsert(profile);
      _createdProfile = profile;
      await (await StorageService.getInstance()).initializeNewProfileHome(profile.id);
      await ProfileAppearanceService.instance.markPersonalizationPending(profile.id);
      await ProfileAppearanceService.instance.markSourceSelectionPending(profile.id);

      if (!mounted) return;
      if (isNew) {
        await Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => ProfilePictureScreen(profile: profile, creating: true)));
      }
      if (!mounted) return;
      // Drop the user into the connection picker so they end up with at least
      // one connection. The picker offers both new sign-ins and borrowing from
      // existing profiles — empty borrow lists no longer trap the user.
      final navigator = Navigator.of(context);
      await navigator.push(
        MaterialPageRoute(builder: (_) => AddConnectionScreen(targetProfile: profile, onboarding: true)),
      );
      if (!mounted) return;
      final links = await context.read<ProfileConnectionRegistry>().listForProfile(profile.id);
      if (!mounted) return;
      if (links.isEmpty) {
        await showErrorDialog(context, t.household.connectionRequired);
        return;
      }
      if (!mounted) return;
      if (widget.offerSwitchAfterCreate) {
        setState(() => _ready = true);
      } else {
        navigator.pop(true);
      }
    } catch (_) {
      if (mounted) await showErrorDialog(context, t.household.saveFailed);
    } finally {
      // A failed upsert (or returning from the connection picker without
      // popping) must re-enable the button instead of wedging it.
      if (mounted) {
        setState(() => _saving = false);
        if (_ready) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && _ready && !_saving) _switchFocus.requestFocus();
          });
        }
      }
    }
  }

  Future<void> _switchToCreated() async {
    final profile = _createdProfile;
    if (_saving || profile == null) return;
    setState(() => _saving = true);
    try {
      final switched = await switchProfileFromUi(context, profile);
      if (mounted && switched) Navigator.of(context).pop(true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (KidsProfileService.instance.isActiveKids) return const KidsSettingsScreen();
    final name = _nameController.text.trim();
    final subpage = TvSettingsNavigation.maybeOf(context)?.subpage == true;
    final size = MediaQuery.sizeOf(context);
    final wide = size.width >= 740 && size.width >= size.height;
    final sharedHint = Text(
      t.household.sharedHint,
      style: const TextStyle(fontSize: 13, height: 1.4, color: Color(0xffc7cfe1)),
      textAlign: wide ? TextAlign.center : TextAlign.start,
    );
    final save = _saving || name.isEmpty ? null : _saveAndContinue;
    return Focus(
      canRequestFocus: false,
      onKeyEvent: (_, event) => handleBackKeyNavigation(context, event),
      child: OnboardingScaffold(
        subpage: subpage,
        onBack: Navigator.canPop(context) ? () => Navigator.maybePop(context) : null,
        title: _ready ? t.profileSetupGuide.createdTitle : t.profiles.newProfile,
        description: _ready ? t.profileSetupGuide.createdDescription : t.household.addHint,
        preview: Column(
          children: [
            StudioProfilePreview(name: name, profile: _createdProfile, showName: _ready),
            if (!_ready && wide) Padding(padding: const EdgeInsets.fromLTRB(26, 18, 12, 0), child: sharedHint),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: _ready
              ? [
                  FocusableButton(
                    autofocus: true,
                    focusNode: _switchFocus,
                    unfocusedOpacity: 1,
                    borderRadius: 12,
                    onPressed: _saving ? null : _switchToCreated,
                    child: FilledButton(
                      key: const ValueKey('profile-created-switch'),
                      onPressed: _saving ? null : _switchToCreated,
                      child: Text(t.profileSetupGuide.switchProfile),
                    ),
                  ),
                  const SizedBox(height: 12),
                  FocusableButton(
                    unfocusedOpacity: 1,
                    onPressed: _saving ? null : () => Navigator.of(context).pop(true),
                    child: OutlinedButton(
                      key: const ValueKey('profile-created-stay'),
                      onPressed: _saving ? null : () => Navigator.of(context).pop(true),
                      child: Text(t.profileSetupGuide.stayHere),
                    ),
                  ),
                ]
              : [
                  Text(t.profiles.profileNameLabel, style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  ProfileNameField(
                    controller: _nameController,
                    focusNode: _nameFocus,
                    hintText: t.profiles.profileNameHint,
                    onChanged: () => setState(() {}),
                    onNavigateDown: _setPinFocus.requestFocus,
                  ),
                  const SizedBox(height: 16),
                  if (_pinHash == null)
                    StudioChoice(
                      focusNode: _setPinFocus,
                      leading: const Icon(Icons.lock_outline_rounded),
                      label: t.profiles.pinProtectionOptional,
                      hint: t.profiles.pinExplain,
                      onPressed: _saving ? null : _setPin,
                    )
                  else
                    PinStatusRow(changeFocusNode: _setPinFocus, onChange: _setPin, onRemove: _clearPin),
                  if (!wide) ...[const SizedBox(height: 14), sharedHint],
                  const SizedBox(height: 18),
                  FocusableButton(
                    focusNode: _continueFocus,
                    unfocusedOpacity: 1,
                    borderRadius: 12,
                    onPressed: save,
                    onNavigateUp: _setPinFocus.requestFocus,
                    child: FilledButton.icon(
                      onPressed: save,
                      icon: const Icon(Icons.arrow_forward_rounded),
                      iconAlignment: IconAlignment.end,
                      label: Text(t.profiles.continueButton),
                    ),
                  ),
                  const SizedBox(height: 8),
                  FocusableButton(
                    focusNode: _cancelFocus,
                    unfocusedOpacity: 1,
                    useBackgroundFocus: true,
                    onPressed: _saving ? null : () => Navigator.of(context).pop(),
                    child: TextButton(
                      onPressed: _saving ? null : () => Navigator.of(context).pop(),
                      child: Text(t.common.cancel),
                    ),
                  ),
                ],
        ),
      ),
    );
  }
}
