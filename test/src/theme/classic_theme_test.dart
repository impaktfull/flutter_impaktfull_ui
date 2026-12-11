// `getClassic()` and `getClassicDark()` are the default themes of 0.80: the
// base tokens of 0.80.1 and its interaction defaults. The look is proven
// pixel for pixel in `classic_theme_golden_test.dart`; this file checks the
// tokens, including the interactions a screenshot does not show.
// ignore_for_file: deprecated_member_use_from_same_package

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/press_scale/press_scale.dart';

/// What `ImpaktfullUiTheme.getDefault()` returned in 0.80.1.
ImpaktfullUiTheme _getDefaultOf0801() =>
    ImpaktfullUiDefaultTheme.withMinimalChanges(
      label: 'impaktfull Theme',
      primary: const Color(0xFF1A1A1A),
      accent: const Color(0xFF7d64f2),
      secondary: const Color(0xFF7d64f2),
      package: 'impaktfull_ui',
      fontFamilyDisplay: 'Ubuntu',
      fontFamilyText: 'Geologica',
    );

/// What `ImpaktfullUiTheme.getDefaultDark()` returned in 0.80.1.
ImpaktfullUiTheme _getDefaultDarkOf0801() =>
    ImpaktfullUiDefaultTheme.withMinimalChanges(
      label: 'impaktfull Dark Theme',
      brightness: Brightness.dark,
      primary: const Color(0xFFF5F5F5),
      textOnPrimary: const Color(0xFF1A1A1A),
      accent: const Color(0xFF7d64f2),
      secondary: const Color(0xFF7d64f2),
      package: 'impaktfull_ui',
      fontFamilyDisplay: 'Ubuntu',
      fontFamilyText: 'Geologica',
    );

/// [components] with the component themes that the classic theme changes
/// replaced by the ones of [base]: equal to `base.components` when the
/// classic theme changes nothing else.
ImpaktfullUiComponentsTheme _withoutInteractions(
  ImpaktfullUiComponentsTheme components,
  ImpaktfullUiComponentsTheme base,
) =>
    components.copyWith(
      touchFeedback: base.touchFeedback,
      button: base.button,
      dropdown: base.dropdown,
      modal: base.modal,
      commandMenu: base.commandMenu,
      tooltip: base.tooltip,
    );

