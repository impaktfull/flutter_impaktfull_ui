import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/components/bar_chart/bar_chart_style.dart';
import 'package:impaktfull_ui/src/components/bar_chart/model/bar_chart_series.dart';
import 'package:impaktfull_ui/src/util/chart/chart_scale.dart';

/// One bar (or one segment of a stacked bar) of a bar chart.
class BarChartBar {
  final int categoryIndex;
  final int seriesIndex;
  final double value;

  /// The value the bar starts at: 0, or the end of the segment below it.
  final double from;

  /// The value the bar ends at.
  final double to;

  final double left;
  final double width;

  /// Whether the end of the bar is rounded: every bar, but only the outer
  /// segment of a stack.
  final bool roundedEnd;

  /// Whether the bar sits on another segment of a stack, and starts with a
  /// gap.
  final bool onStack;

  const BarChartBar({
    required this.categoryIndex,
    required this.seriesIndex,
    required this.value,
    required this.from,
    required this.to,
    required this.left,
    required this.width,
    required this.roundedEnd,
    required this.onStack,
  });

  bool get isNegative => to < from;

  double get right => left + width;
}

/// A value label of a bar chart: the value of a bar, or the total of a stack.
class BarChartValueLabel {
  final String text;

  /// The value the label is next to.
  final double value;
  final double centerX;
  final bool below;

  const BarChartValueLabel({
    required this.text,
    required this.value,
    required this.centerX,
    required this.below,
  });
}

/// Where everything of a bar chart goes, for a given size. The painter draws
/// it, the chart uses it to find the bar under the pointer and to place the
/// tooltip.
class BarChartGeometry {
  final Size size;
  final Rect plot;
  final ImpaktfullUiChartScale scale;

  /// The value labels of the axis, from the lowest to the highest value.
  final List<String> axisLabels;

  /// The column of every category, from its first bar to its title, in the
  /// order of the categories.
  final List<Rect> categoryColumns;
  final List<BarChartBar> bars;
  final List<BarChartValueLabel> valueLabels;
  final TextDirection textDirection;

  const BarChartGeometry._({
    required this.size,
    required this.plot,
    required this.scale,
    required this.axisLabels,
    required this.categoryColumns,
    required this.bars,
    required this.valueLabels,
    required this.textDirection,
  });

