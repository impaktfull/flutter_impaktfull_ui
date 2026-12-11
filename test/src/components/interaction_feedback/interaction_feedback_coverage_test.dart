import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/press_scale/press_scale.dart';
import 'package:impaktfull_ui/src/util/device_util/device_util.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

const _child = SizedBox(width: 100, height: 40, child: Text('Child'));

Future<void> _pump(WidgetTester tester, Widget widget) =>
    pumpAndSettleComponent(tester, Center(child: widget));

void main() {
  group('ImpaktfullUiTouchFeedback in a mobile browser', () {
    setUp(
      () => DeviceUtil.debugOverride =
          const DeviceUtilOverride.web(isMobileWeb: true),
    );
    tearDown(() => DeviceUtil.debugOverride = null);

    testWidgets('uses a GestureDetector instead of an InkWell', (tester) async {
      await _pump(
        tester,
        ImpaktfullUiTouchFeedback(onTap: () {}, child: _child),
      );
      expect(find.byType(InkWell), findsNothing);
      expect(
        find.ancestor(
          of: find.text('Child'),
          matching: find.byType(GestureDetector),
        ),
        findsWidgets,
      );
    });

    testWidgets('calls the tap callbacks and reports the highlight',
        (tester) async {
      final events = <String>[];
      await _pump(
        tester,
        ImpaktfullUiTouchFeedback(
          onTap: () => events.add('tap'),
          onTapDown: (_) => events.add('down'),
          onTapUp: (_) => events.add('up'),
          onHighlightChanged: (value) => events.add('highlight $value'),
          child: _child,
        ),
      );

      await tester.tap(find.text('Child'));
      await tester.pumpAndSettle();
      expect(events, [
        'highlight true',
        'down',
        'highlight false',
        'up',
        'tap',
      ]);
    });

    testWidgets('calls onTapCancel and ends the highlight', (tester) async {
      final events = <String>[];
      await _pump(
        tester,
        ImpaktfullUiTouchFeedback(
          onTap: () => events.add('tap'),
          onTapCancel: () => events.add('cancel'),
          onHighlightChanged: (value) => events.add('highlight $value'),
          child: _child,
        ),
      );

      final gesture =
          await tester.startGesture(tester.getCenter(find.text('Child')));
      await tester.pump(const Duration(milliseconds: 50));
      await gesture.moveBy(const Offset(0, 300));
      await gesture.up();
      await tester.pumpAndSettle();
      expect(events, ['highlight true', 'highlight false', 'cancel']);
    });

    testWidgets('calls onDoubleTap and onLongPress', (tester) async {
      var doubleTaps = 0;
      var longPresses = 0;
      await _pump(
        tester,
        ImpaktfullUiTouchFeedback(
          onTap: () {},
          onDoubleTap: () => doubleTaps++,
          onLongPress: () => longPresses++,
          child: _child,
        ),
      );

      await tester.tap(find.text('Child'));
      await tester.pump(const Duration(milliseconds: 50));
      await tester.tap(find.text('Child'));
      await tester.pumpAndSettle();
      expect(doubleTaps, 1);

      await tester.longPress(find.text('Child'));
      await tester.pumpAndSettle();
      expect(longPresses, 1);
    });

    testWidgets('enter and space call onTap when it has focus', (tester) async {
      var taps = 0;
      var focusCalls = 0;
      await _pump(
        tester,
        ImpaktfullUiTouchFeedback(
          onTap: () => taps++,
          onFocus: () => focusCalls++,
          autofocus: true,
          child: _child,
        ),
      );
      expect(focusCalls, 1);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(taps, 2);
    });

    testWidgets('enter of a browser (a ButtonActivateIntent) calls onTap',
        (tester) async {
      var taps = 0;
      await _pump(
        tester,
        // The shortcut of enter in a browser.
        Shortcuts(
          shortcuts: const <ShortcutActivator, Intent>{
            SingleActivator(LogicalKeyboardKey.enter): ButtonActivateIntent(),
          },
          child: ImpaktfullUiTouchFeedback(
            onTap: () => taps++,
            autofocus: true,
            child: _child,
          ),
        ),
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(taps, 1);
    });

    testWidgets('without onTap enter does nothing', (tester) async {
      var downs = 0;
      await _pump(
        tester,
        ImpaktfullUiTouchFeedback(
          onTap: null,
          onTapDown: (_) => downs++,
          autofocus: true,
          child: _child,
        ),
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(downs, 0);
      await tester.tap(find.text('Child'));
      await tester.pumpAndSettle();
      expect(downs, 1);
    });
  });

  group('ImpaktfullUiPressScale', () {
    const motion = ImpaktfullUiTouchFeedbackMotionTheme(
      pressDuration: Duration(milliseconds: 100),
      releaseDuration: Duration(milliseconds: 100),
    );

    double scaleOf(WidgetTester tester) => tester
        .widget<ScaleTransition>(
          find
              .descendant(
                of: find.byType(ImpaktfullUiPressScale),
                matching: find.byType(ScaleTransition),
              )
              .first,
        )
        .scale
        .value;

    testWidgets('a new curve and scale are used for the next press',
        (tester) async {
      late ValueChanged<bool> onPressedChanged;
      Widget build(double scale, ImpaktfullUiTouchFeedbackMotionTheme theme) =>
          ImpaktfullUiPressScale(
            scale: scale,
            theme: theme,
            builder: (context, callback) {
              onPressedChanged = callback;
              return _child;
            },
          );

      await _pump(tester, build(0.9, motion));
      await _pump(
        tester,
        build(0.5, motion.copyWith(curve: Curves.linear)),
      );
      onPressedChanged(true);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      // Halfway with a linear curve towards the new scale.
      expect(scaleOf(tester), closeTo(0.75, 0.01));
      await tester.pumpAndSettle();
      expect(scaleOf(tester), 0.5);

      onPressedChanged(false);
      await tester.pumpAndSettle();
      expect(scaleOf(tester), 1);
    });

    testWidgets('a new scale alone is used for the next press', (tester) async {
      late ValueChanged<bool> onPressedChanged;
      Widget build(double scale) => ImpaktfullUiPressScale(
            scale: scale,
            theme: motion,
            builder: (context, callback) {
              onPressedChanged = callback;
              return _child;
            },
          );

      await _pump(tester, build(0.9));
      await _pump(tester, build(0.8));
      onPressedChanged(true);
      await tester.pumpAndSettle();
      expect(scaleOf(tester), closeTo(0.8, 0.0001));
    });

    testWidgets('the end of a press reported during a build animates after it',
        (tester) async {
      late ValueChanged<bool> onPressedChanged;
      final endPressInBuild = ValueNotifier(false);
      await _pump(
        tester,
        ValueListenableBuilder<bool>(
          valueListenable: endPressInBuild,
          builder: (context, endPress, child) => ImpaktfullUiPressScale(
            scale: 0.5,
            theme: motion,
            builder: (context, callback) {
              onPressedChanged = callback;
              // Like an InkWell whose callbacks become null during a press.
              if (endPress) callback(false);
              return _child;
            },
          ),
        ),
      );

      onPressedChanged(true);
      await tester.pumpAndSettle();
      expect(scaleOf(tester), 0.5);

      endPressInBuild.value = true;
      await tester.pump();
      expect(tester.takeException(), isNull);
      await tester.pumpAndSettle();
      expect(scaleOf(tester), 1);
    });
  });

  group('ImpaktfullUiFocusFeedback', () {
    testWidgets('uses the default theme without an ImpaktfullUiApp',
        (tester) async {
      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: ImpaktfullUiFocusFeedback(
              hasFocus: true,
              child: SizedBox(width: 100, height: 40),
            ),
          ),
        ),
      );
      final defaultFocusRing =
          ImpaktfullUiTheme.getDefault().components.touchFeedback.focusRing;
      final ring = tester.widget<Container>(
        find.descendant(
          of: find.byType(ImpaktfullUiFocusFeedback),
          matching: find.byType(Container),
        ),
      );
      final border = (ring.decoration! as BoxDecoration).border! as Border;
      expect(border.top.width, defaultFocusRing.width);
      expect(border.top.color, isNot(Colors.transparent));
    });
  });
}
