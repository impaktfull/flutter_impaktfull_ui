import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_recipe.dart';
import 'package:material_ui/material_ui.dart';

/// Every palette keeps the text of the theme readable: text, secondary and
/// tertiary text at 4.5:1 (WCAG AA for body text) or more on the canvas, the
/// card and the muted card, in light and in dark, with every accent of the
/// builder.
///
/// Tertiary text needs 4.5:1 too: the impaktfull theme uses it for small
/// text that carries information (subtitles, hints, placeholders, table
/// headers, chart labels), not only for large or decorative text.
void main() {
  /// [color] as it shows on [background]: the light text of the impaktfull
  /// theme is ink at an opacity.
  Color on(Color color, Color background) =>
      Color.alphaBlend(color, background);

  for (final palette in ThemePalette.values) {
    for (final brightness in Brightness.values) {
      test('${palette.title} in ${brightness.name} keeps text readable', () {
        final theme = ThemeRecipe(palette: palette).buildTheme(brightness);
        final colors = theme.colors;
        final textStyles = theme.textStyles;
        final surfaces = {
          'canvas': colors.canvas,
          'card': colors.card,
          'card2': colors.card2,
        };
        final texts = {
          'text': colors.text,
          'textSecondary': colors.textSecondary,
          'textTertiary': colors.textTertiary,
          // What a widget really paints: the text styles of the theme.
          'onCanvas': textStyles.onCanvas.text.medium.color!,
          'onCanvasSecondary': textStyles.onCanvasSecondary.text.medium.color!,
          'onCanvasTertiary': textStyles.onCanvasTertiary.text.medium.color!,
          'onCard': textStyles.onCard.text.medium.color!,
          'onCardSecondary': textStyles.onCardSecondary.text.medium.color!,
          'onCardTertiary': textStyles.onCardTertiary.text.medium.color!,
          // And a few component texts in the muted colour.
          'input placeholder':
              theme.components.inputField.textStyles.placeholder.color!,
          'section subtitle':
              theme.components.sectionTitle.textStyles.subtitle!.color!,
          'chip': theme.components.chip.textStyles.title.color!,
        };
        for (final MapEntry(key: surfaceName, value: surface)
            in surfaces.entries) {
          expect(surface.a, 1, reason: '$surfaceName is opaque');
          for (final MapEntry(key: textName, value: text) in texts.entries) {
            final ratio = ThemeRecipe.contrast(on(text, surface), surface);
            expect(
              ratio,
              greaterThanOrEqualTo(4.5),
              reason: '$textName on $surfaceName: '
                  '${ratio.toStringAsFixed(2)}:1',
            );
          }
        }
      });

      test('${palette.title} in ${brightness.name} colours the text', () {
        final theme = ThemeRecipe(palette: palette).buildTheme(brightness);
        final colors = palette.colors(brightness);
        final textStyles = theme.textStyles;
        expect(textStyles.onCanvas.text.medium.color, colors.text);
        expect(textStyles.onCard.display.small.color, colors.text);
        expect(textStyles.onCardSecondary.text.small.color, colors.textMuted);
        expect(textStyles.onCanvasTertiary.text.small.color, colors.textMuted);
        expect(theme.components.button.textStyles.grey.color, colors.text);
        // The typography of the impaktfull theme stays.
        final base = ThemeRecipe().buildTheme(brightness).textStyles;
        expect(
          textStyles.onCard.display.large,
          base.onCard.display.large.copyWith(color: colors.text),
        );
      });
    }
  }

  test('a palette changes only its colours', () {
    for (final brightness in Brightness.values) {
      final base = ThemeRecipe().buildTheme(brightness).colors;
      for (final palette in ThemePalette.values) {
        final colors =
            ThemeRecipe(palette: palette).buildTheme(brightness).colors;
        final paletteColors = palette.colors(brightness);
        expect(
          colors,
          base.copyWith(
            canvas: paletteColors.canvas,
            card: paletteColors.card,
            card2: paletteColors.card2,
            border: paletteColors.border,
            text: paletteColors.text,
            textSecondary: paletteColors.textMuted,
            textTertiary: paletteColors.textMuted,
          ),
        );
      }
    }
  });

  test('the neutral palette is the impaktfull theme', () {
    expect(
      ThemePalette.neutral.light.applyTo(
        ImpaktfullUiTheme.getDefault().colors,
      ),
      ImpaktfullUiTheme.getDefault().colors,
    );
    expect(
      ThemePalette.neutral.dark.applyTo(
        ImpaktfullUiTheme.getDefaultDark().colors,
      ),
      ImpaktfullUiTheme.getDefaultDark().colors,
    );
  });

  test('the primary button keeps its text readable on every accent', () {
    const accents = [
      Color(0xFF0EA5E9),
      Color(0xFF2563EB),
      Color(0xFF0D9488),
      Color(0xFF16A34A),
      Color(0xFFD97706),
      Color(0xFFEA580C),
      Color(0xFFE11D48),
      Color(0xFFDB2777),
    ];
    for (final accent in accents) {
      for (final brightness in Brightness.values) {
        final theme = ThemeRecipe(
          accent: accent,
          palette: ThemePalette.sand,
        ).buildTheme(brightness);
        final button = theme.components.button;
        expect(
          ThemeRecipe.contrast(
            button.textStyles.primary.color!,
            button.colors.primary,
          ),
          greaterThanOrEqualTo(4.5),
          reason: '$accent in ${brightness.name}',
        );
      }
    }
  });
}
