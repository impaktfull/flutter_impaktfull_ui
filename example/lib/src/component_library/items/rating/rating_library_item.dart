import 'package:impaktfull_ui_example/src/component_library/config/component_library_inputs.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/inputs/component_library_boolean_input.dart';
import 'package:impaktfull_ui_example/src/component_library/inputs/component_library_double_input.dart';
import 'package:impaktfull_ui_example/src/component_library/inputs/component_library_enum_input.dart';
import 'package:impaktfull_ui_example/src/component_library/items/rating/rating_library_variant.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

class RatingLibraryItem extends ComponentLibraryItem {
  const RatingLibraryItem();

  @override
  String get title => 'ImpaktfullUiRating';

  @override
  List<ComponentLibraryVariant> getComponentVariants() {
    return [
      const RatingLibraryVariant(),
    ];
  }
}

class RatingLibraryInputs extends ComponentLibraryInputs {
  final value = ComponentLibraryDoubleInput(
    'Value',
    initialValue: 3,
    min: 0,
    max: 5,
  );
  final allowHalf = ComponentLibraryBoolInput(
    'Allow half stars',
    initialValue: false,
  );
  final size = ComponentLibraryEnumInput<ImpaktfullUiRatingSize>(
    'Size',
    options: ImpaktfullUiRatingSize.values,
    initialValue: ImpaktfullUiRatingSize.medium,
  );

  @override
  List<ComponentLibraryInputItem> buildInputItems() => [
        value,
        allowHalf,
        size,
      ];
}
