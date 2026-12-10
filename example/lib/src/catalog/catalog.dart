import 'package:impaktfull_ui_example/src/catalog/catalog_entries.dart';
import 'package:impaktfull_ui_example/src/catalog/catalog_snippets.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/playground.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:material_ui/material_ui.dart';

/// The groups of the catalog: the component groups of the documentation.
enum CatalogGroup {
  appAndScreens('App & screens'),
  layout('Layout'),
  navigation('Navigation'),
  buttons('Buttons'),
  inputsAndForms('Inputs & forms'),
  dataDisplay('Data display'),
  media('Media'),
  feedbackAndOverlays('Feedback & overlays'),
  interaction('Interaction');

  final String title;

  const CatalogGroup(this.title);
}

/// A component of the catalog.
class CatalogEntry {
  /// The class name: `ImpaktfullUiButton`.
  final String title;

  /// The name of the component: `Button`, `Bar Chart`.
  final String name;
  final CatalogGroup group;

  /// One sentence about what the component is.
  final String description;

  /// The page of the component in the documentation:
  /// `https://docs.page/impaktfull/flutter_impaktfull_ui/components/<docSlug>`.
  final String? docSlug;

  /// Its variants in the component library.
  final ComponentLibraryItem? item;

  /// The live preview with knobs, for the most used components.
  final CatalogPlayground Function()? playground;

  /// A preview of a component without variants or a playground.
  final WidgetBuilder? preview;

  const CatalogEntry({
    required this.title,
    required this.name,
    required this.group,
    required this.description,
    this.docSlug,
    this.item,
    this.playground,
    this.preview,
  });

  /// `button`, `bar-chart`: the last segment of `/catalog/<slug>`.
  String get slug => title
      .replaceFirst('ImpaktfullUi', '')
      .replaceAllMapped(
          RegExp(r'(?<=[a-z0-9])[A-Z]'), (m) => '-${m.group(0)!.toLowerCase()}')
      .toLowerCase();

  String? get docUrl => docSlug == null
      ? null
      : 'https://docs.page/impaktfull/flutter_impaktfull_ui/components/$docSlug';

  /// The code of the first example on the page of the component.
  String? get snippet => docSlug == null ? null : catalogSnippets[docSlug];

  bool matches(String query) {
    final words = query.toLowerCase().split(RegExp(r'\s+'))
      ..removeWhere((word) => word.isEmpty);
    final haystack = '$title $name $description ${group.title}'.toLowerCase();
    return words.every(haystack.contains);
  }
}

/// Every component of impaktfull_ui, grouped like the documentation.
abstract final class Catalog {
  static final List<CatalogEntry> entries = [
    for (final group in CatalogGroup.values)
      ...catalogEntries.where((entry) => entry.group == group).toList()
        ..sort((a, b) => a.name.compareTo(b.name)),
  ];

  static CatalogEntry? bySlug(String slug) {
    for (final entry in entries) {
      if (entry.slug == slug) return entry;
    }
    return null;
  }

  /// The entries of [group].
  static List<CatalogEntry> of(CatalogGroup group) =>
      entries.where((entry) => entry.group == group).toList();
}
