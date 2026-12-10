import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/widget/chart/chart_legend.dart';

/// One row of a [ChartTooltip]: a coloured dot, a title and a value.
class ChartTooltipRow {
  final Color color;
  final String title;
  final String value;

  const ChartTooltipRow({
    required this.color,
    required this.title,
    required this.value,
  });
}

/// The card with the values of the highlighted part of a chart.
///
/// It is only for the eye: every value is already announced by the semantics
/// of the chart.
class ChartTooltip extends StatelessWidget {
  final String? title;
  final List<ChartTooltipRow> rows;
  final Color background;
  final Color border;
  final BorderRadiusGeometry borderRadius;
  final EdgeInsetsGeometry padding;
  final List<BoxShadow> shadows;
  final TextStyle titleTextStyle;
  final TextStyle labelTextStyle;
  final TextStyle valueTextStyle;
  final double dotSize;
  final double spacing;

  const ChartTooltip({
    required this.title,
    required this.rows,
    required this.background,
    required this.border,
    required this.borderRadius,
    required this.padding,
    required this.shadows,
    required this.titleTextStyle,
    required this.labelTextStyle,
    required this.valueTextStyle,
    required this.dotSize,
    required this.spacing,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ExcludeSemantics(
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: background,
            borderRadius: borderRadius,
            border: Border.all(color: border),
            boxShadow: shadows,
          ),
          child: IntrinsicWidth(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (title != null) Text(title!, style: titleTextStyle),
                for (final row in rows) ...[
                  SizedBox(height: spacing / 2),
                  Row(
                    children: [
                      ChartColorDot(color: row.color, size: dotSize),
                      SizedBox(width: spacing),
                      Expanded(child: Text(row.title, style: labelTextStyle)),
                      SizedBox(width: spacing * 2),
                      Text(row.value, style: valueTextStyle),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Places a tooltip above [anchor], centered on it and kept inside the chart.
/// When there is no room above it, the tooltip goes next to [anchor].
class ChartTooltipPositionDelegate extends SingleChildLayoutDelegate {
  final Rect anchor;
  final double spacing;

  const ChartTooltipPositionDelegate({
    required this.anchor,
    required this.spacing,
  });

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.loosen();

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final maxX = math.max(0.0, size.width - childSize.width);
    final maxY = math.max(0.0, size.height - childSize.height);
    final above = anchor.top - spacing - childSize.height;
    if (above >= 0) {
      final x = (anchor.center.dx - childSize.width / 2).clamp(0.0, maxX);
      return Offset(x, above);
    }
    // rtl-ignore: the anchor is a rect of the painted chart, in physical coordinates
    final after = anchor.right + spacing;
    final x = after + childSize.width <= size.width
        ? after
        : anchor.left - spacing - childSize.width;
    return Offset(x.clamp(0.0, maxX), anchor.top.clamp(0.0, maxY));
  }

  @override
  bool shouldRelayout(covariant ChartTooltipPositionDelegate oldDelegate) =>
      oldDelegate.anchor != anchor || oldDelegate.spacing != spacing;
}
