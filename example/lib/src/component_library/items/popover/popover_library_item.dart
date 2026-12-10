import 'package:impaktfull_ui_example/src/component_library/items/popover/popover_library_variant.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_inputs.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';

class PopoverLibraryItem extends ComponentLibraryItem {
  const PopoverLibraryItem();

  @override
  String get title => 'ImpaktfullUiPopover';

  @override
  List<ComponentLibraryVariant> getComponentVariants() {
    return [
      const PopoverLibraryVariant(),
    ];
  }
}

class PopoverLibraryInputs extends ComponentLibraryInputs {
  @override
  List<ComponentLibraryInputItem> buildInputItems() => [];
}
