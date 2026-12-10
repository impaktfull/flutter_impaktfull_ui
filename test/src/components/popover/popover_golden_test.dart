import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/golden_test_util.dart';
import '../../../util/golden_test_variant.dart';
import '../_inputs_test_helpers.dart';

/// The popover renders in the overlay of the app: every case has room for it
/// below its target, and is opened before the golden is taken.
void main() {
  setUp(() => setupComponentTest());

  Widget popover({
    required String title,
    ImpaktfullUiPopoverAlignment alignment = ImpaktfullUiPopoverAlignment.start,
    TextDirection textDirection = TextDirection.ltr,
  }) =>
      goldenOverlay(
        Directionality(
          textDirection: textDirection,
          child: Align(
            alignment: switch (alignment) {
              ImpaktfullUiPopoverAlignment.start =>
                AlignmentDirectional.topStart,
              ImpaktfullUiPopoverAlignment.center => Alignment.topCenter,
              ImpaktfullUiPopoverAlignment.end => AlignmentDirectional.topEnd,
            },
            child: ImpaktfullUiPopover(
              alignment: alignment,
              targetBuilder: (context, controller) => ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.secondaryGrey,
                title: title,
                onTap: controller.toggle,
              ),
              builder: (context) => SizedBox(
                width: 200,
                child: Builder(
                  builder: (context) {
                    final theme = ImpaktfullUiTheme.of(context);
                    return ImpaktfullUiAutoLayout.vertical(
                      spacing: 4,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Filters',
                          style: theme.textStyles.onCard.text.small.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'Only show the projects that changed this week.',
                          style: theme.textStyles.onCardSecondary.text.small,
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
        height: 190,
      );

  runComponentTest(
    fileName: 'impaktfull_ui_popover',
    columns: 2,
    pumpBeforeTest: (tester) async {
      await tester.pumpAndSettle();
      for (final button
          in find.byType(ImpaktfullUiButton).evaluate().toList()) {
        await tester.tap(find.byWidget(button.widget));
        await tester.pumpAndSettle();
      }
    },
    goldenTests: () => [
      GoldenTest(child: popover(title: 'Start')),
      GoldenTest(
        child: popover(
          title: 'Center',
          alignment: ImpaktfullUiPopoverAlignment.center,
        ),
      ),
      GoldenTest(
        child: popover(
          title: 'End',
          alignment: ImpaktfullUiPopoverAlignment.end,
        ),
      ),
      GoldenTest(
        child: popover(
          title: 'Start (right-to-left)',
          textDirection: TextDirection.rtl,
        ),
      ),
    ],
  );
}
