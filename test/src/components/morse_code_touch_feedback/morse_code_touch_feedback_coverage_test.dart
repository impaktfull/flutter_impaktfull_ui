import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

const _child = SizedBox(width: 100, height: 100, child: Text('Child'));

void main() {
  testWidgets(
      'a cancelled press is not a dot and keeps the taps for another second',
      (tester) async {
    // i = ..
    var calls = 0;
    await pumpAndSettleComponent(
      tester,
      Center(
        child: ImpaktfullUiMorseCodeTouchFeedback(
          text: 'i',
          shortDuration: const Duration(seconds: 1),
          onTap: () => calls++,
          child: _child,
        ),
      ),
    );
    final center =
        tester.getCenter(find.byType(ImpaktfullUiMorseCodeTouchFeedback));

    await tester.tapAt(center);
    await tester.pump(const Duration(milliseconds: 500));

    // A press that moves away is cancelled.
    final gesture = await tester.startGesture(center);
    await gesture.moveBy(const Offset(0, 300));
    await gesture.up();
    await tester.pump(const Duration(milliseconds: 700));
    expect(calls, 0);

    // 1.2 seconds after the first dot: the cancel restarted the wait.
    await tester.tapAt(center);
    await tester.pump();
    expect(calls, 1);
    await tester.pump(const Duration(seconds: 1));
  });
}
