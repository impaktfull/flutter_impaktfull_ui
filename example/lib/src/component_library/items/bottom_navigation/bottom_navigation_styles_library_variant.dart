import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/items/bottom_navigation/bottom_navigation_library_item.dart';

/// The bar as a classic bar, a floating glass capsule or adaptive (floating
/// on iOS), with an optional action button, over content so the glass shows.
class BottomNavigationStylesLibraryVariant
    extends ComponentLibraryVariant<BottomNavigationStylesLibraryInputs> {
  const BottomNavigationStylesLibraryVariant();

  @override
  String get title => 'Classic, floating and adaptive';

  @override
  List<Widget> build(
      BuildContext context, BottomNavigationStylesLibraryInputs inputs) {
    final theme = ImpaktfullUiTheme.of(context);
    final selectedIndex = inputs.selectedIndex.value ?? 0;
    ImpaktfullUiBottomNavigationItem item(
      int index,
      ImpaktfullUiAsset asset,
      String title, {
      String? badgeText,
      bool badgeShow = false,
    }) =>
        ImpaktfullUiBottomNavigationItem(
          asset: asset,
          title: title,
          isSelected: selectedIndex == index,
          badgeText: badgeText,
          badgeShow: badgeShow,
          onTap: () => inputs.selectedIndex.updateState(index),
        );
    return [
      SizedBox(
        height: 160,
        child: Stack(
          children: [
            Positioned.fill(
              child: Column(
                children: [
                  for (var i = 0; i < 8; i++)
                    Expanded(
                      child: ColoredBox(
                        color:
                            i.isEven ? theme.colors.accent : theme.colors.card,
                        child: const SizedBox.expand(),
                      ),
                    ),
                ],
              ),
            ),
            Align(
              alignment: AlignmentDirectional.bottomCenter,
              child: ImpaktfullUiBottomNavigation(
                theme: switch (inputs.style.value) {
                  BottomNavigationLibraryStyle.floating =>
                    ImpaktfullUiFloatingBottomNavigationTheme.fromTheme(theme),
                  BottomNavigationLibraryStyle.adaptive =>
                    ImpaktfullUiBottomNavigationTheme.adaptive(context),
                  _ => null,
                },
                actionPosition: inputs.actionPosition.value ??
                    ImpaktfullUiBottomNavigationActionPosition.center,
                onActionTapped: inputs.showAction.value == true ? () {} : null,
                items: [
                  item(0, theme.assets.icons.home, 'Home'),
                  item(1, theme.assets.icons.search, 'Search'),
                  item(2, theme.assets.icons.list, 'List', badgeText: '3'),
                  item(3, theme.assets.icons.settings, 'Settings',
                      badgeShow: true),
                ],
              ),
            ),
          ],
        ),
      ),
    ];
  }

  @override
  BottomNavigationStylesLibraryInputs inputs() =>
      BottomNavigationStylesLibraryInputs();
}
