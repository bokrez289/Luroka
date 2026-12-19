import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/focus/focusable_slider.dart';

void main() {
  testWidgets('each D-pad arrow reports a complete persisted change', (tester) async {
    final focusNode = FocusNode(debugLabel: 'slider');
    addTearDown(focusNode.dispose);
    final starts = <double>[];
    final changes = <double>[];
    final ends = <double>[];
    var value = 0.0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => FocusableSlider(
              focusNode: focusNode,
              value: value,
              min: 0,
              max: 10,
              divisions: 10,
              onChangeStart: starts.add,
              onChanged: (next) {
                changes.add(next);
                setState(() => value = next);
              },
              onChangeEnd: ends.add,
            ),
          ),
        ),
      ),
    );

    focusNode.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();

    expect(starts, [0.0, 1.0]);
    expect(changes, [1.0, 0.0]);
    expect(ends, [1.0, 0.0]);
    expect(value, 0.0);
  });

  testWidgets('preserves an inherited 12px slider overlay', (tester) async {
    const inheritedOverlay = RoundSliderOverlayShape(overlayRadius: 12);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SliderTheme(
            data: const SliderThemeData(overlayShape: inheritedOverlay),
            child: FocusableSlider(value: 0, onChanged: (_) {}),
          ),
        ),
      ),
    );

    final sliderContext = tester.element(find.byType(Slider));
    final overlay = SliderTheme.of(sliderContext).overlayShape;

    expect(overlay, same(inheritedOverlay));
    expect(overlay!.getPreferredSize(false, false), const Size.square(24));
  });

  testWidgets('SELECT invokes the slider action once', (tester) async {
    final focusNode = FocusNode(debugLabel: 'slider');
    addTearDown(focusNode.dispose);
    var selected = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FocusableSlider(focusNode: focusNode, value: 0, onChanged: (_) {}, onSelect: () => selected++),
        ),
      ),
    );

    focusNode.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);

    expect(selected, 1);
  });

  testWidgets('mouse drag scrubs the slider to the drop position', (tester) async {
    var value = 0.0;
    final ends = <double>[];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => FocusableSlider(
              value: value,
              min: 0,
              max: 10,
              divisions: 10,
              onChanged: (next) => setState(() => value = next),
              onChangeEnd: ends.add,
            ),
          ),
        ),
      ),
    );

    final center = tester.getCenter(find.byType(Slider));
    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.down(Offset(center.dx - 200, center.dy));
    await tester.pump();
    await gesture.moveTo(Offset(center.dx + 200, center.dy));
    await tester.pump();
    await gesture.up();
    await tester.pump();

    expect(value, greaterThanOrEqualTo(7), reason: 'mouse drag reaches the right side of the track');
    expect(ends, isNotEmpty);
  });
}
