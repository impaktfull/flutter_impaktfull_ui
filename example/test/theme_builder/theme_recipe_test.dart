import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_recipe.dart';
import 'package:material_ui/material_ui.dart';

/// The theme builder shows a theme and the code for it. For each recipe
/// below, the code it generates is the expected snippet, and that snippet
/// (pasted as Dart in the test, so the analyzer compiles it) builds a theme
/// equal to the one the builder previews.
void main() {
  void expectRecipe(
    ThemeRecipe recipe, {
    required String code,
    required ImpaktfullUiTheme? light,
    required ImpaktfullUiTheme? dark,
  }) {
    expect(recipe.code(), code);
    if (light != null) {
      expect(recipe.buildTheme(Brightness.light), light);
    }
    if (dark != null) {
      expect(recipe.buildTheme(Brightness.dark), dark);
    }
  }

  test('the untouched default is the shortest code', () {
    final recipe = ThemeRecipe();
    expect(recipe.isDefault, isTrue);
    expect(recipe.toQuery(), isEmpty);
    expectRecipe(
      recipe,
      code: '''
ImpaktfullUiApp(
  title: 'My app',
  impaktfullUiTheme: ImpaktfullUiTheme.getDefault(),
  impaktfullUiDarkTheme: ImpaktfullUiTheme.getDefaultDark(),
  home: const MyHomeScreen(),
);''',
      light: ImpaktfullUiTheme.getDefault(),
      dark: ImpaktfullUiTheme.getDefaultDark(),
    );
  });

  test('choosing the defaults of the base again adds no code', () {
    final recipe = ThemeRecipe(
      accent: const Color(0xFF7D64F2),
      radius: 10,
      font: ThemeFont.geist,
    );
    expect(recipe, ThemeRecipe.defaults);
    expect(recipe.code(), ThemeRecipe.defaults.code());
  });

  test('an accent in light only', () {
    final theme = ImpaktfullUiTheme.getDefault();
    expectRecipe(
      ThemeRecipe(
        accent: const Color(0xFF0EA5E9),
        appearance: ThemeAppearance.light,
      ),
      code: '''
final theme = ImpaktfullUiTheme.getDefault();

ImpaktfullUiApp(
  title: 'My app',
  impaktfullUiTheme: theme.copyWithBaseTokens(
    colors: theme.colors.copyWith(accent: const Color(0xFF0EA5E9)),
  ),
  home: const MyHomeScreen(),
);''',
      light: theme.copyWithBaseTokens(
        colors: theme.colors.copyWith(accent: const Color(0xFF0EA5E9)),
      ),
      dark: null,
    );
  });

  test('the accent reaches the primary button', () {
    final recipe = ThemeRecipe(accent: const Color(0xFF16A34A));
    final defaultButton =
        ImpaktfullUiTheme.getDefault().components.button.colors.primary;
    final button =
        recipe.buildTheme(Brightness.light).components.button.colors.primary;
    expect(button, isNot(defaultButton));
    expect(button.g, greaterThan(button.r));
  });

  test('an accent and a radius in light and dark', () {
    final theme = ImpaktfullUiTheme.getDefault();
    final darkTheme = ImpaktfullUiTheme.getDefaultDark();
    expectRecipe(
      ThemeRecipe(accent: const Color(0xFF0EA5E9), radius: 16),
      code: '''
final theme = ImpaktfullUiTheme.getDefault();
final darkTheme = ImpaktfullUiTheme.getDefaultDark();

ImpaktfullUiApp(
  title: 'My app',
  impaktfullUiTheme: theme.copyWithBaseTokens(
    colors: theme.colors.copyWith(accent: const Color(0xFF0EA5E9)),
    dimens: ImpaktfullUiDimensTheme.getDefault(radius: 16),
  ),
  impaktfullUiDarkTheme: darkTheme.copyWithBaseTokens(
    colors: darkTheme.colors.copyWith(accent: const Color(0xFF0EA5E9)),
    dimens: ImpaktfullUiDimensTheme.getDefault(radius: 16),
  ),
  home: const MyHomeScreen(),
);''',
      light: theme.copyWithBaseTokens(
        colors: theme.colors.copyWith(accent: const Color(0xFF0EA5E9)),
        dimens: ImpaktfullUiDimensTheme.getDefault(radius: 16),
      ),
      dark: darkTheme.copyWithBaseTokens(
        colors: darkTheme.colors.copyWith(accent: const Color(0xFF0EA5E9)),
        dimens: ImpaktfullUiDimensTheme.getDefault(radius: 16),
      ),
    );
  });

  test('a radius in dark only', () {
    expectRecipe(
      ThemeRecipe(radius: 0, appearance: ThemeAppearance.dark),
      code: '''
ImpaktfullUiApp(
  title: 'My app',
  impaktfullUiTheme: ImpaktfullUiTheme.getDefaultDark().copyWithBaseTokens(
    dimens: ImpaktfullUiDimensTheme.getDefault(radius: 0),
  ),
  home: const MyHomeScreen(),
);''',
      light: null,
      dark: ImpaktfullUiTheme.getDefaultDark().copyWithBaseTokens(
        dimens: ImpaktfullUiDimensTheme.getDefault(radius: 0),
      ),
    );
  });

  test('the font of the platform and a radius', () {
    final theme = ImpaktfullUiTheme.getDefault(
      fontFamilyDisplay: null,
      fontFamilyText: null,
      fontFamilyMono: null,
    );
    expectRecipe(
      ThemeRecipe(
        font: ThemeFont.system,
        radius: 6,
        appearance: ThemeAppearance.light,
      ),
      code: '''
final theme = ImpaktfullUiTheme.getDefault(
  fontFamilyDisplay: null,
  fontFamilyText: null,
  fontFamilyMono: null,
);

ImpaktfullUiApp(
  title: 'My app',
  impaktfullUiTheme: theme.copyWithBaseTokens(
    dimens: ImpaktfullUiDimensTheme.getDefault(radius: 6),
  ),
  home: const MyHomeScreen(),
);''',
      light: theme.copyWithBaseTokens(
        dimens: ImpaktfullUiDimensTheme.getDefault(radius: 6),
      ),
      dark: null,
    );
  });

  test('Geist Mono', () {
    expectRecipe(
      ThemeRecipe(
        font: ThemeFont.geistMono,
        appearance: ThemeAppearance.dark,
      ),
      code: '''
ImpaktfullUiApp(
  title: 'My app',
  impaktfullUiTheme: ImpaktfullUiTheme.getDefaultDark(
    fontFamilyDisplay: 'GeistMono',
    fontFamilyText: 'GeistMono',
  ),
  home: const MyHomeScreen(),
);''',
      light: null,
      dark: ImpaktfullUiTheme.getDefaultDark(
        fontFamilyDisplay: 'GeistMono',
        fontFamilyText: 'GeistMono',
      ),
    );
  });

  test('shadcn/ui with an accent, a radius and Geist', () {
    expectRecipe(
      ThemeRecipe(
        base: ThemeBase.shadcn,
        accent: const Color(0xFFF59E0B),
        radius: 14,
        font: ThemeFont.geist,
      ),
      code: '''
ImpaktfullUiApp(
  title: 'My app',
  impaktfullUiTheme: ImpaktfullUiShadcnTheme.light(
    colors: ImpaktfullUiShadcnColors.light.copyWith(
      primary: const Color(0xFFF59E0B),
      primaryForeground: const Color(0xFF171717),
    ),
    radius: 14,
    fontFamily: 'Geist',
  ),
  impaktfullUiDarkTheme: ImpaktfullUiShadcnTheme.dark(
    colors: ImpaktfullUiShadcnColors.dark.copyWith(
      primary: const Color(0xFFF59E0B),
    ),
    radius: 14,
    fontFamily: 'Geist',
  ),
  home: const MyHomeScreen(),
);''',
      light: ImpaktfullUiShadcnTheme.light(
        colors: ImpaktfullUiShadcnColors.light.copyWith(
          primary: const Color(0xFFF59E0B),
          primaryForeground: const Color(0xFF171717),
        ),
        radius: 14,
        fontFamily: 'Geist',
      ),
      dark: ImpaktfullUiShadcnTheme.dark(
        colors: ImpaktfullUiShadcnColors.dark.copyWith(
          primary: const Color(0xFFF59E0B),
        ),
        radius: 14,
        fontFamily: 'Geist',
      ),
    );
  });

  test('shadcn/ui untouched', () {
    expectRecipe(
      ThemeRecipe(base: ThemeBase.shadcn),
      code: '''
ImpaktfullUiApp(
  title: 'My app',
  impaktfullUiTheme: ImpaktfullUiShadcnTheme.light(),
  impaktfullUiDarkTheme: ImpaktfullUiShadcnTheme.dark(),
  home: const MyHomeScreen(),
);''',
      light: ImpaktfullUiShadcnTheme.light(),
      dark: ImpaktfullUiShadcnTheme.dark(),
    );
  });

  test('Ant Design keeps its accent and radius, and takes a font', () {
    final recipe = ThemeRecipe(
      base: ThemeBase.antDesign,
      accent: const Color(0xFF0EA5E9),
      radius: 16,
      font: ThemeFont.geist,
      appearance: ThemeAppearance.light,
    );
    expect(recipe.accent, isNull);
    expect(recipe.radius, isNull);
    expectRecipe(
      recipe,
      code: '''
ImpaktfullUiApp(
  title: 'My app',
  impaktfullUiTheme: ImpaktfullUiAntDesignTheme.light(fontFamily: 'Geist'),
  home: const MyHomeScreen(),
);''',
      light: ImpaktfullUiAntDesignTheme.light(fontFamily: 'Geist'),
      dark: null,
    );
  });

  test('a palette, a look and an accent in light and dark', () {
    final theme = ImpaktfullUiTheme.getDefault();
    final darkTheme = ImpaktfullUiTheme.getDefaultDark();
    expectRecipe(
      ThemeRecipe(
        accent: const Color(0xFF0EA5E9),
        palette: ThemePalette.slate,
        look: ThemeLook.crisp,
      ),
      code: '''
final theme = ImpaktfullUiTheme.getDefault();
final darkTheme = ImpaktfullUiTheme.getDefaultDark();

ImpaktfullUiApp(
  title: 'My app',
  impaktfullUiTheme: theme.copyWithBaseTokens(
    colors: theme.colors.copyWith(
      accent: const Color(0xFF0EA5E9),
      canvas: const Color(0xFFF4F7FB),
      card2: const Color(0xFFEDF1F7),
      border: const Color(0x1A0F172A),
      text: const Color(0xFF0F172A),
      textSecondary: const Color(0xFF536179),
      textTertiary: const Color(0xFF536179),
    ),
    dimens: ImpaktfullUiDimensTheme.getDefault(radius: 6),
    shadows: theme.shadows.copyWith(extraSmall: const [], small: const []),
  ),
  impaktfullUiDarkTheme: darkTheme.copyWithBaseTokens(
    colors: darkTheme.colors.copyWith(
      accent: const Color(0xFF0EA5E9),
      canvas: const Color(0xFF050811),
      card: const Color(0xFF0C111C),
      card2: const Color(0xFF151C29),
      border: const Color(0x17CBD5E1),
      text: const Color(0xFFE2E8F0),
      textSecondary: const Color(0xFF8B98AB),
      textTertiary: const Color(0xFF8B98AB),
    ),
    dimens: ImpaktfullUiDimensTheme.getDefault(radius: 6),
  ),
  home: const MyHomeScreen(),
);''',
      light: theme.copyWithBaseTokens(
        colors: theme.colors.copyWith(
          accent: const Color(0xFF0EA5E9),
          canvas: const Color(0xFFF4F7FB),
          card2: const Color(0xFFEDF1F7),
          border: const Color(0x1A0F172A),
          text: const Color(0xFF0F172A),
          textSecondary: const Color(0xFF536179),
          textTertiary: const Color(0xFF536179),
        ),
        dimens: ImpaktfullUiDimensTheme.getDefault(radius: 6),
        shadows: theme.shadows.copyWith(extraSmall: const [], small: const []),
      ),
      dark: darkTheme.copyWithBaseTokens(
        colors: darkTheme.colors.copyWith(
          accent: const Color(0xFF0EA5E9),
          canvas: const Color(0xFF050811),
          card: const Color(0xFF0C111C),
          card2: const Color(0xFF151C29),
          border: const Color(0x17CBD5E1),
          text: const Color(0xFFE2E8F0),
          textSecondary: const Color(0xFF8B98AB),
          textTertiary: const Color(0xFF8B98AB),
        ),
        dimens: ImpaktfullUiDimensTheme.getDefault(radius: 6),
      ),
    );
  });

  test('the soft look in light lifts the cards', () {
    expectRecipe(
      ThemeRecipe(look: ThemeLook.soft, appearance: ThemeAppearance.light),
      code: '''
ImpaktfullUiApp(
  title: 'My app',
  impaktfullUiTheme: ImpaktfullUiTheme.getDefault().copyWithBaseTokens(
    dimens: ImpaktfullUiDimensTheme.getDefault(radius: 16),
    shadows: ImpaktfullUiShadowsTheme.getDefault(
      shadowBase: const Color(0xFF060607),
    ),
  ),
  home: const MyHomeScreen(),
);''',
      light: ImpaktfullUiTheme.getDefault().copyWithBaseTokens(
        dimens: ImpaktfullUiDimensTheme.getDefault(radius: 16),
        shadows: ImpaktfullUiShadowsTheme.getDefault(
          shadowBase: const Color(0xFF060607),
        ),
      ),
      dark: null,
    );
  });

  test('the sharp look in dark: dark has no card shadows to remove', () {
    expectRecipe(
      ThemeRecipe(look: ThemeLook.sharp, appearance: ThemeAppearance.dark),
      code: '''
ImpaktfullUiApp(
  title: 'My app',
  impaktfullUiTheme: ImpaktfullUiTheme.getDefaultDark().copyWithBaseTokens(
    dimens: ImpaktfullUiDimensTheme.getDefault(radius: 0),
  ),
  home: const MyHomeScreen(),
);''',
      light: null,
      dark: ImpaktfullUiTheme.getDefaultDark().copyWithBaseTokens(
        dimens: ImpaktfullUiDimensTheme.getDefault(radius: 0),
      ),
    );
  });

  test('a palette in dark only', () {
    final theme = ImpaktfullUiTheme.getDefaultDark();
    expectRecipe(
      ThemeRecipe(palette: ThemePalette.sand, appearance: ThemeAppearance.dark),
      code: '''
final theme = ImpaktfullUiTheme.getDefaultDark();

ImpaktfullUiApp(
  title: 'My app',
  impaktfullUiTheme: theme.copyWithBaseTokens(
    colors: theme.colors.copyWith(
      canvas: const Color(0xFF0E0C09),
      card: const Color(0xFF18150F),
      card2: const Color(0xFF221E17),
      border: const Color(0x1AF5E9D6),
      text: const Color(0xFFF0E9DE),
      textSecondary: const Color(0xFFA39785),
      textTertiary: const Color(0xFFA39785),
    ),
  ),
  home: const MyHomeScreen(),
);''',
      light: null,
      dark: theme.copyWithBaseTokens(
        colors: theme.colors.copyWith(
          canvas: const Color(0xFF0E0C09),
          card: const Color(0xFF18150F),
          card2: const Color(0xFF221E17),
          border: const Color(0x1AF5E9D6),
          text: const Color(0xFFF0E9DE),
          textSecondary: const Color(0xFFA39785),
          textTertiary: const Color(0xFFA39785),
        ),
      ),
    );
  });

  test('a radius of its own wins over the radius of the look', () {
    final recipe = ThemeRecipe(
      look: ThemeLook.round,
      radius: 10,
      appearance: ThemeAppearance.light,
    );
    expect(recipe.radius, 10);
    expect(recipe.resolvedRadius, 10);
    expect(
      recipe.buildTheme(Brightness.light).dimens,
      ImpaktfullUiDimensTheme.getDefault(radius: 10),
    );
    // Choosing a look again goes back to the radius of the look.
    final crisp = recipe.copyWith(look: ThemeLook.crisp, resetRadius: true);
    expect(crisp.radius, isNull);
    expect(crisp.resolvedRadius, 6);
  });

  test('the neutral palette and the default look add no code', () {
    final recipe = ThemeRecipe(
      palette: ThemePalette.neutral,
      look: ThemeLook.standard,
    );
    expect(recipe, ThemeRecipe.defaults);
    expect(recipe.code(), ThemeRecipe.defaults.code());
    expect(
      ThemeRecipe(look: ThemeLook.soft, radius: 16).radius,
      isNull,
      reason: 'the radius of the look is not a radius of its own',
    );
  });

  test('shadcn/ui and Ant Design have no palettes and looks', () {
    for (final base in [ThemeBase.shadcn, ThemeBase.antDesign]) {
      final recipe = ThemeRecipe(
        base: base,
        palette: ThemePalette.olive,
        look: ThemeLook.sharp,
      );
      expect(recipe.palette, isNull);
      expect(recipe.look, isNull);
      expect(recipe, ThemeRecipe(base: base));
    }
  });

  test('a recipe survives the link of the theme builder', () {
    final recipes = [
      ThemeRecipe(),
      ThemeRecipe(accent: const Color(0xFF0EA5E9), radius: 16),
      ThemeRecipe(
        base: ThemeBase.shadcn,
        accent: const Color(0xFFF59E0B),
        font: ThemeFont.geistMono,
        appearance: ThemeAppearance.dark,
      ),
      ThemeRecipe(
        palette: ThemePalette.olive,
        look: ThemeLook.round,
        radius: 4,
        font: ThemeFont.system,
      ),
    ];
    for (final recipe in recipes) {
      expect(ThemeRecipe.fromQuery(recipe.toQuery()), recipe);
    }
  });

  test('every recipe builds a theme and code', () {
    for (final base in ThemeBase.values) {
      for (final font in ThemeFont.values) {
        for (final appearance in ThemeAppearance.values) {
          for (final radius in [null, 0.0, 10.0, 20.0]) {
            for (final palette in ThemePalette.values) {
              for (final look in ThemeLook.values) {
                final recipe = ThemeRecipe(
                  base: base,
                  accent: const Color(0xFFE11D48),
                  radius: radius,
                  font: font,
                  appearance: appearance,
                  palette: palette,
                  look: look,
                );
                expect(recipe.buildTheme(Brightness.light), isNotNull);
                expect(recipe.buildTheme(Brightness.dark), isNotNull);
                expect(recipe.code(), contains('ImpaktfullUiApp('));
              }
            }
          }
        }
      }
    }
  });
}
