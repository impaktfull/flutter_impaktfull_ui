import 'package:impaktfull_ui_example/src/theme_builder/theme_recipe.dart';
import 'package:material_ui/material_ui.dart';

/// A named theme of the theme gallery. It is a [ThemeRecipe], so the gallery,
/// the theme builder and a shared link all build it the same way.
@immutable
class CuratedTheme {
  /// The name in the gallery, unique.
  final String name;
  final String description;
  final ThemeRecipe recipe;

  const CuratedTheme({
    required this.name,
    required this.description,
    required this.recipe,
  });

  /// The choices of [recipe] that make it this theme, as short labels:
  /// `Slate`, `Crisp`, `Geist Mono`, `Dark only`.
  List<String> get traits => [
        if (recipe.base != ThemeBase.impaktfull) recipe.base.title,
        if (recipe.palette != null) recipe.palette!.title,
        if (recipe.look != null) recipe.look!.title,
        if (recipe.font != null) recipe.resolvedFont.title,
        if (recipe.radius != null) 'Radius ${recipe.radius!.round()}',
        switch (recipe.appearance) {
          ThemeAppearance.light => 'Light only',
          ThemeAppearance.dark => 'Dark only',
          ThemeAppearance.both => 'Light + dark',
        },
      ];

  /// The themes of the gallery, in the order it shows them.
  static final all = [
    CuratedTheme(
      name: 'impaktfull',
      description: 'Ink and paper with a purple accent: the default theme.',
      recipe: ThemeRecipe(),
    ),
    CuratedTheme(
      name: 'Tide',
      description: 'Cool slate surfaces, a sky accent and crisp corners.',
      recipe: ThemeRecipe(
        accent: const Color(0xFF0EA5E9),
        palette: ThemePalette.slate,
        look: ThemeLook.crisp,
      ),
    ),
    CuratedTheme(
      name: 'Grove',
      description: 'Olive surfaces and a calm green on soft, lifted cards.',
      recipe: ThemeRecipe(
        accent: const Color(0xFF16A34A),
        palette: ThemePalette.olive,
        look: ThemeLook.soft,
      ),
    ),
    CuratedTheme(
      name: 'Terracotta',
      description: 'Warm sand, burnt orange and pill-shaped controls.',
      recipe: ThemeRecipe(
        accent: const Color(0xFFEA580C),
        palette: ThemePalette.sand,
        look: ThemeLook.round,
      ),
    ),
    CuratedTheme(
      name: 'Blueprint',
      description: 'Square corners and a mono font, for technical tools.',
      recipe: ThemeRecipe(
        accent: const Color(0xFF2563EB),
        palette: ThemePalette.zinc,
        look: ThemeLook.sharp,
        font: ThemeFont.geistMono,
      ),
    ),
    CuratedTheme(
      name: 'Blossom',
      description: 'Stone surfaces with a pink accent, soft and friendly.',
      recipe: ThemeRecipe(
        accent: const Color(0xFFDB2777),
        palette: ThemePalette.stone,
        look: ThemeLook.soft,
      ),
    ),
    CuratedTheme(
      name: 'Ledger',
      description: 'Warm stone, an amber accent and the font of the platform.',
      recipe: ThemeRecipe(
        accent: const Color(0xFFD97706),
        palette: ThemePalette.stone,
        look: ThemeLook.crisp,
        font: ThemeFont.system,
      ),
    ),
    CuratedTheme(
      name: 'Midnight',
      description: 'Dark only: deep slate with a teal accent.',
      recipe: ThemeRecipe(
        accent: const Color(0xFF0D9488),
        palette: ThemePalette.slate,
        appearance: ThemeAppearance.dark,
      ),
    ),
    CuratedTheme(
      name: 'shadcn/ui',
      description: 'The shadcn/ui preset: neutral, flat and precise.',
      recipe: ThemeRecipe(base: ThemeBase.shadcn),
    ),
    CuratedTheme(
      name: 'shadcn/ui Violet',
      description: 'The shadcn/ui preset with a violet primary and rounder '
          'corners.',
      recipe: ThemeRecipe(
        base: ThemeBase.shadcn,
        accent: const Color(0xFF7C3AED),
        radius: 14,
      ),
    ),
    CuratedTheme(
      name: 'Ant Design',
      description: 'The Ant Design preset: its blue, its radius of 6.',
      recipe: ThemeRecipe(base: ThemeBase.antDesign),
    ),
  ];

  /// The curated theme that is [recipe], if there is one.
  static CuratedTheme? of(ThemeRecipe recipe) {
    for (final theme in all) {
      if (theme.recipe == recipe) return theme;
    }
    return null;
  }
}
