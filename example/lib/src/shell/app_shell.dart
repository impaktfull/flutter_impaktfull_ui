import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/app.dart';
import 'package:impaktfull_ui_example/src/demos/demo.dart';
import 'package:impaktfull_ui_example/src/navigator/navigator.dart';
import 'package:impaktfull_ui_example/src/screen/settings/settings_screen.dart';
import 'package:impaktfull_ui_example/src/shell/app_section.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:url_launcher/url_launcher_string.dart';

/// The frame of every screen of the example app: a sidebar with the
/// sections on a wide screen, a bottom navigation on a phone.
///
/// A screen that is opened from a section (a demo, a component of the
/// catalog) passes `showBottomNavigation: false`: on a phone it is a screen
/// of its own with a back button, on a wide screen the sidebar stays.
class AppShell extends StatelessWidget {
  /// The width from which the sidebar is shown instead of the bottom
  /// navigation.
  static const wideBreakpoint = 840.0;

  final AppSection section;

  /// The demo that is open, to select it in the sidebar.
  final Demo? demo;
  final bool showBottomNavigation;
  final Widget child;

  const AppShell({
    required this.section,
    required this.child,
    this.demo,
    this.showBottomNavigation = true,
    super.key,
  });

  /// Whether the screen of [context] is wide enough for the sidebar.
  static bool isWide(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= wideBreakpoint;

  static const docsUrl = 'https://docs.page/impaktfull/flutter_impaktfull_ui';
  static const githubUrl =
      'https://github.com/impaktfull/flutter_impaktfull_ui';
  static const pubUrl = 'https://pub.dev/packages/impaktfull_ui';

  @override
  Widget build(BuildContext context) {
    if (isWide(context)) {
      return ImpaktfullUiScreen(
        child: ImpaktfullUiAutoLayout.horizontal(
          children: [
            _AppSidebar(section: section, demo: demo),
            const ImpaktfullUiDivider(vertical: true),
            Expanded(child: child),
          ],
        ),
      );
    }
    return ImpaktfullUiScreen(
      child: ImpaktfullUiAutoLayout.vertical(
        children: [
          Expanded(child: child),
          if (showBottomNavigation) ...[
            ImpaktfullUiBottomNavigation(
              items: [
                for (final item in AppSection.values) ...[
                  ImpaktfullUiBottomNavigationItem(
                    asset: item.icon(),
                    selectedAsset: item.icon(selected: true),
                    title: item.title,
                    isSelected: item == section,
                    onTap: () =>
                        ImpaktfullUiNavigator.instance.goToSection(item),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _AppSidebar extends StatelessWidget {
  final AppSection section;
  final Demo? demo;

  const _AppSidebar({
    required this.section,
    required this.demo,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiSidebarNavigation(
      width: 256,
      header: const AppLogo(),
      items: [
        ImpaktfullUiSidebarNavigationItem(
          leading: AppSection.demos.icon(selected: section == AppSection.demos),
          title: AppSection.demos.title,
          isSelected: section == AppSection.demos && demo == null,
          onTap: () =>
              ImpaktfullUiNavigator.instance.goToSection(AppSection.demos),
          items: [
            for (final item in Demo.values) ...[
              ImpaktfullUiSidebarNavigationItem(
                title: item.title,
                isSelected: item == demo,
                onTap: () => ImpaktfullUiNavigator.instance.goToDemo(item),
              ),
            ],
          ],
        ),
        for (final item in [
          AppSection.catalog,
          AppSection.themes,
          AppSection.themeBuilder,
        ]) ...[
          ImpaktfullUiSidebarNavigationItem(
            leading: item.icon(selected: section == item),
            title: item.title,
            isSelected: section == item,
            onTap: () => ImpaktfullUiNavigator.instance.goToSection(item),
          ),
        ],
      ],
      footerItems: [
        ImpaktfullUiSidebarNavigationItem(
          leading: theme.assets.icons.settings,
          title: 'Platform and presets',
          onTap: () => SettingsScreen.showModal(context),
        ),
        ImpaktfullUiSidebarNavigationItem(
          leading: ImpaktfullUiAsset.icon(PhosphorIcons.bookOpen),
          title: 'Documentation',
          onTap: () => launchUrlString(AppShell.docsUrl),
        ),
        ImpaktfullUiSidebarNavigationItem(
          leading: ImpaktfullUiAsset.icon(PhosphorIcons.githubLogo),
          title: 'GitHub',
          onTap: () => launchUrlString(AppShell.githubUrl),
        ),
      ],
      footer: ImpaktfullUiAutoLayout.vertical(
        spacing: 8,
        children: [
          Text(
            'Appearance',
            style: theme.textStyles.onCardTertiary.text.extraSmall,
          ),
          const AppearanceControl(),
        ],
      ),
    );
  }
}

/// The mark and the name of the library, at the top of the sidebar.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return Semantics(
      header: true,
      label: 'impaktfull_ui',
      child: ExcludeSemantics(
        child: ImpaktfullUiAutoLayout.horizontal(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ImpaktfullUiContainer(
              width: 32,
              height: 32,
              color: theme.colors.primary,
              borderRadius: theme.dimens.borderRadius,
              child: Center(
                child: ImpaktfullUiAssetWidget(
                  asset: ImpaktfullUiAsset.icon(PhosphorIcons.lightning),
                  color: theme.colors.textOnPrimary,
                  size: 18,
                ),
              ),
            ),
            Expanded(
              child: ImpaktfullUiAutoLayout.vertical(
                children: [
                  Text(
                    'impaktfull_ui',
                    style: theme.textStyles.onCard.text.medium
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    'Flutter UI library',
                    style: theme.textStyles.onCardTertiary.text.extraSmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Light, dark or the brightness of the platform, for the whole app.
class AppearanceControl extends StatelessWidget {
  const AppearanceControl({super.key});

  @override
  Widget build(BuildContext context) {
    final app = MyApp.of(context);
    return ImpaktfullUiSegmentedControl<ImpaktfullUiThemeMode>(
      value: app.themeMode,
      items: const [
        ImpaktfullUiThemeMode.light,
        ImpaktfullUiThemeMode.dark,
        ImpaktfullUiThemeMode.system,
      ],
      titleBuilder: (context, mode) => switch (mode) {
        ImpaktfullUiThemeMode.light => 'Light',
        ImpaktfullUiThemeMode.dark => 'Dark',
        ImpaktfullUiThemeMode.system => 'Auto',
      },
      onChanged: app.setThemeMode,
    );
  }
}

/// An action of a nav bar that switches between light and dark: the
/// appearance on a phone, where there is no sidebar.
ImpaktfullUiAdaptiveNavBarActionItem appearanceActionItem(
  BuildContext context,
) {
  final isDark = ImpaktfullUiTheme.of(context).brightness == Brightness.dark;
  return ImpaktfullUiAdaptiveNavBarActionItem(
    type: ImpaktfullUiAdaptiveNavBarActionItemType.secondaryGrey,
    asset: ImpaktfullUiAsset.icon(
      isDark ? PhosphorIcons.sun : PhosphorIcons.moon,
    ),
    title: isDark ? 'Light mode' : 'Dark mode',
    onTap: () => MyApp.of(context).setThemeMode(
      isDark ? ImpaktfullUiThemeMode.light : ImpaktfullUiThemeMode.dark,
    ),
  );
}
