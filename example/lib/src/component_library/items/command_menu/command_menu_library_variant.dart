import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/component_library/items/command_menu/command_menu_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';

class CommandMenuLibraryVariant
    extends ComponentLibraryVariant<CommandMenuLibraryPrimaryInputs> {
  const CommandMenuLibraryVariant();

  @override
  String get title => 'Default';

  @override
  List<Widget> build(
      BuildContext context, CommandMenuLibraryPrimaryInputs inputs) {
    final theme = ImpaktfullUiTheme.of(context);
    const shortcut = SingleActivator(LogicalKeyboardKey.keyK, meta: true);
    return [
      ImpaktfullUiCommandMenu(
        shortcutActivator: shortcut,
        builder: (context, theme, controller) => ImpaktfullUiCommandMenuWindow(
          onCloseWindow: () => controller.hide(),
          onChanged: (value) => inputs.input.updateState(value),
          hasBlurredBackground: inputs.blurBackground.value ?? false,
          padding: EdgeInsets.zero,
          marginInputField: const EdgeInsetsDirectional.all(16),
          bottomBuilder: (context) {
            if (inputs.input.value == null || inputs.input.value!.isEmpty) {
              return null;
            }
            return ImpaktfullUiListView.builder(
              items: List.generate(100, (i) => '${inputs.input.value}: $i'),
              itemBuilder: (context, item, index) => ImpaktfullUiListItem(
                title: item,
                onTap: () {
                  ImpaktfullUiNotification.show(title: 'On $item tapped');
                  controller.hide();
                },
              ),
              placeholderData: const ImpaktfullUiListViewPlaceholderData(
                title: 'No data found',
              ),
            );
          },
        ),
        child: Focus(
          autofocus: true,
          child: Container(
            color: theme.colors.accent,
            width: double.infinity,
            height: 500,
            padding: const EdgeInsets.all(16),
            alignment: Alignment.center,
            child: ImpaktfullUiAutoLayout.vertical(
              spacing: 16,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // A button below the menu opens it with its controller.
                Builder(
                  builder: (context) => ImpaktfullUiButton(
                    type: ImpaktfullUiButtonType.secondaryGrey,
                    title: 'Search',
                    leadingAsset: theme.assets.icons.search,
                    trailingChild: ImpaktfullUiKbd.shortcut(shortcut),
                    onTap: () => ImpaktfullUiCommandMenu.of(context).show(),
                  ),
                ),
                ImpaktfullUiInputField(
                  value: '',
                  placeholder:
                      'If you are inside this input field, you can use the keyboard shortcut to open the command menu (cmd +k or win +)',
                  onChanged: (value) {},
                ),
              ],
            ),
          ),
        ),
      ),
    ];
  }

  @override
  CommandMenuLibraryPrimaryInputs inputs() => CommandMenuLibraryPrimaryInputs();
}

class CommandMenuLibraryPrimaryInputs extends CommandMenuLibraryInputs {}
