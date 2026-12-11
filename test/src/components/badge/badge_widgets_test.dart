import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

void main() {
  final badgeTheme = ImpaktfullUiTheme.getDefault().components.badge;

  testWidgets('a trailing icon gets the size and the colour of the badge',
      (tester) async {
    await pumpAndSettleComponent(
      tester,
      const Center(
        child: ImpaktfullUiBadge(
          type: ImpaktfullUiBadgeType.primary,
          title: 'Badge',
          trailing: Icon(Icons.close, size: 99, color: Colors.red),
        ),
      ),
    );
    final icon = tester.widget<Icon>(find.byIcon(Icons.close));
    final sizeDimens = badgeTheme.dimens.sizes.bySize(
      ImpaktfullUiBadgeSize.small,
    );
    expect(icon.size, sizeDimens.widgetSize);
    expect(icon.color, isNot(Colors.red));
    expect(
      tester.getCenter(find.byIcon(Icons.close)).dx,
      greaterThan(tester.getCenter(find.text('Badge')).dx),
    );
  });

  testWidgets('a custom badge widget is shown as it is', (tester) async {
    final key = GlobalKey();
    await pumpAndSettleComponent(
      tester,
      Center(
        child: ImpaktfullUiBadge(
          type: ImpaktfullUiBadgeType.primary,
          title: 'Badge',
          trailing: ImpaktfullUiCustomBadgeWidget(
            child: SizedBox(key: key, width: 40, height: 10),
          ),
        ),
      ),
    );
    // Not constrained to the widget size of the badge.
    expect(tester.getSize(find.byKey(key)), const Size(40, 10));
  });
}
