import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:impaktfull_ui/src/components/bar_chart/bar_chart_style.dart';
import 'package:impaktfull_ui/src/components/bar_chart/model/bar_chart_geometry.dart';

class BarChartPainter extends CustomPainter {
  final BarChartGeometry geometry;
  final List<String> categories;
  final List<Color> seriesColors;
  final List<String> barSemanticsLabels;
  final int? highlightedCategory;
  final double progress;
  final ImpaktfullUiBarChartTheme theme;
  final TextScaler textScaler;

  BarChartPainter({
    required this.geometry,
    required this.categories,
    required this.seriesColors,
    required this.barSemanticsLabels,
    required this.highlightedCategory,
    required this.progress,
    required this.theme,
    required this.textScaler,
  });

  TextPainter _text(String text, TextStyle style, {double? maxWidth}) =>
      TextPainter(
        text: TextSpan(text: text, style: style),
        textDirection: geometry.textDirection,
        textScaler: textScaler,
        maxLines: 1,
        ellipsis: maxWidth == null ? null : '…',
      )..layout(maxWidth: maxWidth ?? double.infinity);

  @override
  void paint(Canvas canvas, Size size) {
    final colors = theme.colors;
    final dimens = theme.dimens;
    final textStyles = theme.textStyles;
    final plot = geometry.plot;
    final isRtl = geometry.textDirection == TextDirection.rtl;

    if (colors.background.a > 0) {
      canvas.drawRect(Offset.zero & size, Paint()..color = colors.background);
    }

    // Grid lines and the labels of the axis.
    final gridPaint = Paint()
      ..color = colors.gridLine
      ..strokeWidth = dimens.gridLineWidth;
    final ticks = geometry.scale.ticks;
    for (var index = 0; index < ticks.length; index++) {
      final y = geometry.yOf(ticks[index]);
      if (ticks[index] != 0) {
        canvas.drawLine(Offset(plot.left, y), Offset(plot.right, y), gridPaint);
      }
      final label = _text(geometry.axisLabels[index], textStyles.axisLabel);
      final x = isRtl
          ? plot.right + dimens.axisLabelSpacing
          : plot.left - dimens.axisLabelSpacing - label.width;
      label.paint(canvas, Offset(x, y - label.height / 2));
      label.dispose();
    }

    // The bars.
    final barPaint = Paint();
    for (final bar in geometry.bars) {
      var rect = geometry.barRect(bar, progress: progress);
      if (bar.onStack && rect.height > dimens.stackSpacing) {
        rect = bar.isNegative
            ? Rect.fromLTRB(rect.left, rect.top + dimens.stackSpacing,
                rect.right, rect.bottom)
            : Rect.fromLTRB(rect.left, rect.top, rect.right,
                rect.bottom - dimens.stackSpacing);
      }
      if (rect.height <= 0 || rect.width <= 0) continue;
      var color = seriesColors[bar.seriesIndex % seriesColors.length];
      if (highlightedCategory != null &&
          highlightedCategory != bar.categoryIndex) {
        color = color.withValues(alpha: color.a * dimens.fadedOpacity);
      }
      barPaint.color = color;
      final radius = bar.roundedEnd
          ? Radius.elliptical(
              math.min(dimens.barRadius.x, rect.width / 2),
              math.min(dimens.barRadius.y, rect.height),
            )
          : Radius.zero;
      canvas.drawRRect(
        bar.isNegative
            ? RRect.fromRectAndCorners(
                rect,
                bottomLeft: radius,
                bottomRight: radius,
              )
            : RRect.fromRectAndCorners(
                rect,
                topLeft: radius,
                topRight: radius,
              ),
        barPaint,
      );
    }

    // The line at 0.
    final baselineY = geometry.yOf(0);
    canvas.drawLine(
      Offset(plot.left, baselineY),
      Offset(plot.right, baselineY),
      Paint()
        ..color = colors.baseline
        ..strokeWidth = dimens.baselineWidth,
    );

    // The titles of the categories.
    for (var index = 0; index < geometry.categoryColumns.length; index++) {
      final column = geometry.categoryColumns[index];
      final label = _text(
        categories[index],
        textStyles.axisLabel,
        maxWidth: column.width,
      );
      label.paint(
        canvas,
        Offset(
          column.center.dx - label.width / 2,
          plot.bottom +
              dimens.axisLabelSpacing +
              (geometry.scale.min < 0 ? _valueLabelHeight : 0),
        ),
      );
      label.dispose();
    }

    // The values, faded in with the bars.
    if (geometry.valueLabels.isNotEmpty && progress > 0) {
      final style = textStyles.valueLabel.copyWith(
        color: textStyles.valueLabel.color?.withValues(
            alpha: (textStyles.valueLabel.color?.a ?? 1) * progress),
      );
      for (final valueLabel in geometry.valueLabels) {
        final label = _text(valueLabel.text, style);
        final y = geometry.yOf(valueLabel.value * progress);
        label.paint(
          canvas,
          Offset(
            valueLabel.centerX - label.width / 2,
            valueLabel.below
                ? y + dimens.valueLabelSpacing
                : y - dimens.valueLabelSpacing - label.height,
          ),
        );
        label.dispose();
      }
    }
  }

  double get _valueLabelHeight {
    if (geometry.valueLabels.isEmpty) return 0;
    final label = _text('0', theme.textStyles.valueLabel);
    final height = label.height + theme.dimens.valueLabelSpacing;
    label.dispose();
    return height;
  }

  @override
  SemanticsBuilderCallback get semanticsBuilder => (size) => [
        for (final (index, bar) in geometry.bars.indexed)
          CustomPainterSemantics(
            key: ValueKey('bar-${bar.categoryIndex}-${bar.seriesIndex}'),
            rect: _semanticsRect(bar),
            properties: SemanticsProperties(
              label: barSemanticsLabels[index],
              textDirection: geometry.textDirection,
              sortKey: OrdinalSortKey(index.toDouble()),
            ),
          ),
      ];

  /// The rect of a bar at its full height, at least 1 pixel high so a bar of
  /// 0 can still be found.
  Rect _semanticsRect(BarChartBar bar) {
    final rect = geometry.barRect(bar);
    return Rect.fromLTRB(
      rect.left,
      rect.top,
      math.max(rect.right, rect.left + 1),
      math.max(rect.bottom, rect.top + 1),
    );
  }

  @override
  bool shouldRepaint(covariant BarChartPainter oldDelegate) =>
      oldDelegate.geometry != geometry ||
      !listEquals(oldDelegate.seriesColors, seriesColors) ||
      !listEquals(oldDelegate.categories, categories) ||
      oldDelegate.highlightedCategory != highlightedCategory ||
      oldDelegate.progress != progress ||
      oldDelegate.theme != theme ||
      oldDelegate.textScaler != textScaler;

  @override
  bool shouldRebuildSemantics(covariant BarChartPainter oldDelegate) =>
      oldDelegate.geometry != geometry ||
      !listEquals(oldDelegate.barSemanticsLabels, barSemanticsLabels);
}
