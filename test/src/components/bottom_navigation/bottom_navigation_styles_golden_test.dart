import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../../util/golden_test_util.dart';
import '../_layout_test_helpers.dart';

void main() {
  setUp(() => setupComponentTest());

  List<Widget> items({int selected = 0}) => [
        for (var i = 0; i < 4; i++)
          ImpaktfullUiBottomNavigationItem(
            asset: testAsset,
            selectedAsset: testSelectedAsset,
            title: 'Item $i',
            isSelected: i == selected,
            badgeShow: i == 2,
            badgeText: i == 3 ? '3' : null,
            onTap: () {},
          ),
      ];

  /// [child] in the theme of the app with a floating bottom navigation, the
  /// way an app sets it once.
  Widget floatingApp(Widget child) => Builder(
        builder: (context) {
          final theme = ImpaktfullUiTheme.of(context);
          return ImpaktfullUiThemeConfigurator(
            theme: theme.copyWith(
              components: theme.components.copyWith(
                bottomNavigation:
                    ImpaktfullUiFloatingBottomNavigationTheme.fromTheme(theme),
              ),
            ),
            child: child,
          );
        },
      );

  /// [bar] over striped content, so the glass and its blur show.
  Widget overContent(Widget bar) => SizedBox(
        height: 120,
        child: Stack(
          children: [
            Positioned.fill(
              child: Column(
                children: [
                  for (var i = 0; i < 6; i++)
                    Expanded(
                      child: ColoredBox(
                        color: i.isEven
                            ? const Color(0xFF7F56D9)
                            : const Color(0xFFF79009),
                        child: const SizedBox.expand(),
                      ),
                    ),
                ],
              ),
            ),
            Align(alignment: Alignment.bottomCenter, child: bar),
          ],
        ),
      );

  runComponentTest(
    fileName: 'impaktfull_ui_bottom_navigation_styles',
    goldenTests: () => [
      layoutGoldenCase(
        'Floating',
        overContent(
          floatingApp(ImpaktfullUiBottomNavigation(
            items: items(),
          )),
        ),
        width: 400,
      ),
      layoutGoldenCase(
        'Floating with an action',
        overContent(
          floatingApp(ImpaktfullUiBottomNavigation(
            onActionTapped: () {},
            items: items(selected: 1),
          )),
        ),
        width: 400,
      ),
      layoutGoldenCase(
        'Floating with the action at the start',
        overContent(
          floatingApp(ImpaktfullUiBottomNavigation(
            onActionTapped: () {},
            actionPosition: ImpaktfullUiBottomNavigationActionPosition.start,
            items: items(selected: 3),
          )),
        ),
        width: 400,
      ),
      layoutGoldenCase(
        'Classic with an action in the middle',
        ImpaktfullUiBottomNavigation(
          onActionTapped: () {},
          items: items(),
        ),
        width: 400,
      ),
      layoutGoldenCase(
        'Classic with a top line and an indicator',
        Builder(
          builder: (context) {
            final bar = ImpaktfullUiBottomNavigationTheme.of(context);
            final item = ImpaktfullUiBottomNavigationItemTheme.of(context);
            final colors = ImpaktfullUiTheme.of(context).colors;
            return ImpaktfullUiBottomNavigation(
              theme: bar.copyWith(
                colors: bar.colors.copyWith(border: colors.border),
                shadows: bar.shadows.copyWith(background: const []),
              ),
              items: [
                for (var i = 0; i < 4; i++)
                  ImpaktfullUiBottomNavigationItem(
                    asset: testAsset,
                    title: 'Item $i',
                    isSelected: i == 0,
                    badgeShow: i == 1,
                    onTap: () {},
                    theme: item.copyWith(
                      colors: item.colors.copyWith(
                        indicator: colors.accent.withValues(alpha: 0.14),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        width: 400,
      ),
    ],
  );
}
