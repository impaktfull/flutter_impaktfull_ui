import 'package:impaktfull_ui_example/src/catalog/catalog.dart';
import 'package:impaktfull_ui_example/src/screen/components/component_library_item_screen.dart';
import 'package:material_ui/material_ui.dart';

/// The detail page of one component. Placeholder.
class CatalogDetailScreen extends StatelessWidget {
  final CatalogEntry entry;

  const CatalogDetailScreen({
    required this.entry,
    super.key,
  });

  @override
  Widget build(BuildContext context) =>
      ComponentLibraryItemScreen(item: entry.item);
}
