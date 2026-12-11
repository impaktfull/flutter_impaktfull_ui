import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/bottom_navigation/floating_bottom_navigation_style.dart';
import 'package:impaktfull_ui/src/models/asset.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';

class ImpaktfullUiBottomNavigationTheme extends ImpaktfullUiComponentTheme {
  final ImpaktfullUiBottomNavigationAssetsTheme assets;
  final ImpaktfullUiBottomNavigationColorTheme colors;
  final ImpaktfullUiBottomNavigationDimensTheme dimens;
  final ImpaktfullUiBottomNavigationTextStyleTheme textStyles;
  final ImpaktfullUiBottomNavigationShadowsTheme shadows;

  const ImpaktfullUiBottomNavigationTheme({
    required this.assets,
    required this.colors,
    required this.dimens,
    required this.textStyles,
    required this.shadows,
  });

  ImpaktfullUiBottomNavigationTheme copyWith({
    ImpaktfullUiBottomNavigationAssetsTheme? assets,
    ImpaktfullUiBottomNavigationColorTheme? colors,
    ImpaktfullUiBottomNavigationDimensTheme? dimens,
    ImpaktfullUiBottomNavigationShadowsTheme? shadows,
    ImpaktfullUiBottomNavigationTextStyleTheme? textStyles,
  }) =>
      ImpaktfullUiBottomNavigationTheme(
        assets: assets ?? this.assets,
        colors: colors ?? this.colors,
        dimens: dimens ?? this.dimens,
        shadows: shadows ?? this.shadows,
        textStyles: textStyles ?? this.textStyles,
      );

  static ImpaktfullUiBottomNavigationTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.bottomNavigation;

  static ImpaktfullUiBottomNavigationTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiBottomNavigationTheme(
        assets: ImpaktfullUiBottomNavigationAssetsTheme(
          action: assets.icons.add,
        ),
        colors: ImpaktfullUiBottomNavigationColorTheme(
          background: colors.card,
          actionBackground: colors.accent,
          actionIcon: colors.textOnAccent,
        ),
        dimens: const ImpaktfullUiBottomNavigationDimensTheme(),
        textStyles: const ImpaktfullUiBottomNavigationTextStyleTheme(),
        shadows: ImpaktfullUiBottomNavigationShadowsTheme(
          background: shadows.medium,
          action: shadows.small,
        ),
      );

