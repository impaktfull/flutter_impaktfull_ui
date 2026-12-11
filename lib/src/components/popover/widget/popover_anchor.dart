import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/components/popover/model/popover_alignment.dart';
import 'package:impaktfull_ui/src/components/popover/widget/popover_layout.dart';
import 'package:impaktfull_ui/src/util/animation/animation_util.dart';

/// Opens and closes an `ImpaktfullUiPopover` or an `ImpaktfullUiActionMenu`
/// from code, and tells whether it is open.
///
/// It notifies its listeners when the popover opens or closes. Dispose a
/// controller you created yourself.
class ImpaktfullUiPopoverController extends ChangeNotifier {
  ImpaktfullUiPopoverAnchorState? _state;

  /// Whether the popover is open.
  bool get isOpen => _state?.isOpen ?? false;

  /// Opens the popover below (or above) its target.
  Future<void> open() async => _state?.open();

  /// Closes the popover.
  Future<void> close() async => _state?.close();

  /// Opens the popover when it is closed, and closes it when it is open.
  Future<void> toggle() async => isOpen ? close() : open();

  void _notify() => notifyListeners();
}

/// The scale a popover opens from, it grows to its size while it fades in.
const _closedScale = 0.95;

/// The overlay of a popover, a context menu and an action menu: it shows
/// [overlayBuilder] next to its target, in the overlay of the app.
///
/// - It opens below the target (or above it, when there is no room), or at a
///   position in the target with [ImpaktfullUiPopoverAnchorState.openAt].
/// - It closes on a tap outside of it, with escape, with the back button and
///   with the dismiss action of a screen reader.
/// - The keyboard focus moves into it when it opens, and back to the widget
///   that had it when it closes. With [arrowKeysMoveFocus] the arrow keys move
///   the focus, like in a menu.
/// - It fades and scales in with [duration], which is zero with "reduce
///   motion".
class ImpaktfullUiPopoverAnchor extends StatefulWidget {
  final ImpaktfullUiPopoverController? controller;
  final Widget Function(
    BuildContext context,
    ImpaktfullUiPopoverController controller,
  ) targetBuilder;
  final Widget Function(
    BuildContext context,
    ImpaktfullUiPopoverController controller,
  ) overlayBuilder;
  final ImpaktfullUiPopoverAlignment alignment;
  final double spacing;
  final double windowMargin;
  final double minWidth;
  final double maxWidth;
  final Duration duration;
  final SemanticsRole overlayRole;
  final String? overlaySemanticLabel;
  final bool arrowKeysMoveFocus;

  const ImpaktfullUiPopoverAnchor({
    required this.targetBuilder,
    required this.overlayBuilder,
    required this.alignment,
    required this.spacing,
    required this.windowMargin,
    required this.minWidth,
    required this.maxWidth,
    required this.duration,
    required this.overlayRole,
    this.controller,
    this.overlaySemanticLabel,
    this.arrowKeysMoveFocus = false,
    super.key,
  });

  @override
  State<ImpaktfullUiPopoverAnchor> createState() =>
      ImpaktfullUiPopoverAnchorState();
}

