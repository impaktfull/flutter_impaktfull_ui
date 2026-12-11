import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

void main() {
  testWidgets(
      'the menu of the browser is turned off while the pointer is over the '
      'child, on the web only', (tester) async {
    final calls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.contextMenu,
      (call) async {
        calls.add(call.method);
        return null;
      },
    );
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.contextMenu, null));
    await pumpAccessibilityApp(
      tester,
      Align(
        alignment: Alignment.topLeft,
        child: ImpaktfullUiContextMenu(
          items: [
            ImpaktfullUiMenuItem(title: 'Copy', onTap: () {}),
            // Not const: an entry that is built at runtime.
            // ignore: prefer_const_constructors
            ImpaktfullUiMenuDivider(),
            ImpaktfullUiMenuItem(title: 'Delete', onTap: () {}),
          ],
          child: const SizedBox(width: 200, height: 100, child: Text('File')),
        ),
      ),
    );
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: const Offset(400, 400));
    await mouse.moveTo(tester.getCenter(find.text('File')));
    await tester.pump();
    expect(calls, kIsWeb ? ['disableContextMenu'] : isEmpty);

    await mouse.moveTo(const Offset(400, 400));
    await tester.pump();
    expect(
      calls,
      kIsWeb ? ['disableContextMenu', 'enableContextMenu'] : isEmpty,
    );

    // The menu with its divider opens on a right click.
    await tester.tapAt(
      tester.getCenter(find.text('File')),
      buttons: kSecondaryMouseButton,
    );
    await tester.pumpAndSettle();
    expect(find.text('Copy'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);
    await tester.tapAt(const Offset(500, 500));
    await tester.pumpAndSettle();
  });
}
