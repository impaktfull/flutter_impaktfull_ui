import 'package:flutter/foundation.dart';
import 'package:impaktfull_ui/src/models/asset.dart';

/// An entry of the menu of an `ImpaktfullUiContextMenu` or an
/// `ImpaktfullUiActionMenu`: an [ImpaktfullUiMenuItem] or an
/// [ImpaktfullUiMenuDivider].
sealed class ImpaktfullUiMenuEntry {
  const ImpaktfullUiMenuEntry();
}

/// An action in a menu.
///
/// ```dart
/// ImpaktfullUiMenuItem(
///   title: 'Delete',
///   leading: theme.assets.icons.delete,
///   shortcut: '⌘⌫',
///   isDestructive: true,
///   onTap: _onDeleteTapped,
/// )
/// ```
class ImpaktfullUiMenuItem extends ImpaktfullUiMenuEntry {
  /// The text of the item.
  final String title;

  /// An icon in front of the title.
  final ImpaktfullUiAsset? leading;

  /// A text at the end of the item, e.g. the keyboard shortcut of the action
  /// (`⌘C`). It is only shown: register the shortcut itself in your app.
  final String? shortcut;

  /// Shows the item in the destructive color, for an action that removes
  /// something.
  final bool isDestructive;

  /// Called when the item is tapped, after the menu closes. When null, the
  /// item is disabled.
  final VoidCallback? onTap;

  const ImpaktfullUiMenuItem({
    required this.title,
    this.leading,
    this.shortcut,
    this.isDestructive = false,
    this.onTap,
  });
}

/// A line between two groups of items in a menu.
class ImpaktfullUiMenuDivider extends ImpaktfullUiMenuEntry {
  const ImpaktfullUiMenuDivider();
}
