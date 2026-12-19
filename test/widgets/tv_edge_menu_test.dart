import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:luroka/widgets/tv_edge_menu.dart';
import 'package:luroka/i18n/strings.g.dart';

void main() {
  testWidgets('a held Left works inside a row, not on short taps or while editing', (tester) async {
    final editor = FocusNode();
    addTearDown(editor.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: TvEdgeMenuRegion(
          current: 'studios',
          child: Scaffold(
            body: Column(
              children: [
                Focus(autofocus: true, onKeyEvent: (_, _) => KeyEventResult.handled, child: const SizedBox()),
                TextField(focusNode: editor),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    final opened = <String?>[];
    bool open(BuildContext _, String? current) {
      opened.add(current);
      return true;
    }

    TvEdgeMenuHost.attach(navigator, open);
    addTearDown(() => TvEdgeMenuHost.detach(navigator, open));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 600));
    expect(opened, isEmpty);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowLeft);
    expect(opened, ['studios']);
    editor.requestFocus();
    await tester.pump();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowLeft);
    expect(opened, ['studios']);
  });

  testWidgets('library entry opens focused; Right dismisses without choosing another library', (tester) async {
    final origin = FocusNode(debugLabel: 'poster');
    addTearDown(origin.dispose);
    String? destination;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              focusNode: origin,
              autofocus: true,
              onPressed: () async {
                destination = await showDialog<String>(
                  context: context,
                  builder: (dialog) => TvEdgeMenu(
                    current: 'library:two',
                    libraryLabel: 'Libraries',
                    entries: const [(id: 'libraries', label: 'All libraries', icon: Icons.folder)],
                    libraryEntries: const [
                      (id: 'library:one', label: 'Movies', icon: Icons.movie),
                      (id: 'library:two', label: 'Anime', icon: Icons.tv),
                    ],
                    onChoose: (id) => Navigator.pop(dialog, id),
                    onClose: () => Navigator.pop(dialog),
                  ),
                );
                origin.requestFocus();
              },
              child: const Text('Poster'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Poster'));
    await tester.pumpAndSettle();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'tv_edge_library:two');
    // A delayed focus request from the underlying page must not let its top
    // navigation receive keys while the drawer is visible.
    origin.requestFocus();
    await tester.pump();
    await tester.pump();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'tv_edge_library:two');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'tv_edge_library:two');
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(find.byType(TvEdgeMenu), findsNothing);
    expect(destination, isNull);
    expect(origin.hasFocus, isTrue);
  });

  testWidgets('Studio exposes global Search through More when the top dock is absent', (tester) async {
    String? choice;
    await tester.pumpWidget(
      MaterialApp(
        home: TvEdgeMenu(
          current: 'studios',
          libraryLabel: 'Libraries',
          entries: const [
            (id: 'studios', label: 'Studios', icon: Icons.movie),
            (id: 'search', label: 'Search', icon: Icons.search),
          ],
          libraryEntries: const [],
          onChoose: (id) => choice = id,
          onClose: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    expect(choice, 'search');
  });

  testWidgets('Libraries is one expandable heading and Settings remains fixed', (tester) async {
    String? choice;
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: TvEdgeMenu(
              current: 'discover',
              libraryLabel: 'Libraries',
              entries: const [
                (id: 'profile', label: 'Alex', icon: Icons.account_circle),
                (id: 'discover', label: 'Home', icon: Icons.home),
                (id: 'libraries', label: 'All libraries', icon: Icons.folder),
                (id: 'settings', label: 'Settings', icon: Icons.settings),
              ],
              libraryEntries: const [
                (id: 'library:a', label: 'Movies', icon: Icons.movie),
                (id: 'library:b', label: 'Anime', icon: Icons.tv),
              ],
              onChoose: (id) => choice = id,
              onClose: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('All libraries'), findsNothing);
    expect(find.text('Home'), findsNothing);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'tv_edge_library:a');
    expect(find.text('Libraries'), findsOneWidget);
    expect(find.text('Movies'), findsOneWidget);
    expect(find.text('Anime'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    await tester.tap(find.text('Libraries'));
    await tester.pumpAndSettle();
    expect(find.text('Movies'), findsNothing);
    expect(find.text('Settings'), findsOneWidget);
    expect(choice, isNull);
    await tester.tap(find.text('Libraries'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Anime'));
    expect(choice, 'library:b');
  });
}
