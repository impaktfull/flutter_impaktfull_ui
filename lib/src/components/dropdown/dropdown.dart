import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:impaktfull_ui/src/components/button/button.dart';
import 'package:impaktfull_ui/src/components/dropdown/widget/dropdown_menu_layout.dart';
import 'package:impaktfull_ui/src/components/dropdown/widget/dropdown_overlay.dart';
import 'package:impaktfull_ui/src/components/dropdown/dropdown_style.dart';
import 'package:impaktfull_ui/src/components/list_view/list_view.dart';
import 'package:impaktfull_ui/src/components/overlay_transition/overlay_transition.dart';
import 'package:impaktfull_ui/src/util/animation/animation_util.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'dropdown_style.dart';

/// The edge of the button the dropdown is aligned to.
///
/// Left and right follow the reading direction: in a right-to-left layout
/// (e.g. Arabic or Hebrew) [bottomLeft] aligns the dropdown to the right edge
/// of the button, the start of the reading direction.
///
/// It is where the menu opens when it fits there. A menu that would hang out
/// of the window opens above the button instead, and slides along the edge of
/// the window to stay visible.
enum ImpaktfullUiDropdownAlignment {
  bottomCenter(AlignmentDirectional.bottomCenter),
  bottomLeft(AlignmentDirectional.bottomStart),
  bottomRight(AlignmentDirectional.bottomEnd);

  final AlignmentDirectional _alignment;

  const ImpaktfullUiDropdownAlignment(this._alignment);
}

class ImpaktfullUiDropdownItem<T> {
  final String title;
  final T value;

  const ImpaktfullUiDropdownItem({
    // `title` becomes `required` again in 1.0.0, when `label` is removed.
    String? title,
    @Deprecated('Use title instead. Will be removed in 1.0.0.') String? label,
    required this.value,
  })  : assert(title != null || label != null, 'title is required'),
        title = (title ?? label) as String;

  @Deprecated('Use title instead. Will be removed in 1.0.0.')
  String get label => title;
}

class ImpaktfullUiDropdown<T> extends StatefulWidget {
  final double? childWidth;
  final double? height;
  final Widget? child;
  final WidgetBuilder? button;
  final String? buttonTitle;
  final List<ImpaktfullUiDropdownItem<T>>? items;
  final Widget Function(
    BuildContext context,
    ImpaktfullUiDropdownItem<T> item,
    int index,
    ImpaktfullUiDropdownController controller,
  )? itemBuilder;
  final String? noDataLabel;
  final bool fullWidth;
  final ImpaktfullUiDropdownAlignment alignment;
  final ImpaktfullUiDropdownTheme? theme;
  final ImpaktfullUiDropdownController? controller;

  const ImpaktfullUiDropdown({
    required Widget this.child,
    this.controller,
    this.button,
    String? buttonTitle,
    @Deprecated('Use buttonTitle instead. Will be removed in 1.0.0.')
    String? buttonText,
    this.childWidth,
    this.alignment = ImpaktfullUiDropdownAlignment.bottomCenter,
    this.height = 300,
    this.fullWidth = false,
    this.theme,
    super.key,
  })  : items = null,
        itemBuilder = null,
        noDataLabel = null,
        buttonTitle = buttonTitle ?? buttonText,
        assert(button != null || buttonTitle != null || buttonText != null,
            'Either button or buttonTitle must be provided');

  const ImpaktfullUiDropdown.builder({
    required List<ImpaktfullUiDropdownItem<T>> this.items,
    required this.itemBuilder,
    required String this.noDataLabel,
    this.controller,
    this.button,
    String? buttonTitle,
    @Deprecated('Use buttonTitle instead. Will be removed in 1.0.0.')
    String? buttonText,
    this.childWidth,
    this.alignment = ImpaktfullUiDropdownAlignment.bottomCenter,
    this.height = 300,
    this.fullWidth = false,
    this.theme,
    super.key,
  })  : child = null,
        buttonTitle = buttonTitle ?? buttonText,
        assert(button != null || buttonTitle != null || buttonText != null,
            'Either button or buttonTitle must be provided');

  @Deprecated('Use buttonTitle instead. Will be removed in 1.0.0.')
  String? get buttonText => buttonTitle;

  @override
  @override
  State<ImpaktfullUiDropdown<T>> createState() =>
      _ImpaktfullUiDropdownState<T>();
}

