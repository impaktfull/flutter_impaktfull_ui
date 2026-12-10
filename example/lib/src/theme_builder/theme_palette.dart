import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

/// The surfaces of a [ThemePalette] in one brightness: the canvas, the two
/// card steps and the hairline between them.
@immutable
class PaletteSurfaces {
  final Color canvas;
  final Color card;
  final Color card2;
  final Color border;

  const PaletteSurfaces({
    required this.canvas,
    required this.card,
    required this.card2,
    required this.border,
  });

  /// [colors] with these surfaces. Only the surfaces change: the text of the
  /// impaktfull theme is ink at an opacity in light, so it takes the tint of
  /// the surface it is on, and a near-white with a muted grey in dark.
  ImpaktfullUiColorTheme applyTo(ImpaktfullUiColorTheme colors) =>
      colors.copyWith(
        canvas: canvas,
        card: card,
        card2: card2,
        border: border,
      );
}

/// The colour scheme of the surfaces of the impaktfull theme: a light and a
/// dark ladder of canvas, card, muted card and border.
///
/// The text tokens stay those of the theme (the text styles of a theme are
/// built from its colours when the theme is built, `copyWithBaseTokens` does
/// not rebuild them), so every ladder is chosen to keep text and secondary
/// text at 4.5:1 or more on every surface, in light and in dark
/// (`test/theme_builder/theme_palette_test.dart`).
enum ThemePalette {
  /// The ink and paper of impaktfull.com: the surfaces of
  /// `ImpaktfullUiTheme.getDefault` and `getDefaultDark`.
  neutral(
    title: 'Neutral',
    swatch: Color(0xFF737378),
    light: PaletteSurfaces(
      canvas: Color(0xFFF6F6F7),
      card: Color(0xFFFFFFFF),
      card2: Color(0xFFF2F2F3),
      border: Color(0x14060607),
    ),
    dark: PaletteSurfaces(
      canvas: Color(0xFF060607),
      card: Color(0xFF0F0F12),
      card2: Color(0xFF18181C),
      border: Color(0x14FFFFFF),
    ),
  ),
  slate(
    title: 'Slate',
    swatch: Color(0xFF64748B),
    light: PaletteSurfaces(
      canvas: Color(0xFFF4F7FB),
      card: Color(0xFFFFFFFF),
      card2: Color(0xFFEDF1F7),
      border: Color(0x1A0F172A),
    ),
    dark: PaletteSurfaces(
      canvas: Color(0xFF050811),
      card: Color(0xFF0C111C),
      card2: Color(0xFF151C29),
      border: Color(0x17CBD5E1),
    ),
  ),
  zinc(
    title: 'Zinc',
    swatch: Color(0xFF71717A),
    light: PaletteSurfaces(
      canvas: Color(0xFFF4F4F5),
      card: Color(0xFFFFFFFF),
      card2: Color(0xFFEDEDEF),
      border: Color(0x1A18181B),
    ),
    dark: PaletteSurfaces(
      canvas: Color(0xFF09090B),
      card: Color(0xFF131316),
      card2: Color(0xFF1C1C20),
      border: Color(0x1AF4F4F5),
    ),
  ),
  stone(
    title: 'Stone',
    swatch: Color(0xFF78716C),
    light: PaletteSurfaces(
      canvas: Color(0xFFF6F5F3),
      card: Color(0xFFFFFFFF),
      card2: Color(0xFFF0EEEA),
      border: Color(0x171C1917),
    ),
    dark: PaletteSurfaces(
      canvas: Color(0xFF0C0A09),
      card: Color(0xFF151311),
      card2: Color(0xFF1E1B19),
      border: Color(0x17F5F5F4),
    ),
  ),
  sand(
    title: 'Sand',
    swatch: Color(0xFFA8916E),
    light: PaletteSurfaces(
      canvas: Color(0xFFF6F1E9),
      card: Color(0xFFFFFCF7),
      card2: Color(0xFFEFE8DC),
      border: Color(0x1F3D2E1A),
    ),
    dark: PaletteSurfaces(
      canvas: Color(0xFF0E0C09),
      card: Color(0xFF18150F),
      card2: Color(0xFF221E17),
      border: Color(0x1AF5E9D6),
    ),
  ),
  olive(
    title: 'Olive',
    swatch: Color(0xFF7C8463),
    light: PaletteSurfaces(
      canvas: Color(0xFFF3F5EF),
      card: Color(0xFFFDFEFA),
      card2: Color(0xFFEAEDE3),
      border: Color(0x1C283018),
    ),
    dark: PaletteSurfaces(
      canvas: Color(0xFF090B07),
      card: Color(0xFF12150F),
      card2: Color(0xFF1B1F17),
      border: Color(0x1AE8EDDC),
    ),
  );

