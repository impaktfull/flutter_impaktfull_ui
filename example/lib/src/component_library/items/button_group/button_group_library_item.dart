import 'package:impaktfull_ui_example/src/component_library/config/component_library_inputs.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/inputs/component_library_enum_input.dart';
import 'package:impaktfull_ui_example/src/component_library/items/button_group/button_group_library_variant.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

class ButtonGroupLibraryItem extends ComponentLibraryItem {
  const ButtonGroupLibraryItem();

  @override
  String get title => 'ImpaktfullUiButtonGroup';

  @override
  List<ComponentLibraryVariant> getComponentVariants() {
    return [
      const ButtonGroupLibraryVariant(),
    ];
  }
}

class ButtonGroupLibraryInputs extends ComponentLibraryInputs {
  final type = ComponentLibraryEnumInput<ImpaktfullUiButtonType>(
    'Button type',
    options: ImpaktfullUiButtonType.values,
    initialValue: ImpaktfullUiButtonType.secondary,
  );

  @override
  List<ComponentLibraryInputItem> buildInputItems() => [
        type,
      ];
}