class ImpaktfullUiPopoverAnchorState extends State<ImpaktfullUiPopoverAnchor>
    with SingleTickerProviderStateMixin {
  final _link = LayerLink();
  final _portalController = OverlayPortalController();
  final _scopeNode = FocusScopeNode(debugLabel: 'ImpaktfullUiPopover');
  late ImpaktfullUiPopoverController _controller;
  ImpaktfullUiPopoverController? _ownController;
  late final AnimationController _animationController;
  late final CurvedAnimation _curvedAnimation;
  late final Animation<double> _scale;
  FocusNode? _focusBeforeOpen;

  /// Where the popover is anchored, relative to the top left corner of the
  /// target. Null for the target itself.
  Offset? _position;
  Offset _targetOffset = Offset.zero;
  Size _targetSize = Size.zero;
  var _isMeasureScheduled = false;

  bool get isOpen => _portalController.isShowing;

  @override
  void initState() {
    super.initState();
    _attach(widget.controller);
    // The duration is set in `didChangeDependencies`, which runs before the
    // first build: it depends on "reduce motion".
    _animationController = AnimationController(vsync: this);
    _curvedAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
      reverseCurve: Curves.easeIn,
    );
    _scale = Tween<double>(begin: _closedScale, end: 1).animate(
      _curvedAnimation,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateDuration();
  }

  @override
  void didUpdateWidget(covariant ImpaktfullUiPopoverAnchor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) _updateDuration();
    if (oldWidget.controller != widget.controller) {
      _detach();
      _attach(widget.controller);
    }
  }

  @override
  void dispose() {
    _detach();
    _curvedAnimation.dispose();
    _animationController.dispose();
    _scopeNode.dispose();
    super.dispose();
  }

  void _attach(ImpaktfullUiPopoverController? controller) {
    if (controller == null) {
      _ownController = ImpaktfullUiPopoverController();
    }
    _controller = controller ?? _ownController!;
    _controller._state = this;
  }

  void _detach() {
    if (_controller._state == this) _controller._state = null;
    _ownController?.dispose();
    _ownController = null;
  }

  void _updateDuration() {
    final duration = ImpaktfullUiAnimationUtil.duration(
      context,
      widget.duration,
    );
    _animationController.duration = duration;
    _animationController.reverseDuration = duration;
  }

  /// Opens the popover below (or above) the target.
  Future<void> open() => _open(null);

  /// Opens the popover at [globalPosition] (e.g. where the pointer is), which
  /// is a position in the target.
  Future<void> openAt(Offset globalPosition) {
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return _open(null);
    return _open(box.globalToLocal(globalPosition));
  }

  Future<void> _open(Offset? position) async {
    if (!mounted) return;
    _position = position;
    _measureTarget();
    if (!isOpen) _focusBeforeOpen = FocusManager.instance.primaryFocus;
    _portalController.show();
    setState(() {});
    _controller._notify();
    _moveFocusIntoOverlay();
    await _animationController.forward();
  }

  /// Closes the popover, and gives the focus back to the widget that had it
  /// before it opened.
  Future<void> close() async {
    if (!isOpen) return;
    await _animationController.reverse();
    if (!mounted) return;
    // It could have been opened again while it closed.
    if (_animationController.status != AnimationStatus.dismissed) return;
    _restoreFocus();
    _portalController.hide();
    setState(() {});
    _controller._notify();
  }

  void _moveFocusIntoOverlay() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !isOpen) return;
      final first = _scopeNode.traversalDescendants.firstOrNull;
      if (first != null) {
        first.requestFocus();
      } else {
        _scopeNode.requestFocus();
      }
    });
  }

  void _restoreFocus() {
    final focusBeforeOpen = _focusBeforeOpen;
    _focusBeforeOpen = null;
    if (!_scopeNode.hasFocus) return;
    // A widget that left the tree keeps the context of its focus node.
    if (focusBeforeOpen != null &&
        (focusBeforeOpen.context?.mounted ?? false)) {
      focusBeforeOpen.requestFocus();
    } else {
      _scopeNode.unfocus();
    }
  }

  /// Where the target is in the overlay and how big it is: the popover is laid
  /// out around it. The follower moves it along when the target scrolls.
  void _measureTarget() {
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final overlayBox = Overlay.maybeOf(context)?.context.findRenderObject();
    final offset = box.localToGlobal(
      Offset.zero,
      ancestor: overlayBox is RenderBox ? overlayBox : null,
    );
    _targetOffset = offset;
    _targetSize = box.size;
  }

  void _scheduleMeasure() {
    if (_isMeasureScheduled || !isOpen) return;
    _isMeasureScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _isMeasureScheduled = false;
      if (!mounted || !isOpen) return;
      final offset = _targetOffset;
      final size = _targetSize;
      _measureTarget();
      if (offset == _targetOffset && size == _targetSize) return;
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    _scheduleMeasure();
    return PopScope(
      // The back button closes the popover before it closes the screen.
      canPop: !isOpen,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) close();
      },
      child: CompositedTransformTarget(
        link: _link,
        child: OverlayPortal(
          controller: _portalController,
          overlayChildBuilder: _buildOverlay,
          child: widget.targetBuilder(context, _controller),
        ),
      ),
    );
  }

  Widget _buildOverlay(BuildContext context) {
    // The overlay builds again when the window changes size: the target
    // could have moved.
    MediaQuery.sizeOf(context);
    _scheduleMeasure();
    final position = _position;
    final anchor = position == null
        ? Offset.zero & _targetSize
        : Rect.fromLTWH(position.dx, position.dy, 0, 0);
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: close,
            onSecondaryTap: close,
            // Screen readers close it with the dismiss action of the overlay.
            excludeFromSemantics: true,
          ),
        ),
        CompositedTransformFollower(
          link: _link,
          showWhenUnlinked: false,
          // The follower covers the overlay (it is moved back by the offset of
          // the target), so the popover can be anywhere in it and still be
          // hit. `ImpaktfullUiPopoverLayout` resolves the reading direction
          // itself.
          // rtl-ignore: the follower works in physical coordinates.
          targetAnchor: Alignment.topLeft,
          offset: -_targetOffset,
          child: CustomSingleChildLayout(
            delegate: ImpaktfullUiPopoverLayout(
              targetOffset: _targetOffset,
              anchor: anchor,
              windowPadding: MediaQuery.paddingOf(context) +
                  MediaQuery.viewInsetsOf(context),
              // A popover at a position (a context menu) opens right next to
              // the pointer.
              spacing: position == null ? widget.spacing : 0,
              margin: widget.windowMargin,
              minWidth: widget.minWidth,
              maxWidth: widget.maxWidth,
              alignment: widget.alignment,
              textDirection: Directionality.of(context),
            ),
            child: FadeTransition(
              opacity: _curvedAnimation,
              child: ScaleTransition(
                scale: _scale,
                child: _buildKeyboardAndSemantics(
                  Builder(
                    builder: (context) =>
                        widget.overlayBuilder(context, _controller),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildKeyboardAndSemantics(Widget child) {
    return Semantics(
      container: true,
      explicitChildNodes: true,
      role: widget.overlayRole,
      label: widget.overlaySemanticLabel,
      onDismiss: close,
      child: Shortcuts(
        shortcuts: <ShortcutActivator, Intent>{
          const SingleActivator(LogicalKeyboardKey.escape):
              const DismissIntent(),
          if (widget.arrowKeysMoveFocus) ...{
            const SingleActivator(LogicalKeyboardKey.arrowDown):
                const NextFocusIntent(),
            const SingleActivator(LogicalKeyboardKey.arrowUp):
                const PreviousFocusIntent(),
          },
        },
        child: Actions(
          actions: <Type, Action<Intent>>{
            DismissIntent: CallbackAction<DismissIntent>(
              onInvoke: (_) => close(),
            ),
          },
          child: FocusScope(
            node: _scopeNode,
            child: FocusTraversalGroup(child: child),
          ),
        ),
      ),
    );
  }
}
