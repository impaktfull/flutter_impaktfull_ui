import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/component_library/items/context_menu/context_menu_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';

class ContextMenuLibraryVariant
    extends ComponentLibraryVariant<ContextMenuLibraryPrimaryInputs> {
  const ContextMenuLibraryVariant();

  @override
  String get title => 'Default';

  @override
  List<Widget> build(
      BuildContext context, ContextMenuLibraryPrimaryInputs inputs) {
    final theme = ImpaktfullUiTheme.of(context);
    return [
      ImpaktfullUiContextMenu(
        items: [
          ImpaktfullUiMenuItem(
            title: 'Copy',
            leading: theme.assets.icons.copy,
            shortcut: '⌘C',
            onTap: () => ImpaktfullUiNotification.show(title: 'Copied'),
          ),
          ImpaktfullUiMenuItem(
            title: 'Share',
            leading: theme.assets.icons.share,
            onTap: () => ImpaktfullUiNotification.show(title: 'Shared'),
          ),
          ImpaktfullUiMenuItem(
            title: 'Download',
            leading: theme.assets.icons.cloudDownload,
          ),
          const ImpaktfullUiMenuDivider(),
          ImpaktfullUiMenuItem(
            title: 'Delete',
            leading: theme.assets.icons.delete,
            shortcut: '⌘⌫',
            isDestructive: true,
            onTap: () => ImpaktfullUiNotification.show(title: 'Deleted'),
          ),
        ],
        child: ImpaktfullUiCard(
          child: SizedBox(
            height: 120,
            child: Center(
              child: Text(
                'Right click or long press here',
                style: theme.textStyles.onCard.text.small,
              ),
            ),
          ),
        ),
      ),
    ];
  }

  @override
  ContextMenuLibraryPrimaryInputs inputs() => ContextMenuLibraryPrimaryInputs();
}

class ContextMenuLibraryPrimaryInputs extends ContextMenuLibraryInputs {}
