import 'dart:async';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/menu/widget/menu_panel.dart';
import 'package:material_ui/material_ui.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

void main() {
  List<ImpaktfullUiMenuEntry> items(List<String> taps) => [
        ImpaktfullUiMenuItem(title: 'Edit', onTap: () => taps.add('Edit')),
        ImpaktfullUiMenuItem(
          title: 'Duplicate',
          onTap: () => taps.add('Duplicate'),
        ),
        const ImpaktfullUiMenuDivider(),
        ImpaktfullUiMenuItem(
          title: 'Delete',
          isDestructive: true,
          onTap: () => taps.add('Delete'),
        ),
      ];

  Widget buildSut({
    List<ImpaktfullUiMenuEntry>? entries,
    List<String>? taps,
    ImpaktfullUiMenuLocalizations? localizations,
    ImpaktfullUiPopoverController? controller,
  }) =>
      Padding(
        padding: const EdgeInsets.all(24),
        child: Align(
          alignment: AlignmentDirectional.topEnd,
          child: ImpaktfullUiActionMenu(
            items: entries ?? items(taps ?? []),
            localizations: localizations,
            controller: controller,
          ),
        ),
      );

  Finder menu() => find.byType(ImpaktfullUiMenuPanel);
  Finder button() => find.byType(ImpaktfullUiIconButton);

  testWidgets('the button opens the menu, an item closes it', (tester) async {
    final taps = <String>[];
    await pumpAccessibilityApp(tester, buildSut(taps: taps));
    expect(menu(), findsNothing);

    await tester.tap(button());
    await tester.pumpAndSettle();
    expect(find.text('Edit'), findsOneWidget);
    // Aligned to the end of the button: it opens towards the start.
    expect(tester.getRect(menu()).right, tester.getRect(button()).right);
    expect(tester.getRect(menu()).top,
        greaterThan(tester.getRect(button()).bottom));

    await tester.tap(find.text('Duplicate'));
    await tester.pumpAndSettle();
    expect(taps, ['Duplicate']);
    expect(menu(), findsNothing);
  });

  testWidgets('the button has the more icon of the theme', (tester) async {
    await pumpAccessibilityApp(tester, buildSut());
    final theme = ImpaktfullUiTheme.getDefault().components.actionMenu;
    expect(tester.widget<ImpaktfullUiIconButton>(button()).asset,
        theme.assets.more);
  });

  testWidgets('without items the button is disabled', (tester) async {
    await pumpAccessibilityApp(tester, buildSut(entries: const []));
    expect(tester.widget<ImpaktfullUiIconButton>(button()).isDisabled, isTrue);
  });

  testWidgets('the controller opens and closes the menu', (tester) async {
    final controller = ImpaktfullUiPopoverController();
    addTearDown(controller.dispose);
    await pumpAccessibilityApp(tester, buildSut(controller: controller));
    unawaited(controller.open());
    await tester.pumpAndSettle();
    expect(menu(), findsOneWidget);
    unawaited(controller.close());
    await tester.pumpAndSettle();
    expect(menu(), findsNothing);
  });

  testWidgets('buttonBuilder builds your own button', (tester) async {
    await pumpAccessibilityApp(
      tester,
      ImpaktfullUiActionMenu(
        items: items([]),
        buttonBuilder: (context, controller) => ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.primary,
          title: 'Actions',
          onTap: controller.toggle,
        ),
      ),
    );
    expect(button(), findsNothing);
    await tester.tap(find.text('Actions'));
    await tester.pumpAndSettle();
    expect(menu(), findsOneWidget);
  });

  testWidgets('the menu theme sets the menu', (tester) async {
    final base = ImpaktfullUiTheme.getDefault().components.menu;
    await pumpAccessibilityApp(
      tester,
      ImpaktfullUiActionMenu(
        items: items([]),
        menuTheme: base.copyWith(
          dimens: base.dimens.copyWith(minWidth: 280),
        ),
      ),
    );
    await tester.tap(button());
    await tester.pumpAndSettle();
    expect(tester.getSize(menu()).width, 280);
  });

  group('keyboard', () {
    testWidgets('enter opens it, escape closes it and refocuses the button',
        (tester) async {
      final taps = <String>[];
      await pumpAccessibilityApp(tester, buildSut(taps: taps));
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(menu(), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(taps, ['Duplicate']);
      expect(menu(), findsNothing);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(menu(), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(menu(), findsNothing);
      expect(
        FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<ImpaktfullUiIconButton>(),
        isNotNull,
      );
    });
  });

  group('semantics', () {
    testWidgets('the button has a localized label and an expanded state',
        (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(
        tester,
        buildSut(
          localizations: const ImpaktfullUiMenuLocalizations(
            moreOptions: 'Meer opties',
          ),
        ),
      );
      expect(
        tester.getSemantics(button()),
        isSemantics(
          tooltip: 'Meer opties',
          isButton: true,
          hasExpandedState: true,
          isExpanded: false,
        ),
      );

      await tester.tap(button());
      await tester.pumpAndSettle();
      expect(
        tester.getSemantics(button()),
        isSemantics(isExpanded: true),
      );
      final edit = tester.getSemantics(find.text('Edit'));
      expect(edit.role, SemanticsRole.menuItem);
      handle.dispose();
    });
  });

  group('reduce motion', () {
    testWidgets('the menu is fully visible right after it opens',
        (tester) async {
      await pumpAccessibilityApp(tester, buildSut(), disableAnimations: true);
      await tester.tap(button());
      await tester.pump();
      await tester.pump();
      final fade = tester.widget<FadeTransition>(
        find.ancestor(of: menu(), matching: find.byType(FadeTransition)),
      );
      expect(fade.opacity.value, 1);
    });
  });
}
