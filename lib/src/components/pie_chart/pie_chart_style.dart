import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';
import 'package:impaktfull_ui/src/util/chart/chart_palette.dart';
import 'package:impaktfull_ui/src/util/extension/text_style_extension.dart';

class ImpaktfullUiPieChartTheme extends ImpaktfullUiComponentTheme {
  final ImpaktfullUiPieChartAssetsTheme assets;
  final ImpaktfullUiPieChartColorTheme colors;
  final ImpaktfullUiPieChartDimensTheme dimens;
  final ImpaktfullUiPieChartDurationsTheme durations;
  final ImpaktfullUiPieChartShadowsTheme shadows;
  final ImpaktfullUiPieChartTextStyleTheme textStyles;

  const ImpaktfullUiPieChartTheme({
    required this.assets,
    required this.colors,
    required this.dimens,
    required this.durations,
    required this.shadows,
    required this.textStyles,
  });

  ImpaktfullUiPieChartTheme copyWith({
    ImpaktfullUiPieChartAssetsTheme? assets,
    ImpaktfullUiPieChartColorTheme? colors,
    ImpaktfullUiPieChartDimensTheme? dimens,
    ImpaktfullUiPieChartDurationsTheme? durations,
    ImpaktfullUiPieChartShadowsTheme? shadows,
    ImpaktfullUiPieChartTextStyleTheme? textStyles,
  }) =>
      ImpaktfullUiPieChartTheme(
        assets: assets ?? this.assets,
        colors: colors ?? this.colors,
        dimens: dimens ?? this.dimens,
        durations: durations ?? this.durations,
        shadows: shadows ?? this.shadows,
        textStyles: textStyles ?? this.textStyles,
      );

  static ImpaktfullUiPieChartTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.pieChart;

  static ImpaktfullUiPieChartTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiPieChartTheme(
        assets: const ImpaktfullUiPieChartAssetsTheme(),
        colors: ImpaktfullUiPieChartColorTheme(
          background: Colors.transparent,
          emptyTrack: colors.card2,
          series: ImpaktfullUiChartPalette.categorical(colors),
          tooltipBackground: colors.card,
          tooltipBorder: colors.border,
        ),
        dimens: ImpaktfullUiPieChartDimensTheme(
          fadedOpacity: 0.35,
          highlightOffset: dimens.spacing.extraSmall,
          holeRatio: 0.62,
          legendDotSize: 8,
          legendDotSpacing: dimens.spacing.small,
          legendItemSpacing: dimens.spacing.large,
          legendSpacing: dimens.spacing.large,
          segmentSpacing: 2,
          size: 200,
          tooltipBorderRadius: dimens.borderRadiusSmall,
          tooltipDotSize: 8,
          tooltipPadding: EdgeInsets.symmetric(
            horizontal: dimens.spacing.medium,
            vertical: dimens.spacing.small,
          ),
          tooltipSpacing: dimens.spacing.small,
        ),
        durations: ImpaktfullUiPieChartDurationsTheme(
          entrance: durations.long,
        ),
        shadows: ImpaktfullUiPieChartShadowsTheme(
          tooltip: shadows.small,
        ),
        textStyles: ImpaktfullUiPieChartTextStyleTheme(
          centerSubtitle: textStyles.onCanvasTertiary.text.small,
          centerTitle: textStyles.onCanvas.display.small,
          legend: textStyles.onCanvas.text.small,
          legendValue: textStyles.onCanvasTertiary.text.small,
          tooltipLabel: textStyles.onCardTertiary.text.small,
          tooltipTitle: textStyles.onCard.text.small.medium,
          tooltipValue: textStyles.onCard.text.small.medium,
        ),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiPieChartTheme &&
          assets == other.assets &&
          colors == other.colors &&
          dimens == other.dimens &&
          durations == other.durations &&
          shadows == other.shadows &&
          textStyles == other.textStyles;

  @override
  int get hashCode =>
      Object.hash(assets, colors, dimens, durations, shadows, textStyles);
}

class ImpaktfullUiPieChartAssetsTheme {
  const ImpaktfullUiPieChartAssetsTheme();

  ImpaktfullUiPieChartAssetsTheme copyWith() =>
      const ImpaktfullUiPieChartAssetsTheme();

  @override
  bool operator ==(Object other) => other is ImpaktfullUiPieChartAssetsTheme;

  @override
  int get hashCode => runtimeType.hashCode;
}

class ImpaktfullUiPieChartColorTheme {
  /// Painted behind the whole chart.
  final Color background;

  /// The circle that is shown when there is nothing to show (no segments, or
  /// only segments of 0).
  final Color emptyTrack;

