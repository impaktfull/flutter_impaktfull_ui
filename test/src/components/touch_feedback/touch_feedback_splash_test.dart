// Runs on the Dart VM and in Chrome (tool/test_web.sh).

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../../util/test_util.dart';

Future<InteractiveInkFeatureFactory?> _splashFactory(
  WidgetTester tester,
  TargetPlatform platform, {
  Color? splash,
}) async {
  debugDefaultTargetPlatformOverride = platform;
  try {
    await pumpComponent(
      tester,
      ImpaktfullUiTouchFeedback(
        onTap: () {},
        theme: splash == null
            ? null
            : ImpaktfullUiTouchFeedbackTheme(
                colors: ImpaktfullUiTouchFeedbackColorTheme(splash: splash),
              ),
        child: const SizedBox(width: 40, height: 40),
      ),
    );
    return tester.widget<InkWell>(find.byType(InkWell)).splashFactory;
  } finally {
    debugDefaultTargetPlatformOverride = null;
  }
}

void main() {
  testWidgets('the default theme has no splash, also on android',
      (tester) async {
    // The overlay and the press scale are the feedback of a press.
    expect(
      await _splashFactory(tester, TargetPlatform.android),
      NoSplash.splashFactory,
    );
  });

  testWidgets('a splash color uses InkSparkle on android, except on the web',
      (tester) async {
    // InkSparkle loads a fragment shader, which the web does not support
    // reliably (ThemeData makes the same choice)
    expect(
      await _splashFactory(
        tester,
        TargetPlatform.android,
        splash: const Color(0x1F000000),
      ),
      kIsWeb ? InkRipple.splashFactory : InkSparkle.splashFactory,
    );
  });

  testWidgets('other platforms never splash', (tester) async {
    expect(
      await _splashFactory(
        tester,
        TargetPlatform.iOS,
        splash: const Color(0x1F000000),
      ),
      NoSplash.splashFactory,
    );
  });
}
