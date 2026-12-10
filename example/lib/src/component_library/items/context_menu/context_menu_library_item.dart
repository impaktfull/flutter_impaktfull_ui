import 'package:impaktfull_ui_example/src/component_library/items/context_menu/context_menu_library_variant.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_inputs.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';

class ContextMenuLibraryItem extends ComponentLibraryItem {
  const ContextMenuLibraryItem();

  @override
  String get title => 'ImpaktfullUiContextMenu';

  @override
  List<ComponentLibraryVariant> getComponentVariants() {
    return [
      const ContextMenuLibraryVariant(),
    ];
  }
}

class ContextMenuLibraryInputs extends ComponentLibraryInputs {
  @override
  List<ComponentLibraryInputItem> buildInputItems() => [];
}
