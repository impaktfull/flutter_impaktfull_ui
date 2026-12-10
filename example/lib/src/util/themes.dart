import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/util/custom_theme.dart';

class ExampleThemes {
  static final defaultLight = ImpaktfullUiTheme.getDefault(
    package: null,
  );

  // The dark defaults of the package, with the dark variants of the assets
  // of this app (`logo_theme_dark.svg`).
  static final defaultDark = ImpaktfullUiTheme.getDefaultDark(
    package: null,
    assetSuffix: 'theme_dark',
  );

  static final shadcnLight = ImpaktfullUiShadcnTheme.light();
  static final shadcnDark = ImpaktfullUiShadcnTheme.dark();
  static final antDesignLight = ImpaktfullUiAntDesignTheme.light();
  static final antDesignDark = ImpaktfullUiAntDesignTheme.dark();

  static final themes = <ImpaktfullUiTheme>[
    defaultLight,
    defaultDark,
    getRaisedButtonTheme(),
    ImpaktfullUiTheme.custom(
      label: 'Light mode (zero border radius)',
      primary: const Color(0xFF1A1A1A),
      accent: const Color(0xFF7d64f2),
      secondary: const Color(0xFF7d64f2),
      borderRadiusExtraSmall: BorderRadius.zero,
      borderRadiusSmall: BorderRadius.zero,
      borderRadius: BorderRadius.zero,
      borderRadiusLarge: BorderRadius.zero,
      borderRadiusExtraLarge: BorderRadius.zero,
      package: null,
    ),
    ImpaktfullUiCustomTheme.theme,
    // The two presets that ship with the package. They are the proof that a
    // design system can be expressed with the theme, so they are in the theme
    // picker of this app to look at.
    shadcnLight,
    shadcnDark,
    antDesignLight,
    antDesignDark,
  ];

  /// The themes that have a light and a dark variant: the "Appearance" of the
  /// settings showcase switches between the two of the active theme.
  static final _pairs = <(ImpaktfullUiTheme, ImpaktfullUiTheme)>[
    (defaultLight, defaultDark),
    (shadcnLight, shadcnDark),
    (antDesignLight, antDesignDark),
  ];

  /// The light and dark variant of [theme]. A theme without a dark variant
  /// is returned as the light one, with `null` as the dark one.
  static (ImpaktfullUiTheme, ImpaktfullUiTheme?) pairOf(
    ImpaktfullUiTheme theme,
  ) {
    for (final pair in _pairs) {
      if (pair.$1 == theme || pair.$2 == theme) return pair;
    }
    return (theme, null);
  }

  /// The light and dark variant of the default theme.
  static (ImpaktfullUiTheme, ImpaktfullUiTheme) get defaultPair => _pairs.first;

  static ImpaktfullUiTheme getRaisedButtonTheme() {
    final theme = ImpaktfullUiTheme.getDefault(
      package: null,
    );
    return theme.copyWith(
      label: 'impaktfull (raised buttons)',
      components: theme.components.copyWith(
        button: ImpaktfullUiButtonTheme(
          colors: ImpaktfullUiButtonColorTheme(
            primary: theme.colors.accent,
            primaryBorder: theme.colors.accent,
            secondary: theme.colors.card,
            secondaryBorder: theme.colors.border,
            tertiary: null,
            tertiaryBorder: null,
            destructive: theme.colors.destructive,
            destructiveBorder: theme.colors.destructive,
            raisedBackground: ImpaktfullUiRaisedButtonColorTheme(
              primary: Color.lerp(theme.colors.secondary, Colors.black, 0.33),
              secondary: theme.colors.border,
              destructive:
                  Color.lerp(theme.colors.destructive, Colors.black, 0.33),
              destructiveSecondary:
                  Color.lerp(theme.colors.destructive, Colors.black, 0.05),
            ),
          ),
          dimens: ImpaktfullUiButtonDimensTheme(
            borderRadius: theme.dimens.borderRadius,
            borderWidth: 2,
          ),
          durations: ImpaktfullUiButtonDurationsTheme(
            loading: theme.durations.short,
          ),
          textStyles: ImpaktfullUiButtonTextStyleTheme(
            primary: theme.textStyles.onAccent.text.small
                .copyWith(fontWeight: FontWeight.w700),
            alternative: theme.textStyles.onCardAccent.text.small
                .copyWith(fontWeight: FontWeight.w700),
            grey: theme.textStyles.onCard.text.small
                .copyWith(fontWeight: FontWeight.w700),
            destructivePrimary: theme.textStyles.onDestructive.text.small
                .copyWith(fontWeight: FontWeight.w700),
            destructiveAlternative: theme
                .textStyles.onCardDestructive.text.small
                .copyWith(fontWeight: FontWeight.w700),
          ),
          shadows: const ImpaktfullUiButtonShadowsTheme(
            primary: [],
            secondary: [],
            destructive: [],
          ),
          config: const ImpaktfullUiButtonConfig(
            isRaised: true,
            elevation: 4,
          ),
        ),
      ),
    );
  }
}
