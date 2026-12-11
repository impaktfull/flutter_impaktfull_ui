import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final isDark in [true, false]) {
    testWidgets('custom with isDark $isDark', (tester) async {
      await tester.pumpWidget(
        ImpaktfullUiStatusBar.custom(
          isDark: isDark,
          child: const SizedBox(),
        ),
      );
      final region = tester.widget<AnnotatedRegion<SystemUiOverlayStyle>>(
        find.byType(AnnotatedRegion<SystemUiOverlayStyle>),
      );
      final expected =
          isDark ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light;
      expect(
        region.value.statusBarIconBrightness,
        expected.statusBarIconBrightness,
      );
    });
  }
}
