import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/component_library/items/action_menu/action_menu_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';

class ActionMenuLibraryVariant
    extends ComponentLibraryVariant<ActionMenuLibraryPrimaryInputs> {
  const ActionMenuLibraryVariant();

  @override
  String get title => 'Default';

  @override
  List<Widget> build(
      BuildContext context, ActionMenuLibraryPrimaryInputs inputs) {
    final theme = ImpaktfullUiTheme.of(context);
    final items = [
      ImpaktfullUiMenuItem(
        title: 'Edit',
        leading: theme.assets.icons.edit,
        onTap: () => ImpaktfullUiNotification.show(title: 'Edit'),
      ),
      ImpaktfullUiMenuItem(
        title: 'Duplicate',
        leading: theme.assets.icons.copy,
        onTap: () => ImpaktfullUiNotification.show(title: 'Duplicate'),
      ),
      const ImpaktfullUiMenuDivider(),
      ImpaktfullUiMenuItem(
        title: 'Delete',
        leading: theme.assets.icons.delete,
        isDestructive: true,
        onTap: () => ImpaktfullUiNotification.show(title: 'Delete'),
      ),
    ];
    return [
      Row(
        children: [
          Expanded(
            child: Text(
              'Quarterly report',
              style: theme.textStyles.onCanvas.text.small,
            ),
          ),
          ImpaktfullUiActionMenu(items: items),
        ],
      ),
      ImpaktfullUiActionMenu(
        items: items,
        alignment: ImpaktfullUiPopoverAlignment.start,
        buttonBuilder: (context, controller) => ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.secondaryGrey,
          title: 'Actions',
          trailingAsset: theme.assets.icons.chevronDown,
          onTap: controller.toggle,
        ),
      ),
    ];
  }

  @override
  ActionMenuLibraryPrimaryInputs inputs() => ActionMenuLibraryPrimaryInputs();
}

class ActionMenuLibraryPrimaryInputs extends ActionMenuLibraryInputs {}
