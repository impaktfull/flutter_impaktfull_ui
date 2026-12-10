import 'package:material_ui/material_ui.dart';

/// One entry of a [ChartLegend]: a coloured dot with a title and an optional
/// value next to it.
class ChartLegendEntry {
  final Color color;
  final String title;
  final String? value;

  const ChartLegendEntry({
    required this.color,
    required this.title,
    this.value,
  });
}

/// The legend of a chart: what every colour stands for.
///
/// It is only for the eye: a chart announces the title of a series with every
/// value, so the legend is excluded from semantics.
class ChartLegend extends StatelessWidget {
  final List<ChartLegendEntry> entries;
  final TextStyle textStyle;
  final TextStyle valueTextStyle;
  final double dotSize;
  final double dotSpacing;
  final double itemSpacing;
  final WrapAlignment alignment;

  const ChartLegend({
    required this.entries,
    required this.textStyle,
    required this.valueTextStyle,
    required this.dotSize,
    required this.dotSpacing,
    required this.itemSpacing,
    this.alignment = WrapAlignment.start,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Wrap(
        alignment: alignment,
        spacing: itemSpacing,
        runSpacing: dotSpacing,
        children: [
          for (final entry in entries)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ChartColorDot(color: entry.color, size: dotSize),
                SizedBox(width: dotSpacing),
                Text(entry.title, style: textStyle),
                if (entry.value != null) ...[
                  SizedBox(width: dotSpacing),
                  Text(entry.value!, style: valueTextStyle),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

/// The coloured dot of a series in a legend or a tooltip.
class ChartColorDot extends StatelessWidget {
  final Color color;
  final double size;

  const ChartColorDot({
    required this.color,
    required this.size,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
