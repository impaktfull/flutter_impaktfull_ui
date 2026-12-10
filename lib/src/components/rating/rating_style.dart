import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/components/rating/model/rating_size.dart';
import 'package:impaktfull_ui/src/models/asset.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class ImpaktfullUiRatingTheme extends ImpaktfullUiComponentTheme {
  final ImpaktfullUiRatingAssetsTheme assets;
  final ImpaktfullUiRatingColorTheme colors;
  final ImpaktfullUiRatingDimensTheme dimens;
  final ImpaktfullUiRatingTextStyleTheme textStyles;

  const ImpaktfullUiRatingTheme({
    required this.assets,
    required this.colors,
    required this.dimens,
    required this.textStyles,
  });

  /// The look of a rating in an [ImpaktfullUiComponentsTheme] that is created
  /// without a `rating`: the colors of the light impaktfull theme. It does
  /// not depend on the base tokens of the theme, [getDefault] does.
  static const fallback = ImpaktfullUiRatingTheme(
    assets: ImpaktfullUiRatingAssetsTheme(
      star: ImpaktfullUiAsset.icon(PhosphorIconsFill.star),
    ),
    colors: ImpaktfullUiRatingColorTheme(
      active: Color(0xFFFFA733),
      inactive: Color(0x339E9E9E),
    ),
    dimens: ImpaktfullUiRatingDimensTheme(),
    textStyles: ImpaktfullUiRatingTextStyleTheme(),
  );

  ImpaktfullUiRatingTheme copyWith({
    ImpaktfullUiRatingAssetsTheme? assets,
    ImpaktfullUiRatingColorTheme? colors,
    ImpaktfullUiRatingDimensTheme? dimens,
    ImpaktfullUiRatingTextStyleTheme? textStyles,
  }) =>
      ImpaktfullUiRatingTheme(
        assets: assets ?? this.assets,
        colors: colors ?? this.colors,
        dimens: dimens ?? this.dimens,
        textStyles: textStyles ?? this.textStyles,
      );

  static ImpaktfullUiRatingTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.rating;

  /// Filled stars in the warning color on stars in the border color.
  static ImpaktfullUiRatingTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiRatingTheme(
        assets: const ImpaktfullUiRatingAssetsTheme(
          star: ImpaktfullUiAsset.icon(PhosphorIconsFill.star),
        ),
        colors: ImpaktfullUiRatingColorTheme(
          active: colors.warning,
          inactive: colors.border,
        ),
        dimens: ImpaktfullUiRatingDimensTheme(
          focusBorderRadius: dimens.borderRadiusExtraSmall,
        ),
        textStyles: const ImpaktfullUiRatingTextStyleTheme(),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiRatingTheme &&
          assets == other.assets &&
          colors == other.colors &&
          dimens == other.dimens &&
          textStyles == other.textStyles;

  @override
  int get hashCode => Object.hash(assets, colors, dimens, textStyles);
}

class ImpaktfullUiRatingAssetsTheme {
  /// One star. It is drawn twice: in `colors.inactive`, and over it in
  /// `colors.active` for the part of the star that the value fills.
  final ImpaktfullUiAsset star;

  const ImpaktfullUiRatingAssetsTheme({
    required this.star,
  });

  ImpaktfullUiRatingAssetsTheme copyWith({
    ImpaktfullUiAsset? star,
  }) =>
      ImpaktfullUiRatingAssetsTheme(
        star: star ?? this.star,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiRatingAssetsTheme && star == other.star;

  @override
  int get hashCode => star.hashCode;
}

class ImpaktfullUiRatingColorTheme {
  /// The part of the stars the value fills.
  final Color active;

  /// The part of the stars the value does not fill.
  final Color inactive;

  const ImpaktfullUiRatingColorTheme({
    required this.active,
    required this.inactive,
  });

  ImpaktfullUiRatingColorTheme copyWith({
    Color? active,
    Color? inactive,
  }) =>
      ImpaktfullUiRatingColorTheme(
        active: active ?? this.active,
        inactive: inactive ?? this.inactive,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiRatingColorTheme &&
          active == other.active &&
          inactive == other.inactive;

  @override
  int get hashCode => Object.hash(active, inactive);
}

class ImpaktfullUiRatingDimensTheme {
  /// The radius of the focus ring around the stars.
  final BorderRadiusGeometry focusBorderRadius;

  /// The space between two stars.
  final double spacing;

  /// The size of a star of [ImpaktfullUiRatingSize.large].
  final double starSizeLarge;

  /// The size of a star of [ImpaktfullUiRatingSize.medium], the default.
  final double starSizeMedium;

  /// The size of a star of [ImpaktfullUiRatingSize.small].
  final double starSizeSmall;

  const ImpaktfullUiRatingDimensTheme({
    this.focusBorderRadius = const BorderRadius.all(Radius.circular(4)),
    this.spacing = 4,
    this.starSizeLarge = 32,
    this.starSizeMedium = 24,
    this.starSizeSmall = 16,
  });

  ImpaktfullUiRatingDimensTheme copyWith({
    BorderRadiusGeometry? focusBorderRadius,
    double? spacing,
    double? starSizeLarge,
    double? starSizeMedium,
    double? starSizeSmall,
  }) =>
      ImpaktfullUiRatingDimensTheme(
        focusBorderRadius: focusBorderRadius ?? this.focusBorderRadius,
        spacing: spacing ?? this.spacing,
        starSizeLarge: starSizeLarge ?? this.starSizeLarge,
        starSizeMedium: starSizeMedium ?? this.starSizeMedium,
        starSizeSmall: starSizeSmall ?? this.starSizeSmall,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiRatingDimensTheme &&
          focusBorderRadius == other.focusBorderRadius &&
          spacing == other.spacing &&
          starSizeLarge == other.starSizeLarge &&
          starSizeMedium == other.starSizeMedium &&
          starSizeSmall == other.starSizeSmall;

  @override
  int get hashCode => Object.hash(
        focusBorderRadius,
        spacing,
        starSizeLarge,
        starSizeMedium,
        starSizeSmall,
      );
}

/// A rating has no texts.
class ImpaktfullUiRatingTextStyleTheme {
  const ImpaktfullUiRatingTextStyleTheme();

  ImpaktfullUiRatingTextStyleTheme copyWith() =>
      const ImpaktfullUiRatingTextStyleTheme();

  @override
  bool operator ==(Object other) => other is ImpaktfullUiRatingTextStyleTheme;

  @override
  int get hashCode => runtimeType.hashCode;
}
