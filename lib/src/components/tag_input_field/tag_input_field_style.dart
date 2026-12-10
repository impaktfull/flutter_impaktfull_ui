import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/models/asset.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The theme of the tags and the suggestions of an
/// `ImpaktfullUiTagInputField`. The field around them is an
/// `ImpaktfullUiInputField` and follows the `ImpaktfullUiInputFieldTheme`.
class ImpaktfullUiTagInputFieldTheme extends ImpaktfullUiComponentTheme {
  final ImpaktfullUiTagInputFieldAssetsTheme assets;
  final ImpaktfullUiTagInputFieldColorTheme colors;
  final ImpaktfullUiTagInputFieldDimensTheme dimens;
  final ImpaktfullUiTagInputFieldTextStyleTheme textStyles;

  const ImpaktfullUiTagInputFieldTheme({
    required this.assets,
    required this.colors,
    required this.dimens,
    required this.textStyles,
  });

  /// The look of a tag input field in an [ImpaktfullUiComponentsTheme] that
  /// is created without a `tagInputField`: the colors of the light impaktfull
  /// theme. It does not depend on the base tokens of the theme, [getDefault]
  /// does.
  static const fallback = ImpaktfullUiTagInputFieldTheme(
    assets: ImpaktfullUiTagInputFieldAssetsTheme(
      remove: ImpaktfullUiAsset.icon(PhosphorIcons.x),
    ),
    colors: ImpaktfullUiTagInputFieldColorTheme(
      remove: Color(0xFF667085),
      suggestionsBackground: Color(0xFFFFFFFF),
      suggestionsBorder: Color(0x339E9E9E),
      tagBackground: Color(0xFFF9FAFB),
      tagBorder: Color(0x339E9E9E),
      tagText: Color(0xFF344054),
    ),
    dimens: ImpaktfullUiTagInputFieldDimensTheme(),
    textStyles: ImpaktfullUiTagInputFieldTextStyleTheme(
      suggestion: TextStyle(fontSize: 14),
      tag: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
    ),
  );

  ImpaktfullUiTagInputFieldTheme copyWith({
    ImpaktfullUiTagInputFieldAssetsTheme? assets,
    ImpaktfullUiTagInputFieldColorTheme? colors,
    ImpaktfullUiTagInputFieldDimensTheme? dimens,
    ImpaktfullUiTagInputFieldTextStyleTheme? textStyles,
  }) =>
      ImpaktfullUiTagInputFieldTheme(
        assets: assets ?? this.assets,
        colors: colors ?? this.colors,
        dimens: dimens ?? this.dimens,
        textStyles: textStyles ?? this.textStyles,
      );

  static ImpaktfullUiTagInputFieldTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.tagInputField;

  /// Tags on the canvas color with a hairline border, inside the input field,
  /// and the suggestions on a card below it.
  static ImpaktfullUiTagInputFieldTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiTagInputFieldTheme(
        assets: ImpaktfullUiTagInputFieldAssetsTheme(
          remove: assets.icons.close,
        ),
        colors: ImpaktfullUiTagInputFieldColorTheme(
          remove: colors.textTertiary,
          suggestionsBackground: colors.card,
          suggestionsBorder: colors.border,
          tagBackground: colors.canvas,
          tagBorder: colors.border,
          tagText: colors.text,
        ),
        dimens: ImpaktfullUiTagInputFieldDimensTheme(
          suggestionsBorderRadius: dimens.borderRadius,
          tagBorderRadius: dimens.borderRadiusSmall,
        ),
        textStyles: ImpaktfullUiTagInputFieldTextStyleTheme(
          suggestion: textStyles.onCard.text.small,
          tag: textStyles.onCard.text.extraSmall
              .copyWith(fontWeight: FontWeight.w500),
        ),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiTagInputFieldTheme &&
          assets == other.assets &&
          colors == other.colors &&
          dimens == other.dimens &&
          textStyles == other.textStyles;

  @override
  int get hashCode => Object.hash(assets, colors, dimens, textStyles);
}

class ImpaktfullUiTagInputFieldAssetsTheme {
  /// The icon of the remove button of a tag.
  final ImpaktfullUiAsset remove;

