import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/wysiwyg/widget/actions/wysiwyg_action_item.dart';
import 'package:impaktfull_ui/src/components/wysiwyg/widget/wysiwyg_input.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';
import '../_overlays_test_helpers.dart';

void main() {
  Finder actionItem(ImpaktfullUiWysiwygAction action) => find.byWidgetPredicate(
        (widget) => widget is WysiwygActionItem && widget.action == action,
      );

  TextEditingController controllerOf(WidgetTester tester) =>
      tester.widget<TextField>(find.byType(TextField)).controller!;

  group('the actions', () {
    /// The action, the text after it formatted all of `hello`.
    const formats = <(ImpaktfullUiWysiwygAction, String)>[
      (ImpaktfullUiWysiwygAction.header, '#hello'),
      (ImpaktfullUiWysiwygAction.bold, '**hello**'),
      (ImpaktfullUiWysiwygAction.unorderedList, '- hello'),
      (ImpaktfullUiWysiwygAction.code, '`hello`'),
      (ImpaktfullUiWysiwygAction.codeBlock, '```hello```'),
      (ImpaktfullUiWysiwygAction.link, '[hello](url)'),
      (ImpaktfullUiWysiwygAction.photo, '![hello](url)'),
    ];

    for (final (action, expected) in formats) {
      testWidgets('${action.name} formats the selected text', (tester) async {
        final changes = <String>[];
        await pumpAndSettleComponent(
          tester,
          ImpaktfullUiWysiwyg(
            value: 'hello',
            showPreview: false,
            actions: ImpaktfullUiWysiwygAction.values,
            onChanged: changes.add,
          ),
        );
        controllerOf(tester).selection =
            const TextSelection(baseOffset: 0, extentOffset: 5);
        await tester.pump();
        await tester.ensureVisible(actionItem(action));
        await tester.pumpAndSettle();
        await tester.tap(actionItem(action));
        await tester.pump();
        expect(changes.last, expected);
        expect(controllerOf(tester).text, expected);
      });
    }

    testWidgets('ordered list shows that it is not supported yet',
        (tester) async {
      final changes = <String>[];
      await pumpOverlayApp(
        tester,
        home: ImpaktfullUiWysiwyg(
          value: 'hello',
          showPreview: false,
          actions: const [ImpaktfullUiWysiwygAction.orderedList],
          onChanged: changes.add,
        ),
      );
      await tester.tap(actionItem(ImpaktfullUiWysiwygAction.orderedList));
      await tester.pumpAndSettle();
      const localizations = ImpaktfullUiWysiwygLocalizations();
      expect(find.text(localizations.notYetSupportedTitle), findsOneWidget);
      expect(
        find.text(localizations.orderedListNotYetSupported),
        findsOneWidget,
      );
      expect(changes, isEmpty);
      expect(controllerOf(tester).text, 'hello');

      SnackyController.instance.cancelAll();
      await tester.pumpAndSettle();
      await tester.pump(const Duration(seconds: 10));
      await tester.pumpAndSettle();
    });
  });

  group('ImpaktfullUiWysiwygInputField', () {
    Widget buildInput({
      TextEditingController? controller,
      FocusNode? focusNode,
      bool autofocus = false,
      ValueChanged<String>? onChanged,
    }) =>
        Center(
          child: SizedBox(
            width: 300,
            child: ImpaktfullUiWysiwygInputField(
              value: controller == null ? 'hello' : null,
              controller: controller,
              focusNode: focusNode,
              autofocus: autofocus,
              onChanged: onChanged ?? (_) {},
              type: ImpaktfullUiWysiwygType.markdown,
              actions: const [ImpaktfullUiWysiwygAction.bold],
            ),
          ),
        );

    testWidgets('uses the controller it is given', (tester) async {
      final controller = TextEditingController(text: 'given');
      addTearDown(controller.dispose);
      await pumpAndSettleComponent(tester, buildInput(controller: controller));
      expect(controllerOf(tester), controller);
      expect(find.text('given'), findsOneWidget);

      controller.selection =
          const TextSelection(baseOffset: 0, extentOffset: 5);
      await tester.pump();
      await tester.tap(actionItem(ImpaktfullUiWysiwygAction.bold));
      await tester.pump();
      expect(controller.text, '**given**');
    });

    testWidgets('an action on a text without a selection formats at the end',
        (tester) async {
      // A text set without a selection has an invalid selection (-1).
      final controller = TextEditingController(text: 'given');
      addTearDown(controller.dispose);
      await pumpAndSettleComponent(tester, buildInput(controller: controller));
      expect(controller.selection.isValid, isFalse);
      await tester.tap(actionItem(ImpaktfullUiWysiwygAction.bold));
      await tester.pump();
      expect(controller.text, 'given****');
    });

    testWidgets('autofocus focuses the field after the first frame',
        (tester) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);
      await pumpAndSettleComponent(
        tester,
        buildInput(focusNode: focusNode, autofocus: true),
      );
      expect(focusNode.hasFocus, isTrue);
    });

    testWidgets('a tap on the padding focuses the field at the end',
        (tester) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);
      await pumpAndSettleComponent(tester, buildInput(focusNode: focusNode));
      controllerOf(tester).selection = const TextSelection.collapsed(offset: 0);
      // The padding of the touch feedback, above the text field.
      final field = tester.getRect(find.byType(TextField));
      await tester.tapAt(field.topCenter - const Offset(0, 4));
      await tester.pumpAndSettle();
      expect(focusNode.hasFocus, isTrue);
      expect(
        controllerOf(tester).selection,
        const TextSelection.collapsed(offset: 5),
      );
    });

    testWidgets('tab focuses the text field', (tester) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);
      await pumpAndSettleComponent(tester, buildInput(focusNode: focusNode));
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      expect(focusNode.hasFocus, isTrue);
    });
  });
}
