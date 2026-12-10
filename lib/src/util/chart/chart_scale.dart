import 'dart:math' as math;

/// The value axis of a chart: a range that starts and ends on a round number,
/// with a grid line on every [step].
class ImpaktfullUiChartScale {
  final double min;
  final double max;
  final double step;

  const ImpaktfullUiChartScale._({
    required this.min,
    required this.max,
    required this.step,
  });

  /// A scale from [minValue] to [maxValue] with about [targetSteps] steps of a
  /// round size (1, 2, 2.5 or 5 times a power of 10).
  ///
  /// Without a range (every value is the same, or there are none) the scale
  /// goes from 0 to the value, or from 0 to 1.
  factory ImpaktfullUiChartScale.nice({
    required double minValue,
    required double maxValue,
    int targetSteps = 4,
  }) {
    var low = math.min(minValue, maxValue);
    var high = math.max(minValue, maxValue);
    if (!low.isFinite || !high.isFinite) {
      low = 0;
      high = 1;
    }
    if (high - low == 0) {
      if (high > 0) {
        low = 0;
      } else if (high < 0) {
        high = 0;
      } else {
        high = 1;
      }
    }
    final step = _niceStep((high - low) / targetSteps);
    final min = (low / step).floorToDouble() * step;
    final max = (high / step).ceilToDouble() * step;
    return ImpaktfullUiChartScale._(min: min, max: max, step: step);
  }

  static double _niceStep(double rawStep) {
    final magnitude =
        math.pow(10, (math.log(rawStep) / math.ln10).floorToDouble());
    final normalized = rawStep / magnitude;
    final double nice;
    if (normalized <= 1) {
      nice = 1;
    } else if (normalized <= 2) {
      nice = 2;
    } else if (normalized <= 2.5) {
      nice = 2.5;
    } else if (normalized <= 5) {
      nice = 5;
    } else {
      nice = 10;
    }
    return nice * magnitude;
  }

  double get range => max - min;

  /// The values with a grid line, from [min] to [max].
  List<double> get ticks {
    final amount = (range / step).round();
    return [
      for (var i = 0; i <= amount; i++)
        // Rounded, so 0.1 + 0.2 is not shown as 0.30000000000000004.
        double.parse((min + step * i).toStringAsPrecision(12)),
    ];
  }

  /// Where [value] is between [min] (0) and [max] (1).
  double normalize(double value) => range == 0 ? 0 : (value - min) / range;
}
