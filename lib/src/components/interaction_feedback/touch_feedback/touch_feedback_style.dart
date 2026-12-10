import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/focus_feedback/focus_feedback_style.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';

class ImpaktfullUiTouchFeedbackTheme extends ImpaktfullUiComponentTheme {
  /// The overlay on a neutral surface (a card, a list item, a secondary or a
  /// tertiary button, an icon button).
  final ImpaktfullUiTouchFeedbackColorTheme colors;

  /// The overlay on a component with a solid, coloured background, like a
  /// floating action button.
  ///
  /// The overlay of [colors] is a tint of the text of the canvas, which turns
  /// a coloured background muddy in a light theme. The default of this one
  /// lightens the background a little while it is hovered and pressed. A
  /// button with a hover or a pressed colour in its own theme
  /// (`ImpaktfullUiButtonColorTheme.primaryHover`, ...) shows that colour
  /// instead of an overlay.
  final ImpaktfullUiTouchFeedbackColorTheme solidColors;

  /// The ring that `ImpaktfullUiFocusFeedback` draws around a focused
  /// element.
  final ImpaktfullUiFocusRingTheme focusRing;

  /// How a component reacts in time: how it scales down while it is pressed
  /// and how fast its hover overlay fades.
  final ImpaktfullUiTouchFeedbackMotionTheme motion;

  const ImpaktfullUiTouchFeedbackTheme({
    required this.colors,
    this.solidColors = const ImpaktfullUiTouchFeedbackColorTheme(),
    this.focusRing = const ImpaktfullUiFocusRingTheme(),
    this.motion = const ImpaktfullUiTouchFeedbackMotionTheme(),
  });

  /// The touch feedback of a theme that is not built from base tokens: the
  /// overlay colors of the Material [ThemeData], like before this theme
  /// existed, with the default motion.
  static const fallback = ImpaktfullUiTouchFeedbackTheme(
    colors: ImpaktfullUiTouchFeedbackColorTheme(),
    solidColors: ImpaktfullUiTouchFeedbackColorTheme(),
    focusRing: ImpaktfullUiFocusRingTheme(),
    motion: ImpaktfullUiTouchFeedbackMotionTheme(),
  );

  ImpaktfullUiTouchFeedbackTheme copyWith({
    ImpaktfullUiTouchFeedbackColorTheme? colors,
    ImpaktfullUiFocusRingTheme? focusRing,
    ImpaktfullUiTouchFeedbackMotionTheme? motion,
    ImpaktfullUiTouchFeedbackColorTheme? solidColors,
  }) =>
      ImpaktfullUiTouchFeedbackTheme(
        colors: colors ?? this.colors,
        focusRing: focusRing ?? this.focusRing,
        motion: motion ?? this.motion,
        solidColors: solidColors ?? this.solidColors,
      );

  static ImpaktfullUiTouchFeedbackTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.touchFeedback;

  static ImpaktfullUiTouchFeedbackTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiTouchFeedbackTheme(
        // A quiet wash in the color of the text: 3% while hovered, 5% more
        // while pressed. No ink splash: the wash and the press scale are the
        // feedback.
        colors: ImpaktfullUiTouchFeedbackColorTheme(
          hover: colors.text.withValues(alpha: 0.03),
          highlight: colors.text.withValues(alpha: 0.05),
          splash: const Color(0x00000000),
        ),
        // A solid background moves a little towards white: a near black one
        // gets visibly lighter, a near white one becomes white.
        solidColors: const ImpaktfullUiTouchFeedbackColorTheme(
          hover: Color(0x14FFFFFF),
          highlight: Color(0x0FFFFFFF),
          splash: Color(0x00000000),
        ),
        focusRing: const ImpaktfullUiFocusRingTheme(),
        motion: const ImpaktfullUiTouchFeedbackMotionTheme(),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiTouchFeedbackTheme &&
          colors == other.colors &&
          solidColors == other.solidColors &&
          focusRing == other.focusRing &&
          motion == other.motion;

  @override
  int get hashCode => Object.hash(colors, solidColors, focusRing, motion);
}

/// How the touch feedback reacts in time.
///
/// A pressed control (a button, an icon button, a chip, a floating action
/// button) scales to [scale], a pressed surface (a card, a list item) to
/// [surfaceScale]. A surface does not scale by default (1): scaling a whole
/// card moves its edges against its neighbours, its hover and pressed overlay
/// is the feedback. A scale of 1 turns the press feedback off. With "reduce motion" on
/// (`MediaQuery.disableAnimations`) nothing scales and the overlays change at
/// once.
class ImpaktfullUiTouchFeedbackMotionTheme {
  /// The default curve of impaktfull: `cubic-bezier(.22, 1, .36, 1)`, a
  /// quick start that settles softly.
  static const easeOutSoft = Cubic(0.22, 1, 0.36, 1);

