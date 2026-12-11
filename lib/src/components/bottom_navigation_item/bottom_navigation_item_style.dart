import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';
import 'package:impaktfull_ui/src/util/extension/text_style_extension.dart';

class ImpaktfullUiBottomNavigationItemTheme extends ImpaktfullUiComponentTheme {
  final ImpaktfullUiBottomNavigationItemColorTheme colors;
  final ImpaktfullUiBottomNavigationItemTextStyleTheme textStyles;
  final ImpaktfullUiBottomNavigationItemDimensTheme dimens;
  final ImpaktfullUiBottomNavigationItemAssetsTheme assets;

  const ImpaktfullUiBottomNavigationItemTheme({
    required this.colors,
    required this.textStyles,
    required this.dimens,
    required this.assets,
  });

  ImpaktfullUiBottomNavigationItemTheme copyWith({
    ImpaktfullUiBottomNavigationItemAssetsTheme? assets,
    ImpaktfullUiBottomNavigationItemColorTheme? colors,
    ImpaktfullUiBottomNavigationItemDimensTheme? dimens,
    ImpaktfullUiBottomNavigationItemTextStyleTheme? textStyles,
  }) =>
      ImpaktfullUiBottomNavigationItemTheme(
        assets: assets ?? this.assets,
        colors: colors ?? this.colors,
        dimens: dimens ?? this.dimens,
        textStyles: textStyles ?? this.textStyles,
      );

  static ImpaktfullUiBottomNavigationItemTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.bottomNavigationItem;

  static ImpaktfullUiBottomNavigationItemTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiBottomNavigationItemTheme(
        assets: const ImpaktfullUiBottomNavigationItemAssetsTheme(),
        colors: ImpaktfullUiBottomNavigationItemColorTheme(
          active: colors.accent,
          inactive: colors.tertiary,
          badgeActive: colors.tertiary,
          badgeInActive: colors.accent,
          selectedPill: colors.accent.withValues(alpha: 0.14),
        ),
        dimens: ImpaktfullUiBottomNavigationItemDimensTheme(
          pillBorderRadius: dimens.borderRadiusCircle,
        ),
        textStyles: ImpaktfullUiBottomNavigationItemTextStyleTheme(
          activeLabel: textStyles.onCardAccent.text.small.bold,
          inActiveLabel: textStyles.onCardTertiary.text.small.bold,
        ),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBottomNavigationItemTheme &&
          colors == other.colors &&
          textStyles == other.textStyles &&
          dimens == other.dimens &&
          assets == other.assets;

  @override
  int get hashCode => Object.hash(colors, textStyles, dimens, assets);
}

class ImpaktfullUiBottomNavigationItemColorTheme {
  final Color active;
  final Color inactive;
  final Color? badgeActive;
  final Color? badgeInActive;

  /// The pill behind the selected item of a floating bar. Without it, the
  /// selected item has no pill.
  final Color? selectedPill;

  /// The indicator behind the icon of the selected item of a classic bar
  /// (the pill of a Material 3 navigation bar). Without it (the default),
  /// there is no indicator.
  final Color? indicator;

  const ImpaktfullUiBottomNavigationItemColorTheme({
    required this.active,
    required this.inactive,
    required this.badgeActive,
    required this.badgeInActive,
    this.indicator,
    this.selectedPill,
  });

  ImpaktfullUiBottomNavigationItemColorTheme copyWith({
    Color? active,
    Color? badgeActive,
    Color? badgeInActive,
    Color? inactive,
    Color? indicator,
    Color? selectedPill,
  }) =>
      ImpaktfullUiBottomNavigationItemColorTheme(
        active: active ?? this.active,
        badgeActive: badgeActive ?? this.badgeActive,
        badgeInActive: badgeInActive ?? this.badgeInActive,
        inactive: inactive ?? this.inactive,
        indicator: indicator ?? this.indicator,
        selectedPill: selectedPill ?? this.selectedPill,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBottomNavigationItemColorTheme &&
          active == other.active &&
          inactive == other.inactive &&
          badgeActive == other.badgeActive &&
          badgeInActive == other.badgeInActive &&
          indicator == other.indicator &&
          selectedPill == other.selectedPill;

  @override
  int get hashCode => Object.hash(
        active,
        inactive,
        badgeActive,
        badgeInActive,
        indicator,
        selectedPill,
      );
}

class ImpaktfullUiBottomNavigationItemTextStyleTheme {
  final TextStyle inActiveLabel;
  final TextStyle activeLabel;

