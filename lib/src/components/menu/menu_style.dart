import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';
import 'package:impaktfull_ui/src/util/extension/text_style_extension.dart';

/// The menu of an `ImpaktfullUiContextMenu` and an `ImpaktfullUiActionMenu`:
/// its surface and its items.
class ImpaktfullUiMenuTheme extends ImpaktfullUiComponentTheme {
  final ImpaktfullUiMenuColorTheme colors;
  final ImpaktfullUiMenuDimensTheme dimens;
  final ImpaktfullUiMenuDurationsTheme durations;
  final ImpaktfullUiMenuShadowsTheme shadows;
  final ImpaktfullUiMenuTextStyleTheme textStyles;

  const ImpaktfullUiMenuTheme({
    required this.colors,
    required this.dimens,
    required this.durations,
    required this.shadows,
    required this.textStyles,
  });

  ImpaktfullUiMenuTheme copyWith({
    ImpaktfullUiMenuColorTheme? colors,
    ImpaktfullUiMenuDimensTheme? dimens,
    ImpaktfullUiMenuDurationsTheme? durations,
    ImpaktfullUiMenuShadowsTheme? shadows,
    ImpaktfullUiMenuTextStyleTheme? textStyles,
  }) =>
      ImpaktfullUiMenuTheme(
        colors: colors ?? this.colors,
        dimens: dimens ?? this.dimens,
        durations: durations ?? this.durations,
        shadows: shadows ?? this.shadows,
        textStyles: textStyles ?? this.textStyles,
      );

  static ImpaktfullUiMenuTheme of(BuildContext context) =>
      ImpaktfullUiTheme.of(context).components.menu;

  static ImpaktfullUiMenuTheme getDefault({
    required ImpaktfullUiAssetTheme assets,
    required ImpaktfullUiColorTheme colors,
    required ImpaktfullUiTextStylesTheme textStyles,
    required ImpaktfullUiDimensTheme dimens,
    required ImpaktfullUiDurationTheme durations,
    required ImpaktfullUiShadowsTheme shadows,
  }) =>
      ImpaktfullUiMenuTheme(
        colors: ImpaktfullUiMenuColorTheme(
          background: colors.card,
          border: colors.border,
          divider: colors.border,
          icon: colors.text,
          iconDestructive: colors.destructive,
        ),
        dimens: ImpaktfullUiMenuDimensTheme(
          borderRadius: dimens.borderRadius,
          itemBorderRadius: dimens.borderRadiusSmall,
          padding: EdgeInsets.all(dimens.spacing.extraSmall),
          itemPadding: EdgeInsets.symmetric(
            horizontal: dimens.spacing.medium,
            vertical: dimens.spacing.small,
          ),
          itemSpacing: dimens.spacing.small,
          shortcutSpacing: dimens.spacing.extraLarge,
          dividerMargin: EdgeInsets.symmetric(
            vertical: dimens.spacing.extraSmall,
          ),
          spacing: dimens.spacing.extraSmall,
          windowMargin: dimens.spacing.small,
        ),
        durations: ImpaktfullUiMenuDurationsTheme(
          overlay: durations.short,
        ),
        shadows: ImpaktfullUiMenuShadowsTheme(
          menu: shadows.large,
        ),
        textStyles: ImpaktfullUiMenuTextStyleTheme(
          title: textStyles.onCard.text.small.medium,
          titleDestructive: textStyles.onCardDestructive.text.small.medium,
          shortcut: textStyles.onCardTertiary.text.extraSmall,
        ),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiMenuTheme &&
          colors == other.colors &&
          dimens == other.dimens &&
          durations == other.durations &&
          shadows == other.shadows &&
          textStyles == other.textStyles;

  @override
  int get hashCode =>
      Object.hash(colors, dimens, durations, shadows, textStyles);
}

class ImpaktfullUiMenuColorTheme {
  /// The background of the menu.
  final Color background;

  /// The color of the border around the menu, or null for no border.
  final Color? border;