  factory BarChartGeometry.compute({
    required Size size,
    required int amountOfCategories,
    required List<ImpaktfullUiBarChartSeries> series,
    required bool stacked,
    required bool showValues,
    required double? maxValue,
    required String Function(double value) formatValue,
    required ImpaktfullUiBarChartTheme theme,
    required TextDirection textDirection,
    required TextScaler textScaler,
  }) {
    final dimens = theme.dimens;
    final isRtl = textDirection == TextDirection.rtl;

    // The range of the values: the bars always start at 0.
    var low = 0.0;
    var high = 0.0;
    for (var category = 0; category < amountOfCategories; category++) {
      if (stacked) {
        var positive = 0.0;
        var negative = 0.0;
        for (final item in series) {
          final value = item.valueAt(category);
          if (value >= 0) {
            positive += value;
          } else {
            negative += value;
          }
        }
        high = math.max(high, positive);
        low = math.min(low, negative);
      } else {
        for (final item in series) {
          final value = item.valueAt(category);
          high = math.max(high, value);
          low = math.min(low, value);
        }
      }
    }
    if (maxValue != null) high = math.max(high, maxValue);
    final scale = ImpaktfullUiChartScale.nice(minValue: low, maxValue: high);
    final axisLabels = scale.ticks.map(formatValue).toList();

    Size measure(String text, TextStyle style) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: style),
        textDirection: textDirection,
        textScaler: textScaler,
        maxLines: 1,
      )..layout();
      final size = painter.size;
      painter.dispose();
      return size;
    }

    final axisLabelWidth = axisLabels.fold<double>(
        0,
        (width, label) =>
            math.max(width, measure(label, theme.textStyles.axisLabel).width));
    final axisTextHeight = measure('0', theme.textStyles.axisLabel).height;
    final valueLabelHeight = showValues
        ? measure('0', theme.textStyles.valueLabel).height +
            dimens.valueLabelSpacing
        : 0.0;

    // Room for half of the highest axis label, and for the value labels above
    // the highest bar and below the lowest one.
    final top = math.max(axisTextHeight / 2, valueLabelHeight);
    var bottom = size.height - axisTextHeight - dimens.axisLabelSpacing;
    if (scale.min < 0) bottom -= valueLabelHeight;
    final axisWidth = axisLabelWidth + dimens.axisLabelSpacing;
    final plot = Rect.fromLTRB(
      isRtl ? 0 : axisWidth,
      top,
      isRtl ? size.width - axisWidth : size.width,
      math.max(top, bottom),
    );

    final columns = <Rect>[];
    final bars = <BarChartBar>[];
    final valueLabels = <BarChartValueLabel>[];
    if (amountOfCategories == 0) {
      return BarChartGeometry._(
        size: size,
        plot: plot,
        scale: scale,
        axisLabels: axisLabels,
        categoryColumns: columns,
        bars: bars,
        valueLabels: valueLabels,
        textDirection: textDirection,
      );
    }

    final slotWidth = plot.width / amountOfCategories;
    final groupWidth =
        slotWidth * (1 - dimens.categoryGapRatio.clamp(0.0, 0.95));
    final amountOfSeries = series.length;
    for (var category = 0; category < amountOfCategories; category++) {
      final slot = isRtl ? amountOfCategories - 1 - category : category;
      final slotLeft = plot.left + slot * slotWidth;
      final centerX = slotLeft + slotWidth / 2;
      columns.add(
          Rect.fromLTRB(slotLeft, plot.top, slotLeft + slotWidth, size.height));
      if (amountOfSeries == 0) continue;

      if (stacked) {
        final width = math.min(dimens.maxBarWidth, groupWidth);
        final left = centerX - width / 2;
        var positive = 0.0;
        var negative = 0.0;
        var lastPositive = -1;
        var lastNegative = -1;
        for (var index = 0; index < amountOfSeries; index++) {
          final value = series[index].valueAt(category);
          if (value > 0) lastPositive = index;
          if (value < 0) lastNegative = index;
        }
        for (var index = 0; index < amountOfSeries; index++) {
          final value = series[index].valueAt(category);
          final isNegative = value < 0;
          final from = isNegative ? negative : positive;
          final to = from + value;
          bars.add(BarChartBar(
            categoryIndex: category,
            seriesIndex: index,
            value: value,
            from: from,
            to: to,
            left: left,
            width: width,
            roundedEnd: index == (isNegative ? lastNegative : lastPositive),
            onStack: from != 0,
          ));
          if (isNegative) {
            negative = to;
          } else {
            positive = to;
          }
        }
        if (showValues) {
          valueLabels.add(BarChartValueLabel(
            text: formatValue(positive + negative),
            value: positive + negative < 0 ? negative : positive,
            centerX: centerX,
            below: positive + negative < 0,
          ));
        }
      } else {
        final spacing = dimens.barSpacing * (amountOfSeries - 1);
        final width = math.max(
          0.0,
          math.min(
            dimens.maxBarWidth,
            (groupWidth - spacing) / amountOfSeries,
          ),
        );
        final total = width * amountOfSeries + spacing;
        final start = centerX - total / 2;
        for (var index = 0; index < amountOfSeries; index++) {
          final position = isRtl ? amountOfSeries - 1 - index : index;
          final value = series[index].valueAt(category);
          final left = start + position * (width + dimens.barSpacing);
          bars.add(BarChartBar(
            categoryIndex: category,
            seriesIndex: index,
            value: value,
            from: 0,
            to: value,
            left: left,
            width: width,
            roundedEnd: true,
            onStack: false,
          ));
          if (showValues) {
            valueLabels.add(BarChartValueLabel(
              text: formatValue(value),
              value: value,
              centerX: left + width / 2,
              below: value < 0,
            ));
          }
        }
      }
    }
    return BarChartGeometry._(
      size: size,
      plot: plot,
      scale: scale,
      axisLabels: axisLabels,
      categoryColumns: columns,
      bars: bars,
      valueLabels: valueLabels,
      textDirection: textDirection,
    );
  }

  /// The vertical position of [value].
  double yOf(double value) =>
      plot.bottom - scale.normalize(value) * plot.height;

  /// The rect of [bar] when the bars have grown to [progress] (0 to 1).
  Rect barRect(BarChartBar bar, {double progress = 1}) {
    final y1 = yOf(bar.from * progress);
    final y2 = yOf(bar.to * progress);
    return Rect.fromLTRB(
      bar.left,
      math.min(y1, y2),
      bar.right,
      math.max(y1, y2),
    );
  }

  /// The category of the column at [position], or null.
  int? categoryAt(Offset position) {
    for (var index = 0; index < categoryColumns.length; index++) {
      if (categoryColumns[index].contains(position)) return index;
    }
    return null;
  }

  /// The rect that holds every bar of the category at [index].
  Rect barsRectOf(int index) {
    Rect? rect;
    for (final bar in bars.where((bar) => bar.categoryIndex == index)) {
      final barRect = this.barRect(bar);
      rect = rect == null ? barRect : rect.expandToInclude(barRect);
    }
    final column = categoryColumns[index];
    final baseline = yOf(0);
    return rect ?? Rect.fromLTRB(column.left, baseline, column.right, baseline);
  }
}
