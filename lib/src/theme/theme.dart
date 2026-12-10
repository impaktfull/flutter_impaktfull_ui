import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/badge/badge.dart';
import 'package:impaktfull_ui/src/components/button/button.dart';
import 'package:impaktfull_ui/src/components/card/card.dart';
import 'package:impaktfull_ui/src/components/chip/chip.dart';
import 'package:impaktfull_ui/src/components/cms_header/cms_header.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/touch_feedback/touch_feedback_style.dart';
import 'package:impaktfull_ui/src/components/modal/modal_style.dart';
import 'package:impaktfull_ui/src/components/nav_bar/nav_bar.dart';
import 'package:impaktfull_ui/src/components/overlay_transition/overlay_transition_style.dart';
import 'package:impaktfull_ui/src/components/simple_list_item/simple_list_item.dart';
import 'package:impaktfull_ui/src/components/theme/theme_configurator.dart';
import 'package:impaktfull_ui/src/theme/asset_theme.dart';
import 'package:impaktfull_ui/src/theme/color_theme.dart';
import 'package:impaktfull_ui/src/theme/component_theme.dart';
import 'package:impaktfull_ui/src/theme/dimens_theme.dart';
import 'package:impaktfull_ui/src/theme/duration_theme.dart';
import 'package:impaktfull_ui/src/theme/shadow_theme.dart';
import 'package:impaktfull_ui/src/theme/textstyle_theme.dart';
import 'package:impaktfull_ui/src/theme/theme_default.dart';
import 'package:impaktfull_ui/src/theme/theme_mode.dart';

export 'asset_theme.dart';
export 'color_theme.dart';
export 'component_theme.dart';
export 'dimens_theme.dart';
export 'duration_theme.dart';
export 'presets/ant_design_theme.dart';
export 'presets/shadcn_theme.dart';
export 'shadow_theme.dart';
export 'spacing_theme.dart';
export 'textstyle_theme.dart';
export 'theme_configurator.dart';
export 'theme_default.dart';
export 'theme_mode.dart';

part 'theme_classic.dart';
part 'theme_impaktfull.dart';

class ImpaktfullUiTheme<T extends Object> {
  static const _packageName = 'impaktfull_ui';

  final String? label;

  /// Whether this theme is meant for a light or a dark background.
  ///
  /// `ImpaktfullUiApp` picks between its `impaktfullUiTheme` and its
  /// `impaktfullUiDarkTheme` with [ImpaktfullUiThemeMode], it does not read
  /// this value. It is here so a component (or an app) can tell which variant
  /// it is rendering on, e.g. to pick an asset.
  final Brightness brightness;
  final ImpaktfullUiAssetTheme assets;
  final ImpaktfullUiColorTheme colors;
  final ImpaktfullUiTextStylesTheme textStyles;
  final ImpaktfullUiDimensTheme dimens;
  final ImpaktfullUiDurationTheme durations;
  final ImpaktfullUiShadowsTheme shadows;
  final ImpaktfullUiComponentsTheme components;
  final T? _customTheme;

  /// The component tokens of a branded theme ([getDefault],
  /// [getDefaultDark], and the classic themes) that [copyWithBaseTokens]
  /// lays over the rebuilt component themes, or `null` for a theme without
  /// them.
  final _BrandComponents? _brandComponents;

  T get customTheme {
    final theme = customThemeOrNull;
    if (theme == null) {
      throw Exception('customTheme is not set on the ImpaktfullUiTheme');
    }
    return theme;
  }

  T? get customThemeOrNull => _customTheme;

  const ImpaktfullUiTheme({
    required this.label,
    required this.assets,
    this.brightness = Brightness.light,
    required this.colors,
    required this.textStyles,
    required this.dimens,
    required this.durations,
    required this.shadows,
    required this.components,
    T? customTheme,
  })  : _customTheme = customTheme,
        _brandComponents = null;

  const ImpaktfullUiTheme._({
    required this.label,
    required this.assets,
    required this.brightness,
    required this.colors,
    required this.textStyles,
    required this.dimens,
    required this.durations,
    required this.shadows,
    required this.components,
    required T? customTheme,
    required _BrandComponents? brandComponents,
  })  : _customTheme = customTheme,
        _brandComponents = brandComponents;

