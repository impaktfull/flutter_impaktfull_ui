import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/button/raised_button.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

const _raisedColors = ImpaktfullUiRaisedButtonColorTheme(
  primary: Color(0xFF000001),
  secondary: Color(0xFF000002),
  destructive: Color(0xFF000003),
  destructiveSecondary: Color(0xFF000004),
);

ImpaktfullUiButtonTheme _raisedTheme({
  double elevation = 4,
  Duration raisedPress = const Duration(milliseconds: 25),
  ImpaktfullUiRaisedButtonColorTheme raisedBackground = _raisedColors,
}) {
  final theme = ImpaktfullUiTheme.getDefault().components.button;
  return theme.copyWith(
    colors: theme.colors.copyWith(raisedBackground: raisedBackground),
    config: ImpaktfullUiButtonConfig(isRaised: true, elevation: elevation),
    durations: theme.durations.copyWith(raisedPress: raisedPress),
  );
}

Finder _inRaisedButton(Finder matching) => find.descendant(
      of: find.byType(ImpaktfullUiRaisedButton),
      matching: matching,
    );

/// The background below a raised button, in the colour of its type.
Color? _raisedBackground(WidgetTester tester) {
  final containers = tester.widgetList<Container>(
    _inRaisedButton(find.byType(Container)),
  );
  for (final container in containers) {
    final decoration = container.decoration;
    if (decoration is BoxDecoration && decoration.color != null) {
      return decoration.color;
    }
  }
  return null;
}

/// The vertical offsets of the translations of the raised button: the lift
/// of the button and the press animation.
List<double> _translations(WidgetTester tester) => tester
    .widgetList<Transform>(_inRaisedButton(find.byType(Transform)))
    .map((transform) => transform.transform.getTranslation().y)
    .toList();

void main() {
  group('the raised background follows the type of the button', () {
    const expected = <ImpaktfullUiButtonType, Color?>{
      ImpaktfullUiButtonType.primary: Color(0xFF000001),
      ImpaktfullUiButtonType.secondary: Color(0xFF000002),
      ImpaktfullUiButtonType.secondaryGrey: Color(0xFF000002),
      ImpaktfullUiButtonType.destructivePrimary: Color(0xFF000003),
      ImpaktfullUiButtonType.destructiveSecondary: Color(0xFF000004),
    };
    for (final type in ImpaktfullUiButtonType.values) {
      testWidgets(type.name, (tester) async {
        var taps = 0;
        await pumpAndSettleComponent(
          tester,
          Center(
            child: ImpaktfullUiButton(
              type: type,
              title: 'Save',
              theme: _raisedTheme(),
              onTap: () => taps++,
            ),
          ),
        );
        final color = expected[type];
        if (color == null) {
          // A tertiary or a link button is never raised.
          expect(_inRaisedButton(find.byType(Visibility)), findsNothing);
        } else {
          expect(_inRaisedButton(find.byType(Visibility)), findsOneWidget);
          expect(_raisedBackground(tester), color);
        }
        await tester.tap(find.text('Save'));
        await tester.pumpAndSettle();
        expect(taps, 1);
      });
    }
  });

  testWidgets('a type without a raised colour is not raised', (tester) async {
    var taps = 0;
    await pumpAndSettleComponent(
      tester,
      Center(
        child: ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.primary,
          title: 'Save',
          theme: _raisedTheme(
            raisedBackground: const ImpaktfullUiRaisedButtonColorTheme(
              primary: null,
              secondary: Color(0xFF000002),
              destructive: null,
              destructiveSecondary: null,
            ),
          ),
          onTap: () => taps++,
        ),
      ),
    );
    expect(_inRaisedButton(find.byType(Visibility)), findsNothing);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(taps, 1);
  });

  testWidgets('a new elevation and press duration of the theme are used',
      (tester) async {
    Widget build(ImpaktfullUiButtonTheme theme) => Center(
          child: ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.primary,
            title: 'Save',
            theme: theme,
            onTap: () {},
          ),
        );
    await pumpAndSettleComponent(tester, build(_raisedTheme()));
    expect(_translations(tester), [-4, 0]);

    await pumpAndSettleComponent(
      tester,
      build(_raisedTheme(
        elevation: 8,
        raisedPress: const Duration(milliseconds: 200),
      )),
    );
    expect(_translations(tester), [-8, 0]);

    final gesture = await tester.startGesture(
      tester.getCenter(find.text('Save')),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    // Halfway the press of 200ms: the button moved half of its elevation.
    final halfway = _translations(tester).last;
    expect(halfway, greaterThan(0));
    expect(halfway, lessThan(8));

    await tester.pump(const Duration(milliseconds: 100));
    expect(_translations(tester).last, 8);
    await gesture.up();
    await tester.pumpAndSettle();
    expect(_translations(tester).last, 0);
  });
}
