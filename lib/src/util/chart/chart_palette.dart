import 'dart:math' as math;
import 'dart:ui';

import 'package:impaktfull_ui/src/theme/color_theme.dart';

/// The default colours of the series of a chart, derived from the colours of
/// a theme.
///
/// One hero colour: the first series is the accent of the theme, the others
/// are tints and shades of the same hue (in OKLCH). Neighbouring colours are
/// far apart in lightness, so they stay apart without relying on hue, also
/// for colour blind readers. The steps are lighter on a dark canvas than on
/// a light one, so they keep their contrast in both.
///
/// An accent without a hue (black, white or grey) gives greys.
class ImpaktfullUiChartPalette {
  const ImpaktfullUiChartPalette._();

  /// Below this chroma an accent reads as grey.
  static const _neutralChroma = 0.04;

  /// The lightness and chroma of the colours after the accent, on a light
  /// canvas.
  static const _stepsOnLight = <(double, double)>[
    (0.80, 0.10),
    (0.40, 0.12),
    (0.90, 0.05),
    (0.30, 0.08),
    (0.68, 0.14),
  ];

  /// The lightness and chroma of the colours after the accent, on a dark
  /// canvas.
  static const _stepsOnDark = <(double, double)>[
    (0.84, 0.09),
    (0.46, 0.13),
    (0.93, 0.04),
    (0.36, 0.09),
    (0.72, 0.13),
  ];

  /// The categorical palette of [colors]: the accent, then 5 tints and
  /// shades of it.
  static List<Color> categorical(ImpaktfullUiColorTheme colors) {
    final isDark = colors.canvas.computeLuminance() < 0.5;
    final accent = _Oklch.fromColor(colors.accent);
    final isNeutral = accent.chroma < _neutralChroma;
    return [
      colors.accent,
      for (final (lightness, chroma) in isDark ? _stepsOnDark : _stepsOnLight)
        _Oklch(lightness, isNeutral ? 0 : chroma, accent.hue).toColor(),
    ];
  }
}

class _Oklch {
  final double lightness;
  final double chroma;
  final double hue;

  const _Oklch(this.lightness, this.chroma, this.hue);

  static double _toLinear(double channel) => channel <= 0.04045
      ? channel / 12.92
      : math.pow((channel + 0.055) / 1.055, 2.4).toDouble();

  static double _toGamma(double channel) => channel <= 0.0031308
      ? channel * 12.92
      : 1.055 * math.pow(channel, 1 / 2.4) - 0.055;

  static double _cbrt(double value) => value < 0
      ? -math.pow(-value, 1 / 3).toDouble()
      : math.pow(value, 1 / 3).toDouble();

  factory _Oklch.fromColor(Color color) {
    final r = _toLinear(color.r);
    final g = _toLinear(color.g);
    final b = _toLinear(color.b);
    final l = _cbrt(0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * b);
    final m = _cbrt(0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * b);
    final s = _cbrt(0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * b);
    final lightness = 0.2104542553 * l + 0.7936177850 * m - 0.0040720468 * s;
    final a = 1.9779984951 * l - 2.4285922050 * m + 0.4505937099 * s;
    final bb = 0.0259040371 * l + 0.7827717662 * m - 0.8086757660 * s;
    final hue = (math.atan2(bb, a) * 180 / math.pi + 360) % 360;
    return _Oklch(lightness, math.sqrt(a * a + bb * bb), hue);
  }

  static List<double> _toLinearRgb(
      double lightness, double chroma, double hue) {
    final radians = hue * math.pi / 180;
    final a = chroma * math.cos(radians);
    final b = chroma * math.sin(radians);
    final l = math.pow(lightness + 0.3963377774 * a + 0.2158037573 * b, 3);
    final m = math.pow(lightness - 0.1055613458 * a - 0.0638541728 * b, 3);
    final s = math.pow(lightness - 0.0894841775 * a - 1.2914855480 * b, 3);
    return [
      4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s,
      -1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s,
      -0.0041960863 * l - 0.7034186147 * m + 1.7076147010 * s,
    ];
  }

  /// The colour, with less chroma when it does not fit in sRGB.
  Color toColor() {
    var reducedChroma = chroma;
    var rgb = _toLinearRgb(lightness, reducedChroma, hue);
    for (var i = 0;
        i < 60 && rgb.any((channel) => channel < 0 || channel > 1);
        i++) {
      reducedChroma *= 0.95;
      rgb = _toLinearRgb(lightness, reducedChroma, hue);
    }
    int channel(double value) =>
        (_toGamma(value.clamp(0.0, 1.0)) * 255).round().clamp(0, 255);
    return Color.fromARGB(
        255, channel(rgb[0]), channel(rgb[1]), channel(rgb[2]));
  }
}
