import 'dart:async';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/popover/widget/popover_surface.dart';
import 'package:material_ui/material_ui.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

void main() {
  Widget buildSut({
    AlignmentGeometry targetAlignment = Alignment.topCenter,
    ImpaktfullUiPopoverAlignment alignment = ImpaktfullUiPopoverAlignment.start,
    ImpaktfullUiPopoverController? controller,
    bool withButton = false,
  }) =>
      Align(
        alignment: targetAlignment,
        child: ImpaktfullUiPopover(
          controller: controller,
          alignment: alignment,
          semanticLabel: 'Filters',
          targetBuilder: withButton
              ? (context, controller) => ImpaktfullUiButton(
                    type: ImpaktfullUiButtonType.primary,
                    title: 'Filters',
                    onTap: controller.toggle,
                  )
              : null,
          builder: (context) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Only active projects'),
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.primary,
                title: 'Apply',
                onTap: () {},
              ),
            ],
          ),
          child: withButton
              ? null
              : const SizedBox(width: 100, height: 40, child: Text('Target')),
        ),
      );

  Finder surface() => find.byType(ImpaktfullUiPopoverSurface);

  testWidgets('a tap on the target opens it, a tap outside closes it',
      (tester) async {
    await pumpAccessibilityApp(tester, buildSut());
    expect(find.text('Only active projects'), findsNothing);

    await tester.tap(find.text('Target'));
    await tester.pumpAndSettle();
    expect(find.text('Only active projects'), findsOneWidget);

    await tester.tapAt(const Offset(5, 500));
    await tester.pumpAndSettle();
    expect(find.text('Only active projects'), findsNothing);
  });

  testWidgets('a tap on the target of an open popover closes it',
      (tester) async {
    await pumpAccessibilityApp(tester, buildSut());
    await tester.tap(find.text('Target'));
    await tester.pumpAndSettle();
    await tester.tapAt(tester.getCenter(find.text('Target')));
    await tester.pumpAndSettle();
    expect(find.text('Only active projects'), findsNothing);
  });

  testWidgets('the controller opens and closes it and notifies listeners',
      (tester) async {
    final controller = ImpaktfullUiPopoverController();
    addTearDown(controller.dispose);
    final changes = <bool>[];
    controller.addListener(() => changes.add(controller.isOpen));
    await pumpAccessibilityApp(tester, buildSut(controller: controller));
    expect(controller.isOpen, isFalse);

    unawaited(controller.open());
    await tester.pumpAndSettle();
    expect(controller.isOpen, isTrue);
    expect(find.text('Only active projects'), findsOneWidget);

    unawaited(controller.toggle());
    await tester.pumpAndSettle();
    expect(controller.isOpen, isFalse);
    expect(find.text('Only active projects'), findsNothing);
    expect(changes, [true, false]);
  });

  testWidgets('it opens below the target, aligned to its start',
      (tester) async {
    await pumpAccessibilityApp(tester, buildSut());
    await tester.tap(find.text('Target'));
    await tester.pumpAndSettle();
    final target = tester.getRect(find.text('Target'));
    final popover = tester.getRect(surface());
    expect(popover.top, greaterThan(target.bottom));
    expect(popover.left, target.left);
  });

  testWidgets('it opens above a target at the bottom of the window',
      (tester) async {
    await pumpAccessibilityApp(
      tester,
      buildSut(targetAlignment: Alignment.bottomCenter),
    );
    await tester.tap(find.text('Target'));
    await tester.pumpAndSettle();
    final target = tester.getRect(find.text('Target'));
    final popover = tester.getRect(surface());
    expect(popover.bottom, lessThan(target.top));
  });

  testWidgets('end aligns it to the end of the target', (tester) async {
    await pumpAccessibilityApp(
      tester,
      buildSut(alignment: ImpaktfullUiPopoverAlignment.end),
    );
    await tester.tap(find.text('Target'));
    await tester.pumpAndSettle();
    expect(
      tester.getRect(surface()).right,
      tester.getRect(find.text('Target')).right,
    );
  });

  testWidgets('start is the right edge in a right-to-left layout',
      (tester) async {
    await pumpAccessibilityApp(
      tester,
      buildSut(),
      textDirection: TextDirection.rtl,
    );
    await tester.tap(find.text('Target'));
    await tester.pumpAndSettle();
    expect(
      tester.getRect(surface()).right,
      tester.getRect(find.text('Target')).right,
    );
  });

  testWidgets('it stays inside the window', (tester) async {
    await pumpAccessibilityApp(
      tester,
      buildSut(
        targetAlignment: Alignment.topRight,
        alignment: ImpaktfullUiPopoverAlignment.start,
      ),
    );
    await tester.tap(find.text('Target'));
    await tester.pumpAndSettle();
    final window = tester.view.physicalSize / tester.view.devicePixelRatio;
    expect(tester.getRect(surface()).right, lessThanOrEqualTo(window.width));
  });

  group('keyboard', () {
    testWidgets('the focus moves into it, escape gives it back to the target',
        (tester) async {
      await pumpAccessibilityApp(tester, buildSut(withButton: true));
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(find.text('Only active projects'), findsOneWidget);
      expect(
        FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<ImpaktfullUiButton>()
            ?.title,
        'Apply',
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.text('Only active projects'), findsNothing);
      expect(
        FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<ImpaktfullUiButton>()
            ?.title,
        'Filters',
      );
    });

    testWidgets('enter on a focused child target opens it', (tester) async {
      await pumpAccessibilityApp(tester, buildSut());
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(find.text('Only active projects'), findsOneWidget);
    });
  });

  group('semantics', () {
    testWidgets('the target is a button that tells whether it is expanded',
        (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(tester, buildSut());
      expect(
        tester.getSemantics(find.text('Target')),
        isSemantics(
          label: 'Target',
          isButton: true,
          hasExpandedState: true,
          isExpanded: false,
          hasTapAction: true,
        ),
      );

      await tester.tap(find.text('Target'));
      await tester.pumpAndSettle();
      expect(
        tester.getSemantics(find.text('Target')),
        isSemantics(isExpanded: true),
      );
      handle.dispose();
    });

    testWidgets('the popover is a dialog with a label that can be dismissed',
        (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(tester, buildSut());
      await tester.tap(find.text('Target'));
      await tester.pumpAndSettle();

      final node = tester.getSemantics(find.bySemanticsLabel('Filters'));
      expect(node.role, SemanticsRole.dialog);
      expect(node, isSemantics(hasDismissAction: true));

      tester.semantics.performAction(
        find.semantics.byAction(SemanticsAction.dismiss),
        SemanticsAction.dismiss,
      );
      await tester.pumpAndSettle();
      expect(find.text('Only active projects'), findsNothing);
      handle.dispose();
    });
  });

  group('reduce motion', () {
    testWidgets('it is fully visible right after it opens', (tester) async {
      await pumpAccessibilityApp(
        tester,
        buildSut(),
        disableAnimations: true,
      );
      await tester.tap(find.text('Target'));
      await tester.pump();
      await tester.pump();
      final fade = tester.widget<FadeTransition>(
        find.ancestor(of: surface(), matching: find.byType(FadeTransition)),
      );
      expect(fade.opacity.value, 1);
    });

    testWidgets('it animates without reduce motion', (tester) async {
      await pumpAccessibilityApp(tester, buildSut());
      await tester.tap(find.text('Target'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 16));
      final fade = tester.widget<FadeTransition>(
        find.ancestor(of: surface(), matching: find.byType(FadeTransition)),
      );
      expect(fade.opacity.value, lessThan(1));
      await tester.pumpAndSettle();
    });
  });

  testWidgets('the theme sets the surface of the popover', (tester) async {
    final base = ImpaktfullUiTheme.getDefault().components.popover;
    await pumpAccessibilityApp(
      tester,
      Align(
        alignment: Alignment.topCenter,
        child: ImpaktfullUiPopover(
          theme: base.copyWith(
            colors: base.colors.copyWith(background: const Color(0xFF123456)),
            dimens: base.dimens.copyWith(padding: const EdgeInsets.all(30)),
          ),
          builder: (context) => const SizedBox(width: 10, height: 10),
          child: const Text('Target'),
        ),
      ),
    );
    await tester.tap(find.text('Target'));
    await tester.pumpAndSettle();
    final popover = tester.widget<ImpaktfullUiPopoverSurface>(surface());
    expect(popover.background, const Color(0xFF123456));
    expect(tester.getSize(surface()), const Size(70, 70));
  });
}
