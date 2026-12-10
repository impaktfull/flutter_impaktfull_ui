import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/components/overlay_transition/overlay_transition_style.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';

class ImpaktfullUiTooltipTheme extends ImpaktfullUiComponentTheme {
  final ImpaktfullUiTooltipColorTheme colors;
  final ImpaktfullUiTooltipTextStyleTheme textStyles;
  final ImpaktfullUiTooltipDimensTheme dimens;
  final ImpaktfullUiTooltipDurationsTheme durations;
  final ImpaktfullUiTooltipAssetsTheme assets;

  /// How the tooltip enters and leaves: it fades in while it grows. The
  /// durations are [durations].
  final ImpaktfullUiOverlayTransitionTheme transition;

  const ImpaktfullUiTooltipTheme({
    required this.colors,
    required this.textStyles,
    required this.dimens,
    required this.durations,
    required this.assets,
    this.transition = const ImpaktfullUiOverlayTransitionTheme(),
  });

  ImpaktfullUiTooltipTheme copyWith({
    ImpaktfullUiTooltipAssetsTheme? assets,
    ImpaktfullUiTooltipColorTheme? colors,
    ImpaktfullUiTooltipDimensTheme? dimens,
    ImpaktfullUiTooltipDurationsTheme? durations,
    ImpaktfullUiTooltipTextStyleTheme? textStyles,
    ImpaktfullUiOverlayTransitionTheme? transition,
  }) =>
      ImpaktfullUiTooltipTheme(
        assets: assets ?? this.assets,
        colors: colors ?? this.colors,
        dimens: dimens ?? this.dimens,
        durations: durations ?? this.durations,
        textStyles: textStyles ?? this.textStyles,
        transition: transition ?? this.transition,
      );

  static ImpaktfullUiTooltipTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.tooltip;

  static ImpaktfullUiTooltipTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiTooltipTheme(
        colors: ImpaktfullUiTooltipColorTheme(
          background: colors.primary,
        ),
        textStyles: ImpaktfullUiTooltipTextStyleTheme(
          text: textStyles.onPrimary.text.small,
        ),
        dimens: ImpaktfullUiTooltipDimensTheme(
          borderRadius: dimens.borderRadiusSmall,
        ),
        durations: ImpaktfullUiTooltipDurationsTheme(
          wait: durations.long,
        ),
        assets: const ImpaktfullUiTooltipAssetsTheme(),
        transition: const ImpaktfullUiOverlayTransitionTheme(),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiTooltipTheme &&
          colors == other.colors &&
          textStyles == other.textStyles &&
          dimens == other.dimens &&
          durations == other.durations &&
          assets == other.assets &&
          transition == other.transition;

  @override
  int get hashCode =>
      Object.hash(colors, textStyles, dimens, durations, assets, transition);
}

class ImpaktfullUiTooltipColorTheme {
  final Color background;

  const ImpaktfullUiTooltipColorTheme({
    required this.background,
  });

  ImpaktfullUiTooltipColorTheme copyWith({
    Color? background,
  }) =>
      ImpaktfullUiTooltipColorTheme(
        background: background ?? this.background,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiTooltipColorTheme && background == other.background;

  @override
  int get hashCode => background.hashCode;
}

class ImpaktfullUiTooltipTextStyleTheme {
  /// The text in the tooltip.
  ///
  /// The default theme uses `textStyles.onPrimary.text.small`, readable on
  /// its `colors.primary` background in light and in dark. `null` leaves it
  /// to Flutter, whose tooltip text is white in the font of Material. shadcn/ui uses `text-xs` in
  /// `text-primary-foreground`, Ant Design 14 in white.
  final TextStyle? text;

  const ImpaktfullUiTooltipTextStyleTheme({
    this.text,
  });

  ImpaktfullUiTooltipTextStyleTheme copyWith({
    TextStyle? text,
  }) =>
      ImpaktfullUiTooltipTextStyleTheme(
        text: text ?? this.text,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiTooltipTextStyleTheme && text == other.text;

  @override
  int get hashCode => text.hashCode;
}

class ImpaktfullUiTooltipDimensTheme {
  final BorderRadiusGeometry borderRadius;

  /// The padding between the border of the tooltip and its text.
  ///
  /// `null` (the default) leaves it to Flutter. shadcn/ui uses `px-3 py-1.5`,
  /// Ant Design `6px 8px`.
  final EdgeInsetsGeometry? padding;

  /// The space between the tooltip and the widget it belongs to.
  ///
  /// `null` (the default) leaves it to Flutter.
  final EdgeInsetsGeometry? margin;

  const ImpaktfullUiTooltipDimensTheme({
    required this.borderRadius,
    this.padding,
    this.margin,
  });

  ImpaktfullUiTooltipDimensTheme copyWith({
    BorderRadiusGeometry? borderRadius,
    EdgeInsetsGeometry? margin,
    EdgeInsetsGeometry? padding,
  }) =>
      ImpaktfullUiTooltipDimensTheme(
        borderRadius: borderRadius ?? this.borderRadius,
        margin: margin ?? this.margin,
        padding: padding ?? this.padding,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiTooltipDimensTheme &&
          borderRadius == other.borderRadius &&
          margin == other.margin &&
          padding == other.padding;

  @override
  int get hashCode => Object.hash(borderRadius, margin, padding);
}

class ImpaktfullUiTooltipDurationsTheme {
  /// How long a pointer hovers over the widget before the tooltip shows.
  final Duration wait;

  /// How long the tooltip takes to appear.
  final Duration transition;

  /// How long the tooltip takes to disappear.
  final Duration transitionReverse;

  const ImpaktfullUiTooltipDurationsTheme({
    required this.wait,
    this.transition = const Duration(milliseconds: 150),
    this.transitionReverse = const Duration(milliseconds: 100),
  });

  ImpaktfullUiTooltipDurationsTheme copyWith({
    Duration? transition,
    Duration? transitionReverse,
    Duration? wait,
  }) =>
      ImpaktfullUiTooltipDurationsTheme(
        transition: transition ?? this.transition,
        transitionReverse: transitionReverse ?? this.transitionReverse,
        wait: wait ?? this.wait,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiTooltipDurationsTheme &&
          wait == other.wait &&
          transition == other.transition &&
          transitionReverse == other.transitionReverse;

  @override
  int get hashCode => Object.hash(wait, transition, transitionReverse);
}

class ImpaktfullUiTooltipAssetsTheme {
  const ImpaktfullUiTooltipAssetsTheme();

  ImpaktfullUiTooltipAssetsTheme copyWith() =>
      const ImpaktfullUiTooltipAssetsTheme();

  @override
  bool operator ==(Object other) => other is ImpaktfullUiTooltipAssetsTheme;

  @override
  int get hashCode => runtimeType.hashCode;
}
