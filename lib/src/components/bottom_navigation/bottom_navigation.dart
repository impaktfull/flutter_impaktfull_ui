import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/asset/asset_widget.dart';
import 'package:impaktfull_ui/src/components/auto_layout/auto_layout.dart';
import 'package:impaktfull_ui/src/components/bottom_navigation/bottom_navigation_style.dart';
import 'package:impaktfull_ui/src/components/bottom_navigation/model/bottom_navigation_action_position.dart';
import 'package:impaktfull_ui/src/components/bottom_navigation/model/bottom_navigation_scope.dart';
import 'package:impaktfull_ui/src/components/bottom_navigation/floating_bottom_navigation_style.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/touch_feedback/touch_feedback.dart';
import 'package:impaktfull_ui/src/models/asset.dart';
import 'package:impaktfull_ui/src/theme/theme.dart';
import 'package:impaktfull_ui/src/util/accessibility/accessibility.localizations.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'bottom_navigation_style.dart';
export 'floating_bottom_navigation_style.dart';
export 'model/bottom_navigation_action_position.dart';

/// The navigation bar at the bottom of a phone app.
///
/// Its theme decides how it is laid out: the [theme] of the bar, or
/// `components.bottomNavigation` of the app. An
/// [ImpaktfullUiBottomNavigationTheme] is the classic bar, fixed at the
/// bottom (the default). An [ImpaktfullUiFloatingBottomNavigationTheme] is a
/// glass capsule that floats over the content. Set a floating theme in the
/// theme of the app to make every bar float, or pick one per platform with
/// `ImpaktfullUiBottomNavigationTheme.adaptive`.
///
/// With an [onActionTapped], the bar shows a round action button (e.g. a +):
/// between the items of a classic bar, beside the capsule of a floating one.
///
/// Give the bar to `ImpaktfullUiScreen.bottomChild`: under a floating bar the
/// screen lets its content scroll on under the capsule and grows the bottom
/// padding of the content by the space the bar covers, so a list ends above
/// it. A list with a padding of its own ends with [floatingInsetOf].
class ImpaktfullUiBottomNavigation extends StatelessWidget {
  final List<Widget> items;
  final bool removeTop;

  /// Called when the action button is tapped. Without it, the bar has no
  /// action button.
  final VoidCallback? onActionTapped;

  /// The icon of the action button. Defaults to `assets.action` of the theme
  /// (a +).
  final ImpaktfullUiAsset? actionAsset;

  /// What screen readers announce for the action button. Defaults to
  /// `ImpaktfullUiAccessibilityLocalizations.add`.
  final String? actionSemanticLabel;

  /// Where the action button is placed. Defaults to the middle of the items
  /// of a classic bar, and after the capsule of a floating bar.
  final ImpaktfullUiBottomNavigationActionPosition actionPosition;

  final ImpaktfullUiBottomNavigationTheme? theme;

  const ImpaktfullUiBottomNavigation({
    required this.items,
    this.removeTop = true,
    this.onActionTapped,
    this.actionAsset,
    this.actionSemanticLabel,
    this.actionPosition = ImpaktfullUiBottomNavigationActionPosition.center,
    this.theme,
    super.key,
  });

  /// The space a scrollable with a padding of its own ends with, so its last
  /// row comes to rest above a floating bar: the space the bar covers at the
  /// bottom of the screen (safe area included) inside the content of an
  /// `ImpaktfullUiScreen` with a floating bar, else 0.
  ///
  /// A scrollable without a padding does not need it: it already ends with
  /// the bottom padding of `MediaQuery`, which the screen grows by the same
  /// space.
  static double floatingInsetOf(BuildContext context) =>
      BottomNavigationFloatingInsetScope.of(context);

  /// Whether this bar floats in [context]: whether its theme (its [theme],
  /// or `components.bottomNavigation` of the app) is an
  /// [ImpaktfullUiFloatingBottomNavigationTheme].
  bool isFloating(BuildContext context) =>
      _componentTheme(context) is ImpaktfullUiFloatingBottomNavigationTheme;

  /// The space a floating bar covers at the bottom of the screen: its top
  /// margin, its height and its bottom margin or the safe area of the device,
  /// whichever is larger. 0 for a classic bar.
  double floatingSpace(BuildContext context) {
    final componentTheme = _componentTheme(context);
    if (componentTheme is! ImpaktfullUiFloatingBottomNavigationTheme) return 0;
    final dimens = componentTheme.floatingDimens;
    final margin = dimens.margin.resolve(Directionality.of(context));
    final bottom =
        math.max(margin.bottom, MediaQuery.paddingOf(context).bottom);
    return margin.top + dimens.height + bottom;
  }

