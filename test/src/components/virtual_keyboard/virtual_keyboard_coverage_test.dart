import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/virtual_keyboard/widget/virtual_keyboard_button.dart';

import '../../../util/test_util.dart';

void main() {
  ImpaktfullUiVirtualKeyboardTextEditController buildController(
          [String text = '']) =>
      ImpaktfullUiVirtualKeyboardTextEditController(
        text: text,
        config: ImpaktfullUiVirtualQwertyKeyboardConfig(),
      );

  Finder keyButton(LogicalKeyboardKey key) => find.byWidgetPredicate(
        (widget) =>
            widget is ImpaktfullUiVirtualKeyboardButton &&
            widget.virtualKeyboardKey.defaultKey.key == key,
      );

  Future<void> tapKey(WidgetTester tester, LogicalKeyboardKey key) async {
    await tester.tap(keyButton(key));
    await tester.pump();
  }

  testWidgets('the right shift key types the next letter in uppercase',
      (tester) async {
    final controller = buildController();
    await pumpComponent(
      tester,
      ImpaktfullUiVirtualKeyboard(controller: controller),
    );
    await tapKey(tester, LogicalKeyboardKey.shiftRight);
    await tapKey(tester, LogicalKeyboardKey.keyA);
    await tapKey(tester, LogicalKeyboardKey.keyA);
    expect(controller.text, 'Aa');
  });

  testWidgets('the control key types nothing', (tester) async {
    final controller = buildController('a');
    final changes = <String>[];
    await pumpComponent(
      tester,
      ImpaktfullUiVirtualKeyboard(
        controller: controller,
        onChanged: changes.add,
      ),
    );
    await tapKey(tester, LogicalKeyboardKey.controlLeft);
    expect(controller.text, 'a');
    expect(changes, isEmpty);

    // The next key types as usual.
    await tapKey(tester, LogicalKeyboardKey.keyB);
    expect(controller.text, 'ab');
  });

  testWidgets('the other control keys of a custom keyboard type nothing',
      (tester) async {
    final controller = ImpaktfullUiVirtualKeyboardTextEditController(
      config: const _ControlKeysConfig(),
    );
    final changes = <String>[];
    await pumpComponent(
      tester,
      ImpaktfullUiVirtualKeyboard(
        controller: controller,
        onChanged: changes.add,
      ),
    );
    await tapKey(tester, LogicalKeyboardKey.controlRight);
    await tapKey(tester, LogicalKeyboardKey.control);
    expect(controller.text, isEmpty);
    expect(changes, isEmpty);
    await tapKey(tester, LogicalKeyboardKey.keyA);
    expect(controller.text, 'a');
  });

  testWidgets('a keyboard with one row fits the input and its keys',
      (tester) async {
    final controller = ImpaktfullUiVirtualKeyboardTextEditController(
      config: const _OneRowConfig(),
    );
    await pumpComponent(
      tester,
      ImpaktfullUiVirtualKeyboard(controller: controller),
    );
    expect(tester.takeException(), isNull);
    final keyHeight = ImpaktfullUiTheme.getDefault()
        .components
        .virtualKeyboard
        .dimens
        .keyHeight;
    expect(
      tester.getSize(keyButton(LogicalKeyboardKey.keyA)).height,
      greaterThanOrEqualTo(keyHeight),
    );
    await tapKey(tester, LogicalKeyboardKey.keyA);
    expect(controller.text, 'a');
  });

  testWidgets('a tap on the input moves the cursor to the end', (tester) async {
    final controller = buildController('ac');
    await pumpComponent(
      tester,
      ImpaktfullUiVirtualKeyboard(controller: controller),
    );
    // A tap with the cursor already at the end changes nothing.
    await tester.tap(find.byType(ImpaktfullUiCard));
    await tester.pump();
    await tapKey(tester, LogicalKeyboardKey.arrowLeft);
    await tapKey(tester, LogicalKeyboardKey.arrowLeft);

    await tester.tap(find.byType(ImpaktfullUiCard));
    await tester.pump();
    await tapKey(tester, LogicalKeyboardKey.keyB);
    expect(controller.text, 'acb');
  });

  testWidgets('a press that turns into a swipe stops repeating the key',
      (tester) async {
    final controller = buildController();
    const theme = ImpaktfullUiVirtualKeyboardDurationsTheme();
    await pumpComponent(
      tester,
      ImpaktfullUiVirtualKeyboard(controller: controller),
    );
    final gesture = await tester
        .startGesture(tester.getCenter(keyButton(LogicalKeyboardKey.keyQ)));
    // The key goes down once the tap wins over the swipe of the key.
    await tester.pump(const Duration(milliseconds: 150));
    expect(controller.text, 'q');
    // Moving the pointer cancels the tap.
    await gesture.moveBy(const Offset(40, 0));
    await tester.pump();
    await tester.pump(theme.repeatDelay * 2);
    await gesture.up();
    await tester.pump();
    expect(controller.text, 'q');
  });

  group('ImpaktfullUiVirtualKeyboardKeyItem', () {
    const withShift = ImpaktfullUiVirtualKeyboardKeyItem(
      defaultKey: ImpaktfullUiVirtualKeyboardKey(
        key: LogicalKeyboardKey.digit1,
        label: '1',
      ),
      shiftKey: ImpaktfullUiVirtualKeyboardKey(
        key: LogicalKeyboardKey.exclamation,
        label: '!',
        value: 'bang',
      ),
    );
    const withoutShift = ImpaktfullUiVirtualKeyboardKeyItem(
      defaultKey: ImpaktfullUiVirtualKeyboardKey(key: LogicalKeyboardKey.keyA),
    );
    const unlabeledShift = ImpaktfullUiVirtualKeyboardKeyItem(
      defaultKey: ImpaktfullUiVirtualKeyboardKey(key: LogicalKeyboardKey.keyA),
      shiftKey: ImpaktfullUiVirtualKeyboardKey(key: LogicalKeyboardKey.keyB),
    );

    test('keyLabel is the label of the shift key while shift is down', () {
      expect(withShift.keyLabel(false), '1');
      expect(withShift.keyLabel(true), '!');
      expect(unlabeledShift.keyLabel(true), LogicalKeyboardKey.keyB.keyLabel);
      expect(withoutShift.keyLabel(true), LogicalKeyboardKey.keyA.keyLabel);
    });

    test('valueForTextInput is the value of the shift key while shift is down',
        () {
      expect(withShift.valueForTextInput(false), '1');
      expect(withShift.valueForTextInput(true), 'bang');
      expect(
        withoutShift.valueForTextInput(true),
        LogicalKeyboardKey.keyA.keyLabel,
      );
    });

    test('logicalKey is the key of the shift key while shift is down', () {
      expect(withShift.logicalKey(false), LogicalKeyboardKey.digit1);
      expect(withShift.logicalKey(true), LogicalKeyboardKey.exclamation);
      expect(withoutShift.logicalKey(true), LogicalKeyboardKey.keyA);
    });
  });
}

