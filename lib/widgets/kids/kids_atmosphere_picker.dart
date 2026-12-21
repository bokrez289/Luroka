import '../../i18n/kids_labels.dart';
import 'package:flutter/material.dart';

import '../../focus/focusable_button.dart';
import '../../i18n/strings.g.dart';
import '../../models/kids_atmosphere.dart';
import '../../services/kids_profile_service.dart';
import '../../utils/platform_detector.dart';

String sceneAsset(String scene) => switch (scene) {
  'Sunlit Coast' => 'assets/branding/worlds/coast-hero.webp',
  'Moonrise' => 'assets/branding/worlds/after-girl.webp',
  _ => 'assets/branding/worlds/after-boy.webp',
};

class AfterglowPicker extends StatelessWidget {
  const AfterglowPicker({super.key, required this.scene, required this.onChanged, this.autofocus = false});
  final bool autofocus;
  final String scene;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(t.kidsUi.labelAfterglow, style: Theme.of(context).textTheme.titleSmall),
      const SizedBox(height: 8),
      Row(
        children: [
          for (final name in KidsProfileService.afterglow)
            Expanded(
              child: Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: PlatformDetector.isTV()
                    ? _tvScene(context, name)
                    : Semantics(
                        selected: name == scene,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            side: BorderSide(
                              color: scene == name ? Theme.of(context).colorScheme.primary : Colors.transparent,
                              width: 3,
                            ),
                          ),
                          onPressed: onChanged == null ? null : () => onChanged!(name),
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(9),
                                  child: Image.asset(sceneAsset(name), excludeFromSemantics: true),
                                ),
                                Text(
                                  kidsLabel(name),
                                  textAlign: TextAlign.center,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
              ),
            ),
        ],
      ),
    ],
  );

  Widget _tvScene(BuildContext context, String name) {
    final selected = name == scene;
    final select = onChanged == null ? null : () => onChanged!(name);
    return FocusableButton(
      key: ValueKey('scene-$name'),
      autofocus: autofocus && selected,
      borderRadius: 16,
      focusColor: const Color(0xffffd66b),
      unfocusedOpacity: .88,
      onPressed: select,
      child: Semantics(
        selected: selected,
        button: true,
        child: GestureDetector(
          onTap: select,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: const Color(0xff16243a), borderRadius: BorderRadius.circular(16)),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    sceneAsset(name),
                    width: double.infinity,
                    height: (MediaQuery.sizeOf(context).height * .26).clamp(84.0, 210.0),
                    fit: BoxFit.cover,
                    excludeFromSemantics: true,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (selected) ...[
                        const Icon(Icons.check_circle_rounded, color: Color(0xff85efcc)),
                        const SizedBox(width: 8),
                      ],
                      Flexible(
                        child: Text(
                          kidsLabel(name),
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String kidsAtmosphereLabel(KidsAtmosphere value) => switch (value) {
  KidsAtmosphere.sunshine => t.kidsShelf.sunshine,
  KidsAtmosphere.berry => t.kidsShelf.berry,
  KidsAtmosphere.mint => t.kidsShelf.mint,
  KidsAtmosphere.sky => t.kidsShelf.sky,
};

/// A draft preview; selection is saved only with the rest of the profile.
class KidsAtmospherePicker extends StatelessWidget {
  const KidsAtmospherePicker({super.key, required this.value, required this.onChanged, required this.scene});
  final KidsAtmosphere value;
  final ValueChanged<KidsAtmosphere>? onChanged;
  final String scene;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(t.kidsUi.labelThemeColour, style: Theme.of(context).textTheme.titleSmall),
      const SizedBox(height: 12),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final choice in KidsAtmosphere.values)
            Semantics(
              selected: choice == value,
              child: FocusableButton(
                key: ValueKey('kids-atmosphere-${choice.name}'),
                borderRadius: 20,
                onPressed: onChanged == null ? null : () => onChanged!(choice),
                child: ChoiceChip(
                  label: Text(choice == KidsAtmosphere.sunshine ? t.kidsUi.labelDefault : kidsAtmosphereLabel(choice)),
                  avatar: CircleAvatar(backgroundColor: choice.accentFor(scene), radius: 8),
                  selected: choice == value,
                  onSelected: onChanged == null ? null : (_) => onChanged!(choice),
                ),
              ),
            ),
        ],
      ),
    ],
  );
}

class KidsHomePreview extends StatelessWidget {
  const KidsHomePreview({
    super.key,
    required this.value,
    required this.scene,
    this.tv = false,
    this.name,
    this.themed = true,
  });

  final KidsAtmosphere value;
  final String scene;
  final bool tv;
  final String? name;
  final bool themed;

  @override
  Widget build(BuildContext context) => Semantics(
    label: kidsLabel(scene),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: AspectRatio(
        aspectRatio: tv ? 1.65 : 2.4,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: themed ? value.background : Theme.of(context).colorScheme.surfaceContainer),
            if (themed && scene == 'Carousel')
              Image.asset(
                tv ? 'assets/branding/kids-world-tv.webp' : 'assets/branding/kids-world-phone.webp',
                fit: BoxFit.cover,
              ),
            if (themed && scene != 'Carousel') Image.asset(sceneAsset(scene), fit: BoxFit.cover),
            if (themed) ...[
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      value == KidsAtmosphere.sunshine ? Colors.transparent : value.skyTint.withValues(alpha: .38),
                      Colors.transparent,
                    ],
                    stops: const [0, .72],
                  ),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [value.background.withValues(alpha: .72), value.background.withValues(alpha: 0)],
                  ),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, value.background],
                    stops: const [.50, 1],
                  ),
                ),
              ),
            ],
            PositionedDirectional(
              start: 14,
              end: 14,
              bottom: 12,
              child: tv
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name?.isNotEmpty == true ? t.kids.welcome(name: name!) : t.kids.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: themed ? Colors.white : null,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          themed ? t.kidsShelf.pickSomething : t.kids.theme,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: themed ? Colors.white70 : null),
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(
                          child: Text(
                            t.kidsShelf.pickSomething,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 8),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: value.accentFor(scene),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            child: Text(
                              t.kids.movies,
                              style: TextStyle(color: value.background, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    ),
  );
}
