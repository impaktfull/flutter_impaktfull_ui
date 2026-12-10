import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/catalog/catalog.dart';
import 'package:impaktfull_ui_example/src/navigator/navigator.dart';
import 'package:material_ui/material_ui.dart';

/// The searchable list of every component. Placeholder.
class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) => ImpaktfullUiAdaptiveScreen(
        title: 'Catalog',
        builder: (context) => ImpaktfullUiListView(
          children: [
            for (final entry in Catalog.entries)
              ImpaktfullUiListItem(
                title: entry.title,
                onTap: () =>
                    ImpaktfullUiNavigator.instance.goToCatalogEntry(entry),
              ),
          ],
        ),
      );
}
