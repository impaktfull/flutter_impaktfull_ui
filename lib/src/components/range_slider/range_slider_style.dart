import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';

/// The theme of an `ImpaktfullUiRangeSlider`. Its defaults are the ones of
/// the `ImpaktfullUiSliderTheme`, so a range slider looks like a slider with
/// a second thumb.
class ImpaktfullUiRangeSliderTheme extends ImpaktfullUiComponentTheme {
  final ImpaktfullUiRangeSliderAssetsTheme assets;
  final ImpaktfullUiRangeSliderColorTheme colors;
  final ImpaktfullUiRangeSliderDimensTheme dimens;
  final ImpaktfullUiRangeSliderShadowsTheme shadows;
  final ImpaktfullUiRangeSliderTextStyleTheme textStyles;

  const ImpaktfullUiRangeSliderTheme({
    required this.assets,
    required this.colors,
    required this.dimens,
    required this.shadows,
    required this.textStyles,
  });

  /// The look of a range slider in an [ImpaktfullUiComponentsTheme] that is
  /// created without a `rangeSlider`: the colors of the light impaktfull
  /// theme. It does not depend on the base tokens of the theme, [getDefault]
  /// does.
  static const fallback = ImpaktfullUiRangeSliderTheme(
    assets: ImpaktfullUiRangeSliderAssetsTheme(),
    colors: ImpaktfullUiRangeSliderColorTheme(
      activeTrack: Color(0xFF7D64F2),
      thumb: Color(0xFF7D64F2),
      thumbBorder: Color(0x339E9E9E),
      track: Color(0xFFFFFFFF),
      trackBorder: Color(0x339E9E9E),
    ),
    dimens: ImpaktfullUiRangeSliderDimensTheme(),
    shadows: ImpaktfullUiRangeSliderShadowsTheme(),
    textStyles: ImpaktfullUiRangeSliderTextStyleTheme(),
  );

  ImpaktfullUiRangeSliderTheme copyWith({
    ImpaktfullUiRangeSliderAssetsTheme? assets,
    ImpaktfullUiRangeSliderColorTheme? colors,
    ImpaktfullUiRangeSliderDimensTheme? dimens,
    ImpaktfullUiRangeSliderShadowsTheme? shadows,
    ImpaktfullUiRangeSliderTextStyleTheme? textStyles,
  }) =>
      ImpaktfullUiRangeSliderTheme(
        assets: assets ?? this.assets,
        colors: colors ?? this.colors,
        dimens: dimens ?? this.dimens,
        shadows: shadows ?? this.shadows,
        textStyles: textStyles ?? this.textStyles,
      );

  static ImpaktfullUiRangeSliderTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.rangeSlider;

  /// The tokens of `ImpaktfullUiSliderTheme.getDefault`: an accent track
  /// between two accent thumbs on a card track.
  static ImpaktfullUiRangeSliderTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiRangeSliderTheme(
        assets: const ImpaktfullUiRangeSliderAssetsTheme(),
        colors: ImpaktfullUiRangeSliderColorTheme(
          activeTrack: colors.accent,
          thumb: colors.accent,
          thumbBorder: colors.border,
          track: colors.card,
          trackBorder: colors.border,
        ),
        dimens: ImpaktfullUiRangeSliderDimensTheme(
          thumbBorderRadius: dimens.borderRadiusExtraSmall,
          trackBorderRadius: dimens.borderRadiusSmall,
        ),
        shadows: ImpaktfullUiRangeSliderShadowsTheme(
          thumb: shadows.small,
        ),
        textStyles: const ImpaktfullUiRangeSliderTextStyleTheme(),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiRangeSliderTheme &&
          assets == other.assets &&
          colors == other.colors &&
          dimens == other.dimens &&
          shadows == other.shadows &&
          textStyles == other.textStyles;

  @override
  int get hashCode => Object.hash(assets, colors, dimens, shadows, textStyles);
}

/// A range slider has no assets.
class ImpaktfullUiRangeSliderAssetsTheme {
  const ImpaktfullUiRangeSliderAssetsTheme();

  ImpaktfullUiRangeSliderAssetsTheme copyWith() =>
      const ImpaktfullUiRangeSliderAssetsTheme();

  @override
  bool operator ==(Object other) => other is ImpaktfullUiRangeSliderAssetsTheme;

  @override
  int get hashCode => runtimeType.hashCode;
}

class ImpaktfullUiRangeSliderColorTheme {
  /// The part of the track between the two thumbs.
  final Color activeTrack;

  /// The two thumbs.
  final Color thumb;

  /// The border around a thumb.
  final Color thumbBorder;

  /// The track outside of the range.
  final Color track;

  /// The border around the track.
  final Color trackBorder;

  const ImpaktfullUiRangeSliderColorTheme({
    required this.activeTrack,
    required this.thumb,
    required this.thumbBorder,
    required this.track,
    required this.trackBorder,
  });

