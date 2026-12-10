import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/navigator/navigator.dart';
import 'package:impaktfull_ui_example/src/screen/settings/settings_screen.dart';
import 'package:impaktfull_ui_example/src/screen/showcase/dashboard/showcase_dashboard_screen.dart';
import 'package:impaktfull_ui_example/src/screen/showcase/settings/showcase_settings_screen.dart';
import 'package:impaktfull_ui_example/src/screen/showcase/sign_up/showcase_sign_up_screen.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

enum ShowcaseItem {
  dashboard('Dashboard'),
  settings('Settings'),
  signUp('Sign up');

  final String title;

  const ShowcaseItem(this.title);
}

/// The first screen of the example app: screens of a (made up) product,
/// composed of nothing but the components of impaktfull_ui. The component
/// library is one tap away in the nav bar.
class ShowcaseScreen extends StatefulWidget {
  const ShowcaseScreen({super.key});

  @override
  State<ShowcaseScreen> createState() => _ShowcaseScreenState();
}

class _ShowcaseScreenState extends State<ShowcaseScreen> {
  var _item = ShowcaseItem.dashboard;

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiAdaptiveScreen(
      title: 'impaktfull_ui',
      subtitle:
          'Every screen below is built with impaktfull_ui components only',
      actions: [
        ImpaktfullUiAdaptiveNavBarActionItem(
          type: ImpaktfullUiAdaptiveNavBarActionItemType.secondaryGrey,
          asset: ImpaktfullUiAsset.icon(PhosphorIcons.squaresFour),
          title: 'Component library',
          onTap: () => ImpaktfullUiNavigator.instance.goToLibrary(),
        ),
        ImpaktfullUiAdaptiveNavBarActionItem(
          type: ImpaktfullUiAdaptiveNavBarActionItemType.secondaryGrey,
          asset: theme.assets.icons.settings,
          title: 'Theme',
          onTap: () => SettingsScreen.showModal(context),
        ),
      ],
      headerBottomChild: ImpaktfullUiHorizontalTabs<ShowcaseItem>(
        value: _item,
        tabs: [
          for (final item in ShowcaseItem.values) ...[
            ImpaktfullUiHorizontalTabConfig(title: item.title, value: item),
          ],
        ],
        onChanged: _onItemChanged,
      ),
      builder: (context) => switch (_item) {
        ShowcaseItem.dashboard => ShowcaseDashboardScreen(
            onSettingsTapped: () => _onItemChanged(ShowcaseItem.settings),
          ),
        ShowcaseItem.settings => const ShowcaseSettingsScreen(),
        ShowcaseItem.signUp => const ShowcaseSignUpScreen(),
      },
    );
  }

  void _onItemChanged(ShowcaseItem item) => setState(() => _item = item);
}
