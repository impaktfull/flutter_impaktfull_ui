import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../../util/test_util.dart';

void main() {
  testWidgets('with reduce motion a new index jumps to its page',
      (tester) async {
    Widget carousel(int index) => Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: true),
            child: ImpaktfullUiCarousel(
              index: index,
              items: [for (var i = 0; i < 3; i++) Text('Page $i')],
            ),
          ),
        );
    await pumpAndSettleComponent(tester, carousel(0));
    expect(find.text('Page 0'), findsOneWidget);

    await pumpAndSettleComponent(tester, carousel(2));
    // No animation: the page is shown in the first frame.
    expect(tester.binding.hasScheduledFrame, isFalse);
    expect(find.text('Page 2'), findsOneWidget);
    expect(find.text('Page 0'), findsNothing);
  });
}
