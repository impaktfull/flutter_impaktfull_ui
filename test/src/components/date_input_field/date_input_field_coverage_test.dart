import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

void main() {
  testWidgets('leadingBuilder is shown before the date', (tester) async {
    await pumpAndSettleComponent(
      tester,
      Center(
        child: SizedBox(
          width: 300,
          child: ImpaktfullUiDateInputField(
            value: DateTime(2024, 1, 1),
            leadingBuilder: (context) => const Text('Leading'),
            onChanged: (_) {},
          ),
        ),
      ),
    );
    expect(find.text('Leading'), findsOneWidget);
    expect(
      tester.getCenter(find.text('Leading')).dx,
      lessThan(tester.getCenter(find.byType(ImpaktfullUiDateInputField)).dx),
    );
  });
}
