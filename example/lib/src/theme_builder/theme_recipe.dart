import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/theme_builder/dart_code.dart';
import 'package:material_ui/material_ui.dart';

/// The theme a theme starts from.
enum ThemeBase {
  impaktfull(
    title: 'impaktfull',
    defaultAccent: Color(0xFF7D64F2),
    defaultFont: ThemeFont.geist,
  ),
  shadcn(
    title: 'shadcn/ui',
    defaultAccent: null,
    defaultFont: ThemeFont.system,
  ),
  antDesign(
    title: 'Ant Design',
    defaultAccent: null,
    defaultFont: ThemeFont.system,
  );

  final String title;

  /// The accent of the base, `null` when the base has a neutral primary
  /// colour instead of an accent.
  final Color? defaultAccent;
  final ThemeFont defaultFont;

  const ThemeBase({
    required this.title,
    required this.defaultAccent,
    required this.defaultFont,
  });

  /// The radius of a control in the base, the seed of its radius scale.
  double get defaultRadius => switch (this) {
        ThemeBase.impaktfull => 10,
        ThemeBase.shadcn => ImpaktfullUiShadcnTheme.radius,
        ThemeBase.antDesign => 6,
      };

  /// Whether the accent and the radius of the base can be changed with a few
  /// lines of code. Ant Design sets them per component, so it keeps its own.
  bool get isCustomizable => this != ThemeBase.antDesign;
}

/// The font families the example app bundles, plus the font of the
/// platform.
enum ThemeFont {
  geist(title: 'Geist', family: 'Geist'),
  geistMono(title: 'Geist Mono', family: 'GeistMono'),
  system(title: 'System', family: null);

  final String title;
  final String? family;

  const ThemeFont({
    required this.title,
    required this.family,
  });
}

/// Which themes the app gets.
enum ThemeAppearance {
  light('Light'),
  dark('Dark'),
  both('Light + dark');

  final String title;

  const ThemeAppearance(this.title);
}

/// The choices of the theme builder, and the two things made from them: the
/// themes ([buildTheme]) and the code that builds those themes ([code]).
///
/// Only what differs from the [base] ends up in the code: a choice that is
/// the default of the base is stored as `null` (see the constructor).
/// `test/theme_builder/theme_recipe_test.dart` checks for several recipes
/// that the code is what is expected and that the code, pasted in the test,
/// builds a theme equal to [buildTheme].
@immutable
class ThemeRecipe {
  final ThemeBase base;

  /// The accent, `null` for the one of the [base].
  final Color? accent;

  /// The radius of a control, `null` for the one of the [base].
  final double? radius;

  /// The font, `null` for the one of the [base].
  final ThemeFont? font;
  final ThemeAppearance appearance;

  ThemeRecipe({
    this.base = ThemeBase.impaktfull,
    Color? accent,
    double? radius,
    ThemeFont? font,
    this.appearance = ThemeAppearance.both,
  })  : accent = !base.isCustomizable ||
                accent == null ||
                accent.toARGB32() == base.defaultAccent?.toARGB32()
            ? null
            // A colour from the picker can carry float components that are
            // not exactly the 8 bit value: the theme compares colours by
            // their components.
            : Color(accent.toARGB32()),
        radius = !base.isCustomizable || radius == base.defaultRadius
            ? null
            : radius,
        font = font == base.defaultFont ? null : font;

  static final defaults = ThemeRecipe();

  ThemeFont get resolvedFont => font ?? base.defaultFont;

  double get resolvedRadius => radius ?? base.defaultRadius;

  bool get isDefault => this == defaults;

  /// A copy with other choices. The accent, the radius and the font are
  /// kept when they are not passed; pass [resetAccent] to go back to the
  /// accent of the base.
  ThemeRecipe copyWith({
    ThemeBase? base,
    Color? accent,
    bool resetAccent = false,
    double? radius,
    ThemeFont? font,
    ThemeAppearance? appearance,
  }) {
    final newBase = base ?? this.base;
    return ThemeRecipe(
      base: newBase,
      accent: resetAccent ? null : accent ?? this.accent,
      radius: radius ?? this.radius,
      // A font that was the default of the old base stays the default.
      font: font ?? this.font,
      appearance: appearance ?? this.appearance,
    );
  }

  // --- the theme --------------------------------------------------------

