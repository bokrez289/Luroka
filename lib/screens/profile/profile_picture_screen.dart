import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../focus/focusable_button.dart';
import '../../focus/focusable_wrapper.dart';
import '../../focus/key_event_utils.dart';
import '../../i18n/strings.g.dart';
import '../../profiles/profile.dart';
import '../../profiles/active_profile_provider.dart';
import '../../profiles/profile_avatar.dart';
import '../../services/kids_profile_service.dart';
import '../../services/profile_appearance_service.dart';
import '../../utils/platform_detector.dart';
import '../../utils/error_dialog.dart';
import '../../widgets/focused_scroll_scaffold.dart';
import '../../widgets/onboarding_scaffold.dart';
import '../../widgets/profile_avatar_artwork.dart';
import '../../widgets/studio_profile.dart';
import '../../widgets/tv_settings_chrome.dart';
import 'kids_settings_screen.dart';
import 'parent_access.dart';

class ProfilePictureScreen extends StatefulWidget {
  const ProfilePictureScreen({super.key, required this.profile, this.creating = false});
  final Profile profile;
  final bool creating;
  @override
  State<ProfilePictureScreen> createState() => _ProfilePictureScreenState();
}

class _ProfilePictureScreenState extends State<ProfilePictureScreen> {
  bool _busy = false;
  final _appearance = ProfileAppearanceService.instance;
  final _presetFocus = {
    for (final preset in profileAvatarGallery) preset: FocusNode(debugLabel: 'ProfilePicture:${preset.name}'),
  };
  final _resetFocus = FocusNode(debugLabel: 'ProfilePicture:reset');
  final _closeFocus = FocusNode(debugLabel: 'ProfilePicture:close');
  FocusNode? _lastGalleryFocus;

  @override
  void dispose() {
    for (final node in _presetFocus.values) {
      node.dispose();
    }
    _resetFocus.dispose();
    _closeFocus.dispose();
    super.dispose();
  }

