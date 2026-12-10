import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/asset/asset_widget.dart';
import 'package:impaktfull_ui/src/components/auto_layout/auto_layout.dart';
import 'package:impaktfull_ui/src/components/simple_list_item/simple_list_item.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/touch_feedback/touch_feedback.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'simple_list_item_style.dart';
export 'simple_list_item_type.dart';

class ImpaktfullUiSimpleListItem extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final WidgetBuilder? leadingWidgetBuilder;
  final WidgetBuilder? centerWidgetBuilder;
  final WidgetBuilder? trailingWidgetBuilder;
  final ImpaktfullUiSimpleListItemType type;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final BorderRadiusGeometry? borderRadius;
  final ImpaktfullUiSimpleListItemTheme? theme;

  const ImpaktfullUiSimpleListItem({
    required String this.title,
    this.subtitle,
    this.leadingWidgetBuilder,
    this.centerWidgetBuilder,
    this.trailingWidgetBuilder,
    this.onTap,
    this.padding,
    this.borderRadius,
    this.type = ImpaktfullUiSimpleListItemType.neutral,
    this.theme,
    super.key,
  });

  const ImpaktfullUiSimpleListItem.custom({
    required String this.title,
    this.subtitle,
    this.leadingWidgetBuilder,
    this.centerWidgetBuilder,
    this.trailingWidgetBuilder,
    this.onTap,
    this.padding,
    this.borderRadius,
    this.type = ImpaktfullUiSimpleListItemType.neutral,
    this.theme,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiOverridableComponentBuilder(
      component: this,
      overrideComponentTheme: theme,
      builder: (context, componentTheme) => ImpaktfullUiTouchFeedback(
        onTap: onTap,
        color: componentTheme.colors.background,
        borderRadius: borderRadius ?? componentTheme.dimens.borderRadius,
        pressScale:
            ImpaktfullUiTouchFeedbackTheme.of(context).motion.surfaceScale,
        child: Padding(
          padding: padding ?? componentTheme.dimens.padding,
          child: ImpaktfullUiAutoLayout.horizontal(
            crossAxisAlignment: componentTheme.dimens.crossAxisAlignment,
            spacing: componentTheme.dimens.spacing,
            children: [
              if (leadingWidgetBuilder != null) ...[
                _buildCorrectWidget(
                    leadingWidgetBuilder!(context), componentTheme),
              ],
              if (centerWidgetBuilder == null) ...[
                Expanded(
                  child: ImpaktfullUiAutoLayout.vertical(
                    spacing: componentTheme.dimens.titleSpacing,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title!,
                        style: _getTitleTextStyle(componentTheme),
                      ),
                      if (subtitle != null) ...[
                        Text(
                          subtitle!,
                          style: _getSubtitleTextStyle(componentTheme),
                        ),
                      ],
                    ],
                  ),
                ),
              ] else ...[
                Expanded(
                  child: centerWidgetBuilder!(context),
                ),
              ],
              if (trailingWidgetBuilder != null) ...[
                _buildCorrectWidget(
                    trailingWidgetBuilder!(context), componentTheme),
              ],
            ],
          ),
        ),
      ),
    );
  }

  TextStyle _getTitleTextStyle(ImpaktfullUiSimpleListItemTheme componentTheme) {
    switch (type) {
      case ImpaktfullUiSimpleListItemType.neutral:
        return componentTheme.textStyles.title;
      case ImpaktfullUiSimpleListItemType.danger:
        return componentTheme.textStyles.titleDanger;
    }
  }

  TextStyle _getSubtitleTextStyle(
      ImpaktfullUiSimpleListItemTheme componentTheme) {
    switch (type) {
      case ImpaktfullUiSimpleListItemType.neutral:
        return componentTheme.textStyles.subtitle;
      case ImpaktfullUiSimpleListItemType.danger:
        return componentTheme.textStyles.subtitleDanger;
    }
  }

  Widget _buildCorrectWidget(
      Widget widget, ImpaktfullUiSimpleListItemTheme componentTheme) {
    if (widget is ImpaktfullUiAssetWidget) {
      return ImpaktfullUiAssetWidget(
        asset: widget.asset,
        color: widget.color ?? _getTitleTextStyle(componentTheme).color,
        width: widget.width,
        height: widget.height,
        size: widget.size,
        fit: widget.fit,
        semanticLabel: widget.semanticLabel,
        excludeFromSemantics: widget.excludeFromSemantics,
        key: widget.key,
      );
    }
    return widget;
  }
}
