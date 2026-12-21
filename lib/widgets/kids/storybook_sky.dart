import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../theme/kids_style.dart';

class StorybookSky extends StatefulWidget {
  const StorybookSky({super.key, required this.followSun, this.artKey});
  final bool followSun;
  final Key? artKey;
  @override
  State<StorybookSky> createState() => _StorybookSkyState();
}

class _StorybookSkyState extends State<StorybookSky> {
  Timer? _timer;
  final _phase = ValueNotifier<double>(0);
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _timer?.cancel();
    if (!KidsStyle.reduceMotion(context) && TickerMode.of(context)) {
      _timer = Timer.periodic(const Duration(milliseconds: 80), (_) => _phase.value += .04);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _phase.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hour = DateTime.now().hour;
    final day = widget.followSun && hour >= 6 && hour < 18;
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          'assets/branding/worlds/${day ? 'dayboat' : 'moonboat'}.webp',
          key: widget.artKey,
          fit: BoxFit.cover,
          alignment: const Alignment(.72, -.48),
          color: day && hour >= 12 ? const Color(0x66ff9847) : null,
          colorBlendMode: BlendMode.softLight,
        ),
        RepaintBoundary(child: CustomPaint(painter: _Glints(_phase, day))),
      ],
    );
  }
}

class _Glints extends CustomPainter {
  _Glints(this.phase, this.day) : super(repaint: phase);
  final ValueNotifier<double> phase;
  final bool day;
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    for (var i = 0; i < 38; i++) {
      final t = phase.value + i * 7.3;
      final x = size.width * ((i * 37 % 97) / 100);
      paint.color = const Color(0xffffe8b3).withValues(alpha: .28 + .24 * math.sin(t));
      if (i.isEven) {
        canvas.drawCircle(Offset(x, size.height * (i * 13 % 47) / 100 + math.sin(t) * 3), 1.4, paint);
      } else {
        canvas.drawRect(
          Rect.fromLTWH(x + math.cos(t) * 8, size.height * (.80 + (i % 7) * .022), 12 + 9 * math.sin(t), 1),
          paint,
        );
      }
    }
    if (day || phase.value > 0) {
      paint.color = day ? const Color(0x22fff1da) : const Color(0x104377d3);
      paint.maskFilter = const MaskFilter.blur(BlurStyle.normal, 14);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(size.width * .58 + 42 * math.sin(phase.value / 4), size.height * .18),
          width: size.width * .4,
          height: 36,
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_Glints old) => day != old.day;
}
