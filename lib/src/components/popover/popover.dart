import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/touch_feedback/touch_feedback.dart';
import 'package:impaktfull_ui/src/components/popover/model/popover_alignment.dart';
import 'package:impaktfull_ui/src/components/popover/popover_style.dart';
import 'package:impaktfull_ui/src/components/popover/widget/popover_anchor.dart';
import 'package:impaktfull_ui/src/components/popover/widget/popover_surface.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'model/popover_alignment.dart';
export 'popover_style.dart';
export 'widget/popover_anchor.dart' show ImpaktfullUiPopoverController;

/// Shows [builder] in a floating card next to a target widget: a filter form
/// next to a "Filters" button, the details of an avatar, a short explanation
/// next to an info icon.
///
/// - A tap on [child] (or enter and space when it has the keyboard focus)
///   opens the popover, or use [controller].
/// - It opens below the target, or above it when there is no room below it,
///   aligned to its start, center or end ([alignment]).
/// - A tap outside of it, escape and the back button close it.
/// - The keyboard focus moves into it when it opens and back to the target
///   when it closes.
class ImpaktfullUiPopover extends StatelessWidget {
  /// The target: a tap on it opens and closes the popover.
  ///
  /// Use [targetBuilder] instead when the target handles taps itself (a
  /// button).
  final Widget? child;

  /// Builds the target with the controller of the popover, for a target that
  /// handles taps itself: `(context, controller) => ImpaktfullUiButton(onTap:
  /// controller.toggle, ...)`.
  final Widget Function(
    BuildContext context,
    ImpaktfullUiPopoverController controller,
  )? targetBuilder;

  /// Builds the content of the popover.
  final WidgetBuilder builder;

  /// Opens and closes the popover from code.
  final ImpaktfullUiPopoverController? controller;

  /// The edge of the target the popover is aligned to. Follows the reading
  /// direction.
  final ImpaktfullUiPopoverAlignment alignment;

  /// What a screen reader announces for the popover (e.g. "Filters").
  final String? semanticLabel;

  final ImpaktfullUiPopoverTheme? theme;

  const ImpaktfullUiPopover({
    required this.builder,
    this.child,
    this.targetBuilder,
    this.controller,
    this.alignment = ImpaktfullUiPopoverAlignment.start,
    this.semanticLabel,
    this.theme,
    super.key,
  }) : assert(
          (child == null) != (targetBuilder == null),
          'Pass either child or targetBuilder',
        );

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiOverridableComponentBuilder(
      component: this,
      overrideComponentTheme: theme,
      builder: (context, componentTheme) => ImpaktfullUiPopoverAnchor(
        controller: controller,
        alignment: alignment,
        spacing: componentTheme.dimens.spacing,
        windowMargin: componentTheme.dimens.windowMargin,
        minWidth: 0,
        maxWidth: componentTheme.dimens.maxWidth,
        duration: componentTheme.durations.overlay,
        overlayRole: SemanticsRole.dialog,
        overlaySemanticLabel: semanticLabel,
        targetBuilder: (context, controller) {
          final targetBuilder = this.targetBuilder;
          final Widget target;
          if (targetBuilder != null) {
            target = targetBuilder(context, controller);
          } else {
            target = Semantics(
              button: true,
              child: ImpaktfullUiTouchFeedback(
                onTap: controller.toggle,
                child: child!,
              ),
            );
          }
          // The target announces whether the popover is open.
          return MergeSemantics(
            child: Semantics(
              expanded: controller.isOpen,
              child: target,
            ),
          );
        },
        overlayBuilder: (context, controller) => ImpaktfullUiPopoverSurface(
          background: componentTheme.colors.background,
          border: componentTheme.colors.border,
          borderWidth: componentTheme.dimens.borderWidth,
          borderRadius: componentTheme.dimens.borderRadius,
          shadow: componentTheme.shadows.popover,
          padding: componentTheme.dimens.padding,
          child: builder(context),
        ),
      ),
    );
  }
}
