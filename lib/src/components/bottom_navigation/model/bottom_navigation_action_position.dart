/// Where the action button of an `ImpaktfullUiBottomNavigation` is placed.
///
/// Start and end follow the reading direction.
enum ImpaktfullUiBottomNavigationActionPosition {
  /// Before the items. On a floating bar: a round button before the capsule.
  start,

  /// In the middle of the items (after the first half, rounded down). On a
  /// floating bar: a round button after the capsule, like [end].
  center,

  /// After the items. On a floating bar: a round button after the capsule.
  end,
}
