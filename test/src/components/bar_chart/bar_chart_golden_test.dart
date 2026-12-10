import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../../util/golden_test_util.dart';
import '../../../util/golden_test_variant.dart';
import '../_data_display_golden_helpers.dart';

const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];

const _desktop = ImpaktfullUiBarChartSeries(
  title: 'Desktop',
  values: [186, 305, 237, 73, 209, 214],
);
const _mobile = ImpaktfullUiBarChartSeries(
  title: 'Mobile',
  values: [80, 200, 120, 190, 130, 140],
);
const _tablet = ImpaktfullUiBarChartSeries(
  title: 'Tablet',
  values: [40, 60, 50, 45, 70, 65],
);

Widget _chart(ImpaktfullUiBarChart chart) =>
    goldenBox(width: 360, height: 240, child: chart);

void main() {
  setUp(() => setupComponentTest());

  runComponentTest(
    fileName: 'impaktfull_ui_bar_chart',
    columns: 2,
    goldenTests: () => [
      GoldenTest(
        description: 'one series',
        child: _chart(const ImpaktfullUiBarChart(
          categories: _months,
          series: [_desktop],
        )),
      ),
      GoldenTest(
        description: 'grouped series with a legend',
        child: _chart(const ImpaktfullUiBarChart(
          categories: _months,
          series: [_desktop, _mobile],
        )),
      ),
      GoldenTest(
        description: 'stacked',
        child: _chart(const ImpaktfullUiBarChart(
          categories: _months,
          series: [_desktop, _mobile, _tablet],
          stacked: true,
        )),
      ),
      GoldenTest(
        description: 'values',
        child: _chart(const ImpaktfullUiBarChart(
          categories: _months,
          series: [_desktop],
          showValues: true,
        )),
      ),
      GoldenTest(
        description: 'negative values',
        child: _chart(const ImpaktfullUiBarChart(
          categories: _months,
          series: [
            ImpaktfullUiBarChartSeries(
              title: 'Profit',
              values: [12, -8, 20, -15, 5, 18],
            ),
          ],
          showValues: true,
        )),
      ),
      GoldenTest(
        description: 'six series in the default colours',
        child: _chart(ImpaktfullUiBarChart(
          categories: const ['Q1', 'Q2'],
          series: [
            for (var i = 0; i < 6; i++)
              ImpaktfullUiBarChartSeries(
                title: 'Series ${i + 1}',
                values: [10.0 + i * 4, 30.0 - i * 3],
              ),
          ],
        )),
      ),
      GoldenTest(
        description: 'right-to-left',
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: _chart(const ImpaktfullUiBarChart(
            categories: _months,
            series: [_desktop, _mobile],
          )),
        ),
      ),
      GoldenTest(
        description: 'empty',
        child: _chart(const ImpaktfullUiBarChart(
          categories: [],
          series: [],
        )),
      ),
    ],
  );

  runComponentTest(
    fileName: 'impaktfull_ui_bar_chart_tooltip',
    pumpBeforeTest: (tester) async {
      await tester.pumpAndSettle();
      final chart = find.byType(ImpaktfullUiBarChart);
      final rect = tester.getRect(chart);
      // The third month of six, halfway up the chart.
      await tester.tapAt(Offset(rect.left + rect.width * 0.55, rect.center.dy));
      await tester.pumpAndSettle();
    },
    goldenTests: () => [
      GoldenTest(
        description: 'the tooltip of a highlighted category',
        child: _chart(const ImpaktfullUiBarChart(
          categories: _months,
          series: [_desktop, _mobile],
        )),
      ),
    ],
  );
}
