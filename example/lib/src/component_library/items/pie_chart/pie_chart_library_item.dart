import 'package:impaktfull_ui_example/src/component_library/items/pie_chart/pie_chart_library_variant.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_inputs.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/inputs/component_library_boolean_input.dart';

class PieChartLibraryItem extends ComponentLibraryItem {
  const PieChartLibraryItem();

  @override
  String get title => 'ImpaktfullUiPieChart';

  @override
  List<ComponentLibraryVariant> getComponentVariants() {
    return [
      const PieChartLibraryVariant(),
      const PieChartDonutLibraryVariant(),
    ];
  }
}

class PieChartLibraryInputs extends ComponentLibraryInputs {
  final showLegend = ComponentLibraryBoolInput(
    'Show legend',
    initialValue: true,
  );

  @override
  List<ComponentLibraryInputItem> buildInputItems() => [
        showLegend,
      ];
}