  /// [ImpaktfullUiDefaultTheme.withMinimalChanges] with the assets of this
  /// package, which documents every parameter.
  ///
  /// [primary], [accent] and [secondary] are only optional so a theme can be
  /// built from a [colors] group instead; without one they are required (and
  /// `required` again in 1.0.0).
  static ImpaktfullUiTheme<T> custom<T extends Object>({
    String? label,
    Color? primary,
    Color? accent,
    Color? secondary,
    Color? tertiary,
    Color? canvas,
    Color? card,
    Color? border,
    Color? shadow,
    Color? text,
    Color? textSecondary,
    Color? textTertiary,
    Color? textOnAccent,
    Color? textOnSecondary,
    double radius = 8,
    BorderRadiusGeometry? borderRadiusExtraSmall,
    BorderRadiusGeometry? borderRadiusSmall,
    BorderRadiusGeometry? borderRadius,
    BorderRadiusGeometry? borderRadiusLarge,
    BorderRadiusGeometry? borderRadiusExtraLarge,
    BorderRadiusGeometry? borderRadiusCircle,
    double spacingUnit = 4,
    String? fontFamilyDisplay = 'Ubuntu',
    String? fontFamilyText = 'Geologica',
    double? heightDisplay,
    double? heightText,
    double? letterSpacingDisplay,
    double? letterSpacingText,
    FontWeight? fontWeightDisplay,
    FontWeight? fontWeightText,
    String? package = _packageName,
    String? assetSuffix,
    ImpaktfullUiAssetTheme? assets,
    ImpaktfullUiColorTheme? colors,
    ImpaktfullUiTextStylesTheme? textStyles,
    ImpaktfullUiDimensTheme? dimens,
    ImpaktfullUiDurationTheme? durations,
    ImpaktfullUiShadowsTheme? shadows,
    Brightness brightness = Brightness.light,
    T? customTheme,
  }) =>
      ImpaktfullUiDefaultTheme.withMinimalChanges<T>(
        label: label,
        brightness: brightness,
        primary: primary,
        accent: accent,
        secondary: secondary,
        tertiary: tertiary,
        canvas: canvas,
        card: card,
        border: border,
        shadow: shadow,
        text: text,
        textSecondary: textSecondary,
        textTertiary: textTertiary,
        textOnAccent: textOnAccent,
        textOnSecondary: textOnSecondary,
        radius: radius,
        borderRadius: borderRadius,
        borderRadiusExtraSmall: borderRadiusExtraSmall,
        borderRadiusSmall: borderRadiusSmall,
        borderRadiusLarge: borderRadiusLarge,
        borderRadiusExtraLarge: borderRadiusExtraLarge,
        borderRadiusCircle: borderRadiusCircle,
        spacingUnit: spacingUnit,
        package: package,
        assetSuffix: assetSuffix,
        fontFamilyDisplay: fontFamilyDisplay,
        fontFamilyText: fontFamilyText,
        heightDisplay: heightDisplay,
        heightText: heightText,
        letterSpacingDisplay: letterSpacingDisplay,
        letterSpacingText: letterSpacingText,
        fontWeightDisplay: fontWeightDisplay,
        fontWeightText: fontWeightText,
        assets: assets,
        colors: colors,
        textStyles: textStyles,
        dimens: dimens,
        durations: durations,
        shadows: shadows,
        customTheme: customTheme,
      );

  /// The impaktfull branding of impaktfull.com on a light background.
  ///
  /// One family for display and text: [fontFamilyDisplay] and
  /// [fontFamilyText] default to Geist, the font of impaktfull.com, and
  /// [fontFamilyMono] to Geist Mono (declared as `GeistMono`), which small
  /// labels use: a badge, a chip, an overline, code. The package does not
  /// ship them: an app that wants them declares them in its own
  /// `pubspec.yaml` (see the example app; both are licensed under the SIL
  /// Open Font License). Pass your own families, or `null` for the font of
  /// the platform (and the text family for [fontFamilyMono]).
  ///
  /// The theme is [ImpaktfullUiDefaultTheme.withMinimalChanges] with the
  /// base tokens of the brand (ink and paper with `0xFF7D64F2` as an accent
  /// that is used sparingly, hairline borders, very soft shadows, headings at
  /// weight 500 with tight tracking, body text at 14, a radius of 10 for
  /// controls and 16 for cards and dialogs) and compact controls on top (a
  /// button and an input field of 40 high). `withMinimalChanges` keeps its
  /// own defaults: build a theme with it to start from those instead.
  static ImpaktfullUiTheme<T> getDefault<T extends Object>({
    String? package = _packageName,
    String? assetSuffix,
    String? fontFamilyDisplay = 'Geist',
    String? fontFamilyText = 'Geist',
    String? fontFamilyMono = 'GeistMono',
    T? customTheme,
  }) =>
      _ImpaktfullTheme.build<T>(
        brightness: Brightness.light,
        package: package,
        assetSuffix: assetSuffix,
        fontFamilyDisplay: fontFamilyDisplay,
        fontFamilyText: fontFamilyText,
        fontFamilyMono: fontFamilyMono,
        customTheme: customTheme,
      );

