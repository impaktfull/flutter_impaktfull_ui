import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

void main() {
  testWidgets('shows a met and an unmet requirement in their own style',
      (tester) async {
    final hasNumber = RegExp(r'\d').hasMatch('password1');
    final isLong = 'password1'.length >= 12;
    await pumpAndSettleComponent(
      tester,
      Center(
        child: SizedBox(
          width: 300,
          child: ImpaktfullUiPasswordStrengthIndicator(
            strengthIndicatorIndex: 1,
            strengthIndicators: const [Colors.red, Colors.orange, Colors.green],
            requirements: [
              ImpaktfullUiPasswordStrengthIndicatorRequirement(
                requirement: 'Contains a number',
                isMet: hasNumber,
              ),
              ImpaktfullUiPasswordStrengthIndicatorRequirement(
                requirement: 'At least 12 characters',
                isMet: isLong,
              ),
            ],
          ),
        ),
      ),
    );
    final theme =
        ImpaktfullUiTheme.getDefault().components.passwordStrengthIndicator;
    expect(
      tester.widget<Text>(find.text('Contains a number')).style,
      theme.textStyles.requirementIsMet,
    );
    expect(
      tester.widget<Text>(find.text('At least 12 characters')).style,
      theme.textStyles.requirement,
    );
  });
}
