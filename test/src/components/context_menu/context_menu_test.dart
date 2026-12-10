import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/menu/widget/menu_panel.dart';
import 'package:material_ui/material_ui.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

void main() {
  Widget buildSut({
    List<String>? taps,
    List<ImpaktfullUiMenuEntry>? items,
    ImpaktfullUiMenuLocalizations? localizations,
  }) =>
      Align(
        alignment: Alignment.topCenter,
        child: ImpaktfullUiContextMenu(
          localizations: localizations,
          items: items ??
              [
                ImpaktfullUiMenuItem(
                  title: 'Copy',
                  shortcut: '⌘C',
                  onTap: () => taps?.add('Copy'),
                ),
                const ImpaktfullUiMenuItem(title: 'Paste'),
                const ImpaktfullUiMenuDivider(),
                ImpaktfullUiMenuItem(
                  title: 'Delete',
                  isDestructive: true,
                  onTap: () => taps?.add('Delete'),
                ),
              ],
          child: const SizedBox(
            width: 300,
            height: 200,
            child: Center(child: Text('File')),
          ),
        ),
      );

  Finder menu() => find.byType(ImpaktfullUiMenuPanel);

  Future<void> rightClick(WidgetTester tester, Offset position) async {
    await tester.tapAt(position, buttons: kSecondaryMouseButton);
    await tester.pumpAndSettle();
  }

  /// The first text in the widget that has the keyboard focus.
  String? focusedTitle() {
    String? title;
    void visit(Element element) {
      if (title != null) return;
      final widget = element.widget;
      if (widget is Text) {
        title = widget.data;
        return;
      }
      element.visitChildElements(visit);
    }

    final context = FocusManager.instance.primaryFocus?.context;
    if (context is Element) visit(context);
    return title;
  }

  testWidgets('a right click opens the menu where the pointer is',
      (tester) async {
    await pumpAccessibilityApp(tester, buildSut());
    expect(menu(), findsNothing);

    final position = tester.getTopLeft(find.byType(ImpaktfullUiContextMenu)) +
        const Offset(40, 30);
    await rightClick(tester, position);
    expect(menu(), findsOneWidget);
    expect(tester.getTopLeft(menu()), position);
  });

  testWidgets('a long press opens the menu', (tester) async {
    await pumpAccessibilityApp(tester, buildSut());
    await tester.longPress(find.text('File'));
    await tester.pumpAndSettle();
    expect(find.text('Copy'), findsOneWidget);
    expect(find.text('⌘C'), findsOneWidget);
  });

  testWidgets('tapping an item calls it and closes the menu', (tester) async {
    final taps = <String>[];
    await pumpAccessibilityApp(tester, buildSut(taps: taps));
    await rightClick(tester, tester.getCenter(find.text('File')));
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(taps, ['Delete']);
    expect(menu(), findsNothing);
  });

  testWidgets('a disabled item can not be tapped', (tester) async {
    await pumpAccessibilityApp(tester, buildSut());
    await rightClick(tester, tester.getCenter(find.text('File')));
    await tester.tap(find.text('Paste'));
    await tester.pumpAndSettle();
    expect(menu(), findsOneWidget);
  });

  testWidgets('a tap outside closes the menu', (tester) async {
    await pumpAccessibilityApp(tester, buildSut());
    await rightClick(tester, tester.getCenter(find.text('File')));
    await tester.tapAt(const Offset(5, 590));
    await tester.pumpAndSettle();
    expect(menu(), findsNothing);
  });

  testWidgets('without items it does not open', (tester) async {
    await pumpAccessibilityApp(
      tester,
      buildSut(items: const [ImpaktfullUiMenuDivider()]),
    );
    await rightClick(tester, tester.getCenter(find.text('File')));
    expect(menu(), findsNothing);
  });

  testWidgets('a destructive item uses the destructive text style',
      (tester) async {
    await pumpAccessibilityApp(tester, buildSut());
    await rightClick(tester, tester.getCenter(find.text('File')));
    final theme = ImpaktfullUiTheme.getDefault().components.menu;
    expect(
      tester.widget<Text>(find.text('Delete')).style,
      theme.textStyles.titleDestructive,
    );
    expect(
        tester.widget<Text>(find.text('Copy')).style, theme.textStyles.title);
  });

  group('keyboard', () {
    testWidgets(
        'the arrow keys skip disabled items, enter activates, escape closes',
        (tester) async {
      final taps = <String>[];
      await pumpAccessibilityApp(tester, buildSut(taps: taps));
      await rightClick(tester, tester.getCenter(find.text('File')));
      expect(focusedTitle(), 'Copy');

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      expect(focusedTitle(), 'Delete');

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pump();
      expect(focusedTitle(), 'Copy');

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(taps, ['Copy']);
      expect(menu(), findsNothing);

      await rightClick(tester, tester.getCenter(find.text('File')));
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(menu(), findsNothing);
    });

    testWidgets('the context menu key opens the menu', (tester) async {
      await pumpAccessibilityApp(
        tester,
        Column(
          children: [
            ImpaktfullUiContextMenu(
              items: [ImpaktfullUiMenuItem(title: 'Copy', onTap: () {})],
              child: ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.primary,
                title: 'File',
                onTap: () {},
              ),
            ),
          ],
        ),
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.contextMenu);
      await tester.pumpAndSettle();
      expect(menu(), findsOneWidget);
      expect(focusedTitle(), 'Copy');

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(
        FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<ImpaktfullUiButton>()
            ?.title,
        'File',
      );
    });
  });

  group('semantics', () {
    testWidgets('the child offers a localized action to show the menu',
        (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(
        tester,
        buildSut(
          localizations: const ImpaktfullUiMenuLocalizations(
            showMenu: 'Toon menu',
          ),
        ),
      );
      final node = tester.getSemantics(find.text('File'));
      expect(
        node,
        isSemantics(
          hasLongPressAction: true,
          customActions: [
            const CustomSemanticsAction(label: 'Toon menu'),
          ],
        ),
      );

      tester.semantics.performAction(
        find.semantics.byAction(SemanticsAction.customAction),
        SemanticsAction.customAction,
        args: CustomSemanticsAction.getIdentifier(
          const CustomSemanticsAction(label: 'Toon menu'),
        ),
      );
      await tester.pumpAndSettle();
      expect(menu(), findsOneWidget);
      handle.dispose();
    });

    testWidgets('the menu and its items have the menu roles', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(tester, buildSut());
      await rightClick(tester, tester.getCenter(find.text('File')));

      final copy = tester.getSemantics(find.text('Copy'));
      expect(copy.role, SemanticsRole.menuItem);
      expect(
        copy,
        isSemantics(
          label: 'Copy\n⌘C',
          isEnabled: true,
          hasEnabledState: true,
          hasTapAction: true,
        ),
      );
      final roles = <SemanticsRole>[];
      for (var node = copy.parent; node != null; node = node.parent) {
        roles.add(node.role);
      }
      expect(roles, contains(SemanticsRole.menu));
      expect(
        tester.getSemantics(find.text('Paste')),
        isSemantics(
          label: 'Paste',
          isEnabled: false,
          hasEnabledState: true,
          hasTapAction: false,
        ),
      );
      handle.dispose();
    });
  });
}
