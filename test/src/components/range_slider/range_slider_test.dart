import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

/// A range slider of 400 wide that keeps its own value, like an app does.
class _Harness extends StatefulWidget {
  final RangeValues initialValue;
  final int? divisions;
  final bool enabled;
  final _Calls calls;

  const _Harness({
    required this.calls,
    this.initialValue = const RangeValues(20, 80),
    this.divisions,
    this.enabled = true,
  });

  @override
  State<_Harness> createState() => _HarnessState();
}

class _Calls {
  final changes = <RangeValues>[];
  final starts = <RangeValues>[];
  final ends = <RangeValues>[];
}

class _HarnessState extends State<_Harness> {
  late var _value = widget.initialValue;

  @override
  Widget build(BuildContext context) => Center(
        child: SizedBox(
          width: 400,
          child: ImpaktfullUiRangeSlider(
            value: _value,
            min: 0,
            max: 100,
            divisions: widget.divisions,
            semanticLabel: 'Price',
            onChangeStart: widget.calls.starts.add,
            onChangeEnd: widget.calls.ends.add,
            onChanged: widget.enabled
                ? (value) {
                    widget.calls.changes.add(value);
                    setState(() => _value = value);
                  }
                : null,
          ),
        ),
      );
}

/// The position of [value] (0 to 100) on the track.
Offset _at(WidgetTester tester, double value) {
  final rect = tester.getRect(find.byType(ImpaktfullUiRangeSlider));
  return Offset(rect.left + rect.width * value / 100, rect.center.dy);
}

