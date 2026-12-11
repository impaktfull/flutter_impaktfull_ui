import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/bar_chart/painter/bar_chart_painter.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

const _months = ['Jan', 'Feb', 'Mar'];
const _desktop = ImpaktfullUiBarChartSeries(
  title: 'Desktop',
  values: [100, 300, 200],
);
const _mobile = ImpaktfullUiBarChartSeries(
  title: 'Mobile',
  values: [50, 150, 250],
);

Widget _chart({
  List<String> categories = _months,
  List<ImpaktfullUiBarChartSeries> series = const [_desktop, _mobile],
  bool stacked = false,
  bool showValues = false,
  bool? showLegend,
  double? maxValue,
  String Function(double value)? valueFormatter,
  String? semanticLabel,
  ImpaktfullUiBarChartTheme? theme,
}) =>
    Center(
      child: ImpaktfullUiBarChart(
        width: 300,
        height: 200,
        categories: categories,
        series: series,
        stacked: stacked,
        showValues: showValues,
        showLegend: showLegend,
        maxValue: maxValue,
        valueFormatter: valueFormatter,
        semanticLabel: semanticLabel,
        theme: theme,
      ),
    );

BarChartPainter _painter(WidgetTester tester) => tester
    .widget<CustomPaint>(find.descendant(
      of: find.byType(ImpaktfullUiBarChart),
      matching: find.byWidgetPredicate(
        (widget) => widget is CustomPaint && widget.painter is BarChartPainter,
      ),
    ))
    .painter! as BarChartPainter;

/// The center of the column of the category at [index] in global
/// coordinates.
Offset _categoryCenter(WidgetTester tester, int index) {
  final painter = _painter(tester);
  final paint = find.byWidgetPredicate(
    (widget) => widget is CustomPaint && widget.painter is BarChartPainter,
  );
  final origin = tester.getTopLeft(paint);
  final column = painter.geometry.categoryColumns[index];
  return origin + Offset(column.center.dx, painter.geometry.plot.center.dy);
}

