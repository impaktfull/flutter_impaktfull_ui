import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/virtual_keyboard/widget/virtual_keyboard_button.dart';
import 'package:impaktfull_ui/src/widget/input/base_input_field.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

/// Lets the bottom sheet animate, without waiting for the blinking cursor of
/// the virtual keyboard.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

TextEditingController _controllerOf(WidgetTester tester) =>
    tester.widget<TextField>(find.byType(TextField)).controller!;

void main() {
  group('controller and focus node', () {
    testWidgets('a controller that is added and removed again keeps the text',
        (tester) async {
      final controller = TextEditingController(text: 'external');
      addTearDown(controller.dispose);
      final current = ValueNotifier<TextEditingController?>(null);
      await pumpAndSettleComponent(
        tester,
        ValueListenableBuilder<TextEditingController?>(
          valueListenable: current,
          builder: (context, value, child) => ImpaktfullUiInputField(
            value: null,
            controller: value,
            onChanged: (_) {},
          ),
        ),
      );
      final ownController = _controllerOf(tester);

      current.value = controller;
      await tester.pumpAndSettle();
      expect(_controllerOf(tester), controller);
      // The controller of the field is disposed after the frame.
      expect(() => ownController.addListener(() {}), throwsFlutterError);

      // Without a controller the field takes over the text it showed.
      current.value = null;
      await tester.pumpAndSettle();
      expect(_controllerOf(tester), isNot(controller));
      expect(_controllerOf(tester).text, 'external');
      expect(find.text('external'), findsOneWidget);
    });

    testWidgets('a focus node that replaces its own one is used',
        (tester) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);
      final current = ValueNotifier<FocusNode?>(null);
      final focusChanges = <bool>[];
      await pumpAndSettleComponent(
        tester,
        ValueListenableBuilder<FocusNode?>(
          valueListenable: current,
          builder: (context, value, child) => ImpaktfullUiInputField(
            value: '',
            focusNode: value,
            onChanged: (_) {},
            onFocusChange: focusChanges.add,
          ),
        ),
      );
      final ownFocusNode =
          tester.widget<TextField>(find.byType(TextField)).focusNode!;

      current.value = focusNode;
      await tester.pumpAndSettle();
      expect(
        tester.widget<TextField>(find.byType(TextField)).focusNode,
        focusNode,
      );
      // The focus node of the field is disposed after the frame.
      expect(() => ownFocusNode.addListener(() {}), throwsFlutterError);

      focusNode.requestFocus();
      await tester.pumpAndSettle();
      expect(focusChanges, [true]);
    });
  });

  testWidgets('a disabled multiline field shows its value on maxLines',
      (tester) async {
    await pumpAndSettleComponent(
      tester,
      const ImpaktfullUiInputField(
        value: 'one\ntwo\nthree',
        onChanged: null,
        multiline: true,
        maxLines: 2,
      ),
    );
    final text = tester.widget<Text>(find.text('one\ntwo\nthree'));
    expect(text.maxLines, 2);
    final theme = ImpaktfullUiTheme.getDefault().components.inputField;
    expect(
      tester.getSize(find.byType(ImpaktfullUiCard)).height,
      greaterThanOrEqualTo(theme.dimens.multilineMinHeight),
    );
  });

  testWidgets('a tap next to the text focuses it with the cursor at the end',
      (tester) async {
    await pumpAndSettleComponent(
      tester,
      Center(
        child: SizedBox(
          width: 300,
          child: ImpaktfullUiInputField(
            value: 'hello',
            onChanged: (_) {},
          ),
        ),
      ),
    );
    final controller = _controllerOf(tester);
    controller.selection = const TextSelection.collapsed(offset: 0);
    // The start of the card is padding, outside the text field.
    await tester.tapAt(
      tester.getRect(find.byType(ImpaktfullUiCard)).centerLeft +
          const Offset(4, 0),
    );
    await tester.pumpAndSettle();
    final focusNode =
        tester.widget<TextField>(find.byType(TextField)).focusNode!;
    expect(focusNode.hasFocus, isTrue);
    expect(controller.selection, const TextSelection.collapsed(offset: 5));
  });

  testWidgets(
      'a picker field takes the text style of a Material 2 text field when '
      'the app does not use Material 3', (tester) async {
    late TextStyle expectedStyle;
    await pumpAndSettleComponent(
      tester,
      Theme(
        data: ThemeData(useMaterial3: false),
        child: Builder(
          builder: (context) {
            final textTheme = Theme.of(context).textTheme;
            expectedStyle = textTheme.titleMedium!.merge(
              ImpaktfullUiInputFieldTheme.of(context).textStyles.text,
            );
            return ImpaktfullUiInputField(
              value: 'Belgium',
              onChanged: null,
              onTap: () {},
            );
          },
        ),
      ),
    );
    final text = tester.widget<Text>(find.text('Belgium'));
    expect(text.style, expectedStyle);
  });

  group('with a virtual keyboard controller', () {
    Finder keyButton(LogicalKeyboardKey key) => find.byWidgetPredicate(
          (widget) =>
              widget is ImpaktfullUiVirtualKeyboardButton &&
              widget.virtualKeyboardKey.defaultKey.key == key,
        );

    Future<ImpaktfullUiVirtualKeyboardTextEditController> pumpField(
      WidgetTester tester, {
      ValueChanged<String>? onSubmitted,
      List<String>? changes,
    }) async {
      final controller = ImpaktfullUiVirtualKeyboardTextEditController(
        config: ImpaktfullUiVirtualQwertyKeyboardConfig(),
      );
      addTearDown(controller.dispose);
      await pumpAndSettleComponent(
        tester,
        Center(
          child: SizedBox(
            width: 300,
            child: ImpaktfullUiInputField(
              value: null,
              controller: controller,
              onChanged: (value) => changes?.add(value),
              onSubmitted: onSubmitted,
            ),
          ),
        ),
      );
      return controller;
    }

    testWidgets('focusing the field opens the virtual keyboard',
        (tester) async {
      final changes = <String>[];
      final controller = await pumpField(tester, changes: changes);
      expect(find.byType(ImpaktfullUiVirtualKeyboard), findsNothing);

      await tester.tap(find.byType(TextField));
      await settle(tester);
      expect(find.byType(ImpaktfullUiVirtualKeyboard), findsOneWidget);
      // The system keyboard is not used.
      expect(
        tester.widget<TextField>(find.byType(TextField)).focusNode!.hasFocus,
        isFalse,
      );

      await tester.tap(keyButton(LogicalKeyboardKey.keyA));
      await tester.pump();
      expect(controller.text, 'a');
      expect(changes, ['a']);
    });

    testWidgets('enter closes the keyboard and calls onSubmitted',
        (tester) async {
      final submitted = <String>[];
      final controller = await pumpField(tester, onSubmitted: submitted.add);
      await tester.tap(find.byType(TextField));
      await settle(tester);
      await tester.tap(keyButton(LogicalKeyboardKey.keyB));
      await tester.pump();
      await tester.tap(keyButton(LogicalKeyboardKey.enter));
      await settle(tester);
      expect(find.byType(ImpaktfullUiVirtualKeyboard), findsNothing);
      expect(submitted, ['b']);
      expect(controller.text, 'b');
    });

    testWidgets('enter without onSubmitted closes the keyboard',
        (tester) async {
      await pumpField(tester);
      await tester.tap(find.byType(TextField));
      await settle(tester);
      await tester.tap(keyButton(LogicalKeyboardKey.enter));
      await settle(tester);
      expect(find.byType(ImpaktfullUiVirtualKeyboard), findsNothing);
    });
  });

  group('ImpaktfullUiInputFieldValidatorResult', () {
    test('valid has no error', () {
      // ignore: prefer_const_constructors
      final result = ImpaktfullUiInputFieldValidatorResult.valid();
      expect(result.isValid, isTrue);
      expect(result.isPendingFinalValidation, isFalse);
      expect(result.errorMessage, '');
    });

    test('invalid has the error', () {
      // ignore: prefer_const_constructors
      final result = ImpaktfullUiInputFieldValidatorResult.invalid(
        errorMessage: 'Too short',
      );
      expect(result.isValid, isFalse);
      expect(result.isPendingFinalValidation, isFalse);
      expect(result.errorMessage, 'Too short');
    });

    test('pendingFinalValidation is valid until the final validation', () {
      // ignore: prefer_const_constructors
      final result =
          ImpaktfullUiInputFieldValidatorResult.pendingFinalValidation();
      expect(result.isValid, isTrue);
      expect(result.isPendingFinalValidation, isTrue);
    });
  });

  group('BaseInputField', () {
    Widget buildField({
      required String? value,
      required ValueChanged<String> onChanged,
      required TextEditingController controller,
      required FocusNode focusNode,
      Duration debounceDuration = Duration.zero,
    }) =>
        BaseInputField(
          value: value,
          onChanged: onChanged,
          onSubmit: null,
          focusNode: focusNode,
          controller: controller,
          placeholder: null,
          onFocusChanged: null,
          autofocus: false,
          obscureText: false,
          textInputType: TextInputType.text,
          textInputAction: TextInputAction.done,
          multiline: false,
          maxLines: null,
          textAlign: TextAlign.start,
          autofill: const [],
          autocorrect: false,
          readOnly: false,
          textCapitalization: TextCapitalization.none,
          inputFormatters: const [],
          theme: null,
          debounceDuration: debounceDuration,
        );

    testWidgets('a debounce reports the last value after the duration',
        (tester) async {
      final controller = TextEditingController();
      final focusNode = FocusNode();
      addTearDown(controller.dispose);
      addTearDown(focusNode.dispose);
      final changes = <String>[];
      await pumpAndSettleComponent(
        tester,
        buildField(
          value: '',
          onChanged: changes.add,
          controller: controller,
          focusNode: focusNode,
          debounceDuration: const Duration(milliseconds: 300),
        ),
      );
      await tester.enterText(find.byType(TextField), 'a');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.enterText(find.byType(TextField), 'ab');
      await tester.pump(const Duration(milliseconds: 100));
      expect(changes, isEmpty);
      await tester.pump(const Duration(milliseconds: 300));
      expect(changes, ['ab']);
    });

    testWidgets(
        'a parent that never sends the value back does not grow the '
        'reported values forever', (tester) async {
      final controller = TextEditingController();
      final focusNode = FocusNode();
      addTearDown(controller.dispose);
      addTearDown(focusNode.dispose);
      final value = ValueNotifier<String?>('');
      final changes = <String>[];
      await pumpAndSettleComponent(
        tester,
        ValueListenableBuilder<String?>(
          valueListenable: value,
          builder: (context, current, child) => buildField(
            value: current,
            onChanged: changes.add,
            controller: controller,
            focusNode: focusNode,
          ),
        ),
      );
      // 65 reports: the first one is dropped from the reported values.
      for (var i = 1; i <= 65; i++) {
        await tester.enterText(find.byType(TextField), 'x' * i);
      }
      await tester.pump();
      expect(changes, hasLength(65));
      expect(controller.text, 'x' * 65);

      // The first report is no longer known as an echo: it is a change of
      // the app and replaces the text.
      value.value = 'x';
      await tester.pump();
      expect(controller.text, 'x');
    });

    testWidgets('an echo of a reported value keeps what was typed after it',
        (tester) async {
      final controller = TextEditingController();
      final focusNode = FocusNode();
      addTearDown(controller.dispose);
      addTearDown(focusNode.dispose);
      final value = ValueNotifier<String?>('');
      await pumpAndSettleComponent(
        tester,
        ValueListenableBuilder<String?>(
          valueListenable: value,
          builder: (context, current, child) => buildField(
            value: current,
            onChanged: (_) {},
            controller: controller,
            focusNode: focusNode,
          ),
        ),
      );
      for (var i = 1; i <= 65; i++) {
        await tester.enterText(find.byType(TextField), 'x' * i);
      }
      value.value = 'xx';
      await tester.pump();
      expect(controller.text, 'x' * 65);
    });
  });
}
