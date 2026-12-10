import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/command_menu/command_menu_style.dart';
import 'package:impaktfull_ui/src/components/command_menu/commander/commander.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'command_menu_style.dart';
export 'commander/src/controller/commander_controller.dart';
export 'commander/src/controller/commander_controller_listener.dart';

/// A window above the app, like the command palette of a code editor: it
/// opens with a keyboard shortcut ([shortcutActivator]) or from code
/// ([controller], or [ImpaktfullUiCommandMenu.of] below the menu).
///
/// The window is usually an `ImpaktfullUiCommandMenuWindow`, built by
/// [builder]. It is shown in the overlay of the navigator above or below the
/// menu.
class ImpaktfullUiCommandMenu extends StatefulWidget {
  /// The keyboard shortcut that opens the menu, and closes it when it is
  /// open. Without one, the menu only opens with its controller.
  final ShortcutActivator? shortcutActivator;
  final Widget child;
  final Widget Function(
      BuildContext context,
      ImpaktfullUiCommandMenuTheme theme,
      ImpaktfullUiCommandMenuController controller) builder;
  final bool autofocus;

  /// Opens and closes the menu from code, e.g. from a "Search" button.
  ///
  /// Without one the menu creates its own. Widgets below the menu read the
  /// controller with [ImpaktfullUiCommandMenu.of].
  final ImpaktfullUiCommandMenuController? controller;
  final ImpaktfullUiCommandMenuTheme? theme;

  const ImpaktfullUiCommandMenu({
    required this.child,
    required this.builder,
    this.shortcutActivator,
    this.controller,
    this.autofocus = false,
    this.theme,
    super.key,
  });

  /// The controller of the closest [ImpaktfullUiCommandMenu] above
  /// [context], to open it from a widget below it:
  /// `ImpaktfullUiCommandMenu.of(context).show()`.
  static ImpaktfullUiCommandMenuController of(BuildContext context) {
    final result = maybeOf(context);
    assert(result != null, 'No ImpaktfullUiCommandMenu found in context');
    return result!;
  }

  /// The controller of the closest [ImpaktfullUiCommandMenu] above
  /// [context], or null when there is none.
  static ImpaktfullUiCommandMenuController? maybeOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<_ImpaktfullUiCommandMenuScope>()
          ?.controller;

  @override
  State<ImpaktfullUiCommandMenu> createState() =>
      _ImpaktfullUiCommandMenuState();
}

class _ImpaktfullUiCommandMenuState extends State<ImpaktfullUiCommandMenu> {
  /// The controller of a menu without [ImpaktfullUiCommandMenu.controller].
  /// It is kept until the menu is removed, also when a controller is passed
  /// later: the menu could get none again.
  ImpaktfullUiCommandMenuController? _ownController;

  ImpaktfullUiCommandMenuController get _controller =>
      widget.controller ??
      (_ownController ??= ImpaktfullUiCommandMenuController());

  @override
  void dispose() {
    // The configurator below already closed the menu and let go of the
    // controller: children are removed before their parent.
    _ownController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    return ImpaktfullUiOverridableComponentBuilder(
      component: widget,
      overrideComponentTheme: widget.theme,
      builder: (context, componentTheme) {
        final shortcutActivator = widget.shortcutActivator;
        return _ImpaktfullUiCommandMenuScope(
          controller: controller,
          child: CommanderConfiguratorWidget(
            commanderController: controller,
            shortcutActivator: shortcutActivator,
            builder: (context) {
              // The window has the focus: the shortcut closes it from there.
              return CallbackShortcuts(
                bindings: <ShortcutActivator, VoidCallback>{
                  if (shortcutActivator != null)
                    shortcutActivator: controller.hide,
                },
                child: _ImpaktfullUiCommandMenuScope(
                  controller: controller,
                  child: widget.builder(context, componentTheme, controller),
                ),
              );
            },
            child: Focus(
              autofocus: widget.autofocus,
              child: widget.child,
            ),
          ),
        );
      },
    );
  }
}

/// Gives the widgets below a menu (and in its window) its controller, see
/// [ImpaktfullUiCommandMenu.of].
class _ImpaktfullUiCommandMenuScope extends InheritedWidget {
  final ImpaktfullUiCommandMenuController controller;

  const _ImpaktfullUiCommandMenuScope({
    required this.controller,
    required super.child,
  });

  @override
  bool updateShouldNotify(_ImpaktfullUiCommandMenuScope oldWidget) =>
      controller != oldWidget.controller;
}
