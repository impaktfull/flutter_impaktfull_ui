import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/menu/menu.dart';
import 'package:impaktfull_ui/src/components/menu/widget/menu_anchor.dart';
import 'package:impaktfull_ui/src/components/menu/widget/menu_panel.dart';
import 'package:impaktfull_ui/src/components/popover/model/popover_alignment.dart';
import 'package:impaktfull_ui/src/components/popover/widget/popover_anchor.dart';
import 'package:impaktfull_ui/src/util/device_util/device_util.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'package:impaktfull_ui/src/components/menu/menu.dart';

/// Shows a menu of [items] for [child] where the pointer is: on a right click
/// (a secondary click) with a mouse, and on a long press with touch.
///
/// - With the keyboard, the context menu key and shift + F10 open the menu
///   below [child] while the focus is in it. Screen readers offer a "Show
///   menu" action on it.
/// - In the menu, the arrow keys move between the items, enter and space
///   activate the focused item and escape closes the menu.
/// - On the web, the menu of the browser does not open over [child].
///
/// ```dart
/// ImpaktfullUiContextMenu(
///   items: [
///     ImpaktfullUiMenuItem(title: 'Copy', shortcut: '⌘C', onTap: _onCopyTapped),
///     const ImpaktfullUiMenuDivider(),
///     ImpaktfullUiMenuItem(title: 'Delete', isDestructive: true, onTap: _onDeleteTapped),
///   ],
///   child: const FileTile(),
/// )
/// ```
class ImpaktfullUiContextMenu extends StatefulWidget {
  /// The widget the menu belongs to.
  final Widget child;

  /// The items and dividers of the menu. The menu does not open without an
  /// [ImpaktfullUiMenuItem].
  final List<ImpaktfullUiMenuEntry> items;

  final ImpaktfullUiMenuLocalizations? localizations;
  final ImpaktfullUiMenuTheme? theme;

  const ImpaktfullUiContextMenu({
    required this.child,
    required this.items,
    this.localizations,
    this.theme,
    super.key,
  });

  @override
  State<ImpaktfullUiContextMenu> createState() =>
      _ImpaktfullUiContextMenuState();
}

class _ImpaktfullUiContextMenuState extends State<ImpaktfullUiContextMenu> {
  final _anchorKey = GlobalKey<ImpaktfullUiPopoverAnchorState>();
  var _hasDisabledBrowserContextMenu = false;

  bool get _hasItems => ImpaktfullUiMenuPanel.hasItems(widget.items);

  @override
  void dispose() {
    _enableBrowserContextMenu();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations =
        widget.localizations ?? ImpaktfullUiMenuLocalizations.of(context);
    return ImpaktfullUiOverridableComponentBuilder(
      component: widget,
      overrideComponentTheme: widget.theme,
      builder: (context, componentTheme) => ImpaktfullUiMenuAnchor(
        anchorKey: _anchorKey,
        entries: widget.items,
        theme: componentTheme,
        alignment: ImpaktfullUiPopoverAlignment.start,
        targetBuilder: (context, controller) {
          if (!_hasItems) return widget.child;
          return Semantics(
            expanded: controller.isOpen,
            onLongPress: _open,
            customSemanticsActions: {
              CustomSemanticsAction(label: localizations.showMenu): _open,
            },
            child: CallbackShortcuts(
              bindings: {
                const SingleActivator(LogicalKeyboardKey.contextMenu): _open,
                const SingleActivator(LogicalKeyboardKey.f10, shift: true):
                    _open,
              },
              child: MouseRegion(
                onEnter: _onPointerEnter,
                onExit: _onPointerExit,
                child: GestureDetector(
                  // The whole child is the area of the menu, also where it
                  // has nothing to hit.
                  behavior: HitTestBehavior.opaque,
                  onSecondaryTapUp: (details) =>
                      _openAt(details.globalPosition),
                  onLongPressStart: (details) =>
                      _openAt(details.globalPosition),
                  // The semantics actions above open it for screen readers.
                  excludeFromSemantics: true,
                  child: widget.child,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// Opens the menu below the child, for the keyboard and screen readers.
  void _open() => _anchorKey.currentState?.open();

  /// Opens the menu where the pointer is.
  void _openAt(Offset globalPosition) =>
      _anchorKey.currentState?.openAt(globalPosition);

  /// The browser shows its own menu on a right click, over the menu of this
  /// widget: it is turned off while the pointer is over the child.
  void _onPointerEnter(PointerEnterEvent event) {
    if (!DeviceUtil.isWeb() || _hasDisabledBrowserContextMenu) return;
    // BrowserContextMenu asserts that it runs on the web: these lines only
    // run in the browser (tool/test_web.sh), not in the coverage run on the
    // Dart VM.
    // coverage:ignore-start
    if (!BrowserContextMenu.enabled) return;
    _hasDisabledBrowserContextMenu = true;
    BrowserContextMenu.disableContextMenu();
    // coverage:ignore-end
  }

  void _onPointerExit(PointerExitEvent event) => _enableBrowserContextMenu();

  void _enableBrowserContextMenu() {
    if (!_hasDisabledBrowserContextMenu) return;
    // Only on the web, see _onPointerEnter.
    // coverage:ignore-start
    _hasDisabledBrowserContextMenu = false;
    BrowserContextMenu.enableContextMenu();
    // coverage:ignore-end
  }
}