  Future<void> _change(ProfileAvatarPreset? preset, {bool photo = false}) async {
    final kids = KidsProfileService.instance;
    if (_busy || kids.isActiveKids) return;
    final owner = kids.activeId;
    setState(() => _busy = true);
    try {
      if (kids.hasKids && !await ensureParentAccess(context)) return;
      if (!mounted || kids.activeId != owner || kids.isActiveKids) return;
      if (photo) {
        final bytes = await ProfileAppearanceService.pickPhoto();
        if (bytes == null || !mounted || kids.activeId != owner || kids.isActiveKids) return;
        await _appearance.setPhoto(widget.profile.id, bytes);
      } else if (preset != null) {
        await _appearance.choosePreset(widget.profile.id, preset);
      } else {
        await _appearance.reset(widget.profile.id);
      }
    } catch (_) {
      if (mounted) await showErrorDialog(context, t.household.pictureFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (KidsProfileService.instance.isActiveKids) return const KidsSettingsScreen();
    if (widget.creating) return _creationPicker(context);
    final serverAvatar = context.watch<ActiveProfileProvider?>()?.avatarUrlFor(widget.profile.id);
    if (PlatformDetector.isTV()) return _tvPicker(context, serverAvatar);
    return FocusedScrollScaffold(
      title: Text(t.household.changePicture),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          sliver: SliverList.list(
            children: [
              const SizedBox(height: 4),
              Center(
                child: ProfileAvatar(profile: widget.profile, size: 72, avatarUrl: serverAvatar),
              ),
              const SizedBox(height: 6),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Text(
                    t.household.pictureHint,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.35),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: OutlinedButton.icon(
                  key: const ValueKey('profile-choose-photo'),
                  onPressed: _busy ? null : () => _change(null, photo: true),
                  icon: const Icon(Icons.add_photo_alternate_outlined),
                  label: Text(t.household.choosePhoto),
                ),
              ),
              const SizedBox(height: 3),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: Text(
                    t.household.photoHint,
                    textAlign: TextAlign.center,
                    style: Theme.of(
                      context,
                    ).textTheme.labelSmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Center(
                child: Text(
                  t.household.avatarGallery,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              Center(
                child: Text(
                  t.household.avatarIllustrationHint,
                  style: Theme.of(
                    context,
                  ).textTheme.labelSmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                ),
              ),
              const SizedBox(height: 8),
              LayoutBuilder(
                builder: (context, bounds) {
                  const gap = 8.0;
                  final columns = ((bounds.maxWidth + gap) / (88 + gap)).floor().clamp(2, 4);
                  final tileWidth = (bounds.maxWidth - gap * (columns - 1)) / columns;
                  final artworkSize = (tileWidth - 14).clamp(56.0, 78.0);
                  return Center(
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      runAlignment: WrapAlignment.center,
                      spacing: gap,
                      runSpacing: gap,
                      children: [
                        for (final preset in profileAvatarGallery)
                          FocusableWrapper(
                            key: ValueKey('profile-preset-${preset.name}'),
                            semanticLabel: profilePresetLabel(preset),
                            checked: _appearance.presetFor(widget.profile.id) == preset,
                            onSelect: _busy ? null : () => _change(preset),
                            canRequestFocus: !_busy,
                            borderRadius: 16,
                            descendantsAreFocusable: false,
                            child: InkWell(
                              canRequestFocus: false,
                              borderRadius: BorderRadius.circular(16),
                              onTap: _busy ? null : () => _change(preset),
                              child: Container(
                                width: tileWidth,
                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                                  border: Border.all(
                                    color: _appearance.presetFor(widget.profile.id) == preset
                                        ? Theme.of(context).colorScheme.primary
                                        : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    ProfileAvatarArtwork(preset: preset, size: artworkSize),
                                    const SizedBox(height: 4),
                                    Text(
                                      profilePresetLabel(preset),
                                      textAlign: TextAlign.center,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context).textTheme.labelMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 14),
              Center(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    TextButton(onPressed: _busy ? null : () => _change(null), child: Text(t.household.serverPicture)),
                    FilledButton(
                      key: const ValueKey('profile-picture-done'),
                      onPressed: _busy ? null : () => Navigator.of(context).pop(),
                      child: Text(t.common.close),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }

  Widget _creationPicker(BuildContext context) {
    final tv = PlatformDetector.isTV();
    final selected = _appearance.presetFor(widget.profile.id);
    final done = _busy ? null : () => Navigator.of(context).maybePop();
    return PopScope(
      canPop: !_busy,
      child: Focus(
        canRequestFocus: false,
        onKeyEvent: (_, event) => handleBackKeyNavigation(context, event),
        child: OnboardingScaffold(
          title: t.household.changePicture,
          description: tv ? t.household.avatarGallery : t.household.pictureHint,
          onBack: done,
          preview: StudioProfilePreview(profile: widget.profile, name: widget.profile.displayName),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              StudioAvatarGrid(selected: selected, nodes: _presetFocus, below: _resetFocus, onSelect: _change),
              const SizedBox(height: 12),
              if (!tv) ...[
                OutlinedButton.icon(
                  key: const ValueKey('profile-choose-photo'),
                  onPressed: _busy ? null : () => _change(null, photo: true),
                  icon: const Icon(Icons.add_photo_alternate_outlined),
                  label: Text(t.household.choosePhoto),
                ),
                Text(t.household.photoHint, style: const TextStyle(fontSize: 13, color: Color(0xffc7cfe1))),
              ],
              FocusableButton(
                focusNode: _resetFocus,
                unfocusedOpacity: 1,
                onNavigateUp: () => _presetFocus[selected ?? profileAvatarGallery.first]!.requestFocus(),
                onPressed: _busy ? null : () => _change(null),
                child: TextButton(
                  key: const ValueKey('profile-picture-reset'),
                  onPressed: _busy ? null : () => _change(null),
                  child: Text(t.household.serverPicture),
                ),
              ),
              const SizedBox(height: 8),
              FocusableButton(
                focusNode: _closeFocus,
                unfocusedOpacity: 1,
                borderRadius: 12,
                onPressed: done,
                child: FilledButton.icon(
                  key: const ValueKey('profile-picture-done'),
                  onPressed: done,
                  icon: const Icon(Icons.arrow_forward_rounded),
                  iconAlignment: IconAlignment.end,
                  label: Text(t.profiles.continueButton),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tvPicker(BuildContext context, String? serverAvatar) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final selected = _appearance.presetFor(widget.profile.id);
    final insets = tvSettingsInsets(MediaQuery.sizeOf(context).width);
    final preview = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ProfileAvatar(profile: widget.profile, size: 96, avatarUrl: serverAvatar, showLockBadge: false),
        const SizedBox(height: 10),
        Text(widget.profile.displayName, textAlign: TextAlign.center, style: theme.textTheme.titleMedium),
        if (selected != null)
          Text(
            profilePresetLabel(selected),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
      ],
    );
    return PopScope(
      canPop: !_busy,
      child: FocusedScrollScaffold(
        title: Text(t.household.changePicture),
        bottomBar: SafeArea(
          top: false,
          child: Padding(
            padding: insets.copyWith(top: 6, bottom: 8),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              children: [
                FocusableButton(
                  focusNode: _resetFocus,
                  onNavigateUp: () => (_lastGalleryFocus ?? _presetFocus.values.last).requestFocus(),
                  onPressed: () => _change(null),
                  child: TextButton(
                    key: const ValueKey('profile-picture-reset'),
                    onPressed: _busy ? null : () => _change(null),
                    child: Text(t.household.serverPicture),
                  ),
                ),
                FocusableButton(
                  focusNode: _closeFocus,
                  onNavigateUp: () => (_lastGalleryFocus ?? _presetFocus.values.last).requestFocus(),
                  onPressed: () => Navigator.of(context).maybePop(),
                  child: FilledButton(
                    key: const ValueKey('profile-picture-done'),
                    onPressed: _busy ? null : () => Navigator.of(context).maybePop(),
                    child: Text(t.common.close),
                  ),
                ),
              ],
            ),
          ),
        ),
        slivers: [
          SliverPadding(
            padding: insets.copyWith(top: 12, bottom: 16),
            sliver: SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1130),
                  child: LayoutBuilder(
                    builder: (context, bounds) {
                      final split = bounds.maxWidth >= 660;
                      final gallery = _tvGallery(context, selected);
                      return split
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(width: 156, child: preview),
                                const SizedBox(width: 28),
                                Expanded(child: gallery),
                              ],
                            )
                          : Column(children: [preview, const SizedBox(height: 18), gallery]);
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tvGallery(BuildContext context, ProfileAvatarPreset? selected) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final labelHeight = MediaQuery.textScalerOf(context).scale(13) * 2.5;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(t.household.avatarGallery, style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, bounds) {
            const gap = 8.0;
            final columns = ((bounds.maxWidth + gap) / 84).floor().clamp(2, 7);
            final width = ((bounds.maxWidth - (columns - 1) * gap) / columns).floorToDouble();
            final artworkSize = (width - 18).clamp(42.0, 58.0);
            final rtl = Directionality.of(context) == TextDirection.rtl;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final (index, preset) in profileAvatarGallery.indexed)
                  SizedBox(
                    key: ValueKey('profile-preset-${preset.name}'),
                    width: width,
                    child: FocusableWrapper(
                      focusNode: _presetFocus[preset],
                      autofocus: (selected ?? profileAvatarGallery.first) == preset,
                      disableScale: true,
                      borderRadius: 12,
                      semanticLabel: profilePresetLabel(preset),
                      checked: selected == preset,
                      descendantsAreFocusable: false,
                      onSelect: () => _change(preset),
                      onNavigateLeft: _horizontalPreset(index, rtl ? 1 : -1, columns),
                      onNavigateRight: _horizontalPreset(index, rtl ? -1 : 1, columns),
                      onNavigateUp: index >= columns
                          ? _presetFocus[profileAvatarGallery[index - columns]]!.requestFocus
                          : () {},
                      onNavigateDown: index ~/ columns < (profileAvatarGallery.length - 1) ~/ columns
                          ? _presetFocus[profileAvatarGallery[(index + columns).clamp(
                                  0,
                                  profileAvatarGallery.length - 1,
                                )]]!
                                .requestFocus
                          : () {
                              _lastGalleryFocus = _presetFocus[preset];
                              (index % columns < columns / 2 ? _resetFocus : _closeFocus).requestFocus();
                            },
                      child: Material(
                        color: selected == preset ? colors.primaryContainer : colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                        child: InkWell(
                          canRequestFocus: false,
                          borderRadius: BorderRadius.circular(12),
                          onTap: _busy ? null : () => _change(preset),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(4, 7, 4, 4),
                            child: Column(
                              children: [
                                Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    ProfileAvatarArtwork(preset: preset, size: artworkSize),
                                    if (selected == preset)
                                      PositionedDirectional(
                                        end: -4,
                                        bottom: -2,
                                        child: Icon(Icons.check_circle_rounded, color: colors.primary, size: 17),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                SizedBox(
                                  height: labelHeight,
                                  child: Text(
                                    profilePresetLabel(preset),
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.labelMedium?.copyWith(
                                      fontSize: 13,
                                      height: 1.18,
                                      color: selected == preset ? colors.onPrimaryContainer : colors.onSurface,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  VoidCallback _horizontalPreset(int index, int delta, int columns) {
    final next = index + delta;
    return next >= 0 && next < profileAvatarGallery.length && next ~/ columns == index ~/ columns
        ? _presetFocus[profileAvatarGallery[next]]!.requestFocus
        : () {};
  }
}
