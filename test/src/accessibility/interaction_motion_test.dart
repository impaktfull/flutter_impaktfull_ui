import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/press_scale/press_scale.dart';
import 'package:impaktfull_ui/src/components/overlay_transition/overlay_transition.dart';

import '_accessibility_test_helpers.dart';

/// The scale of the press feedback around [of].
double _pressScale(WidgetTester tester, Finder of) => tester
    .widget<ScaleTransition>(find
        .descendant(
          of: find
              .ancestor(of: of, matching: find.byType(ImpaktfullUiPressScale))
              .first,
          matching: find.byType(ScaleTransition),
        )
        .first)
    .scale
    .value;

/// The opacity and the scale of the overlay transition around [of].
({double opacity, double scale}) _overlay(WidgetTester tester, Finder of) {
  final transition = find
      .ancestor(of: of, matching: find.byType(ImpaktfullUiOverlayTransition))
      .first;
  final fade = tester.widget<FadeTransition>(find
      .descendant(of: transition, matching: find.byType(FadeTransition))
      .first);
  final scale = tester.widget<Transform>(
      find.descendant(of: transition, matching: find.byType(Transform)).at(1));
  return (
    opacity: fade.opacity.value,
    scale: scale.transform.entry(0, 0),
  );
}

ImpaktfullUiTheme _themeWithMotion(
    ImpaktfullUiTouchFeedbackMotionTheme motion) {
  final theme = ImpaktfullUiTheme.getDefault();
  return theme.copyWith(
    components: theme.components.copyWith(
      touchFeedback: theme.components.touchFeedback.copyWith(motion: motion),
    ),
  );
}