  /// The scale of a pressed control: a button, an icon button, a chip, a
  /// floating action button.
  final double scale;

  /// The scale of a pressed surface: a card, a list item. 1 (no scale) by
  /// default.
  final double surfaceScale;

  /// How long a component takes to scale down when it is pressed. Press
  /// feedback stays under 100ms, or it feels late.
  final Duration pressDuration;

  /// How long a component takes to scale back up when it is released.
  ///
  /// A quick tap first finishes scaling down, so it is always visible.
  final Duration releaseDuration;

  /// How long the hover overlay takes to fade in and out.
  final Duration hoverDuration;

  /// The curve of the scale, in both directions.
  final Curve curve;

  const ImpaktfullUiTouchFeedbackMotionTheme({
    this.scale = 0.97,
    this.surfaceScale = 1,
    this.pressDuration = const Duration(milliseconds: 90),
    this.releaseDuration = const Duration(milliseconds: 150),
    this.hoverDuration = const Duration(milliseconds: 150),
    this.curve = easeOutSoft,
  });

  ImpaktfullUiTouchFeedbackMotionTheme copyWith({
    Curve? curve,
    Duration? hoverDuration,
    Duration? pressDuration,
    Duration? releaseDuration,
    double? scale,
    double? surfaceScale,
  }) =>
      ImpaktfullUiTouchFeedbackMotionTheme(
        curve: curve ?? this.curve,
        hoverDuration: hoverDuration ?? this.hoverDuration,
        pressDuration: pressDuration ?? this.pressDuration,
        releaseDuration: releaseDuration ?? this.releaseDuration,
        scale: scale ?? this.scale,
        surfaceScale: surfaceScale ?? this.surfaceScale,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiTouchFeedbackMotionTheme &&
          scale == other.scale &&
          surfaceScale == other.surfaceScale &&
          pressDuration == other.pressDuration &&
          releaseDuration == other.releaseDuration &&
          hoverDuration == other.hoverDuration &&
          curve == other.curve;

  @override
  int get hashCode => Object.hash(scale, surfaceScale, pressDuration,
      releaseDuration, hoverDuration, curve);
}

/// The colors of the touch feedback, named after the colors of an InkWell.
/// When a color is null, the color of the Material `ThemeData` is used.
///
/// While a pointer hovers over an element and presses it, both [hover] and
/// [highlight] are drawn: [highlight] is what pressing adds.
class ImpaktfullUiTouchFeedbackColorTheme {
  /// The overlay while the element is pressed (`highlightColor`).
  final Color? highlight;

  /// The overlay while a pointer hovers over the element (`hoverColor`).
  final Color? hover;

  /// The overlay while the element has keyboard focus and `useFocusColor` is
  /// true. When null, the `hoverColor` of the Material `ThemeData` is used.
  final Color? focus;

  /// The ink splash on Android (`splashColor`). Other platforms show no
  /// splash, and neither does Android when it is transparent (the default
  /// theme): the [highlight] overlay is the feedback of a press then.
  final Color? splash;

  const ImpaktfullUiTouchFeedbackColorTheme({
    this.highlight,
    this.hover,
    this.focus,
    this.splash,
  });

  ImpaktfullUiTouchFeedbackColorTheme copyWith({
    Color? focus,
    Color? highlight,
    Color? hover,
    Color? splash,
  }) =>
      ImpaktfullUiTouchFeedbackColorTheme(
        focus: focus ?? this.focus,
        highlight: highlight ?? this.highlight,
        hover: hover ?? this.hover,
        splash: splash ?? this.splash,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiTouchFeedbackColorTheme &&
          highlight == other.highlight &&
          hover == other.hover &&
          focus == other.focus &&
          splash == other.splash;

  @override
  int get hashCode => Object.hash(highlight, hover, focus, splash);
}
