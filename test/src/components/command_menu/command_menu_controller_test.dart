// Runs on the Dart VM and in Chrome (tool/test_web.sh).

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/overlay_transition/overlay_transition.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/font_loader.dart';
import '../_overlays_test_helpers.dart';

const _shortcut = SingleActivator(LogicalKeyboardKey.keyK, control: true);

Finder get _window => find.byType(ImpaktfullUiCommandMenuWindow);

bool _inputHasFocus(WidgetTester tester) =>
    tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus;

Future<void> _pressShortcut(WidgetTester tester) async {
  await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
  await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
  await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
  await tester.pumpAndSettle();
}

/// A menu with [controller], a "Search" button that opens it with
/// [ImpaktfullUiCommandMenu.of] and a focusable "Other" widget.
class _Menu {
  final ImpaktfullUiCommandMenuController? controller;
  final ShortcutActivator? shortcutActivator;
  final searchFocusNode = FocusNode(debugLabel: 'Search');
  final otherFocusNode = FocusNode(debugLabel: 'Other');
  final builderControllers = <ImpaktfullUiCommandMenuController>[];
  var closeRequests = 0;

  _Menu({this.controller, this.shortcutActivator = _shortcut});

  /// The controller the menu passed to its builder the last time.
  ImpaktfullUiCommandMenuController get builderController =>
      builderControllers.last;

  Widget build({
    ImpaktfullUiCommandMenuController? controller,
    String results = 'Results',
  }) =>
      ImpaktfullUiCommandMenu(
        controller: controller ?? this.controller,
        shortcutActivator: shortcutActivator,
        builder: (context, theme, controller) {
          builderControllers.add(controller);
          return ImpaktfullUiCommandMenuWindow(
            onChanged: (_) {},
            onCloseWindow: () {
              closeRequests++;
              controller.hide();
            },
            bottomBuilder: (context) => Text(results),
          );
        },
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Builder(
                builder: (context) => ImpaktfullUiTouchFeedback(
                  focusNode: searchFocusNode,
                  onTap: () => ImpaktfullUiCommandMenu.of(context).show(),
                  child: const Text('Search'),
                ),
              ),
              Focus(
                focusNode: otherFocusNode,
                child: const Text('Other'),
              ),
            ],
          ),
        ),
      );

  void dispose() {
    searchFocusNode.dispose();
    otherFocusNode.dispose();
  }
}

Future<_Menu> _pumpMenu(
  WidgetTester tester, {
  ImpaktfullUiCommandMenuController? controller,
  ShortcutActivator? shortcutActivator = _shortcut,
}) async {
  final menu = _Menu(
    controller: controller,
    shortcutActivator: shortcutActivator,
  );
  addTearDown(menu.dispose);
  await pumpOverlayApp(tester, home: menu.build());
  return menu;
}

ImpaktfullUiCommandMenuController _createController() {
  final controller = ImpaktfullUiCommandMenuController();
  addTearDown(controller.dispose);
  return controller;
}

