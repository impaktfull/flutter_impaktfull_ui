import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../../util/golden_test_util.dart';
import '../../../util/golden_test_variant.dart';
import '../_data_display_golden_helpers.dart';

const _storage = [
  ImpaktfullUiPieChartSegment(title: 'Photos', value: 25.6),
  ImpaktfullUiPieChartSegment(title: 'Videos', value: 16),
  ImpaktfullUiPieChartSegment(title: 'Apps', value: 12.8),
  ImpaktfullUiPieChartSegment(title: 'Other', value: 9.6),
];

Widget _chart(Widget chart) =>
    goldenBox(width: 280, child: Center(child: chart));

void main() {
  setUp(() => setupComponentTest());

  runComponentTest(
    fileName: 'impaktfull_ui_pie_chart',
    columns: 2,
    goldenTests: () => [
      GoldenTest(
        description: 'pie',
        child: _chart(const ImpaktfullUiPieChart(
          size: 160,
          segments: _storage,
        )),
      ),
      GoldenTest(
        description: 'donut with a title',
        child: _chart(const ImpaktfullUiPieChart.donut(
          size: 160,
          segments: _storage,
          centerTitle: '64 GB',
          centerSubtitle: 'used',
        )),
      ),
      GoldenTest(
        description: 'six segments in the default colours',
        child: _chart(ImpaktfullUiPieChart.donut(
          size: 160,
          holeRatio: 0.5,
          segments: [
            for (var i = 0; i < 6; i++)
              ImpaktfullUiPieChartSegment(
                title: 'Segment ${i + 1}',
                value: 6.0 - i,
              ),
          ],
        )),
      ),
      GoldenTest(
        description: 'one segment and no legend',
        child: _chart(const ImpaktfullUiPieChart(
          size: 160,
          showLegend: false,
          segments: [ImpaktfullUiPieChartSegment(title: 'All', value: 1)],
        )),
      ),
      GoldenTest(
        description: 'right-to-left',
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: _chart(const ImpaktfullUiPieChart.donut(
            size: 160,
            segments: _storage,
          )),
        ),
      ),
      GoldenTest(
        description: 'empty',
        child: _chart(const ImpaktfullUiPieChart.donut(
          size: 160,
          segments: [],
          centerTitle: '0 GB',
        )),
      ),
    ],
  );

  runComponentTest(
    fileName: 'impaktfull_ui_pie_chart_tooltip',
    pumpBeforeTest: (tester) async {
      await tester.pumpAndSettle();
      final chart = find.byType(CustomPaint).last;
      final rect = tester.getRect(chart);
      // The first segment (Photos) starts at the top and goes clockwise.
      await tester.tapAt(rect.center + Offset(rect.width / 3, 0));
      await tester.pumpAndSettle();
    },
    goldenTests: () => [
      GoldenTest(
        description: 'the tooltip of a highlighted segment',
        child: _chart(const ImpaktfullUiPieChart.donut(
          size: 160,
          segments: _storage,
          centerTitle: '64 GB',
        )),
      ),
    ],
  );
}
