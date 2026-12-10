import 'dart:ui';

/// One series of an `ImpaktfullUiBarChart`: a value per category.
class ImpaktfullUiBarChartSeries {
  /// The name of the series, shown in the legend and the tooltip and
  /// announced by screen readers, e.g. `Desktop`.
  final String title;

  /// One value per category of the chart, in the same order. A missing value
  /// is 0.
  final List<double> values;

  /// The colour of the bars. Without one, the series takes the colour at its
  /// index in `colors.series` of the theme.
  final Color? color;

  const ImpaktfullUiBarChartSeries({
    required this.title,
    required this.values,
    this.color,
  });

  /// The value of the category at [index], or 0 when there is none.
  double valueAt(int index) => index < values.length ? values[index] : 0;
}