void main() {
  setUpAll(() async => loadImpaktfullUiFonts());

  group('a controller of the app', () {
    testWidgets('shows, hides and toggles the menu', (tester) async {
      final controller = _createController();
      await _pumpMenu(tester, controller: controller);
      expect(controller.isOpen, isFalse);

      controller.show();
      await tester.pumpAndSettle();
      expect(_window, findsOneWidget);
      expect(controller.isOpen, isTrue);
      expect(controller.isShowingCommandMenu, isTrue);

      controller.hide();
      await tester.pumpAndSettle();
      expect(_window, findsNothing);
      expect(controller.isOpen, isFalse);

      controller.toggle();
      await tester.pumpAndSettle();
      expect(_window, findsOneWidget);
      controller.toggle();
      await tester.pumpAndSettle();
      expect(_window, findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('notifies its listeners when the menu opens and closes',
        (tester) async {
      final controller = _createController();
      await _pumpMenu(tester, controller: controller);
      final states = <bool>[];
      controller.addListener(() => states.add(controller.isOpen));

      controller.show();
      // Already open: nothing changes.
      controller.show();
      controller.hide();
      controller.hide();
      await tester.pumpAndSettle();
      expect(states, [true, false]);
    });

    testWidgets('is the controller the builder gets', (tester) async {
      final controller = _createController();
      final menu = await _pumpMenu(tester, controller: controller);
      controller.show();
      await tester.pumpAndSettle();
      expect(menu.builderController, same(controller));
    });

    testWidgets('can be created before the menu is built', (tester) async {
      final controller = _createController();
      // No menu yet: nothing to show.
      controller.show();
      expect(controller.isOpen, isFalse);

      await _pumpMenu(tester, controller: controller);
      expect(_window, findsNothing);

      controller.show();
      await tester.pumpAndSettle();
      expect(_window, findsOneWidget);
    });

    testWidgets('the shortcut still opens and closes the menu', (tester) async {
      final controller = _createController();
      final menu = await _pumpMenu(tester, controller: controller);
      // The shortcut works where the focus is below the menu.
      menu.searchFocusNode.requestFocus();
      await tester.pump();

      await _pressShortcut(tester);
      expect(_window, findsOneWidget);
      expect(controller.isOpen, isTrue);

      await _pressShortcut(tester);
      expect(_window, findsNothing);
      expect(controller.isOpen, isFalse);
    });

    testWidgets('a parent that holds it opens the menu', (tester) async {
      final controller = _createController();
      await pumpOverlayApp(
        tester,
        home: Column(
          children: [
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.primary,
              title: 'Open',
              onTap: controller.show,
            ),
            Expanded(
              child: ImpaktfullUiCommandMenu(
                controller: controller,
                builder: (context, theme, controller) =>
                    ImpaktfullUiCommandMenuWindow(
                  onChanged: (_) {},
                  onCloseWindow: controller.hide,
                ),
                child: const SizedBox.expand(),
              ),
            ),
          ],
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(_window, findsOneWidget);
    });
  });

  group('ImpaktfullUiCommandMenu.of', () {
    testWidgets('a button below the menu opens it', (tester) async {
      final menu = await _pumpMenu(tester);
      await tester.tap(find.text('Search'));
      await tester.pumpAndSettle();
      expect(_window, findsOneWidget);
      expect(menu.builderController.isOpen, isTrue);
      expect(
        ImpaktfullUiCommandMenu.of(tester.element(find.text('Search'))),
        same(menu.builderController),
      );
    });

    testWidgets('the window gets the controller too', (tester) async {
      final controller = _createController();
      await _pumpMenu(tester, controller: controller);
      controller.show();
      await tester.pumpAndSettle();
      expect(
        ImpaktfullUiCommandMenu.maybeOf(tester.element(find.text('Results'))),
        same(controller),
      );
    });

    testWidgets('is null without a menu', (tester) async {
      final context = await pumpOverlayApp(tester);
      expect(ImpaktfullUiCommandMenu.maybeOf(context), isNull);
      expect(() => ImpaktfullUiCommandMenu.of(context), throwsAssertionError);
    });
  });

  group('without a shortcut', () {
    testWidgets('the controller opens the menu', (tester) async {
      final controller = _createController();
      final menu = await _pumpMenu(
        tester,
        controller: controller,
        shortcutActivator: null,
      );
      menu.searchFocusNode.requestFocus();
      await tester.pump();
      await _pressShortcut(tester);
      expect(_window, findsNothing);

      controller.show();
      await tester.pumpAndSettle();
      expect(_window, findsOneWidget);
    });
  });

  group('focus', () {
    testWidgets('moves into the menu and back to the button that opened it',
        (tester) async {
      final menu = await _pumpMenu(tester);
      menu.searchFocusNode.requestFocus();
      await tester.pump();

      // Enter on the focused button.
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(_window, findsOneWidget);
      expect(_inputHasFocus(tester), isTrue);
      expect(menu.searchFocusNode.hasFocus, isFalse);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(_window, findsNothing);
      expect(menu.closeRequests, 1);
      expect(menu.searchFocusNode.hasPrimaryFocus, isTrue);
    });

    testWidgets('returns when the controller or the shortcut closes the menu',
        (tester) async {
      final controller = _createController();
      final menu = await _pumpMenu(tester, controller: controller);
      menu.otherFocusNode.requestFocus();
      await tester.pump();

      controller.show();
      await tester.pumpAndSettle();
      expect(_inputHasFocus(tester), isTrue);
      controller.hide();
      await tester.pumpAndSettle();
      expect(menu.otherFocusNode.hasPrimaryFocus, isTrue);

      await _pressShortcut(tester);
      expect(_inputHasFocus(tester), isTrue);
      await _pressShortcut(tester);
      expect(menu.otherFocusNode.hasPrimaryFocus, isTrue);
    });

    testWidgets('stays where the user moved it out of the menu',
        (tester) async {
      final controller = _createController();
      final menu = await _pumpMenu(tester, controller: controller);
      menu.searchFocusNode.requestFocus();
      await tester.pump();

      controller.show();
      await tester.pumpAndSettle();
      // e.g. a result that opened a screen.
      menu.otherFocusNode.requestFocus();
      await tester.pump();
      controller.hide();
      await tester.pumpAndSettle();
      expect(menu.otherFocusNode.hasPrimaryFocus, isTrue);
    });

    testWidgets('moves into a window without a search field', (tester) async {
      final controller = _createController();
      var closed = 0;
      await pumpOverlayApp(
        tester,
        home: ImpaktfullUiCommandMenu(
          controller: controller,
          builder: (context, theme, controller) => Center(
            child: ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.primary,
              title: 'Close',
              onTap: () {
                closed++;
                controller.hide();
              },
            ),
          ),
          child: const SizedBox.expand(),
        ),
      );
      controller.show();
      await tester.pumpAndSettle();
      final focused = FocusManager.instance.primaryFocus?.context
          ?.findAncestorWidgetOfExactType<ImpaktfullUiButton>();
      expect(focused?.title, 'Close');

      // Escape closes a window that does not handle it itself.
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(controller.isOpen, isFalse);
      expect(find.text('Close'), findsNothing);
      expect(closed, 0);
    });
  });

  group('didUpdateWidget', () {
    testWidgets('a new controller closes the menu of the old one',
        (tester) async {
      final first = _createController();
      final second = _createController();
      final menu = _Menu();
      addTearDown(menu.dispose);
      var controller = first;
      late StateSetter setState;
      await pumpOverlayApp(
        tester,
        home: StatefulBuilder(
          builder: (context, setter) {
            setState = setter;
            return menu.build(controller: controller);
          },
        ),
      );
      first.show();
      await tester.pumpAndSettle();
      expect(_window, findsOneWidget);

      setState(() => controller = second);
      await tester.pumpAndSettle();
      expect(_window, findsNothing);
      expect(first.isOpen, isFalse);

      // The old controller no longer opens the menu.
      first.show();
      await tester.pumpAndSettle();
      expect(_window, findsNothing);

      second.show();
      await tester.pumpAndSettle();
      expect(_window, findsOneWidget);
      expect(menu.builderController, same(second));
      expect(tester.takeException(), isNull);
    });

    testWidgets('from its own controller to one of the app and back',
        (tester) async {
      final controller = _createController();
      final menu = _Menu();
      addTearDown(menu.dispose);
      ImpaktfullUiCommandMenuController? current;
      late StateSetter setState;
      await pumpOverlayApp(
        tester,
        home: StatefulBuilder(
          builder: (context, setter) {
            setState = setter;
            return menu.build(controller: current);
          },
        ),
      );
      await tester.tap(find.text('Search'));
      await tester.pumpAndSettle();
      final own = menu.builderController;
      expect(own, isNot(same(controller)));

      setState(() => current = controller);
      await tester.pumpAndSettle();
      expect(_window, findsNothing);
      expect(own.isOpen, isFalse);
      controller.show();
      await tester.pumpAndSettle();
      expect(menu.builderController, same(controller));
      controller.hide();
      await tester.pumpAndSettle();

      setState(() => current = null);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Search'));
      await tester.pumpAndSettle();
      expect(_window, findsOneWidget);
      // The menu keeps its own controller.
      expect(menu.builderController, same(own));
      expect(controller.isOpen, isFalse);
    });

    testWidgets('a new shortcut keeps the state of the child', (tester) async {
      var initStates = 0;
      ShortcutActivator? shortcut;
      late StateSetter setState;
      await pumpOverlayApp(
        tester,
        home: StatefulBuilder(
          builder: (context, setter) {
            setState = setter;
            return ImpaktfullUiCommandMenu(
              shortcutActivator: shortcut,
              builder: (context, theme, controller) =>
                  ImpaktfullUiCommandMenuWindow(
                onChanged: (_) {},
                onCloseWindow: controller.hide,
              ),
              child: _InitStateCounter(onInitState: () => initStates++),
            );
          },
        ),
      );
      expect(initStates, 1);

      setState(() => shortcut = _shortcut);
      await tester.pumpAndSettle();
      setState(() => shortcut = null);
      await tester.pumpAndSettle();
      expect(initStates, 1);
    });

    testWidgets('the window shows the new builder of the menu', (tester) async {
      final controller = _createController();
      final menu = _Menu(controller: controller);
      addTearDown(menu.dispose);
      var results = 'First results';
      late StateSetter setState;
      await pumpOverlayApp(
        tester,
        home: StatefulBuilder(
          builder: (context, setter) {
            setState = setter;
            return menu.build(results: results);
          },
        ),
      );
      controller.show();
      await tester.pumpAndSettle();
      expect(find.text('First results'), findsOneWidget);

      setState(() => results = 'Second results');
      await tester.pumpAndSettle();
      expect(find.text('Second results'), findsOneWidget);
      expect(find.text('First results'), findsNothing);
    });
  });

  group('dispose', () {
    testWidgets('removing an open menu closes it and lets go of the controller',
        (tester) async {
      final controller = _createController();
      await _pumpMenu(tester, controller: controller);
      controller.show();
      await tester.pumpAndSettle();
      final states = <bool>[];
      controller.addListener(() => states.add(controller.isOpen));

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(controller.isOpen, isFalse);
      expect(states, [false]);

      // No menu any more: nothing to show.
      controller.show();
      expect(controller.isOpen, isFalse);
    });

    testWidgets('removing an open menu disposes its own controller',
        (tester) async {
      final menu = await _pumpMenu(tester);
      await tester.tap(find.text('Search'));
      await tester.pumpAndSettle();
      final own = menu.builderController;
      expect(own.isOpen, isTrue);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(
        () => ChangeNotifier.debugAssertNotDisposed(own),
        throwsFlutterError,
      );
    });

    testWidgets('a controller of the app is not disposed by the menu',
        (tester) async {
      final controller = _createController();
      await _pumpMenu(tester, controller: controller);
      await tester.pumpWidget(const SizedBox.shrink());
      expect(ChangeNotifier.debugAssertNotDisposed(controller), isTrue);
    });

    testWidgets('disposing an open controller closes the window',
        (tester) async {
      final controller = ImpaktfullUiCommandMenuController();
      await _pumpMenu(tester, controller: controller);
      controller.show();
      await tester.pumpAndSettle();

      controller.dispose();
      await tester.pumpAndSettle();
      expect(_window, findsNothing);
      expect(tester.takeException(), isNull);
    });
  });

  group('accessibility', () {
    testWidgets('the window opened by the controller is a named modal route',
        (tester) async {
      final handle = tester.ensureSemantics();
      final controller = _createController();
      await _pumpMenu(tester, controller: controller);
      controller.show();
      await tester.pumpAndSettle();
      expect(
        find.semantics.byLabel('Command menu'),
        findsOne,
      );
      expect(find.semantics.byLabel('Search'), findsNothing);
      handle.dispose();
    });

    testWidgets('with reduce motion the window is there at once',
        (tester) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(
          tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
      final controller = _createController();
      await _pumpMenu(tester, controller: controller);
      controller.show();
      await tester.pump();
      final fade = tester.widget<FadeTransition>(
        find
            .descendant(
              of: find.byType(ImpaktfullUiOverlayTransition),
              matching: find.byType(FadeTransition),
            )
            .first,
      );
      expect(fade.opacity.value, 1);
    });
  });
}

class _InitStateCounter extends StatefulWidget {
  final VoidCallback onInitState;

  const _InitStateCounter({required this.onInitState});

  @override
  State<_InitStateCounter> createState() => _InitStateCounterState();
}

class _InitStateCounterState extends State<_InitStateCounter> {
  @override
  void initState() {
    super.initState();
    widget.onInitState();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}
