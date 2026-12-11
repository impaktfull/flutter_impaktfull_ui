// Docs screenshots: App and navigation.
//
// Every `docsScreenshot('<name>', ...)` below renders one component (or
// building block) in the default theme, light and dark side by side, to
// `docs/assets/screenshots/<name>.png`. The comment above each scene says
// where that image is used:
// - Docs: the page of the documentation (docs.page) that shows it.
// - README: the README image that `tool/readme/build_readme_images.sh` cuts
//   from it (the hero image, the component tour or the building blocks).
// - Classic theme: `test/src/theme/classic_theme_golden_test.dart` renders
//   the same scene with `getClassic()` and compares it with the screenshot of
//   0.80.1, so change a scene of 0.80.1 only together with its golden there.
//
// Regenerate the images with `flutter test --update-goldens
// test/src/docs/screenshots/` on macOS (after `flutter pub upgrade`), look at
// them, and run `tool/readme/build_readme_images.sh` when a README image
// comes from a scene you changed.

import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../util/docs_screenshot_util.dart';
import '../../../util/golden_test_util.dart';

const _phone = Size(390, 700);

/// [child] on a screen of [size]: responsive components pick the layout of
/// that size.
Widget _screenSized(Size size, Widget child) => Builder(
      builder: (context) => MediaQuery(
        data: MediaQuery.of(context).copyWith(size: size),
        child: child,
      ),
    );

const _home = ImpaktfullUiAsset.icon(PhosphorIcons.house);
const _homeSelected = ImpaktfullUiAsset.icon(PhosphorIconsFill.house);
const _search = ImpaktfullUiAsset.icon(PhosphorIcons.magnifyingGlass);
const _searchSelected =
    ImpaktfullUiAsset.icon(PhosphorIconsFill.magnifyingGlass);
const _inbox = ImpaktfullUiAsset.icon(PhosphorIcons.tray);
const _inboxSelected = ImpaktfullUiAsset.icon(PhosphorIconsFill.tray);
const _user = ImpaktfullUiAsset.icon(PhosphorIcons.user);
const _userSelected = ImpaktfullUiAsset.icon(PhosphorIconsFill.user);
const _plus = ImpaktfullUiAsset.icon(PhosphorIcons.plus);
const _gear = ImpaktfullUiAsset.icon(PhosphorIcons.gear);
const _bell = ImpaktfullUiAsset.icon(PhosphorIcons.bell);
const _pencil = ImpaktfullUiAsset.icon(PhosphorIcons.pencilSimple);
const _folder = ImpaktfullUiAsset.icon(PhosphorIcons.folder);
const _users = ImpaktfullUiAsset.icon(PhosphorIcons.users);
const _calendar = ImpaktfullUiAsset.icon(PhosphorIcons.calendar);
const _chart = ImpaktfullUiAsset.icon(PhosphorIcons.chartBar);
const _squares = ImpaktfullUiAsset.icon(PhosphorIcons.squaresFour);
const _question = ImpaktfullUiAsset.icon(PhosphorIcons.question);
const _envelope = ImpaktfullUiAsset.icon(PhosphorIcons.envelope);
const _chevron = ImpaktfullUiAsset.icon(PhosphorIcons.caretRight);

List<Widget> _bottomNavigationItems({int selected = 0}) => [
      ImpaktfullUiBottomNavigationItem(
        asset: _home,
        selectedAsset: _homeSelected,
        title: 'Home',
        isSelected: selected == 0,
        onTap: _noop,
      ),
      ImpaktfullUiBottomNavigationItem(
        asset: _search,
        selectedAsset: _searchSelected,
        title: 'Search',
        isSelected: selected == 1,
        onTap: _noop,
      ),
      ImpaktfullUiBottomNavigationItem(
        asset: _inbox,
        selectedAsset: _inboxSelected,
        title: 'Inbox',
        isSelected: selected == 2,
        badgeText: '3',
        onTap: _noop,
      ),
      ImpaktfullUiBottomNavigationItem(
        asset: _user,
        selectedAsset: _userSelected,
        title: 'Profile',
        isSelected: selected == 3,
        badgeShow: true,
        onTap: _noop,
      ),
    ];

