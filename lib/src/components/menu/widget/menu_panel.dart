import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/asset/asset_widget.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/touch_feedback/touch_feedback.dart';
import 'package:impaktfull_ui/src/components/menu/menu_style.dart';
import 'package:impaktfull_ui/src/components/menu/model/menu_entry.dart';
import 'package:impaktfull_ui/src/components/popover/widget/popover_surface.dart';

/// The menu of an `ImpaktfullUiContextMenu` and an `ImpaktfullUiActionMenu`:
/// its [entries] on the surface of the menu, as wide as its widest item.
class ImpaktfullUiMenuPanel extends StatelessWidget {
  final List<ImpaktfullUiMenuEntry> entries;
  final ImpaktfullUiMenuTheme theme;

  /// Closes the menu, before the `onTap` of the tapped item is called.
  final VoidCallback onClose;

  const ImpaktfullUiMenuPanel({
    required this.entries,
    required this.theme,
    required this.onClose,
    super.key,
  });

  /// Whether [entries] has an item: a menu without items is not shown.
  static bool hasItems(List<ImpaktfullUiMenuEntry> entries) =>
      entries.any((entry) => entry is ImpaktfullUiMenuItem);

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiPopoverSurface(
      background: theme.colors.background,
      border: theme.colors.border,
      borderWidth: theme.dimens.borderWidth,
      borderRadius: theme.dimens.borderRadius,
      shadow: theme.shadows.menu,
      padding: theme.dimens.padding,
      child: IntrinsicWidth(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final entry in entries)
                switch (entry) {
                  ImpaktfullUiMenuItem() => _ImpaktfullUiMenuItemWidget(
                      item: entry,
                      theme: theme,
                      onClose: onClose,
                    ),
                  ImpaktfullUiMenuDivider() => ExcludeSemantics(
                      child: Padding(
                        padding: theme.dimens.dividerMargin,
                        child: SizedBox(
                          height: theme.dimens.dividerThickness,
                          child: ColoredBox(color: theme.colors.divider),
                        ),
                      ),
                    ),
                },
            ],
          ),
        ),
      ),
    );
  }
}

class _ImpaktfullUiMenuItemWidget extends StatelessWidget {
  final ImpaktfullUiMenuItem item;
  final ImpaktfullUiMenuTheme theme;
  final VoidCallback onClose;

  const _ImpaktfullUiMenuItemWidget({
    required this.item,
    required this.theme,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final onTap = item.onTap;
    final leading = item.leading;
    final shortcut = item.shortcut;
    final isEnabled = onTap != null;
    return MergeSemantics(
      child: Semantics(
        role: SemanticsRole.menuItem,
        enabled: isEnabled,
        child: Opacity(
          opacity: isEnabled ? 1 : theme.dimens.disabledOpacity,
          child: ImpaktfullUiTouchFeedback(
            onTap: onTap == null
                ? null
                : () {
                    onClose();
                    onTap();
                  },
            borderRadius: theme.dimens.itemBorderRadius,
            child: Padding(
              padding: theme.dimens.itemPadding,
              child: Row(
                children: [
                  if (leading != null) ...[
                    ImpaktfullUiAssetWidget(
                      asset: leading,
                      size: theme.dimens.leadingSize,
                      color: item.isDestructive
                          ? theme.colors.iconDestructive
                          : theme.colors.icon,
                    ),
                    SizedBox(width: theme.dimens.itemSpacing),
                  ],
                  Expanded(
                    child: Text(
                      item.title,
                      style: item.isDestructive
                          ? theme.textStyles.titleDestructive
                          : theme.textStyles.title,
                    ),
                  ),
                  if (shortcut != null) ...[
                    SizedBox(width: theme.dimens.shortcutSpacing),
                    Text(
                      shortcut,
                      style: theme.textStyles.shortcut,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
