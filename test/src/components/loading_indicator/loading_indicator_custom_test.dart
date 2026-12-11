import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

void main() {
  testWidgets('custom shows the asset in the colour', (tester) async {
    final asset = ImpaktfullUiAsset.icon(Icons.hourglass_empty);
    await pumpComponent(
      tester,
      Center(
        child: ImpaktfullUiLoadingIndicator.custom(
          asset: asset,
          color: Colors.red,
        ),
      ),
    );
    final widget = tester.widget<ImpaktfullUiAssetWidget>(
      find.descendant(
        of: find.byType(ImpaktfullUiLoadingIndicator),
        matching: find.byType(ImpaktfullUiAssetWidget),
      ),
    );
    expect(widget.asset, asset);
    final filter = tester.widget<ColorFiltered>(find.byType(ColorFiltered));
    expect(
      filter.colorFilter,
      const ColorFilter.mode(Colors.red, BlendMode.srcATop),
    );
  });
}
