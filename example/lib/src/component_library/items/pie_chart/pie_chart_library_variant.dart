import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/component_library/items/pie_chart/pie_chart_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/widget/component/components_library_variant_descriptor.dart';

const _storage = [
  ImpaktfullUiPieChartSegment(title: 'Photos', value: 25.6),
  ImpaktfullUiPieChartSegment(title: 'Videos', value: 16),
  ImpaktfullUiPieChartSegment(title: 'Apps', value: 12.8),
  ImpaktfullUiPieChartSegment(title: 'Other', value: 9.6),
];

String _gigabytes(double value) => '${value.toStringAsFixed(1)} GB';

class PieChartLibraryVariant
    extends ComponentLibraryVariant<PieChartLibraryPrimaryInputs> {
  const PieChartLibraryVariant();

  @override
  String get title => 'Pie';

  @override
  List<Widget> build(
      BuildContext context, PieChartLibraryPrimaryInputs inputs) {
    return [
      ComponentsLibraryVariantDescriptor(
        child: ImpaktfullUiPieChart(
          segments: _storage,
          showLegend: inputs.showLegend.value ?? true,
          valueFormatter: _gigabytes,
          semanticLabel: 'Storage used per type',
        ),
      ),
    ];
  }

  @override
  PieChartLibraryPrimaryInputs inputs() => PieChartLibraryPrimaryInputs();
}

class PieChartDonutLibraryVariant
    extends ComponentLibraryVariant<PieChartLibraryPrimaryInputs> {
  const PieChartDonutLibraryVariant();

  @override
  String get title => 'Donut';

  @override
  List<Widget> build(
      BuildContext context, PieChartLibraryPrimaryInputs inputs) {
    return [
      ComponentsLibraryVariantDescriptor(
        child: ImpaktfullUiPieChart.donut(
          segments: _storage,
          showLegend: inputs.showLegend.value ?? true,
          valueFormatter: _gigabytes,
          centerTitle: '64 GB',
          centerSubtitle: 'of 128 GB',
          semanticLabel: 'Storage: 64 GB of 128 GB used',
        ),
      ),
    ];
  }

  @override
  PieChartLibraryPrimaryInputs inputs() => PieChartLibraryPrimaryInputs();
}

class PieChartLibraryPrimaryInputs extends PieChartLibraryInputs {}
