import 'package:flutter/widgets.dart';

/// Tells the items of an `ImpaktfullUiBottomNavigation` how the bar is laid
/// out, so a floating bar shows the selected item on a pill.
///
/// Internal: not exported.
class BottomNavigationScope extends InheritedWidget {
  final bool isFloating;

  const BottomNavigationScope({
    required this.isFloating,
    required super.child,
    super.key,
  });

  static bool isFloatingOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<BottomNavigationScope>()
          ?.isFloating ??
      false;

  @override
  bool updateShouldNotify(BottomNavigationScope oldWidget) =>
      isFloating != oldWidget.isFloating;
}

/// Marks the content under a floating `ImpaktfullUiBottomNavigation` with
/// the space the bar covers at the bottom of the screen.
///
/// Internal: not exported, read with
/// `ImpaktfullUiBottomNavigation.floatingInsetOf`.
class BottomNavigationFloatingInsetScope extends InheritedWidget {
  final double inset;

  const BottomNavigationFloatingInsetScope({
    required this.inset,
    required super.child,
    super.key,
  });

  static double of(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<
              BottomNavigationFloatingInsetScope>()
          ?.inset ??
      0;

  @override
  bool updateShouldNotify(BottomNavigationFloatingInsetScope oldWidget) =>
      inset != oldWidget.inset;
}
