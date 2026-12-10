import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/touch_feedback/touch_feedback_style.dart';
import 'package:impaktfull_ui/src/util/animation/animation_util.dart';

/// Scales the widget that [builder] returns down to [scale] while it is
/// pressed.
///
/// The builder gets the callback that reports the pressed state (the
/// `onHighlightChanged` of `ImpaktfullUiTouchFeedback`). A quick tap first
/// finishes scaling down before it scales back up, so every press is visible.
/// With "reduce motion" on, nothing scales.
///
/// The transform is always in the tree, also with a [scale] of 1, so a
/// component that becomes disabled or enabled keeps the state of its child.
class ImpaktfullUiPressScale extends StatefulWidget {
  /// The scale while pressed. 1 turns the press feedback off.
  final double scale;

  /// The durations and the curve of the scale. The caller reads it from the
  /// `ImpaktfullUiTouchFeedbackTheme` it resolved.
  final ImpaktfullUiTouchFeedbackMotionTheme theme;

  final Widget Function(
    BuildContext context,
    ValueChanged<bool> onPressedChanged,
  ) builder;

  const ImpaktfullUiPressScale({
    required this.scale,
    required this.theme,
    required this.builder,
    super.key,
  });

  @override
  State<ImpaktfullUiPressScale> createState() => _ImpaktfullUiPressScaleState();
}

class _ImpaktfullUiPressScaleState extends State<ImpaktfullUiPressScale>
    with SingleTickerProviderStateMixin {
  // The durations come from the theme in `didChangeDependencies`, which runs
  // before the first build.
  late final AnimationController _controller = AnimationController(vsync: this);
  late CurvedAnimation _curve;
  late Animation<double> _scale;
  var _isPressed = false;
  var _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    _curve = CurvedAnimation(
      parent: _controller,
      curve: widget.theme.curve,
      reverseCurve: widget.theme.curve.flipped,
    );
    _scale = _curve.drive(Tween<double>(begin: 1, end: widget.scale));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateDurations();
  }

  @override
  void didUpdateWidget(covariant ImpaktfullUiPressScale oldWidget) {
    super.didUpdateWidget(oldWidget);
    final curveChanged = oldWidget.theme.curve != widget.theme.curve;
    if (curveChanged) {
      _curve.dispose();
      _curve = CurvedAnimation(
        parent: _controller,
        curve: widget.theme.curve,
        reverseCurve: widget.theme.curve.flipped,
      );
    }
    if (curveChanged || oldWidget.scale != widget.scale) {
      _scale = _curve.drive(Tween<double>(begin: 1, end: widget.scale));
    }
    _updateDurations();
  }

  void _updateDurations() {
    _reduceMotion = ImpaktfullUiAnimationUtil.reduceMotion(context);
    _controller.duration =
        ImpaktfullUiAnimationUtil.duration(context, widget.theme.pressDuration);
    _controller.reverseDuration = ImpaktfullUiAnimationUtil.duration(
        context, widget.theme.releaseDuration);
    if (_reduceMotion) _controller.value = 0;
  }

  @override
  void dispose() {
    _curve.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onPressedChanged(bool value) {
    // An InkWell reports the end of a press during a build when its callbacks
    // become null (a button that starts loading): animate after that build.
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (mounted) _setPressed(value);
      });
      return;
    }
    _setPressed(value);
  }

  void _setPressed(bool value) {
    if (_isPressed == value) return;
    _isPressed = value;
    if (_reduceMotion || widget.scale == 1) return;
    if (value) {
      _controller.forward();
      return;
    }
    if (_controller.isForwardOrCompleted && !_controller.isCompleted) {
      // A quick tap: finish scaling down first, then scale back up.
      _controller.forward().whenCompleteOrCancel(() {
        if (mounted && !_isPressed) _controller.reverse();
      });
      return;
    }
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: widget.builder(context, _onPressedChanged),
    );
  }
}
