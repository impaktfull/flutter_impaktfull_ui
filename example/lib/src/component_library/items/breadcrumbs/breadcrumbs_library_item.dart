import 'package:impaktfull_ui_example/src/component_library/config/component_library_inputs.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/inputs/component_library_int_input.dart';
import 'package:impaktfull_ui_example/src/component_library/items/breadcrumbs/breadcrumbs_library_variant.dart';

class BreadcrumbsLibraryItem extends ComponentLibraryItem {
  const BreadcrumbsLibraryItem();

  @override
  String get title => 'ImpaktfullUiBreadcrumbs';

  @override
  List<ComponentLibraryVariant> getComponentVariants() {
    return [
      const BreadcrumbsLibraryVariant(),
    ];
  }
}

class BreadcrumbsLibraryInputs extends ComponentLibraryInputs {
  final maxItems = ComponentLibraryIntInput(
    'Max items (collapsed path)',
    initialValue: 3,
    min: 2,
  );

  @override
  List<ComponentLibraryInputItem> buildInputItems() => [
        maxItems,
      ];
}
