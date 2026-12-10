import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/models/asset.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';
import 'package:impaktfull_ui/src/util/device_util/device_util.dart';

/// The button of an `ImpaktfullUiActionMenu`. Its menu uses the
/// `ImpaktfullUiMenuTheme`, like the menu of an `ImpaktfullUiContextMenu`.
class ImpaktfullUiActionMenuTheme extends ImpaktfullUiComponentTheme {
  final ImpaktfullUiActionMenuAssetsTheme assets;

  const ImpaktfullUiActionMenuTheme({
    required this.assets,
  });

  ImpaktfullUiActionMenuTheme copyWith({
    ImpaktfullUiActionMenuAssetsTheme? assets,
  }) =>
      ImpaktfullUiActionMenuTheme(
        assets: assets ?? this.assets,
      );

  static ImpaktfullUiActionMenuTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.actionMenu;

  static ImpaktfullUiActionMenuTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiActionMenuTheme(
        assets: ImpaktfullUiActionMenuAssetsTheme(
          // Like the "more" button of an ImpaktfullUiMetric: vertical dots on
          // Android, horizontal dots everywhere else.
          more: DeviceUtil.isAndroid()
              ? assets.icons.moreVertical
              : assets.icons.moreHorizontal,
        ),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiActionMenuTheme && assets == other.assets;

  @override
  int get hashCode => assets.hashCode;
}

class ImpaktfullUiActionMenuAssetsTheme {
  /// The icon of the default button.
  final ImpaktfullUiAsset more;

  const ImpaktfullUiActionMenuAssetsTheme({
    required this.more,
  });

  ImpaktfullUiActionMenuAssetsTheme copyWith({
    ImpaktfullUiAsset? more,
  }) =>
      ImpaktfullUiActionMenuAssetsTheme(
        more: more ?? this.more,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiActionMenuAssetsTheme && more == other.more;

  @override
  int get hashCode => more.hashCode;
}
