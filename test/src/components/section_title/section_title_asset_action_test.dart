import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';
import '../_data_display_test_helpers.dart';

void main() {
  testWidgets('an asset as action uses the margin of icon button actions',
      (tester) async {
    final theme = ImpaktfullUiTheme.getDefault().components.sectionTitle;
    await pumpAndSettleComponent(
      tester,
      ImpaktfullUiSectionTitle(
        title: 'Title',
        actions: [ImpaktfullUiAssetWidget(asset: testIcon)],
      ),
    );
    expect(findAsset(testIcon), findsOneWidget);
    expect(
      find.byWidgetPredicate((widget) =>
          widget is Padding &&
          widget.padding == theme.dimens.marginWithIconButtonActions),
      findsOneWidget,
    );
  });
}
