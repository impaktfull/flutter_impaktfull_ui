import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/overlay_transition/overlay_transition.dart';
import 'package:impaktfull_ui/src/components/tooltip/tooltip_style.dart';
import 'package:impaktfull_ui/src/util/animation/animation_util.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'tooltip_style.dart';

enum ImpaktfullUiTooltipTriggerMode {
  tap,
  longTap;
}

/// A short message that appears next to [child] on hover, on a long press or
/// on a tap ([triggerMode]).
///
/// It is built on Flutter's `RawTooltip` and enters with the `transition` of
/// its theme. The Material `TooltipThemeData` of the app still decides what
/// the theme of this component does not: the vertical offset, whether it
/// prefers to show below [child], the show and exit durations of a touch and
/// the minimum height.
class ImpaktfullUiTooltip extends StatelessWidget {
  final String? message;
  final Widget child;
  final ImpaktfullUiTooltipTriggerMode triggerMode;
  final ImpaktfullUiTooltipTheme? theme;

  const ImpaktfullUiTooltip({
    required this.message,
    required this.child,
    this.triggerMode = ImpaktfullUiTooltipTriggerMode.longTap,
    this.theme,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiOverridableComponentBuilder(
      component: this,
      overrideComponentTheme: theme,
      builder: (context, componentTheme) {
        final message = this.message;
        if (message == null || message.isEmpty) return child;
        if (!TooltipVisibility.of(context)) return child;
        final tooltipTheme = TooltipTheme.of(context);
        final materialTheme = Theme.of(context);
        final isDesktop = switch (materialTheme.platform) {
          TargetPlatform.macOS ||
          TargetPlatform.linux ||
          TargetPlatform.windows =>
            true,
          TargetPlatform.android ||
          TargetPlatform.fuchsia ||
          TargetPlatform.iOS =>
            false,
        };
        final textStyle = componentTheme.textStyles.text ??
            tooltipTheme.textStyle ??
            _defaultTextStyle(materialTheme, isDesktop: isDesktop);
        final excludeFromSemantics = tooltipTheme.excludeFromSemantics ?? false;
        return RawTooltip(
          semanticsTooltip: excludeFromSemantics ? null : message,
          hoverDelay: componentTheme.durations.wait,
          touchDelay:
              tooltipTheme.showDuration ?? const Duration(milliseconds: 1500),
          dismissDelay:
              tooltipTheme.exitDuration ?? const Duration(milliseconds: 100),
          triggerMode: _getTriggerMode(),
          enableFeedback: tooltipTheme.enableFeedback ?? true,
          ignorePointer: tooltipTheme.ignorePointer ?? true,
          // The curves are applied by the transition of the theme.
          animationStyle: AnimationStyle(
            curve: Curves.linear,
            duration: ImpaktfullUiAnimationUtil.duration(
                context, componentTheme.durations.transition),
            reverseDuration: ImpaktfullUiAnimationUtil.duration(
                context, componentTheme.durations.transitionReverse),
          ),
          positionDelegate: (position) => positionDependentBox(
            size: position.overlaySize,
            childSize: position.tooltipSize,
            target: position.target,
            verticalOffset: tooltipTheme.verticalOffset ?? 24,
            preferBelow: tooltipTheme.preferBelow ?? true,
          ),
          tooltipBuilder: (context, animation) => ImpaktfullUiOverlayTransition(
            animation: animation,
            theme: componentTheme.transition,
            child: ConstrainedBox(
              constraints: tooltipTheme.constraints ??
                  BoxConstraints(
                    minHeight: isDesktop ? 24 : 32,
                  ),
              child: DefaultTextStyle(
                style: textStyle,
                textAlign: TextAlign.center,
                child: Container(
                  decoration: BoxDecoration(
                    color: componentTheme.colors.background,
                    borderRadius: componentTheme.dimens.borderRadius,
                  ),
                  padding: componentTheme.dimens.padding ??
                      tooltipTheme.padding ??
                      (isDesktop
                          ? const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4)
                          : const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 4)),
                  margin: componentTheme.dimens.margin ??
                      tooltipTheme.margin ??
                      EdgeInsets.zero,
                  child: Center(
                    widthFactor: 1,
                    heightFactor: 1,
                    child: Text(
                      message,
                      style: textStyle,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),
          ),
          child: child,
        );
      },
    );
  }

  /// The text of a tooltip without a text style in the theme: the one of a
  /// Material tooltip.
  static TextStyle _defaultTextStyle(
    ThemeData theme, {
    required bool isDesktop,
  }) =>
      theme.textTheme.bodyMedium!.copyWith(
        color:
            theme.brightness == Brightness.dark ? Colors.black : Colors.white,
        fontSize: isDesktop ? 12 : 14,
      );

  TooltipTriggerMode _getTriggerMode() {
    switch (triggerMode) {
      case ImpaktfullUiTooltipTriggerMode.longTap:
        return TooltipTriggerMode.longPress;
      case ImpaktfullUiTooltipTriggerMode.tap:
        return TooltipTriggerMode.tap;
    }
  }
}
