import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/components/overlay_transition/overlay_transition_style.dart';
import 'package:impaktfull_ui/src/util/animation/animation_util.dart';

export 'overlay_transition_style.dart';

/// Fades, scales and moves [child] in with [animation], as the
/// [ImpaktfullUiOverlayTransitionTheme] describes.
///
/// [animation] runs linearly from 0 (hidden) to 1 (shown): the curves of the
/// theme are applied here. With "reduce motion" on, [child] only fades (and
/// the caller gives the animation no duration, so it appears at once).
class ImpaktfullUiOverlayTransition extends StatefulWidget {
  final Animation<double> animation;
  final ImpaktfullUiOverlayTransitionTheme theme;

  /// The point of [child] it grows from.
  final AlignmentGeometry alignment;

  /// An offset from [alignment] for the point it grows from, e.g. the center
  /// of the button that opened it.
  final Offset? origin;

  final Widget child;

  const ImpaktfullUiOverlayTransition({
    required this.animation,
    required this.theme,
    required this.child,
    this.alignment = Alignment.center,
    this.origin,
    super.key,
  });

  @override
  State<ImpaktfullUiOverlayTransition> createState() =>
      _ImpaktfullUiOverlayTransitionState();
}

class _ImpaktfullUiOverlayTransitionState
    extends State<ImpaktfullUiOverlayTransition> {
  late CurvedAnimation _curved;

  @override
  void initState() {
    super.initState();
    _curved = _createCurvedAnimation();
  }

  @override
  void didUpdateWidget(covariant ImpaktfullUiOverlayTransition oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.animation != widget.animation ||
        oldWidget.theme.curve != widget.theme.curve ||
        oldWidget.theme.reverseCurve != widget.theme.reverseCurve) {
      _curved.dispose();
      _curved = _createCurvedAnimation();
    }
  }

  CurvedAnimation _createCurvedAnimation() => CurvedAnimation(
        parent: widget.animation,
        curve: widget.theme.curve,
        reverseCurve: widget.theme.reverseCurve,
      );

  @override
  void dispose() {
    _curved.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = ImpaktfullUiAnimationUtil.reduceMotion(context);
    final theme = widget.theme;
    return AnimatedBuilder(
      animation: _curved,
      // A curve that overshoots does not overshoot the opacity: the alpha of
      // a FadeTransition is clamped.
      child: FadeTransition(opacity: _curved, child: widget.child),
      builder: (context, child) {
        // The same tree in every frame (also at rest), so the state of the
        // child survives the end of the animation.
        final progress = reduceMotion ? 1.0 : _curved.value;
        return Transform.translate(
          offset: Offset.lerp(theme.offset, Offset.zero, progress)!,
          child: Transform.scale(
            scale: lerpDouble(theme.scale, 1, progress)!,
            alignment: widget.alignment,
            origin: widget.origin,
            child: child,
          ),
        );
      },
    );
  }
}
