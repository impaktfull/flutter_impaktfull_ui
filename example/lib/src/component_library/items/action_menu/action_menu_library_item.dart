import 'package:impaktfull_ui_example/src/component_library/items/action_menu/action_menu_library_variant.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_inputs.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';

class ActionMenuLibraryItem extends ComponentLibraryItem {
  const ActionMenuLibraryItem();

  @override
  String get title => 'ImpaktfullUiActionMenu';

  @override
  List<ComponentLibraryVariant> getComponentVariants() {
    return [
      const ActionMenuLibraryVariant(),
    ];
  }
}

class ActionMenuLibraryInputs extends ComponentLibraryInputs {
  @override
  List<ComponentLibraryInputItem> buildInputItems() => [];
}
