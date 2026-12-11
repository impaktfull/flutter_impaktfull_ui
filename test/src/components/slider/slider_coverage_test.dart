import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

void main() {
  testWidgets('semanticFormatterCallback formats the values', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpAccessibilityApp(
      tester,
      Center(
        child: SizedBox(
          width: 400,
          child: ImpaktfullUiSlider(
            value: 40,
            min: 0,
            max: 100,
            semanticLabel: 'Volume',
            semanticFormatterCallback: (value) => '${value.round()}%',
            onChanged: (_) {},
          ),
        ),
      ),
    );
    final node = find.semantics.byLabel('Volume').evaluate().single;
    expect(node.value, '40%');
    expect(node.increasedValue, '50%');
    expect(node.decreasedValue, '30%');
    handle.dispose();
  });
}
