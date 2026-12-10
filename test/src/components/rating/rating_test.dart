import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

/// A rating that keeps its own value, like an app does.
class _Harness extends StatefulWidget {
  final double initialValue;
  final bool allowHalf;
  final bool enabled;
  final List<double> changes;

  const _Harness({
    required this.changes,
    this.initialValue = 3,
    this.allowHalf = false,
    this.enabled = true,
  });

  @override
  State<_Harness> createState() => _HarnessState();
}

class _HarnessState extends State<_Harness> {
  late var _value = widget.initialValue;

  @override
  Widget build(BuildContext context) => Center(
        child: ImpaktfullUiRating(
          value: _value,
          allowHalf: widget.allowHalf,
          semanticLabel: 'Your rating',
          onChanged: widget.enabled
              ? (value) {
                  widget.changes.add(value);
                  setState(() => _value = value);
                }
              : null,
        ),
      );
}

/// The center of the [index]th star (0 based), from the start.
Offset _star(WidgetTester tester, int index, {double dx = 0}) {
  final rect = tester.getRect(find.byType(ImpaktfullUiRating));
  // 5 stars of 24 with 4 between them.
  return Offset(rect.left + index * 28 + 12 + dx, rect.center.dy);
}

/// How much of every star is filled.
List<double> _fills(WidgetTester tester) {
  final aligns = tester.widgetList<Align>(find.descendant(
    of: find.byType(ImpaktfullUiRating),
    matching: find.byType(Align),
  ));
  return aligns.map((align) => align.widthFactor ?? 0).toList();
}

