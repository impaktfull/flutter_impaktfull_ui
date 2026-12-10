import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';
import 'package:impaktfull_ui/src/util/chart/chart_palette.dart';
import 'package:impaktfull_ui/src/util/extension/text_style_extension.dart';

class ImpaktfullUiBarChartTheme extends ImpaktfullUiComponentTheme {
  final ImpaktfullUiBarChartAssetsTheme assets;
  final ImpaktfullUiBarChartColorTheme colors;
  final ImpaktfullUiBarChartDimensTheme dimens;
  final ImpaktfullUiBarChartDurationsTheme durations;
  final ImpaktfullUiBarChartShadowsTheme shadows;
  final ImpaktfullUiBarChartTextStyleTheme textStyles;

  const ImpaktfullUiBarChartTheme({
    required this.assets,
    required this.colors,
    required this.dimens,
    required this.durations,
    required this.shadows,
    required this.textStyles,
  });

  ImpaktfullUiBarChartTheme copyWith({
    ImpaktfullUiBarChartAssetsTheme? assets,
    ImpaktfullUiBarChartColorTheme? colors,
    ImpaktfullUiBarChartDimensTheme? dimens,
    ImpaktfullUiBarChartDurationsTheme? durations,
    ImpaktfullUiBarChartShadowsTheme? shadows,
    ImpaktfullUiBarChartTextStyleTheme? textStyles,
  }) =>
      ImpaktfullUiBarChartTheme(
        assets: assets ?? this.assets,
        colors: colors ?? this.colors,
        dimens: dimens ?? this.dimens,
        durations: durations ?? this.durations,
        shadows: shadows ?? this.shadows,
        textStyles: textStyles ?? this.textStyles,
      );

  static ImpaktfullUiBarChartTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.barChart;

  static ImpaktfullUiBarChartTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiBarChartTheme(
        assets: const ImpaktfullUiBarChartAssetsTheme(),
        colors: ImpaktfullUiBarChartColorTheme(
          background: Colors.transparent,
          baseline: colors.border,
          gridLine: colors.border,
          series: ImpaktfullUiChartPalette.categorical(colors),
          tooltipBackground: colors.card,
          tooltipBorder: colors.border,
        ),
        dimens: ImpaktfullUiBarChartDimensTheme(
          axisLabelSpacing: dimens.spacing.small,
          // rtl-ignore: one corner of a symmetric radius, the same in both directions
          barRadius:
              dimens.borderRadiusExtraSmall.resolve(TextDirection.ltr).topLeft,
          barSpacing: dimens.spacing.extraSmall,
          baselineWidth: 1,
          categoryGapRatio: 0.3,
          fadedOpacity: 0.35,
          gridLineWidth: 1,
          height: 240,
          legendDotSize: 8,
          legendDotSpacing: dimens.spacing.small,
          legendItemSpacing: dimens.spacing.large,
          legendSpacing: dimens.spacing.large,
          maxBarWidth: 40,
          stackSpacing: 2,
          tooltipBorderRadius: dimens.borderRadiusSmall,
          tooltipDotSize: 8,
          tooltipPadding: EdgeInsets.symmetric(
            horizontal: dimens.spacing.medium,
            vertical: dimens.spacing.small,
          ),
          tooltipSpacing: dimens.spacing.small,
          valueLabelSpacing: dimens.spacing.extraSmall,
        ),
        durations: ImpaktfullUiBarChartDurationsTheme(
          entrance: durations.long,
        ),
        shadows: ImpaktfullUiBarChartShadowsTheme(
          tooltip: shadows.small,
        ),
        textStyles: ImpaktfullUiBarChartTextStyleTheme(
          axisLabel: textStyles.onCanvasTertiary.text.extraSmall,
          legend: textStyles.onCanvas.text.small,
          tooltipLabel: textStyles.onCardTertiary.text.small,
          tooltipTitle: textStyles.onCard.text.small.medium,
          tooltipValue: textStyles.onCard.text.small.medium,
          valueLabel: textStyles.onCanvas.text.extraSmall.medium,
        ),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBarChartTheme &&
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

class ImpaktfullUiBarChartAssetsTheme {
  const ImpaktfullUiBarChartAssetsTheme();

  ImpaktfullUiBarChartAssetsTheme copyWith() =>
      const ImpaktfullUiBarChartAssetsTheme();

  @override
  bool operator ==(Object other) => other is ImpaktfullUiBarChartAssetsTheme;

  @override
  int get hashCode => runtimeType.hashCode;
}

class ImpaktfullUiBarChartColorTheme {
  /// Painted behind the whole chart.
  final Color background;

  /// The line at 0.
  final Color baseline;

  /// The horizontal lines at the values of the axis.
  final Color gridLine;

  /// The colours of the series, in order. A series without its own colour
  /// takes the colour at its index (and starts again after the last one).
  ///
  /// The default is a categorical palette derived from the theme: the accent,
  /// then 5 colours with the same lightness that stay apart for colour blind
  /// readers.
  final List<Color> series;

  final Color tooltipBackground;
  final Color tooltipBorder;

  const ImpaktfullUiBarChartColorTheme({
    required this.background,
    required this.baseline,
    required this.gridLine,
    required this.series,
    required this.tooltipBackground,
    required this.tooltipBorder,
  });

  ImpaktfullUiBarChartColorTheme copyWith({
    Color? background,
    Color? baseline,
    Color? gridLine,
    List<Color>? series,
    Color? tooltipBackground,
    Color? tooltipBorder,
  }) =>
      ImpaktfullUiBarChartColorTheme(
        background: background ?? this.background,
        baseline: baseline ?? this.baseline,
        gridLine: gridLine ?? this.gridLine,
        series: series ?? this.series,
        tooltipBackground: tooltipBackground ?? this.tooltipBackground,
        tooltipBorder: tooltipBorder ?? this.tooltipBorder,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBarChartColorTheme &&
          background == other.background &&
          baseline == other.baseline &&
          gridLine == other.gridLine &&
          listEquals(series, other.series) &&
          tooltipBackground == other.tooltipBackground &&
          tooltipBorder == other.tooltipBorder;

  @override
  int get hashCode => Object.hash(
        background,
        baseline,
        gridLine,
        Object.hashAll(series),
        tooltipBackground,
        tooltipBorder,
      );
}

class ImpaktfullUiBarChartDimensTheme {
  /// The space between the axis labels and the bars.
  final double axisLabelSpacing;

  /// The radius of the end of a bar (the top, or the bottom of a negative
  /// value). A stacked bar only rounds the end of the stack.
  final Radius barRadius;

  /// The space between the bars of one category.
  final double barSpacing;

  final double baselineWidth;

  /// The part of the width of a category that stays empty around its bars,
  /// between 0 and 1.
  final double categoryGapRatio;

  /// The opacity of the bars of the other categories while one is
  /// highlighted.
  final double fadedOpacity;

  final double gridLineWidth;

  /// The height of the chart when it has no `height`.
  final double height;

  final double legendDotSize;

  /// The space between the dot of a legend entry and its title.
  final double legendDotSpacing;

  /// The space between two legend entries.
  final double legendItemSpacing;

  /// The space between the legend and the chart.
  final double legendSpacing;

  /// The widest a bar gets.
  final double maxBarWidth;

  /// The gap between two segments of a stacked bar.
  final double stackSpacing;

  final BorderRadiusGeometry tooltipBorderRadius;
  final double tooltipDotSize;
  final EdgeInsetsGeometry tooltipPadding;

  /// The space between the tooltip and the bars, and between its rows.
  final double tooltipSpacing;

  /// The space between a bar and its value label.
  final double valueLabelSpacing;

  const ImpaktfullUiBarChartDimensTheme({
    required this.axisLabelSpacing,
    required this.barRadius,
    required this.barSpacing,
    required this.baselineWidth,
    required this.categoryGapRatio,
    required this.fadedOpacity,
    required this.gridLineWidth,
    required this.height,
    required this.legendDotSize,
    required this.legendDotSpacing,
    required this.legendItemSpacing,
    required this.legendSpacing,
    required this.maxBarWidth,
    required this.stackSpacing,
    required this.tooltipBorderRadius,
    required this.tooltipDotSize,
    required this.tooltipPadding,
    required this.tooltipSpacing,
    required this.valueLabelSpacing,
  });

  ImpaktfullUiBarChartDimensTheme copyWith({
    double? axisLabelSpacing,
    Radius? barRadius,
    double? barSpacing,
    double? baselineWidth,
    double? categoryGapRatio,
    double? fadedOpacity,
    double? gridLineWidth,
    double? height,
    double? legendDotSize,
    double? legendDotSpacing,
    double? legendItemSpacing,
    double? legendSpacing,
    double? maxBarWidth,
    double? stackSpacing,
    BorderRadiusGeometry? tooltipBorderRadius,
    double? tooltipDotSize,
    EdgeInsetsGeometry? tooltipPadding,
    double? tooltipSpacing,
    double? valueLabelSpacing,
  }) =>
      ImpaktfullUiBarChartDimensTheme(
        axisLabelSpacing: axisLabelSpacing ?? this.axisLabelSpacing,
        barRadius: barRadius ?? this.barRadius,
        barSpacing: barSpacing ?? this.barSpacing,
        baselineWidth: baselineWidth ?? this.baselineWidth,
        categoryGapRatio: categoryGapRatio ?? this.categoryGapRatio,
        fadedOpacity: fadedOpacity ?? this.fadedOpacity,
        gridLineWidth: gridLineWidth ?? this.gridLineWidth,
        height: height ?? this.height,
        legendDotSize: legendDotSize ?? this.legendDotSize,
        legendDotSpacing: legendDotSpacing ?? this.legendDotSpacing,
        legendItemSpacing: legendItemSpacing ?? this.legendItemSpacing,
        legendSpacing: legendSpacing ?? this.legendSpacing,
        maxBarWidth: maxBarWidth ?? this.maxBarWidth,
        stackSpacing: stackSpacing ?? this.stackSpacing,
        tooltipBorderRadius: tooltipBorderRadius ?? this.tooltipBorderRadius,
        tooltipDotSize: tooltipDotSize ?? this.tooltipDotSize,
        tooltipPadding: tooltipPadding ?? this.tooltipPadding,
        tooltipSpacing: tooltipSpacing ?? this.tooltipSpacing,
        valueLabelSpacing: valueLabelSpacing ?? this.valueLabelSpacing,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBarChartDimensTheme &&
          axisLabelSpacing == other.axisLabelSpacing &&
          barRadius == other.barRadius &&
          barSpacing == other.barSpacing &&
          baselineWidth == other.baselineWidth &&
          categoryGapRatio == other.categoryGapRatio &&
          fadedOpacity == other.fadedOpacity &&
          gridLineWidth == other.gridLineWidth &&
          height == other.height &&
          legendDotSize == other.legendDotSize &&
          legendDotSpacing == other.legendDotSpacing &&
          legendItemSpacing == other.legendItemSpacing &&
          legendSpacing == other.legendSpacing &&
          maxBarWidth == other.maxBarWidth &&
          stackSpacing == other.stackSpacing &&
          tooltipBorderRadius == other.tooltipBorderRadius &&
          tooltipDotSize == other.tooltipDotSize &&
          tooltipPadding == other.tooltipPadding &&
          tooltipSpacing == other.tooltipSpacing &&
          valueLabelSpacing == other.valueLabelSpacing;

  @override
  int get hashCode => Object.hash(
        axisLabelSpacing,
        barRadius,
        barSpacing,
        baselineWidth,
        categoryGapRatio,
        fadedOpacity,
        gridLineWidth,
        height,
        legendDotSize,
        legendDotSpacing,
        legendItemSpacing,
        legendSpacing,
        maxBarWidth,
        stackSpacing,
        tooltipBorderRadius,
        tooltipDotSize,
        tooltipPadding,
        tooltipSpacing,
        valueLabelSpacing,
      );
}

class ImpaktfullUiBarChartDurationsTheme {
  /// How long the bars take to grow when the chart is shown. Nothing grows
  /// when the user asked to reduce motion.
  final Duration entrance;

  const ImpaktfullUiBarChartDurationsTheme({
    required this.entrance,
  });

  ImpaktfullUiBarChartDurationsTheme copyWith({
    Duration? entrance,
  }) =>
      ImpaktfullUiBarChartDurationsTheme(
        entrance: entrance ?? this.entrance,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBarChartDurationsTheme && entrance == other.entrance;

  @override
  int get hashCode => entrance.hashCode;
}

class ImpaktfullUiBarChartShadowsTheme {
  final List<BoxShadow> tooltip;

  const ImpaktfullUiBarChartShadowsTheme({
    required this.tooltip,
  });

  ImpaktfullUiBarChartShadowsTheme copyWith({
    List<BoxShadow>? tooltip,
  }) =>
      ImpaktfullUiBarChartShadowsTheme(
        tooltip: tooltip ?? this.tooltip,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBarChartShadowsTheme &&
          listEquals(tooltip, other.tooltip);

  @override
  int get hashCode => Object.hashAll(tooltip);
}

class ImpaktfullUiBarChartTextStyleTheme {
  /// The values of the axis and the titles of the categories.
  final TextStyle axisLabel;
  final TextStyle legend;

  /// The title of a series in the tooltip.
  final TextStyle tooltipLabel;

  /// The title of the category in the tooltip.
  final TextStyle tooltipTitle;
  final TextStyle tooltipValue;

  /// The value above a bar, with `showValues`.
  final TextStyle valueLabel;

  const ImpaktfullUiBarChartTextStyleTheme({
    required this.axisLabel,
    required this.legend,
    required this.tooltipLabel,
    required this.tooltipTitle,
    required this.tooltipValue,
    required this.valueLabel,
  });

  ImpaktfullUiBarChartTextStyleTheme copyWith({
    TextStyle? axisLabel,
    TextStyle? legend,
    TextStyle? tooltipLabel,
    TextStyle? tooltipTitle,
    TextStyle? tooltipValue,
    TextStyle? valueLabel,
  }) =>
      ImpaktfullUiBarChartTextStyleTheme(
        axisLabel: axisLabel ?? this.axisLabel,
        legend: legend ?? this.legend,
        tooltipLabel: tooltipLabel ?? this.tooltipLabel,
        tooltipTitle: tooltipTitle ?? this.tooltipTitle,
        tooltipValue: tooltipValue ?? this.tooltipValue,
        valueLabel: valueLabel ?? this.valueLabel,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBarChartTextStyleTheme &&
          axisLabel == other.axisLabel &&
          legend == other.legend &&
          tooltipLabel == other.tooltipLabel &&
          tooltipTitle == other.tooltipTitle &&
          tooltipValue == other.tooltipValue &&
          valueLabel == other.valueLabel;

  @override
  int get hashCode => Object.hash(
        axisLabel,
        legend,
        tooltipLabel,
        tooltipTitle,
        tooltipValue,
        valueLabel,
      );
}
