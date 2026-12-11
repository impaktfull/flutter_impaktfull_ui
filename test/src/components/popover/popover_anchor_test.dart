import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

Widget _popover({
  ImpaktfullUiPopoverController? controller,
  ImpaktfullUiPopoverTheme? theme,
  double top = 0,
}) =>
    Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: EdgeInsets.only(top: top, left: 20),
        child: ImpaktfullUiPopover(
          controller: controller,
          theme: theme,
          builder: (context) => ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.primary,
            title: 'Apply',
            onTap: () {},
          ),
          child: const SizedBox(width: 100, height: 40, child: Text('Target')),
        ),
      ),
    );

void main() {
  testWidgets('a new controller takes over from the old one', (tester) async {
    final first = ImpaktfullUiPopoverController();
    final second = ImpaktfullUiPopoverController();
    addTearDown(first.dispose);
    addTearDown(second.dispose);
    final theme = ImpaktfullUiTheme.getDefault().components.popover;
    await pumpAccessibilityApp(tester, _popover(controller: first));

    await pumpAccessibilityApp(
      tester,
      _popover(
        controller: second,
        theme: theme.copyWith(
          durations: theme.durations.copyWith(
            overlay: const Duration(milliseconds: 400),
          ),
        ),
      ),
    );
    unawaited(first.open());
    await tester.pumpAndSettle();
    expect(find.text('Apply'), findsNothing);
    expect(first.isOpen, isFalse);

    unawaited(second.open());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    // Halfway the new duration of 400ms it is still fading in.
    final opacity = tester
        .widgetList<FadeTransition>(find.ancestor(
          of: find.text('Apply'),
          matching: find.byType(FadeTransition),
        ))
        .first
        .opacity
        .value;
    expect(opacity, lessThan(1));
    await tester.pumpAndSettle();
    expect(second.isOpen, isTrue);
    expect(find.text('Apply'), findsOneWidget);

    // Back to a controller of its own: the popover stays open, and the old
    // controller no longer controls it.
    await pumpAccessibilityApp(tester, _popover());
    expect(second.isOpen, isFalse);
    expect(find.text('Apply'), findsOneWidget);
    await tester.tap(find.text('Target'));
    await tester.pumpAndSettle();
    expect(find.text('Apply'), findsNothing);
  });

  testWidgets('the back button closes it before it closes the screen',
      (tester) async {
    final controller = ImpaktfullUiPopoverController();
    addTearDown(controller.dispose);
    await pumpAccessibilityApp(tester, _popover(controller: controller));
    unawaited(controller.open());
    await tester.pumpAndSettle();

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(controller.isOpen, isFalse);
    expect(find.text('Apply'), findsNothing);
    expect(find.text('Target'), findsOneWidget);
  });

  testWidgets('it follows its target when the target moves', (tester) async {
    final controller = ImpaktfullUiPopoverController();
    addTearDown(controller.dispose);
    await pumpAccessibilityApp(tester, _popover(controller: controller));
    unawaited(controller.open());
    await tester.pumpAndSettle();
    final before = tester.getTopLeft(find.text('Apply'));

    await pumpAccessibilityApp(
      tester,
      _popover(controller: controller, top: 100),
    );
    await tester.pumpAndSettle();
    expect(controller.isOpen, isTrue);
    expect(
        tester.getTopLeft(find.text('Apply')), before + const Offset(0, 100));
  });

  testWidgets('closing gives up the focus when the widget that had it is gone',
      (tester) async {
    final controller = ImpaktfullUiPopoverController();
    addTearDown(controller.dispose);
    Widget build({required bool showOther}) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _popover(controller: controller),
            // A focus node of its own: it is disposed with the widget.
            if (showOther) const Focus(autofocus: true, child: Text('Other')),
          ],
        );
    await pumpAccessibilityApp(tester, build(showOther: true));
    expect(Focus.of(tester.element(find.text('Other'))).hasFocus, isTrue);
    unawaited(controller.open());
    await tester.pumpAndSettle();
    final apply = Focus.of(tester.element(find.text('Apply')));
    expect(apply.hasFocus, isTrue);

    await pumpAccessibilityApp(tester, build(showOther: false));
    unawaited(controller.close());
    await tester.pumpAndSettle();
    expect(find.text('Apply'), findsNothing);
    expect(apply.hasFocus, isFalse);
    // The focus is in the screen of the popover, not on a node that left it.
    final focus = FocusManager.instance.primaryFocus;
    expect(focus?.context?.mounted, isTrue);
    expect(tester.takeException(), isNull);
  });
}