  /// The colours of the segments, in order. A segment without its own colour
  /// takes the colour at its index (and starts again after the last one).
  ///
  /// The default is a categorical palette derived from the theme: the accent,
  /// then 5 colours with the same lightness that stay apart for colour blind
  /// readers.
  final List<Color> series;

  final Color tooltipBackground;
  final Color tooltipBorder;

  const ImpaktfullUiPieChartColorTheme({
    required this.background,
    required this.emptyTrack,
    required this.series,
    required this.tooltipBackground,
    required this.tooltipBorder,
  });

  ImpaktfullUiPieChartColorTheme copyWith({
    Color? background,
    Color? emptyTrack,
    List<Color>? series,
    Color? tooltipBackground,
    Color? tooltipBorder,
  }) =>
      ImpaktfullUiPieChartColorTheme(
        background: background ?? this.background,
        emptyTrack: emptyTrack ?? this.emptyTrack,
        series: series ?? this.series,
        tooltipBackground: tooltipBackground ?? this.tooltipBackground,
        tooltipBorder: tooltipBorder ?? this.tooltipBorder,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiPieChartColorTheme &&
          background == other.background &&
          emptyTrack == other.emptyTrack &&
          listEquals(series, other.series) &&
          tooltipBackground == other.tooltipBackground &&
          tooltipBorder == other.tooltipBorder;

  @override
  int get hashCode => Object.hash(
        background,
        emptyTrack,
        Object.hashAll(series),
        tooltipBackground,
        tooltipBorder,
      );
}

class ImpaktfullUiPieChartDimensTheme {
  /// The opacity of the other segments while one is highlighted.
  final double fadedOpacity;

  /// How far a highlighted segment moves out of the circle.
  final double highlightOffset;

  /// The size of the hole of a donut, relative to the size of the circle
  /// (between 0 and 1), when `ImpaktfullUiPieChart.donut` has no
  /// `holeRatio`.
  final double holeRatio;

  final double legendDotSize;

  /// The space between the dot of a legend entry and its title.
  final double legendDotSpacing;

  /// The space between two legend entries.
  final double legendItemSpacing;

  /// The space between the chart and the legend.
  final double legendSpacing;

  /// The gap between two segments.
  final double segmentSpacing;

  /// The size of the circle when the chart has no `size`.
  final double size;

  final BorderRadiusGeometry tooltipBorderRadius;
  final double tooltipDotSize;
  final EdgeInsetsGeometry tooltipPadding;

  /// The space between the tooltip and its segment, and between its rows.
  final double tooltipSpacing;

  const ImpaktfullUiPieChartDimensTheme({
    required this.fadedOpacity,
    required this.highlightOffset,
    required this.holeRatio,
    required this.legendDotSize,
    required this.legendDotSpacing,
    required this.legendItemSpacing,
    required this.legendSpacing,
    required this.segmentSpacing,
    required this.size,
    required this.tooltipBorderRadius,
    required this.tooltipDotSize,
    required this.tooltipPadding,
    required this.tooltipSpacing,
  });

  ImpaktfullUiPieChartDimensTheme copyWith({
    double? fadedOpacity,
    double? highlightOffset,
    double? holeRatio,
    double? legendDotSize,
    double? legendDotSpacing,
    double? legendItemSpacing,
    double? legendSpacing,
    double? segmentSpacing,
    double? size,
    BorderRadiusGeometry? tooltipBorderRadius,
    double? tooltipDotSize,
    EdgeInsetsGeometry? tooltipPadding,
    double? tooltipSpacing,
  }) =>
      ImpaktfullUiPieChartDimensTheme(
        fadedOpacity: fadedOpacity ?? this.fadedOpacity,
        highlightOffset: highlightOffset ?? this.highlightOffset,
        holeRatio: holeRatio ?? this.holeRatio,
        legendDotSize: legendDotSize ?? this.legendDotSize,
        legendDotSpacing: legendDotSpacing ?? this.legendDotSpacing,
        legendItemSpacing: legendItemSpacing ?? this.legendItemSpacing,
        legendSpacing: legendSpacing ?? this.legendSpacing,
        segmentSpacing: segmentSpacing ?? this.segmentSpacing,
        size: size ?? this.size,
        tooltipBorderRadius: tooltipBorderRadius ?? this.tooltipBorderRadius,
        tooltipDotSize: tooltipDotSize ?? this.tooltipDotSize,
        tooltipPadding: tooltipPadding ?? this.tooltipPadding,
        tooltipSpacing: tooltipSpacing ?? this.tooltipSpacing,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiPieChartDimensTheme &&
          fadedOpacity == other.fadedOpacity &&
          highlightOffset == other.highlightOffset &&
          holeRatio == other.holeRatio &&
          legendDotSize == other.legendDotSize &&
          legendDotSpacing == other.legendDotSpacing &&
          legendItemSpacing == other.legendItemSpacing &&
          legendSpacing == other.legendSpacing &&
          segmentSpacing == other.segmentSpacing &&
          size == other.size &&
          tooltipBorderRadius == other.tooltipBorderRadius &&
          tooltipDotSize == other.tooltipDotSize &&
          tooltipPadding == other.tooltipPadding &&
          tooltipSpacing == other.tooltipSpacing;

  @override
  int get hashCode => Object.hash(
        fadedOpacity,
        highlightOffset,
        holeRatio,
        legendDotSize,
        legendDotSpacing,
        legendItemSpacing,
        legendSpacing,
        segmentSpacing,
        size,
        tooltipBorderRadius,
        tooltipDotSize,
        tooltipPadding,
        tooltipSpacing,
      );
}

class ImpaktfullUiPieChartDurationsTheme {
  /// How long the segments take to sweep in when the chart is shown. Nothing
  /// moves when the user asked to reduce motion.
  final Duration entrance;

