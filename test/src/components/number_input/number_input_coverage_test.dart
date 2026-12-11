import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

void main() {
  String shownText(WidgetTester tester) =>
      tester.widget<TextField>(find.byType(TextField)).controller!.text;

  /// Pumps a controlled number input, the value is stored in [value].
  Future<List<T>> pumpNumberInput<T extends num>(
    WidgetTester tester,
    ValueNotifier<T> value, {
    T? min,
    T? max,
  }) async {
    final changes = <T>[];
    await pumpAndSettleComponent(
      tester,
      ValueListenableBuilder<T>(
        valueListenable: value,
        builder: (context, current, child) => ImpaktfullUiNumberInput<T>(
          value: current,
          min: min,
          max: max,
          onChanged: (newValue) {
            changes.add(newValue);
            value.value = newValue;
          },
        ),
      ),
    );
    return changes;
  }

  group('without a step', () {
    testWidgets('a double steps by 1.0', (tester) async {
      final value = ValueNotifier<double>(1.5);
      await pumpNumberInput(tester, value);
      await tester.tap(find.byType(ImpaktfullUiButton).last);
      await tester.pumpAndSettle();
      expect(value.value, 2.5);
      await tester.tap(find.byType(ImpaktfullUiButton).first);
      await tester.pumpAndSettle();
      expect(value.value, 1.5);
    });

    testWidgets('a num steps by 1.0', (tester) async {
      final value = ValueNotifier<num>(2);
      await pumpNumberInput<num>(tester, value);
      await tester.tap(find.byType(ImpaktfullUiButton).last);
      await tester.pumpAndSettle();
      expect(value.value, 3.0);
    });
  });

  group('typing a double', () {
    testWidgets('a letter is not accepted', (tester) async {
      final value = ValueNotifier<double>(1.5);
      final changes = await pumpNumberInput(tester, value);
      await tester.enterText(find.byType(TextField), '1.5a');
      await tester.pumpAndSettle();
      expect(changes, isEmpty);
      expect(shownText(tester), '1.5');
    });

    testWidgets('a lone minus keeps the value until the field loses focus',
        (tester) async {
      final value = ValueNotifier<double>(1.5);
      final changes = await pumpNumberInput(tester, value);
      await tester.enterText(find.byType(TextField), '-');
      await tester.pumpAndSettle();
      expect(changes, [1.5]);
      expect(shownText(tester), '-');

      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
      expect(shownText(tester), '1.5');
    });

    testWidgets('a comma is a decimal separator', (tester) async {
      final value = ValueNotifier<double>(1.5);
      await pumpNumberInput(tester, value);
      await tester.enterText(find.byType(TextField), '2,25');
      await tester.pumpAndSettle();
      expect(value.value, 2.25);
    });

    testWidgets('a value outside min and max is clamped', (tester) async {
      final value = ValueNotifier<double>(1.5);
      final changes = await pumpNumberInput(tester, value, min: 0.5, max: 10.5);
      await tester.enterText(find.byType(TextField), '-3');
      await tester.pumpAndSettle();
      expect(changes.last, 0.5);
      await tester.enterText(find.byType(TextField), '20');
      await tester.pumpAndSettle();
      expect(changes.last, 10.5);

      // Leaving the field shows the clamped value.
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
      expect(shownText(tester), '10.5');
    });
  });
}