class _ControlKeysConfig extends ImpaktfullUiVirtualKeyboardConfig {
  const _ControlKeysConfig();

  // One key per row: the keyboard is as tall as its rows, a few rows leave
  // room for the input above them.
  @override
  List<List<ImpaktfullUiVirtualKeyboardKeyItem>> get keys => const [
        [
          ImpaktfullUiVirtualKeyboardKeyItem(
            defaultKey: ImpaktfullUiVirtualKeyboardKey(
              key: LogicalKeyboardKey.controlRight,
              label: 'ctrl',
            ),
          ),
        ],
        [
          ImpaktfullUiVirtualKeyboardKeyItem(
            defaultKey: ImpaktfullUiVirtualKeyboardKey(
              key: LogicalKeyboardKey.control,
              label: 'control',
            ),
          ),
        ],
        [
          ImpaktfullUiVirtualKeyboardKeyItem(
            defaultKey: ImpaktfullUiVirtualKeyboardKey(
              key: LogicalKeyboardKey.keyA,
            ),
          ),
        ],
        [
          ImpaktfullUiVirtualKeyboardKeyItem(
            defaultKey: ImpaktfullUiVirtualKeyboardKey(
              key: LogicalKeyboardKey.keyB,
            ),
          ),
        ],
      ];
}

class _OneRowConfig extends ImpaktfullUiVirtualKeyboardConfig {
  const _OneRowConfig();

  @override
  List<List<ImpaktfullUiVirtualKeyboardKeyItem>> get keys => const [
        [
          ImpaktfullUiVirtualKeyboardKeyItem(
            defaultKey: ImpaktfullUiVirtualKeyboardKey(
              key: LogicalKeyboardKey.keyA,
            ),
          ),
          ImpaktfullUiVirtualKeyboardKeyItem(
            defaultKey: ImpaktfullUiVirtualKeyboardKey(
              key: LogicalKeyboardKey.keyB,
            ),
          ),
        ],
      ];
}
