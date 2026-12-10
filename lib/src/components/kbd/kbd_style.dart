import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';

class ImpaktfullUiKbdTheme extends ImpaktfullUiComponentTheme {
  final ImpaktfullUiKbdAssetsTheme assets;
  final ImpaktfullUiKbdColorTheme colors;
  final ImpaktfullUiKbdDimensTheme dimens;
  final ImpaktfullUiKbdTextStyleTheme textStyles;

  const ImpaktfullUiKbdTheme({
    required this.assets,
    required this.colors,
    required this.dimens,
    required this.textStyles,
  });

  /// The look of a keyboard shortcut in an [ImpaktfullUiComponentsTheme] that
  /// is created without a `kbd`: the colors of the light impaktfull theme. It
  /// does not depend on the base tokens of the theme, [getDefault] does.
  static const fallback = ImpaktfullUiKbdTheme(
    assets: ImpaktfullUiKbdAssetsTheme(),
    colors: ImpaktfullUiKbdColorTheme(
      background: Color(0xFFF9FAFB),
      border: Color(0x339E9E9E),
      text: Color(0xFF667085),
    ),
    dimens: ImpaktfullUiKbdDimensTheme(),
    textStyles: ImpaktfullUiKbdTextStyleTheme(
      key: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
    ),
  );

  ImpaktfullUiKbdTheme copyWith({
    ImpaktfullUiKbdAssetsTheme? assets,
    ImpaktfullUiKbdColorTheme? colors,
    ImpaktfullUiKbdDimensTheme? dimens,
    ImpaktfullUiKbdTextStyleTheme? textStyles,
  }) =>
      ImpaktfullUiKbdTheme(
        assets: assets ?? this.assets,
        colors: colors ?? this.colors,
        dimens: dimens ?? this.dimens,
        textStyles: textStyles ?? this.textStyles,
      );

  static ImpaktfullUiKbdTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.kbd;

  /// Small, muted keycaps: the canvas color with a hairline border and a
  /// small text, so a shortcut never draws more attention than the action it
  /// belongs to.
  static ImpaktfullUiKbdTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiKbdTheme(
        assets: const ImpaktfullUiKbdAssetsTheme(),
        colors: ImpaktfullUiKbdColorTheme(
          background: colors.canvas,
          border: colors.border,
          text: colors.text,
        ),
        dimens: ImpaktfullUiKbdDimensTheme(
          borderRadius: dimens.borderRadiusExtraSmall,
        ),
        textStyles: ImpaktfullUiKbdTextStyleTheme(
          key: textStyles.onCardSecondary.text.extraSmall
              .copyWith(fontWeight: FontWeight.w500),
        ),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiKbdTheme &&
          assets == other.assets &&
          colors == other.colors &&
          dimens == other.dimens &&
          textStyles == other.textStyles;

  @override
  int get hashCode => Object.hash(assets, colors, dimens, textStyles);
}

/// A keyboard shortcut has no assets: every key is a text.
class ImpaktfullUiKbdAssetsTheme {
  const ImpaktfullUiKbdAssetsTheme();

  ImpaktfullUiKbdAssetsTheme copyWith() => const ImpaktfullUiKbdAssetsTheme();

  @override
  bool operator ==(Object other) => other is ImpaktfullUiKbdAssetsTheme;

  @override
  int get hashCode => runtimeType.hashCode;
}

class ImpaktfullUiKbdColorTheme {
  /// The background of a keycap.
  final Color background;

  /// The hairline border around a keycap.
  final Color border;

  /// The color of the label of a keycap.
  final Color text;

  const ImpaktfullUiKbdColorTheme({
    required this.background,
    required this.border,
    required this.text,
  });

  ImpaktfullUiKbdColorTheme copyWith({
    Color? background,
    Color? border,
    Color? text,
  }) =>
      ImpaktfullUiKbdColorTheme(
        background: background ?? this.background,
        border: border ?? this.border,
        text: text ?? this.text,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiKbdColorTheme &&
          background == other.background &&
          border == other.border &&
          text == other.text;

  @override
  int get hashCode => Object.hash(background, border, text);
}

class ImpaktfullUiKbdDimensTheme {
  /// The radius of a keycap.
  final BorderRadiusGeometry borderRadius;

  /// The width of the border of a keycap.
  final double borderWidth;

  /// The minimum height of a keycap. It grows with a large text scale.
  final double minHeight;

  /// The minimum width of a keycap, so a single character is a square.
  final double minWidth;

  /// The space between the border of a keycap and its label.
  final EdgeInsetsGeometry padding;

  /// The space between two keycaps.
  final double spacing;

  const ImpaktfullUiKbdDimensTheme({
    this.borderRadius = const BorderRadius.all(Radius.circular(4)),
    this.borderWidth = 1,
    this.minHeight = 20,
    this.minWidth = 20,
    this.padding = const EdgeInsets.symmetric(horizontal: 5),
    this.spacing = 4,
  });

  ImpaktfullUiKbdDimensTheme copyWith({
    BorderRadiusGeometry? borderRadius,
    double? borderWidth,
    double? minHeight,
    double? minWidth,
    EdgeInsetsGeometry? padding,
    double? spacing,
  }) =>
      ImpaktfullUiKbdDimensTheme(
        borderRadius: borderRadius ?? this.borderRadius,
        borderWidth: borderWidth ?? this.borderWidth,
        minHeight: minHeight ?? this.minHeight,
        minWidth: minWidth ?? this.minWidth,
        padding: padding ?? this.padding,
        spacing: spacing ?? this.spacing,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiKbdDimensTheme &&
          borderRadius == other.borderRadius &&
          borderWidth == other.borderWidth &&
          minHeight == other.minHeight &&
          minWidth == other.minWidth &&
          padding == other.padding &&
          spacing == other.spacing;

  @override
  int get hashCode => Object.hash(
        borderRadius,
        borderWidth,
        minHeight,
        minWidth,
        padding,
        spacing,
      );
}

class ImpaktfullUiKbdTextStyleTheme {
  /// The label of a keycap. Its color is `colors.text`.
  final TextStyle key;

  const ImpaktfullUiKbdTextStyleTheme({
    required this.key,
  });

  ImpaktfullUiKbdTextStyleTheme copyWith({
    TextStyle? key,
  }) =>
      ImpaktfullUiKbdTextStyleTheme(
        key: key ?? this.key,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiKbdTextStyleTheme && key == other.key;

  @override
  int get hashCode => key.hashCode;
}