  /// The impaktfull branding on a dark background, the way impaktfull.com
  /// looks: [getDefault] on the dark palette of the brand.
  ///
  /// The canvas is near-black (`0xFF060607`) and a card one step lighter
  /// (`0xFF0F0F12`), so a card stands out by its surface instead of a shadow.
  /// Borders are white at 8 %, text is `0xFFEDEDEF` and secondary text
  /// `0xFF8A8A93`. The primary button is ink: near-white with near-black text.
  ///
  /// Pass it to `ImpaktfullUiApp(impaktfullUiDarkTheme:)` to follow the
  /// brightness of the platform:
  ///
  /// ```dart
  /// ImpaktfullUiApp(
  ///   title: 'My App',
  ///   impaktfullUiTheme: ImpaktfullUiTheme.getDefault(),
  ///   impaktfullUiDarkTheme: ImpaktfullUiTheme.getDefaultDark(),
  ///   home: const MyHomeScreen(),
  /// );
  /// ```
  static ImpaktfullUiTheme<T> getDefaultDark<T extends Object>({
    String? package = _packageName,
    String? assetSuffix,
    String? fontFamilyDisplay = 'Geist',
    String? fontFamilyText = 'Geist',
    String? fontFamilyMono = 'GeistMono',
    T? customTheme,
  }) =>
      _ImpaktfullTheme.build<T>(
        brightness: Brightness.dark,
        package: package,
        assetSuffix: assetSuffix,
        fontFamilyDisplay: fontFamilyDisplay,
        fontFamilyText: fontFamilyText,
        fontFamilyMono: fontFamilyMono,
        customTheme: customTheme,
      );

  /// The default theme of 0.80 on a light background: what [getDefault]
  /// returned before 0.81.0, in its look and in its interactions.
  ///
  /// A temporary way to keep the look of 0.80 while you move to the new
  /// default theme (or a theme of your own), added in 0.81.0. It is
  /// deprecated from the start and removed in 1.0.0 with the other deprecated
  /// APIs. There is no automatic migration: moving to [getDefault] changes
  /// how your app looks, so it is your choice. To keep parts of the old look
  /// after 1.0.0 (the fonts, a component, the interactions), set those tokens
  /// on your own theme: see the 1.0.0 migration guide.
  ///
  /// It returns what `getDefault` built in 0.80:
  /// [ImpaktfullUiDefaultTheme.withMinimalChanges] with `0xFF1A1A1A` as the
  /// primary colour and `0xFF7d64f2` as the accent and the secondary colour,
  /// and [fontFamilyDisplay] and [fontFamilyText] Ubuntu and Geologica (the
  /// package does not ship them: declare them in your own `pubspec.yaml`, or
  /// pass `null` for the font of the platform). On top of that it puts back
  /// the interactions of 0.80: the hover, pressed and splash colours of the
  /// Material `ThemeData` instead of an overlay of the theme, no hover and
  /// pressed colours on a button, nothing that scales while it is pressed,
  /// and the transitions of the dropdown, the modal, the command menu and the
  /// tooltip of 0.80.
  ///
  /// [copyWithBaseTokens] keeps a classic theme classic.
  ///
  /// ```dart
  /// ImpaktfullUiApp(
  ///   title: 'My App',
  ///   impaktfullUiTheme: ImpaktfullUiTheme.getClassic(),
  ///   impaktfullUiDarkTheme: ImpaktfullUiTheme.getClassicDark(),
  ///   home: const MyHomeScreen(),
  /// );
  /// ```
  @Deprecated(
      'The look of 0.80, to ease the upgrade to 0.81.0. Move to getDefault() or '
      'a theme of your own. Will be removed in 1.0.0.')
  static ImpaktfullUiTheme<T> getClassic<T extends Object>({
    String? package = _packageName,
    String? assetSuffix,
    String? fontFamilyDisplay = 'Ubuntu',
    String? fontFamilyText = 'Geologica',
    T? customTheme,
  }) =>
      _ClassicTheme.build<T>(
        brightness: Brightness.light,
        package: package,
        assetSuffix: assetSuffix,
        fontFamilyDisplay: fontFamilyDisplay,
        fontFamilyText: fontFamilyText,
        customTheme: customTheme,
      );

