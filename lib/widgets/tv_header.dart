import 'package:flutter/material.dart';

import '../theme/luroka_motion.dart';
import 'luroka_mark.dart';

/// Keep the same baseline and leading slot as the Home dock.
class TvHeader extends StatefulWidget {
  const TvHeader({super.key, required this.child});
  final Widget child;

  static const height = 64.0;
  static const inset = 28.0;
  static const leadingWidth = 40.0;

  @override
  State<TvHeader> createState() => _TvHeaderState();
}

class _TvHeaderState extends State<TvHeader> with SingleTickerProviderStateMixin {
  late final _fade = AnimationController(vsync: this, duration: LurokaMotion.fast, value: 1);
  bool _visible = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final visible = TickerMode.valuesOf(context).enabled;
    final duration = LurokaMotion.of(context, LurokaMotion.fast);
    if (duration == Duration.zero) {
      _fade.value = 1;
    } else if (visible && !_visible) {
      _fade.forward(from: .45);
    }
    _visible = visible;
  }

  @override
  void dispose() {
    _fade.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: TvHeader.height),
    child: FadeTransition(opacity: _fade, child: widget.child),
  );
}

class TvHeaderBrand extends StatelessWidget {
  const TvHeaderBrand({super.key});

  @override
  Widget build(BuildContext context) => const SizedBox(
    width: TvHeader.leadingWidth,
    child: Align(alignment: AlignmentDirectional.centerStart, child: LurokaMark(size: 24)),
  );
}