  final String title;

  /// The colour of the palette in the picker of the theme builder.
  final Color swatch;
  final PaletteSurfaces light;
  final PaletteSurfaces dark;

  const ThemePalette({
    required this.title,
    required this.swatch,
    required this.light,
    required this.dark,
  });

  PaletteSurfaces surfaces(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;
}

/// A named bundle of the shape tokens of the impaktfull theme: the radius
/// scale and the depth of a card. Only tokens a theme really has: the seed
/// of `ImpaktfullUiDimensTheme.getDefault(radius:)` and the
/// `ImpaktfullUiShadowsTheme` of the theme.
enum ThemeLook {
  /// The look of `ImpaktfullUiTheme.getDefault`: controls at 10, cards at 16
  /// and very soft layered shadows.
  standard(
    title: 'Default',
    description: 'Controls at 10, cards at 16, barely-there shadows.',
    radius: null,
    depth: ThemeLookDepth.standard,
  ),
  soft(
    title: 'Soft',
    description: 'Rounder corners and cards that lift off the page.',
    radius: 16,
    depth: ThemeLookDepth.lifted,
  ),
  crisp(
    title: 'Crisp',
    description: 'Tight corners and flat cards: depth from hairlines only.',
    radius: 6,
    depth: ThemeLookDepth.flat,
  ),
  round(
    title: 'Round',
    description: 'Pill buttons and fields, generous card corners.',
    radius: 24,
    depth: ThemeLookDepth.standard,
  ),
  sharp(
    title: 'Sharp',
    description: 'Square corners and flat cards, an editorial grid.',
    radius: 0,
    depth: ThemeLookDepth.flat,
  );

  final String title;
  final String description;

  /// The radius of a control, `null` for the one of the base.
  final double? radius;
  final ThemeLookDepth depth;

  const ThemeLook({
    required this.title,
    required this.description,
    required this.radius,
    required this.depth,
  });
}

/// How a [ThemeLook] lifts a card off the page.
enum ThemeLookDepth {
  /// The shadows of the theme.
  standard,

  /// A card has a visible drop shadow in light
  /// (`ImpaktfullUiShadowsTheme.getDefault`). Dark keeps its surface steps.
  lifted,

  /// A card has no shadow (`extraSmall` and `small` are empty): only its
  /// hairline. A menu or a dialog that floats keeps its shadow.
  flat;

  /// The shadow colour of [lifted].
  static const liftedShadowBase = Color(0xFF060607);

  /// The shadows of this depth on top of [shadows], the shadows of the
  /// theme of [brightness].
  ImpaktfullUiShadowsTheme apply(
    ImpaktfullUiShadowsTheme shadows,
    Brightness brightness,
  ) =>
      switch (this) {
        ThemeLookDepth.standard => shadows,
        ThemeLookDepth.lifted => brightness == Brightness.dark
            ? shadows
            : ImpaktfullUiShadowsTheme.getDefault(
                shadowBase: liftedShadowBase,
              ),
        ThemeLookDepth.flat =>
          shadows.copyWith(extraSmall: const [], small: const []),
      };
}