  /// The default theme of 0.80 on a dark background: what [getDefaultDark]
  /// returned before 0.81.0, in its look and in its interactions.
  ///
  /// `getClassic` on the dark defaults of
  /// [ImpaktfullUiDefaultTheme.withMinimalChanges], with `0xFFF5F5F5` as the
  /// primary colour and `0xFF1A1A1A` as the text on it. Like `getClassic` it
  /// is a temporary way to keep the look of 0.80, added in 0.81.0 and
  /// removed in 1.0.0.
  @Deprecated('The look of 0.80, to ease the upgrade to 0.81.0. Move to '
      'getDefaultDark() or a theme of your own. Will be removed in 1.0.0.')
  static ImpaktfullUiTheme<T> getClassicDark<T extends Object>({
    String? package = _packageName,
    String? assetSuffix,
    String? fontFamilyDisplay = 'Ubuntu',
    String? fontFamilyText = 'Geologica',
    T? customTheme,
  }) =>
      _ClassicTheme.build<T>(
        brightness: Brightness.dark,
        package: package,
        assetSuffix: assetSuffix,
        fontFamilyDisplay: fontFamilyDisplay,
        fontFamilyText: fontFamilyText,
        customTheme: customTheme,
      );

  static ImpaktfullUiTheme<T>? maybeOf<T extends Object>(BuildContext context) {
    final theme = ImpaktfullUiThemeConfigurator.maybeOf(context);
    if (theme == null) return null;
    return theme.theme as ImpaktfullUiTheme<T>;
  }

  static ImpaktfullUiTheme<T> of<T extends Object>(BuildContext context) {
    final theme = ImpaktfullUiThemeConfigurator.of(context).theme;
    if (theme.customThemeOrNull == null) {
      return theme as ImpaktfullUiTheme<T>;
    }
    if (theme.customTheme is T) {
      return theme as ImpaktfullUiTheme<T>;
    }
    throw Exception('Custom theme is not of type $T');
  }

  /// This theme with the given values replaced, and nothing else.
  ///
  /// It replaces exactly what it is given, so `copyWith(colors: ...)` changes
  /// `theme.colors` and leaves [components] alone: the 99 component themes
  /// were built from the old base tokens and keep them. That is on purpose —
  /// `copyWith` never throws away a per-component customisation that was
  /// layered on top.
  ///
  /// To change a base token *everywhere*, use [copyWithBaseTokens], which
  /// builds the component themes again from the new base tokens.
  ImpaktfullUiTheme<T> copyWith({
    String? label,
    ImpaktfullUiAssetTheme? assets,
    Brightness? brightness,
    ImpaktfullUiColorTheme? colors,
    ImpaktfullUiTextStylesTheme? textStyles,
    ImpaktfullUiDimensTheme? dimens,
    ImpaktfullUiDurationTheme? durations,
    ImpaktfullUiShadowsTheme? shadows,
    ImpaktfullUiComponentsTheme? components,
    T? customTheme,
  }) =>
      ImpaktfullUiTheme<T>._(
        label: label ?? this.label,
        assets: assets ?? this.assets,
        brightness: brightness ?? this.brightness,
        colors: colors ?? this.colors,
        textStyles: textStyles ?? this.textStyles,
        dimens: dimens ?? this.dimens,
        durations: durations ?? this.durations,
        shadows: shadows ?? this.shadows,
        components: components ?? this.components,
        customTheme: customTheme ?? customThemeOrNull,
        brandComponents: _brandComponents,
      );

