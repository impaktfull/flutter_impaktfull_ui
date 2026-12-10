import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/building_block_library/config/building_block_library.dart';
import 'package:impaktfull_ui_example/src/building_block_library/items/login/login_building_block.dart';
import 'package:impaktfull_ui_example/src/navigator/navigator.dart';
import 'package:impaktfull_ui_example/src/util/network_images.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The first step of the onboarding of a new shop: a sign-up form with
/// validation and a password strength indicator. On wide screens a panel in
/// the accent colour of the theme sells the product next to the form.
class ShowcaseSignUpScreen extends StatefulWidget {
  const ShowcaseSignUpScreen({super.key});

  @override
  State<ShowcaseSignUpScreen> createState() => _ShowcaseSignUpScreenState();
}

class _ShowcaseSignUpScreenState extends State<ShowcaseSignUpScreen> {
  static final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]{2,}$');

  var _name = '';
  var _email = '';
  var _password = '';
  var _acceptedTerms = false;

  /// A field shows its error once the user left it (or tried to create the
  /// account), and from then on follows every change: validate on blur,
  /// then live.
  final _touched = <_Field>{};
  final _focusNodes = {for (final field in _Field.values) field: FocusNode()};

  @override
  void dispose() {
    for (final focusNode in _focusNodes.values) {
      focusNode.dispose();
    }
    super.dispose();
  }

  String? _errorOf(_Field field) {
    if (!_touched.contains(field)) return null;
    return switch (field) {
      _Field.name => _nameError,
      _Field.email => _emailError,
      _Field.password => _passwordError,
      _Field.terms => _acceptedTerms ? null : 'Accept the terms to continue',
    };
  }

  void _onFocusChange(_Field field, bool hasFocus) {
    if (hasFocus) return;
    final value = switch (field) {
      _Field.name => _name,
      _Field.email => _email,
      _Field.password => _password,
      _Field.terms => '',
    };
    // An empty field the user only tabbed through is not an error yet.
    if (value.isEmpty) return;
    setState(() => _touched.add(field));
  }

  List<ImpaktfullUiPasswordStrengthIndicatorRequirement> get _requirements => [
        ImpaktfullUiPasswordStrengthIndicatorRequirement(
          requirement: 'At least 8 characters',
          isMet: _password.length >= 8,
        ),
        ImpaktfullUiPasswordStrengthIndicatorRequirement(
          requirement: 'An uppercase letter',
          isMet: _password.contains(RegExp('[A-Z]')),
        ),
        ImpaktfullUiPasswordStrengthIndicatorRequirement(
          requirement: 'A number',
          isMet: _password.contains(RegExp('[0-9]')),
        ),
        ImpaktfullUiPasswordStrengthIndicatorRequirement(
          requirement: 'A symbol, like ! or #',
          isMet: _password.contains(RegExp(r'[^A-Za-z0-9\s]')),
        ),
      ];

  String? get _nameError =>
      _name.trim().isEmpty ? 'Enter your full name' : null;

  String? get _emailError {
    if (_email.trim().isEmpty) return 'Enter your work email';
    if (!_emailRegex.hasMatch(_email.trim())) {
      return 'Enter an email address like you@company.com';
    }
    return null;
  }

  String? get _passwordError => _requirements.every((r) => r.isMet)
      ? null
      : 'Tick every rule below to use this password';

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final form = _buildForm(context);
        if (constraints.maxWidth < 960) {
          return ImpaktfullUiListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: form,
                ),
              ),
            ],
          );
        }
        return ImpaktfullUiAutoLayout.horizontal(
          children: [
            const Expanded(child: _ShowcaseSignUpProductPanel()),
            const ImpaktfullUiDivider(vertical: true),
            Expanded(
              child: ImpaktfullUiListView(
                padding: const EdgeInsets.all(48),
                children: [
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 420),
                      child: form,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildForm(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final strength = _requirements.where((r) => r.isMet).length;
    return AutofillGroup(
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 32,
        children: [
          ImpaktfullUiStepper(
            items: const [
              ImpaktfullUiStepperItem(isCompleted: false, title: 'Account'),
              ImpaktfullUiStepperItem(isCompleted: false, title: 'Your shop'),
              ImpaktfullUiStepperItem(isCompleted: false, title: 'First plan'),
            ],
          ),
          ImpaktfullUiAutoLayout.vertical(
            spacing: 8,
            children: [
              Text(
                'Create your account',
                style: theme.textStyles.onCanvas.display.extraSmall,
              ),
              Text(
                'Start your 14-day free trial. No credit card needed.',
                style: theme.textStyles.onCanvasSecondary.text.medium,
              ),
            ],
          ),
          ImpaktfullUiAutoLayout.vertical(
            spacing: 20,
            children: [
              ImpaktfullUiInputField(
                label: 'Full name',
                placeholder: 'Sofie Janssens',
                value: _name,
                error: _errorOf(_Field.name),
                focusNode: _focusNodes[_Field.name],
                onFocusChange: (hasFocus) =>
                    _onFocusChange(_Field.name, hasFocus),
                autofill: const [AutofillHints.name],
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                onChanged: (value) => setState(() => _name = value),
              ),
              ImpaktfullUiInputField(
                label: 'Work email',
                placeholder: 'you@company.com',
                value: _email,
                error: _errorOf(_Field.email),
                focusNode: _focusNodes[_Field.email],
                onFocusChange: (hasFocus) =>
                    _onFocusChange(_Field.email, hasFocus),
                leadingIcon: ImpaktfullUiAsset.icon(PhosphorIcons.envelope),
                autofill: const [AutofillHints.email],
                autocorrect: false,
                textInputType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                onChanged: (value) => setState(() => _email = value),
              ),
              ImpaktfullUiAutoLayout.vertical(
                spacing: 12,
                children: [
                  ImpaktfullUiInputField(
                    label: 'Password',
                    placeholder: 'At least 8 characters',
                    value: _password,
                    error: _errorOf(_Field.password),
                    focusNode: _focusNodes[_Field.password],
                    onFocusChange: (hasFocus) =>
                        _onFocusChange(_Field.password, hasFocus),
                    obscureText: true,
                    autofill: const [AutofillHints.newPassword],
                    onChanged: (value) => setState(() => _password = value),
                    onSubmitted: (_) => _onCreateAccountTapped(context),
                  ),
                  ImpaktfullUiPasswordStrengthIndicator(
                    strengthIndicatorIndex:
                        _password.isEmpty ? null : strength - 1,
                    requirements: _requirements,
                  ),
                ],
              ),
              ImpaktfullUiAutoLayout.vertical(
                spacing: 4,
                children: [
                  ImpaktfullUiCheckboxListItem(
                    title: 'I agree to the Terms of Service and the Privacy '
                        'Policy of Brewline',
                    value: _acceptedTerms,
                    onChanged: (value) =>
                        setState(() => _acceptedTerms = value),
                  ),
                  if (_errorOf(_Field.terms) case final error?) ...[
                    Text(
                      error,
                      style: theme.textStyles.onCardDestructive.text.small,
                    ),
                  ],
                ],
              ),
            ],
          ),
          ImpaktfullUiAutoLayout.vertical(
            spacing: 12,
            children: [
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.primary,
                size: ImpaktfullUiButtonSize.large,
                title: 'Create my free account',
                fullWidth: true,
                onAsyncTap: () => _onCreateAccountTapped(context),
              ),
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.tertiaryGrey,
                size: ImpaktfullUiButtonSize.large,
                title: 'Use single sign-on instead',
                leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.key),
                fullWidth: true,
                onTap: () => ImpaktfullUiNotification.show(
                  context: context,
                  title: 'Single sign-on',
                  subtitle: 'Ask your administrator for the sign-on link of '
                      'your company.',
                  type: ImpaktfullUiNotificationType.info,
                ),
              ),
            ],
          ),
          ImpaktfullUiAutoLayout.horizontal(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 4,
            wrap: true,
            children: [
              Text(
                'Already have an account?',
                style: theme.textStyles.onCanvasSecondary.text.small,
              ),
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.link,
                title: 'Log in',
                onTap: () => ImpaktfullUiNavigator.instance.goToBuildingBlock(
                  BuildingBlockLibrary.instance.items
                      .whereType<LoginBuildingBlock>()
                      .first,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// The button is never disabled: a tap shows what is missing and moves the
  /// focus to the first field that needs attention.
  Future<void> _onCreateAccountTapped(BuildContext context) async {
    setState(() => _touched.addAll(_Field.values));
    final invalid = _Field.values.where((field) => _errorOf(field) != null);
    if (invalid.isNotEmpty) {
      _focusNodes[invalid.first]?.requestFocus();
      return;
    }
    // A real app sends the form to its backend here.
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (!context.mounted) return;
    ImpaktfullUiNotification.show(
      context: context,
      title: 'Welcome to Brewline, ${_name.trim().split(' ').first}',
      subtitle: 'We sent a confirmation link to ${_email.trim()}.',
    );
  }
}

enum _Field { name, email, password, terms }

/// Sells the product with the product itself: the outcome in plain words, a
/// preview of the dashboard and one real quote with a measurable result.
class _ShowcaseSignUpProductPanel extends StatelessWidget {
  const _ShowcaseSignUpProductPanel();

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiListView(
      padding: const EdgeInsets.all(48),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ImpaktfullUiAutoLayout.vertical(
              spacing: 32,
              children: [
                ImpaktfullUiAutoLayout.horizontal(
                  spacing: 12,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ImpaktfullUiAssetWidget(
                      asset: ImpaktfullUiAsset.icon(PhosphorIcons.coffee),
                      color: theme.colors.accent,
                      size: 24,
                    ),
                    Text(
                      'Brewline',
                      style: theme.textStyles.onCanvas.text.large
                          .copyWith(fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                ImpaktfullUiAutoLayout.vertical(
                  spacing: 12,
                  children: [
                    Text(
                      'Sell coffee subscriptions without the spreadsheets',
                      style: theme.textStyles.onCanvas.display.small,
                    ),
                    Text(
                      'For roasters who deliver to their customers every '
                      'week or every month.',
                      style: theme.textStyles.onCanvasSecondary.text.medium,
                    ),
                  ],
                ),
                const ImpaktfullUiMetric(
                  title: 'Revenue, last 30 days',
                  value: '€48,210',
                  extraTextValue: '12.4%',
                  impactType: ImpaktfullUiMetricImpactType.positive,
                ),
                ImpaktfullUiAutoLayout.vertical(
                  spacing: 12,
                  children: [
                    for (final benefit in const [
                      'Bill every subscriber on their own day, automatically',
                      'Customers pause a delivery instead of cancelling',
                      'Churn per plan in your inbox every Monday',
                    ]) ...[
                      ImpaktfullUiAutoLayout.horizontal(
                        spacing: 12,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ImpaktfullUiAssetWidget(
                            asset: theme.assets.icons.check,
                            color: theme.colors.accent,
                            size: 16,
                          ),
                          Expanded(
                            child: Text(
                              benefit,
                              style: theme.textStyles.onCanvas.text.small,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
                ImpaktfullUiCard(
                  padding: const EdgeInsets.all(24),
                  child: ImpaktfullUiAutoLayout.vertical(
                    spacing: 16,
                    children: [
                      Text(
                        '“We moved 1,200 subscribers over in an afternoon. '
                        'Three months later our churn went from 4.1% to '
                        '2.0%.”',
                        style: theme.textStyles.onCard.text.medium,
                      ),
                      ImpaktfullUiSimpleListItem(
                        padding: EdgeInsets.zero,
                        leadingWidgetBuilder: (context) =>
                            const ImpaktfullUiAvatar(
                          url: NetworkImages.avatar1,
                          semanticLabel: 'Jonas Verbeke',
                        ),
                        title: 'Jonas Verbeke',
                        subtitle: 'Founder of Bonenbar, Leuven',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
