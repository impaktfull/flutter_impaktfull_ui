import 'dart:ui';

/// One segment of an `ImpaktfullUiPieChart`.
class ImpaktfullUiPieChartSegment {
  /// The name of the segment, shown in the legend and the tooltip and
  /// announced by screen readers, e.g. `Photos`.
  final String title;

  /// The size of the segment. The chart shows every value as a part of the
  /// total; a value of 0 or less is not drawn.
  final double value;

  /// The colour of the segment. Without one, the segment takes the colour at
  /// its index in `colors.series` of the theme.
  final Color? color;

  const ImpaktfullUiPieChartSegment({
    required this.title,
    required this.value,
    this.color,
  });
}
