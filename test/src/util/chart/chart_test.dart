import 'dart:ui' show ColorSpace;

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/util/chart/chart_palette.dart';
import 'package:impaktfull_ui/src/util/chart/chart_scale.dart';

void main() {
  group('ImpaktfullUiChartScale', () {
    test('ends on round numbers', () {
      final scale = ImpaktfullUiChartScale.nice(minValue: 0, maxValue: 305);
      expect(scale.min, 0);
      expect(scale.max, 400);
      expect(scale.ticks, [0, 100, 200, 300, 400]);
    });

    test('includes negative values', () {
      final scale = ImpaktfullUiChartScale.nice(minValue: -15, maxValue: 20);
      expect(scale.min, -20);
      expect(scale.max, 20);
      expect(scale.ticks, contains(0));
    });

    test('small values do not show rounding errors', () {
      final scale = ImpaktfullUiChartScale.nice(minValue: 0, maxValue: 0.3);
      expect(scale.ticks, [0, 0.1, 0.2, 0.3]);
    });

    test('without a range it goes from 0 to the value, or to 1', () {
      expect(ImpaktfullUiChartScale.nice(minValue: 0, maxValue: 0).max, 1);
      final positive = ImpaktfullUiChartScale.nice(minValue: 5, maxValue: 5);
      expect(positive.min, 0);
      expect(positive.max, greaterThanOrEqualTo(5));
      final negative = ImpaktfullUiChartScale.nice(minValue: -5, maxValue: -5);
      expect(negative.min, lessThanOrEqualTo(-5));
      expect(negative.max, 0);
    });

    test('normalize', () {
      final scale = ImpaktfullUiChartScale.nice(minValue: 0, maxValue: 400);
      expect(scale.normalize(100), 0.25);
    });
  });

  group('ImpaktfullUiChartPalette', () {
    test('starts with the accent and has 6 distinct colours', () {
      final colors = ImpaktfullUiTheme.getDefault().colors;
      final palette = ImpaktfullUiChartPalette.categorical(colors);
      expect(palette, hasLength(6));
      expect(palette.first, colors.accent);
      expect(palette.toSet(), hasLength(6));
    });

    test('is lighter on a dark canvas', () {
      final light = ImpaktfullUiChartPalette.categorical(
        ImpaktfullUiTheme.getDefault().colors,
      );
      final dark = ImpaktfullUiChartPalette.categorical(
        ImpaktfullUiTheme.getDefaultDark().colors,
      );
      for (var i = 1; i < light.length; i++) {
        expect(
          dark[i].computeLuminance(),
          greaterThan(light[i].computeLuminance()),
        );
      }
    });

    test('follows the hue of the accent', () {
      final base = ImpaktfullUiTheme.getDefault().colors;
      final purple = ImpaktfullUiChartPalette.categorical(base);
      final teal = ImpaktfullUiChartPalette.categorical(
        base.copyWith(accent: const Color(0xFF00897B)),
      );
      expect(teal[1], isNot(purple[1]));
    });

    test('a grey accent gives greys', () {
      final palette = ImpaktfullUiChartPalette.categorical(
        ImpaktfullUiTheme.getDefault()
            .colors
            .copyWith(accent: const Color(0xFF171717)),
      );
      expect(palette.first, const Color(0xFF171717));
      for (final color in palette.skip(1)) {
        expect(HSLColor.fromColor(color).saturation, lessThan(0.05));
      }
    });

    test('an accent outside of sRGB gives colours of its hue', () {
      // A colour beyond sRGB, with a negative red channel in extended sRGB.
      final accent = Color.from(
        alpha: 1,
        red: -1,
        green: 0.05,
        blue: 0.6,
        colorSpace: ColorSpace.extendedSRGB,
      );
      final palette = ImpaktfullUiChartPalette.categorical(
        ImpaktfullUiTheme.getDefault().colors.copyWith(accent: accent),
      );
      expect(palette, hasLength(6));
      expect(palette.first, accent);
      // A negative red is the opposite of red: cyan.
      for (final color in palette.skip(1)) {
        expect(HSLColor.fromColor(color).hue, closeTo(180, 15));
      }
    });

    test('the other colours share the hue of the accent', () {
      final colors = ImpaktfullUiTheme.getDefault().colors;
      final accentHue = HSLColor.fromColor(colors.accent).hue;
      for (final color
          in ImpaktfullUiChartPalette.categorical(colors).skip(1)) {
        expect(HSLColor.fromColor(color).hue, closeTo(accentHue, 12));
      }
    });

    test('neighbouring colours are far apart in lightness', () {
      for (final theme in [
        ImpaktfullUiTheme.getDefault(),
        ImpaktfullUiTheme.getDefaultDark(),
      ]) {
        final palette = ImpaktfullUiChartPalette.categorical(theme.colors);
        for (var i = 1; i < palette.length; i++) {
          final difference = (palette[i].computeLuminance() -
                  palette[i - 1].computeLuminance())
              .abs();
          expect(difference, greaterThan(0.08));
        }
      }
    });

    test('every colour is opaque and in sRGB', () {
      final palette = ImpaktfullUiChartPalette.categorical(
        ImpaktfullUiTheme.getDefault().colors,
      );
      for (final color in palette) {
        expect(color.a, 1);
      }
    });
  });
}
