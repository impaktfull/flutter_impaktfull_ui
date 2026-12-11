import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../../util/test_util.dart';

void main() {
  testWidgets('removing the current page moves to the last page left',
      (tester) async {
    const pages = [
      ImpaktfullUiIntroductionPage(title: 'Page 1'),
      ImpaktfullUiIntroductionPage(title: 'Page 2'),
      ImpaktfullUiIntroductionPage(title: 'Page 3'),
    ];
    Widget introduction(List<ImpaktfullUiIntroductionPage> pages) =>
        ImpaktfullUiIntroduction(
          pages: pages,
          initialIndex: 2,
          onDone: () {},
          onSkip: () {},
        );

    await pumpAndSettleComponent(tester, introduction(pages));
    expect(find.text('Page 3'), findsOneWidget);
    expect(find.text('Done'), findsOneWidget);

    await pumpAndSettleComponent(tester, introduction(pages.sublist(0, 2)));
    expect(tester.takeException(), isNull);
    expect(find.text('Page 2'), findsOneWidget);
    // Page 2 is the last page now.
    expect(find.text('Done'), findsOneWidget);
    expect(find.text('Skip'), findsNothing);
  });
}
