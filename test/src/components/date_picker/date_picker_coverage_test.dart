import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/date_picker/util/date_picker_bounds.dart';
import 'package:impaktfull_ui/src/components/date_picker/widgets/date_picker_cell.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

void main() {
  testWidgets(
      'a theme without cellDisabled draws a disabled day like an inactive one',
      (tester) async {
    final base = ImpaktfullUiTheme.getDefault().components.datePicker;
    final textStyles = base.textStyles;
    final theme = base.copyWith(
      textStyles: ImpaktfullUiDatePickerTextStyleTheme(
        headerTitle: textStyles.headerTitle,
        weekday: textStyles.weekday,
        cellInActive: textStyles.cellInActive,
        cell: textStyles.cell,
        cellSelected: textStyles.cellSelected,
      ),
    );
    await pumpAndSettleComponent(
      tester,
      ImpaktfullUiDatePicker(
        selectedDate: DateTime(2023, 7, 20),
        firstDate: DateTime(2023, 7, 10),
        onDateChanged: (_) {},
        theme: theme,
      ),
    );
    final disabledCell = find.byWidgetPredicate(
      (widget) =>
          widget is ImpaktfullUiDatePickerCell &&
          widget.value == '5' &&
          widget.active,
    );
    expect(
      tester.widget<ImpaktfullUiDatePickerCell>(disabledCell).isDisabled,
      isTrue,
    );
    final text = tester.widget<Text>(
      find.descendant(of: disabledCell, matching: find.text('5')),
    );
    expect(text.style, textStyles.cellInActive);
  });

  group('ImpaktfullUiDatePickerBounds', () {
    test('bounds with the same dates are equal', () {
      final a = ImpaktfullUiDatePickerBounds(
        firstDate: DateTime(2024, 1, 1),
        lastDate: DateTime(2024, 12, 31),
      );
      final b = ImpaktfullUiDatePickerBounds(
        firstDate: DateTime(2024, 1, 1),
        lastDate: DateTime(2024, 12, 31),
      );
      expect(a, b);
      expect(a.hashCode, b.hashCode);
    });

    test('bounds with other dates are not equal', () {
      final a = ImpaktfullUiDatePickerBounds(firstDate: DateTime(2024, 1, 1));
      expect(
        a,
        isNot(ImpaktfullUiDatePickerBounds(
          firstDate: DateTime(2024, 1, 1),
          lastDate: DateTime(2025, 1, 1),
        )),
      );
      expect(
        a,
        isNot(ImpaktfullUiDatePickerBounds(firstDate: DateTime(2024, 1, 2))),
      );
      expect(a, isNot(ImpaktfullUiDatePickerBounds.unbounded));
      expect(a, isNot(DateTime(2024, 1, 1)));
    });
  });
}
