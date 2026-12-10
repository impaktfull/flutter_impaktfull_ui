import 'package:impaktfull_ui_example/src/component_library/config/component_library_inputs.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/inputs/component_library_string_input.dart';
import 'package:impaktfull_ui_example/src/component_library/items/kbd/kbd_library_variant.dart';

class KbdLibraryItem extends ComponentLibraryItem {
  const KbdLibraryItem();

  @override
  String get title => 'ImpaktfullUiKbd';

  @override
  List<ComponentLibraryVariant> getComponentVariants() {
    return [
      const KbdLibraryVariant(),
    ];
  }
}

class KbdLibraryInputs extends ComponentLibraryInputs {
  final keys = ComponentLibraryStringInput(
    'Keys (separated by +)',
    initialValue: 'Ctrl+K',
  );

  @override
  List<ComponentLibraryInputItem> buildInputItems() => [
        keys,
      ];
}