  /// The theme of [brightness], built exactly like [code] builds it.
  ImpaktfullUiTheme buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final family = resolvedFont.family;
    switch (base) {
      case ThemeBase.impaktfull:
        final display = font == null ? 'Geist' : family;
        final mono = resolvedFont == ThemeFont.system ? null : 'GeistMono';
        final theme = isDark
            ? ImpaktfullUiTheme.getDefaultDark(
                fontFamilyDisplay: display,
                fontFamilyText: display,
                fontFamilyMono: mono,
              )
            : ImpaktfullUiTheme.getDefault(
                fontFamilyDisplay: display,
                fontFamilyText: display,
                fontFamilyMono: mono,
              );
        if (accent == null && radius == null) return theme;
        return theme.copyWithBaseTokens(
          colors: accent == null ? null : theme.colors.copyWith(accent: accent),
          dimens: radius == null
              ? null
              : ImpaktfullUiDimensTheme.getDefault(radius: radius!),
        );
      case ThemeBase.shadcn:
        final defaults = isDark
            ? ImpaktfullUiShadcnColors.dark
            : ImpaktfullUiShadcnColors.light;
        final colors = accent == null
            ? defaults
            : defaults.copyWith(
                primary: accent,
                primaryForeground: shadcnForegroundOn(accent!, isDark: isDark),
              );
        return isDark
            ? ImpaktfullUiShadcnTheme.dark(
                colors: colors,
                radius: resolvedRadius,
                fontFamily: family,
              )
            : ImpaktfullUiShadcnTheme.light(
                colors: colors,
                radius: resolvedRadius,
                fontFamily: family,
              );
      case ThemeBase.antDesign:
        return isDark
            ? ImpaktfullUiAntDesignTheme.dark(fontFamily: family)
            : ImpaktfullUiAntDesignTheme.light(fontFamily: family);
    }
  }

  /// The text on a primary button of shadcn/ui with [accent] as its
  /// background: the default `--primary-foreground` of [isDark], or the
  /// other one when that one reads better on [accent].
  static Color shadcnForegroundOn(Color accent, {required bool isDark}) {
    const light = Color(0xFFFAFAFA);
    const dark = Color(0xFF171717);
    final preferred = isDark ? dark : light;
    final other = isDark ? light : dark;
    return _contrast(preferred, accent) >= 4.5 ||
            _contrast(preferred, accent) >= _contrast(other, accent)
        ? preferred
        : other;
  }

  static double _contrast(Color a, Color b) {
    final la = a.computeLuminance();
    final lb = b.computeLuminance();
    return (la > lb ? la + 0.05 : lb + 0.05) /
        (la > lb ? lb + 0.05 : la + 0.05);
  }

  // --- the code ---------------------------------------------------------

  /// The Dart code that builds the themes of this recipe, as short as it
  /// gets: only what differs from the base.
  String code() {
    final declarations = <String>[];
    final appArguments = <DartArgument>[
      const DartArgument('title', DartRaw("'My app'")),
    ];
    final light = appearance != ThemeAppearance.dark;
    final dark = appearance != ThemeAppearance.light;
    if (light) {
      appArguments.add(DartArgument(
        'impaktfullUiTheme',
        _themeCode(Brightness.light, 'theme', declarations),
      ));
    }
    if (dark) {
      appArguments.add(DartArgument(
        light ? 'impaktfullUiDarkTheme' : 'impaktfullUiTheme',
        _themeCode(
            Brightness.dark, light ? 'darkTheme' : 'theme', declarations),
      ));
    }
    appArguments
        .add(const DartArgument('home', DartRaw('const MyHomeScreen()')));
    final app = DartCall('ImpaktfullUiApp', appArguments);
    return [
      ...declarations,
      if (declarations.isNotEmpty) '',
      '${app.format(0, 0, 1)};',
    ].join('\n');
  }

  /// The expression of the theme of [brightness]. A theme that is built in
  /// two steps (its base tokens refer to the theme) gets a variable named
  /// [variable] in [declarations].
  DartExpression _themeCode(
    Brightness brightness,
    String variable,
    List<String> declarations,
  ) {
    final isDark = brightness == Brightness.dark;
    final family = resolvedFont.family;
    final familyCode = DartRaw(family == null ? 'null' : "'$family'");
    switch (base) {
      case ThemeBase.impaktfull:
        final fontArguments = <DartArgument>[
          if (font != null) ...[
            DartArgument('fontFamilyDisplay', familyCode),
            DartArgument('fontFamilyText', familyCode),
          ],
          if (font == ThemeFont.system)
            const DartArgument('fontFamilyMono', DartRaw('null')),
        ];
        final theme = DartCall(
          isDark
              ? 'ImpaktfullUiTheme.getDefaultDark'
              : 'ImpaktfullUiTheme.getDefault',
          fontArguments,
        );
        if (accent == null && radius == null) return theme;
        final dimens = radius == null
            ? null
            : DartArgument(
                'dimens',
                DartCall('ImpaktfullUiDimensTheme.getDefault', [
                  DartArgument('radius', DartRaw(_number(radius!))),
                ]),
              );
        if (accent == null && fontArguments.isEmpty) {
          return DartCall('${theme.oneLine}.copyWithBaseTokens', [dimens!]);
        }
        final declaration = 'final $variable = ';
        declarations.add(
          '$declaration${theme.format(declaration.length, 0, 1)};',
        );
        return DartCall('$variable.copyWithBaseTokens', [
          if (accent != null)
            DartArgument(
              'colors',
              DartCall('$variable.colors.copyWith', [
                DartArgument('accent', DartRaw(colorCode(accent!))),
              ]),
            ),
          if (dimens != null) dimens,
        ]);
      case ThemeBase.shadcn:
        final defaults = isDark
            ? 'ImpaktfullUiShadcnColors.dark'
            : 'ImpaktfullUiShadcnColors.light';
        final defaultForeground =
            isDark ? const Color(0xFF171717) : const Color(0xFFFAFAFA);
        final foreground =
            accent == null ? null : shadcnForegroundOn(accent!, isDark: isDark);
        return DartCall(
          isDark
              ? 'ImpaktfullUiShadcnTheme.dark'
              : 'ImpaktfullUiShadcnTheme.light',
          [
            if (accent != null)
              DartArgument(
                'colors',
                DartCall('$defaults.copyWith', [
                  DartArgument('primary', DartRaw(colorCode(accent!))),
                  if (foreground != defaultForeground)
                    DartArgument(
                      'primaryForeground',
                      DartRaw(colorCode(foreground!)),
                    ),
                ]),
              ),
            if (radius != null)
              DartArgument('radius', DartRaw(_number(radius!))),
            if (font != null) DartArgument('fontFamily', familyCode),
          ],
        );
      case ThemeBase.antDesign:
        return DartCall(
          isDark
              ? 'ImpaktfullUiAntDesignTheme.dark'
              : 'ImpaktfullUiAntDesignTheme.light',
          [
            if (font != null) DartArgument('fontFamily', familyCode),
          ],
        );
    }
  }

  /// The fonts the code asks for, which an app declares in its
  /// `pubspec.yaml`.
  List<String> get requiredFonts => switch (base) {
        ThemeBase.impaktfull => switch (resolvedFont) {
            ThemeFont.system => const [],
            _ => const ['Geist', 'GeistMono'],
          },
        _ => [if (resolvedFont.family != null) resolvedFont.family!],
      };

  static String colorCode(Color color) =>
      'const Color(0x${color.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()})';

  static String _number(double value) => value == value.roundToDouble()
      ? value.round().toString()
      : value.toString();

  // --- the link ---------------------------------------------------------

  /// The choices as the query of the route of the theme builder, so a theme
  /// can be shared with a link.
  Map<String, String> toQuery() => {
        if (base != ThemeBase.impaktfull) 'base': base.name,
        if (accent != null)
          'accent':
              accent!.toARGB32().toRadixString(16).padLeft(8, '0').substring(2),
        if (radius != null) 'radius': _number(radius!),
        if (font != null) 'font': font!.name,
        if (appearance != ThemeAppearance.both) 'appearance': appearance.name,
      };

  static ThemeRecipe fromQuery(Map<String, String> query) {
    T? byName<T extends Enum>(List<T> values, String? name) {
      for (final value in values) {
        if (value.name == name) return value;
      }
      return null;
    }

    final accent = int.tryParse(query['accent'] ?? '', radix: 16);
    return ThemeRecipe(
      base: byName(ThemeBase.values, query['base']) ?? ThemeBase.impaktfull,
      accent: accent == null || (query['accent']?.length ?? 0) != 6
          ? null
          : Color(0xFF000000 | accent),
      radius: double.tryParse(query['radius'] ?? '')?.clamp(0, 32).toDouble(),
      font: byName(ThemeFont.values, query['font']),
      appearance: byName(ThemeAppearance.values, query['appearance']) ??
          ThemeAppearance.both,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ThemeRecipe &&
          base == other.base &&
          accent?.toARGB32() == other.accent?.toARGB32() &&
          radius == other.radius &&
          font == other.font &&
          appearance == other.appearance;

  @override
  int get hashCode =>
      Object.hash(base, accent?.toARGB32(), radius, font, appearance);
}
