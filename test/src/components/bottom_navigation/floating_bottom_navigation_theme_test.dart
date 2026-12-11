import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

void main() {
  final theme = ImpaktfullUiTheme.getDefault();
  final floating = ImpaktfullUiFloatingBottomNavigationTheme.fromTheme(theme);

  test('getDefault derives the floating bar from the base tokens', () {
    final fromTokens = ImpaktfullUiFloatingBottomNavigationTheme.getDefault(
      assets: theme.assets,
      colors: theme.colors,
      textStyles: theme.textStyles,
      dimens: theme.dimens,
      durations: theme.durations,
      shadows: theme.shadows,
    );
    expect(fromTokens.floatingColors, floating.floatingColors);
    expect(fromTokens.floatingDimens, floating.floatingDimens);
    expect(fromTokens.floatingShadows, floating.floatingShadows);
    expect(fromTokens.floatingShadows.capsule, theme.shadows.large);
    expect(fromTokens.floatingDimens.borderRadius,
        theme.dimens.borderRadiusCircle);
  });

  test('copyWith without arguments keeps every value', () {
    expect(floating.copyWith(), floating);
    expect(floating.copyWith().hashCode, floating.hashCode);
    expect(floating.floatingColors.copyWith(), floating.floatingColors);
    expect(floating.floatingDimens.copyWith(), floating.floatingDimens);
    expect(floating.floatingShadows.copyWith(), floating.floatingShadows);
  });

  test('copyWith changes only the given value', () {
    const shadow = [BoxShadow(blurRadius: 42)];
    const glass = Color(0xFF123456);
    final copy = floating.copyWith(
      floatingColors: floating.floatingColors.copyWith(glassEdge: glass),
      floatingDimens: floating.floatingDimens.copyWith(
        actionSpacing: 1,
        blurSigma: 2,
        borderRadius: BorderRadius.zero,
        edgeWidth: 3,
        height: 4,
        margin: EdgeInsets.zero,
        padding: EdgeInsets.zero,
      ),
      floatingShadows: floating.floatingShadows.copyWith(capsule: shadow),
    );
    expect(copy.floatingColors.glass, floating.floatingColors.glass);
    expect(copy.floatingColors.glassEdge, glass);
    expect(copy.floatingShadows.capsule, shadow);
    expect(
      copy.floatingDimens,
      const ImpaktfullUiFloatingBottomNavigationDimensTheme(
        actionSpacing: 1,
        blurSigma: 2,
        borderRadius: BorderRadius.zero,
        edgeWidth: 3,
        height: 4,
        margin: EdgeInsets.zero,
        padding: EdgeInsets.zero,
      ),
    );
    expect(copy.colors, same(floating.colors));
    expect(copy, isNot(floating));
  });

  test('copyWith of the inherited tokens', () {
    final other = ImpaktfullUiAntDesignTheme.dark().components.bottomNavigation;
    final copy = floating.copyWith(
      assets: other.assets,
      colors: other.colors,
      dimens: other.dimens,
      shadows: other.shadows,
      textStyles: other.textStyles,
    );
    expect(copy.assets, other.assets);
    expect(copy.colors, other.colors);
    expect(copy.dimens, other.dimens);
    expect(copy.shadows, other.shadows);
    expect(copy.textStyles, other.textStyles);
    expect(copy.floatingDimens, floating.floatingDimens);
  });
}