  /// The color of an `ImpaktfullUiMenuDivider`.
  final Color divider;

  /// The color of the leading icon of an item.
  final Color icon;

  /// The color of the leading icon of a destructive item.
  final Color iconDestructive;

  const ImpaktfullUiMenuColorTheme({
    required this.background,
    required this.border,
    required this.divider,
    required this.icon,
    required this.iconDestructive,
  });

  ImpaktfullUiMenuColorTheme copyWith({
    Color? background,
    Color? border,
    Color? divider,
    Color? icon,
    Color? iconDestructive,
  }) =>
      ImpaktfullUiMenuColorTheme(
        background: background ?? this.background,
        border: border ?? this.border,
        divider: divider ?? this.divider,
        icon: icon ?? this.icon,
        iconDestructive: iconDestructive ?? this.iconDestructive,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiMenuColorTheme &&
          background == other.background &&
          border == other.border &&
          divider == other.divider &&
          icon == other.icon &&
          iconDestructive == other.iconDestructive;

  @override
  int get hashCode =>
      Object.hash(background, border, divider, icon, iconDestructive);
}

class ImpaktfullUiMenuDimensTheme {
  /// The corners of the menu.
  final BorderRadiusGeometry borderRadius;

  /// The width of the border, drawn outside of the menu.
  final double borderWidth;

  /// The opacity of a disabled item (an item without `onTap`).
  final double disabledOpacity;

  /// The space above and below an `ImpaktfullUiMenuDivider`.
  final EdgeInsetsGeometry dividerMargin;

  /// The thickness of an `ImpaktfullUiMenuDivider`.
  final double dividerThickness;

  /// The corners of the hover and focus highlight of an item.
  final BorderRadiusGeometry itemBorderRadius;

  /// The space between the edge of an item and its content.
  final EdgeInsetsGeometry itemPadding;

  /// The space between the leading icon and the title of an item.
  final double itemSpacing;

  /// The size of the leading icon of an item.
  final double leadingSize;

  /// The largest width of the menu.
  final double maxWidth;

  /// The smallest width of the menu.
  final double minWidth;

  /// The space between the border of the menu and its items.
  final EdgeInsetsGeometry padding;

  /// The smallest space between the title and the shortcut of an item.
  final double shortcutSpacing;

  /// The space between the button of an action menu and its menu.
  final double spacing;

  /// The space the menu keeps between itself and the edge of the window.
  final double windowMargin;

  const ImpaktfullUiMenuDimensTheme({
    required this.borderRadius,
    required this.itemBorderRadius,
    this.borderWidth = 1,
    this.disabledOpacity = 0.5,
    this.dividerMargin = const EdgeInsets.symmetric(vertical: 4),
    this.dividerThickness = 1,
    this.itemPadding = const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    this.itemSpacing = 8,
    this.leadingSize = 16,
    this.maxWidth = 320,
    this.minWidth = 180,
    this.padding = const EdgeInsets.all(4),
    this.shortcutSpacing = 24,
    this.spacing = 4,
    this.windowMargin = 8,
  });

