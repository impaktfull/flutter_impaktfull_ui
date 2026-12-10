import 'package:flutter/semantics.dart';
import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/components/menu/menu_style.dart';
import 'package:impaktfull_ui/src/components/menu/model/menu_entry.dart';
import 'package:impaktfull_ui/src/components/menu/widget/menu_panel.dart';
import 'package:impaktfull_ui/src/components/popover/model/popover_alignment.dart';
import 'package:impaktfull_ui/src/components/popover/widget/popover_anchor.dart';

/// Shows the menu of [entries] next to the widget of [targetBuilder], with the
/// tokens of [theme]: the overlay of an `ImpaktfullUiContextMenu` and an
/// `ImpaktfullUiActionMenu`.
///
/// The menu has the `menu` role for screen readers, its items the `menuItem`
/// role, and the arrow keys move the focus between its items.
class ImpaktfullUiMenuAnchor extends StatelessWidget {
  final List<ImpaktfullUiMenuEntry> entries;
  final ImpaktfullUiMenuTheme theme;
  final ImpaktfullUiPopoverAlignment alignment;
  final ImpaktfullUiPopoverController? controller;
  final Widget Function(
    BuildContext context,
    ImpaktfullUiPopoverController controller,
  ) targetBuilder;

  /// The key of the anchor, to open the menu at a position with
  /// [ImpaktfullUiPopoverAnchorState.openAt].
  final GlobalKey<ImpaktfullUiPopoverAnchorState>? anchorKey;

  const ImpaktfullUiMenuAnchor({
    required this.entries,
    required this.theme,
    required this.alignment,
    required this.targetBuilder,
    this.controller,
    this.anchorKey,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiPopoverAnchor(
      key: anchorKey,
      controller: controller,
      alignment: alignment,
      spacing: theme.dimens.spacing,
      windowMargin: theme.dimens.windowMargin,
      minWidth: theme.dimens.minWidth,
      maxWidth: theme.dimens.maxWidth,
      duration: theme.durations.overlay,
      // A menu role needs a menu item.
      overlayRole: ImpaktfullUiMenuPanel.hasItems(entries)
          ? SemanticsRole.menu
          : SemanticsRole.none,
      arrowKeysMoveFocus: true,
      targetBuilder: targetBuilder,
      overlayBuilder: (context, controller) => ImpaktfullUiMenuPanel(
        entries: entries,
        theme: theme,
        onClose: controller.close,
      ),
    );
  }
}
