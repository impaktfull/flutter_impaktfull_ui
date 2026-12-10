import 'package:flutter/widgets.dart';

/// How an overlay (the menu of a dropdown, a tooltip, a modal, the command
/// menu) enters and leaves: it fades in while it grows from [scale] to its
/// size and moves from [offset] to its place, and it fades out the other way.
///
/// The durations are tokens of the component (the `durations` of its theme).
/// With "reduce motion" on (`MediaQuery.disableAnimations`) an overlay
/// appears and disappears at once.
class ImpaktfullUiOverlayTransitionTheme {
  /// The scale an overlay starts from. 1 does not scale.
  final double scale;

  /// Where an overlay starts, relative to its place, in logical pixels:
  /// `Offset(0, 8)` starts 8 pixels lower and moves up. [Offset.zero] does
  /// not move.
  final Offset offset;

  /// The curve while an overlay enters: by default the curve of impaktfull,
  /// `cubic-bezier(.22, 1, .36, 1)`, a quick start that settles softly.
  final Curve curve;

  /// The curve while an overlay leaves: it accelerates out of the way.
  final Curve reverseCurve;

  const ImpaktfullUiOverlayTransitionTheme({
    this.scale = 0.95,
    this.offset = Offset.zero,
    this.curve = const Cubic(0.22, 1, 0.36, 1),
    this.reverseCurve = Curves.easeInCubic,
  });

  ImpaktfullUiOverlayTransitionTheme copyWith({
    Curve? curve,
    Offset? offset,
    Curve? reverseCurve,
    double? scale,
  }) =>
      ImpaktfullUiOverlayTransitionTheme(
        curve: curve ?? this.curve,
        offset: offset ?? this.offset,
        reverseCurve: reverseCurve ?? this.reverseCurve,
        scale: scale ?? this.scale,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiOverlayTransitionTheme &&
          scale == other.scale &&
          offset == other.offset &&
          curve == other.curve &&
          reverseCurve == other.reverseCurve;

  @override
  int get hashCode => Object.hash(scale, offset, curve, reverseCurve);
}
