import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/action_menu/action_menu_style.dart';
import 'package:impaktfull_ui/src/components/icon_button/icon_button.dart';
import 'package:impaktfull_ui/src/components/menu/menu.dart';
import 'package:impaktfull_ui/src/components/menu/widget/menu_anchor.dart';
import 'package:impaktfull_ui/src/components/menu/widget/menu_panel.dart';
import 'package:impaktfull_ui/src/components/popover/model/popover_alignment.dart';
import 'package:impaktfull_ui/src/components/popover/widget/popover_anchor.dart';
import 'package:impaktfull_ui/src/components/theme/theme_component_builder.dart';
import 'package:impaktfull_ui/src/models/asset.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'package:impaktfull_ui/src/components/menu/menu.dart';
export 'package:impaktfull_ui/src/components/popover/model/popover_alignment.dart';
export 'package:impaktfull_ui/src/components/popover/widget/popover_anchor.dart'
    show ImpaktfullUiPopoverController;
export 'action_menu_style.dart';

/// A button that opens a menu of actions, e.g. a "more" button next to a row
/// that opens Edit, Duplicate and Delete.
///
/// By default the button is an `ImpaktfullUiIconButton` with the `more` icon
/// of the theme. The menu is the same as the menu of an
/// `ImpaktfullUiContextMenu`: the arrow keys move between its items, enter and
/// space activate the focused item, escape closes it and gives the focus back
/// to the button.
///
/// ```dart
/// ImpaktfullUiActionMenu(
///   items: [
///     ImpaktfullUiMenuItem(title: 'Edit', onTap: _onEditTapped),
///     ImpaktfullUiMenuItem(title: 'Duplicate', onTap: _onDuplicateTapped),
///     const ImpaktfullUiMenuDivider(),
///     ImpaktfullUiMenuItem(title: 'Delete', isDestructive: true, onTap: _onDeleteTapped),
///   ],
/// )
/// ```
class ImpaktfullUiActionMenu extends StatelessWidget {
  /// The items and dividers of the menu. Without an [ImpaktfullUiMenuItem],
  /// the button is disabled.
  final List<ImpaktfullUiMenuEntry> items;

  /// The icon of the default button. Defaults to `assets.more` of the theme.
  final ImpaktfullUiAsset? asset;

  /// The tooltip and semantics label of the default button. Defaults to
  /// `moreOptions` of the [ImpaktfullUiMenuLocalizations].
  final String? tooltip;

  /// Builds your own button instead of the default icon button: call
  /// `controller.toggle` when it is tapped.
  final Widget Function(
    BuildContext context,
    ImpaktfullUiPopoverController controller,
  )? buttonBuilder;

  /// Opens and closes the menu from code.
  final ImpaktfullUiPopoverController? controller;

  /// The edge of the button the menu is aligned to (default: `end`, the menu
  /// opens towards the start of the reading direction).
  final ImpaktfullUiPopoverAlignment alignment;

  final ImpaktfullUiMenuLocalizations? localizations;

  /// The theme of the menu. Defaults to the `ImpaktfullUiMenuTheme` of the
  /// app, which the menu of an `ImpaktfullUiContextMenu` uses as well.
  final ImpaktfullUiMenuTheme? menuTheme;

  final ImpaktfullUiActionMenuTheme? theme;

  const ImpaktfullUiActionMenu({
    required this.items,
    this.asset,
    this.tooltip,
    this.buttonBuilder,
    this.controller,
    this.alignment = ImpaktfullUiPopoverAlignment.end,
    this.localizations,
    this.menuTheme,
    this.theme,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiOverridableComponentBuilder(
      component: this,
      overrideComponentTheme: theme,
      builder: (context, componentTheme) =>
          ImpaktfullUiComponentThemeBuilder<ImpaktfullUiMenuTheme>(
        overrideComponentTheme: menuTheme,
        builder: (context, menuTheme) => ImpaktfullUiMenuAnchor(
          entries: items,
          theme: menuTheme,
          alignment: alignment,
          controller: controller,
          targetBuilder: (context, controller) {
            final buttonBuilder = this.buttonBuilder;
            final Widget button;
            if (buttonBuilder != null) {
              button = buttonBuilder(context, controller);
            } else {
              final localizations = this.localizations ??
                  ImpaktfullUiMenuLocalizations.of(context);
              button = ImpaktfullUiIconButton(
                onTap: ImpaktfullUiMenuPanel.hasItems(items)
                    ? controller.toggle
                    : null,
                asset: asset ?? componentTheme.assets.more,
                tooltip: tooltip ?? localizations.moreOptions,
              );
            }
            // The button announces whether the menu is open.
            return MergeSemantics(
              child: Semantics(
                expanded: controller.isOpen,
                child: button,
              ),
            );
          },
        ),
      ),
    );
  }
}
