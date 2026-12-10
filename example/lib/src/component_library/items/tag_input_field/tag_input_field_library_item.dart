import 'package:impaktfull_ui_example/src/component_library/config/component_library_inputs.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/inputs/component_library_string_input.dart';
import 'package:impaktfull_ui_example/src/component_library/items/tag_input_field/tag_input_field_library_variant.dart';

class TagInputFieldLibraryItem extends ComponentLibraryItem {
  const TagInputFieldLibraryItem();

  @override
  String get title => 'ImpaktfullUiTagInputField';

  @override
  List<ComponentLibraryVariant> getComponentVariants() {
    return [
      const TagInputFieldLibraryVariant(),
    ];
  }
}

class TagInputFieldLibraryInputs extends ComponentLibraryInputs {
  final label = ComponentLibraryStringInput(
    'Label',
    initialValue: 'Topics',
  );
  final placeholder = ComponentLibraryStringInput(
    'Placeholder',
    initialValue: 'Add a topic',
  );
  final hint = ComponentLibraryStringInput(
    'Hint',
    initialValue: 'Press enter or a comma to add a topic',
  );
  final error = ComponentLibraryStringInput(
    'Error',
  );

  @override
  List<ComponentLibraryInputItem> buildInputItems() => [
        label,
        placeholder,
        hint,
        error,
      ];
}
