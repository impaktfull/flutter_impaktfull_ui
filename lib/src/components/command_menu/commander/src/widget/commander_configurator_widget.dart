import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/command_menu/commander/src/controller/commander_controller.dart';
import 'package:impaktfull_ui/src/components/command_menu/commander/src/controller/commander_controller_listener.dart';

class CommanderConfiguratorWidget extends StatefulWidget {
  final Widget child;
  final ImpaktfullUiCommandMenuController? commanderController;
  final WidgetBuilder builder;

  /// Opens and closes the menu. Without one, only the controller does.
  final ShortcutActivator? shortcutActivator;

  const CommanderConfiguratorWidget({
    required this.child,
    required this.builder,
    this.shortcutActivator,
    this.commanderController,
    super.key,
  });

  @override
  State<CommanderConfiguratorWidget> createState() =>
      _CommanderConfiguratorWidgetState();
}

class _CommanderConfiguratorWidgetState
    extends State<CommanderConfiguratorWidget>
    implements ImpaktfullUiCommandMenuListener {
  /// Counts the builds of this widget. The window is in the overlay of the
  /// navigator, not below this widget: it is built again when this widget
  /// is (new results, a new theme), see [didUpdateWidget].
  final _builds = ValueNotifier<int>(0);

  ImpaktfullUiCommandMenuController get commanderController =>
      widget.commanderController ?? ImpaktfullUiCommandMenuController.instance;

  @override
  void initState() {
    super.initState();
    commanderController.attach(this);
  }

  @override
  void didUpdateWidget(covariant CommanderConfiguratorWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldController = oldWidget.commanderController ??
        ImpaktfullUiCommandMenuController.instance;
    if (oldController != commanderController) {
      // Closes the window of the old controller: it can no longer be closed
      // through the new one.
      oldController.detach(this);
      commanderController.attach(this);
    }
    if (commanderController.isOpen) {
      // The overlay can not be built again while this widget is built.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _builds.value++;
      }, debugLabel: 'ImpaktfullUiCommandMenu.rebuildWindow');
    }
  }

  @override
  void dispose() {
    commanderController.detach(this);
    _builds.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shortcutActivator = widget.shortcutActivator;
    // Also without a shortcut, so the child keeps its state when one is
    // added or removed.
    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        if (shortcutActivator != null) shortcutActivator: _onShortcutActivated,
      },
      child: widget.child,
    );
  }

  @override
  OverlayState? getOverlayState() {
    var navigator = Navigator.maybeOf(context);
    void visitor(Element element) {
      if (navigator != null) return;
      if (element.widget is Navigator) {
        navigator = (element as StatefulElement).state as NavigatorState?;
      } else {
        element.visitChildElements(visitor);
      }
    }

    context.visitChildElements(visitor);

    assert(navigator != null,
        '''It looks like you are not using Navigator in your app.
         Did you wrapped you app widget like this?
         CommanderConfiguratorWidget(
           app: MaterialApp(
             title: 'Commander Example',
             home: HomeScren(),
           ),
         )
      ''');
    return navigator?.overlay;
  }

  @override
  void notifyListeners() {
    if (!mounted) return;
    setState(() {});
  }

  void _onShortcutActivated() => commanderController.toggle();

  @override
  Widget buildCommander(BuildContext context) => ValueListenableBuilder<int>(
        valueListenable: _builds,
        builder: (context, _, __) => widget.builder(context),
      );
}