  const ImpaktfullUiBottomNavigationItemTextStyleTheme({
    required this.activeLabel,
    required this.inActiveLabel,
  });

  ImpaktfullUiBottomNavigationItemTextStyleTheme copyWith({
    TextStyle? activeLabel,
    TextStyle? inActiveLabel,
  }) =>
      ImpaktfullUiBottomNavigationItemTextStyleTheme(
        activeLabel: activeLabel ?? this.activeLabel,
        inActiveLabel: inActiveLabel ?? this.inActiveLabel,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBottomNavigationItemTextStyleTheme &&
          inActiveLabel == other.inActiveLabel &&
          activeLabel == other.activeLabel;

  @override
  int get hashCode => Object.hash(inActiveLabel, activeLabel);
}

class ImpaktfullUiBottomNavigationItemDimensTheme {
  /// The padding around the icon and the title of the item.
  final EdgeInsetsGeometry padding;

  /// The padding around the icon of an item without a title.
  final EdgeInsetsGeometry paddingWithoutTitle;

  /// The padding around the icon and the title of an item of a floating bar,
  /// inside its pill. The item fills the height of the capsule.
  final EdgeInsetsGeometry floatingPadding;

  /// The corners of the pill behind the selected item of a floating bar.
  final BorderRadiusGeometry pillBorderRadius;

  /// The size of the indicator behind the icon of the selected item of a
  /// classic bar (when `colors.indicator` is set).
  final Size indicatorSize;

  /// The corners of the indicator of a classic bar.
  final BorderRadiusGeometry indicatorBorderRadius;

  const ImpaktfullUiBottomNavigationItemDimensTheme({
    this.padding = const EdgeInsets.symmetric(vertical: 8),
    this.paddingWithoutTitle = const EdgeInsets.symmetric(vertical: 12),
    this.floatingPadding = const EdgeInsets.symmetric(horizontal: 4),
    this.pillBorderRadius = const BorderRadius.all(
      Radius.circular(ImpaktfullUiDimensTheme.borderRadiusCircleMax),
    ),
    this.indicatorSize = const Size(64, 32),
    this.indicatorBorderRadius = const BorderRadius.all(Radius.circular(16)),
  });

  ImpaktfullUiBottomNavigationItemDimensTheme copyWith({
    EdgeInsetsGeometry? floatingPadding,
    BorderRadiusGeometry? indicatorBorderRadius,
    Size? indicatorSize,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? paddingWithoutTitle,
    BorderRadiusGeometry? pillBorderRadius,
  }) =>
      ImpaktfullUiBottomNavigationItemDimensTheme(
        floatingPadding: floatingPadding ?? this.floatingPadding,
        indicatorBorderRadius:
            indicatorBorderRadius ?? this.indicatorBorderRadius,
        indicatorSize: indicatorSize ?? this.indicatorSize,
        padding: padding ?? this.padding,
        paddingWithoutTitle: paddingWithoutTitle ?? this.paddingWithoutTitle,
        pillBorderRadius: pillBorderRadius ?? this.pillBorderRadius,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBottomNavigationItemDimensTheme &&
          floatingPadding == other.floatingPadding &&
          indicatorBorderRadius == other.indicatorBorderRadius &&
          indicatorSize == other.indicatorSize &&
          padding == other.padding &&
          paddingWithoutTitle == other.paddingWithoutTitle &&
          pillBorderRadius == other.pillBorderRadius;

  @override
  int get hashCode => Object.hash(
        floatingPadding,
        indicatorBorderRadius,
        indicatorSize,
        padding,
        paddingWithoutTitle,
        pillBorderRadius,
      );
}

class ImpaktfullUiBottomNavigationItemAssetsTheme {
  const ImpaktfullUiBottomNavigationItemAssetsTheme();

  ImpaktfullUiBottomNavigationItemAssetsTheme copyWith() =>
      const ImpaktfullUiBottomNavigationItemAssetsTheme();

  @override
  bool operator ==(Object other) =>
      other is ImpaktfullUiBottomNavigationItemAssetsTheme;

  @override
  int get hashCode => runtimeType.hashCode;
}
