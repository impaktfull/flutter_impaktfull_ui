import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/app.dart';
import 'package:impaktfull_ui_example/src/navigator/navigator.dart';
import 'package:impaktfull_ui_example/src/util/themes.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:url_launcher/url_launcher_string.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();

  /// Shows the settings (theme and target platform) in a modal.
  static void showModal(BuildContext context) => ImpaktfullUiModal.showSimple(
        context: context,
        title: 'Settings',
        showDividers: true,
        actions: [
          ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.primary,
            title: 'Close',
            onTap: () => ImpaktfullUiNavigator.instance.goBack(),
          ),
        ],
        childPadding: EdgeInsets.zero,
        child: const SettingsScreen(),
      );
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final myApp = MyApp.of(context);
    final activeTheme = theme;
    return Container(
      color: theme.colors.canvas,
      child: ImpaktfullUiListView(
        shrinkWrap: true,
        spacing: 16,
        padding: const EdgeInsets.all(16),
        children: [
          ImpaktfullUiSeparatedColumn(
            title: 'Theme',
            titleMargin: EdgeInsets.zero,
            separatorMargin: EdgeInsets.zero,
            children: [
              for (final theme in ExampleThemes.themes) ...[
                ImpaktfullUiRadioButtonListItem(
                  title: theme.label ?? 'N/A',
                  value: theme.label,
                  groupValue: activeTheme.label,
                  onChanged: _onThemeChanged,
                ),
              ],
            ],
          ),
          ImpaktfullUiSeparatedColumn(
            title: 'Target platform',
            titleMargin: EdgeInsets.zero,
            separatorMargin: EdgeInsets.zero,
            children: [
              ImpaktfullUiRadioButtonListItem(
                title: 'Android',
                value: TargetPlatform.android,
                groupValue: myApp.targetPlatform,
                onChanged: _onTargetPlatformChanged,
              ),
              ImpaktfullUiRadioButtonListItem(
                title: 'iOS',
                value: TargetPlatform.iOS,
                groupValue: myApp.targetPlatform,
                onChanged: _onTargetPlatformChanged,
              ),
              ImpaktfullUiRadioButtonListItem(
                title: 'Systeem',
                value: null,
                groupValue: myApp.targetPlatform,
                onChanged: _onTargetPlatformChanged,
              ),
            ],
          ),
          ImpaktfullUiSeparatedColumn(
            title: 'Info',
            titleMargin: EdgeInsets.zero,
            separatorMargin: EdgeInsets.zero,
            children: [
              ImpaktfullUiListItem(
                title: 'Open git repo',
                leading: ImpaktfullUiAsset.icon(PhosphorIcons.githubLogo),
                onTap: _onGitRepoPressed,
              ),
              ImpaktfullUiListItem(
                title: 'Open Linkedin',
                leading: ImpaktfullUiAsset.icon(PhosphorIcons.linkedinLogo),
                onTap: _onLinkedinTapped,
              ),
              ImpaktfullUiListItem(
                title: 'Open impaktfull.com',
                leading: ImpaktfullUiAsset.icon(PhosphorIcons.globe),
                onTap: _onWebsiteTapped,
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _onThemeChanged(String? value) {
    final theme =
        ExampleThemes.themes.firstWhere((element) => element.label == value);
    MyApp.of(context).setTheme(theme);
    setState(() {});
  }

  void _onTargetPlatformChanged(TargetPlatform? value) {
    MyApp.of(context).setTargetPlatform(value);
    setState(() {});
  }

  void _onGitRepoPressed() =>
      launchUrlString('https://github.com/impaktfull/flutter_impaktfull_ui');

  void _onWebsiteTapped() => launchUrlString('https://impaktfull.com');

  void _onLinkedinTapped() =>
      launchUrlString('https://www.linkedin.com/company/impaktfull/');
}
