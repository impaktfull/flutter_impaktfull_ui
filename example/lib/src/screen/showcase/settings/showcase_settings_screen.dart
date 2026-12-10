import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/app.dart';
import 'package:impaktfull_ui_example/src/util/network_images.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The settings of an account: a profile card, the appearance (light, dark or
/// the setting of the device, switches the theme of this app), notifications,
/// account settings and a danger zone.
class ShowcaseSettingsScreen extends StatefulWidget {
  const ShowcaseSettingsScreen({super.key});

  @override
  State<ShowcaseSettingsScreen> createState() => _ShowcaseSettingsScreenState();
}

class _ShowcaseSettingsScreenState extends State<ShowcaseSettingsScreen> {
  static const _languages = [
    'English (United Kingdom)',
    'Nederlands (België)',
    'Français (Belgique)',
    'Deutsch (Deutschland)',
  ];

  var _language = _languages.first;
  var _orderUpdates = true;
  var _weeklyReport = true;
  var _productNews = false;
  var _twoFactorAuthentication = true;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 720;
        return ImpaktfullUiListView(
          padding: EdgeInsets.symmetric(
            horizontal: isWide ? 32 : 16,
            vertical: isWide ? 32 : 16,
          ),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: ImpaktfullUiAutoLayout.vertical(
                  spacing: 32,
                  children: [
                    ImpaktfullUiSectionTitle(
                      title: 'Settings',
                      subtitle:
                          'Your profile, notifications and how Brewline looks.',
                      margin: EdgeInsets.zero,
                    ),
                    _buildProfile(context, isWide: isWide),
                    _buildSection(
                      title: 'Appearance',
                      child: _buildAppearance(context, isWide: isWide),
                    ),
                    _buildSection(
                      title: 'Notifications',
                      subtitle: 'Sent to sofie@brewline.coffee',
                      child: _buildNotifications(),
                    ),
                    _buildSection(
                      title: 'Account',
                      child: _buildAccount(context),
                    ),
                    _buildSection(
                      title: 'Danger zone',
                      child: _buildDangerZone(context, isWide: isWide),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSection({
    required String title,
    required Widget child,
    String? subtitle,
  }) {
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 12,
      children: [
        ImpaktfullUiSectionTitle(
          title: title,
          subtitle: subtitle,
          margin: EdgeInsets.zero,
        ),
        child,
      ],
    );
  }

  Widget _buildProfile(BuildContext context, {required bool isWide}) {
    final theme = ImpaktfullUiTheme.of(context);
    final editButton = ImpaktfullUiButton(
      type: ImpaktfullUiButtonType.secondaryGrey,
      title: 'Edit profile',
      leadingAsset: theme.assets.icons.edit,
      fullWidth: !isWide,
      onTap: () => ImpaktfullUiNotification.show(
        context: context,
        title: 'Profile saved',
        subtitle: 'Your changes are visible to your team.',
      ),
    );
    return ImpaktfullUiCard(
      padding: const EdgeInsets.all(24),
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 16,
        children: [
          ImpaktfullUiAutoLayout.horizontal(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const ImpaktfullUiAvatar(
                url: NetworkImages.avatar2,
                semanticLabel: 'Sofie Janssens',
                width: 64,
                height: 64,
              ),
              Expanded(
                child: ImpaktfullUiAutoLayout.vertical(
                  spacing: 4,
                  children: [
                    ImpaktfullUiAutoLayout.horizontal(
                      spacing: 8,
                      wrap: true,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Sofie Janssens',
                          style: theme.textStyles.onCard.text.large
                              .copyWith(fontWeight: FontWeight.w500),
                        ),
                        const ImpaktfullUiBadge(
                          type: ImpaktfullUiBadgeType.primary,
                          title: 'Owner',
                        ),
                      ],
                    ),
                    Text(
                      'sofie@brewline.coffee · Ghent, Belgium',
                      style: theme.textStyles.onCardSecondary.text.small,
                    ),
                  ],
                ),
              ),
              if (isWide) editButton,
            ],
          ),
          if (!isWide) editButton,
        ],
      ),
    );
  }

  Widget _buildAppearance(BuildContext context, {required bool isWide}) {
    final theme = ImpaktfullUiTheme.of(context);
    final myApp = MyApp.of(context);
    final description = ImpaktfullUiAutoLayout.vertical(
      spacing: 4,
      children: [
        Text(
          'Theme',
          style: theme.textStyles.onCard.text.small
              .copyWith(fontWeight: FontWeight.w500),
        ),
        Text(
          'Light, dark, or the same as your device.',
          style: theme.textStyles.onCardSecondary.text.small,
        ),
      ],
    );
    final segmentedControl =
        ImpaktfullUiSegmentedControl<ImpaktfullUiThemeMode>(
      value: myApp.themeMode,
      items: const [
        ImpaktfullUiThemeMode.light,
        ImpaktfullUiThemeMode.dark,
        ImpaktfullUiThemeMode.system,
      ],
      leadingBuilder: (context, mode) => ImpaktfullUiAssetWidget(
        asset: ImpaktfullUiAsset.icon(switch (mode) {
          ImpaktfullUiThemeMode.light => PhosphorIcons.sun,
          ImpaktfullUiThemeMode.dark => PhosphorIcons.moon,
          ImpaktfullUiThemeMode.system => PhosphorIcons.monitor,
        }),
        size: 16,
      ),
      titleBuilder: (context, mode) => switch (mode) {
        ImpaktfullUiThemeMode.light => 'Light',
        ImpaktfullUiThemeMode.dark => 'Dark',
        ImpaktfullUiThemeMode.system => 'System',
      },
      onChanged: myApp.setThemeMode,
    );
    return ImpaktfullUiCard(
      padding: const EdgeInsets.all(24),
      child: isWide
          ? ImpaktfullUiAutoLayout.horizontal(
              spacing: 16,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: description),
                SizedBox(width: 320, child: segmentedControl),
              ],
            )
          : ImpaktfullUiAutoLayout.vertical(
              spacing: 16,
              children: [description, segmentedControl],
            ),
    );
  }

  Widget _buildNotifications() {
    return ImpaktfullUiCard(
      padding: EdgeInsets.zero,
      child: ImpaktfullUiSeparatedColumn(
        children: [
          ImpaktfullUiSwitchListItem(
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.package),
            title: 'Order updates',
            subtitle: 'When an order is paid, shipped or refunded.',
            value: _orderUpdates,
            onChanged: (value) => _onToggled(() => _orderUpdates = value),
          ),
          ImpaktfullUiSwitchListItem(
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.chartLineUp),
            title: 'Weekly report',
            subtitle: 'Revenue, new subscribers and churn, every Monday.',
            value: _weeklyReport,
            onChanged: (value) => _onToggled(() => _weeklyReport = value),
          ),
          ImpaktfullUiSwitchListItem(
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.sparkle),
            title: 'Product news',
            subtitle: 'New features and tips, at most once a month.',
            value: _productNews,
            onChanged: (value) => _onToggled(() => _productNews = value),
          ),
        ],
      ),
    );
  }

  Widget _buildAccount(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiCard(
      padding: EdgeInsets.zero,
      child: ImpaktfullUiSeparatedColumn(
        children: [
          ImpaktfullUiListItem(
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.globe),
            title: 'Language',
            subtitle: _language,
            trailing: theme.assets.icons.chevronRight,
            onTap: () => _onLanguageTapped(context),
          ),
          ImpaktfullUiSwitchListItem(
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.shieldCheck),
            title: 'Two-factor authentication',
            subtitle: 'Ask for a code of your authenticator app at sign in.',
            value: _twoFactorAuthentication,
            onChanged: (value) =>
                _onToggled(() => _twoFactorAuthentication = value),
          ),
          ImpaktfullUiListItem(
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.creditCard),
            title: 'Billing',
            subtitle: 'Pro plan · €29 per month, renews on January 10',
          ),
          ImpaktfullUiListItem(
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.signOut),
            title: 'Sign out of every device',
            subtitle: 'MacBook Pro in Ghent and iPhone in Antwerp',
            onTap: () => ImpaktfullUiNotification.show(
              context: context,
              title: 'Signed out of 2 devices',
              subtitle: 'This browser stays signed in.',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDangerZone(BuildContext context, {required bool isWide}) {
    final theme = ImpaktfullUiTheme.of(context);
    final deleteButton = ImpaktfullUiButton(
      type: ImpaktfullUiButtonType.destructivePrimary,
      title: 'Delete account',
      leadingAsset: theme.assets.icons.delete,
      fullWidth: !isWide,
      onTap: () => _onDeleteAccountTapped(context),
    );
    final description = ImpaktfullUiAutoLayout.vertical(
      spacing: 4,
      children: [
        Text(
          'Delete this account',
          style: theme.textStyles.onCardDestructive.text.small
              .copyWith(fontWeight: FontWeight.w500),
        ),
        Text(
          'Removes your shop, 3,870 subscribers and every order. '
          'There is no undo.',
          style: theme.textStyles.onCardSecondary.text.small,
        ),
      ],
    );
    return ImpaktfullUiCard(
      error: true,
      padding: const EdgeInsets.all(24),
      child: isWide
          ? ImpaktfullUiAutoLayout.horizontal(
              spacing: 16,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [Expanded(child: description), deleteButton],
            )
          : ImpaktfullUiAutoLayout.vertical(
              spacing: 16,
              children: [description, deleteButton],
            ),
    );
  }

  Future<void> _onLanguageTapped(BuildContext context) async {
    final language = await ImpaktfullUiModal.showSimple<String>(
      context: context,
      title: 'Language',
      subtitle: 'Used for the dashboard and every email to you.',
      childPadding: EdgeInsets.zero,
      child: ImpaktfullUiSeparatedColumn(
        children: [
          for (final language in _languages) ...[
            Builder(
              builder: (context) => ImpaktfullUiRadioButtonListItem<String>(
                title: language,
                value: language,
                groupValue: _language,
                onChanged: (value) => Navigator.of(context).pop(value),
              ),
            ),
          ],
        ],
      ),
    );
    if (language == null || !mounted) return;
    setState(() => _language = language);
  }

  /// A toggle is low risk: it applies at once and confirms that it did.
  void _onToggled(VoidCallback change) {
    setState(change);
    ImpaktfullUiNotification.show(
      context: context,
      title: 'Saved',
      showDuration: const Duration(seconds: 2),
    );
  }

  Future<void> _onDeleteAccountTapped(BuildContext context) async {
    final delete = await ImpaktfullUiModal.show<bool>(
      context: context,
      builder: (context) => const _ShowcaseDeleteAccountModal(),
    );
    if (delete != true || !context.mounted) return;
    ImpaktfullUiNotification.show(
      context: context,
      title: 'Your account will be deleted on December 24',
      subtitle: 'Changed your mind? Cancel it here until then.',
      type: ImpaktfullUiNotificationType.info,
    );
  }
}

/// An irreversible action asks to type the name of what is deleted, and
/// names the action on its button.
class _ShowcaseDeleteAccountModal extends StatefulWidget {
  const _ShowcaseDeleteAccountModal();

  @override
  State<_ShowcaseDeleteAccountModal> createState() =>
      _ShowcaseDeleteAccountModalState();
}

class _ShowcaseDeleteAccountModalState
    extends State<_ShowcaseDeleteAccountModal> {
  static const _shopName = 'brewline';

  var _confirmation = '';
  String? _error;

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiModal(
      headerIcon: theme.assets.icons.warning,
      headerIconColor: theme.colors.destructive,
      title: 'Delete your account?',
      subtitle: 'Your shop goes offline and your subscribers are no longer '
          'charged. You have 14 days to change your mind, then every order '
          'is removed for good.',
      actions: [
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.secondaryGrey,
          title: 'Keep my account',
          onTap: () => Navigator.of(context).pop(false),
        ),
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.destructivePrimary,
          title: 'Delete account',
          onTap: _onDeleteTapped,
        ),
      ],
      child: ImpaktfullUiInputField(
        label: 'Type $_shopName to confirm',
        placeholder: _shopName,
        value: _confirmation,
        error: _error,
        autocorrect: false,
        onChanged: (value) => setState(() {
          _confirmation = value;
          if (_error != null && value.trim() == _shopName) _error = null;
        }),
        onSubmitted: (_) => _onDeleteTapped(),
      ),
    );
  }

  void _onDeleteTapped() {
    if (_confirmation.trim() != _shopName) {
      setState(() => _error = 'Type $_shopName to delete your account');
      return;
    }
    Navigator.of(context).pop(true);
  }
}
