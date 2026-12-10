import 'dart:convert';

import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/theme_builder/dart_code.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_palette.dart';
import 'package:material_ui/material_ui.dart';

export 'package:impaktfull_ui_example/src/theme_builder/theme_palette.dart';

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

  /// Whether the base has the [ThemePalette]s and [ThemeLook]s: they change
  /// the colours and the shadows of the impaktfull theme. shadcn/ui and Ant
  /// Design keep the ones of their design system.
  bool get hasPalettesAndLooks => this == ThemeBase.impaktfull;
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

/// The choices of the theme builder, and the three things made from them:
/// the themes ([buildTheme]), the code that builds those themes ([code]) and
/// the link that shares them ([toJson], [toLink], [route]).
///
/// Only what differs from the [base] ends up in the code and in the link: a
/// choice that is the default of the base is stored as `null` (see the
/// constructor). `test/theme_builder/theme_recipe_test.dart` checks for
/// several recipes that the code is what is expected and that the code,
/// pasted in the test, builds a theme equal to [buildTheme].
@immutable
class ThemeRecipe {
  /// The version of [toJson]. A link of a later version is read as far as it
  /// is understood: an unknown key or value falls back to its default.
  static const jsonVersion = 1;

  /// The query parameter of the route of the theme builder that holds the
  /// recipe: `/theme-builder?theme=<base64url of the JSON>`.
  static const linkParameter = 'theme';

  final ThemeBase base;

  /// The accent, `null` for the one of the [base].
  final Color? accent;

  /// The radius of a control, `null` for the one of the [look] or the
  /// [base].
  final double? radius;

  /// The font, `null` for the one of the [base].
  final ThemeFont? font;
  final ThemeAppearance appearance;

  /// The surfaces and the text, `null` for the ink and paper of the
  /// impaktfull theme.
  /// Only for the impaktfull base.
  final ThemePalette? palette;

  /// The radius scale and the depth, `null` for the ones of the impaktfull
  /// theme. Only for the impaktfull base.
  final ThemeLook? look;

  ThemeRecipe({
    this.base = ThemeBase.impaktfull,
    Color? accent,
    double? radius,
    ThemeFont? font,
    this.appearance = ThemeAppearance.both,
    ThemePalette? palette,
    ThemeLook? look,
  })  : accent = !base.isCustomizable ||
                accent == null ||
                accent.toARGB32() == base.defaultAccent?.toARGB32()
            ? null
            // A colour from the picker can carry float components that are
            // not exactly the 8 bit value: the theme compares colours by
            // their components.
            : Color(accent.toARGB32()),
        radius = !base.isCustomizable ||
                radius == _defaultRadiusOf(base, _lookOf(base, look))
            ? null
            : radius,
        font = font == base.defaultFont ? null : font,
        palette = !base.hasPalettesAndLooks || palette == ThemePalette.neutral
            ? null
            : palette,
        look = _lookOf(base, look);

  static ThemeLook? _lookOf(ThemeBase base, ThemeLook? look) =>
      !base.hasPalettesAndLooks || look == ThemeLook.standard ? null : look;

  static double _defaultRadiusOf(ThemeBase base, ThemeLook? look) =>
      look?.radius ?? base.defaultRadius;

  static final defaults = ThemeRecipe();

  ThemeFont get resolvedFont => font ?? base.defaultFont;

  /// The radius of a control without a [radius] of its own: the one of the
  /// [look], or of the [base].
  double get defaultRadius => _defaultRadiusOf(base, look);

  double get resolvedRadius => radius ?? defaultRadius;

  ThemePalette get resolvedPalette => palette ?? ThemePalette.neutral;

  ThemeLook get resolvedLook => look ?? ThemeLook.standard;

  bool get isDefault => this == defaults;

