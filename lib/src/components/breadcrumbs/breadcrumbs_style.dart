import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/models/asset.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class ImpaktfullUiBreadcrumbsTheme extends ImpaktfullUiComponentTheme {
  final ImpaktfullUiBreadcrumbsAssetsTheme assets;
  final ImpaktfullUiBreadcrumbsColorTheme colors;
  final ImpaktfullUiBreadcrumbsDimensTheme dimens;
  final ImpaktfullUiBreadcrumbsTextStyleTheme textStyles;

  const ImpaktfullUiBreadcrumbsTheme({
    required this.assets,
    required this.colors,
    required this.dimens,
    required this.textStyles,
  });

  /// The look of breadcrumbs in an [ImpaktfullUiComponentsTheme] that is
  /// created without `breadcrumbs`: the colors of the light impaktfull
  /// theme. It does not depend on the base tokens of the theme, [getDefault]
  /// does.
  static const fallback = ImpaktfullUiBreadcrumbsTheme(
    assets: ImpaktfullUiBreadcrumbsAssetsTheme(
      more: ImpaktfullUiAsset.icon(PhosphorIcons.dotsThree),
      separator: ImpaktfullUiAsset.icon(PhosphorIcons.caretRight),
    ),
    colors: ImpaktfullUiBreadcrumbsColorTheme(
      current: Color(0xFF344054),
      separator: Color(0xFF98A2B3),
      text: Color(0xFF667085),
    ),
    dimens: ImpaktfullUiBreadcrumbsDimensTheme(),
    textStyles: ImpaktfullUiBreadcrumbsTextStyleTheme(
      current: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      item: TextStyle(fontSize: 14),
    ),
  );

  ImpaktfullUiBreadcrumbsTheme copyWith({
    ImpaktfullUiBreadcrumbsAssetsTheme? assets,
    ImpaktfullUiBreadcrumbsColorTheme? colors,
    ImpaktfullUiBreadcrumbsDimensTheme? dimens,
    ImpaktfullUiBreadcrumbsTextStyleTheme? textStyles,
  }) =>
      ImpaktfullUiBreadcrumbsTheme(
        assets: assets ?? this.assets,
        colors: colors ?? this.colors,
        dimens: dimens ?? this.dimens,
        textStyles: textStyles ?? this.textStyles,
      );

  static ImpaktfullUiBreadcrumbsTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.breadcrumbs;

  /// The pages of the path in the secondary text color with a chevron between
  /// them, and the current page in the text color.
  static ImpaktfullUiBreadcrumbsTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiBreadcrumbsTheme(
        assets: ImpaktfullUiBreadcrumbsAssetsTheme(
          more: assets.icons.moreHorizontal,
          separator: assets.icons.chevronRight,
        ),
        colors: ImpaktfullUiBreadcrumbsColorTheme(
          current: colors.text,
          separator: colors.textTertiary,
          text: colors.textSecondary,
        ),
        dimens: ImpaktfullUiBreadcrumbsDimensTheme(
          itemBorderRadius: dimens.borderRadiusExtraSmall,
        ),
        textStyles: ImpaktfullUiBreadcrumbsTextStyleTheme(
          current: textStyles.onCanvas.text.small
              .copyWith(fontWeight: FontWeight.w600),
          item: textStyles.onCanvasSecondary.text.small,
        ),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBreadcrumbsTheme &&
          assets == other.assets &&
          colors == other.colors &&
          dimens == other.dimens &&
          textStyles == other.textStyles;

  @override
  int get hashCode => Object.hash(assets, colors, dimens, textStyles);
}

class ImpaktfullUiBreadcrumbsAssetsTheme {
  /// The `…` that replaces the collapsed items.
  final ImpaktfullUiAsset more;

  /// The asset between two items. It is mirrored in a right-to-left layout.
  final ImpaktfullUiAsset separator;

  const ImpaktfullUiBreadcrumbsAssetsTheme({
    required this.more,
    required this.separator,
  });

  ImpaktfullUiBreadcrumbsAssetsTheme copyWith({
    ImpaktfullUiAsset? more,
    ImpaktfullUiAsset? separator,
  }) =>
      ImpaktfullUiBreadcrumbsAssetsTheme(
        more: more ?? this.more,
        separator: separator ?? this.separator,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBreadcrumbsAssetsTheme &&
          more == other.more &&
          separator == other.separator;

  @override
  int get hashCode => Object.hash(more, separator);
}

class ImpaktfullUiBreadcrumbsColorTheme {
  /// The title of the last item, the current page.
  final Color current;

  /// The separator between two items.
  final Color separator;

  /// The title, the leading asset and the `…` of the other items.
  final Color text;

  const ImpaktfullUiBreadcrumbsColorTheme({
    required this.current,
    required this.separator,
    required this.text,
  });

  ImpaktfullUiBreadcrumbsColorTheme copyWith({
    Color? current,
    Color? separator,
    Color? text,
  }) =>
      ImpaktfullUiBreadcrumbsColorTheme(
        current: current ?? this.current,
        separator: separator ?? this.separator,
        text: text ?? this.text,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBreadcrumbsColorTheme &&
          current == other.current &&
          separator == other.separator &&
          text == other.text;

  @override
  int get hashCode => Object.hash(current, separator, text);
}

class ImpaktfullUiBreadcrumbsDimensTheme {
  /// The size of the leading asset of an item and of the `…`.
  final double iconSize;

  /// The radius of the hover, press and focus feedback of an item.
  final BorderRadiusGeometry itemBorderRadius;

  /// The space around the title of an item, inside its feedback.
  final EdgeInsetsGeometry itemPadding;

  /// The space between the leading asset and the title of an item.
  final double leadingSpacing;

  /// The space between two lines, when the breadcrumbs do not fit on one.
  final double runSpacing;

  /// The size of the separator.
  final double separatorSize;

  /// The space between an item and a separator.
  final double spacing;

  const ImpaktfullUiBreadcrumbsDimensTheme({
    this.iconSize = 16,
    this.itemBorderRadius = const BorderRadius.all(Radius.circular(4)),
    this.itemPadding = const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
    this.leadingSpacing = 4,
    this.runSpacing = 4,
    this.separatorSize = 14,
    this.spacing = 4,
  });

  ImpaktfullUiBreadcrumbsDimensTheme copyWith({
    double? iconSize,
    BorderRadiusGeometry? itemBorderRadius,
    EdgeInsetsGeometry? itemPadding,
    double? leadingSpacing,
    double? runSpacing,
    double? separatorSize,
    double? spacing,
  }) =>
      ImpaktfullUiBreadcrumbsDimensTheme(
        iconSize: iconSize ?? this.iconSize,
        itemBorderRadius: itemBorderRadius ?? this.itemBorderRadius,
        itemPadding: itemPadding ?? this.itemPadding,
        leadingSpacing: leadingSpacing ?? this.leadingSpacing,
        runSpacing: runSpacing ?? this.runSpacing,
        separatorSize: separatorSize ?? this.separatorSize,
        spacing: spacing ?? this.spacing,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBreadcrumbsDimensTheme &&
          iconSize == other.iconSize &&
          itemBorderRadius == other.itemBorderRadius &&
          itemPadding == other.itemPadding &&
          leadingSpacing == other.leadingSpacing &&
          runSpacing == other.runSpacing &&
          separatorSize == other.separatorSize &&
          spacing == other.spacing;

  @override
  int get hashCode => Object.hash(
        iconSize,
        itemBorderRadius,
        itemPadding,
        leadingSpacing,
        runSpacing,
        separatorSize,
        spacing,
      );
}

class ImpaktfullUiBreadcrumbsTextStyleTheme {
  /// The title of the last item, the current page. Its color is
  /// `colors.current`.
  final TextStyle current;

  /// The title of the other items. Its color is `colors.text`.
  final TextStyle item;

  const ImpaktfullUiBreadcrumbsTextStyleTheme({
    required this.current,
    required this.item,
  });

  ImpaktfullUiBreadcrumbsTextStyleTheme copyWith({
    TextStyle? current,
    TextStyle? item,
  }) =>
      ImpaktfullUiBreadcrumbsTextStyleTheme(
        current: current ?? this.current,
        item: item ?? this.item,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiBreadcrumbsTextStyleTheme &&
          current == other.current &&
          item == other.item;

  @override
  int get hashCode => Object.hash(current, item);
}
