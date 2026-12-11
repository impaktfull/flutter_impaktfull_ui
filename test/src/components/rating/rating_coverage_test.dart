import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

void main() {
  testWidgets('a horizontal drag over the stars changes the rating',
      (tester) async {
    final changes = <double>[];
    final value = ValueNotifier<double>(1);
    await pumpAndSettleComponent(
      tester,
      Center(
        child: ValueListenableBuilder<double>(
          valueListenable: value,
          builder: (context, current, child) => ImpaktfullUiRating(
            value: current,
            onChanged: (newValue) {
              changes.add(newValue);
              value.value = newValue;
            },
          ),
        ),
      ),
    );
    final rect = tester.getRect(find.byType(ImpaktfullUiRating));
    final gesture =
        await tester.startGesture(rect.centerLeft + const Offset(2, 0));
    await gesture.moveTo(rect.center);
    await gesture.moveTo(rect.centerRight - const Offset(2, 0));
    await gesture.up();
    await tester.pumpAndSettle();
    expect(changes, isNotEmpty);
    expect(value.value, 5);
  });
}
