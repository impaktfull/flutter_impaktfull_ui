import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/pie_chart/model/pie_chart_geometry.dart';
import 'package:impaktfull_ui/src/components/pie_chart/painter/pie_chart_painter.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

const _segments = [
  ImpaktfullUiPieChartSegment(title: 'Photos', value: 40),
  ImpaktfullUiPieChartSegment(title: 'Videos', value: 30),
  ImpaktfullUiPieChartSegment(title: 'Apps', value: 20),
  ImpaktfullUiPieChartSegment(title: 'Other', value: 10),
];

final _paint = find.byWidgetPredicate(
  (widget) => widget is CustomPaint && widget.painter is PieChartPainter,
);

PieChartPainter _painter(WidgetTester tester) =>
    tester.widget<CustomPaint>(_paint).painter! as PieChartPainter;

/// The middle of the segment at [index] of the drawn arcs, in global
/// coordinates.
Offset _segmentCenter(WidgetTester tester, int index) {
  final geometry = _painter(tester).geometry;
  final arc = geometry.arcs[index];
  final radius = (geometry.outerRadius + geometry.innerRadius) / 2;
  return tester.getTopLeft(_paint) + geometry.pointAt(arc.middleAngle, radius);
}

void main() {
  group('semantics', () {
    testWidgets('announces a summary and every segment', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(
        tester,
        const Center(child: ImpaktfullUiPieChart(segments: _segments)),
      );
      expect(find.semantics.byLabel('Pie chart with 4 segments'), findsOne);
      expect(find.semantics.byLabel('Photos: 40%'), findsOne);
      expect(find.semantics.byLabel('Other: 10%'), findsOne);
      handle.dispose();
    });

    testWidgets('announces the semantic label and the center of a donut',
        (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(
        tester,
        const Center(
          child: ImpaktfullUiPieChart.donut(
            segments: _segments,
            centerTitle: '64 GB',
            semanticLabel: 'Storage',
          ),
        ),
      );
      expect(find.semantics.byLabel('Storage'), findsOne);
      expect(find.text('64 GB'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('a segment of 0 is not drawn or announced', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(
        tester,
        const Center(
          child: ImpaktfullUiPieChart(
            segments: [
              ImpaktfullUiPieChartSegment(title: 'Full', value: 5),
              ImpaktfullUiPieChartSegment(title: 'Empty', value: 0),
            ],
          ),
        ),
      );
      expect(find.semantics.byLabel('Full: 100%'), findsOne);
      expect(find.semantics.byLabel('Pie chart with 1 segment'), findsOne);
      expect(_painter(tester).geometry.arcs, hasLength(1));
      handle.dispose();
    });
  });

  group('legend', () {
    testWidgets('shows the title and the percentage', (tester) async {
      await pumpAccessibilityApp(
        tester,
        const Center(child: ImpaktfullUiPieChart(segments: _segments)),
      );
      expect(find.text('Photos'), findsOneWidget);
      expect(find.text('40%'), findsOneWidget);
    });

    testWidgets('can be hidden', (tester) async {
      await pumpAccessibilityApp(
        tester,
        const Center(
          child: ImpaktfullUiPieChart(segments: _segments, showLegend: false),
        ),
      );
      expect(find.text('Photos'), findsNothing);
    });
  });

  group('highlight', () {
    testWidgets('hovering a segment shows its tooltip', (tester) async {
      await pumpAccessibilityApp(
        tester,
        const Center(
          child: ImpaktfullUiPieChart(segments: _segments, showLegend: false),
        ),
      );
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(mouse.removePointer);
      await mouse.addPointer(location: Offset.zero);
      await mouse.moveTo(_segmentCenter(tester, 1));
      await tester.pump();
      expect(_painter(tester).highlightedSegment, 1);
      expect(find.text('Videos'), findsOneWidget);
      expect(find.text('30%'), findsOneWidget);

      await mouse.moveTo(const Offset(1, 1));
      await tester.pump();
      expect(_painter(tester).highlightedSegment, isNull);
      expect(find.text('Videos'), findsNothing);
    });

    testWidgets('a tap toggles the tooltip', (tester) async {
      await pumpAccessibilityApp(
        tester,
        Center(
          child: ImpaktfullUiPieChart(
            segments: _segments,
            showLegend: false,
            valueFormatter: (value) => '${value.round()} GB',
          ),
        ),
      );
      await tester.tapAt(_segmentCenter(tester, 0));
      await tester.pump();
      expect(_painter(tester).highlightedSegment, 0);
      expect(find.text('40 GB'), findsOneWidget);

      await tester.tapAt(_segmentCenter(tester, 0));
      await tester.pump();
      expect(_painter(tester).highlightedSegment, isNull);
    });

    testWidgets('a tap in the hole of a donut highlights nothing',
        (tester) async {
      await pumpAccessibilityApp(
        tester,
        const Center(child: ImpaktfullUiPieChart.donut(segments: _segments)),
      );
      await tester.tapAt(tester.getCenter(_paint));
      await tester.pump();
      expect(_painter(tester).highlightedSegment, isNull);
    });

    testWidgets('the arrow keys move the highlight', (tester) async {
      await pumpAccessibilityApp(
        tester,
        const Center(child: ImpaktfullUiPieChart(segments: _segments)),
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(_painter(tester).highlightedSegment, 0);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(_painter(tester).highlightedSegment, 1);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pump();
      expect(_painter(tester).highlightedSegment, 0);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump();
      expect(_painter(tester).highlightedSegment, isNull);
    });
  });

  group('highlight updates', () {
    testWidgets('losing the focus removes the highlight', (tester) async {
      await pumpAccessibilityApp(
        tester,
        const Center(child: ImpaktfullUiPieChart(segments: _segments)),
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(_painter(tester).highlightedSegment, 0);

      final focus = FocusManager.instance.primaryFocus!;
      focus.unfocus();
      await tester.pump();
      expect(focus.hasFocus, isFalse);
      await tester.pump();
      expect(_painter(tester).highlightedSegment, isNull);
    });

    testWidgets('a highlighted segment that is removed is not highlighted',
        (tester) async {
      await pumpAccessibilityApp(
        tester,
        const Center(
          child: ImpaktfullUiPieChart(segments: _segments, showLegend: false),
        ),
      );
      await tester.tapAt(_segmentCenter(tester, 3));
      await tester.pump();
      expect(_painter(tester).highlightedSegment, 3);

      await pumpAccessibilityApp(
        tester,
        Center(
          child: ImpaktfullUiPieChart(
            segments: _segments.take(2).toList(),
            showLegend: false,
          ),
        ),
      );
      expect(_painter(tester).highlightedSegment, isNull);
    });

    testWidgets('a highlighted segment that stays keeps its highlight',
        (tester) async {
      await pumpAccessibilityApp(
        tester,
        const Center(
          child: ImpaktfullUiPieChart(segments: _segments, showLegend: false),
        ),
      );
      await tester.tapAt(_segmentCenter(tester, 0));
      await tester.pump();
      await pumpAccessibilityApp(
        tester,
        Center(
          child: ImpaktfullUiPieChart(
            segments: _segments.take(2).toList(),
            showLegend: false,
          ),
        ),
      );
      expect(_painter(tester).highlightedSegment, 0);
    });
  });

  group('geometry', () {
    PieChartGeometry geometry({
      List<ImpaktfullUiPieChartSegment> segments = _segments,
      double holeRatio = 0,
      TextDirection textDirection = TextDirection.ltr,
    }) =>
        PieChartGeometry.compute(
          size: const Size.square(100),
          segments: segments,
          holeRatio: holeRatio,
          highlightOffset: 4,
          segmentSpacing: 2,
          textDirection: textDirection,
        );

    test('the segments share the circle by value', () {
      final arcs = geometry().arcs;
      expect(arcs.map((arc) => arc.fraction), [0.4, 0.3, 0.2, 0.1]);
      expect(arcs.first.startAngle, 0);
      expect(arcs.last.endAngle, closeTo(math.pi * 2, 0.0001));
    });

    test('the first segment starts at the top and goes clockwise', () {
      final pie = geometry();
      // Right of the top: the first segment.
      expect(pie.arcAt(const Offset(60, 20))?.segmentIndex, 0);
      // Left of the top: the last segment.
      expect(pie.arcAt(const Offset(40, 20))?.segmentIndex, 3);
    });

    test('goes counterclockwise in right-to-left', () {
      final pie = geometry(textDirection: TextDirection.rtl);
      expect(pie.arcAt(const Offset(40, 20))?.segmentIndex, 0);
      expect(pie.arcAt(const Offset(60, 20))?.segmentIndex, 3);
    });

    test('the hole of a donut and the outside are no segment', () {
      final donut = geometry(holeRatio: 0.5);
      expect(donut.innerRadius, 23);
      expect(donut.arcAt(const Offset(50, 50)), isNull);
      expect(donut.arcAt(const Offset(99, 1)), isNull);
    });

    test('a segment leaves a gap to the next one', () {
      final pie = geometry();
      final first = pie.pathOf(pie.arcs.first);
      // The border between the last and the first segment is the line from
      // the center to the top.
      expect(first.contains(const Offset(50.2, 10)), isFalse);
      expect(first.contains(const Offset(55, 10)), isTrue);
    });

    test('one segment is a full circle', () {
      final pie = geometry(segments: const [
        ImpaktfullUiPieChartSegment(title: 'All', value: 1),
      ]);
      final path = pie.pathOf(pie.arcs.single);
      expect(path.contains(const Offset(50, 10)), isTrue);
      expect(path.contains(const Offset(50, 50)), isTrue);
    });

    test('one segment of a donut is a ring', () {
      final donut = geometry(
        holeRatio: 0.5,
        segments: const [
          ImpaktfullUiPieChartSegment(title: 'All', value: 1),
        ],
      );
      final path = donut.pathOf(donut.arcs.single);
      expect(path.contains(const Offset(50, 10)), isTrue);
      expect(path.contains(const Offset(50, 50)), isFalse);
    });

    test('no segments has no arcs', () {
      expect(geometry(segments: const []).arcs, isEmpty);
    });

    test('a highlighted segment moves out along its middle', () {
      final pie = geometry();
      final shift = pie.highlightShift(pie.arcs.first);
      expect(shift.distance, closeTo(4, 0.0001));
      // The first segment is on the right.
      expect(shift.dx, greaterThan(0));
    });
  });

  group('animation', () {
    testWidgets('the segments sweep in the entrance duration', (tester) async {
      final base = ImpaktfullUiTheme.getDefault().components.pieChart;
      await pumpAccessibilityApp(
        tester,
        Center(
          child: ImpaktfullUiPieChart(
            segments: _segments,
            theme: base.copyWith(
              durations: base.durations.copyWith(
                entrance: const Duration(seconds: 2),
              ),
            ),
          ),
        ),
        settle: false,
      );
      await tester.pump(const Duration(seconds: 1));
      final progress = _painter(tester).progress;
      expect(progress, greaterThan(0));
      expect(progress, lessThan(1));
      await tester.pumpAndSettle();
      expect(_painter(tester).progress, 1);
    });

    testWidgets('nothing moves with reduce motion', (tester) async {
      await pumpAccessibilityApp(
        tester,
        const Center(child: ImpaktfullUiPieChart(segments: _segments)),
        disableAnimations: true,
        settle: false,
      );
      expect(_painter(tester).progress, 1);
    });
  });

  group('theme', () {
    testWidgets('size and hole ratio come from the theme', (tester) async {
      final base = ImpaktfullUiTheme.getDefault().components.pieChart;
      await pumpAccessibilityApp(
        tester,
        Center(
          child: ImpaktfullUiPieChart.donut(
            segments: _segments,
            theme: base.copyWith(
              dimens: base.dimens.copyWith(size: 120, holeRatio: 0.5),
            ),
          ),
        ),
      );
      expect(tester.getSize(_paint), const Size.square(120));
      final geometry = _painter(tester).geometry;
      expect(geometry.innerRadius, geometry.outerRadius * 0.5);
    });

    testWidgets('a background colour is painted behind the chart',
        (tester) async {
      final base = ImpaktfullUiTheme.getDefault().components.pieChart;
      const background = Color(0xFF00FF00);
      await pumpAccessibilityApp(
        tester,
        Center(
          child: ImpaktfullUiPieChart(
            segments: _segments,
            theme: base.copyWith(
              colors: base.colors.copyWith(background: background),
            ),
          ),
        ),
      );
      expect(_paint, paints..rect(color: background));
    });

    testWidgets('a segment colour wins over the theme', (tester) async {
      await pumpAccessibilityApp(
        tester,
        const Center(
          child: ImpaktfullUiPieChart(
            segments: [
              ImpaktfullUiPieChartSegment(
                title: 'Red',
                value: 1,
                color: Color(0xFFFF0000),
              ),
              ImpaktfullUiPieChartSegment(title: 'Default', value: 1),
            ],
          ),
        ),
      );
      final series =
          ImpaktfullUiTheme.getDefault().components.pieChart.colors.series;
      final painter = _painter(tester);
      expect(painter.segmentColors.first, const Color(0xFFFF0000));
      expect(painter.segmentColors.last, series[1]);
    });
  });
}