  /// The bottom navigation theme for the platform of [context]: [floating]
  /// on a platform of [floatingPlatforms] (by default only iOS), [classic]
  /// on every other platform. Pass it as the `theme` of one bar, or use it
  /// where the app builds its theme below an `ImpaktfullUiApp`.
  ///
  /// The platform is resolved in this order:
  ///
  /// 1. the target platform of the Material theme of [context]
  ///    (`Theme.of(context).platform`), so a `platform` set on the
  ///    `ThemeData` of the app wins, e.g. an Android look on an iOS device;
  /// 2. without one, the platform the app runs on (`defaultTargetPlatform`,
  ///    which also follows `debugDefaultTargetPlatformOverride`).
  ///
  /// [classic] defaults to `components.bottomNavigation` of the app (its
  /// classic tokens when the app already has a floating theme). [floating]
  /// defaults to the floating theme of the app, or
  /// `ImpaktfullUiFloatingBottomNavigationTheme.fromTheme` of the theme of
  /// the app.
  ///
  /// ```dart
  /// ImpaktfullUiBottomNavigation(
  ///   theme: ImpaktfullUiBottomNavigationTheme.adaptive(context),
  ///   items: items,
  /// )
  /// ```
  static ImpaktfullUiBottomNavigationTheme adaptive(
    BuildContext context, {
    ImpaktfullUiBottomNavigationTheme? classic,
    ImpaktfullUiFloatingBottomNavigationTheme? floating,
    Set<TargetPlatform> floatingPlatforms = const {TargetPlatform.iOS},
  }) {
    final platform = Theme.of(context).platform;
    final theme = ImpaktfullUiTheme.of(context);
    final current = theme.components.bottomNavigation;
    if (floatingPlatforms.contains(platform)) {
      if (floating != null) return floating;
      if (current is ImpaktfullUiFloatingBottomNavigationTheme) return current;
      return ImpaktfullUiFloatingBottomNavigationTheme.fromTheme(theme);
    }
    if (classic != null) return classic;
    if (current is! ImpaktfullUiFloatingBottomNavigationTheme) return current;
    return ImpaktfullUiBottomNavigationTheme(
      assets: current.assets,
      colors: current.colors,
      dimens: current.dimens,
      textStyles: current.textStyles,
      shadows: current.shadows,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBottomNavigationTheme &&
          // A subclass (a floating bar) is never equal to the classic bar.
          other.runtimeType == runtimeType &&
          assets == other.assets &&
          colors == other.colors &&
          dimens == other.dimens &&
          textStyles == other.textStyles &&
          shadows == other.shadows;

  @override
  int get hashCode =>
      Object.hash(runtimeType, assets, colors, dimens, textStyles, shadows);
}

class ImpaktfullUiBottomNavigationAssetsTheme {
  /// The icon of the action button when the bar is not given an
  /// `actionAsset`. Without both, the bar uses `assets.icons.add` of the
  /// theme.
  final ImpaktfullUiAsset? action;

  const ImpaktfullUiBottomNavigationAssetsTheme({
    this.action,
  });

  ImpaktfullUiBottomNavigationAssetsTheme copyWith({
    ImpaktfullUiAsset? action,
  }) =>
      ImpaktfullUiBottomNavigationAssetsTheme(
        action: action ?? this.action,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBottomNavigationAssetsTheme &&
          action == other.action;

  @override
  int get hashCode => action.hashCode;
}

class ImpaktfullUiBottomNavigationColorTheme {
  /// The background of the classic bar.
  final Color background;

  /// The line on top of the classic bar. Without it, there is no line.
  final Color? border;

  /// The background of the action button. Defaults to the accent colour of
  /// the theme.
  final Color? actionBackground;

  /// The icon of the action button. Defaults to `textOnAccent` of the theme.
  final Color? actionIcon;

  const ImpaktfullUiBottomNavigationColorTheme({
    required this.background,
    this.actionBackground,
    this.actionIcon,
    this.border,
  });

  ImpaktfullUiBottomNavigationColorTheme copyWith({
    Color? actionBackground,
    Color? actionIcon,
    Color? background,
    Color? border,
  }) =>
      ImpaktfullUiBottomNavigationColorTheme(
        actionBackground: actionBackground ?? this.actionBackground,
        actionIcon: actionIcon ?? this.actionIcon,
        background: background ?? this.background,
        border: border ?? this.border,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBottomNavigationColorTheme &&
          actionBackground == other.actionBackground &&
          actionIcon == other.actionIcon &&
          background == other.background &&
          border == other.border;

  @override
  int get hashCode => Object.hash(
        actionBackground,
        actionIcon,
        background,
        border,
      );
}

class ImpaktfullUiBottomNavigationDimensTheme {
  /// The height of the classic bar, without the safe area. Without it, the
  /// items decide the height.
  final double? height;

  /// The width of the [ImpaktfullUiBottomNavigationColorTheme.border] line
  /// on top of the classic bar.
  final double borderWidth;

  /// The size of the round action button of the classic bar. On a floating
  /// bar the action button is as high as the capsule.
  final double actionSize;

  const ImpaktfullUiBottomNavigationDimensTheme({
    this.actionSize = 48,
    this.borderWidth = 1,
    this.height,
  });

  ImpaktfullUiBottomNavigationDimensTheme copyWith({
    double? actionSize,
    double? borderWidth,
    double? height,
  }) =>
      ImpaktfullUiBottomNavigationDimensTheme(
        actionSize: actionSize ?? this.actionSize,
        borderWidth: borderWidth ?? this.borderWidth,
        height: height ?? this.height,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBottomNavigationDimensTheme &&
          actionSize == other.actionSize &&
          borderWidth == other.borderWidth &&
          height == other.height;

  @override
  int get hashCode => Object.hash(actionSize, borderWidth, height);
}

class ImpaktfullUiBottomNavigationTextStyleTheme {
  const ImpaktfullUiBottomNavigationTextStyleTheme();

  ImpaktfullUiBottomNavigationTextStyleTheme copyWith() =>
      const ImpaktfullUiBottomNavigationTextStyleTheme();

  @override
  bool operator ==(Object other) =>
      other is ImpaktfullUiBottomNavigationTextStyleTheme;

  @override
  int get hashCode => runtimeType.hashCode;
}

class ImpaktfullUiBottomNavigationShadowsTheme {
  /// The shadow of the classic bar.
  final List<BoxShadow>? background;

  /// The shadow of the round action button of the classic bar. A floating
  /// bar gives its action button the shadow of the capsule.
  final List<BoxShadow>? action;

  const ImpaktfullUiBottomNavigationShadowsTheme({
    required this.background,
    this.action,
  });

  ImpaktfullUiBottomNavigationShadowsTheme copyWith({
    List<BoxShadow>? action,
    List<BoxShadow>? background,
  }) =>
      ImpaktfullUiBottomNavigationShadowsTheme(
        action: action ?? this.action,
        background: background ?? this.background,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBottomNavigationShadowsTheme &&
          listEquals(action, other.action) &&
          listEquals(background, other.background);

  @override
  int get hashCode => Object.hash(
        Object.hashAll(action ?? const []),
        Object.hashAll(background ?? const []),
      );
}
