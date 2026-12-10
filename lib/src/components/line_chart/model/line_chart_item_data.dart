import 'dart:ui';
import 'dart:math' as math;

import 'package:impaktfull_ui/src/components/line_chart/model/line_chart_item_data_item.dart';
import 'package:impaktfull_ui/src/components/line_chart/model/line_chart_item_style.dart';

class ImpaktfullUiLineChartItemData<T, E> {
  final List<ImpaktfullUiLineChartItemDataItem<T, E>> points;
  final Offset Function(T, E) offsetBuilder;
  final double? _minX;
  final double? _maxX;
  final double? _minY;
  final double? _maxY;
  final ImpaktfullUiLineChartItemStyle? style;

  /// Whether the range that is computed from the points includes 0.
  ///
  /// `true` (the default) starts the chart at 0, so the height of a line is
  /// relative to 0. Pass `false` for values that are far from 0 (a body
  /// weight, a stock price): the chart then uses the range of the points.
  /// An explicit [minX], [maxX], [minY] or [maxY] is always used as it is.
  final bool includeZero;

  double get minX => _minX ?? _range((offset) => offset.dx, math.min);
  double get maxX => _maxX ?? _range((offset) => offset.dx, math.max);
  double get minY => _minY ?? _range((offset) => offset.dy, math.min);
  double get maxY => _maxY ?? _range((offset) => offset.dy, math.max);

  double _range(
    double Function(Offset offset) value,
    double Function(double a, double b) combine,
  ) {
    final values =
        points.map((point) => value(offsetBuilder(point.x, point.y)));
    if (values.isEmpty) return 0;
    if (includeZero) return values.fold(0, combine);
    return values.reduce(combine);
  }

  ImpaktfullUiLineChartItemData({
    required this.points,
    required this.offsetBuilder,
    this.style,
    this.includeZero = true,
    double? minX,
    double? maxX,
    double? minY,
    double? maxY,
  })  : _minX = minX,
        _maxX = maxX,
        _minY = minY,
        _maxY = maxY;
}