void main() {
  group('default state colors', () {
    test('the touch feedback has a hover and a pressed overlay', () {
      final theme = ImpaktfullUiTheme.getDefault();
      final colors = theme.components.touchFeedback.colors;
      expect(colors.hover, isNotNull);
      expect(colors.highlight, isNotNull);
      expect(colors.hover!.a, greaterThan(0));
      expect(colors.highlight!.a, greaterThan(0));
      expect(colors.splash!.a, 0);
      expect(theme.components.touchFeedback.solidColors.hover, isNotNull);
    });

    test('a solid button and an outlined button have hover colors', () {
      final buttonColors =
          ImpaktfullUiTheme.getDefault().components.button.colors;
      expect(buttonColors.primaryHover?.background, isNotNull);
      expect(
          buttonColors.primaryHover!.background, isNot(buttonColors.primary));
      expect(buttonColors.primaryPressed?.background, isNotNull);
      expect(buttonColors.destructiveHover?.background, isNotNull);
      expect(buttonColors.secondaryHover?.border, isNotNull);
    });

    test('a dark solid button gets lighter on hover, a light one white', () {
      final light = ImpaktfullUiDefaultTheme.withMinimalChanges(
        primary: const Color(0xFF060607),
        accent: const Color(0xFF060607),
        secondary: const Color(0xFF060607),
      ).components.button.colors;
      expect(
        HSLColor.fromColor(light.primaryHover!.background!).lightness,
        greaterThan(HSLColor.fromColor(light.primary).lightness),
      );
      final dark = ImpaktfullUiDefaultTheme.withMinimalChanges(
        primary: const Color(0xFFEDEDEF),
        accent: const Color(0xFFEDEDEF),
        secondary: const Color(0xFFEDEDEF),
      ).components.button.colors;
      expect(dark.primaryHover!.background, const Color(0xFFFFFFFF));
    });

    testWidgets('the InkWell gets the overlay and no splash on Android',
        (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      try {
        await pumpAccessibilityApp(
          tester,
          Center(
            child: ImpaktfullUiCard(
              onTap: () {},
              child: const Text('Card'),
            ),
          ),
        );
        final inkWell = tester.widget<InkWell>(find.byType(InkWell));
        final colors =
            ImpaktfullUiTheme.getDefault().components.touchFeedback.colors;
        expect(inkWell.hoverColor, colors.hover);
        expect(inkWell.highlightColor, colors.highlight);
        expect(inkWell.splashFactory, NoSplash.splashFactory);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });
  });

  group('press feedback', () {
    Widget button() => Center(
          child: ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.primary,
            title: 'Save',
            onTap: () {},
          ),
        );

    testWidgets('a pressed button scales down and back up', (tester) async {
      await pumpAccessibilityApp(tester, button());
      expect(_pressScale(tester, find.text('Save')), 1);

      final gesture =
          await tester.startGesture(tester.getCenter(find.text('Save')));
      await tester.pumpAndSettle();
      final motion =
          ImpaktfullUiTheme.getDefault().components.touchFeedback.motion;
      expect(_pressScale(tester, find.text('Save')), motion.scale);
      expect(motion.scale, lessThan(1));

      await gesture.up();
      await tester.pumpAndSettle();
      expect(_pressScale(tester, find.text('Save')), 1);
    });

    testWidgets('a quick tap still shows the press', (tester) async {
      await pumpAccessibilityApp(tester, button());
      final gesture =
          await tester.startGesture(tester.getCenter(find.text('Save')));
      await tester.pump();
      await gesture.up();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      expect(_pressScale(tester, find.text('Save')), lessThan(1));
      await tester.pumpAndSettle();
      expect(_pressScale(tester, find.text('Save')), 1);
    });

    testWidgets('a pressed card scales less than a button', (tester) async {
      await pumpAccessibilityApp(
        tester,
        Center(
          child: ImpaktfullUiCard(
            onTap: () {},
            child: const Text('Card'),
          ),
        ),
      );
      final gesture =
          await tester.startGesture(tester.getCenter(find.text('Card')));
      await tester.pumpAndSettle();
      final motion =
          ImpaktfullUiTheme.getDefault().components.touchFeedback.motion;
      expect(_pressScale(tester, find.text('Card')), motion.surfaceScale);
      expect(motion.surfaceScale, greaterThan(motion.scale));
      await gesture.up();
      await tester.pumpAndSettle();
    });

    testWidgets('nothing scales with reduce motion', (tester) async {
      await pumpAccessibilityApp(tester, button(), disableAnimations: true);
      final gesture =
          await tester.startGesture(tester.getCenter(find.text('Save')));
      await tester.pumpAndSettle();
      expect(_pressScale(tester, find.text('Save')), 1);
      await gesture.up();
      await tester.pumpAndSettle();
    });

    testWidgets('a scale of 1 in the theme turns it off', (tester) async {
      await pumpAccessibilityApp(
        tester,
        button(),
        theme: _themeWithMotion(
          const ImpaktfullUiTouchFeedbackMotionTheme(scale: 1),
        ),
      );
      final gesture =
          await tester.startGesture(tester.getCenter(find.text('Save')));
      await tester.pumpAndSettle();
      expect(_pressScale(tester, find.text('Save')), 1);
      await gesture.up();
      await tester.pumpAndSettle();
    });

    testWidgets('a button that starts loading on tap releases its press',
        (tester) async {
      final loading = Completer<void>();
      await pumpAccessibilityApp(
        tester,
        Center(
          child: ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.primary,
            title: 'Save',
            onAsyncTap: () => loading.future,
          ),
        ),
      );
      await tester.tap(find.text('Save'));
      await tester.pump();
      // The press ends while the button rebuilds without a callback.
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
      expect(_pressScale(tester, find.text('Save')), 1);
      loading.complete();
      await tester.pumpAndSettle();
    });
  });

  group('overlay entrance', () {
    Widget dropdown() => Align(
          alignment: Alignment.topCenter,
          child: ImpaktfullUiDropdown<String>(
            buttonTitle: 'Sort',
            height: 100,
            child: const Text('Newest'),
          ),
        );

    testWidgets('the dropdown fades in while it grows', (tester) async {
      await pumpAccessibilityApp(tester, dropdown());
      await tester.tap(find.text('Sort'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 40));
      final during = _overlay(tester, find.text('Newest'));
      expect(during.opacity, inExclusiveRange(0, 1));
      expect(during.scale, lessThan(1));

      await tester.pumpAndSettle();
      final after = _overlay(tester, find.text('Newest'));
      expect(after.opacity, 1);
      expect(after.scale, 1);
    });

    testWidgets('the dropdown is there at once with reduce motion',
        (tester) async {
      await pumpAccessibilityApp(tester, dropdown(), disableAnimations: true);
      await tester.tap(find.text('Sort'));
      await tester.pump();
      final overlay = _overlay(tester, find.text('Newest'));
      expect(overlay.opacity, 1);
      expect(overlay.scale, 1);
    });

    testWidgets('a tooltip fades in while it grows', (tester) async {
      await pumpAccessibilityApp(
        tester,
        const Center(
          child: ImpaktfullUiTooltip(message: 'Hint', child: Text('Target')),
        ),
      );
      tester
          .state<RawTooltipState>(find.byType(RawTooltip))
          .ensureTooltipVisible();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 30));
      final during = _overlay(tester, find.text('Hint'));
      expect(during.opacity, inExclusiveRange(0, 1));
      expect(during.scale, lessThan(1));
      await tester.pumpAndSettle();
      expect(_overlay(tester, find.text('Hint')).scale, 1);
    });

    testWidgets('a tooltip is there at once with reduce motion',
        (tester) async {
      await pumpAccessibilityApp(
        tester,
        const Center(
          child: ImpaktfullUiTooltip(message: 'Hint', child: Text('Target')),
        ),
        disableAnimations: true,
      );
      tester
          .state<RawTooltipState>(find.byType(RawTooltip))
          .ensureTooltipVisible();
      await tester.pump();
      await tester.pump();
      final overlay = _overlay(tester, find.text('Hint'));
      expect(overlay.opacity, 1);
      expect(overlay.scale, 1);
      await tester.pumpAndSettle(const Duration(seconds: 2));
    });

    testWidgets('a modal fades in while it grows and leaves faster',
        (tester) async {
      await pumpAccessibilityApp(
        tester,
        Builder(
          builder: (context) => ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.primary,
            title: 'Open',
            onTap: () => ImpaktfullUiModal.showSimple<void>(
              context: context,
              title: 'Modal',
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 40));
      final during = _overlay(tester, find.text('Modal'));
      expect(during.opacity, inExclusiveRange(0, 1));
      expect(during.scale, lessThan(1));
      await tester.pumpAndSettle();
      expect(_overlay(tester, find.text('Modal')).scale, 1);

      final route = ModalRoute.of(tester.element(find.text('Modal')))!;
      final durations =
          ImpaktfullUiTheme.getDefault().components.modal.durations;
      expect(route.transitionDuration, durations.transition);
      expect(route.reverseTransitionDuration, durations.transitionReverse);
      expect(durations.transitionReverse, lessThan(durations.transition));
    });

    testWidgets('the command menu window fades in while it grows',
        (tester) async {
      await pumpAccessibilityApp(
        tester,
        SizedBox.expand(
          child: ImpaktfullUiCommandMenuWindow(
            onChanged: (_) {},
            onCloseWindow: () {},
          ),
        ),
        settle: false,
      );
      await tester.pump(const Duration(milliseconds: 40));
      final during = _overlay(tester, find.byType(ImpaktfullUiCard));
      expect(during.opacity, inExclusiveRange(0, 1));
      expect(during.scale, lessThan(1));
      await tester.pumpAndSettle();
      expect(_overlay(tester, find.byType(ImpaktfullUiCard)).opacity, 1);
    });

    testWidgets('the command menu window is there at once with reduce motion',
        (tester) async {
      await pumpAccessibilityApp(
        tester,
        SizedBox.expand(
          child: ImpaktfullUiCommandMenuWindow(
            onChanged: (_) {},
            onCloseWindow: () {},
          ),
        ),
        disableAnimations: true,
        settle: false,
      );
      await tester.pump();
      final overlay = _overlay(tester, find.byType(ImpaktfullUiCard));
      expect(overlay.opacity, 1);
      expect(overlay.scale, 1);
    });
  });
}
