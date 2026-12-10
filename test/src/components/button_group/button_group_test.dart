import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

void main() {
  final taps = <String>[];

  setUp(taps.clear);

  Widget group() => Center(
        child: ImpaktfullUiButtonGroup(
          children: [
            for (final title in ['Day', 'Week', 'Month'])
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.secondary,
                title: title,
                onTap: () => taps.add(title),
              ),
            ImpaktfullUiIconButton(
              asset: const ImpaktfullUiAsset.icon(Icons.more_horiz),
              tooltip: 'More',
              onTap: () => taps.add('More'),
            ),
          ],
        ),
      );

  BorderRadiusGeometry buttonRadius(WidgetTester tester, String title) =>
      ImpaktfullUiButtonTheme.of(tester.element(find.text(title)))
          .dimens
          .borderRadius;

  testWidgets('every button keeps its onTap', (tester) async {
    await pumpAccessibilityApp(tester, group());
    await tester.tap(find.text('Week'));
    await tester.tap(find.byTooltip('More'));
    expect(taps, ['Week', 'More']);
  });

  testWidgets('only the outer corners of the first and last button are round',
      (tester) async {
    await pumpAccessibilityApp(tester, group());
    final radius = ImpaktfullUiTheme.getDefault()
        .components
        .buttonGroup
        .dimens
        .borderRadius
        .resolve(TextDirection.ltr);
    final first = buttonRadius(tester, 'Day').resolve(TextDirection.ltr);
    expect(first.topLeft, radius.topLeft);
    expect(first.bottomLeft, radius.bottomLeft);
    expect(first.topRight, Radius.zero);
    expect(first.bottomRight, Radius.zero);

    expect(buttonRadius(tester, 'Week').resolve(TextDirection.ltr),
        BorderRadius.zero);

    final iconButtonTheme = ImpaktfullUiIconButtonTheme.of(
      tester.element(find.byType(ImpaktfullUiAssetWidget).last),
    );
    final last = iconButtonTheme.dimens.borderRadius.resolve(TextDirection.ltr);
    expect(last.topLeft, Radius.zero);
    expect(last.topRight, radius.topRight);
    expect(last.bottomRight, radius.bottomRight);
  });

  testWidgets('right-to-left: the first button is round on the right',
      (tester) async {
    await pumpAccessibilityApp(
      tester,
      group(),
      textDirection: TextDirection.rtl,
    );
    expect(
      tester.getCenter(find.text('Day')).dx,
      greaterThan(tester.getCenter(find.text('Week')).dx),
    );
    final first = buttonRadius(tester, 'Day').resolve(TextDirection.rtl);
    expect(first.topLeft, Radius.zero);
    expect(first.topRight, isNot(Radius.zero));
  });

  testWidgets('the buttons lose their own border, shadow and raised effect',
      (tester) async {
    await pumpAccessibilityApp(tester, group());
    final buttonTheme =
        ImpaktfullUiButtonTheme.of(tester.element(find.text('Day')));
    expect(buttonTheme.colors.secondaryBorder, Colors.transparent);
    expect(buttonTheme.config.isRaised, isFalse);
    expect(buttonTheme.shadows?.secondary ?? const [], isEmpty);
  });

  testWidgets('the buttons outside of the group keep the theme of the app',
      (tester) async {
    await pumpAccessibilityApp(
      tester,
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          group(),
          ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.secondary,
            title: 'Alone',
            onTap: () {},
          ),
        ],
      ),
    );
    expect(
      buttonRadius(tester, 'Alone'),
      ImpaktfullUiTheme.getDefault().components.button.dimens.borderRadius,
    );
  });

  testWidgets('every button is focusable with tab and activated with enter',
      (tester) async {
    await pumpAccessibilityApp(tester, group());
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(taps, ['Week']);
  });

  testWidgets('every button is a button of its own for screen readers',
      (tester) async {
    final handle = tester.ensureSemantics();
    await pumpAccessibilityApp(tester, group());
    for (final title in ['Day', 'Week', 'Month']) {
      final node = find.semantics.byLabel(title).evaluate().single;
      expect(node.flagsCollection.isButton, isTrue);
    }
    handle.dispose();
  });
}