void main() {
  for (final (name, classic, of0801) in [
    ('getClassic', ImpaktfullUiTheme.getClassic, _getDefaultOf0801),
    ('getClassicDark', ImpaktfullUiTheme.getClassicDark, _getDefaultDarkOf0801),
  ]) {
    group('$name has the base tokens of 0.80.1', () {
      test('every base token group', () {
        final theme = classic();
        final expected = of0801();
        expect(theme.brightness, expected.brightness);
        expect(theme.assets, expected.assets);
        expect(theme.colors, expected.colors);
        expect(theme.textStyles, expected.textStyles);
        expect(theme.dimens, expected.dimens);
        expect(theme.durations, expected.durations);
        expect(theme.shadows, expected.shadows);
      });

      test('every component theme apart from the interactions', () {
        final theme = classic();
        final expected = of0801().components;
        expect(_withoutInteractions(theme.components, expected), expected);
      });

      test('Ubuntu for display and Geologica for text', () {
        final textStyles = classic().textStyles.onCanvas;
        expect(textStyles.display.large.fontFamily, 'Ubuntu');
        expect(textStyles.display.small.fontFamily, 'Ubuntu');
        expect(textStyles.text.medium.fontFamily, 'Geologica');
        expect(textStyles.text.small.fontFamily, 'Geologica');
      });

      test('the text scale of 0.80.1', () {
        final textStyles = classic().textStyles.onCanvas;
        expect(
          [
            textStyles.text.extraLarge,
            textStyles.text.large,
            textStyles.text.medium,
            textStyles.text.small,
            textStyles.text.extraSmall,
          ].map((style) => style.fontSize),
          [20, 18, 16, 14, 12],
        );
        expect(
          [
            textStyles.display.extraLarge2,
            textStyles.display.extraLarge,
            textStyles.display.large,
            textStyles.display.medium,
            textStyles.display.small,
            textStyles.display.extraSmall,
          ].map((style) => style.fontSize),
          [72, 60, 48, 30, 24, 20],
        );
      });

      test('a radius of 8', () {
        final theme = classic();
        expect(theme.dimens.borderRadius, BorderRadius.circular(8));
        expect(
          theme.components.button.dimens.borderRadius,
          BorderRadius.circular(8),
        );
        expect(
          theme.components.card.dimens.borderRadius,
          BorderRadius.circular(8),
        );
      });

      test('the fonts can be changed', () {
        final theme = classic(fontFamilyDisplay: null, fontFamilyText: 'Inter');
        expect(theme.textStyles.onCanvas.display.large.fontFamily, isNull);
        expect(theme.textStyles.onCanvas.text.medium.fontFamily, 'Inter');
      });
    });

    group('$name restores the interactions of 0.80.1', () {
      test('the overlay colours of the Material ThemeData and no scale', () {
        final touchFeedback = classic().components.touchFeedback;
        expect(
            touchFeedback.colors, const ImpaktfullUiTouchFeedbackColorTheme());
        expect(
          touchFeedback.solidColors,
          const ImpaktfullUiTouchFeedbackColorTheme(),
        );
        expect(touchFeedback.motion.scale, 1);
        expect(touchFeedback.motion.surfaceScale, 1);
        // The default of an InkWell.
        expect(
          touchFeedback.motion.hoverDuration,
          const Duration(milliseconds: 50),
        );
      });

      test('no hover and pressed colours on a button', () {
        final colors = classic().components.button.colors;
        expect(colors.primaryHover, isNull);
        expect(colors.primaryPressed, isNull);
        expect(colors.secondaryHover, isNull);
        expect(colors.destructiveHover, isNull);
        expect(colors.destructivePressed, isNull);
        expect(colors.primary, of0801().components.button.colors.primary);
      });

      test('the dropdown fades, as long both ways', () {
        final dropdown = classic().components.dropdown;
        expect(dropdown.transition.scale, 1);
        expect(dropdown.transition.offset, Offset.zero);
        expect(dropdown.transition.curve, Curves.easeOut);
        expect(dropdown.transition.reverseCurve, Curves.easeIn);
        expect(dropdown.durations.overlayReverse, dropdown.durations.overlay);
        expect(
          dropdown.durations.overlay,
          of0801().components.dropdown.durations.overlay,
        );
      });

      test('the modal has the route transition of 0.80.1 in 150ms', () {
        final modal = classic().components.modal;
        expect(modal.transition, isNull);
        expect(modal.durations.transition, const Duration(milliseconds: 150));
        expect(
          modal.durations.transitionReverse,
          const Duration(milliseconds: 150),
        );
      });

      test('the command menu appears at once', () {
        final commandMenu = classic().components.commandMenu;
        expect(commandMenu.durations.transition, Duration.zero);
        expect(commandMenu.transition.scale, 1);
        expect(commandMenu.transition.offset, Offset.zero);
      });

      test('the tooltip fades like a Material Tooltip', () {
        final tooltip = classic().components.tooltip;
        expect(tooltip.transition.scale, 1);
        expect(tooltip.transition.offset, Offset.zero);
        expect(tooltip.transition.curve, Curves.fastOutSlowIn);
        expect(tooltip.transition.reverseCurve, Curves.fastOutSlowIn);
        expect(
          tooltip.durations.transition,
          const Duration(milliseconds: 150),
        );
        expect(
          tooltip.durations.transitionReverse,
          const Duration(milliseconds: 75),
        );
        expect(
            tooltip.durations.wait, of0801().components.tooltip.durations.wait);
      });
    });

    group('$name is a value', () {
      test('equal when built twice', () {
        expect(classic(), classic());
        expect(classic().hashCode, classic().hashCode);
      });

      test('not equal to the new default theme', () {
        expect(classic(), isNot(ImpaktfullUiTheme.getDefault()));
        expect(classic(), isNot(ImpaktfullUiTheme.getDefaultDark()));
        expect(classic(), isNot(of0801()));
      });

      test('copyWithBaseTokens without arguments keeps it equal', () {
        final theme = classic();
        expect(theme.copyWithBaseTokens(), theme);
        expect(theme.copyWithBaseTokens().hashCode, theme.hashCode);
      });
    });

    group('$name stays classic', () {
      test('copyWithBaseTokens keeps the interactions of 0.80.1', () {
        final theme = classic();
        final copy = theme.copyWithBaseTokens(
          colors: theme.colors.copyWith(accent: const Color(0xFF00A86B)),
        );
        // The new base token reaches the component themes.
        expect(copy.components.button.colors.primary, const Color(0xFF00A86B));
        // The interactions are still the ones of 0.80.1.
        expect(copy.components.touchFeedback, theme.components.touchFeedback);
        expect(copy.components.button.colors.primaryHover, isNull);
        expect(copy.components.modal.transition, isNull);
        expect(copy.components.dropdown.transition,
            theme.components.dropdown.transition);
        expect(copy.components.tooltip.transition,
            theme.components.tooltip.transition);
        expect(copy.components.commandMenu.durations.transition, Duration.zero);
        // And the rest is what 0.80.1 built from these base tokens.
        final expected = of0801().copyWithBaseTokens(colors: copy.colors);
        expect(
          _withoutInteractions(copy.components, expected.components),
          expected.components,
        );
      });

      test('copyWith keeps it classic for copyWithBaseTokens', () {
        final theme = classic().copyWith(label: 'My theme');
        final copy = theme.copyWithBaseTokens(
          durations: const ImpaktfullUiDurationTheme(
            short: Duration(milliseconds: 10),
            medium: Duration(milliseconds: 20),
            long: Duration(milliseconds: 30),
          ),
        );
        expect(copy.label, 'My theme');
        expect(copy.components.modal.transition, isNull);
        expect(copy.components.touchFeedback.motion.scale, 1);
      });
    });
  }

  testWidgets('a pressed button does not scale in the classic theme',
      (tester) async {
    await tester.pumpWidget(
      ImpaktfullUiApp(
        title: 'classic',
        showDebugFlag: false,
        impaktfullUiTheme: ImpaktfullUiTheme.getClassic(),
        home: Center(
          child: ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.primary,
            title: 'Save',
            onTap: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(ImpaktfullUiButton)),
    );
    await tester.pump(const Duration(milliseconds: 200));
    final scales = tester
        .widgetList<ScaleTransition>(find.descendant(
          of: find.byType(ImpaktfullUiPressScale),
          matching: find.byType(ScaleTransition),
        ))
        .map((transition) => transition.scale.value);
    expect(scales, everyElement(1));
    // The overlay colours of the Material ThemeData.
    final inkWell = tester.widget<InkWell>(find.descendant(
      of: find.byType(ImpaktfullUiButton),
      matching: find.byType(InkWell),
    ));
    expect(inkWell.hoverColor, isNull);
    expect(inkWell.highlightColor, isNull);
    expect(inkWell.splashColor, isNull);
    await gesture.up();
    await tester.pumpAndSettle();
  });

  test('a classic theme differs from a theme with the same tokens', () {
    final classic = ImpaktfullUiTheme.getClassic();
    final impaktfull = ImpaktfullUiTheme.getDefault();
    // Every value of the default theme, on the classic theme: only the
    // component tokens each theme lays over its base tokens still differ,
    // and copyWithBaseTokens would rebuild them differently.
    final classicWithDefaultTokens = classic.copyWith(
      label: impaktfull.label,
      assets: impaktfull.assets,
      brightness: impaktfull.brightness,
      colors: impaktfull.colors,
      textStyles: impaktfull.textStyles,
      dimens: impaktfull.dimens,
      durations: impaktfull.durations,
      shadows: impaktfull.shadows,
      components: impaktfull.components,
    );
    expect(classicWithDefaultTokens, isNot(impaktfull));
    expect(impaktfull, isNot(classicWithDefaultTokens));
    expect(
      classicWithDefaultTokens,
      classic.copyWith(
        label: impaktfull.label,
        assets: impaktfull.assets,
        brightness: impaktfull.brightness,
        colors: impaktfull.colors,
        textStyles: impaktfull.textStyles,
        dimens: impaktfull.dimens,
        durations: impaktfull.durations,
        shadows: impaktfull.shadows,
        components: impaktfull.components,
      ),
    );
  });
}
