import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

void main() {
  BoxDecoration? foregroundOf(WidgetTester tester) => tester
      .widget<Container>(find.descendant(
        of: find.byType(ImpaktfullUiContainer).last,
        matching: find.byType(Container),
      ))
      .foregroundDecoration as BoxDecoration?;

  const radius = BorderRadius.all(Radius.circular(8));

  testWidgets(
      'a directional border with different widths in one colour keeps its '
      'rounded corners', (tester) async {
    await pumpAndSettleComponent(
      tester,
      const Center(
        child: ImpaktfullUiContainer(
          width: 100,
          height: 50,
          borderRadius: radius,
          border: BorderDirectional(
            top: BorderSide(color: Colors.red),
            start: BorderSide(color: Colors.red, width: 4),
          ),
          child: SizedBox(),
        ),
      ),
    );
    final decoration = foregroundOf(tester)!;
    expect(decoration.border, isA<BorderDirectional>());
    expect(decoration.borderRadius, radius);
  });

  testWidgets('a directional border with different colours gets square corners',
      (tester) async {
    await pumpAndSettleComponent(
      tester,
      const Center(
        child: ImpaktfullUiContainer(
          width: 100,
          height: 50,
          borderRadius: radius,
          border: BorderDirectional(
            top: BorderSide(color: Colors.red),
            end: BorderSide(color: Colors.blue),
          ),
          child: SizedBox(),
        ),
      ),
    );
    expect(foregroundOf(tester)!.borderRadius, isNull);
  });
}