  ImpaktfullUiMenuDimensTheme copyWith({
    BorderRadiusGeometry? borderRadius,
    double? borderWidth,
    double? disabledOpacity,
    EdgeInsetsGeometry? dividerMargin,
    double? dividerThickness,
    BorderRadiusGeometry? itemBorderRadius,
    EdgeInsetsGeometry? itemPadding,
    double? itemSpacing,
    double? leadingSize,
    double? maxWidth,
    double? minWidth,
    EdgeInsetsGeometry? padding,
    double? shortcutSpacing,
    double? spacing,
    double? windowMargin,
  }) =>
      ImpaktfullUiMenuDimensTheme(
        borderRadius: borderRadius ?? this.borderRadius,
        borderWidth: borderWidth ?? this.borderWidth,
        disabledOpacity: disabledOpacity ?? this.disabledOpacity,
        dividerMargin: dividerMargin ?? this.dividerMargin,
        dividerThickness: dividerThickness ?? this.dividerThickness,
        itemBorderRadius: itemBorderRadius ?? this.itemBorderRadius,
        itemPadding: itemPadding ?? this.itemPadding,
        itemSpacing: itemSpacing ?? this.itemSpacing,
        leadingSize: leadingSize ?? this.leadingSize,
        maxWidth: maxWidth ?? this.maxWidth,
        minWidth: minWidth ?? this.minWidth,
        padding: padding ?? this.padding,
        shortcutSpacing: shortcutSpacing ?? this.shortcutSpacing,
        spacing: spacing ?? this.spacing,
        windowMargin: windowMargin ?? this.windowMargin,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiMenuDimensTheme &&
          borderRadius == other.borderRadius &&
          borderWidth == other.borderWidth &&
          disabledOpacity == other.disabledOpacity &&
          dividerMargin == other.dividerMargin &&
          dividerThickness == other.dividerThickness &&
          itemBorderRadius == other.itemBorderRadius &&
          itemPadding == other.itemPadding &&
          itemSpacing == other.itemSpacing &&
          leadingSize == other.leadingSize &&
          maxWidth == other.maxWidth &&
          minWidth == other.minWidth &&
          padding == other.padding &&
          shortcutSpacing == other.shortcutSpacing &&
          spacing == other.spacing &&
          windowMargin == other.windowMargin;

  @override
  int get hashCode => Object.hash(
        borderRadius,
        borderWidth,
        disabledOpacity,
        dividerMargin,
        dividerThickness,
        itemBorderRadius,
        itemPadding,
        itemSpacing,
        leadingSize,
        maxWidth,
        minWidth,
        padding,
        shortcutSpacing,
        spacing,
        windowMargin,
      );
}

class ImpaktfullUiMenuDurationsTheme {
  /// How long the menu takes to open and to close. It is zero when the user
  /// asked to reduce motion.
  final Duration overlay;

  const ImpaktfullUiMenuDurationsTheme({
    this.overlay = const Duration(milliseconds: 150),
  });

  ImpaktfullUiMenuDurationsTheme copyWith({
    Duration? overlay,
  }) =>
      ImpaktfullUiMenuDurationsTheme(
        overlay: overlay ?? this.overlay,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiMenuDurationsTheme && overlay == other.overlay;

  @override
  int get hashCode => overlay.hashCode;
}

class ImpaktfullUiMenuShadowsTheme {
  /// The shadow of the menu.
  final List<BoxShadow> menu;

  const ImpaktfullUiMenuShadowsTheme({
    required this.menu,
  });

  ImpaktfullUiMenuShadowsTheme copyWith({
    List<BoxShadow>? menu,
  }) =>
      ImpaktfullUiMenuShadowsTheme(
        menu: menu ?? this.menu,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiMenuShadowsTheme && listEquals(menu, other.menu);

  @override
  int get hashCode => Object.hashAll(menu);
}

class ImpaktfullUiMenuTextStyleTheme {
  /// The shortcut at the end of an item.
  final TextStyle shortcut;

  /// The title of an item.
  final TextStyle title;

  /// The title of a destructive item.
  final TextStyle titleDestructive;

  const ImpaktfullUiMenuTextStyleTheme({
    required this.shortcut,
    required this.title,
    required this.titleDestructive,
  });

  ImpaktfullUiMenuTextStyleTheme copyWith({
    TextStyle? shortcut,
    TextStyle? title,
    TextStyle? titleDestructive,
  }) =>
      ImpaktfullUiMenuTextStyleTheme(
        shortcut: shortcut ?? this.shortcut,
        title: title ?? this.title,
        titleDestructive: titleDestructive ?? this.titleDestructive,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImpaktfullUiMenuTextStyleTheme &&
          shortcut == other.shortcut &&
          title == other.title &&
          titleDestructive == other.titleDestructive;

  @override
  int get hashCode => Object.hash(shortcut, title, titleDestructive);
}
