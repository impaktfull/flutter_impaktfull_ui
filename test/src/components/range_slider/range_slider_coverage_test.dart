import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

/// Pumps a range slider of 400 wide from 0 to 100 that keeps its own value.
Future<List<RangeValues>> _pump(
  WidgetTester tester, {
  RangeValues initialValue = const RangeValues(20, 80),
  int? divisions,
  String Function(double value)? semanticFormatterCallback,
}) async {
  final changes = <RangeValues>[];
  final value = ValueNotifier(initialValue);
  await pumpAccessibilityApp(
    tester,
    Center(
      child: SizedBox(
        width: 400,
        child: ValueListenableBuilder<RangeValues>(
          valueListenable: value,
          builder: (context, current, child) => ImpaktfullUiRangeSlider(
            value: current,
            min: 0,
            max: 100,
            divisions: divisions,
            semanticLabel: 'Price',
            semanticFormatterCallback: semanticFormatterCallback,
            onChanged: (newValue) {
              changes.add(newValue);
              value.value = newValue;
            },
          ),
        ),
      ),
    ),
  );
  return changes;
}

/// The position of [value] (0 to 100) on the track.
Offset _at(WidgetTester tester, double value) {
  final rect = tester.getRect(find.byType(ImpaktfullUiRangeSlider));
  return Offset(rect.left + rect.width * value / 100, rect.center.dy);
}

void main() {
  testWidgets('a new min or max with the same value clamps the value again',
      (tester) async {
    final handle = tester.ensureSemantics();
    final min = ValueNotifier<double>(0);
    await pumpAccessibilityApp(
      tester,
      Center(
        child: SizedBox(
          width: 400,
          child: ValueListenableBuilder<double>(
            valueListenable: min,
            builder: (context, current, child) => ImpaktfullUiRangeSlider(
              value: const RangeValues(20, 80),
              min: current,
              max: 100,
              semanticLabel: 'Price',
              onChanged: (_) {},
            ),
          ),
        ),
      ),
    );
    expect(
      find.semantics.byLabel('Price, minimum').evaluate().single.value,
      '20',
    );

    min.value = 40;
    await tester.pump();
    expect(
      find.semantics.byLabel('Price, minimum').evaluate().single.value,
      '40',
    );
    handle.dispose();
  });

  testWidgets('a new max with the same value clamps the value again',
      (tester) async {
    final handle = tester.ensureSemantics();
    final max = ValueNotifier<double>(100);
    await pumpAccessibilityApp(
      tester,
      Center(
        child: SizedBox(
          width: 400,
          child: ValueListenableBuilder<double>(
            valueListenable: max,
            builder: (context, current, child) => ImpaktfullUiRangeSlider(
              value: const RangeValues(20, 80),
              min: 0,
              max: current,
              semanticLabel: 'Price',
              onChanged: (_) {},
            ),
          ),
        ),
      ),
    );
    max.value = 60;
    await tester.pump();
    expect(
      find.semantics.byLabel('Price, maximum').evaluate().single.value,
      '60',
    );
    handle.dispose();
  });

  testWidgets('the increase action of a screen reader moves a thumb up',
      (tester) async {
    final handle = tester.ensureSemantics();
    final changes = await _pump(tester, divisions: 20);
    tester.semantics.performAction(
      find.semantics.byLabel('Price, minimum'),
      SemanticsAction.increase,
    );
    await tester.pump();
    expect(changes.single, const RangeValues(25, 80));
    handle.dispose();
  });

  testWidgets('semanticFormatterCallback formats the values', (tester) async {
    final handle = tester.ensureSemantics();
    await _pump(
      tester,
      divisions: 20,
      semanticFormatterCallback: (value) => '€ ${value.round()}',
    );
    final start = find.semantics.byLabel('Price, minimum').evaluate().single;
    expect(start.value, '€ 20');
    expect(start.increasedValue, '€ 25');
    expect(start.decreasedValue, '€ 15');
    handle.dispose();
  });

  group('thumbs on top of each other', () {
    testWidgets('a tap above them moves the end thumb', (tester) async {
      final changes =
          await _pump(tester, initialValue: const RangeValues(50, 50));
      await tester.tapAt(_at(tester, 80));
      await tester.pump();
      expect(changes.single.start, 50);
      expect(changes.single.end, closeTo(80, 0.5));
    });

    testWidgets('a drag that starts on them moves the thumb of its direction',
        (tester) async {
      final changes = await _pump(
        tester,
        initialValue: const RangeValues(50, 50),
        divisions: 10,
      );
      // The drag starts after the touch slop, which still snaps to 50: on
      // both thumbs.
      final gesture = await tester.startGesture(_at(tester, 50));
      await gesture.moveBy(const Offset(kTouchSlop + 1, 0));
      await gesture.moveBy(const Offset(61, 0));
      await gesture.up();
      await tester.pump();
      expect(changes.last.start, 50);
      expect(changes.last.end, 70);
    });

    testWidgets('right-to-left: a drag to the left moves the end thumb',
        (tester) async {
      final changes = <RangeValues>[];
      final value = ValueNotifier(const RangeValues(50, 50));
      await pumpAccessibilityApp(
        tester,
        Center(
          child: SizedBox(
            width: 400,
            child: ValueListenableBuilder<RangeValues>(
              valueListenable: value,
              builder: (context, current, child) => ImpaktfullUiRangeSlider(
                value: current,
                min: 0,
                max: 100,
                divisions: 10,
                onChanged: (newValue) {
                  changes.add(newValue);
                  value.value = newValue;
                },
              ),
            ),
          ),
        ),
        textDirection: TextDirection.rtl,
      );
      final gesture = await tester.startGesture(_at(tester, 50));
      await gesture.moveBy(const Offset(-kTouchSlop - 1, 0));
      await gesture.moveBy(const Offset(-61, 0));
      await gesture.up();
      await tester.pump();
      expect(changes.last.start, 50);
      expect(changes.last.end, 70);
    });
  });
}
