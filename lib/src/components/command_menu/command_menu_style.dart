import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/components/overlay_transition/overlay_transition_style.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';

class ImpaktfullUiCommandMenuTheme extends ImpaktfullUiComponentTheme {
  final ImpaktfullUiCommandMenuAssetsTheme assets;
  final ImpaktfullUiCommandMenuColorTheme colors;
  final ImpaktfullUiCommandMenuDimensTheme dimens;
  final ImpaktfullUiCommandMenuTextStyleTheme textStyles;
  final ImpaktfullUiCommandMenuDurationsTheme durations;

  /// How the window enters: it fades in while it grows and moves down a
  /// little. The duration is [durations].
  final ImpaktfullUiOverlayTransitionTheme transition;

  const ImpaktfullUiCommandMenuTheme({
    required this.assets,
    required this.colors,
    required this.dimens,
    required this.textStyles,
    this.durations = const ImpaktfullUiCommandMenuDurationsTheme(),
    this.transition = const ImpaktfullUiOverlayTransitionTheme(
      scale: 0.97,
      offset: Offset(0, -8),
    ),
  });

  ImpaktfullUiCommandMenuTheme copyWith({
    ImpaktfullUiCommandMenuAssetsTheme? assets,
    ImpaktfullUiCommandMenuColorTheme? colors,
    ImpaktfullUiCommandMenuDimensTheme? dimens,
    ImpaktfullUiCommandMenuDurationsTheme? durations,
    ImpaktfullUiCommandMenuTextStyleTheme? textStyles,
    ImpaktfullUiOverlayTransitionTheme? transition,
  }) =>
      ImpaktfullUiCommandMenuTheme(
        assets: assets ?? this.assets,
        colors: colors ?? this.colors,
        dimens: dimens ?? this.dimens,
        durations: durations ?? this.durations,
        textStyles: textStyles ?? this.textStyles,
        transition: transition ?? this.transition,
      );

  static ImpaktfullUiCommandMenuTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.commandMenu;

  static ImpaktfullUiCommandMenuTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiCommandMenuTheme(
        assets: const ImpaktfullUiCommandMenuAssetsTheme(),
        colors: const ImpaktfullUiCommandMenuColorTheme(),
        dimens: ImpaktfullUiCommandMenuDimensTheme(
          windowBorderRadius: dimens.borderRadiusLarge,
        ),
        textStyles: const ImpaktfullUiCommandMenuTextStyleTheme(),
        durations: const ImpaktfullUiCommandMenuDurationsTheme(),
        transition: const ImpaktfullUiOverlayTransitionTheme(
          scale: 0.97,
          offset: Offset(0, -8),
        ),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiCommandMenuTheme &&
          assets == other.assets &&
          colors == other.colors &&
          dimens == other.dimens &&
          textStyles == other.textStyles &&
          durations == other.durations &&
          transition == other.transition;

  @override
  int get hashCode =>
      Object.hash(assets, colors, dimens, textStyles, durations, transition);
}

class ImpaktfullUiCommandMenuDurationsTheme {
  /// How long the window takes to appear. It disappears at once.
  final Duration transition;

  const ImpaktfullUiCommandMenuDurationsTheme({
    this.transition = const Duration(milliseconds: 200),
  });

  ImpaktfullUiCommandMenuDurationsTheme copyWith({
    Duration? transition,
  }) =>
      ImpaktfullUiCommandMenuDurationsTheme(
        transition: transition ?? this.transition,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiCommandMenuDurationsTheme &&
          transition == other.transition;

  @override
  int get hashCode => transition.hashCode;
}

class ImpaktfullUiCommandMenuAssetsTheme {
  const ImpaktfullUiCommandMenuAssetsTheme();

  ImpaktfullUiCommandMenuAssetsTheme copyWith() =>
      const ImpaktfullUiCommandMenuAssetsTheme();

  @override
  bool operator ==(Object other) => other is ImpaktfullUiCommandMenuAssetsTheme;

  @override
  int get hashCode => runtimeType.hashCode;
}

class ImpaktfullUiCommandMenuColorTheme {
  const ImpaktfullUiCommandMenuColorTheme();

  ImpaktfullUiCommandMenuColorTheme copyWith() =>
      const ImpaktfullUiCommandMenuColorTheme();

  @override
  bool operator ==(Object other) => other is ImpaktfullUiCommandMenuColorTheme;

  @override
  int get hashCode => runtimeType.hashCode;
}

class ImpaktfullUiCommandMenuDimensTheme {
  final BorderRadiusGeometry windowBorderRadius;

  /// The space between the parts of a result.
  final double spacing;

  /// The maximum height of the results.
  final double maxHeight;

  const ImpaktfullUiCommandMenuDimensTheme({
    required this.windowBorderRadius,
    this.spacing = 8,
    this.maxHeight = 200,
  });

  ImpaktfullUiCommandMenuDimensTheme copyWith({
    double? maxHeight,
    double? spacing,
    BorderRadiusGeometry? windowBorderRadius,
  }) =>
      ImpaktfullUiCommandMenuDimensTheme(
        maxHeight: maxHeight ?? this.maxHeight,
        spacing: spacing ?? this.spacing,
        windowBorderRadius: windowBorderRadius ?? this.windowBorderRadius,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiCommandMenuDimensTheme &&
          windowBorderRadius == other.windowBorderRadius &&
          spacing == other.spacing &&
          maxHeight == other.maxHeight;

  @override
  int get hashCode => Object.hash(windowBorderRadius, spacing, maxHeight);
}

class ImpaktfullUiCommandMenuTextStyleTheme {
  const ImpaktfullUiCommandMenuTextStyleTheme();

  ImpaktfullUiCommandMenuTextStyleTheme copyWith() =>
      const ImpaktfullUiCommandMenuTextStyleTheme();

  @override
  bool operator ==(Object other) =>
      other is ImpaktfullUiCommandMenuTextStyleTheme;

  @override
  int get hashCode => runtimeType.hashCode;
}