  const ImpaktfullUiPieChartDurationsTheme({
    required this.entrance,
  });

  ImpaktfullUiPieChartDurationsTheme copyWith({
    Duration? entrance,
  }) =>
      ImpaktfullUiPieChartDurationsTheme(
        entrance: entrance ?? this.entrance,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiPieChartDurationsTheme && entrance == other.entrance;

  @override
  int get hashCode => entrance.hashCode;
}

class ImpaktfullUiPieChartShadowsTheme {
  final List<BoxShadow> tooltip;

  const ImpaktfullUiPieChartShadowsTheme({
    required this.tooltip,
  });

  ImpaktfullUiPieChartShadowsTheme copyWith({
    List<BoxShadow>? tooltip,
  }) =>
      ImpaktfullUiPieChartShadowsTheme(
        tooltip: tooltip ?? this.tooltip,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiPieChartShadowsTheme &&
          listEquals(tooltip, other.tooltip);

  @override
  int get hashCode => Object.hashAll(tooltip);
}

class ImpaktfullUiPieChartTextStyleTheme {
  /// The `centerSubtitle` of a donut.
  final TextStyle centerSubtitle;

  /// The `centerTitle` of a donut, e.g. `64 GB`.
  final TextStyle centerTitle;

  /// The title of a segment in the legend.
  final TextStyle legend;

  /// The percentage of a segment in the legend.
  final TextStyle legendValue;

  /// The value of a segment in the tooltip.
  final TextStyle tooltipLabel;

  /// The title of a segment in the tooltip.
  final TextStyle tooltipTitle;

  /// The percentage of a segment in the tooltip.
  final TextStyle tooltipValue;

  const ImpaktfullUiPieChartTextStyleTheme({
    required this.centerSubtitle,
    required this.centerTitle,
    required this.legend,
    required this.legendValue,
    required this.tooltipLabel,
    required this.tooltipTitle,
    required this.tooltipValue,
  });

  ImpaktfullUiPieChartTextStyleTheme copyWith({
    TextStyle? centerSubtitle,
    TextStyle? centerTitle,
    TextStyle? legend,
    TextStyle? legendValue,
    TextStyle? tooltipLabel,
    TextStyle? tooltipTitle,
    TextStyle? tooltipValue,
  }) =>
      ImpaktfullUiPieChartTextStyleTheme(
        centerSubtitle: centerSubtitle ?? this.centerSubtitle,
        centerTitle: centerTitle ?? this.centerTitle,
        legend: legend ?? this.legend,
        legendValue: legendValue ?? this.legendValue,
        tooltipLabel: tooltipLabel ?? this.tooltipLabel,
        tooltipTitle: tooltipTitle ?? this.tooltipTitle,
        tooltipValue: tooltipValue ?? this.tooltipValue,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiPieChartTextStyleTheme &&
          centerSubtitle == other.centerSubtitle &&
          centerTitle == other.centerTitle &&
          legend == other.legend &&
          legendValue == other.legendValue &&
          tooltipLabel == other.tooltipLabel &&
          tooltipTitle == other.tooltipTitle &&
          tooltipValue == other.tooltipValue;

  @override
  int get hashCode => Object.hash(
        centerSubtitle,
        centerTitle,
        legend,
        legendValue,
        tooltipLabel,
        tooltipTitle,
        tooltipValue,
      );
}
