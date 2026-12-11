import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

void main() {
  Widget buildDropdown({ImpaktfullUiDropdownController? controller}) =>
      ImpaktfullUiDropdown<int>.builder(
        buttonTitle: 'Open',
        controller: controller,
        alignment: ImpaktfullUiDropdownAlignment.bottomLeft,
        // Not const: the items of a running app.
        items: [
          ImpaktfullUiDropdownItem(title: 'One', value: 1),
          ImpaktfullUiDropdownItem(title: 'Two', value: 2),
        ],
        noDataLabel: 'No items',
        itemBuilder: (context, item, index, controller) =>
            ImpaktfullUiSimpleListItem(title: item.title, onTap: () {}),
      );

  test('an item keeps its title and value', () {
    final item = ImpaktfullUiDropdownItem(title: 'One', value: 1);
    expect(item.title, 'One');
    expect(item.value, 1);
  });

  testWidgets('a screen reader closes an open dropdown with its button',
      (tester) async {
    final handle = tester.ensureSemantics();
    final controller = ImpaktfullUiDropdownController();
    await pumpAndSettleComponent(
      tester,
      Align(
        alignment: Alignment.topLeft,
        child: buildDropdown(controller: controller),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(controller.isOpen, isTrue);

    // The overlay covers the button for a pointer, not for a screen reader.
    tester.semantics.performAction(
      find.semantics.byLabel('Open'),
      SemanticsAction.tap,
    );
    await tester.pumpAndSettle();
    expect(controller.isOpen, isFalse);
    expect(find.text('One'), findsNothing);
    handle.dispose();
  });

  testWidgets('leaving the page closes an open dropdown', (tester) async {
    final controller = ImpaktfullUiDropdownController();
    await pumpAndSettleComponent(
      tester,
      Builder(
        builder: (context) => ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.primary,
          title: 'Next page',
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (context) => Align(
                alignment: Alignment.topLeft,
                child: buildDropdown(controller: controller),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Next page'));
    await tester.pumpAndSettle();
    unawaited(controller.open());
    await tester.pumpAndSettle();
    expect(find.text('One'), findsOneWidget);

    // The back button of the system.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('One'), findsNothing);
    expect(find.text('Open'), findsNothing);
    expect(find.text('Next page'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'closing the dropdown after the focused element before it was removed '
      'leaves the focus in the page', (tester) async {
    final controller = ImpaktfullUiDropdownController();
    final focusNode = FocusNode(debugLabel: 'before');
    addTearDown(focusNode.dispose);
    final showFocusable = ValueNotifier(true);
    await pumpAndSettleComponent(
      tester,
      Align(
        alignment: Alignment.topLeft,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ValueListenableBuilder<bool>(
              valueListenable: showFocusable,
              builder: (context, show, child) => show
                  ? Focus(
                      focusNode: focusNode,
                      child: const SizedBox(width: 10, height: 10),
                    )
                  : const SizedBox(),
            ),
            buildDropdown(controller: controller),
          ],
        ),
      ),
    );
    focusNode.requestFocus();
    await tester.pump();
    unawaited(controller.open());
    await tester.pumpAndSettle();
    expect(focusNode.hasFocus, isFalse);

    showFocusable.value = false;
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(controller.isOpen, isFalse);
    expect(focusNode.hasFocus, isFalse);
    final primaryFocus = FocusManager.instance.primaryFocus;
    expect(primaryFocus, isNotNull);
    expect(primaryFocus!.context?.mounted, isTrue);
  });
}
