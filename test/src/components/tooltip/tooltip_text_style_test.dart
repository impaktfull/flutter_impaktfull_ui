import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

/// Shows a tooltip whose theme has no text style, in a Material theme for
/// [platform] and [brightness], and returns the style of its text.
Future<TextStyle> _textStyle(
  WidgetTester tester, {
  required TargetPlatform platform,
  required Brightness brightness,
}) async {
  final theme = ImpaktfullUiTheme.getDefault().components.tooltip;
  await pumpAndSettleComponent(
    tester,
    Center(
      child: Theme(
        data: ThemeData(platform: platform, brightness: brightness),
        child: ImpaktfullUiTooltip(
          message: 'Message',
          theme: theme.copyWith(
            textStyles: const ImpaktfullUiTooltipTextStyleTheme(),
          ),
          child: const Text('Target'),
        ),
      ),
    ),
  );
  tester.state<RawTooltipState>(find.byType(RawTooltip)).ensureTooltipVisible();
  await tester.pumpAndSettle();
  return tester.widget<Text>(find.text('Message')).style!;
}

void main() {
  testWidgets(
      'without a text style it uses the one of a Material tooltip on a phone',
      (tester) async {
    final style = await _textStyle(
      tester,
      platform: TargetPlatform.iOS,
      brightness: Brightness.light,
    );
    expect(style.color, Colors.white);
    expect(style.fontSize, 14);
  });

  testWidgets(
      'without a text style it uses the one of a Material tooltip on a '
      'desktop in dark', (tester) async {
    final style = await _textStyle(
      tester,
      platform: TargetPlatform.macOS,
      brightness: Brightness.dark,
    );
    expect(style.color, Colors.black);
    expect(style.fontSize, 12);
  });

  testWidgets('a text style of the Material tooltip theme comes next',
      (tester) async {
    final theme = ImpaktfullUiTheme.getDefault().components.tooltip;
    await pumpAndSettleComponent(
      tester,
      Center(
        child: TooltipTheme(
          data: const TooltipThemeData(
            textStyle: TextStyle(fontSize: 20, color: Colors.green),
          ),
          child: ImpaktfullUiTooltip(
            message: 'Message',
            theme: theme.copyWith(
              textStyles: const ImpaktfullUiTooltipTextStyleTheme(),
            ),
            child: const Text('Target'),
          ),
        ),
      ),
    );
    tester
        .state<RawTooltipState>(find.byType(RawTooltip))
        .ensureTooltipVisible();
    await tester.pumpAndSettle();
    final style = tester.widget<Text>(find.text('Message')).style!;
    expect(style.fontSize, 20);
    expect(style.color, Colors.green);
  });
}