  /// A copy with other choices. What is not passed is kept; pass
  /// [resetAccent] to go back to the accent of the base and [resetRadius] to
  /// go back to the radius of the look (choosing a look does that).
  ThemeRecipe copyWith({
    ThemeBase? base,
    Color? accent,
    bool resetAccent = false,
    double? radius,
    bool resetRadius = false,
    ThemeFont? font,
    ThemeAppearance? appearance,
    ThemePalette? palette,
    ThemeLook? look,
  }) {
    final newBase = base ?? this.base;
    return ThemeRecipe(
      base: newBase,
      accent: resetAccent ? null : accent ?? this.accent,
      radius: resetRadius ? radius : radius ?? this.radius,
      // A font that was the default of the old base stays the default.
      font: font ?? this.font,
      appearance: appearance ?? this.appearance,
      palette: palette ?? this.palette,
      look: look ?? this.look,
    );
  }

  // --- the theme --------------------------------------------------------

  /// The theme of [brightness], built exactly like [code] builds it.
  ImpaktfullUiTheme buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final family = resolvedFont.family;
    switch (base) {
      case ThemeBase.impaktfull:
        final theme = _impaktfullBase(brightness);
        final tokens = _impaktfullTokens(theme, brightness);
        if (tokens.isEmpty) return theme;
        final colors = tokens.colors;
        return theme.copyWithBaseTokens(
          colors: colors.isEmpty
              ? null
              : theme.colors.copyWith(
                  accent: colors['accent'],
                  canvas: colors['canvas'],
                  card: colors['card'],
                  card2: colors['card2'],
                  border: colors['border'],
                  text: colors['text'],
                  textSecondary: colors['textSecondary'],
                  textTertiary: colors['textTertiary'],
                ),
          dimens: tokens.radius == null
              ? null
              : ImpaktfullUiDimensTheme.getDefault(radius: tokens.radius!),
          shadows: tokens.depth?.apply(theme.shadows, brightness),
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

  /// The impaktfull theme of [brightness] with the font of this recipe, the
  /// theme the other tokens are laid over.
  ImpaktfullUiTheme _impaktfullBase(Brightness brightness) {
    final display = font == null ? 'Geist' : resolvedFont.family;
    final mono = resolvedFont == ThemeFont.system ? null : 'GeistMono';
    return brightness == Brightness.dark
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
  }

  /// What this recipe changes on [theme], the impaktfull theme of
  /// [brightness]: the colours that differ (in the order of the code), the
  /// seed of the radius scale and the depth of the look. A token that would
  /// not change [theme] is left out, so the code stays as short as it gets.
  _ImpaktfullTokens _impaktfullTokens(
    ImpaktfullUiTheme theme,
    Brightness brightness,
  ) {
    final palette = resolvedPalette.colors(brightness);
    final current = theme.colors;
    final colors = <String, Color>{
      if (accent != null) 'accent': accent!,
      if (palette.canvas != current.canvas) 'canvas': palette.canvas,
      if (palette.card != current.card) 'card': palette.card,
      if (palette.card2 != current.card2) 'card2': palette.card2,
      if (palette.border != current.border) 'border': palette.border,
      if (palette.text != current.text) 'text': palette.text,
      if (palette.textMuted != current.textSecondary)
        'textSecondary': palette.textMuted,
      if (palette.textMuted != current.textTertiary)
        'textTertiary': palette.textMuted,
    };
    final depth = look?.depth;
    return _ImpaktfullTokens(
      colors: colors,
      radius: radius ?? look?.radius,
      depth: depth == null ||
              depth.apply(theme.shadows, brightness) == theme.shadows
          ? null
          : depth,
    );
  }

  /// The text on a primary button of shadcn/ui with [accent] as its
  /// background: the default `--primary-foreground` of [isDark], or the
  /// other one when that one reads better on [accent].
  static Color shadcnForegroundOn(Color accent, {required bool isDark}) {
    const light = Color(0xFFFAFAFA);
    const dark = Color(0xFF171717);
    final preferred = isDark ? dark : light;
    final other = isDark ? light : dark;
    return contrast(preferred, accent) >= 4.5 ||
            contrast(preferred, accent) >= contrast(other, accent)
        ? preferred
        : other;
  }

  /// The contrast ratio of [a] and [b], as WCAG defines it.
  static double contrast(Color a, Color b) {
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
        final tokens =
            _impaktfullTokens(_impaktfullBase(brightness), brightness);
        if (tokens.isEmpty) return theme;
        final dimens = tokens.radius == null
            ? null
            : DartArgument(
                'dimens',
                DartCall('ImpaktfullUiDimensTheme.getDefault', [
                  DartArgument('radius', DartRaw(_number(tokens.radius!))),
                ]),
              );
        DartArgument? shadows(String themeCode) => switch (tokens.depth) {
              null || ThemeLookDepth.standard => null,
              ThemeLookDepth.lifted => DartArgument(
                  'shadows',
                  DartCall('ImpaktfullUiShadowsTheme.getDefault', [
                    DartArgument(
                      'shadowBase',
                      DartRaw(colorCode(ThemeLookDepth.liftedShadowBase)),
                    ),
                  ]),
                ),
              ThemeLookDepth.flat => DartArgument(
                  'shadows',
                  DartCall('$themeCode.shadows.copyWith', const [
                    DartArgument('extraSmall', DartRaw('const []')),
                    DartArgument('small', DartRaw('const []')),
                  ]),
                ),
            };
        // The tokens that read the theme need it in a variable, and so does
        // a theme with fonts, which no longer fits on one line.
        final needsVariable = tokens.colors.isNotEmpty ||
            tokens.depth == ThemeLookDepth.flat ||
            fontArguments.isNotEmpty;
        if (!needsVariable) {
          return DartCall('${theme.oneLine}.copyWithBaseTokens', [
            if (dimens != null) dimens,
            if (shadows(theme.oneLine) case final shadows?) shadows,
          ]);
        }
        final declaration = 'final $variable = ';
        declarations.add(
          '$declaration${theme.format(declaration.length, 0, 1)};',
        );
        return DartCall('$variable.copyWithBaseTokens', [
          if (tokens.colors.isNotEmpty)
            DartArgument(
              'colors',
              DartCall('$variable.colors.copyWith', [
                for (final MapEntry(key: name, value: color)
                    in tokens.colors.entries)
                  DartArgument(name, DartRaw(colorCode(color))),
              ]),
            ),
          if (dimens != null) dimens,
          if (shadows(variable) case final shadows?) shadows,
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

  /// The choices as JSON, without the defaults so a link stays short:
  /// `{"v":1,"accent":"0ea5e9","palette":"slate","look":"crisp"}`.
  Map<String, Object> toJson() => {
        'v': jsonVersion,
        if (base != ThemeBase.impaktfull) 'base': base.name,
        if (accent != null) 'accent': _hex(accent!),
        if (radius != null)
          'radius':
              radius == radius!.roundToDouble() ? radius!.round() : radius!,
        if (font != null) 'font': font!.name,
        if (appearance != ThemeAppearance.both) 'appearance': appearance.name,
        if (palette != null) 'palette': palette!.name,
        if (look != null) 'look': look!.name,
      };

  /// The recipe of [json]. Anything that is not understood (another type, an
  /// unknown name, a radius out of range) is the default.
  static ThemeRecipe fromJson(Object? json) {
    if (json is! Map) return defaults;
    return _parse((key) => json[key]);
  }

  /// [toJson], pretty printed: what "Export JSON" shows.
  String toPrettyJson() => const JsonEncoder.withIndent('  ').convert(toJson());

  /// [toJson] as base64url without padding: the value of the `theme`
  /// parameter of the link.
  String toLink() =>
      base64Url.encode(utf8.encode(jsonEncode(toJson()))).replaceAll('=', '');

  /// The recipe of a [toLink] value, or `null` when it is not one.
  static ThemeRecipe? fromLink(String value) {
    var encoded =
        value.trim().replaceAll('+', '-').replaceAll('/', '_').replaceAll(
              '=',
              '',
            );
    if (encoded.isEmpty) return null;
    encoded = encoded.padRight((encoded.length + 3) ~/ 4 * 4, '=');
    try {
      final json = jsonDecode(utf8.decode(base64Url.decode(encoded)));
      if (json is! Map) return null;
      return fromJson(json);
    } on FormatException {
      return null;
    }
  }

  /// The recipe of text a user pasted: the JSON of "Export JSON", a link of
  /// the theme builder or the value of its `theme` parameter. `null` when it
  /// is none of them.
  static ThemeRecipe? tryParse(String text) {
    final value = text.trim();
    if (value.startsWith('{')) {
      try {
        final json = jsonDecode(value);
        return json is Map ? fromJson(json) : null;
      } on FormatException {
        return null;
      }
    }
    final link = RegExp('[?&]$linkParameter=([A-Za-z0-9_\\-]+)')
        .firstMatch(value)
        ?.group(1);
    if (link != null) return fromLink(link);
    if (RegExp(r'^[A-Za-z0-9_\-]+$').hasMatch(value)) return fromLink(value);
    return null;
  }

  /// The choices as the query of the route of the theme builder, so a theme
  /// can be shared with a link: empty for the default theme.
  Map<String, String> toQuery() => isDefault ? {} : {linkParameter: toLink()};

  /// The recipe of the query of a link of the theme builder: the `theme`
  /// parameter, or the readable parameters of the earlier links
  /// (`?accent=0ea5e9&radius=16`), which keep working.
  static ThemeRecipe fromQuery(Map<String, String> query) {
    final link = query[linkParameter];
    if (link != null) {
      final recipe = fromLink(link);
      if (recipe != null) return recipe;
    }
    return _parse((key) => query[key]);
  }

  /// The route of the theme builder with this recipe:
  /// `/theme-builder?theme=eyJ2IjoxfQ`.
  String get route => Uri(
        path: '/theme-builder',
        queryParameters: isDefault ? null : toQuery(),
      ).toString();

  /// The recipe of the values [valueOf] returns for the keys of [toJson] (or
  /// of the readable query). Strings and numbers are both read, anything
  /// else is the default.
  static ThemeRecipe _parse(Object? Function(String key) valueOf) {
    T? byName<T extends Enum>(List<T> values, String key) {
      final name = valueOf(key);
      for (final value in values) {
        if (value.name == name) return value;
      }
      return null;
    }

    Color? color(String key) {
      final value = valueOf(key);
      if (value is! String) return null;
      final hex = value.startsWith('#') ? value.substring(1) : value;
      if (!RegExp(r'^[0-9a-fA-F]{6}$').hasMatch(hex)) return null;
      return Color(0xFF000000 | int.parse(hex, radix: 16));
    }

    double? number(String key) {
      final value = valueOf(key);
      final number = switch (value) {
        num() => value.toDouble(),
        String() => double.tryParse(value),
        _ => null,
      };
      if (number == null || !number.isFinite) return null;
      return number.clamp(0, 32).toDouble();
    }

    return ThemeRecipe(
      base: byName(ThemeBase.values, 'base') ?? ThemeBase.impaktfull,
      accent: color('accent'),
      radius: number('radius'),
      font: byName(ThemeFont.values, 'font'),
      appearance:
          byName(ThemeAppearance.values, 'appearance') ?? ThemeAppearance.both,
      palette: byName(ThemePalette.values, 'palette'),
      look: byName(ThemeLook.values, 'look'),
    );
  }

  static String _hex(Color color) =>
      color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ThemeRecipe &&
          base == other.base &&
          accent?.toARGB32() == other.accent?.toARGB32() &&
          radius == other.radius &&
          font == other.font &&
          appearance == other.appearance &&
          palette == other.palette &&
          look == other.look;

  @override
  int get hashCode => Object.hash(
      base, accent?.toARGB32(), radius, font, appearance, palette, look);

  @override
  String toString() => 'ThemeRecipe(${jsonEncode(toJson())})';
}

/// What a recipe changes on the impaktfull theme of one brightness.
class _ImpaktfullTokens {
  /// The colours that change, by their name in `ImpaktfullUiColorTheme`.
  final Map<String, Color> colors;

  /// The seed of the radius scale, `null` to keep the one of the theme.
  final double? radius;

  /// The depth of the look, `null` when it would not change the shadows.
  final ThemeLookDepth? depth;

  const _ImpaktfullTokens({
    required this.colors,
    required this.radius,
    required this.depth,
  });

  bool get isEmpty => colors.isEmpty && radius == null && depth == null;
}
