/// The edge of the target a popover (or a menu) is aligned to.
///
/// [start] and [end] follow the reading direction: in a right-to-left layout
/// (e.g. Arabic or Hebrew) [start] aligns the popover to the right edge of
/// its target.
///
/// The popover opens below its target when it fits there, and above it
/// otherwise. It slides along the edge of the window to stay visible.
enum ImpaktfullUiPopoverAlignment {
  /// The start edge of the popover is aligned to the start edge of the
  /// target.
  start,

  /// The popover is centered below (or above) the target.
  center,

  /// The end edge of the popover is aligned to the end edge of the target.
  end,
}