  ImpaktfullUiRangeSliderColorTheme copyWith({
    Color? activeTrack,
    Color? thumb,
    Color? thumbBorder,
    Color? track,
    Color? trackBorder,
  }) =>
      ImpaktfullUiRangeSliderColorTheme(
        activeTrack: activeTrack ?? this.activeTrack,
        thumb: thumb ?? this.thumb,
        thumbBorder: thumbBorder ?? this.thumbBorder,
        track: track ?? this.track,
        trackBorder: trackBorder ?? this.trackBorder,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiRangeSliderColorTheme &&
          activeTrack == other.activeTrack &&
          thumb == other.thumb &&
          thumbBorder == other.thumbBorder &&
          track == other.track &&
          trackBorder == other.trackBorder;

  @override
  int get hashCode =>
      Object.hash(activeTrack, thumb, thumbBorder, track, trackBorder);
}

class ImpaktfullUiRangeSliderDimensTheme {
  /// The opacity of a range slider without an `onChanged`.
  final double disabledOpacity;

  /// The height of the range slider, the area a pointer can grab it in.
  final double height;

  /// The radius of a thumb.
  final BorderRadiusGeometry thumbBorderRadius;

  /// The width of the border around a thumb.
  final double thumbBorderWidth;

  /// The width and the height of a thumb.
  final double thumbSize;

  /// The radius of the track.
  final BorderRadiusGeometry trackBorderRadius;

  /// The width of the border around the track and around the part of it
  /// between the thumbs.
  final double trackBorderWidth;

  /// The thickness of the track.
  final double trackHeight;

  const ImpaktfullUiRangeSliderDimensTheme({
    this.disabledOpacity = 0.5,
    this.height = 48,
    this.thumbBorderRadius = const BorderRadius.all(Radius.circular(4)),
    this.thumbBorderWidth = 1,
    this.thumbSize = 16,
    this.trackBorderRadius = const BorderRadius.all(Radius.circular(6)),
    this.trackBorderWidth = 1,
    this.trackHeight = 4,
  });

  ImpaktfullUiRangeSliderDimensTheme copyWith({
    double? disabledOpacity,
    double? height,
    BorderRadiusGeometry? thumbBorderRadius,
    double? thumbBorderWidth,
    double? thumbSize,
    BorderRadiusGeometry? trackBorderRadius,
    double? trackBorderWidth,
    double? trackHeight,
  }) =>
      ImpaktfullUiRangeSliderDimensTheme(
        disabledOpacity: disabledOpacity ?? this.disabledOpacity,
        height: height ?? this.height,
        thumbBorderRadius: thumbBorderRadius ?? this.thumbBorderRadius,
        thumbBorderWidth: thumbBorderWidth ?? this.thumbBorderWidth,
        thumbSize: thumbSize ?? this.thumbSize,
        trackBorderRadius: trackBorderRadius ?? this.trackBorderRadius,
        trackBorderWidth: trackBorderWidth ?? this.trackBorderWidth,
        trackHeight: trackHeight ?? this.trackHeight,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiRangeSliderDimensTheme &&
          disabledOpacity == other.disabledOpacity &&
          height == other.height &&
          thumbBorderRadius == other.thumbBorderRadius &&
          thumbBorderWidth == other.thumbBorderWidth &&
          thumbSize == other.thumbSize &&
          trackBorderRadius == other.trackBorderRadius &&
          trackBorderWidth == other.trackBorderWidth &&
          trackHeight == other.trackHeight;

  @override
  int get hashCode => Object.hash(
        disabledOpacity,
        height,
        thumbBorderRadius,
        thumbBorderWidth,
        thumbSize,
        trackBorderRadius,
        trackBorderWidth,
        trackHeight,
      );
}

class ImpaktfullUiRangeSliderShadowsTheme {
  /// The shadow of a thumb.
  final List<BoxShadow> thumb;

  const ImpaktfullUiRangeSliderShadowsTheme({
    this.thumb = const [],
  });

  ImpaktfullUiRangeSliderShadowsTheme copyWith({
    List<BoxShadow>? thumb,
  }) =>
      ImpaktfullUiRangeSliderShadowsTheme(
        thumb: thumb ?? this.thumb,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiRangeSliderShadowsTheme &&
          listEquals(thumb, other.thumb);

  @override
  int get hashCode => Object.hashAll(thumb);
}

/// A range slider has no texts.
class ImpaktfullUiRangeSliderTextStyleTheme {
  const ImpaktfullUiRangeSliderTextStyleTheme();

  ImpaktfullUiRangeSliderTextStyleTheme copyWith() =>
      const ImpaktfullUiRangeSliderTextStyleTheme();

  @override
  bool operator ==(Object other) =>
      other is ImpaktfullUiRangeSliderTextStyleTheme;

  @override
  int get hashCode => runtimeType.hashCode;
}