class _ImpaktfullUiDropdownState<T> extends State<ImpaktfullUiDropdown<T>>
    with SingleTickerProviderStateMixin
    implements ImpaktfullUiDropdownControllerListener {
  late ImpaktfullUiDropdownController _controller;

  final _link = LayerLink();
  final OverlayPortalController _tooltipController = OverlayPortalController();
  late AnimationController _animationController;
  Size? _buttonSize;
  Offset? _buttonOffset;
  var _isButtonWidthSyncScheduled = false;
  final _overlayFocusNode = FocusNode(debugLabel: 'ImpaktfullUiDropdown');
  FocusNode? _focusBeforeOpen;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? ImpaktfullUiDropdownController();
    _controller._listener = this;
    // The durations come from the theme in `didChangeDependencies`, which
    // runs before the first build.
    _animationController = AnimationController(vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final componentTheme =
        widget.theme ?? ImpaktfullUiDropdownTheme.of(context);
    _animationController.duration = ImpaktfullUiAnimationUtil.duration(
        context, componentTheme.durations.overlay);
    _animationController.reverseDuration = ImpaktfullUiAnimationUtil.duration(
        context, componentTheme.durations.overlayReverse);
  }

  @override
  void didUpdateWidget(covariant ImpaktfullUiDropdown<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller == widget.controller) return;
    if (_controller._listener == this) {
      _controller._listener = null;
    }
    _controller = widget.controller ?? ImpaktfullUiDropdownController();
    _controller._listener = this;
  }

  @override
  void dispose() {
    if (_controller._listener == this) {
      _controller._listener = null;
    }
    // The overlay is removed together with the OverlayPortal, so there is
    // nothing to animate anymore.
    _animationController.dispose();
    _overlayFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final alignment =
        widget.alignment._alignment.resolve(Directionality.of(context));
    return ImpaktfullUiOverridableComponentBuilder(
      component: widget,
      overrideComponentTheme: widget.theme,
      builder: (context, componentTheme) => PopScope(
        onPopInvokedWithResult: (didPop, result) => _tooltipController.hide(),
        child: CompositedTransformTarget(
          link: _link,
          child: OverlayPortal(
            controller: _tooltipController,
            overlayChildBuilder: (BuildContext context) => GestureDetector(
              onTap: _hide,
              // Screen readers dismiss the dropdown with the dismiss action
              // of the overlay (and the escape key closes it).
              excludeFromSemantics: true,
              child: ColoredBox(
                color: Colors.transparent,
                child: CompositedTransformFollower(
                  link: _link,
                  // The menu is positioned from the top start corner of the
                  // button by `ImpaktfullUiDropdownMenuLayout`, which knows
                  // the window and can move it out of the way of its edges.
                  // rtl-ignore: the follower works in physical coordinates.
                  targetAnchor: Alignment.topLeft,
                  // The menu grows from the center of the button, so it
                  // comes out of the button above and below it alike.
                  child: ImpaktfullUiOverlayTransition(
                    animation: _animationController,
                    theme: componentTheme.transition,
                    // rtl-ignore: the follower works in physical coordinates.
                    alignment: Alignment.topLeft,
                    origin: _buttonSize?.center(Offset.zero),
                    child: CustomSingleChildLayout(
                      delegate: ImpaktfullUiDropdownMenuLayout(
                        buttonSize: _buttonSize ?? Size.zero,
                        buttonOffset: _buttonOffset ?? Offset.zero,
                        windowSize: MediaQuery.sizeOf(context),
                        windowPadding: MediaQuery.paddingOf(context) +
                            MediaQuery.viewInsetsOf(context),
                        spacing: componentTheme.dimens.spacing,
                        margin: componentTheme.dimens.windowMargin,
                        width: widget.childWidth,
                        minWidth: componentTheme.dimens.minWidth,
                        fallbackWidth: componentTheme.dimens.overlayWidth,
                        alignment: alignment,
                      ),
                      child: _buildOverlaySemantics(
                        ImpaktfullUiDropdownOverlay(
                          height: widget.height,
                          theme: componentTheme,
                          borderRadius: componentTheme.dimens.borderRadius,
                          child: Builder(
                            builder: (context) {
                              if (widget.child != null) return widget.child!;
                              return ImpaktfullUiListView<
                                  ImpaktfullUiDropdownItem<T>>.builder(
                                items: widget.items!,
                                itemBuilder: (context, item, index) =>
                                    widget.itemBuilder!(
                                        context, item, index, _controller),
                                placeholderData:
                                    ImpaktfullUiListViewPlaceholderData(
                                  title: widget.noDataLabel!,
                                ),
                                shrinkWrap: true,
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                _scheduleButtonWidthSync();
                // The button announces whether the dropdown is open.
                return MergeSemantics(
                  child: Semantics(
                    expanded: _tooltipController.isShowing,
                    child: Builder(builder: (context) {
                      if (widget.button != null) return widget.button!(context);
                      return ImpaktfullUiButton(
                        onTap: _onTapButton,
                        type: ImpaktfullUiButtonType.secondaryGrey,
                        fullWidth: widget.fullWidth,
                        trailingAsset: _tooltipController.isShowing
                            ? componentTheme.assets.dropUp
                            : componentTheme.assets.dropDown,
                        title: widget.buttonTitle,
                      );
                    }),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  /// The overlay is a dismissible group for screen readers. It takes the
  /// keyboard focus when it opens: the arrow keys and tab move through the
  /// items, escape closes it and gives the focus back to the button.
  Widget _buildOverlaySemantics(Widget child) {
    return Semantics(
      container: true,
      explicitChildNodes: true,
      onDismiss: _hide,
      child: Shortcuts(
        shortcuts: const <ShortcutActivator, Intent>{
          SingleActivator(LogicalKeyboardKey.escape): DismissIntent(),
          SingleActivator(LogicalKeyboardKey.arrowDown): NextFocusIntent(),
          SingleActivator(LogicalKeyboardKey.arrowUp): PreviousFocusIntent(),
        },
        child: Actions(
          actions: <Type, Action<Intent>>{
            DismissIntent: CallbackAction<DismissIntent>(
              onInvoke: (_) => _hide(),
            ),
          },
          child: FocusTraversalGroup(
            child: Focus(
              focusNode: _overlayFocusNode,
              skipTraversal: true,
              child: child,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _hide() async {
    if (!_tooltipController.isShowing) return;
    await _animationController.reverse();
    if (!mounted) return;
    // The dropdown could have been reopened while the reverse animation ran.
    if (_animationController.status != AnimationStatus.dismissed) return;
    _restoreFocus();
    _tooltipController.hide();
    setState(() {});
  }

  Future<void> _open() async {
    if (!mounted) return;
    _measureButton();
    // Show the overlay first so the fade in animation is visible.
    _tooltipController.show();
    setState(() {});
    _moveFocusToOverlay();
    await _animationController.forward();
  }

  /// Keyboard users continue in the dropdown after opening it.
  void _moveFocusToOverlay() {
    _focusBeforeOpen = FocusManager.instance.primaryFocus;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_tooltipController.isShowing) return;
      _overlayFocusNode.requestFocus();
    });
  }

  /// Gives the focus back to the element that had it before the dropdown
  /// opened (the button), when the focus is still in the dropdown.
  void _restoreFocus() {
    final focusBeforeOpen = _focusBeforeOpen;
    _focusBeforeOpen = null;
    final isFocusInOverlay = _overlayFocusNode.hasFocus;
    if (!isFocusInOverlay) return;
    // The element that had the focus can be gone by now: a focus node keeps
    // the context it had, so check that it is still mounted.
    final isFocusBeforeOpenMounted = focusBeforeOpen?.context?.mounted ?? false;
    if (focusBeforeOpen != null && isFocusBeforeOpenMounted) {
      focusBeforeOpen.requestFocus();
    } else {
      _overlayFocusNode.unfocus();
    }
  }

  Future<void> _onTapButton() async {
    if (_tooltipController.isShowing &&
        _animationController.status != AnimationStatus.reverse) {
      await _hide();
    } else {
      await _open();
    }
  }

  /// Moves the dropdown so it ends at the right edge of the button when it is
  /// anchored there, or centers it below the button.
  void _scheduleButtonWidthSync() {
    if (_isButtonWidthSyncScheduled) return;
    _isButtonWidthSyncScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _isButtonWidthSyncScheduled = false;
      _measureButton();
    });
  }

  /// Where the button is and how big it is: the menu is laid out around it,
  /// and it moves when the window is resized or the page scrolls.
  void _measureButton() {
    if (!mounted) return;
    final renderObject = context.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) return;
    final size = renderObject.size;
    final offset = renderObject.localToGlobal(Offset.zero);
    if (size == _buttonSize && offset == _buttonOffset) return;
    setState(() {
      _buttonSize = size;
      _buttonOffset = offset;
    });
  }

  @override
  bool get isOpen => _tooltipController.isShowing;

  @override
  Future<void> closeDropdown() async => _hide();

  @override
  Future<void> openDropdown() async => _open();
}

class ImpaktfullUiDropdownController {
  ImpaktfullUiDropdownControllerListener? _listener;
  bool get isOpen => _listener?.isOpen ?? false;
  Future<void> close() async => _listener?.closeDropdown();

  Future<void> open() async => _listener?.openDropdown();
}

abstract class ImpaktfullUiDropdownControllerListener {
  bool get isOpen;

  Future<void> closeDropdown();

  Future<void> openDropdown();
}
