import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

/// A tag input field that keeps its own tags, like an app does.
class _Harness extends StatefulWidget {
  final List<String> initialValue;
  final List<String> suggestions;
  final bool enabled;
  final List<List<String>> changes;

  const _Harness({
    required this.changes,
    this.initialValue = const [],
    this.suggestions = const [],
    this.enabled = true,
  });

  @override
  State<_Harness> createState() => _HarnessState();
}

class _HarnessState extends State<_Harness> {
  late var _value = widget.initialValue;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(16),
        child: ImpaktfullUiTagInputField(
          label: 'Topics',
          placeholder: 'Add a topic',
          value: _value,
          suggestions: widget.suggestions,
          onChanged: widget.enabled
              ? (value) {
                  widget.changes.add(value);
                  setState(() => _value = value);
                }
              : null,
        ),
      );
}

void main() {
  final changes = <List<String>>[];

  setUp(changes.clear);

  Finder textField() => find.byType(TextField);

  String text(WidgetTester tester) =>
      tester.widget<TextField>(textField()).controller!.text;

  testWidgets('enter turns the text into a tag and keeps the focus',
      (tester) async {
    await pumpAccessibilityApp(tester, _Harness(changes: changes));
    await tester.enterText(textField(), 'flutter');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(changes, [
      ['flutter'],
    ]);
    expect(text(tester), isEmpty);
    expect(find.text('flutter'), findsOneWidget);
    expect(
      tester.widget<TextField>(textField()).focusNode!.hasFocus,
      isTrue,
    );
  });

  testWidgets('a comma ends a tag, the text after it stays', (tester) async {
    await pumpAccessibilityApp(tester, _Harness(changes: changes));
    await tester.enterText(textField(), 'dart, flutter,fire');
    await tester.pumpAndSettle();
    expect(changes, [
      ['dart', 'flutter'],
    ]);
    expect(text(tester), 'fire');
  });

  testWidgets('an empty text and a tag that exists are ignored',
      (tester) async {
    await pumpAccessibilityApp(
      tester,
      _Harness(changes: changes, initialValue: const ['dart']),
    );
    await tester.enterText(textField(), '  ');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.enterText(textField(), 'dart');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(changes, isEmpty);
  });

  testWidgets('backspace in an empty field removes the last tag',
      (tester) async {
    await pumpAccessibilityApp(
      tester,
      _Harness(changes: changes, initialValue: const ['dart', 'flutter']),
    );
    await tester.tap(textField());
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
    await tester.pumpAndSettle();
    expect(changes, [
      ['dart'],
    ]);
  });

  testWidgets('backspace with text in the field does not remove a tag',
      (tester) async {
    await pumpAccessibilityApp(
      tester,
      _Harness(changes: changes, initialValue: const ['dart']),
    );
    await tester.enterText(textField(), 'fl');
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
    await tester.pumpAndSettle();
    expect(changes, isEmpty);
  });

  testWidgets('the remove button of a tag removes it', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpAccessibilityApp(
      tester,
      _Harness(changes: changes, initialValue: const ['dart', 'flutter']),
    );
    final remove = find.semantics.byLabel('Remove dart').evaluate().single;
    expect(remove.flagsCollection.isButton, isTrue);
    await tester.tap(find.byType(ImpaktfullUiAssetWidget).first);
    await tester.pumpAndSettle();
    expect(changes, [
      ['flutter'],
    ]);
    handle.dispose();
  });

  testWidgets('the remove button is focusable and activated with enter',
      (tester) async {
    await pumpAccessibilityApp(
      tester,
      _Harness(changes: changes, initialValue: const ['dart', 'flutter']),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(changes, [
      ['flutter'],
    ]);
  });

  testWidgets('the suggestions that match the text show, a tap adds one',
      (tester) async {
    await pumpAccessibilityApp(
      tester,
      _Harness(
        changes: changes,
        initialValue: const ['firebase'],
        suggestions: const ['flutter', 'Flame', 'firebase', 'dart'],
      ),
    );
    expect(find.text('flutter'), findsNothing);
    await tester.enterText(textField(), 'f');
    await tester.pumpAndSettle();
    expect(find.text('flutter'), findsOneWidget);
    expect(find.text('Flame'), findsOneWidget);
    expect(find.text('dart'), findsNothing);
    // `firebase` is a tag, not a suggestion.
    expect(find.text('firebase'), findsOneWidget);

    await tester.tap(find.text('Flame'));
    await tester.pumpAndSettle();
    expect(changes, [
      ['firebase', 'Flame'],
    ]);
    expect(text(tester), isEmpty);
    expect(find.text('flutter'), findsNothing);
  });

  testWidgets('a disabled field shows its tags without remove buttons',
      (tester) async {
    final handle = tester.ensureSemantics();
    await pumpAccessibilityApp(
      tester,
      _Harness(
        changes: changes,
        initialValue: const ['dart'],
        enabled: false,
      ),
    );
    expect(find.text('dart'), findsOneWidget);
    expect(find.semantics.byLabel('Remove dart'), findsNothing);
    handle.dispose();
  });

  testWidgets('right-to-left: the remove button is after the tag',
      (tester) async {
    await pumpAccessibilityApp(
      tester,
      _Harness(changes: changes, initialValue: const ['dart']),
      textDirection: TextDirection.rtl,
    );
    expect(
      tester.getCenter(find.byType(ImpaktfullUiAssetWidget).first).dx,
      lessThan(tester.getCenter(find.text('dart')).dx),
    );
  });
}
