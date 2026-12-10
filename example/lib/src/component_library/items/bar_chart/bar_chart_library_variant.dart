import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/component_library/items/bar_chart/bar_chart_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/widget/component/components_library_variant_descriptor.dart';

const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];

class BarChartLibraryVariant
    extends ComponentLibraryVariant<BarChartLibraryPrimaryInputs> {
  const BarChartLibraryVariant();

  @override
  String get title => 'Default';

  @override
  List<Widget> build(
      BuildContext context, BarChartLibraryPrimaryInputs inputs) {
    final stacked = inputs.stacked.value ?? false;
    final showValues = inputs.showValues.value ?? false;
    return [
      ComponentsLibraryVariantDescriptor(
        title: 'One series',
        child: ImpaktfullUiBarChart(
          categories: _months,
          stacked: stacked,
          showValues: showValues,
          series: const [
            ImpaktfullUiBarChartSeries(
              title: 'Visitors',
              values: [186, 305, 237, 73, 209, 214],
            ),
          ],
        ),
      ),
      ComponentsLibraryVariantDescriptor(
        title: 'Three series',
        child: ImpaktfullUiBarChart(
          categories: _months,
          stacked: stacked,
          showValues: showValues,
          semanticLabel: 'Visitors per month on desktop, mobile and tablet',
          series: const [
            ImpaktfullUiBarChartSeries(
              title: 'Desktop',
              values: [186, 305, 237, 73, 209, 214],
            ),
            ImpaktfullUiBarChartSeries(
              title: 'Mobile',
              values: [80, 200, 120, 190, 130, 140],
            ),
            ImpaktfullUiBarChartSeries(
              title: 'Tablet',
              values: [40, 60, 50, 45, 70, 65],
            ),
          ],
        ),
      ),
      ComponentsLibraryVariantDescriptor(
        title: 'Negative values',
        child: ImpaktfullUiBarChart(
          categories: _months,
          stacked: stacked,
          showValues: showValues,
          valueFormatter: (value) => '€${value.round()}K',
          series: const [
            ImpaktfullUiBarChartSeries(
              title: 'Profit',
              values: [12, -8, 20, -15, 5, 18],
            ),
          ],
        ),
      ),
    ];
  }

  @override
  BarChartLibraryPrimaryInputs inputs() => BarChartLibraryPrimaryInputs();
}

class BarChartLibraryPrimaryInputs extends BarChartLibraryInputs {}
