import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../_overlays_test_helpers.dart';

void main() {
  testWidgets(
      'a tap on the sheet keeps it open, a tap above it closes it, also with '
      'a safe area', (tester) async {
    setOverlayTestViewSize(tester, const Size(400, 800));
    tester.view.padding = const FakeViewPadding(bottom: 60);
    addTearDown(tester.view.resetPadding);
    final context = await pumpOverlayApp(tester);
    var completed = false;
    unawaited(ImpaktfullUiBottomSheet.showSimple<void>(
      context: context,
      title: 'Sheet',
    ).then((_) => completed = true));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sheet'));
    await tester.pumpAndSettle();
    // The safe area below the content is part of the sheet.
    await tester.tapAt(const Offset(200, 800 - 10));
    await tester.pumpAndSettle();
    expect(find.text('Sheet'), findsOneWidget);
    expect(completed, isFalse);

    await tester.tapAt(const Offset(200, 20));
    await tester.pumpAndSettle();
    expect(find.text('Sheet'), findsNothing);
    expect(completed, isTrue);
  });
}
