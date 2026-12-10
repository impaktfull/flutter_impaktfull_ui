import 'package:impaktfull_ui_example/src/component_library/config/component_library.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';

/// A component of the catalog. Placeholder API, filled in by the catalog.
class CatalogEntry {
  final String slug;
  final String title;
  final ComponentLibraryItem item;

  const CatalogEntry({
    required this.slug,
    required this.title,
    required this.item,
  });
}

/// Every component of impaktfull_ui, grouped like the documentation.
abstract final class Catalog {
  static final List<CatalogEntry> entries = [
    for (final item in ComponentLibrary.instance.items)
      CatalogEntry(slug: item.slug, title: item.title, item: item),
  ];

  static CatalogEntry? bySlug(String slug) {
    for (final entry in entries) {
      if (entry.slug == slug) return entry;
    }
    return null;
  }
}
