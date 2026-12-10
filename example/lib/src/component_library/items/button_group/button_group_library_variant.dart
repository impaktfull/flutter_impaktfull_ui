import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/items/button_group/button_group_library_item.dart';
import 'package:impaktfull_ui_example/src/widget/component/components_library_variant_descriptor.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class ButtonGroupLibraryVariant
    extends ComponentLibraryVariant<ButtonGroupLibraryPrimaryInputs> {
  const ButtonGroupLibraryVariant();

  @override
  String get title => 'Default';

  @override
  List<Widget> build(
    BuildContext context,
    ButtonGroupLibraryPrimaryInputs inputs,
  ) {
    final type = inputs.type.value ?? ImpaktfullUiButtonType.secondary;
    return [
      ComponentsLibraryVariantDescriptor(
        title: 'Buttons',
        child: ImpaktfullUiButtonGroup(
          children: [
            for (final title in ['Day', 'Week', 'Month'])
              ImpaktfullUiButton(
                type: type,
                title: title,
                onTap: () {},
              ),
          ],
        ),
      ),
      ComponentsLibraryVariantDescriptor(
        title: 'Buttons and an icon button',
        child: ImpaktfullUiButtonGroup(
          children: [
            ImpaktfullUiButton(
              type: type,
              title: 'Archive',
              onTap: () {},
            ),
            ImpaktfullUiIconButton(
              asset: const ImpaktfullUiAsset.icon(
                PhosphorIconsRegular.dotsThree,
              ),
              tooltip: 'More',
              onTap: () {},
            ),
          ],
        ),
      ),
      ComponentsLibraryVariantDescriptor(
        title: 'With a disabled button (onTap: null)',
        child: ImpaktfullUiButtonGroup(
          children: [
            ImpaktfullUiButton(
              type: type,
              title: 'Undo',
              onTap: () {},
            ),
            ImpaktfullUiButton(
              type: type,
              title: 'Redo',
              onTap: null,
            ),
          ],
        ),
      ),
    ];
  }

  @override
  ButtonGroupLibraryPrimaryInputs inputs() => ButtonGroupLibraryPrimaryInputs();
}

class ButtonGroupLibraryPrimaryInputs extends ButtonGroupLibraryInputs {}
