import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/items/breadcrumbs/breadcrumbs_library_item.dart';
import 'package:impaktfull_ui_example/src/widget/component/components_library_variant_descriptor.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class BreadcrumbsLibraryVariant
    extends ComponentLibraryVariant<BreadcrumbsLibraryPrimaryInputs> {
  const BreadcrumbsLibraryVariant();

  @override
  String get title => 'Default';

  @override
  List<Widget> build(
    BuildContext context,
    BreadcrumbsLibraryPrimaryInputs inputs,
  ) {
    List<ImpaktfullUiBreadcrumbItem> items(List<String> titles) => [
          for (final (index, title) in titles.indexed)
            ImpaktfullUiBreadcrumbItem(
              title: title,
              onTap: index == titles.length - 1 ? null : () {},
            ),
        ];
    return [
      ComponentsLibraryVariantDescriptor(
        title: 'Default',
        child: ImpaktfullUiBreadcrumbs(
          items: items(['Home', 'Settings', 'Profile']),
        ),
      ),
      ComponentsLibraryVariantDescriptor(
        title: 'With a leading icon',
        child: ImpaktfullUiBreadcrumbs(
          items: [
            ImpaktfullUiBreadcrumbItem(
              title: 'Home',
              leading: const ImpaktfullUiAsset.icon(PhosphorIconsRegular.house),
              onTap: () {},
            ),
            const ImpaktfullUiBreadcrumbItem(title: 'Invoices'),
          ],
        ),
      ),
      ComponentsLibraryVariantDescriptor(
        title: 'Collapsed (maxItems)',
        child: ImpaktfullUiBreadcrumbs(
          maxItems: inputs.maxItems.value ?? 3,
          items: items(['Home', 'Projects', 'Website', 'Pages', 'About']),
        ),
      ),
    ];
  }

  @override
  BreadcrumbsLibraryPrimaryInputs inputs() => BreadcrumbsLibraryPrimaryInputs();
}

class BreadcrumbsLibraryPrimaryInputs extends BreadcrumbsLibraryInputs {}
