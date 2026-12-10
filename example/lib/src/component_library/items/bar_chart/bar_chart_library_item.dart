import 'package:impaktfull_ui_example/src/component_library/items/bar_chart/bar_chart_library_variant.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_inputs.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/inputs/component_library_boolean_input.dart';

class BarChartLibraryItem extends ComponentLibraryItem {
  const BarChartLibraryItem();

  @override
  String get title => 'ImpaktfullUiBarChart';

  @override
  List<ComponentLibraryVariant> getComponentVariants() {
    return [
      const BarChartLibraryVariant(),
    ];
  }
}

class BarChartLibraryInputs extends ComponentLibraryInputs {
  final stacked = ComponentLibraryBoolInput(
    'Stacked',
    initialValue: false,
  );
  final showValues = ComponentLibraryBoolInput(
    'Show values',
    initialValue: false,
  );

  @override
  List<ComponentLibraryInputItem> buildInputItems() => [
        stacked,
        showValues,
      ];
}
