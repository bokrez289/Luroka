import 'package:flutter/material.dart';

import '../focus/focusable_button.dart';
import '../profiles/profile.dart';
import '../profiles/profile_avatar.dart';
import '../services/profile_appearance_service.dart';
import '../utils/initials_palette.dart';
import '../utils/platform_detector.dart';
import 'profile_avatar_artwork.dart';

class StudioProfilePreview extends StatelessWidget {
  const StudioProfilePreview({super.key, required this.name, this.profile, this.preset, this.showName = true});

  final String name;
  final Profile? profile;
  final ProfileAvatarPreset? preset;
  final bool showName;

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    final wide = screen.width >= 740 && screen.width >= screen.height;
    final size = wide ? (screen.width * .185).clamp(128.0, 230.0) : 88.0;
    final theme = Theme.of(context);
    final avatar = profile != null
        ? ProfileAvatar(profile: profile, size: size, showLockBadge: false)
        : preset != null
        ? ProfileAvatarArtwork(preset: preset!, size: size)
        : CircleAvatar(
            radius: size / 2,
            backgroundColor: colorForName(name, theme),
            foregroundColor: name.isEmpty ? theme.colorScheme.onPrimary : Colors.white,
            child: name.isEmpty
                ? Icon(Icons.person_outline_rounded, size: size * .5)
                : Text(
                    initialOf(name),
                    style: TextStyle(fontSize: size * .42, fontWeight: FontWeight.w600),
                  ),
          );
    return ExcludeSemantics(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedSwitcher(
            duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 170),
            child: Container(
              key: ValueKey(preset),
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white10,
                border: Border.all(color: Colors.white24),
                boxShadow: const [BoxShadow(color: Color(0x44302838), blurRadius: 40, spreadRadius: 10)],
              ),
              child: avatar,
            ),
          ),
          if (name.isNotEmpty && (wide || showName)) ...[
            SizedBox(height: wide ? 20 : 8),
            Text(
              name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: wide ? 32 : 22, fontWeight: FontWeight.w700),
            ),
          ],
        ],
      ),
    );
  }
}

class StudioAvatarGrid extends StatelessWidget {
  const StudioAvatarGrid({
    super.key,
    required this.selected,
    required this.nodes,
    required this.onSelect,
    required this.below,
    this.above,
    this.keyPrefix = 'profile-preset',
  });

  final ProfileAvatarPreset? selected;
  final Map<ProfileAvatarPreset, FocusNode> nodes;
  final ValueChanged<ProfileAvatarPreset>? onSelect;
  final FocusNode? above, below;
  final String keyPrefix;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final colors = Theme.of(context).colorScheme;
      final tv = PlatformDetector.isTV();
      final columns = ((constraints.maxWidth + 8) / (tv ? 51 : 56)).floor().clamp(2, 7);
      final maxSize = tv ? (MediaQuery.sizeOf(context).height * .085).clamp(40.0, 62.0) : 62.0;
      final size = ((constraints.maxWidth + 8) / columns - 8).clamp(32.0, maxSize);
      void focus(int i) => nodes[profileAvatarGallery[i]]!.requestFocus();
      return Wrap(
        spacing: (constraints.maxWidth - size * columns) / (columns - 1),
        runSpacing: 8,
        alignment: WrapAlignment.center,
        children: [
          for (final (index, preset) in profileAvatarGallery.indexed)
            Semantics(
              selected: selected == preset,
              label: profilePresetLabel(preset),
              child: SizedBox.square(
                dimension: size,
                child: FocusableButton(
                  focusNode: nodes[preset],
                  autofocus: preset == (selected ?? profileAvatarGallery.first),
                  onNavigateLeft: tv
                      ? () {
                          if (index % columns > 0) focus(index - 1);
                        }
                      : null,
                  onNavigateRight: tv
                      ? () {
                          if (index % columns < columns - 1 && index + 1 < profileAvatarGallery.length) {
                            focus(index + 1);
                          }
                        }
                      : null,
                  onNavigateUp: tv
                      ? () {
                          if (index >= columns) {
                            focus(index - columns);
                          } else {
                            above?.requestFocus();
                          }
                        }
                      : null,
                  onNavigateDown: tv
                      ? () {
                          if (index + columns < profileAvatarGallery.length) {
                            focus(index + columns);
                          } else {
                            below?.requestFocus();
                          }
                        }
                      : null,
                  borderRadius: size,
                  unfocusedOpacity: 1,
                  onPressed: onSelect == null ? null : () => onSelect!(preset),
                  child: InkWell(
                    key: ValueKey('$keyPrefix-${preset.name}'),
                    customBorder: const CircleBorder(),
                    onTap: onSelect == null ? null : () => onSelect!(preset),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        ProfileAvatarArtwork(preset: preset, size: size - 4),
                        if (selected == preset) ...[
                          Positioned.fill(
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: colors.primary, width: 2),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: CircleAvatar(
                              radius: 9,
                              backgroundColor: colors.primary,
                              child: Icon(Icons.check_rounded, color: colors.onPrimary, size: 15),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      );
    },
  );
}
