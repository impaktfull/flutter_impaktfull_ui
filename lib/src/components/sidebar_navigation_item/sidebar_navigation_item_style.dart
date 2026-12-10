import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/models/asset.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';
import 'package:impaktfull_ui/src/util/extension/text_style_extension.dart';

class ImpaktfullUiSidebarNavigationItemTheme
    extends ImpaktfullUiComponentTheme {
  final ImpaktfullUiSidebarNavigationItemAssetsTheme assets;
  final ImpaktfullUiSidebarNavigationItemColorTheme colors;
  final ImpaktfullUiSidebarNavigationItemDimensTheme dimens;
  final ImpaktfullUiSidebarNavigationItemDurationsTheme durations;
  final ImpaktfullUiSidebarNavigationItemTextStyleTheme textStyles;

  const ImpaktfullUiSidebarNavigationItemTheme({
    required this.assets,
    required this.colors,
    required this.dimens,
    required this.durations,
    required this.textStyles,
  });

  ImpaktfullUiSidebarNavigationItemTheme copyWith({
    ImpaktfullUiSidebarNavigationItemAssetsTheme? assets,
    ImpaktfullUiSidebarNavigationItemColorTheme? colors,
    ImpaktfullUiSidebarNavigationItemDimensTheme? dimens,
    ImpaktfullUiSidebarNavigationItemDurationsTheme? durations,
    ImpaktfullUiSidebarNavigationItemTextStyleTheme? textStyles,
  }) =>
      ImpaktfullUiSidebarNavigationItemTheme(
        assets: assets ?? this.assets,
        colors: colors ?? this.colors,
        dimens: dimens ?? this.dimens,
        durations: durations ?? this.durations,
        textStyles: textStyles ?? this.textStyles,
      );

  static ImpaktfullUiSidebarNavigationItemTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.sidebarNavigationItem;

  static ImpaktfullUiSidebarNavigationItemTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiSidebarNavigationItemTheme(
        assets: ImpaktfullUiSidebarNavigationItemAssetsTheme(
          chevronDown: assets.icons.chevronDown,
        ),
        colors: ImpaktfullUiSidebarNavigationItemColorTheme(
          background: colors.canvas,
          icons: colors.text,
        ),
        dimens: ImpaktfullUiSidebarNavigationItemDimensTheme(
          borderRadius: dimens.borderRadius,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          paddingWithSubItems: const EdgeInsetsDirectional.only(
            start: 16,
            end: 4,
          ),
        ),
        durations: ImpaktfullUiSidebarNavigationItemDurationsTheme(
          dropdownRotation: durations.short,
        ),
        textStyles: ImpaktfullUiSidebarNavigationItemTextStyleTheme(
          title: textStyles.onCard.text.medium.medium,
        ),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiSidebarNavigationItemTheme &&
          assets == other.assets &&
          colors == other.colors &&
          dimens == other.dimens &&
          durations == other.durations &&
          textStyles == other.textStyles;

  @override
  int get hashCode =>
      Object.hash(assets, colors, dimens, durations, textStyles);
}

class ImpaktfullUiSidebarNavigationItemAssetsTheme {
  final ImpaktfullUiAsset chevronDown;
  const ImpaktfullUiSidebarNavigationItemAssetsTheme({
    required this.chevronDown,
  });

  ImpaktfullUiSidebarNavigationItemAssetsTheme copyWith({
    ImpaktfullUiAsset? chevronDown,
  }) =>
      ImpaktfullUiSidebarNavigationItemAssetsTheme(
        chevronDown: chevronDown ?? this.chevronDown,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiSidebarNavigationItemAssetsTheme &&
          chevronDown == other.chevronDown;

  @override
  int get hashCode => chevronDown.hashCode;
}

class ImpaktfullUiSidebarNavigationItemColorTheme {
  final Color background;
  final Color icons;

  const ImpaktfullUiSidebarNavigationItemColorTheme({
    required this.background,
    required this.icons,
  });

  ImpaktfullUiSidebarNavigationItemColorTheme copyWith({
    Color? background,
    Color? icons,
  }) =>
      ImpaktfullUiSidebarNavigationItemColorTheme(
        background: background ?? this.background,
        icons: icons ?? this.icons,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiSidebarNavigationItemColorTheme &&
          background == other.background &&
          icons == other.icons;

  @override
  int get hashCode => Object.hash(background, icons);
}

class ImpaktfullUiSidebarNavigationItemDimensTheme {
  final BorderRadiusGeometry borderRadius;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry paddingWithSubItems;

  /// The space between the item and its children.
  final double spacing;

  /// The space between the icon and the title of an item.
  final double contentSpacing;

  /// The size of the leading icon.
  ///
  /// `null` (the default) leaves it to the asset, which is the size of the
  /// `IconTheme` (24) for an icon, like before this token existed.
  final double? iconSize;

  /// The padding around the title, which sets the height of an item together
  /// with [padding].
  final EdgeInsetsGeometry titlePadding;

  const ImpaktfullUiSidebarNavigationItemDimensTheme({
    required this.borderRadius,
    required this.padding,
    required this.paddingWithSubItems,
    this.spacing = 8,
    this.contentSpacing = 12,
    this.iconSize,
    this.titlePadding = const EdgeInsets.symmetric(vertical: 12),
  });

  ImpaktfullUiSidebarNavigationItemDimensTheme copyWith({
    BorderRadiusGeometry? borderRadius,
    double? contentSpacing,
    double? iconSize,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? paddingWithSubItems,
    double? spacing,
    EdgeInsetsGeometry? titlePadding,
  }) =>
      ImpaktfullUiSidebarNavigationItemDimensTheme(
        borderRadius: borderRadius ?? this.borderRadius,
        contentSpacing: contentSpacing ?? this.contentSpacing,
        iconSize: iconSize ?? this.iconSize,
        padding: padding ?? this.padding,
        paddingWithSubItems: paddingWithSubItems ?? this.paddingWithSubItems,
        spacing: spacing ?? this.spacing,
        titlePadding: titlePadding ?? this.titlePadding,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiSidebarNavigationItemDimensTheme &&
          borderRadius == other.borderRadius &&
          padding == other.padding &&
          paddingWithSubItems == other.paddingWithSubItems &&
          spacing == other.spacing &&
          contentSpacing == other.contentSpacing &&
          iconSize == other.iconSize &&
          titlePadding == other.titlePadding;

  @override
  int get hashCode => Object.hash(borderRadius, padding, paddingWithSubItems,
      spacing, contentSpacing, iconSize, titlePadding);
}

class ImpaktfullUiSidebarNavigationItemTextStyleTheme {
  final TextStyle title;

  const ImpaktfullUiSidebarNavigationItemTextStyleTheme({
    required this.title,
  });

  ImpaktfullUiSidebarNavigationItemTextStyleTheme copyWith({
    TextStyle? title,
  }) =>
      ImpaktfullUiSidebarNavigationItemTextStyleTheme(
        title: title ?? this.title,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiSidebarNavigationItemTextStyleTheme &&
          title == other.title;

  @override
  int get hashCode => title.hashCode;
}

class ImpaktfullUiSidebarNavigationItemDurationsTheme {
  /// How long the chevron of an item with sub items takes to turn.
  final Duration dropdownRotation;

  const ImpaktfullUiSidebarNavigationItemDurationsTheme({
    this.dropdownRotation = const Duration(milliseconds: 200),
  });

  ImpaktfullUiSidebarNavigationItemDurationsTheme copyWith({
    Duration? dropdownRotation,
  }) =>
      ImpaktfullUiSidebarNavigationItemDurationsTheme(
        dropdownRotation: dropdownRotation ?? this.dropdownRotation,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiSidebarNavigationItemDurationsTheme &&
          dropdownRotation == other.dropdownRotation;

  @override
  int get hashCode => dropdownRotation.hashCode;
}
