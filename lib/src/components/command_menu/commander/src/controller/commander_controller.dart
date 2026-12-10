import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/command_menu/commander/src/controller/commander_controller_listener.dart';

/// Opens and closes an `ImpaktfullUiCommandMenu` from code: a "Search" button,
/// an item of a menu, the screen that holds the menu.
///
/// Pass it to the `controller` of the menu, or read the controller of the
/// closest menu above a widget with `ImpaktfullUiCommandMenu.of(context)`. The
/// menu also passes its controller to its `builder`, to close the window with
/// [hide].
///
/// - The keyboard focus moves into the menu when it opens, and back to the
///   widget that had it when it closes.
/// - It notifies its listeners when the menu opens and closes, see [isOpen].
/// - Dispose a controller you created when you no longer need it.
class ImpaktfullUiCommandMenuController extends ChangeNotifier {
  /// A controller that can be shared by the whole app.
  ///
  /// An `ImpaktfullUiCommandMenu` without a `controller` creates a controller
  /// of its own, it does not use this one.
  static final instance = ImpaktfullUiCommandMenuController();

  OverlayEntry? _entry;

  ImpaktfullUiCommandMenuListener? _listener;

  /// The focus scope of the open menu, to know whether the keyboard focus is
  /// still in it when it closes.
  FocusScopeNode? _scopeNode;

  /// The widget that had the keyboard focus when the menu opened.
  FocusNode? _focusBeforeOpen;

  var _isDisposed = false;

  /// Whether the menu is open.
  bool get isOpen => _entry != null;

  /// Whether the menu is open, the same as [isOpen].
  bool get isShowingCommandMenu => isOpen;

  /// Opens the menu when it is closed.
  ///
  /// Does nothing when no menu is built with this controller (yet). The
  /// window is shown in the overlay of the `Navigator` above or below the
  /// menu.
  void show() {
    assert(ChangeNotifier.debugAssertNotDisposed(this));
    // Only one command menu at a time: a second entry could never be hidden.
    if (_entry != null) return;
    final overlayState = _listener?.getOverlayState();
    if (overlayState == null) return;
    _focusBeforeOpen = FocusManager.instance.primaryFocus;
    final entry = OverlayEntry(builder: _buildEntry);
    _entry = entry;
    overlayState.insert(entry);
    _notifyStateChanged();
  }

  /// Closes the menu when it is open, and gives the keyboard focus back to
  /// the widget that had it before the menu opened.
  void hide() {
    final entry = _entry;
    if (entry == null) return;
    _entry = null;
    _restoreFocus();
    entry.remove();
    entry.dispose();
    _notifyStateChanged();
  }

  /// Opens the menu when it is closed, and closes it when it is open.
  void toggle() => isOpen ? hide() : show();

  /// Connects the controller to the menu that shows the window, see
  /// [ImpaktfullUiCommandMenuListener]. `ImpaktfullUiCommandMenu` does this
  /// for you.
  void attach(ImpaktfullUiCommandMenuListener listener) {
    _listener = listener;
  }

  /// Disconnects [listener] (when it is still connected) and closes its menu.
  void detach(ImpaktfullUiCommandMenuListener listener) {
    if (_listener != listener) return;
    // The listener is going away: it is not told that the menu closed.
    _listener = null;
    hide();
  }

  /// Tells the listeners and the attached menu that the menu opened or
  /// closed.
  @override
  void notifyListeners() {
    _listener?.notifyListeners();
    super.notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _listener = null;
    final entry = _entry;
    _entry = null;
    entry?.remove();
    entry?.dispose();
    _focusBeforeOpen = null;
    super.dispose();
  }

  /// Notifies the listeners. While the tree is built or torn down (a menu
  /// that is removed while it is open), a listener can not build again: it is
  /// notified after the frame.
  void _notifyStateChanged() {
    final scheduler = SchedulerBinding.instance;
    if (scheduler.schedulerPhase != SchedulerPhase.persistentCallbacks) {
      notifyListeners();
      return;
    }
    scheduler.addPostFrameCallback((_) {
      if (!_isDisposed) notifyListeners();
    }, debugLabel: 'ImpaktfullUiCommandMenuController.notify');
  }

  void _restoreFocus() {
    final focusBeforeOpen = _focusBeforeOpen;
    _focusBeforeOpen = null;
    // The user moved the focus out of the menu (a result that opened a
    // dialog): it stays there.
    final scopeNode = _scopeNode;
    if (scopeNode == null || !scopeNode.hasFocus) return;
    if (focusBeforeOpen != null &&
        (focusBeforeOpen.context?.mounted ?? false)) {
      focusBeforeOpen.requestFocus();
    } else {
      scopeNode.unfocus();
    }
  }

  Widget _buildEntry(BuildContext context) => _CommandMenuFocusScope(
        controller: this,
        child: _listener?.buildCommander(context) ?? const SizedBox(),
      );
}

/// The window of an open menu: it takes the keyboard focus (when the window
/// does not focus a widget itself) and escape closes it.
class _CommandMenuFocusScope extends StatefulWidget {
  final ImpaktfullUiCommandMenuController controller;
  final Widget child;

  const _CommandMenuFocusScope({
    required this.controller,
    required this.child,
  });

  @override
  State<_CommandMenuFocusScope> createState() => _CommandMenuFocusScopeState();
}

class _CommandMenuFocusScopeState extends State<_CommandMenuFocusScope> {
  final _scopeNode = FocusScopeNode(debugLabel: 'ImpaktfullUiCommandMenu');

  @override
  void initState() {
    super.initState();
    widget.controller._scopeNode = _scopeNode;
    // After the frame that builds the window, and after the autofocus of
    // its widgets (the search field) was applied in a microtask of that
    // frame.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => scheduleMicrotask(_moveFocusIntoMenu),
      debugLabel: 'ImpaktfullUiCommandMenu.focus',
    );
  }

  @override
  void didUpdateWidget(covariant _CommandMenuFocusScope oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      if (oldWidget.controller._scopeNode == _scopeNode) {
        oldWidget.controller._scopeNode = null;
      }
      widget.controller._scopeNode = _scopeNode;
    }
  }

  @override
  void dispose() {
    if (widget.controller._scopeNode == _scopeNode) {
      widget.controller._scopeNode = null;
    }
    _scopeNode.dispose();
    super.dispose();
  }

  void _moveFocusIntoMenu() {
    if (!mounted || _scopeNode.hasFocus) return;
    final first = _scopeNode.traversalDescendants.firstOrNull;
    if (first != null) {
      first.requestFocus();
    } else {
      _scopeNode.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Shortcuts(
      shortcuts: const <ShortcutActivator, Intent>{
        SingleActivator(LogicalKeyboardKey.escape): DismissIntent(),
      },
      // The window can handle escape itself (its `onCloseWindow`), this
      // closes a window that does not.
      child: Actions(
        actions: <Type, Action<Intent>>{
          DismissIntent: CallbackAction<DismissIntent>(
            onInvoke: (_) => widget.controller.hide(),
          ),
        },
        child: FocusScope(
          node: _scopeNode,
          child: widget.child,
        ),
      ),
    );
  }
}