void main() {
  group('semantics', () {
    testWidgets('announces a summary and every bar', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(tester, _chart());
      expect(
        find.semantics.byLabel('Bar chart with 2 series and 3 categories'),
        findsOne,
      );
      expect(find.semantics.byLabel('Jan, Desktop: 100'), findsOne);
      expect(find.semantics.byLabel('Mar, Mobile: 250'), findsOne);
      handle.dispose();
    });

    testWidgets('announces the semantic label and formatted values',
        (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(
        tester,
        _chart(
          semanticLabel: 'Visitors per month',
          valueFormatter: (value) => '${value.round()} visitors',
        ),
      );
      expect(find.semantics.byLabel('Visitors per month'), findsOne);
      expect(find.semantics.byLabel('Feb, Desktop: 300 visitors'), findsOne);
      handle.dispose();
    });

    testWidgets('the bars are read in the order of the data', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(tester, _chart());
      final labels = _painter(tester)
          .semanticsBuilder(const Size(300, 200))
          .map((semantics) => semantics.properties.label)
          .toList();
      expect(labels.first, 'Jan, Desktop: 100');
      expect(labels[1], 'Jan, Mobile: 50');
      expect(labels.last, 'Mar, Mobile: 250');
      handle.dispose();
    });
  });

  group('legend', () {
    testWidgets('is shown for more than one series', (tester) async {
      await pumpAccessibilityApp(tester, _chart());
      expect(find.text('Desktop'), findsOneWidget);
      expect(find.text('Mobile'), findsOneWidget);
    });

    testWidgets('is hidden for one series', (tester) async {
      await pumpAccessibilityApp(tester, _chart(series: const [_desktop]));
      expect(find.text('Desktop'), findsNothing);
    });

    testWidgets('showLegend overrides the default', (tester) async {
      await pumpAccessibilityApp(
        tester,
        _chart(series: const [_desktop], showLegend: true),
      );
      expect(find.text('Desktop'), findsOneWidget);
    });
  });

  group('highlight', () {
    testWidgets('hovering a category shows its tooltip', (tester) async {
      await pumpAccessibilityApp(tester, _chart(showLegend: false));
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(mouse.removePointer);
      await mouse.addPointer(location: Offset.zero);
      await mouse.moveTo(_categoryCenter(tester, 1));
      await tester.pump();
      expect(_painter(tester).highlightedCategory, 1);
      expect(find.text('Feb'), findsOneWidget);
      expect(find.text('300'), findsOneWidget);
      expect(find.text('150'), findsOneWidget);

      await mouse.moveTo(const Offset(1, 1));
      await tester.pump();
      expect(_painter(tester).highlightedCategory, isNull);
      expect(find.text('300'), findsNothing);
    });

    testWidgets('a tap toggles the tooltip', (tester) async {
      await pumpAccessibilityApp(tester, _chart(showLegend: false));
      await tester.tapAt(_categoryCenter(tester, 2));
      await tester.pump();
      expect(_painter(tester).highlightedCategory, 2);
      expect(find.text('250'), findsOneWidget);

      await tester.tapAt(_categoryCenter(tester, 2));
      await tester.pump();
      expect(_painter(tester).highlightedCategory, isNull);
    });

    testWidgets('the arrow keys move the highlight', (tester) async {
      await pumpAccessibilityApp(tester, _chart(showLegend: false));
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(_painter(tester).highlightedCategory, 0);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(_painter(tester).highlightedCategory, 1);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pump();
      expect(_painter(tester).highlightedCategory, 0);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump();
      expect(_painter(tester).highlightedCategory, isNull);
    });

    testWidgets('the arrow keys are mirrored in right-to-left', (tester) async {
      await pumpAccessibilityApp(
        tester,
        _chart(showLegend: false),
        textDirection: TextDirection.rtl,
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pump();
      expect(_painter(tester).highlightedCategory, 0);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pump();
      expect(_painter(tester).highlightedCategory, 1);
    });
  });

  group('highlight updates', () {
    testWidgets('losing the focus removes the highlight', (tester) async {
      await pumpAccessibilityApp(tester, _chart(showLegend: false));
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(_painter(tester).highlightedCategory, 0);

      final focus = FocusManager.instance.primaryFocus!;
      focus.unfocus();
      await tester.pump();
      expect(focus.hasFocus, isFalse);
      await tester.pump();
      expect(_painter(tester).highlightedCategory, isNull);
    });

    testWidgets('a highlighted category that is removed is not highlighted',
        (tester) async {
      await pumpAccessibilityApp(tester, _chart(showLegend: false));
      await tester.tapAt(_categoryCenter(tester, 2));
      await tester.pump();
      expect(_painter(tester).highlightedCategory, 2);

      // Fewer categories: the highlighted one is gone.
      await pumpAccessibilityApp(
        tester,
        _chart(showLegend: false, categories: const ['Jan', 'Feb']),
      );
      expect(_painter(tester).highlightedCategory, isNull);
      expect(find.text('250'), findsNothing);
    });

    testWidgets('a highlighted category that stays keeps its highlight',
        (tester) async {
      await pumpAccessibilityApp(tester, _chart(showLegend: false));
      await tester.tapAt(_categoryCenter(tester, 0));
      await tester.pump();
      await pumpAccessibilityApp(
        tester,
        _chart(showLegend: false, categories: const ['Jan', 'Feb']),
      );
      expect(_painter(tester).highlightedCategory, 0);
    });

    testWidgets('a category without bars has its tooltip on the baseline',
        (tester) async {
      await pumpAccessibilityApp(
        tester,
        _chart(showLegend: false, series: const []),
      );
      await tester.tapAt(_categoryCenter(tester, 1));
      await tester.pump();
      final geometry = _painter(tester).geometry;
      expect(_painter(tester).highlightedCategory, 1);
      final rect = geometry.barsRectOf(1);
      final column = geometry.categoryColumns[1];
      expect(rect.height, 0);
      expect(rect.top, geometry.yOf(0));
      expect(rect.left, column.left);
      expect(rect.right, column.right);
    });
  });

  group('layout', () {
    testWidgets('right-to-left puts the first category at the end',
        (tester) async {
      await pumpAccessibilityApp(
        tester,
        _chart(),
        textDirection: TextDirection.rtl,
      );
      final columns = _painter(tester).geometry.categoryColumns;
      expect(columns.first.left, greaterThan(columns.last.left));
    });

    testWidgets('grouped bars sit next to each other', (tester) async {
      await pumpAccessibilityApp(tester, _chart());
      final geometry = _painter(tester).geometry;
      final jan = geometry.bars.where((bar) => bar.categoryIndex == 0);
      expect(jan.first.right, lessThan(jan.last.left));
    });

    testWidgets('stacked bars sit on top of each other', (tester) async {
      await pumpAccessibilityApp(tester, _chart(stacked: true));
      final geometry = _painter(tester).geometry;
      final jan = geometry.bars.where((bar) => bar.categoryIndex == 0).toList();
      expect(jan.first.left, jan.last.left);
      expect(jan.last.from, 100);
      expect(jan.last.to, 150);
      expect(jan.first.roundedEnd, isFalse);
      expect(jan.last.roundedEnd, isTrue);
      expect(jan.last.onStack, isTrue);
      // The axis fits the highest stack: 450.
      expect(geometry.scale.max, greaterThanOrEqualTo(450));
    });

    testWidgets('negative values stack below the baseline', (tester) async {
      await pumpAccessibilityApp(
        tester,
        _chart(
          stacked: true,
          showValues: true,
          series: const [
            ImpaktfullUiBarChartSeries(title: 'Up', values: [100, -50, 0]),
            ImpaktfullUiBarChartSeries(title: 'Down', values: [-100, -200, 0]),
          ],
        ),
      );
      final geometry = _painter(tester).geometry;
      final feb = geometry.bars.where((bar) => bar.categoryIndex == 1).toList();
      expect(feb.map((bar) => bar.isNegative), [true, true]);
      expect(feb.first.from, 0);
      expect(feb.first.to, -50);
      expect(feb.last.from, -50);
      expect(feb.last.to, -250);
      expect(feb.last.onStack, isTrue);
      expect(feb.last.roundedEnd, isTrue);
      // The axis fits the lowest stack: -250.
      expect(geometry.scale.min, lessThanOrEqualTo(-250));
      // The label of a stack below the baseline is below it.
      final label = geometry.valueLabels[1];
      expect(label.text, '-250');
      expect(label.below, isTrue);
      expect(label.value, -250);
      final jan = geometry.valueLabels[0];
      expect(jan.text, '0');
      expect(jan.below, isFalse);
    });

    testWidgets('a background colour is painted behind the chart',
        (tester) async {
      final theme = ImpaktfullUiTheme.getDefault().components.barChart;
      const background = Color(0xFF00FF00);
      await pumpAccessibilityApp(
        tester,
        _chart(
          theme: theme.copyWith(
            colors: theme.colors.copyWith(background: background),
          ),
        ),
      );
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is CustomPaint && widget.painter is BarChartPainter,
        ),
        paints..rect(color: background),
      );
    });

    testWidgets('maxValue extends the axis', (tester) async {
      await pumpAccessibilityApp(tester, _chart(maxValue: 1000));
      expect(_painter(tester).geometry.scale.max, 1000);
    });

    testWidgets('showValues shows the values', (tester) async {
      await pumpAccessibilityApp(
        tester,
        _chart(series: const [_desktop], showValues: true),
      );
      final labels = _painter(tester).geometry.valueLabels;
      expect(labels.map((label) => label.text), ['100', '300', '200']);
    });

    testWidgets('a missing value is 0', (tester) async {
      await pumpAccessibilityApp(
        tester,
        _chart(series: const [
          ImpaktfullUiBarChartSeries(title: 'Short', values: [1]),
        ]),
      );
      final bars = _painter(tester).geometry.bars;
      expect(bars.map((bar) => bar.value), [1, 0, 0]);
    });

    testWidgets('no categories and no series do not crash', (tester) async {
      await pumpAccessibilityApp(
        tester,
        _chart(categories: const [], series: const []),
      );
      expect(tester.takeException(), isNull);
      expect(_painter(tester).geometry.bars, isEmpty);
    });

    testWidgets('uses the colours of the theme and of a series',
        (tester) async {
      await pumpAccessibilityApp(
        tester,
        _chart(series: const [
          _desktop,
          ImpaktfullUiBarChartSeries(
            title: 'Red',
            values: [1, 2, 3],
            color: Color(0xFFFF0000),
          ),
        ]),
      );
      final theme = ImpaktfullUiTheme.getDefault().components.barChart;
      final painter = _painter(tester);
      expect(painter.seriesColors.first, theme.colors.series.first);
      expect(painter.seriesColors.last, const Color(0xFFFF0000));
    });
  });

  group('animation', () {
    testWidgets('the bars grow in the entrance duration', (tester) async {
      final base = ImpaktfullUiTheme.getDefault().components.barChart;
      await pumpAccessibilityApp(
        tester,
        _chart(
          theme: base.copyWith(
            durations: base.durations.copyWith(
              entrance: const Duration(seconds: 2),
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
        _chart(),
        disableAnimations: true,
        settle: false,
      );
      expect(_painter(tester).progress, 1);
    });
  });
}
