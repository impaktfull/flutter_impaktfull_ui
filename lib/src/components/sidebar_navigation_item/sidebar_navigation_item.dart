import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/accordion/model/accordion_reveal_type.dart';
import 'package:impaktfull_ui/src/components/asset/asset_widget.dart';
import 'package:impaktfull_ui/src/components/auto_layout/auto_layout.dart';
import 'package:impaktfull_ui/src/components/icon_button/icon_button.dart';
import 'package:impaktfull_ui/src/components/screen/screen.dart';
import 'package:impaktfull_ui/src/components/sidebar_navigation_item/sidebar_navigation_item_style.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/touch_feedback/touch_feedback.dart';
import 'package:impaktfull_ui/src/util/animation/animation_util.dart';
import 'package:impaktfull_ui/src/models/asset.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'sidebar_navigation_item_style.dart';

class ImpaktfullUiSidebarNavigationItem extends StatefulWidget {
  final ImpaktfullUiAsset? leading;
  final String title;
  final List<Widget> items;
  final bool isSelected;
  final VoidCallback? onTap;
  final ImpaktfullUiSidebarNavigationItemTheme? theme;

  const ImpaktfullUiSidebarNavigationItem({
    required this.title,
    this.onTap,
    this.leading,
    this.isSelected = false,
    this.items = const [],
    this.theme,
    super.key,
  });

  @override
  State<ImpaktfullUiSidebarNavigationItem> createState() =>
      _ImpaktfullUiSidebarNavigationItemState();
}

class _ImpaktfullUiSidebarNavigationItemState
    extends State<ImpaktfullUiSidebarNavigationItem>
    with SingleTickerProviderStateMixin {
  var _expanded = false;
  late AnimationController _controller;
  late Animation<double> _expandAnimation;

  @override
  void initState() {
    super.initState();
    _expanded = _hasSelectedSubItem(widget.items);
    // The duration comes from the theme in `didChangeDependencies`, which
    // runs before the first build.
    _controller = AnimationController(vsync: this);
    _expandAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    if (_expanded) {
      // Fully expanded without animating: `forward` needs a duration, which
      // only arrives in `didChangeDependencies`.
      _controller.value = 1;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final componentTheme =
        widget.theme ?? ImpaktfullUiSidebarNavigationItemTheme.of(context);
    _controller.duration = ImpaktfullUiAnimationUtil.duration(
        context, componentTheme.durations.dropdownRotation);
  }

  @override
  void didUpdateWidget(covariant ImpaktfullUiSidebarNavigationItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Expand when a sub item becomes selected, but keep a group the user
    // expanded or collapsed as it is otherwise.
    if (!_expanded &&
        _hasSelectedSubItem(widget.items) &&
        !_hasSelectedSubItem(oldWidget.items)) {
      _expanded = true;
      _controller.forward();
    }
  }

  bool _hasSelectedSubItem(List<Widget> items) => items.any(
        (item) {
          if (item is! ImpaktfullUiSidebarNavigationItem) {
            return false;
          }
          if (item.items.isNotEmpty) {
            return _hasSelectedSubItem(item.items);
          }
          return item.isSelected;
        },
      );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiOverridableComponentBuilder(
      component: widget,
      overrideComponentTheme: widget.theme,
      builder: (context, componentTheme) {
        final touchFeedback = ImpaktfullUiTouchFeedbackTheme.of(context);
        return ImpaktfullUiAutoLayout.vertical(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: componentTheme.dimens.spacing,
          children: [
            Semantics(
              container: true,
              button: true,
              selected: widget.isSelected,
              expanded: widget.items.isEmpty ? null : _expanded,
              child: ImpaktfullUiTouchFeedback(
                // The item lives in the scrolling list of
                // `ImpaktfullUiSidebarNavigation`, which clips to its
                // viewport, so the focus ring is drawn against the inside of
                // the item instead of around it.
                theme: touchFeedback.copyWith(
                  focusRing: touchFeedback.focusRing.inset,
                ),
                onTap: _onTap,
                color:
                    widget.isSelected ? componentTheme.colors.background : null,
                borderRadius: componentTheme.dimens.borderRadius,
                child: Padding(
                  padding: widget.items.isEmpty
                      ? componentTheme.dimens.padding
                      : componentTheme.dimens.paddingWithSubItems,
                  child: ImpaktfullUiAutoLayout.horizontal(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: componentTheme.dimens.contentSpacing,
                    children: [
                      if (widget.leading != null) ...[
                        ImpaktfullUiAssetWidget(
                          asset: widget.leading,
                          color: componentTheme.colors.icons,
                          size: componentTheme.dimens.iconSize,
                        ),
                      ],
                      Expanded(
                        child: Padding(
                          padding: componentTheme.dimens.titlePadding,
                          child: Text(
                            widget.title,
                            style: componentTheme.textStyles.title,
                          ),
                        ),
                      ),
                      if (widget.items.isNotEmpty) ...[
                        AnimatedRotation(
                          turns: _expanded ? -0.5 : 0,
                          duration: ImpaktfullUiAnimationUtil.duration(context,
                              componentTheme.durations.dropdownRotation),
                          // The item itself expands and collapses for keyboard
                          // and screen reader users (see `expanded`).
                          child: ExcludeFocus(
                            child: ExcludeSemantics(
                              child: ImpaktfullUiIconButton(
                                asset: componentTheme.assets.chevronDown,
                                color: componentTheme.colors.icons,
                                onTap: _onExpandedTapped,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            if (widget.items.isNotEmpty) ...[
              SizeTransition(
                sizeFactor: _expandAnimation,
                alignment: ImpaktfullUiAccordionRevealType.reveal.alignment,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(start: 16),
                  child: ImpaktfullUiAutoLayout.vertical(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 8,
                    children: widget.items,
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  void _onTap() {
    widget.onTap?.call();
    _onExpandedTapped();
    if (widget.items.isEmpty) {
      ImpaktfullUiScreen.maybeOf(context)?.closeDrawer();
    }
  }

  void _onExpandedTapped() {
    if (widget.items.isNotEmpty) {
      setState(() {
        _expanded = !_expanded;
        if (_expanded) {
          _controller.forward();
        } else {
          _controller.reverse();
        }
      });
    }
  }
}
