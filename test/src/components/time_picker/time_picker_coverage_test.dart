import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

void main() {
  testWidgets('a new use24HourFormat shows the hour in the new format',
      (tester) async {
    final use24HourFormat = ValueNotifier(true);
    await pumpAndSettleComponent(
      tester,
      ValueListenableBuilder<bool>(
        valueListenable: use24HourFormat,
        builder: (context, current, child) => ImpaktfullUiTimePicker(
          value: const TimeOfDay(hour: 14, minute: 30),
          use24HourFormat: current,
          onChanged: (_) {},
        ),
      ),
    );
    String hours() => tester
        .widget<EditableText>(find.byType(EditableText).first)
        .controller
        .text;
    expect(hours(), '14');

    use24HourFormat.value = false;
    await tester.pumpAndSettle();
    expect(hours(), '2');
  });
}
