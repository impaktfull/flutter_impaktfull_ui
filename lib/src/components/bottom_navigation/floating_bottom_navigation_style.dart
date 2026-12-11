import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/components/bottom_navigation/bottom_navigation_style.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';

/// The theme of a floating bottom navigation: a glass capsule over the
/// content, with a margin to the edges of the screen, the selected item on a
/// pill and the action button as a round button beside it.
///
/// An `ImpaktfullUiBottomNavigation` floats when its theme (its `theme`, or
/// `components.bottomNavigation` of the app) is an
/// [ImpaktfullUiFloatingBottomNavigationTheme]. Set it in the theme of the
/// app to make every bar float:
///
/// ```dart
/// final base = ImpaktfullUiTheme.getDefault();
/// final theme = base.copyWith(
///   components: base.components.copyWith(
///     bottomNavigation: ImpaktfullUiFloatingBottomNavigationTheme.fromTheme(base),
///   ),
/// );
/// ```
///
/// It keeps every token of [ImpaktfullUiBottomNavigationTheme]: the action
/// button (`assets.action`, `colors.actionBackground`, `colors.actionIcon`)
/// and the colour of the capsule when [floatingColors] has no glass
/// (`colors.background`). The tokens of the classic bar only (its height,
/// its top line and its shadow) are not used.
class ImpaktfullUiFloatingBottomNavigationTheme
    extends ImpaktfullUiBottomNavigationTheme {
  final ImpaktfullUiFloatingBottomNavigationColorTheme floatingColors;
  final ImpaktfullUiFloatingBottomNavigationDimensTheme floatingDimens;
  final ImpaktfullUiFloatingBottomNavigationShadowsTheme floatingShadows;

  const ImpaktfullUiFloatingBottomNavigationTheme({
    required super.assets,
    required super.colors,
    required super.dimens,
    required super.textStyles,
    required super.shadows,
    this.floatingColors =
        const ImpaktfullUiFloatingBottomNavigationColorTheme(),
    this.floatingDimens =
        const ImpaktfullUiFloatingBottomNavigationDimensTheme(),
    this.floatingShadows =
        const ImpaktfullUiFloatingBottomNavigationShadowsTheme(),
  });

  /// A floating bar with the tokens of [classic] and the floating tokens
  /// derived from the base tokens of the app.
  static ImpaktfullUiFloatingBottomNavigationTheme fromClassic(
    ImpaktfullUiBottomNavigationTheme classic, {
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiShadowsTheme shadows,
  }) {
    final isDark = colors.card.computeLuminance() < 0.5;
    return ImpaktfullUiFloatingBottomNavigationTheme(
      assets: classic.assets,
      colors: classic.colors,
      dimens: classic.dimens,
      textStyles: classic.textStyles,
      shadows: classic.shadows,
      floatingColors: ImpaktfullUiFloatingBottomNavigationColorTheme(
        glass: colors.card.withValues(alpha: isDark ? 0.78 : 0.72),
        glassEdge: isDark ? const Color(0x24FFFFFF) : const Color(0xE6FFFFFF),
      ),
      floatingDimens: ImpaktfullUiFloatingBottomNavigationDimensTheme(
        borderRadius: dimens.borderRadiusCircle,
      ),
      floatingShadows: ImpaktfullUiFloatingBottomNavigationShadowsTheme(
        capsule: shadows.large,
      ),
    );
  }

  /// The floating bar of [theme]: its `components.bottomNavigation` (the
  /// action button, the background, ...) with the floating tokens derived
  /// from its base tokens, in light and in dark.
  static ImpaktfullUiFloatingBottomNavigationTheme fromTheme(
    ImpaktfullUiTheme theme,
  ) =>
      fromClassic(
        theme.components.bottomNavigation,
        colors: theme.colors,
        dimens: theme.dimens,
        shadows: theme.shadows,
      );

  static ImpaktfullUiFloatingBottomNavigationTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      fromClassic(
        ImpaktfullUiBottomNavigationTheme.getDefault(
          assets: assets,
          colors: colors,
          textStyles: textStyles,
          dimens: dimens,
          durations: durations,
          shadows: shadows,
        ),
        colors: colors,
        dimens: dimens,
        shadows: shadows,
      );

  @override
  ImpaktfullUiFloatingBottomNavigationTheme copyWith({
    ImpaktfullUiBottomNavigationAssetsTheme? assets,
    ImpaktfullUiBottomNavigationColorTheme? colors,
    ImpaktfullUiBottomNavigationDimensTheme? dimens,
    ImpaktfullUiFloatingBottomNavigationColorTheme? floatingColors,
    ImpaktfullUiFloatingBottomNavigationDimensTheme? floatingDimens,
    ImpaktfullUiFloatingBottomNavigationShadowsTheme? floatingShadows,
    ImpaktfullUiBottomNavigationShadowsTheme? shadows,
    ImpaktfullUiBottomNavigationTextStyleTheme? textStyles,
  }) =>
      ImpaktfullUiFloatingBottomNavigationTheme(
        assets: assets ?? this.assets,
        colors: colors ?? this.colors,
        dimens: dimens ?? this.dimens,
        floatingColors: floatingColors ?? this.floatingColors,
        floatingDimens: floatingDimens ?? this.floatingDimens,
        floatingShadows: floatingShadows ?? this.floatingShadows,
        shadows: shadows ?? this.shadows,
        textStyles: textStyles ?? this.textStyles,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiFloatingBottomNavigationTheme &&
          super == other &&
          floatingColors == other.floatingColors &&
          floatingDimens == other.floatingDimens &&
          floatingShadows == other.floatingShadows;

  @override
  int get hashCode => Object.hash(
        super.hashCode,
        floatingColors,
        floatingDimens,
        floatingShadows,
      );
}

class ImpaktfullUiFloatingBottomNavigationColorTheme {
  /// The background of the capsule, usually translucent so the blurred
  /// content shines through. Defaults to `colors.background` of the bar.
  final Color? glass;

  /// The edge around the capsule. Without it, there is no edge.
  final Color? glassEdge;

  const ImpaktfullUiFloatingBottomNavigationColorTheme({
    this.glass,
    this.glassEdge,
  });

  ImpaktfullUiFloatingBottomNavigationColorTheme copyWith({
    Color? glass,
    Color? glassEdge,
  }) =>
      ImpaktfullUiFloatingBottomNavigationColorTheme(
        glass: glass ?? this.glass,
        glassEdge: glassEdge ?? this.glassEdge,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiFloatingBottomNavigationColorTheme &&
          glass == other.glass &&
          glassEdge == other.glassEdge;

  @override
  int get hashCode => Object.hash(glass, glassEdge);
}

class ImpaktfullUiFloatingBottomNavigationDimensTheme {
  /// The height of the capsule. The action button beside it is a circle of
  /// the same size.
  final double height;

  /// The space around the capsule. The bottom margin grows to the safe area
  /// of the device (the home indicator) when that is larger.
  final EdgeInsetsGeometry margin;

  /// The space between the edge of the capsule and its items.
  final EdgeInsetsGeometry padding;

  /// The corners of the capsule.
  final BorderRadiusGeometry borderRadius;

  /// The blur of the content behind the capsule. 0 turns it off.
  final double blurSigma;

  /// The width of the
  /// [ImpaktfullUiFloatingBottomNavigationColorTheme.glassEdge].
  final double edgeWidth;

  /// The space between the capsule and the action button.
  final double actionSpacing;

  const ImpaktfullUiFloatingBottomNavigationDimensTheme({
    this.actionSpacing = 10,
    this.blurSigma = 20,
    this.borderRadius = const BorderRadius.all(
      Radius.circular(ImpaktfullUiDimensTheme.borderRadiusCircleMax),
    ),
    this.edgeWidth = 1,
    this.height = 64,
    this.margin = const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 12),
    this.padding = const EdgeInsets.all(4),
  });

  ImpaktfullUiFloatingBottomNavigationDimensTheme copyWith({
    double? actionSpacing,
    double? blurSigma,
    BorderRadiusGeometry? borderRadius,
    double? edgeWidth,
    double? height,
    EdgeInsetsGeometry? margin,
    EdgeInsetsGeometry? padding,
  }) =>
      ImpaktfullUiFloatingBottomNavigationDimensTheme(
        actionSpacing: actionSpacing ?? this.actionSpacing,
        blurSigma: blurSigma ?? this.blurSigma,
        borderRadius: borderRadius ?? this.borderRadius,
        edgeWidth: edgeWidth ?? this.edgeWidth,
        height: height ?? this.height,
        margin: margin ?? this.margin,
        padding: padding ?? this.padding,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiFloatingBottomNavigationDimensTheme &&
          actionSpacing == other.actionSpacing &&
          blurSigma == other.blurSigma &&
          borderRadius == other.borderRadius &&
          edgeWidth == other.edgeWidth &&
          height == other.height &&
          margin == other.margin &&
          padding == other.padding;

  @override
  int get hashCode => Object.hash(
        actionSpacing,
        blurSigma,
        borderRadius,
        edgeWidth,
        height,
        margin,
        padding,
      );
}

class ImpaktfullUiFloatingBottomNavigationShadowsTheme {
  /// The shadow of the capsule and of the action button beside it.
  final List<BoxShadow>? capsule;

  const ImpaktfullUiFloatingBottomNavigationShadowsTheme({
    this.capsule,
  });

  ImpaktfullUiFloatingBottomNavigationShadowsTheme copyWith({
    List<BoxShadow>? capsule,
  }) =>
      ImpaktfullUiFloatingBottomNavigationShadowsTheme(
        capsule: capsule ?? this.capsule,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiFloatingBottomNavigationShadowsTheme &&
          listEquals(capsule, other.capsule);

  @override
  int get hashCode => Object.hashAll(capsule ?? const []);
}