void main() {
  final changes = <double>[];

  setUp(changes.clear);

  testWidgets('a tap on a star picks it', (tester) async {
    await pumpAccessibilityApp(tester, _Harness(changes: changes));
    await tester.tapAt(_star(tester, 4));
    expect(changes, [5]);
    await tester.tapAt(_star(tester, 0));
    expect(changes, [5, 1]);
  });

  testWidgets('with allowHalf a tap on the first half picks half a star',
      (tester) async {
    await pumpAccessibilityApp(
      tester,
      _Harness(changes: changes, allowHalf: true),
    );
    await tester.tapAt(_star(tester, 3, dx: -6));
    expect(changes, [3.5]);
    await tester.tapAt(_star(tester, 3, dx: 6));
    expect(changes, [3.5, 4]);
  });

  testWidgets('a value between two stars fills a part of a star',
      (tester) async {
    await pumpAccessibilityApp(
      tester,
      const Center(child: ImpaktfullUiRating(value: 3.7, onChanged: null)),
    );
    final fills = _fills(tester);
    expect(fills, hasLength(4));
    expect(fills.last, closeTo(0.7, 0.001));
  });

  testWidgets('a read-only rating ignores taps', (tester) async {
    await pumpAccessibilityApp(
      tester,
      _Harness(changes: changes, enabled: false),
    );
    await tester.tapAt(_star(tester, 4));
    expect(changes, isEmpty);
  });

  testWidgets('the stars under the mouse show the value a click picks',
      (tester) async {
    await pumpAccessibilityApp(tester, _Harness(changes: changes));
    expect(_fills(tester), hasLength(3));
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    addTearDown(mouse.removePointer);
    await mouse.moveTo(_star(tester, 4));
    await tester.pump();
    expect(_fills(tester), hasLength(5));
    expect(changes, isEmpty);
    await mouse.moveTo(Offset.zero);
    await tester.pump();
    expect(_fills(tester), hasLength(3));
  });

  group('keyboard', () {
    Future<void> focus(WidgetTester tester) async {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
    }

    /// Presses [key] and rebuilds, so the app has passed the new value.
    Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      await tester.pump();
    }

    testWidgets('the arrow keys change the value by one star', (tester) async {
      await pumpAccessibilityApp(tester, _Harness(changes: changes));
      await focus(tester);
      await press(tester, LogicalKeyboardKey.arrowRight);
      await press(tester, LogicalKeyboardKey.arrowUp);
      await press(tester, LogicalKeyboardKey.arrowLeft);
      await press(tester, LogicalKeyboardKey.arrowDown);
      expect(changes, [4, 5, 4, 3]);
    });

    testWidgets('with allowHalf the arrow keys change it by half a star',
        (tester) async {
      await pumpAccessibilityApp(
        tester,
        _Harness(changes: changes, allowHalf: true),
      );
      await focus(tester);
      await press(tester, LogicalKeyboardKey.arrowRight);
      await press(tester, LogicalKeyboardKey.arrowLeft);
      await press(tester, LogicalKeyboardKey.arrowLeft);
      expect(changes, [3.5, 3, 2.5]);
    });

    testWidgets('home and end go to 0 and the maximum', (tester) async {
      await pumpAccessibilityApp(tester, _Harness(changes: changes));
      await focus(tester);
      await press(tester, LogicalKeyboardKey.end);
      await press(tester, LogicalKeyboardKey.home);
      expect(changes, [5, 0]);
    });

    testWidgets('right-to-left: the left arrow increases the value',
        (tester) async {
      await pumpAccessibilityApp(
        tester,
        _Harness(changes: changes),
        textDirection: TextDirection.rtl,
      );
      await focus(tester);
      await press(tester, LogicalKeyboardKey.arrowLeft);
      expect(changes, [4]);
    });

    testWidgets('a read-only rating is not focusable', (tester) async {
      await pumpAccessibilityApp(
        tester,
        _Harness(changes: changes, enabled: false),
      );
      await focus(tester);
      await press(tester, LogicalKeyboardKey.arrowRight);
      expect(changes, isEmpty);
    });
  });

  testWidgets('right-to-left: the first star is on the right', (tester) async {
    await pumpAccessibilityApp(
      tester,
      _Harness(changes: changes),
      textDirection: TextDirection.rtl,
    );
    final rect = tester.getRect(find.byType(ImpaktfullUiRating));
    await tester.tapAt(Offset(rect.right - 12, rect.center.dy));
    expect(changes, [1]);
  });

  group('semantics', () {
    testWidgets('a slider with its value and a label', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(tester, _Harness(changes: changes));
      final node = find.semantics.byLabel('Your rating').evaluate().single;
      expect(node.flagsCollection.isSlider, isTrue);
      expect(node.value, '3 of 5 stars');
      expect(node.increasedValue, '4 of 5 stars');
      expect(node.decreasedValue, '2 of 5 stars');
      tester.semantics.performAction(
        find.semantics.byLabel('Your rating'),
        SemanticsAction.increase,
      );
      await tester.pump();
      expect(changes, [4]);
      handle.dispose();
    });

    testWidgets('half a star is read in the locale of the app', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(
        tester,
        _Harness(changes: changes, initialValue: 3.5, allowHalf: true),
      );
      final node = find.semantics.byLabel('Your rating').evaluate().single;
      expect(node.value, '3.5 of 5 stars');
      handle.dispose();
    });

    testWidgets('a read-only rating is not a slider', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(
        tester,
        _Harness(changes: changes, enabled: false),
      );
      final node = find.semantics.byLabel('Your rating').evaluate().single;
      expect(node.flagsCollection.isSlider, isFalse);
      expect(node.value, '3 of 5 stars');
      expect(
        node.getSemanticsData().hasAction(SemanticsAction.increase),
        isFalse,
      );
      handle.dispose();
    });
  });

  testWidgets('the size picks the star size of the theme', (tester) async {
    final dimens = ImpaktfullUiTheme.getDefault().components.rating.dimens;
    for (final (size, starSize) in [
      (ImpaktfullUiRatingSize.small, dimens.starSizeSmall),
      (ImpaktfullUiRatingSize.medium, dimens.starSizeMedium),
      (ImpaktfullUiRatingSize.large, dimens.starSizeLarge),
    ]) {
      await pumpAccessibilityApp(
        tester,
        Center(
          child:
              ImpaktfullUiRating(value: 1, max: 1, size: size, onChanged: null),
        ),
      );
      expect(tester.getSize(find.byType(ImpaktfullUiRating)).height, starSize);
    }
  });
}
