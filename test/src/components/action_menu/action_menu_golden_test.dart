import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/golden_test_util.dart';
import '../../../util/golden_test_variant.dart';
import '../_inputs_test_helpers.dart';

/// The menu renders in the overlay of the app: every case has room for it
/// below its button, and is opened before the golden is taken.
void main() {
  setUp(() => setupComponentTest());

  List<ImpaktfullUiMenuEntry> items(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return [
      ImpaktfullUiMenuItem(
        title: 'Edit',
        leading: theme.assets.icons.edit,
        onTap: () {},
      ),
      ImpaktfullUiMenuItem(
        title: 'Duplicate',
        leading: theme.assets.icons.copy,
        onTap: () {},
      ),
      const ImpaktfullUiMenuDivider(),
      ImpaktfullUiMenuItem(
        title: 'Delete',
        leading: theme.assets.icons.delete,
        isDestructive: true,
        onTap: () {},
      ),
    ];
  }

  runComponentTest(
    fileName: 'impaktfull_ui_action_menu',
    columns: 2,
    pumpBeforeTest: (tester) async {
      await tester.pumpAndSettle();
      for (final button in [
        ...find.byType(ImpaktfullUiIconButton).evaluate(),
        ...find.byType(ImpaktfullUiButton).evaluate(),
      ]) {
        await tester.tap(find.byWidget(button.widget));
        await tester.pumpAndSettle();
      }
    },
    goldenTests: () => [
      GoldenTest(
        child: goldenOverlay(
          Align(
            alignment: AlignmentDirectional.topEnd,
            child: Builder(
              builder: (context) => ImpaktfullUiActionMenu(
                items: items(context),
              ),
            ),
          ),
          height: 220,
        ),
      ),
      GoldenTest(
        child: goldenOverlay(
          Align(
            alignment: AlignmentDirectional.topStart,
            child: Builder(
              builder: (context) => ImpaktfullUiActionMenu(
                items: items(context),
                alignment: ImpaktfullUiPopoverAlignment.start,
                buttonBuilder: (context, controller) => ImpaktfullUiButton(
                  type: ImpaktfullUiButtonType.secondaryGrey,
                  title: 'Actions',
                  trailingAsset:
                      ImpaktfullUiTheme.of(context).assets.icons.chevronDown,
                  onTap: controller.toggle,
                ),
              ),
            ),
          ),
          height: 220,
        ),
      ),
    ],
  );
}
