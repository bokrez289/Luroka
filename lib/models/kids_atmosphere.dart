import 'package:flutter/material.dart';

/// Profile-owned appearance, independent of parental restrictions.
enum KidsAtmosphere {
  sunshine(Color(0xff071529), Color(0xffffdc55), Colors.transparent),
  berry(Color(0xff28182f), Color(0xffffb5d1), Color(0xff743a70)),
  mint(Color(0xff102b2a), Color(0xff9ee9c8), Color(0xff28756a)),
  sky(Color(0xff10233b), Color(0xffa8d8ff), Color(0xff356a9b));

  const KidsAtmosphere(this.background, this.accent, this.skyTint);
  final Color background;
  final Color accent;
  final Color skyTint;
  Color backgroundFor(String scene) => this != sunshine
      ? background
      : switch (scene) {
          'Moonrise' => const Color(0xff140f23),
          'Sunlit Coast' => const Color(0xff103f53),
          'Rooftops' => const Color(0xff0a0e19),
          _ => background,
        };

  Color accentFor(String scene) => this != sunshine
      ? accent
      : switch (scene) {
          'Rooftops' => const Color(0xffff897d),
          'Moonrise' => const Color(0xffffa4d5),
          'Sunlit Coast' => const Color(0xffffd66b),
          _ => const Color(0xff76ffe1),
        };

  static KidsAtmosphere fromId(String? id) => values.where((value) => value.name == id).firstOrNull ?? sunshine;
}
