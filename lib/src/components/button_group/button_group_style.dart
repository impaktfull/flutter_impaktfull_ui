import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';

class ImpaktfullUiButtonGroupTheme extends ImpaktfullUiComponentTheme {
  final ImpaktfullUiButtonGroupAssetsTheme assets;
  final ImpaktfullUiButtonGroupColorTheme colors;
  final ImpaktfullUiButtonGroupDimensTheme dimens;
  final ImpaktfullUiButtonGroupTextStyleTheme textStyles;

  const ImpaktfullUiButtonGroupTheme({
    required this.assets,
    required this.colors,
    required this.dimens,
    required this.textStyles,
  });

  /// The look of a button group in an [ImpaktfullUiComponentsTheme] that is
  /// created without a `buttonGroup`: the colors of the light impaktfull
  /// theme. It does not depend on the base tokens of the theme, [getDefault]
  /// does.
  static const fallback = ImpaktfullUiButtonGroupTheme(
    assets: ImpaktfullUiButtonGroupAssetsTheme(),
    colors: ImpaktfullUiButtonGroupColorTheme(
      background: Color(0xFFFFFFFF),
      border: Color(0x339E9E9E),
      divider: Color(0x339E9E9E),
    ),
    dimens: ImpaktfullUiButtonGroupDimensTheme(),
    textStyles: ImpaktfullUiButtonGroupTextStyleTheme(),
  );

  ImpaktfullUiButtonGroupTheme copyWith({
    ImpaktfullUiButtonGroupAssetsTheme? assets,
    ImpaktfullUiButtonGroupColorTheme? colors,
    ImpaktfullUiButtonGroupDimensTheme? dimens,
    ImpaktfullUiButtonGroupTextStyleTheme? textStyles,
  }) =>
      ImpaktfullUiButtonGroupTheme(
        assets: assets ?? this.assets,
        colors: colors ?? this.colors,
        dimens: dimens ?? this.dimens,
        textStyles: textStyles ?? this.textStyles,
      );

  static ImpaktfullUiButtonGroupTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.buttonGroup;

  /// A card with a border around the buttons and a line of the border color
  /// between them, with the radius of a button.
  static ImpaktfullUiButtonGroupTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiButtonGroupTheme(
        assets: const ImpaktfullUiButtonGroupAssetsTheme(),
        colors: ImpaktfullUiButtonGroupColorTheme(
          background: colors.card,
          border: colors.border,
          divider: colors.border,
        ),
        dimens: ImpaktfullUiButtonGroupDimensTheme(
          borderRadius: dimens.borderRadius,
        ),
        textStyles: const ImpaktfullUiButtonGroupTextStyleTheme(),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiButtonGroupTheme &&
          assets == other.assets &&
          colors == other.colors &&
          dimens == other.dimens &&
          textStyles == other.textStyles;

  @override
  int get hashCode => Object.hash(assets, colors, dimens, textStyles);
}

/// A button group has no assets: its buttons have their own.
class ImpaktfullUiButtonGroupAssetsTheme {
  const ImpaktfullUiButtonGroupAssetsTheme();

  ImpaktfullUiButtonGroupAssetsTheme copyWith() =>
      const ImpaktfullUiButtonGroupAssetsTheme();

  @override
  bool operator ==(Object other) => other is ImpaktfullUiButtonGroupAssetsTheme;

  @override
  int get hashCode => runtimeType.hashCode;
}

class ImpaktfullUiButtonGroupColorTheme {
  /// The background behind the buttons, e.g. behind an icon button without a
  /// background of its own.
  final Color background;

  /// The border around the whole group.
  final Color border;

  /// The line between two buttons.
  final Color divider;

  /// The background of the selected button of the group: the one of type
  /// `ImpaktfullUiButtonType.secondaryGrey` between `secondary` ones. It
  /// keeps this background while it is hovered or pressed.
  ///
  /// `null` (the default) keeps the `secondaryGrey` colours of the button
  /// theme. A theme sets it when its secondary grey button is too quiet to
  /// show a selection, or looks like a hovered secondary one.
  final Color? selected;

  const ImpaktfullUiButtonGroupColorTheme({
    required this.background,
    required this.border,
    required this.divider,
    this.selected,
  });

  ImpaktfullUiButtonGroupColorTheme copyWith({
    Color? background,
    Color? border,
    Color? divider,
    Color? selected,
  }) =>
      ImpaktfullUiButtonGroupColorTheme(
        background: background ?? this.background,
        border: border ?? this.border,
        divider: divider ?? this.divider,
        selected: selected ?? this.selected,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiButtonGroupColorTheme &&
          background == other.background &&
          border == other.border &&
          divider == other.divider &&
          selected == other.selected;

  @override
  int get hashCode => Object.hash(background, border, divider, selected);
}

class ImpaktfullUiButtonGroupDimensTheme {
  /// The radius of the group. Only the outer corners of the first and the
  /// last button are rounded, the corners between two buttons are square.
  final BorderRadiusGeometry borderRadius;

  /// The width of the border around the group.
  final double borderWidth;

  /// The width of the line between two buttons.
  final double dividerWidth;

  const ImpaktfullUiButtonGroupDimensTheme({
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
    this.borderWidth = 1,
    this.dividerWidth = 1,
  });

  ImpaktfullUiButtonGroupDimensTheme copyWith({
    BorderRadiusGeometry? borderRadius,
    double? borderWidth,
    double? dividerWidth,
  }) =>
      ImpaktfullUiButtonGroupDimensTheme(
        borderRadius: borderRadius ?? this.borderRadius,
        borderWidth: borderWidth ?? this.borderWidth,
        dividerWidth: dividerWidth ?? this.dividerWidth,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiButtonGroupDimensTheme &&
          borderRadius == other.borderRadius &&
          borderWidth == other.borderWidth &&
          dividerWidth == other.dividerWidth;

  @override
  int get hashCode => Object.hash(borderRadius, borderWidth, dividerWidth);
}

/// A button group has no texts: its buttons have their own.
class ImpaktfullUiButtonGroupTextStyleTheme {
  const ImpaktfullUiButtonGroupTextStyleTheme();

  ImpaktfullUiButtonGroupTextStyleTheme copyWith() =>
      const ImpaktfullUiButtonGroupTextStyleTheme();

  @override
  bool operator ==(Object other) =>
      other is ImpaktfullUiButtonGroupTextStyleTheme;

  @override
  int get hashCode => runtimeType.hashCode;
}
