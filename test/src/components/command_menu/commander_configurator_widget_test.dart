import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/command_menu/commander/src/widget/commander_configurator_widget.dart';
import 'package:material_ui/material_ui.dart';

const _shortcut = SingleActivator(LogicalKeyboardKey.keyK, control: true);

/// A configurator above the app, without a controller: it uses the shared
/// controller and finds the navigator below it.
Widget _build({String title = 'Window'}) => CommanderConfiguratorWidget(
      shortcutActivator: _shortcut,
      builder: (context) => Center(child: Text(title)),
      child: ImpaktfullUiApp(
        showDebugFlag: false,
        title: 'test',
        home: const SizedBox.expand(),
      ),
    );

void main() {
  final controller = ImpaktfullUiCommandMenuController.instance;

  testWidgets(
      'above the app it opens the window with the shared controller in the '
      'navigator below it', (tester) async {
    await tester.pumpWidget(_build());
    expect(controller.isOpen, isFalse);

    controller.show();
    await tester.pumpAndSettle();
    expect(controller.isOpen, isTrue);
    expect(find.text('Window'), findsOneWidget);
    expect(
      find.ancestor(of: find.text('Window'), matching: find.byType(Navigator)),
      findsOneWidget,
    );

    // A window without a focusable widget takes the focus itself.
    final scope = FocusScope.of(tester.element(find.text('Window')));
    expect(scope.hasPrimaryFocus, isTrue);

    // A new build of the configurator builds the open window again.
    await tester.pumpWidget(_build(title: 'New window'));
    await tester.pumpAndSettle();
    expect(find.text('New window'), findsOneWidget);
    expect(controller.isOpen, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(controller.isOpen, isFalse);
    expect(find.text('New window'), findsNothing);
  });
}
