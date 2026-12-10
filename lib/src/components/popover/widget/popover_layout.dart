import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/components/popover/model/popover_alignment.dart';

/// Positions a popover (or a menu) next to its anchor inside the window:
///
/// - **flip**: it opens below the anchor, and above it when there is no room
///   below it;
/// - **align**: its start, center or end is aligned to the anchor, following
///   the reading direction;
/// - **shift**: it slides along the edge of the window instead of hanging out
///   of it;
/// - **size**: it is never bigger than the room it has.
///
/// It is laid out in a `CompositedTransformFollower` of the target, moved back
/// by [targetOffset]: its origin is the top left corner of the overlay while
/// the target has not moved, its size is the size of the overlay. When the
/// target scrolls, the follower moves the popover along with it.
class ImpaktfullUiPopoverLayout extends SingleChildLayoutDelegate {
  /// Where the target is in the overlay.
  final Offset targetOffset;

  /// The rectangle the popover belongs to, relative to the top left corner of
  /// the target: the target itself, or a point in it (a context menu opens
  /// where the pointer is).
  final Rect anchor;

  /// What the window takes for itself: the notch, the status bar, and the
  /// keyboard when it is open.
  final EdgeInsets windowPadding;

  /// The space between the anchor and the popover.
  final double spacing;

  /// The space the popover keeps between itself and the edge of the window.
  final double margin;

  /// The smallest width of the popover.
  final double minWidth;

  /// The largest width of the popover.
  final double maxWidth;

  final ImpaktfullUiPopoverAlignment alignment;
  final TextDirection textDirection;

  const ImpaktfullUiPopoverLayout({
    required this.targetOffset,
    required this.anchor,
    required this.windowPadding,
    required this.spacing,
    required this.margin,
    required this.minWidth,
    required this.maxWidth,
    required this.alignment,
    required this.textDirection,
  });

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    final window = _window(constraints.biggest);
    final anchor = this.anchor.shift(targetOffset);
    final spaceBelow = window.bottom - anchor.bottom;
    final spaceAbove = anchor.top - window.top;
    final width = max(0.0, window.width);
    return BoxConstraints(
      minWidth: min(minWidth, width),
      maxWidth: min(maxWidth, width),
      maxHeight: max(0.0, max(spaceBelow, spaceAbove) - spacing),
    );
  }

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final window = _window(size);
    final anchor = this.anchor.shift(targetOffset);
    final spaceBelow = window.bottom - anchor.bottom;
    final spaceAbove = anchor.top - window.top;

    // Below the anchor while it fits there, above it otherwise, and on the
    // side with the most room when it fits on neither.
    final below =
        childSize.height + spacing <= spaceBelow || spaceBelow >= spaceAbove;
    var y = below
        ? anchor.bottom + spacing
        : anchor.top - spacing - childSize.height;

    // Start and end resolved to a physical side of the window.
    final isRtl = textDirection == TextDirection.rtl;
    final alignLeft = anchor.left;
    final alignRight = anchor.right - childSize.width;
    var x = switch (alignment) {
      ImpaktfullUiPopoverAlignment.start => isRtl ? alignRight : alignLeft,
      ImpaktfullUiPopoverAlignment.end => isRtl ? alignLeft : alignRight,
      ImpaktfullUiPopoverAlignment.center =>
        anchor.center.dx - childSize.width / 2,
    };

    // Slide it back into the window when it hangs out of it.
    x += _shift(x, childSize.width, window.left, window.right);
    y += _shift(y, childSize.height, window.top, window.bottom);
    return Offset(x, y);
  }

  /// The part of the overlay the popover may use.
  Rect _window(Size size) => Rect.fromLTRB(
        windowPadding.left + margin,
        windowPadding.top + margin,
        size.width - windowPadding.right - margin,
        size.height - windowPadding.bottom - margin,
      );

  /// How much to move a box of [length] that starts at [start] to keep it
  /// between [lower] and [upper].
  ///
  /// A box that is bigger than the room it has keeps its start at [lower]:
  /// the top of a menu is more useful than its bottom.
  double _shift(double start, double length, double lower, double upper) {
    if (start < lower) return lower - start;
    final end = start + length;
    if (end > upper) return max(lower - start, upper - end);
    return 0;
  }

  @override
  bool shouldRelayout(ImpaktfullUiPopoverLayout oldDelegate) =>
      targetOffset != oldDelegate.targetOffset ||
      anchor != oldDelegate.anchor ||
      windowPadding != oldDelegate.windowPadding ||
      spacing != oldDelegate.spacing ||
      margin != oldDelegate.margin ||
      minWidth != oldDelegate.minWidth ||
      maxWidth != oldDelegate.maxWidth ||
      alignment != oldDelegate.alignment ||
      textDirection != oldDelegate.textDirection;
}
