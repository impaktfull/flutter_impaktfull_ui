import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../../util/test_util.dart';

void main() {
  testWidgets('an onAsyncTap that fails stops loading and reports the error',
      (tester) async {
    final completer = Completer<void>();
    var taps = 0;
    await pumpAndSettleComponent(
      tester,
      ImpaktfullUiListItem(
        title: 'Title',
        onAsyncTap: () async {
          taps++;
          await completer.future;
          throw StateError('failed');
        },
      ),
    );
    final errors = <Object>[];
    // The error is rethrown to the zone of the tap, like an error of an
    // onTap: the tap is called in a zone that collects it.
    final onTap = tester
        .widget<ImpaktfullUiTouchFeedback>(
            find.byType(ImpaktfullUiTouchFeedback))
        .onTap!;
    runZonedGuarded(onTap, (error, stackTrace) => errors.add(error));
    await tester.pump();
    expect(find.byType(ImpaktfullUiLoadingIndicator), findsOneWidget);

    completer.complete();
    await tester.pumpAndSettle();
    expect(errors, [isA<StateError>()]);
    expect(find.byType(ImpaktfullUiLoadingIndicator), findsNothing);

    // It can be tapped again.
    runZonedGuarded(onTap, (error, stackTrace) => errors.add(error));
    await tester.pumpAndSettle();
    expect(taps, 2);
    expect(errors, hasLength(2));
  });
}
