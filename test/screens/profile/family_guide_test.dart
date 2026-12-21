import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/i18n/strings.g.dart';
import 'package:luroka/screens/profile/family_guide.dart';
import 'package:luroka/services/kids_profile_service.dart';
import '../../test_helpers/prefs.dart';

void main() {
  final kids = KidsProfileService.instance;
  setUp(() async {
    resetSharedPreferencesForTest();
    kids.resetForTesting();
    await kids.initialize();
    await kids.setParentPin('4321');
    await kids.setChild('kid', parentId: 'adult', maxAge: 7);
    kids.selectProfile('adult');
    await kids.updateGuide('kid', 'adult', key: 'library:m', report: {'title': 'Unidentified film'});
  });
  tearDown(kids.resetForTesting);
  testWidgets('a linked parent can review an unknown title and block it', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: FamilyGuide(child: 'kid', parent: 'adult'),
      ),
    );
    final title = find.text('Unidentified film');
    await tester.ensureVisible(title);
    await tester.tap(title);
    await tester.pumpAndSettle();
    final block = find.text('Block this title');
    await tester.ensureVisible(block);
    await tester.pumpAndSettle();
    await tester.tap(block);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.common.save));
    await tester.pumpAndSettle();
    expect(kids.reportsFor('kid')['library:m']['blocked'], isTrue);
    kids.selectProfile('kid');
    await tester.pumpAndSettle();
    expect(title, findsNothing);
  });
}
