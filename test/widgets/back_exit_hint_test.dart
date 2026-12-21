import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/widgets/back_exit_hint.dart';

void main() {
  testWidgets('exit countdown expires without stealing focus and ignores duplicate Back events', (tester) async {
    final hint = BackExitHint();
    addTearDown(hint.clear);
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: Focus(autofocus: true, child: Text('Home')))));
    await tester.pump();
    final focus = FocusManager.instance.primaryFocus;
    bool back() => hint.confirm(tester.element(find.text('Home')), 'Press Back again to exit Luroka', countdown: true);
    expect(back(), isFalse);
    expect(back(), isFalse);
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(FocusManager.instance.primaryFocus, focus);
    await tester.pump(const Duration(seconds: 4));
    expect(find.text('Press Back again to exit Luroka'), findsNothing);
    expect(back(), isFalse);
    await tester.pump(const Duration(milliseconds: 300));
    expect(back(), isTrue);
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });
}
