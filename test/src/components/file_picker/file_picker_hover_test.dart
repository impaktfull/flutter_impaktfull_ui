import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

void main() {
  Color borderColor(WidgetTester tester) {
    final feedback = tester.widget<ImpaktfullUiTouchFeedback>(
      find.descendant(
        of: find.byType(ImpaktfullUiFilePicker),
        matching: find.byType(ImpaktfullUiTouchFeedback),
      ),
    );
    return (feedback.border! as Border).top.color;
  }

  testWidgets('an empty file picker shows the drop border on hover',
      (tester) async {
    await pumpAndSettleComponent(
      tester,
      ImpaktfullUiFilePicker(title: 'Upload a file', onTap: () {}),
    );
    final colors = ImpaktfullUiFilePickerTheme.of(
      tester.element(find.byType(ImpaktfullUiFilePicker)),
    ).colors;
    expect(borderColor(tester), colors.border);

    final outside = tester.getBottomLeft(find.byType(ImpaktfullUiFilePicker)) +
        const Offset(0, 20);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: outside);
    await mouse.moveTo(tester.getCenter(find.byType(ImpaktfullUiFilePicker)));
    await tester.pumpAndSettle();
    expect(borderColor(tester), colors.borderDrop);

    await mouse.moveTo(outside);
    await tester.pumpAndSettle();
    expect(borderColor(tester), colors.border);
  });
}
