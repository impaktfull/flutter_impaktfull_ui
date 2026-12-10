import 'dart:math' as math;
import 'dart:ui';

import 'package:impaktfull_ui/src/theme/color_theme.dart';

/// The default colours of the series of a chart, derived from the colours of
/// a theme.
///
/// The first colour is the accent of the theme. The others keep one lightness
/// and one chroma (in OKLCH, so they look equally bright) and turn the hue of
/// the accent by fixed steps. The order of the steps keeps every two
/// neighbouring colours apart, also for colour blind readers (protanopia and
/// deuteranopia). The colours are lighter on a dark canvas than on a light one,
/// so they keep their contrast in both.
///
/// An accent without a hue (black, white or grey) keeps its place as the first
/// colour; the other colours then start from a calm blue.
class ImpaktfullUiChartPalette {
  const ImpaktfullUiChartPalette._();

  /// The steps (in degrees) the hue of the accent turns for the next colours.
  static const _hueSteps = <double>[120, 320, 160, 40, 200];

  /// The hue the colours start from when the accent has none.
  static const _neutralHue = 255.0;

  /// Below this chroma an accent reads as grey.
  static const _neutralChroma = 0.04;

  static const _lightnessOnLight = 0.58;
  static const _lightnessOnDark = 0.68;
  static const _chroma = 0.14;

  /// The categorical palette of [colors]: the accent, then 5 other colours.
  static List<Color> categorical(ImpaktfullUiColorTheme colors) {
    final isDark = colors.canvas.computeLuminance() < 0.5;
    final accent = _Oklch.fromColor(colors.accent);
    final hue = accent.chroma < _neutralChroma ? _neutralHue : accent.hue;
    final lightness = isDark ? _lightnessOnDark : _lightnessOnLight;
    return [
      colors.accent,
      for (final step in _hueSteps)
        _Oklch(lightness, _chroma, (hue + step) % 360).toColor(),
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
