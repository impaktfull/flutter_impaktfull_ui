import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/util/localizations/localizations.dart';

/// The texts of `ImpaktfullUiContextMenu` and `ImpaktfullUiActionMenu`.
class ImpaktfullUiMenuLocalizations extends ImpaktfullUiComponentLocalizations {
  /// The tooltip and semantics label of the button of an action menu.
  final String moreOptions;

  /// The action a screen reader offers on the child of a context menu to open
  /// its menu (there is no right click or long press with a screen reader on
  /// every platform).
  final String showMenu;

  const ImpaktfullUiMenuLocalizations({
    this.moreOptions = 'More options',
    this.showMenu = 'Show menu',
  });

  static ImpaktfullUiMenuLocalizations of(BuildContext context) =>
      ImpaktfullUiLocalizations.of<ImpaktfullUiMenuLocalizations>(context);

  ImpaktfullUiMenuLocalizations copyWith({
    String? moreOptions,
    String? showMenu,
  }) =>
      ImpaktfullUiMenuLocalizations(
        moreOptions: moreOptions ?? this.moreOptions,
        showMenu: showMenu ?? this.showMenu,
      );
}
