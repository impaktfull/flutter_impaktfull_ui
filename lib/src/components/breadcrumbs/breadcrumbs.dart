import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/components/asset/asset_widget.dart';
import 'package:impaktfull_ui/src/components/breadcrumbs/breadcrumbs.localizations.dart';
import 'package:impaktfull_ui/src/components/breadcrumbs/breadcrumbs_style.dart';
import 'package:impaktfull_ui/src/components/breadcrumbs/model/breadcrumb_item.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/touch_feedback/touch_feedback.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'breadcrumbs.localizations.dart';
export 'breadcrumbs_style.dart';
export 'model/breadcrumb_item.dart';

/// The path to the current page: `Home › Settings › Profile`.
///
/// Every item but the last is a link when it has an `onTap`. The last item is
/// the page the user is on: it is never a link, and screen readers read it
/// as the current page.
///
/// ```dart
/// ImpaktfullUiBreadcrumbs(
///   maxItems: 4,
///   items: [
///     ImpaktfullUiBreadcrumbItem(title: 'Home', onTap: _onHomeTapped),
///     ImpaktfullUiBreadcrumbItem(title: 'Settings', onTap: _onSettingsTapped),
///     const ImpaktfullUiBreadcrumbItem(title: 'Profile'),
///   ],
/// )
/// ```
///
/// With more items than [maxItems], the items between the first one and the
/// last `maxItems - 1` collapse into a `…`; activating it shows the full
/// path. The breadcrumbs wrap to a next line when they do not fit on one.
class ImpaktfullUiBreadcrumbs extends StatefulWidget {
  /// The pages of the path, from the root to the current page.
  final List<ImpaktfullUiBreadcrumbItem> items;

  /// The most items to show before the middle ones collapse into a `…`, at
  /// least 2. Null (the default) never collapses.
  final int? maxItems;

  /// The texts of the breadcrumbs. Defaults to the localizations of the app.
  final ImpaktfullUiBreadcrumbsLocalizations? localizations;

  final ImpaktfullUiBreadcrumbsTheme? theme;

  const ImpaktfullUiBreadcrumbs({
    required this.items,
    this.maxItems,
    this.localizations,
    this.theme,
    super.key,
  }) : assert(maxItems == null || maxItems >= 2, 'maxItems is at least 2');

  @override
  State<ImpaktfullUiBreadcrumbs> createState() =>
      _ImpaktfullUiBreadcrumbsState();
}

class _ImpaktfullUiBreadcrumbsState extends State<ImpaktfullUiBreadcrumbs> {
  /// Whether the user asked to see the collapsed items.
  var _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiOverridableComponentBuilder(
      component: widget,
      overrideComponentTheme: widget.theme,
      builder: (context, componentTheme) {
        final localizations = widget.localizations ??
            ImpaktfullUiBreadcrumbsLocalizations.of(context);
        final items = widget.items;
        final maxItems = widget.maxItems;
        final isCollapsed =
            !_isExpanded && maxItems != null && items.length > maxItems;
        // The indexes of the items to show, null is the `…`.
        final entries = <int?>[
          if (isCollapsed) ...[
            0,
            null,
            for (var i = items.length - (maxItems - 1); i < items.length; i++)
              i,
          ] else ...[
            for (var i = 0; i < items.length; i++) i,
          ],
        ];
        final children = <Widget>[];
        for (final index in entries) {
          if (children.isNotEmpty) {
            children.add(_buildSeparator(componentTheme));
          }
          if (index == null) {
            children.add(_buildMore(componentTheme, localizations));
          } else {
            children.add(_buildItem(
              componentTheme,
              localizations,
              item: items[index],
              isCurrent: index == items.length - 1,
            ));
          }
        }
        return Semantics(
          container: true,
          explicitChildNodes: true,
          label: localizations.breadcrumbs,
          child: Wrap(
            spacing: componentTheme.dimens.spacing,
            runSpacing: componentTheme.dimens.runSpacing,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: children,
          ),
        );
      },
    );
  }

  Widget _buildItem(
    ImpaktfullUiBreadcrumbsTheme componentTheme,
    ImpaktfullUiBreadcrumbsLocalizations localizations, {
    required ImpaktfullUiBreadcrumbItem item,
    required bool isCurrent,
  }) {
    final colors = componentTheme.colors;
    final dimens = componentTheme.dimens;
    final color = isCurrent ? colors.current : colors.text;
    final textStyle = (isCurrent
            ? componentTheme.textStyles.current
            : componentTheme.textStyles.item)
        .copyWith(color: color);
    final leading = item.leading;
    final content = Padding(
      padding: dimens.itemPadding,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[
            ImpaktfullUiAssetWidget(
              asset: leading,
              size: dimens.iconSize,
              color: color,
            ),
            SizedBox(width: dimens.leadingSpacing),
          ],
          Flexible(
            child: Text(
              item.title,
              style: textStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
    if (isCurrent) {
      return Semantics(
        container: true,
        label: item.title,
        value: localizations.currentPage,
        child: ExcludeSemantics(child: content),
      );
    }
    final onTap = item.onTap;
    if (onTap == null) return content;
    return Semantics(
      container: true,
      link: true,
      child: ImpaktfullUiTouchFeedback(
        onTap: onTap,
        borderRadius: dimens.itemBorderRadius,
        child: content,
      ),
    );
  }

  Widget _buildMore(
    ImpaktfullUiBreadcrumbsTheme componentTheme,
    ImpaktfullUiBreadcrumbsLocalizations localizations,
  ) {
    final dimens = componentTheme.dimens;
    return Semantics(
      container: true,
      button: true,
      child: ImpaktfullUiTouchFeedback(
        onTap: _onMoreTapped,
        tooltip: localizations.showAll,
        borderRadius: dimens.itemBorderRadius,
        child: Padding(
          padding: dimens.itemPadding,
          child: ImpaktfullUiAssetWidget(
            asset: componentTheme.assets.more,
            size: dimens.iconSize,
            color: componentTheme.colors.text,
          ),
        ),
      ),
    );
  }

  Widget _buildSeparator(ImpaktfullUiBreadcrumbsTheme componentTheme) =>
      ExcludeSemantics(
        child: ImpaktfullUiAssetWidget(
          asset: componentTheme.assets.separator
              .copyWith(matchTextDirection: true),
          size: componentTheme.dimens.separatorSize,
          color: componentTheme.colors.separator,
        ),
      );

  void _onMoreTapped() => setState(() => _isExpanded = true);
}
