import 'package:impaktfull_ui_example/src/component_library/config/component_library_inputs.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/inputs/component_library_double_input.dart';
import 'package:impaktfull_ui_example/src/component_library/inputs/component_library_int_input.dart';
import 'package:impaktfull_ui_example/src/component_library/items/range_slider/range_slider_library_variant.dart';

class RangeSliderLibraryItem extends ComponentLibraryItem {
  const RangeSliderLibraryItem();

  @override
  String get title => 'ImpaktfullUiRangeSlider';

  @override
  List<ComponentLibraryVariant> getComponentVariants() {
    return [
      const RangeSliderLibraryVariant(),
    ];
  }
}

class RangeSliderLibraryInputs extends ComponentLibraryInputs {
  final start = ComponentLibraryDoubleInput(
    'Start',
    initialValue: 20,
    min: 0,
    max: 100,
  );
  final end = ComponentLibraryDoubleInput(
    'End',
    initialValue: 80,
    min: 0,
    max: 100,
  );
  final divisions = ComponentLibraryIntInput(
    'Divisions (0 for none)',
    initialValue: 10,
    min: 0,
  );

  @override
  List<ComponentLibraryInputItem> buildInputItems() => [
        start,
        end,
        divisions,
      ];
}