void main() {
  late _Calls calls;

  setUp(() => calls = _Calls());

  testWidgets('a drag moves the closest thumb, with start and end callbacks',
      (tester) async {
    await pumpAccessibilityApp(tester, _Harness(calls: calls));
    final gesture = await tester.startGesture(_at(tester, 75));
    await gesture.moveTo(_at(tester, 90));
    await gesture.moveTo(_at(tester, 95));
    await gesture.up();
    await tester.pump();
    expect(calls.starts, [const RangeValues(20, 80)]);
    expect(calls.changes.last.start, 20);
    expect(calls.changes.last.end, closeTo(95, 0.5));
    expect(calls.ends.single.end, closeTo(95, 0.5));
  });

  testWidgets('a thumb never passes the other one', (tester) async {
    await pumpAccessibilityApp(tester, _Harness(calls: calls));
    final gesture = await tester.startGesture(_at(tester, 22));
    await gesture.moveTo(_at(tester, 50));
    await gesture.moveTo(_at(tester, 99));
    await gesture.up();
    await tester.pump();
    expect(calls.changes.last, const RangeValues(80, 80));
  });

  testWidgets('with divisions a drag snaps to a division', (tester) async {
    await pumpAccessibilityApp(
      tester,
      _Harness(calls: calls, divisions: 10),
    );
    final gesture = await tester.startGesture(_at(tester, 21));
    await gesture.moveTo(_at(tester, 33));
    await gesture.moveTo(_at(tester, 47));
    await gesture.up();
    await tester.pump();
    for (final change in calls.changes) {
      expect(change.start % 10, closeTo(0, 0.0001));
    }
    expect(calls.changes.last, const RangeValues(50, 80));
  });

  testWidgets('a tap moves the closest thumb there', (tester) async {
    await pumpAccessibilityApp(
      tester,
      _Harness(calls: calls, divisions: 100),
    );
    await tester.tapAt(_at(tester, 30));
    await tester.pump();
    expect(calls.changes, [const RangeValues(30, 80)]);
    expect(calls.starts, hasLength(1));
    expect(calls.ends, [const RangeValues(30, 80)]);
  });

  testWidgets('a disabled range slider ignores drags and taps', (tester) async {
    await pumpAccessibilityApp(
      tester,
      _Harness(calls: calls, enabled: false),
    );
    await tester.tapAt(_at(tester, 30));
    await tester.dragFrom(_at(tester, 80), const Offset(50, 0));
    expect(calls.changes, isEmpty);
    expect(calls.starts, isEmpty);
  });

  testWidgets('a disabled range slider is drawn with the disabled opacity',
      (tester) async {
    await pumpAccessibilityApp(
      tester,
      _Harness(calls: calls, enabled: false),
    );
    final opacity = tester.widget<Opacity>(find.descendant(
      of: find.byType(ImpaktfullUiRangeSlider),
      matching: find.byType(Opacity),
    ));
    expect(
      opacity.opacity,
      ImpaktfullUiTheme.getDefault()
          .components
          .rangeSlider
          .dimens
          .disabledOpacity,
    );
  });

  testWidgets('thumbs on top of each other: the direction picks one',
      (tester) async {
    await pumpAccessibilityApp(
      tester,
      _Harness(calls: calls, initialValue: const RangeValues(50, 50)),
    );
    await tester.dragFrom(_at(tester, 50), const Offset(-80, 0));
    await tester.pump();
    expect(calls.changes.last.start, lessThan(50));
    expect(calls.changes.last.end, 50);
  });

  group('keyboard', () {
    Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      await tester.pump();
    }

    testWidgets('every thumb is focusable and moves with the arrow keys',
        (tester) async {
      await pumpAccessibilityApp(
        tester,
        _Harness(calls: calls, divisions: 20),
      );
      await press(tester, LogicalKeyboardKey.tab);
      await press(tester, LogicalKeyboardKey.arrowRight);
      expect(calls.changes.last, const RangeValues(25, 80));
      await press(tester, LogicalKeyboardKey.tab);
      await press(tester, LogicalKeyboardKey.arrowLeft);
      expect(calls.changes.last, const RangeValues(25, 75));
      await press(tester, LogicalKeyboardKey.arrowDown);
      expect(calls.changes.last, const RangeValues(25, 70));
      expect(calls.starts, hasLength(3));
      expect(calls.ends, hasLength(3));
    });

    testWidgets('without divisions a step is a tenth of the range',
        (tester) async {
      await pumpAccessibilityApp(tester, _Harness(calls: calls));
      await press(tester, LogicalKeyboardKey.tab);
      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(calls.changes.last, const RangeValues(30, 80));
    });

    testWidgets('home and end move a thumb as far as it can go',
        (tester) async {
      await pumpAccessibilityApp(tester, _Harness(calls: calls));
      await press(tester, LogicalKeyboardKey.tab);
      await press(tester, LogicalKeyboardKey.end);
      expect(calls.changes.last, const RangeValues(80, 80));
      await press(tester, LogicalKeyboardKey.home);
      expect(calls.changes.last, const RangeValues(0, 80));
    });

    testWidgets('right-to-left: the right arrow decreases the value',
        (tester) async {
      await pumpAccessibilityApp(
        tester,
        _Harness(calls: calls, divisions: 20),
        textDirection: TextDirection.rtl,
      );
      await press(tester, LogicalKeyboardKey.tab);
      await press(tester, LogicalKeyboardKey.arrowRight);
      expect(calls.changes.last, const RangeValues(15, 80));
    });
  });

  testWidgets('right-to-left: the minimum is on the right', (tester) async {
    await pumpAccessibilityApp(
      tester,
      _Harness(calls: calls, divisions: 100),
      textDirection: TextDirection.rtl,
    );
    final rect = tester.getRect(find.byType(ImpaktfullUiRangeSlider));
    // 10 from the right is the value 10: it moves the start thumb.
    await tester.tapAt(Offset(rect.right - rect.width * 0.1, rect.center.dy));
    await tester.pump();
    expect(calls.changes.single, const RangeValues(10, 80));
  });

  group('semantics', () {
    testWidgets('every thumb is a slider with a label and a value',
        (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(
        tester,
        _Harness(calls: calls, divisions: 20),
      );
      final start = find.semantics.byLabel('Price, minimum').evaluate().single;
      expect(start.flagsCollection.isSlider, isTrue);
      expect(start.value, '20');
      expect(start.increasedValue, '25');
      expect(start.decreasedValue, '15');
      final end = find.semantics.byLabel('Price, maximum').evaluate().single;
      expect(end.flagsCollection.isSlider, isTrue);
      expect(end.value, '80');

      tester.semantics.performAction(
        find.semantics.byLabel('Price, maximum'),
        SemanticsAction.decrease,
      );
      await tester.pump();
      expect(calls.changes.single, const RangeValues(20, 75));
      handle.dispose();
    });

    testWidgets('a disabled range slider has no actions', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(
        tester,
        _Harness(calls: calls, enabled: false),
      );
      final start = find.semantics.byLabel('Price, minimum').evaluate().single;
      expect(
        start.getSemanticsData().hasAction(SemanticsAction.increase),
        isFalse,
      );
      handle.dispose();
    });
  });
}