  const ImpaktfullUiTagInputFieldAssetsTheme({
    required this.remove,
  });

  ImpaktfullUiTagInputFieldAssetsTheme copyWith({
    ImpaktfullUiAsset? remove,
  }) =>
      ImpaktfullUiTagInputFieldAssetsTheme(
        remove: remove ?? this.remove,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiTagInputFieldAssetsTheme && remove == other.remove;

  @override
  int get hashCode => remove.hashCode;
}

class ImpaktfullUiTagInputFieldColorTheme {
  /// The icon of the remove button of a tag.
  final Color remove;

  /// The background of the list of suggestions.
  final Color suggestionsBackground;

  /// The border around the list of suggestions.
  final Color suggestionsBorder;

  /// The background of a tag.
  final Color tagBackground;

  /// The border around a tag.
  final Color tagBorder;

  /// The text of a tag.
  final Color tagText;

  const ImpaktfullUiTagInputFieldColorTheme({
    required this.remove,
    required this.suggestionsBackground,
    required this.suggestionsBorder,
    required this.tagBackground,
    required this.tagBorder,
    required this.tagText,
  });

  ImpaktfullUiTagInputFieldColorTheme copyWith({
    Color? remove,
    Color? suggestionsBackground,
    Color? suggestionsBorder,
    Color? tagBackground,
    Color? tagBorder,
    Color? tagText,
  }) =>
      ImpaktfullUiTagInputFieldColorTheme(
        remove: remove ?? this.remove,
        suggestionsBackground:
            suggestionsBackground ?? this.suggestionsBackground,
        suggestionsBorder: suggestionsBorder ?? this.suggestionsBorder,
        tagBackground: tagBackground ?? this.tagBackground,
        tagBorder: tagBorder ?? this.tagBorder,
        tagText: tagText ?? this.tagText,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiTagInputFieldColorTheme &&
          remove == other.remove &&
          suggestionsBackground == other.suggestionsBackground &&
          suggestionsBorder == other.suggestionsBorder &&
          tagBackground == other.tagBackground &&
          tagBorder == other.tagBorder &&
          tagText == other.tagText;

  @override
  int get hashCode => Object.hash(
        remove,
        suggestionsBackground,
        suggestionsBorder,
        tagBackground,
        tagBorder,
        tagText,
      );
}

class ImpaktfullUiTagInputFieldDimensTheme {
  /// The size of the icon of the remove button of a tag.
  final double removeIconSize;

  /// The space around the icon of the remove button, inside its feedback.
  final EdgeInsetsGeometry removePadding;

  /// The space between the text of a tag and its remove button.
  final double removeSpacing;

  /// The space around the text of a suggestion.
  final EdgeInsetsGeometry suggestionPadding;

  /// The radius of the list of suggestions.
  final BorderRadiusGeometry suggestionsBorderRadius;

  /// The width of the border around the list of suggestions.
  final double suggestionsBorderWidth;

  /// The space between the field and the list of suggestions.
  final double suggestionsSpacing;

  /// The radius of a tag.
  final BorderRadiusGeometry tagBorderRadius;

  /// The width of the border around a tag.
  final double tagBorderWidth;

  /// The space between the border of a tag and its content.
  final EdgeInsetsGeometry tagPadding;

  /// The space between two lines of tags.
  final double tagRunSpacing;

  /// The space between two tags.
  final double tagSpacing;

