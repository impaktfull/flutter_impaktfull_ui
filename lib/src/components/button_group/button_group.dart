import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/button/button.dart';
import 'package:impaktfull_ui/src/components/button_group/button_group_style.dart';
import 'package:impaktfull_ui/src/components/icon_button/icon_button.dart';
import 'package:impaktfull_ui/src/components/theme/theme_configurator.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';
import 'package:impaktfull_ui/src/util/extension/border_radius_geometry_extension.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'button_group_style.dart';

/// Buttons that belong together in one segmented row: one border around all
/// of them, a line between two of them, and only the outer corners of the
/// first and the last one rounded.
///
/// Pass [ImpaktfullUiButton]s and [ImpaktfullUiIconButton]s of any type:
///
/// ```dart
/// ImpaktfullUiButtonGroup(
///   children: [
///     ImpaktfullUiButton(
///       type: ImpaktfullUiButtonType.secondary,
///       title: 'Archive',
///       onTap: _onArchiveTapped,
///     ),
///     ImpaktfullUiButton(
///       type: ImpaktfullUiButtonType.secondary,
///       title: 'Report',
///       onTap: _onReportTapped,
///     ),
///     ImpaktfullUiIconButton(
///       asset: theme.assets.icons.moreHorizontal,
///       tooltip: 'More',
///       onTap: _onMoreTapped,
///     ),
///   ],
/// )
/// ```
///
/// The group draws the border, so the buttons in it lose their own border,
/// their shadow and their raised effect, and their corners follow the group.
/// Every button stays a button of its own for keyboards and screen readers:
/// focusable with tab and activated with enter and space.
class ImpaktfullUiButtonGroup extends StatelessWidget {
  /// The buttons, from start to end.
  final List<Widget> children;

  final ImpaktfullUiButtonGroupTheme? theme;

  const ImpaktfullUiButtonGroup({
    required this.children,
    this.theme,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiOverridableComponentBuilder(
      component: this,
      overrideComponentTheme: theme,
      builder: (context, componentTheme) {
        final colors = componentTheme.colors;
        final dimens = componentTheme.dimens;
        final appTheme = ImpaktfullUiTheme.of(context);
        final radius = dimens.borderRadius;
        final rowChildren = <Widget>[];
        for (var i = 0; i < children.length; i++) {
          if (i > 0) {
            rowChildren.add(
              SizedBox(
                width: dimens.dividerWidth,
                child: ColoredBox(color: colors.divider),
              ),
            );
          }
          final isFirst = i == 0;
          final isLast = i == children.length - 1;
          final childRadius = BorderRadiusDirectional.only(
            topStart: isFirst ? radius.topStart : Radius.zero,
            bottomStart: isFirst ? radius.bottomStart : Radius.zero,
            topEnd: isLast ? radius.topEnd : Radius.zero,
            bottomEnd: isLast ? radius.bottomEnd : Radius.zero,
          );
          rowChildren.add(
            ImpaktfullUiThemeConfigurator(
              theme: _groupedTheme(appTheme, childRadius, colors.selected),
              child: children[i],
            ),
          );
        }
        return Semantics(
          container: true,
          explicitChildNodes: true,
          child: Container(
            decoration: BoxDecoration(
              color: colors.background,
              borderRadius: radius,
            ),
            // The border is drawn over the buttons, so a button can not paint
            // over it.
            foregroundDecoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(
                color: colors.border,
                width: dimens.borderWidth,
              ),
            ),
            child: IntrinsicHeight(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: rowChildren,
              ),
            ),
          ),
        );
      },
    );
  }

  /// The theme of the app for one button of the group: the corners of its
  /// place in the group, no border, shadow or raised effect of its own, and
  /// [selected] as the background of a secondary grey button.
  static ImpaktfullUiTheme _groupedTheme(
    ImpaktfullUiTheme appTheme,
    BorderRadiusGeometry borderRadius,
    Color? selected,
  ) {
    final components = appTheme.components;
    return appTheme.copyWith(
      components: components.copyWith(
        button: _groupedButtonTheme(components.button, borderRadius, selected),
        iconButton:
            _groupedIconButtonTheme(components.iconButton, borderRadius),
      ),
    );
  }

  static ImpaktfullUiButtonTheme _groupedButtonTheme(
    ImpaktfullUiButtonTheme theme,
    BorderRadiusGeometry borderRadius,
    Color? selected,
  ) {
    final colors = theme.colors;
    final shadows = theme.shadows;
    // The selected button keeps the selected background while it is hovered
    // or pressed. A state of the secondary grey button falls back to the one
    // of the secondary button, like in `ImpaktfullUiButton`.
    ImpaktfullUiButtonStateColorTheme? groupedGreyState(
      ImpaktfullUiButtonStateColorTheme? greyState,
      ImpaktfullUiButtonStateColorTheme? secondaryState,
    ) {
      if (selected == null) return _withoutBorder(greyState);
      return (greyState ?? secondaryState)?.copyWith(
        background: selected,
        border: Colors.transparent,
      );
    }

    return theme.copyWith(
      colors: colors.copyWith(
        primaryBorder: Colors.transparent,
        primaryHover: _withoutBorder(colors.primaryHover),
        primaryPressed: _withoutBorder(colors.primaryPressed),
        primaryDisabled: _withoutBorder(colors.primaryDisabled),
        secondaryBorder: Colors.transparent,
        secondaryHover: _withoutBorder(colors.secondaryHover),
        secondaryPressed: _withoutBorder(colors.secondaryPressed),
        secondaryDisabled: _withoutBorder(colors.secondaryDisabled),
        secondaryGrey: selected,
        secondaryGreyBorder:
            colors.secondaryGreyBorder == null ? null : Colors.transparent,
        secondaryGreyHover: groupedGreyState(
          colors.secondaryGreyHover,
          colors.secondaryHover,
        ),
        secondaryGreyPressed: groupedGreyState(
          colors.secondaryGreyPressed,
          colors.secondaryPressed,
        ),
        secondaryGreyDisabled: _withoutBorder(colors.secondaryGreyDisabled),
        tertiaryBorder:
            colors.tertiaryBorder == null ? null : Colors.transparent,
        tertiaryHover: _withoutBorder(colors.tertiaryHover),
        tertiaryPressed: _withoutBorder(colors.tertiaryPressed),
        tertiaryDisabled: _withoutBorder(colors.tertiaryDisabled),
        destructiveBorder:
            colors.destructiveBorder == null ? null : Colors.transparent,
        destructiveHover: _withoutBorder(colors.destructiveHover),
        destructivePressed: _withoutBorder(colors.destructivePressed),
        destructiveDisabled: _withoutBorder(colors.destructiveDisabled),
      ),
      config: theme.config.copyWith(isRaised: false),
      dimens: theme.dimens.copyWith(borderRadius: borderRadius),
      shadows: shadows?.copyWith(
        primary: const [],
        secondary: const [],
        destructive: const [],
      ),
    );
  }

  static ImpaktfullUiButtonStateColorTheme? _withoutBorder(
    ImpaktfullUiButtonStateColorTheme? state,
  ) {
    if (state == null || state.border == null) return state;
    return state.copyWith(border: Colors.transparent);
  }

  static ImpaktfullUiIconButtonTheme _groupedIconButtonTheme(
    ImpaktfullUiIconButtonTheme theme,
    BorderRadiusGeometry borderRadius,
  ) {
    final colors = theme.colors;
    return theme.copyWith(
      colors: colors.border == null
          ? colors
          : colors.copyWith(border: Colors.transparent),
      dimens: theme.dimens.copyWith(borderRadius: borderRadius),
    );
  }
}