  /// This theme with the given base token groups replaced **and** every
  /// component theme built again from them.
  ///
  /// This is the difference with [copyWith]: `copyWith(colors: ...)` replaces
  /// `theme.colors` and leaves the 99 component themes as they were, so
  /// `theme.components.button.colors.primary` still holds the old accent.
  /// `copyWithBaseTokens(colors: ...)` rebuilds them with
  /// [ImpaktfullUiComponentsTheme.getDefault], so the new token reaches every
  /// component:
  ///
  /// ```dart
  /// final base = ImpaktfullUiTheme.getDefault();
  /// final theme = base.copyWithBaseTokens(
  ///   colors: base.colors.copyWith(accent: Colors.teal),
  ///   durations: const ImpaktfullUiDurationTheme(
  ///     short: Duration(milliseconds: 100),
  ///     medium: Duration(milliseconds: 200),
  ///     long: Duration(milliseconds: 300),
  ///   ),
  /// );
  /// ```
  ///
  /// A default theme ([getDefault], [getDefaultDark]) keeps its branding: the
  /// component tokens of the brand are built again from the new base tokens
  /// and laid over the rebuilt component themes. A classic theme
  /// (`getClassic`, `getClassicDark`) keeps the interactions of 0.80 the
  /// same way.
  ///
  /// Because the component themes are built from scratch, this **discards
  /// every change that was made to a component theme** of this theme. Apply
  /// those with [copyWith] afterwards:
  ///
  /// ```dart
  /// final theme = base
  ///     .copyWithBaseTokens(colors: colors)
  ///     .copyWith(components: ...); // the per-component tokens, on top
  /// ```
  ///
  /// [textStyles] is not derived from [colors] here (unlike in
  /// [ImpaktfullUiDefaultTheme.withMinimalChanges], which builds a theme from
  /// nothing): a theme that is copied already has its text styles, and their
  /// colors are not always the ones of [colors]. Pass both, or build the theme
  /// again with `withMinimalChanges` to have the text styles follow the
  /// colors.
  ImpaktfullUiTheme<T> copyWithBaseTokens({
    String? label,
    Brightness? brightness,
    ImpaktfullUiAssetTheme? assets,
    ImpaktfullUiColorTheme? colors,
    ImpaktfullUiTextStylesTheme? textStyles,
    ImpaktfullUiDimensTheme? dimens,
    ImpaktfullUiDurationTheme? durations,
    ImpaktfullUiShadowsTheme? shadows,
    T? customTheme,
  }) {
    final newAssets = assets ?? this.assets;
    final newColors = colors ?? this.colors;
    final newTextStyles = textStyles ?? this.textStyles;
    final newDimens = dimens ?? this.dimens;
    final newDurations = durations ?? this.durations;
    final newShadows = shadows ?? this.shadows;
    final rebuilt = ImpaktfullUiTheme<T>._(
      label: label ?? this.label,
      brightness: brightness ?? this.brightness,
      assets: newAssets,
      colors: newColors,
      textStyles: newTextStyles,
      dimens: newDimens,
      durations: newDurations,
      shadows: newShadows,
      components: ImpaktfullUiComponentsTheme.getDefault(
        assets: newAssets,
        colors: newColors,
        textStyles: newTextStyles,
        dimens: newDimens,
        durations: newDurations,
        shadows: newShadows,
      ),
      customTheme: customTheme ?? customThemeOrNull,
      brandComponents: _brandComponents,
    );
    // A branded theme lays the component tokens of its branding over the
    // rebuilt component themes again, built from the new base tokens.
    final brandComponents = _brandComponents;
    if (brandComponents == null) return rebuilt;
    return rebuilt.copyWith(components: brandComponents.apply(rebuilt));
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other.runtimeType == runtimeType &&
          other is ImpaktfullUiTheme<T> &&
          label == other.label &&
          brightness == other.brightness &&
          assets == other.assets &&
          colors == other.colors &&
          textStyles == other.textStyles &&
          dimens == other.dimens &&
          durations == other.durations &&
          shadows == other.shadows &&
          components == other.components &&
          _customTheme == other._customTheme &&
          _brandComponents == other._brandComponents;

  @override
  int get hashCode => Object.hash(label, brightness, assets, colors, textStyles,
      dimens, durations, shadows, components, _customTheme, _brandComponents);
}

/// The component tokens a theme lays over the component themes that
/// [ImpaktfullUiComponentsTheme.getDefault] builds from its base tokens: the
/// impaktfull branding of [ImpaktfullUiTheme.getDefault] or the interactions
/// of 0.80 of `ImpaktfullUiTheme.getClassic`.
///
/// A subclass compares by value, so two themes built the same way are equal.
abstract class _BrandComponents {
  const _BrandComponents();

  /// [base] with these component tokens, built from its base tokens and its
  /// brightness.
  ImpaktfullUiComponentsTheme apply(ImpaktfullUiTheme base);
}