  ImpaktfullUiBottomNavigationTheme _componentTheme(BuildContext context) =>
      theme ?? ImpaktfullUiBottomNavigationTheme.of(context);

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiOverridableComponentBuilder(
      component: this,
      overrideComponentTheme: theme,
      builder: (context, componentTheme) {
        final floatingTheme =
            componentTheme is ImpaktfullUiFloatingBottomNavigationTheme
                ? componentTheme
                : null;
        return BottomNavigationScope(
          isFloating: floatingTheme != null,
          child: floatingTheme != null
              ? _buildFloating(context, floatingTheme)
              : _buildClassic(context, componentTheme),
        );
      },
    );
  }

  Widget _buildClassic(
    BuildContext context,
    ImpaktfullUiBottomNavigationTheme componentTheme,
  ) {
    final border = componentTheme.colors.border;
    final height = componentTheme.dimens.height;
    final children = [...items];
    if (onActionTapped != null) {
      final index = switch (actionPosition) {
        ImpaktfullUiBottomNavigationActionPosition.start => 0,
        ImpaktfullUiBottomNavigationActionPosition.center => items.length ~/ 2,
        ImpaktfullUiBottomNavigationActionPosition.end => items.length,
      };
      children.insert(
        index,
        Expanded(
          child: Center(
            child: _buildAction(
              context,
              componentTheme,
              size: componentTheme.dimens.actionSize,
              shadow: componentTheme.shadows.action,
            ),
          ),
        ),
      );
    }
    Widget row = ImpaktfullUiAutoLayout.horizontal(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: children,
    );
    if (height != null) row = SizedBox(height: height, child: row);
    return Container(
      decoration: BoxDecoration(
        color: componentTheme.colors.background,
        border: border == null
            ? null
            : Border(
                top: BorderSide(
                  color: border,
                  width: componentTheme.dimens.borderWidth,
                ),
              ),
        boxShadow: [
          if (componentTheme.shadows.background != null)
            ...componentTheme.shadows.background!,
        ],
      ),
      child: SafeArea(
        top: !removeTop,
        child: row,
      ),
    );
  }

  Widget _buildFloating(
    BuildContext context,
    ImpaktfullUiFloatingBottomNavigationTheme componentTheme,
  ) {
    final colors = componentTheme.floatingColors;
    final dimens = componentTheme.floatingDimens;
    final shadow = componentTheme.floatingShadows.capsule;
    final margin = dimens.margin.resolve(Directionality.of(context));
    final bottom =
        math.max(margin.bottom, MediaQuery.paddingOf(context).bottom);
    final radius = dimens.borderRadius;
    final glassEdge = colors.glassEdge;
    Widget glass = Container(
      height: dimens.height,
      padding: dimens.padding,
      decoration: BoxDecoration(
        color: colors.glass ?? componentTheme.colors.background,
        borderRadius: radius,
        border: glassEdge == null
            ? null
            : Border.all(color: glassEdge, width: dimens.edgeWidth),
      ),
      child: Row(children: items),
    );
    if (dimens.blurSigma > 0) {
      glass = BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: dimens.blurSigma,
          sigmaY: dimens.blurSigma,
        ),
        child: glass,
      );
    }
    final capsule = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: shadow,
      ),
      child: ClipRRect(borderRadius: radius, child: glass),
    );
    final hasAction = onActionTapped != null;
    final actionFirst =
        actionPosition == ImpaktfullUiBottomNavigationActionPosition.start;
    Widget action() => _buildAction(
          context,
          componentTheme,
          size: dimens.height,
          shadow: shadow,
        );
    return Padding(
      padding: margin.copyWith(bottom: bottom),
      child: Row(
        children: [
          if (hasAction && actionFirst) ...[
            action(),
            SizedBox(width: dimens.actionSpacing),
          ],
          Expanded(child: capsule),
          if (hasAction && !actionFirst) ...[
            SizedBox(width: dimens.actionSpacing),
            action(),
          ],
        ],
      ),
    );
  }

  Widget _buildAction(
    BuildContext context,
    ImpaktfullUiBottomNavigationTheme componentTheme, {
    required double size,
    required List<BoxShadow>? shadow,
  }) {
    final theme = ImpaktfullUiTheme.of(context);
    final colors = componentTheme.colors;
    final asset =
        actionAsset ?? componentTheme.assets.action ?? theme.assets.icons.add;
    final radius = BorderRadius.circular(size / 2);
    return Semantics(
      container: true,
      button: true,
      label: actionSemanticLabel ??
          ImpaktfullUiAccessibilityLocalizations.of(context).add,
      child: ImpaktfullUiTouchFeedback(
        onTap: onActionTapped,
        borderRadius: radius,
        color: colors.actionBackground ?? theme.colors.accent,
        shadow: shadow ?? const [],
        child: SizedBox.square(
          dimension: size,
          child: Center(
            child: ImpaktfullUiAssetWidget(
              asset: asset,
              color: colors.actionIcon ?? theme.colors.textOnAccent,
            ),
          ),
        ),
      ),
    );
  }
}
