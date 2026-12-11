import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

void main() {
  testWidgets('an icon button in a group loses the border of its theme',
      (tester) async {
    final appTheme = ImpaktfullUiTheme.getDefault();
    final iconButton = appTheme.components.iconButton;
    final theme = appTheme.copyWith(
      components: appTheme.components.copyWith(
        iconButton: iconButton.copyWith(
          colors: iconButton.colors.copyWith(border: Colors.red),
        ),
      ),
    );
    await pumpAccessibilityApp(
      tester,
      Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ImpaktfullUiButtonGroup(
              children: [
                ImpaktfullUiButton(
                  type: ImpaktfullUiButtonType.secondary,
                  title: 'Day',
                  onTap: () {},
                ),
                ImpaktfullUiIconButton(
                  asset: const ImpaktfullUiAsset.icon(Icons.more_horiz),
                  tooltip: 'Grouped',
                  onTap: () {},
                ),
              ],
            ),
            ImpaktfullUiIconButton(
              asset: const ImpaktfullUiAsset.icon(Icons.add),
              tooltip: 'Alone',
              onTap: () {},
            ),
          ],
        ),
      ),
      theme: theme,
    );
    Color? borderOf(IconData icon) => ImpaktfullUiIconButtonTheme.of(
          tester.element(find.byIcon(icon)),
        ).colors.border;
    expect(borderOf(Icons.more_horiz), Colors.transparent);
    expect(borderOf(Icons.add), Colors.red);
  });
}
