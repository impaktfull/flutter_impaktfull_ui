import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/asset/asset_widget.dart';
import 'package:impaktfull_ui/src/components/auto_layout/auto_layout.dart';
import 'package:impaktfull_ui/src/components/bottom_navigation/model/bottom_navigation_scope.dart';
import 'package:impaktfull_ui/src/components/bottom_navigation_item/bottom_navigation_item_style.dart';
import 'package:impaktfull_ui/src/components/notification_badge/notification_badge.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/touch_feedback/touch_feedback.dart';
import 'package:impaktfull_ui/src/models/asset.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'bottom_navigation_item_style.dart';

class ImpaktfullUiBottomNavigationItem extends StatelessWidget {
  final ImpaktfullUiAsset asset;
  final ImpaktfullUiAsset? selectedAsset;
  final String? title;
  final bool isSelected;
  final bool showTitle;
  final bool badgeShow;
  final String? badgeText;
  final Color? badgeColor;
  final VoidCallback? onTap;
  final ImpaktfullUiBottomNavigationItemTheme? theme;

  const ImpaktfullUiBottomNavigationItem({
    required this.asset,
    required this.isSelected,
    String? title,
    @Deprecated('Use title instead. Will be removed in 1.0.0.') String? label,
    this.selectedAsset,
    this.onTap,
    bool? showTitle,
    @Deprecated('Use showTitle instead. Will be removed in 1.0.0.')
    bool? showLabel,
    this.badgeShow = false,
    this.badgeText,
    this.badgeColor,
    this.theme,
    super.key,
  })  : title = title ?? label,
        showTitle = showTitle ?? showLabel ?? true;

  @Deprecated('Use title instead. Will be removed in 1.0.0.')
  String? get label => title;

  @Deprecated('Use showTitle instead. Will be removed in 1.0.0.')
  bool get showLabel => showTitle;

  @override
  Widget build(BuildContext context) {
    final isFloating = BottomNavigationScope.isFloatingOf(context);
    return ImpaktfullUiOverridableComponentBuilder(
      component: this,
      overrideComponentTheme: theme,
      builder: (context, componentTheme) {
        if (isFloating) return _buildFloating(context, componentTheme);
        return Expanded(
          child: Semantics(
            container: true,
            button: true,
            selected: isSelected,
            child: ImpaktfullUiTouchFeedback(
              tooltip: showTitle ? null : title,
              onTap: onTap,
              child: Padding(
                padding: showTitle
                    ? componentTheme.dimens.padding
                    : componentTheme.dimens.paddingWithoutTitle,
                child: ImpaktfullUiAutoLayout.vertical(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildIndicator(componentTheme, _buildIcon(componentTheme)),
                    if (title != null && showTitle) ...[
                      Text(
                        title!,
                        style: _getLabelText(componentTheme),
                        maxLines: 1,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// An item of a floating bar: it fills the height of the capsule, and the
  /// selected one sits on a pill.
  Widget _buildFloating(
    BuildContext context,
    ImpaktfullUiBottomNavigationItemTheme componentTheme,
  ) {
    final pill = componentTheme.colors.selectedPill;
    return Expanded(
      child: Semantics(
        container: true,
        button: true,
        selected: isSelected,
        child: ImpaktfullUiTouchFeedback(
          tooltip: showTitle ? null : title,
          onTap: onTap,
          borderRadius: componentTheme.dimens.pillBorderRadius,
          child: Container(
            padding: componentTheme.dimens.floatingPadding,
            alignment: Alignment.center,
            decoration: isSelected && pill != null
                ? BoxDecoration(
                    color: pill,
                    borderRadius: componentTheme.dimens.pillBorderRadius,
                  )
                : null,
            child: ImpaktfullUiAutoLayout.vertical(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildIcon(componentTheme),
                if (title != null && showTitle) ...[
                  Text(
                    title!,
                    style: _getLabelText(componentTheme),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(ImpaktfullUiBottomNavigationItemTheme componentTheme) =>
      ImpaktfullUiNotificationBadge(
        // A badge with a text is shown, even when `badgeShow` is false.
        show: badgeShow || badgeText != null,
        text: badgeText,
        color: badgeColor ??
            (isSelected
                ? componentTheme.colors.badgeActive
                : componentTheme.colors.badgeInActive),
        child: ImpaktfullUiAssetWidget(
          asset: isSelected ? (selectedAsset ?? asset) : asset,
          color: isSelected
              ? componentTheme.colors.active
              : componentTheme.colors.inactive,
        ),
      );

  /// The indicator behind the icon of a classic bar, only when the theme has
  /// an indicator colour: without one, the icon is returned as it is.
  Widget _buildIndicator(
    ImpaktfullUiBottomNavigationItemTheme componentTheme,
    Widget icon,
  ) {
    final indicator = componentTheme.colors.indicator;
    if (indicator == null) return icon;
    return Container(
      width: componentTheme.dimens.indicatorSize.width,
      height: componentTheme.dimens.indicatorSize.height,
      alignment: Alignment.center,
      decoration: isSelected
          ? BoxDecoration(
              color: indicator,
              borderRadius: componentTheme.dimens.indicatorBorderRadius,
            )
          : null,
      child: icon,
    );
  }

  TextStyle _getLabelText(ImpaktfullUiBottomNavigationItemTheme theme) {
    if (isSelected) return theme.textStyles.activeLabel;
    return theme.textStyles.inActiveLabel;
  }
}
