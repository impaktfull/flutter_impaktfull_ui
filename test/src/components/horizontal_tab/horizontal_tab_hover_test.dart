import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../_core_test_helpers.dart';

void main() {
  testWidgets('the hovered title goes back when the pointer leaves the tab',
      (tester) async {
    const hoverColor = Color(0xFF4096FF);
    final base = ImpaktfullUiTheme.getDefault().components.horizontalTab;
    await pumpImpaktfullUiApp(
      tester,
      Material(
        child: Align(
          alignment: Alignment.topLeft,
          child: ImpaktfullUiHorizontalTab(
            title: 'One',
            isSelected: false,
            onTap: () {},
            theme: base.copyWith(
              textStyles: base.textStyles.copyWith(
                hovered: base.textStyles.unselected.copyWith(color: hoverColor),
              ),
            ),
          ),
        ),
      ),
    );
    Color? titleColor() => tester.widget<Text>(find.text('One')).style?.color;
    final unhovered = titleColor();

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: const Offset(600, 600));
    await mouse.moveTo(tester.getCenter(find.text('One')));
    await tester.pumpAndSettle();
    expect(titleColor(), hoverColor);

    await mouse.moveTo(const Offset(600, 600));
    await tester.pumpAndSettle();
    expect(titleColor(), unhovered);
  });
}