const _messages = [
  ('Jane Doe', 'Can we move the meeting to 3 PM?'),
  ('John Smith', 'The invoice for March is ready'),
  ('Emma Wilson', 'Thanks for the quick reply!'),
  ('Liam Brown', 'New comment on "Website redesign"'),
  ('Olivia Martin', 'Your order has been shipped'),
  ('Noah Davis', 'Are you joining the team lunch?'),
];

Widget _messageList() => ImpaktfullUiSeparatedColumn(
      children: [
        for (final (name, message) in _messages)
          ImpaktfullUiListItem(
            leading: _envelope,
            title: name,
            subtitle: message,
            trailing: _chevron,
            onTap: _noop,
          ),
      ],
    );

void main() {
  setUp(() => setupComponentTest());

  // --------------------------------------------------------------------------
  // app
  // Docs: docs/components/app.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'app',
    size: _phone,
    padding: EdgeInsets.zero,
    builder: () => _screenSized(
      _phone,
      ImpaktfullUiScreen(
        title: 'Inbox',
        subtitle: '3 unread messages',
        actions: const [
          ImpaktfullUiIconButton(onTap: _noop, asset: _search),
        ],
        bottomChild: ImpaktfullUiBottomNavigation(
          items: _bottomNavigationItems(selected: 2),
        ),
        child: SingleChildScrollView(child: _messageList()),
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // screen
  // Docs: docs/components/screen.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'screen',
    size: _phone,
    padding: EdgeInsets.zero,
    builder: () => _screenSized(
      _phone,
      ImpaktfullUiScreen(
        title: 'Edit profile',
        onBackTapped: _noop,
        actions: const [
          ImpaktfullUiIconButton(onTap: _noop, asset: _gear),
        ],
        bottomChild: const ImpaktfullUiBottomActions(
          children: [
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.primary,
              title: 'Save',
              fullWidth: true,
              onTap: _noop,
            ),
          ],
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ImpaktfullUiAutoLayout.vertical(
            spacing: 16,
            children: [
              ImpaktfullUiInputField(
                label: 'First name',
                value: 'Jane',
                onChanged: (_) {},
              ),
              ImpaktfullUiInputField(
                label: 'Last name',
                value: 'Doe',
                onChanged: (_) {},
              ),
              ImpaktfullUiInputField(
                label: 'Email',
                value: 'jane.doe@example.com',
                onChanged: (_) {},
              ),
              ImpaktfullUiInputField(
                label: 'Phone',
                value: '+32 470 12 34 56',
                onChanged: (_) {},
              ),
              ImpaktfullUiInputField(
                label: 'Company',
                value: 'Acme Inc.',
                onChanged: (_) {},
              ),
            ],
          ),
        ),
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // adaptive-screen
  // Docs: docs/components/adaptive-screen.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'adaptive-screen',
    size: _phone,
    padding: EdgeInsets.zero,
    builder: () => _screenSized(
      _phone,
      ImpaktfullUiAdaptiveScreen(
        title: 'Projects',
        subtitle: '6 active projects',
        badge: 'Beta',
        actions: const [
          ImpaktfullUiAdaptiveNavBarActionItem(
            title: 'Settings',
            asset: _gear,
            onTap: _noop,
          ),
        ],
        floatingActionButton: const ImpaktfullUiFloatingActionButton(
          asset: _plus,
          onTap: _noop,
        ),
        builder: (context) => SingleChildScrollView(
          child: ImpaktfullUiSeparatedColumn(
            children: [
              for (final project in [
                'Website redesign',
                'Mobile app',
                'Marketing campaign',
                'Customer portal',
                'Design system',
                'Annual report',
                'Onboarding flow',
                'Partner program',
              ])
                ImpaktfullUiListItem(
                  leading: _folder,
                  title: project,
                  trailing: _chevron,
                  onTap: _noop,
                ),
            ],
          ),
        ),
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // unified-screen-layout
  // Docs: docs/components/unified-screen-layout.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'unified-screen-layout',
    size: _phone,
    padding: EdgeInsets.zero,
    builder: () => _screenSized(
      _phone,
      Builder(
        builder: (context) {
          final theme = ImpaktfullUiTheme.of(context);
          return ImpaktfullUiUnifiedScreenLayout(
            topBuilder: (context) => Center(
              child: Text(
                'Welcome back',
                style: theme.textStyles.onCanvas.display.small,
              ),
            ),
            centerChild: ImpaktfullUiAutoLayout.vertical(
              spacing: 16,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ImpaktfullUiInputField(
                  label: 'Email',
                  value: 'jane.doe@example.com',
                  onChanged: (_) {},
                ),
                ImpaktfullUiInputField(
                  label: 'Password',
                  value: 'password',
                  obscureText: true,
                  onChanged: (_) {},
                ),
                const ImpaktfullUiButton(
                  type: ImpaktfullUiButtonType.primary,
                  title: 'Log in',
                  fullWidth: true,
                  onTap: _noop,
                ),
              ],
            ),
            bottomBuilder: (context) => Center(
              child: Text(
                'By logging in you agree to our terms',
                style: theme.textStyles.onCanvasSecondary.text.small,
              ),
            ),
          );
        },
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // master-detail
  // Docs: docs/components/master-detail.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'master-detail',
    size: _phone,
    padding: EdgeInsets.zero,
    builder: () => _screenSized(
      _phone,
      ImpaktfullUiMasterDetail(
        title: 'Contacts',
        actions: const [
          ImpaktfullUiAdaptiveNavBarActionItem(
            title: 'Add',
            asset: _plus,
            onTap: _noop,
          ),
        ],
        onCloseDetail: _noop,
        emptyDetail: const Center(child: Text('Select a contact')),
        navigation: ImpaktfullUiSeparatedColumn(
          children: [
            for (final (name, email) in [
              ('Jane Doe', 'jane.doe@example.com'),
              ('John Smith', 'john.smith@example.com'),
              ('Emma Wilson', 'emma.wilson@example.com'),
              ('Liam Brown', 'liam.brown@example.com'),
              ('Olivia Martin', 'olivia.martin@example.com'),
              ('Noah Davis', 'noah.davis@example.com'),
            ])
              ImpaktfullUiListItem(
                leading: _user,
                title: name,
                subtitle: email,
                trailing: _chevron,
                onTap: _noop,
              ),
          ],
        ),
        detail: (context) => null,
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // introduction
  // Docs: docs/components/introduction.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'introduction',
    size: _phone,
    padding: EdgeInsets.zero,
    builder: () => _screenSized(
      _phone,
      const ImpaktfullUiIntroduction(
        onSkip: _noop,
        onDone: _noop,
        pages: [
          ImpaktfullUiIntroductionPage(
            title: 'Welcome',
            subtitle: 'Plan your projects and keep your team in sync.',
            asset: _calendar,
          ),
          ImpaktfullUiIntroductionPage(
            title: 'Stay up to date',
            subtitle: 'Get a notification when something changes.',
            asset: _bell,
          ),
          ImpaktfullUiIntroductionPage(
            title: 'Ready?',
            subtitle: 'Create your first project.',
            asset: _folder,
          ),
        ],
      ),
    ),
  );

  final snackyControllers = <SnackyController>[];
  // --------------------------------------------------------------------------
  // snacky-configurator
  // Docs: docs/components/snacky-configurator.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'snacky-configurator',
    size: const Size(390, 130),
    padding: EdgeInsets.zero,
    builder: () {
      final controller = SnackyController();
      snackyControllers.add(controller);
      return _screenSized(
        const Size(390, 130),
        ImpaktfullUiSnackyConfigurator(
          snackyController: controller,
          // snacky shows its snacks in the overlay of the navigator of the
          // app.
          app: Navigator(
            onGenerateRoute: (settings) => PageRouteBuilder<void>(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  const SizedBox.expand(),
            ),
          ),
        ),
      );
    },
    pumpBeforeTest: (tester) async {
      for (final controller in snackyControllers) {
        controller.showMessage(
          (context) => const Snacky(
            title: 'Saved',
            subtitle: 'Your changes are saved',
            type: SnackyType.success,
            canBeClosed: true,
            openUntillClosed: true,
          ),
        );
      }
      await tester.pumpAndSettle();
    },
  );

  // --------------------------------------------------------------------------
  // theme
  // Docs: docs/components/theme.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'theme',
    size: const Size(380, 260),
    builder: () => Builder(
      builder: (context) {
        final theme = ImpaktfullUiTheme.of(context);
        final colors = theme.colors;
        return ImpaktfullUiCard(
          child: ImpaktfullUiAutoLayout.vertical(
            spacing: 16,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ImpaktfullUiAutoLayout.horizontal(
                spacing: 8,
                children: [
                  for (final color in [
                    colors.primary,
                    colors.accent,
                    colors.secondary,
                    colors.success,
                    colors.warning,
                    colors.error,
                    colors.info,
                  ])
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: theme.dimens.borderRadiusSmall,
                        border: Border.all(color: colors.border),
                      ),
                    ),
                ],
              ),
              Text('Display', style: theme.textStyles.onCard.display.small),
              Text(
                'The quick brown fox jumps over the lazy dog.',
                style: theme.textStyles.onCard.text.medium,
              ),
              Text(
                'Secondary text for supporting details',
                style: theme.textStyles.onCardSecondary.text.small,
              ),
            ],
          ),
        );
      },
    ),
  );

  // --------------------------------------------------------------------------
  // nav-bar
  // Docs: docs/components/nav-bar.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'nav-bar',
    size: const Size(390, 156),
    padding: const EdgeInsets.symmetric(vertical: 12),
    builder: () => const ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      mainAxisSize: MainAxisSize.min,
      children: [
        ImpaktfullUiNavBar(
          title: 'Settings',
          subtitle: 'Jane Doe',
          onBackTapped: _noop,
          actions: [
            ImpaktfullUiIconButton(onTap: _noop, asset: _pencil),
            ImpaktfullUiIconButton(onTap: _noop, asset: _gear),
          ],
        ),
        ImpaktfullUiNavBar(
          title: 'Reports',
          badge: 'Beta',
          onDrawerTapped: _noop,
        ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // adaptive-nav-bar
  // Docs: docs/components/adaptive-nav-bar.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'adaptive-nav-bar',
    size: const Size(390, 120),
    padding: EdgeInsets.zero,
    alignment: Alignment.topCenter,
    builder: () => _screenSized(
      const Size(390, 120),
      ImpaktfullUiAdaptiveNavBar(
        title: 'Inbox',
        subtitle: '12 unread messages',
        onBackTapped: _noop,
        actions: const [
          ImpaktfullUiAdaptiveNavBarActionItem(
            title: 'New message',
            asset: _plus,
            onTap: _noop,
          ),
        ],
        bottomChild: ImpaktfullUiHorizontalTabs<int>(
          value: 0,
          onChanged: (_) {},
          tabs: [
            ImpaktfullUiHorizontalTabConfig(title: 'All', value: 0),
            ImpaktfullUiHorizontalTabConfig(
              title: 'Unread',
              value: 1,
              badge: '12',
            ),
            ImpaktfullUiHorizontalTabConfig(title: 'Archived', value: 2),
          ],
        ),
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // bottom-navigation
  // Docs: docs/components/bottom-navigation.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'bottom-navigation',
    size: const Size(390, 96),
    padding: const EdgeInsets.symmetric(vertical: 16),
    builder: () => ImpaktfullUiBottomNavigation(
      items: _bottomNavigationItems(),
    ),
  );

  // --------------------------------------------------------------------------
  // bottom-navigation-floating
  // Docs: docs/components/bottom-navigation.mdx
  // --------------------------------------------------------------------------
  docsScreenshot(
    'bottom-navigation-floating',
    size: const Size(390, 320),
    padding: EdgeInsets.zero,
    builder: () => _screenSized(
      const Size(390, 320),
      Builder(
        builder: (context) => ImpaktfullUiScreen(
          bottomChild: ImpaktfullUiBottomNavigation(
            theme: ImpaktfullUiFloatingBottomNavigationTheme.fromTheme(
              ImpaktfullUiTheme.of(context),
            ),
            onActionTapped: _noop,
            items: _bottomNavigationItems(),
          ),
          child: SingleChildScrollView(child: _messageList()),
        ),
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // sidebar-navigation
  // Docs: docs/components/sidebar-navigation.mdx
  // README: the component tour
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'sidebar-navigation',
    size: const Size(280, 480),
    padding: EdgeInsets.zero,
    builder: () => Builder(
      builder: (context) => ImpaktfullUiSidebarNavigation(
        width: 280,
        header: Text(
          'Acme Inc.',
          style: ImpaktfullUiTheme.of(context).textStyles.onCard.text.large,
        ),
        items: const [
          ImpaktfullUiSidebarNavigationItem(
            leading: _squares,
            title: 'Dashboard',
            isSelected: true,
            onTap: _noop,
          ),
          ImpaktfullUiSidebarNavigationItem(
            leading: _folder,
            title: 'Projects',
            onTap: _noop,
          ),
          ImpaktfullUiSidebarNavigationItem(
            leading: _users,
            title: 'Team',
            onTap: _noop,
          ),
          ImpaktfullUiSidebarNavigationItem(
            leading: _calendar,
            title: 'Calendar',
            onTap: _noop,
          ),
          ImpaktfullUiSidebarNavigationItem(
            leading: _chart,
            title: 'Reports',
            onTap: _noop,
          ),
        ],
        footerItems: const [
          ImpaktfullUiSidebarNavigationItem(
            leading: _gear,
            title: 'Settings',
            onTap: _noop,
          ),
          ImpaktfullUiSidebarNavigationItem(
            leading: _question,
            title: 'Help',
            onTap: _noop,
          ),
        ],
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // tab-bar
  // Docs: docs/components/tab-bar.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'tab-bar',
    size: const Size(390, 100),
    builder: () => DefaultTabController(
      length: 3,
      child: Builder(
        builder: (context) {
          final controller = DefaultTabController.of(context);
          return ImpaktfullUiTabBar(
            controller: controller,
            items: [
              for (final (index, title) in [
                (0, 'Overview'),
                (1, 'Activity'),
                (2, 'Settings'),
              ])
                ImpaktfullUiTabBarItem(
                  title: title,
                  index: index,
                  controller: controller,
                ),
            ],
          );
        },
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // horizontal-tab
  // Docs: docs/components/horizontal-tab.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'horizontal-tab',
    size: const Size(390, 100),
    builder: () => ImpaktfullUiHorizontalTabs<int>(
      value: 0,
      onChanged: (_) {},
      tabs: [
        ImpaktfullUiHorizontalTabConfig(title: 'Overview', value: 0),
        ImpaktfullUiHorizontalTabConfig(title: 'Inbox', value: 1, badge: '12'),
        ImpaktfullUiHorizontalTabConfig(
          title: 'Errors',
          value: 2,
          badge: '3',
          badgeType: ImpaktfullUiBadgeType.error,
        ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // pagination
  // Docs: docs/components/pagination.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'pagination',
    size: const Size(390, 100),
    builder: () => ImpaktfullUiPagination(
      page: 2,
      itemsPerPage: 10,
      amountOfItems: 45,
      onPageChanged: (_) {},
    ),
  );

  // --------------------------------------------------------------------------
  // breadcrumbs
  // Docs: docs/components/breadcrumbs.mdx
  // --------------------------------------------------------------------------
  docsScreenshot(
    'breadcrumbs',
    size: const Size(390, 130),
    builder: () => ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        ImpaktfullUiBreadcrumbs(
          items: [
            ImpaktfullUiBreadcrumbItem(
              title: 'Home',
              leading: const ImpaktfullUiAsset.icon(PhosphorIconsRegular.house),
              onTap: _noop,
            ),
            const ImpaktfullUiBreadcrumbItem(title: 'Settings', onTap: _noop),
            const ImpaktfullUiBreadcrumbItem(title: 'Profile'),
          ],
        ),
        const ImpaktfullUiBreadcrumbs(
          maxItems: 3,
          items: [
            ImpaktfullUiBreadcrumbItem(title: 'Home', onTap: _noop),
            ImpaktfullUiBreadcrumbItem(title: 'Projects', onTap: _noop),
            ImpaktfullUiBreadcrumbItem(title: 'Website', onTap: _noop),
            ImpaktfullUiBreadcrumbItem(title: 'Pages', onTap: _noop),
            ImpaktfullUiBreadcrumbItem(title: 'About'),
          ],
        ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // stepper
  // Docs: docs/components/stepper.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'stepper',
    size: const Size(420, 150),
    builder: () => ImpaktfullUiAutoLayout.vertical(
      spacing: 32,
      mainAxisSize: MainAxisSize.min,
      children: [
        ImpaktfullUiStepper.simple(currentStep: 2, amountOfSteps: 4),
        const ImpaktfullUiStepper(
          items: [
            ImpaktfullUiStepperItem(
              isCompleted: true,
              title: 'Account',
              subtitle: 'Your email',
            ),
            ImpaktfullUiStepperItem(
              isCompleted: false,
              title: 'Profile',
              subtitle: 'Your name',
            ),
            ImpaktfullUiStepperItem(
              isCompleted: false,
              title: 'Done',
              subtitle: 'Get started',
            ),
          ],
        ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // bottom-actions
  // Docs: docs/components/bottom-actions.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'bottom-actions',
    size: const Size(390, 136),
    padding: EdgeInsets.zero,
    alignment: Alignment.bottomCenter,
    builder: () => const ImpaktfullUiBottomActions(
      children: [
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.primary,
          title: 'Continue',
          fullWidth: true,
          onTap: _noop,
        ),
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.secondaryGrey,
          title: 'Cancel',
          fullWidth: true,
          onTap: _noop,
        ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // command-menu
  // Docs: docs/components/command-menu.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'command-menu',
    size: const Size(520, 460),
    padding: EdgeInsets.zero,
    // The input field has autofocus: without focus, both panels look alike.
    pumpBeforeTest: (tester) async {
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
    },
    builder: () => ImpaktfullUiCommandMenuWindow(
      value: 'pro',
      onChanged: (_) {},
      onCloseWindow: _noop,
      bottomBuilder: (context) => const SingleChildScrollView(
        child: ImpaktfullUiSeparatedColumn(
          children: [
            ImpaktfullUiListItem(
              leading: _folder,
              title: 'Open projects',
              onTap: _noop,
            ),
            ImpaktfullUiListItem(
              leading: _plus,
              title: 'Create project',
              onTap: _noop,
            ),
            ImpaktfullUiListItem(
              leading: _user,
              title: 'Edit profile',
              onTap: _noop,
            ),
          ],
        ),
      ),
    ),
  );
}

void _noop() {}
