import '../../i18n/kids_labels.dart';
import 'package:flutter/material.dart';

import '../../focus/focusable_button.dart';
import '../../i18n/strings.g.dart';
import '../../models/kids_atmosphere.dart';
import '../../services/kids_profile_service.dart';
import '../../utils/platform_detector.dart';
import 'kids_artwork.dart';

String sceneAsset(String scene) => switch (scene) {
  'Carousel' => 'assets/branding/worlds/dayboat.webp',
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
  Widget build(BuildContext context) {
    final carousel = scene == 'Carousel';
    final background = tv && carousel && value == KidsAtmosphere.sunshine
        ? const Color(0xff10111d)
        : value.backgroundFor(scene);
    final accent = value.accentFor(scene);
    final welcome = name?.isNotEmpty == true ? t.kids.welcome(name: name!) : t.kids.title;
    if (!themed) return Text('${t.kids.theme}: ${t.common.off}');

    Widget art(int id, double width, double height, double radius) => ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.asset(
        worldAsset(id, previewScene: scene),
        width: width,
        height: height,
        fit: BoxFit.cover,
      ),
    );

    return Semantics(
      label: '$welcome, ${kidsLabel(scene)}, ${kidsAtmosphereLabel(value)}',
      excludeSemantics: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: FittedBox(
            child: Container(
              width: 480,
              height: 270,
              color: background,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (carousel) ...[
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: const Alignment(0, -.4),
                          radius: .85,
                          colors: [Color.alphaBlend(accent.withValues(alpha: .32), background), background],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 44,
                      left: -28,
                      right: -28,
                      height: 140,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          art(8, 84, 98, 12),
                          art(5, 102, 116, 14),
                          Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(color: accent, borderRadius: BorderRadius.circular(18)),
                            child: art(4, 128, 132, 15),
                          ),
                          art(9, 102, 116, 14),
                          art(7, 84, 98, 12),
                        ],
                      ),
                    ),
                  ] else ...[
                    Image.asset(sceneAsset(scene), fit: BoxFit.cover),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [background, background.withValues(alpha: .68), Colors.transparent],
                          stops: const [0, .32, .75],
                        ),
                      ),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, background],
                          stops: const [.44, .82],
                        ),
                      ),
                    ),
                    PositionedDirectional(
                      start: 20,
                      top: 96,
                      width: 226,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          kidsLabel(scene),
                          style: TextStyle(color: accent, fontSize: 32, fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                  ],
                  PositionedDirectional(
                    start: 20,
                    end: 20,
                    top: 10,
                    height: 27,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        welcome,
                        maxLines: 1,
                        style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 18,
                    right: 18,
                    bottom: 15,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (carousel)
                          for (final id in [1, 2, 3, 6, 10, 11, 13, 15]) art(id, 44, 44, 22)
                        else
                          for (final id in [4, 5, 6, 7, 8]) art(id, 82, 50, 7),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
