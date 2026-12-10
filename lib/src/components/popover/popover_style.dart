import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';

class ImpaktfullUiPopoverTheme extends ImpaktfullUiComponentTheme {
  final ImpaktfullUiPopoverColorTheme colors;
  final ImpaktfullUiPopoverDimensTheme dimens;
  final ImpaktfullUiPopoverDurationsTheme durations;
  final ImpaktfullUiPopoverShadowsTheme shadows;

  const ImpaktfullUiPopoverTheme({
    required this.colors,
    required this.dimens,
    required this.durations,
    required this.shadows,
  });

  ImpaktfullUiPopoverTheme copyWith({
    ImpaktfullUiPopoverColorTheme? colors,
    ImpaktfullUiPopoverDimensTheme? dimens,
    ImpaktfullUiPopoverDurationsTheme? durations,
    ImpaktfullUiPopoverShadowsTheme? shadows,
  }) =>
      ImpaktfullUiPopoverTheme(
        colors: colors ?? this.colors,
        dimens: dimens ?? this.dimens,
        durations: durations ?? this.durations,
        shadows: shadows ?? this.shadows,
      );

  static ImpaktfullUiPopoverTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.popover;

  static ImpaktfullUiPopoverTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiPopoverTheme(
        colors: ImpaktfullUiPopoverColorTheme(
          background: colors.card,
          border: colors.border,
        ),
        dimens: ImpaktfullUiPopoverDimensTheme(
          borderRadius: dimens.borderRadius,
          padding: EdgeInsets.all(dimens.spacing.large),
          spacing: dimens.spacing.extraSmall,
          windowMargin: dimens.spacing.small,
        ),
        durations: ImpaktfullUiPopoverDurationsTheme(
          overlay: durations.short,
        ),
        shadows: ImpaktfullUiPopoverShadowsTheme(
          popover: shadows.large,
        ),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiPopoverTheme &&
          colors == other.colors &&
          dimens == other.dimens &&
          durations == other.durations &&
          shadows == other.shadows;

  @override
  int get hashCode => Object.hash(colors, dimens, durations, shadows);
}

class ImpaktfullUiPopoverColorTheme {
  /// The background of the popover.
  final Color background;

  /// The color of the border around the popover, or null for no border.
  final Color? border;

  const ImpaktfullUiPopoverColorTheme({
    required this.background,
    required this.border,
  });

  ImpaktfullUiPopoverColorTheme copyWith({
    Color? background,
    Color? border,
  }) =>
      ImpaktfullUiPopoverColorTheme(
        background: background ?? this.background,
        border: border ?? this.border,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiPopoverColorTheme &&
          background == other.background &&
          border == other.border;

  @override
  int get hashCode => Object.hash(background, border);
}

class ImpaktfullUiPopoverDimensTheme {
  /// The corners of the popover.
  final BorderRadiusGeometry borderRadius;

  /// The width of the border, drawn outside of the popover.
  final double borderWidth;

  /// The largest width of the popover: its content is laid out in at most
  /// this width (and never wider than the window).
  final double maxWidth;

  /// The space between the border of the popover and its content.
  final EdgeInsetsGeometry padding;

  /// The space between the target and the popover.
  final double spacing;

  /// The space the popover keeps between itself and the edge of the window.
  final double windowMargin;

  const ImpaktfullUiPopoverDimensTheme({
    required this.borderRadius,
    this.borderWidth = 1,
    this.maxWidth = 360,
    this.padding = const EdgeInsets.all(16),
    this.spacing = 4,
    this.windowMargin = 8,
  });

  ImpaktfullUiPopoverDimensTheme copyWith({
    BorderRadiusGeometry? borderRadius,
    double? borderWidth,
    double? maxWidth,
    EdgeInsetsGeometry? padding,
    double? spacing,
    double? windowMargin,
  }) =>
      ImpaktfullUiPopoverDimensTheme(
        borderRadius: borderRadius ?? this.borderRadius,
        borderWidth: borderWidth ?? this.borderWidth,
        maxWidth: maxWidth ?? this.maxWidth,
        padding: padding ?? this.padding,
        spacing: spacing ?? this.spacing,
        windowMargin: windowMargin ?? this.windowMargin,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiPopoverDimensTheme &&
          borderRadius == other.borderRadius &&
          borderWidth == other.borderWidth &&
          maxWidth == other.maxWidth &&
          padding == other.padding &&
          spacing == other.spacing &&
          windowMargin == other.windowMargin;

  @override
  int get hashCode => Object.hash(
        borderRadius,
        borderWidth,
        maxWidth,
        padding,
        spacing,
        windowMargin,
      );
}

class ImpaktfullUiPopoverDurationsTheme {
  /// How long the popover takes to open and to close. It is zero when the
  /// user asked to reduce motion.
  final Duration overlay;

  const ImpaktfullUiPopoverDurationsTheme({
    this.overlay = const Duration(milliseconds: 150),
  });

  ImpaktfullUiPopoverDurationsTheme copyWith({
    Duration? overlay,
  }) =>
      ImpaktfullUiPopoverDurationsTheme(
        overlay: overlay ?? this.overlay,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiPopoverDurationsTheme && overlay == other.overlay;

  @override
  int get hashCode => overlay.hashCode;
}

class ImpaktfullUiPopoverShadowsTheme {
  /// The shadow of the popover.
  final List<BoxShadow> popover;

  const ImpaktfullUiPopoverShadowsTheme({
    required this.popover,
  });

  ImpaktfullUiPopoverShadowsTheme copyWith({
    List<BoxShadow>? popover,
  }) =>
      ImpaktfullUiPopoverShadowsTheme(
        popover: popover ?? this.popover,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiPopoverShadowsTheme &&
          listEquals(popover, other.popover);

  @override
  int get hashCode => Object.hashAll(popover);
}
