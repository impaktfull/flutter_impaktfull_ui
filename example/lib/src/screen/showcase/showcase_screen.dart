import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/screen/showcase/dashboard/showcase_dashboard_screen.dart';
import 'package:impaktfull_ui_example/src/screen/showcase/settings/showcase_settings_screen.dart';
import 'package:impaktfull_ui_example/src/screen/showcase/sign_up/showcase_sign_up_screen.dart';

enum ShowcaseItem {
  dashboard('Dashboard'),
  settings('Settings'),
  signUp('Sign up');

  final String title;

  const ShowcaseItem(this.title);
}

/// Brewline, the back office of a (made up) coffee subscription: a
/// dashboard, its settings and the sign-up of a new roaster, composed of
/// nothing but the components of impaktfull_ui.
class ShowcaseScreen extends StatefulWidget {
  const ShowcaseScreen({super.key});

  @override
  State<ShowcaseScreen> createState() => _ShowcaseScreenState();
}

class _ShowcaseScreenState extends State<ShowcaseScreen> {
  var _item = ShowcaseItem.dashboard;

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiScreen(
      child: ImpaktfullUiAutoLayout.vertical(
        children: [
          ImpaktfullUiHorizontalTabs<ShowcaseItem>(
            value: _item,
            tabs: [
              for (final item in ShowcaseItem.values) ...[
                ImpaktfullUiHorizontalTabConfig(title: item.title, value: item),
              ],
            ],
            onChanged: _onItemChanged,
          ),
          const ImpaktfullUiDivider(),
          Expanded(
            child: switch (_item) {
              ShowcaseItem.dashboard => ShowcaseDashboardScreen(
                  onSettingsTapped: () => _onItemChanged(ShowcaseItem.settings),
                ),
              ShowcaseItem.settings => const ShowcaseSettingsScreen(),
              ShowcaseItem.signUp => const ShowcaseSignUpScreen(),
            },
          ),
        ],
      ),
    );
  }

  void _onItemChanged(ShowcaseItem item) => setState(() => _item = item);
}