  const ImpaktfullUiTagInputFieldDimensTheme({
    this.removeIconSize = 12,
    this.removePadding = const EdgeInsets.all(2),
    this.removeSpacing = 2,
    this.suggestionPadding =
        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    this.suggestionsBorderRadius = const BorderRadius.all(Radius.circular(8)),
    this.suggestionsBorderWidth = 1,
    this.suggestionsSpacing = 4,
    this.tagBorderRadius = const BorderRadius.all(Radius.circular(6)),
    this.tagBorderWidth = 1,
    this.tagPadding =
        const EdgeInsetsDirectional.only(start: 8, end: 4, top: 2, bottom: 2),
    this.tagRunSpacing = 6,
    this.tagSpacing = 6,
  });

  ImpaktfullUiTagInputFieldDimensTheme copyWith({
    double? removeIconSize,
    EdgeInsetsGeometry? removePadding,
    double? removeSpacing,
    EdgeInsetsGeometry? suggestionPadding,
    BorderRadiusGeometry? suggestionsBorderRadius,
    double? suggestionsBorderWidth,
    double? suggestionsSpacing,
    BorderRadiusGeometry? tagBorderRadius,
    double? tagBorderWidth,
    EdgeInsetsGeometry? tagPadding,
    double? tagRunSpacing,
    double? tagSpacing,
  }) =>
      ImpaktfullUiTagInputFieldDimensTheme(
        removeIconSize: removeIconSize ?? this.removeIconSize,
        removePadding: removePadding ?? this.removePadding,
        removeSpacing: removeSpacing ?? this.removeSpacing,
        suggestionPadding: suggestionPadding ?? this.suggestionPadding,
        suggestionsBorderRadius:
            suggestionsBorderRadius ?? this.suggestionsBorderRadius,
        suggestionsBorderWidth:
            suggestionsBorderWidth ?? this.suggestionsBorderWidth,
        suggestionsSpacing: suggestionsSpacing ?? this.suggestionsSpacing,
        tagBorderRadius: tagBorderRadius ?? this.tagBorderRadius,
        tagBorderWidth: tagBorderWidth ?? this.tagBorderWidth,
        tagPadding: tagPadding ?? this.tagPadding,
        tagRunSpacing: tagRunSpacing ?? this.tagRunSpacing,
        tagSpacing: tagSpacing ?? this.tagSpacing,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiTagInputFieldDimensTheme &&
          removeIconSize == other.removeIconSize &&
          removePadding == other.removePadding &&
          removeSpacing == other.removeSpacing &&
          suggestionPadding == other.suggestionPadding &&
          suggestionsBorderRadius == other.suggestionsBorderRadius &&
          suggestionsBorderWidth == other.suggestionsBorderWidth &&
          suggestionsSpacing == other.suggestionsSpacing &&
          tagBorderRadius == other.tagBorderRadius &&
          tagBorderWidth == other.tagBorderWidth &&
          tagPadding == other.tagPadding &&
          tagRunSpacing == other.tagRunSpacing &&
          tagSpacing == other.tagSpacing;

  @override
  int get hashCode => Object.hash(
        removeIconSize,
        removePadding,
        removeSpacing,
        suggestionPadding,
        suggestionsBorderRadius,
        suggestionsBorderWidth,
        suggestionsSpacing,
        tagBorderRadius,
        tagBorderWidth,
        tagPadding,
        tagRunSpacing,
        tagSpacing,
      );
}

class ImpaktfullUiTagInputFieldTextStyleTheme {
  /// The text of a suggestion.
  final TextStyle suggestion;

  /// The text of a tag. Its color is `colors.tagText`.
  final TextStyle tag;

  const ImpaktfullUiTagInputFieldTextStyleTheme({
    required this.suggestion,
    required this.tag,
  });

  ImpaktfullUiTagInputFieldTextStyleTheme copyWith({
    TextStyle? suggestion,
    TextStyle? tag,
  }) =>
      ImpaktfullUiTagInputFieldTextStyleTheme(
        suggestion: suggestion ?? this.suggestion,
        tag: tag ?? this.tag,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiTagInputFieldTextStyleTheme &&
          suggestion == other.suggestion &&
          tag == other.tag;

  @override
  int get hashCode => Object.hash(suggestion, tag);
}
