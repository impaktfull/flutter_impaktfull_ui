// The code examples of the catalog of the example app.
//
// Each entry is the first ```dart example of the docs page of its component,
// `docs/components/<key>.mdx`, copied as it is. The catalog shows it on the
// page of a component that has no playground (`/catalog/<slug>`), next to the
// variants and a link to the docs. Change the example on the docs page and
// here together: example/test/catalog/catalog_snippets_docs_test.dart fails
// when they differ.

const catalogSnippets = <String, String>{
  // docs/components/accordion.mdx
  'accordion': r'''
ImpaktfullUiAccordion(
  title: 'How do I reset my password?',
  expanded: _isExpanded,
  onExpansionChanged: (value) => setState(() => _isExpanded = value),
  expandedBuilder: (context) => const Padding(
    padding: EdgeInsets.all(16),
    child: Text('Tap "Forgot password" on the login screen.'),
  ),
)''',
  // docs/components/action-menu.mdx
  'action-menu': r'''
ImpaktfullUiActionMenu(
  items: [
    ImpaktfullUiMenuItem(title: 'Edit', onTap: _onEditTapped),
    ImpaktfullUiMenuItem(title: 'Duplicate', onTap: _onDuplicateTapped),
    const ImpaktfullUiMenuDivider(),
    ImpaktfullUiMenuItem(
      title: 'Delete',
      isDestructive: true,
      onTap: _onDeleteTapped,
    ),
  ],
)''',
  // docs/components/adaptive-nav-bar.mdx
  'adaptive-nav-bar': r'''
ImpaktfullUiAdaptiveNavBar(
  title: 'Projects',
  subtitle: '12 projects',
  badge: 'Beta',
  onBackTapped: () => Navigator.of(context).pop(),
  actions: [
    ImpaktfullUiAdaptiveNavBarActionItem(
      title: 'Add',
      asset: theme.assets.icons.add,
      onTap: _onAddTapped,
    ),
    ImpaktfullUiAdaptiveNavBarActionItem(
      title: 'Delete',
      asset: theme.assets.icons.delete,
      type: ImpaktfullUiAdaptiveNavBarActionItemType.destructiveSecondary,
      onAsyncTap: _onDeleteTapped,
    ),
  ],
)''',
  // docs/components/adaptive-page-route.mdx
  'adaptive-page-route': r'''
Navigator.of(context).push(
  ImpaktfullUiAdaptivePageRoute.create<void>(
    builder: (context) => const SettingsScreen(),
    settings: const RouteSettings(name: '/settings'),
  ),
);''',
  // docs/components/adaptive-safe-area.mdx
  'adaptive-safe-area': r'''
ImpaktfullUiAdaptiveSafeArea(
  bottom: false,
  child: const MyHeader(),
)''',
  // docs/components/adaptive-screen.mdx
  'adaptive-screen': r'''
ImpaktfullUiAdaptiveScreen(
  title: 'Projects',
  badge: 'Beta',
  onBackTapped: () => Navigator.of(context).pop(),
  actions: [
    ImpaktfullUiAdaptiveNavBarActionItem(
      title: 'Add',
      asset: theme.assets.icons.add,
      onTap: _onAddTapped,
    ),
  ],
  builder: (context) => const ProjectList(),
  largeBuilder: (context) => const ProjectGrid(),
)''',
  // docs/components/app.mdx
  'app': r'''
void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiApp(
      title: 'My App',
      impaktfullUiTheme: ImpaktfullUiTheme.getDefault(),
      impaktfullUiDarkTheme: ImpaktfullUiTheme.getDefaultDark(),
      home: const MyHomeScreen(),
    );
  }
}''',
  // docs/components/asset-widget.mdx
  'asset-widget': r'''
ImpaktfullUiAssetWidget(
  asset: theme.assets.icons.warning,
  color: theme.colors.warning,
  size: 24,
  semanticLabel: 'Warning',
)''',
  // docs/components/auto-complete.mdx
  'auto-complete': r'''
ImpaktfullUiAutoComplete<Country>(
  placeholder: 'Search a country',
  noDataLabel: 'No countries found',
  onSearchChanged: (query) => _repository.searchCountries(query),
  itemBuilder: (context, country, index, controller) => ImpaktfullUiListItem(
    title: country.name,
    onTap: () {
      setState(() => _country = country);
      controller.close(clear: true);
    },
  ),
  onItemSelected: (country, controller) {
    setState(() => _country = country);
    controller.close(clear: true);
  },
)''',
  // docs/components/auto-layout.mdx
  'auto-layout': r'''
ImpaktfullUiAutoLayout.vertical(
  spacing: 8,
  children: [
    ImpaktfullUiInputField(label: 'Email', value: _email, onChanged: _onEmailChanged),
    ImpaktfullUiInputField(label: 'Password', value: _password, onChanged: _onPasswordChanged),
  ],
)''',
  // docs/components/avatar.mdx
  'avatar': r'''
ImpaktfullUiAvatar(
  url: user.pictureUrl,
  semanticLabel: user.name,
  onTap: _onProfileTapped,
)''',
  // docs/components/badge.mdx
  'badge': r'''
const ImpaktfullUiBadge(
  type: ImpaktfullUiBadgeType.success,
  title: 'Active',
)''',
  // docs/components/bar-chart.mdx
  'bar-chart': r'''
ImpaktfullUiBarChart(
  semanticLabel: 'Visitors per month on desktop and mobile',
  categories: const ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
  series: const [
    ImpaktfullUiBarChartSeries(
      title: 'Desktop',
      values: [186, 305, 237, 73, 209, 214],
    ),
    ImpaktfullUiBarChartSeries(
      title: 'Mobile',
      values: [80, 200, 120, 190, 130, 140],
    ),
  ],
)''',
  // docs/components/bottom-actions.mdx
  'bottom-actions': r'''
ImpaktfullUiScreen(
  title: 'Checkout',
  bottomChild: ImpaktfullUiBottomActions(
    children: [
      ImpaktfullUiButton(
        type: ImpaktfullUiButtonType.primary,
        title: 'Continue',
        fullWidth: true,
        onTap: _onContinueTapped,
      ),
      ImpaktfullUiButton(
        type: ImpaktfullUiButtonType.secondaryGrey,
        title: 'Cancel',
        fullWidth: true,
        onTap: _onCancelTapped,
      ),
    ],
  ),
  child: const CheckoutContent(),
)''',
  // docs/components/bottom-navigation.mdx
  'bottom-navigation': r'''
ImpaktfullUiScreen(
  bottomChild: ImpaktfullUiBottomNavigation(
    items: [
      ImpaktfullUiBottomNavigationItem(
        asset: theme.assets.icons.home,
        title: 'Home',
        isSelected: _index == 0,
        onTap: () => setState(() => _index = 0),
      ),
      ImpaktfullUiBottomNavigationItem(
        asset: theme.assets.icons.user,
        title: 'Profile',
        isSelected: _index == 1,
        badgeText: '3',
        onTap: () => setState(() => _index = 1),
      ),
    ],
  ),
  child: _pages[_index],
)''',
  // docs/components/bottom-sheet.mdx
  'bottom-sheet': r'''
ImpaktfullUiBottomSheet.showSimple(
  context: context,
  title: 'Share',
  subtitle: 'Choose how you want to share',
  child: const ShareOptions(),
);''',
  // docs/components/breadcrumbs.mdx
  'breadcrumbs': r'''
ImpaktfullUiBreadcrumbs(
  items: [
    ImpaktfullUiBreadcrumbItem(
      title: 'Home',
      leading: const ImpaktfullUiAsset.icon(PhosphorIconsRegular.house),
      onTap: _onHomeTapped,
    ),
    ImpaktfullUiBreadcrumbItem(title: 'Settings', onTap: _onSettingsTapped),
    const ImpaktfullUiBreadcrumbItem(title: 'Profile'),
  ],
)''',
  // docs/components/button.mdx
  'button': r'''
ImpaktfullUiButton(
  type: ImpaktfullUiButtonType.primary,
  title: 'Save',
  onTap: _onSaveTapped,
)''',
  // docs/components/button-group.mdx
  'button-group': r'''
ImpaktfullUiButtonGroup(
  children: [
    ImpaktfullUiButton(
      type: ImpaktfullUiButtonType.secondary,
      title: 'Day',
      onTap: () => _onPeriodTapped(Period.day),
    ),
    ImpaktfullUiButton(
      type: ImpaktfullUiButtonType.secondary,
      title: 'Week',
      onTap: () => _onPeriodTapped(Period.week),
    ),
    ImpaktfullUiIconButton(
      asset: theme.assets.icons.moreHorizontal,
      tooltip: 'More',
      onTap: _onMoreTapped,
    ),
  ],
)''',
  // docs/components/calendar.mdx
  'calendar': r'''
ImpaktfullUiCalendar(
  type: ImpaktfullUiCalendarType.week,
  selectedDate: DateTime.now(),
  events: [
    ImpaktfullUiCalendarEvent(
      title: 'Design review',
      startDate: DateTime(2026, 4, 14, 10),
      endDate: DateTime(2026, 4, 14, 12),
    ),
  ],
  onEventTapped: _onEventTapped,
)''',
  // docs/components/card.mdx
  'card': r'''
ImpaktfullUiCard(
  child: ImpaktfullUiAutoLayout.vertical(
    spacing: 4,
    children: [
      Text('Revenue', style: theme.textStyles.onCard.text.small),
      Text('€ 12.400', style: theme.textStyles.onCard.display.small),
    ],
  ),
)''',
  // docs/components/carousel.mdx
  'carousel': r'''
SizedBox(
  height: 240,
  child: ImpaktfullUiCarousel(
    autoplay: true,
    itemMargin: const EdgeInsets.symmetric(horizontal: 16),
    onItemChanged: (index) => setState(() => _index = index),
    items: [
      for (final banner in banners) _BannerCard(banner: banner),
    ],
  ),
)''',
  // docs/components/chat.mdx
  'chat': r'''
ImpaktfullUiChat(
  senderConfig: const ImpaktfullUiChatSenderConfig.oneToOne(
    me: ImpaktfullUiChatSender(id: 'me'),
    other: ImpaktfullUiChatSender(id: 'jane', name: 'Jane'),
  ),
  items: [
    // The newest message first.
    ImpaktfullUiChatItem(
      senderId: 'me',
      message: 'See you tomorrow!',
      timestamp: DateTime(2026, 3, 15, 9, 30),
    ),
    ImpaktfullUiChatItem(
      senderId: 'jane',
      message: 'Are we still on for lunch?',
      timestamp: DateTime(2026, 3, 15, 9, 12),
    ),
  ],
)''',
  // docs/components/checkbox.mdx
  'checkbox': r'''
ImpaktfullUiCheckbox(
  value: _acceptedTerms,
  onChanged: (value) => setState(() => _acceptedTerms = value),
  semanticLabel: 'Accept the terms',
)''',
  // docs/components/checkbox-list-item.mdx
  'checkbox-list-item': r'''
ImpaktfullUiCheckboxListItem(
  title: 'Email notifications',
  subtitle: 'A summary once a week',
  leading: theme.assets.icons.info,
  value: _emailNotifications,
  onChanged: (value) => setState(() => _emailNotifications = value),
)''',
  // docs/components/chip.mdx
  'chip': r'''
ImpaktfullUiWrap(
  spacing: 8,
  runSpacing: 8,
  children: [
    for (final category in categories)
      ImpaktfullUiChip(
        title: category.name,
        value: _selected.contains(category),
        onTap: () => _onCategoryTapped(category),
      ),
  ],
)''',
  // docs/components/clamped-fractionally-sized-box.mdx
  'clamped-fractionally-sized-box': r'''
ImpaktfullUiClampedFractionallySizedBox(
  widthFactor: 0.5,
  minWidth: 320,
  maxWidth: 600,
  child: _LoginForm(),
)''',
  // docs/components/cms-header.mdx
  'cms-header': r'''
ImpaktfullUiCmsHeader(
  title: 'Products',
  subtitle: '128 products',
  badge: 'Beta',
  onBackTapped: () => Navigator.of(context).pop(),
  actions: [
    ImpaktfullUiButton(
      type: ImpaktfullUiButtonType.primary,
      title: 'Add product',
      onTap: _onAddTapped,
    ),
  ],
)''',
  // docs/components/color-input-field.mdx
  'color-input-field': r'''
ImpaktfullUiColorInputField(
  label: 'Primary color',
  initialColor: _color,
  colorPickerType: ImpaktfullUiColorPickerType.simple,
  onChanged: (color) => setState(() => _color = color),
)''',
  // docs/components/color-picker.mdx
  'color-picker': r'''
ImpaktfullUiColorPicker(
  selectedColor: _color,
  showActiveColor: true,
  onChanged: (color) => setState(() => _color = color),
)''',
  // docs/components/command-menu.mdx
  'command-menu': r'''
ImpaktfullUiApp(
  title: 'My App',
  home: const MyHomeScreen(),
  builder: (context, app) => ImpaktfullUiCommandMenu(
    shortcutActivator: const SingleActivator(
      LogicalKeyboardKey.keyK,
      meta: true,
    ),
    builder: (context, theme, controller) => ImpaktfullUiCommandMenuWindow(
      onChanged: _onSearchChanged,
      onCloseWindow: controller.hide,
      hasBlurredBackground: true,
      bottomBuilder: (context) => SearchResults(query: _query),
    ),
    child: app,
  ),
)''',
  // docs/components/confetti.mdx
  'confetti': r'''
Stack(
  children: [
    const _SuccessContent(),
    Positioned.fill(
      child: ImpaktfullUiConfetti(
        repeat: false,
        randomColors: [theme.colors.accent, theme.colors.success, theme.colors.warning],
        excludedTypesWithRandom: [ImpaktfullUiConfettiType.snow, ImpaktfullUiConfettiType.leaf],
      ),
    ),
  ],
)''',
  // docs/components/container.mdx
  'container': r'''
ImpaktfullUiContainer(
  color: theme.colors.card,
  borderRadius: BorderRadius.circular(8),
  border: Border.all(color: theme.colors.border),
  padding: const EdgeInsets.all(16),
  child: const Text('Content'),
)''',
  // docs/components/context-menu.mdx
  'context-menu': r'''
ImpaktfullUiContextMenu(
  items: [
    ImpaktfullUiMenuItem(
      title: 'Copy',
      leading: const ImpaktfullUiAsset.icon(PhosphorIcons.copy),
      shortcut: 'Ctrl+C',
      onTap: _onCopyTapped,
    ),
    // Without onTap, the item is disabled.
    const ImpaktfullUiMenuItem(title: 'Move to'),
    const ImpaktfullUiMenuDivider(),
    ImpaktfullUiMenuItem(
      title: 'Delete',
      leading: const ImpaktfullUiAsset.icon(PhosphorIcons.trash),
      isDestructive: true,
      onTap: _onDeleteTapped,
    ),
  ],
  child: const FileTile(),
)''',
  // docs/components/date-input-field.mdx
  'date-input-field': r'''
ImpaktfullUiDateInputField(
  label: 'Date of birth',
  placeholder: 'Select a date',
  value: _dateOfBirth,
  firstDate: DateTime(1900),
  lastDate: DateTime.now(),
  onChanged: (value) => setState(() => _dateOfBirth = value),
)''',
  // docs/components/date-picker.mdx
  'date-picker': r'''
ImpaktfullUiDatePicker(
  selectedDate: _date,
  onDateChanged: (value) => setState(() => _date = value),
)''',
  // docs/components/date-time-picker.mdx
  'date-time-picker': r'''
ImpaktfullUiDateTimePicker(
  value: _startsAt,
  onChanged: (value) => setState(() => _startsAt = value),
)''',
  // docs/components/desktop-page-route.mdx
  'desktop-page-route': r'''
Navigator.of(context).push(
  ImpaktfullUiDesktopPageRoute<void>(
    builder: (context) => const SettingsScreen(),
  ),
);''',
  // docs/components/divider.mdx
  'divider': r'''
ImpaktfullUiDivider(
  margin: const EdgeInsets.symmetric(vertical: 8),
)''',
  // docs/components/dropdown.mdx
  'dropdown': r'''
ImpaktfullUiDropdown<String>.builder(
  buttonTitle: 'Sort by',
  items: const [
    ImpaktfullUiDropdownItem(title: 'Name', value: 'name'),
    ImpaktfullUiDropdownItem(title: 'Date', value: 'date'),
  ],
  noDataLabel: 'No options',
  itemBuilder: (context, item, index, controller) => ImpaktfullUiSimpleListItem(
    title: item.title,
    onTap: () {
      _onSortChanged(item.value);
      controller.close();
    },
  ),
)''',
  // docs/components/file-picker.mdx
  'file-picker': r'''
ImpaktfullUiFilePicker(
  title: 'Click to upload',
  subtitle: 'SVG, PNG, JPG or GIF (max. 800x400px)',
  data: _file == null
      ? null
      : ImpaktfullUiFilePickerData(
          title: _file!.name,
          subtitle: 'Uploading',
          size: _file!.size,
          progress: _progress,
        ),
  onTap: _onPickFileTapped,
  onDeleteTapped: _onDeleteFileTapped,
  onRetryTapped: _uploadFailed ? _onRetryTapped : null,
)''',
  // docs/components/floating-action-button.mdx
  'floating-action-button': r'''
ImpaktfullUiFloatingActionButton(
  asset: theme.assets.icons.add,
  title: 'New message',
  expanded: !_isScrolled,
  onTap: _onNewMessageTapped,
)''',
  // docs/components/fluid-padding.mdx
  'fluid-padding': r'''
ImpaktfullUiFluidPadding(
  topPadding: 16,
  bottomPadding: 16,
  child: _Content(),
)''',
  // docs/components/focus-feedback.mdx
  'focus-feedback': r'''
ImpaktfullUiFocusFeedback(
  hasFocus: _focusNode.hasFocus,
  borderRadius: BorderRadius.circular(8),
  child: _MyFocusableField(focusNode: _focusNode),
)''',
  // docs/components/gallery.mdx
  'gallery': r'''
ImpaktfullUiGallery(
  noDataLabel: 'No photos yet',
  items: [
    for (final photo in photos)
      ImpaktfullUiGalleryItem.image(
        imageUrl: photo.url,
        title: photo.title,
        description: photo.description,
      ),
  ],
)''',
  // docs/components/grid-view.mdx
  'grid-view': r'''
ImpaktfullUiGridView<Photo>.builder(
  items: photos,
  isLoading: isLoading,
  spacing: 8,
  padding: const EdgeInsets.all(16),
  crossAxisCount: (context, config) => config.maxWidth > 800 ? 4 : 2,
  itemBuilder: (context, photo, index) => ImpaktfullUiNetworkImage(url: photo.url),
  placeholderData: const ImpaktfullUiGridViewPlaceholderData(
    title: 'No photos yet',
  ),
  onRefresh: _onRefresh,
)''',
  // docs/components/horizontal-tab.mdx
  'horizontal-tab': r'''
ImpaktfullUiHorizontalTabs<InboxFilter>(
  value: _filter,
  onChanged: (filter) => setState(() => _filter = filter),
  tabs: [
    ImpaktfullUiHorizontalTabConfig(
      title: 'Overview',
      value: InboxFilter.overview,
    ),
    ImpaktfullUiHorizontalTabConfig(
      title: 'Inbox',
      value: InboxFilter.inbox,
      badge: '12',
    ),
    ImpaktfullUiHorizontalTabConfig(
      title: 'Errors',
      value: InboxFilter.errors,
      badge: '3',
      badgeType: ImpaktfullUiBadgeType.error,
    ),
  ],
)''',
  // docs/components/hover-feedback.mdx
  'hover-feedback': r'''
final theme = ImpaktfullUiTheme.of(context);
ImpaktfullUiHoverFeedback(
  builder: (context, isHovered) => Container(
    color: isHovered ? theme.colors.accent : theme.colors.card,
    padding: const EdgeInsets.all(16),
    child: const Text('Hover me'),
  ),
)''',
  // docs/components/icon-button.mdx
  'icon-button': r'''
ImpaktfullUiIconButton(
  asset: theme.assets.icons.add,
  tooltip: 'Add',
  onTap: _onAddTapped,
)''',
  // docs/components/image-crop.mdx
  'image-crop': r'''
ImpaktfullUiImageCrop(
  size: 300,
  imageUrl: user.avatarUrl,
  cropOverlay: const ImpaktfullUiImageCropCircleOverlay(),
  onCropped: (pngBytes) => _repository.uploadAvatar(pngBytes),
)''',
  // docs/components/input-field.mdx
  'input-field': r'''
ImpaktfullUiInputField(
  label: 'Email',
  placeholder: 'name@example.com',
  value: _email,
  textInputType: TextInputType.emailAddress,
  autofill: const [AutofillHints.email],
  onChanged: (value) => setState(() => _email = value),
)''',
  // docs/components/introduction.mdx
  'introduction': r'''
ImpaktfullUiScreen(
  child: ImpaktfullUiIntroduction(
    pages: [
      ImpaktfullUiIntroductionPage(
        asset: theme.assets.icons.home,
        title: 'Welcome',
        subtitle: 'Everything you need to build your app, in one library.',
      ),
      const ImpaktfullUiIntroductionPage(
        title: 'Ready?',
        subtitle: 'Let us get started.',
      ),
    ],
    onSkip: _onIntroductionFinished,
    onDone: _onIntroductionFinished,
  ),
)''',
  // docs/components/kbd.mdx
  'kbd': r'''
const ImpaktfullUiKbd(keys: ['Ctrl', 'K'])''',
  // docs/components/line-chart.mdx
  'line-chart': r'''
ImpaktfullUiLineChart<DateTime, double>(
  height: 120,
  semanticLabel: 'Revenue of the last 6 months, rising from 10k to 25k',
  data: [
    ImpaktfullUiLineChartItemData(
      points: [
        for (final entry in _revenue)
          ImpaktfullUiLineChartItemDataItem(x: entry.month, y: entry.amount),
      ],
      offsetBuilder: (month, amount) => Offset(
        month.millisecondsSinceEpoch.toDouble(),
        amount,
      ),
      style: ImpaktfullUiLineChartItemStyle(
        isCurved: true,
        gradientEnabled: true,
      ),
    ),
  ],
)''',
  // docs/components/list-item.mdx
  'list-item': r'''
ImpaktfullUiListItem(
  title: 'Settings',
  subtitle: 'Notifications, language and privacy',
  leading: theme.assets.icons.settings,
  onTap: _onSettingsTapped,
)''',
  // docs/components/list-view.mdx
  'list-view': r'''
ImpaktfullUiListView<User>.builder(
  items: users,
  isLoading: isLoading,
  spacing: 8,
  padding: const EdgeInsets.all(16),
  itemBuilder: (context, user, index) => ImpaktfullUiSimpleListItem(
    title: user.name,
    onTap: () => _onUserTapped(user),
  ),
  placeholderData: const ImpaktfullUiListViewPlaceholderData(
    title: 'No users found',
  ),
  onRefresh: _onRefresh,
)''',
  // docs/components/loading-error-data.mdx
  'loading-error-data': r'''
ImpaktfullUiLoadingErrorData<Project>(
  isLoading: _isLoading,
  items: _projects,
  errorTitle: _error == null ? null : 'Something went wrong',
  errorMessage: _error,
  errorActions: [
    ImpaktfullUiButton(
      type: ImpaktfullUiButtonType.secondary,
      title: 'Retry',
      onTap: _onRetryTapped,
    ),
  ],
  noDataTitle: 'No projects yet',
  noDataMessage: 'Create a project to get started',
  builder: (context) => ProjectList(projects: _projects),
)''',
  // docs/components/loading-indicator.mdx
  'loading-indicator': r'''
const Center(
  child: ImpaktfullUiLoadingIndicator(
    semanticLabel: 'Loading messages',
  ),
)''',
  // docs/components/markdown.mdx
  'markdown': r'''
ImpaktfullUiMarkdown(
  data: '# Release notes\n\nA **new** look for the [settings](https://example.com/settings).',
  onLinkTapped: (url) => launchUrl(Uri.parse(url)),
)''',
  // docs/components/master-detail.mdx
  'master-detail': r'''
ImpaktfullUiMasterDetail(
  title: 'Users',
  onCloseDetail: () => setState(() => _selectedUser = null),
  emptyDetail: const Center(child: Text('Select a user')),
  navigation: ImpaktfullUiSeparatedColumn(
    children: [
      for (final user in _users)
        ImpaktfullUiListItem(
          title: user.name,
          onTap: () => setState(() => _selectedUser = user),
        ),
    ],
  ),
  detail: (context) {
    final user = _selectedUser;
    if (user == null) return null;
    return ImpaktfullUiMasterDetailItemScreen(
      title: user.name,
      subtitle: user.email,
      child: UserDetail(user: user),
    );
  },
)''',
  // docs/components/metric.mdx
  'metric': r'''
ImpaktfullUiMetric(
  title: 'Users',
  value: '1.024',
  extraTextValue: '12%',
  leadingExtraTextValue: theme.assets.icons.arrowUp,
  impactType: ImpaktfullUiMetricImpactType.positive,
  leadingAsset: theme.assets.icons.user,
  onMoreTapped: _onMoreTapped,
)''',
  // docs/components/modal.mdx
  'modal': r'''
final deleted = await ImpaktfullUiModal.show<bool>(
  context: context,
  builder: (context) => ImpaktfullUiModal.simple(
    type: ImpaktfullUiModalType.danger,
    title: 'Delete project',
    content: 'Are you sure you want to delete this project?',
    secondaryActionTitle: 'Cancel',
    onSecondaryActionTapped: () => Navigator.of(context).pop(false),
    primaryActionTitle: 'Delete',
    onPrimaryActionTapped: () => Navigator.of(context).pop(true),
  ),
);''',
  // docs/components/morse-code-touch-feedback.mdx
  'morse-code-touch-feedback': r'''
ImpaktfullUiMorseCodeTouchFeedback(
  text: 'sos',
  onTap: _onOpenDebugScreen,
  child: const Text('impaktfull'),
)''',
  // docs/components/nav-bar.mdx
  'nav-bar': r'''
ImpaktfullUiNavBar(
  title: 'Projects',
  subtitle: '12 projects',
  onBackTapped: () => Navigator.of(context).pop(),
  actions: [
    ImpaktfullUiIconButton(
      asset: theme.assets.icons.add,
      tooltip: 'Add project',
      onTap: _onAddTapped,
    ),
  ],
)''',
  // docs/components/network-image.mdx
  'network-image': r'''
ImpaktfullUiNetworkImage(
  url: product.imageUrl,
  width: 120,
  height: 120,
  fit: BoxFit.cover,
  semanticLabel: product.name,
)''',
  // docs/components/notification.mdx
  'notification': r'''
ImpaktfullUiNotification.show(
  title: 'Profile saved',
  subtitle: 'Your changes are visible to your team.',
  type: ImpaktfullUiNotificationType.success,
  context: context,
)''',
  // docs/components/notification-badge.mdx
  'notification-badge': r'''
ImpaktfullUiNotificationBadge(
  show: unreadCount > 0,
  text: unreadCount > 99 ? '99+' : '$unreadCount',
  color: null,
  child: ImpaktfullUiAssetWidget(
    asset: theme.assets.icons.list,
  ),
)''',
  // docs/components/number-input.mdx
  'number-input': r'''
ImpaktfullUiNumberInput<int>(
  label: 'Quantity',
  value: _quantity,
  min: 1,
  max: 99,
  onChanged: (value) => setState(() => _quantity = value),
)''',
  // docs/components/option-selector.mdx
  'option-selector': r'''
final country = await ImpaktfullUiOptionSelector.show<Country>(
  context: context,
  title: 'Country',
  options: _countries,
  value: _country,
  titleBuilder: (country) => country.name,
);
if (country != null) setState(() => _country = country);''',
  // docs/components/pagination.mdx
  'pagination': r'''
ImpaktfullUiPagination(
  page: _page,
  itemsPerPage: 20,
  amountOfItems: 200,
  onPageChanged: (page) => setState(() => _page = page),
)''',
  // docs/components/password-strength-indicator.mdx
  'password-strength-indicator': r'''
ImpaktfullUiPasswordStrengthIndicator(
  strengthIndicatorIndex: _strength, // null, or 0 (weak) to 3 (strong)
  requirements: [
    ImpaktfullUiPasswordStrengthIndicatorRequirement(
      requirement: 'At least 8 characters',
      isMet: _password.length >= 8,
    ),
    ImpaktfullUiPasswordStrengthIndicatorRequirement(
      requirement: 'At least 1 number',
      isMet: _password.contains(RegExp(r'\d')),
    ),
  ],
)''',
  // docs/components/pie-chart.mdx
  'pie-chart': r'''
ImpaktfullUiPieChart.donut(
  semanticLabel: 'Storage: 64 GB of 128 GB used',
  centerTitle: '64 GB',
  centerSubtitle: 'of 128 GB',
  valueFormatter: (value) => '${value.toStringAsFixed(1)} GB',
  segments: const [
    ImpaktfullUiPieChartSegment(title: 'Photos', value: 25.6),
    ImpaktfullUiPieChartSegment(title: 'Videos', value: 16),
    ImpaktfullUiPieChartSegment(title: 'Apps', value: 12.8),
    ImpaktfullUiPieChartSegment(title: 'Other', value: 9.6),
  ],
)''',
  // docs/components/pin-code.mdx
  'pin-code': r'''
SizedBox(
  height: 400,
  child: ImpaktfullUiPinCode(
    code: _code,
    length: 6,
    onChanged: (code) => setState(() => _code = code),
    onSubmitted: (code) => _unlock(code),
  ),
)''',
  // docs/components/placeholder.mdx
  'placeholder': r'''
ImpaktfullUiPlaceholder(
  title: 'No projects yet',
  subtitle: 'Create a project to get started',
  actions: [
    ImpaktfullUiButton(
      type: ImpaktfullUiButtonType.primary,
      title: 'Create project',
      leadingAsset: theme.assets.icons.add,
      onTap: _onCreateProjectTapped,
    ),
  ],
)''',
  // docs/components/popover.mdx
  'popover': r'''
ImpaktfullUiPopover(
  semanticLabel: 'Help',
  builder: (context) => const Text('Synced every 5 minutes.'),
  child: const ImpaktfullUiAssetWidget(
    asset: ImpaktfullUiAsset.icon(PhosphorIcons.info),
  ),
)''',
  // docs/components/progress-indicator.mdx
  'progress-indicator': r'''
ImpaktfullUiProgressIndicator(
  value: 0.4,
  showText: true,
  semanticLabel: 'Upload',
)''',
  // docs/components/radio-button.mdx
  'radio-button': r'''
Row(
  children: [
    for (final plan in Plan.values)
      ImpaktfullUiRadioButton<Plan>(
        value: plan,
        groupValue: _plan,
        onChanged: (value) => setState(() => _plan = value),
        semanticLabel: plan.name,
      ),
  ],
)''',
  // docs/components/radio-button-list-item.mdx
  'radio-button-list-item': r'''
Column(
  children: [
    for (final sortOrder in SortOrder.values)
      ImpaktfullUiRadioButtonListItem<SortOrder>(
        title: sortOrder.title,
        value: sortOrder,
        groupValue: _sortOrder,
        onChanged: (value) => setState(() => _sortOrder = value),
      ),
  ],
)''',
  // docs/components/range-slider.mdx
  'range-slider': r'''
ImpaktfullUiRangeSlider(
  value: _price,
  min: 0,
  max: 100,
  divisions: 20,
  semanticLabel: 'Price',
  semanticFormatterCallback: (value) => '${value.round()} euro',
  onChanged: (value) => setState(() => _price = value),
)''',
  // docs/components/rating.mdx
  'rating': r'''
ImpaktfullUiRating(
  value: _rating,
  semanticLabel: 'Your rating',
  onChanged: (value) => setState(() => _rating = value),
)''',
  // docs/components/refresh-indicator.mdx
  'refresh-indicator': r'''
ImpaktfullUiRefreshIndicator(
  onRefresh: () async => _repository.loadMessages(),
  child: ListView.builder(
    itemCount: _messages.length,
    itemBuilder: (context, index) => MessageItem(message: _messages[index]),
  ),
)''',
  // docs/components/responsive-layout.mdx
  'responsive-layout': r'''
ImpaktfullUiResponsiveLayout(
  small: (context) => const _PhoneLayout(),
  large: (context) => const _DesktopLayout(),
)''',
  // docs/components/responsive-row.mdx
  'responsive-row': r'''
ImpaktfullUiResponsiveRow(
  maxColumns: 1,
  mediumMaxColumns: 2,
  largeMaxColumns: 3,
  horizontalSpacing: 16,
  verticalSpacing: 16,
  children: metrics.map((metric) => _MetricCard(metric: metric)).toList(),
)''',
  // docs/components/screen.mdx
  'screen': r'''
ImpaktfullUiScreen(
  title: 'Profile',
  subtitle: 'John Doe',
  onBackTapped: () => Navigator.of(context).pop(),
  actions: [
    ImpaktfullUiIconButton(
      asset: theme.assets.icons.settings,
      tooltip: 'Settings',
      onTap: _onSettingsTapped,
    ),
  ],
  floatingActionButton: ImpaktfullUiFloatingActionButton(
    asset: theme.assets.icons.add,
    onTap: _onAddTapped,
  ),
  bottomChild: ImpaktfullUiBottomActions(
    children: [
      ImpaktfullUiButton(
        type: ImpaktfullUiButtonType.primary,
        title: 'Continue',
        onTap: _onContinueTapped,
      ),
    ],
  ),
  child: const ProfileContent(),
)''',
  // docs/components/section-title.mdx
  'section-title': r'''
ImpaktfullUiSectionTitle(
  title: 'Team members',
  subtitle: 'Invite people to work on this project',
  actions: [
    ImpaktfullUiIconButton(
      asset: theme.assets.icons.add,
      tooltip: 'Invite',
      onTap: _onInviteTapped,
    ),
  ],
)''',
  // docs/components/segmented-control.mdx
  'segmented-control': r'''
ImpaktfullUiSegmentedControl<Period>(
  value: _period,
  items: Period.values,
  titleBuilder: (context, period) => period.title,
  onChanged: (period) => setState(() => _period = period),
)''',
  // docs/components/selectable-list-item.mdx
  'selectable-list-item': r'''
ImpaktfullUiSelectableListItem(
  title: 'English',
  isSelected: _language == 'en',
  onChanged: (isSelected) => setState(() => _language = 'en'),
)''',
  // docs/components/separated-column.mdx
  'separated-column': r'''
ImpaktfullUiSeparatedColumn(
  title: 'Account',
  children: [
    ImpaktfullUiSimpleListItem(title: 'Profile', onTap: _onProfileTapped),
    ImpaktfullUiSimpleListItem(title: 'Notifications', onTap: _onNotificationsTapped),
    ImpaktfullUiSimpleListItem(title: 'Log out', onTap: _onLogOutTapped),
  ],
)''',
  // docs/components/sidebar-navigation.mdx
  'sidebar-navigation': r'''
ImpaktfullUiSidebarNavigation(
  asset: theme.assets.images.logo,
  items: [
    ImpaktfullUiSidebarNavigationItem(
      leading: theme.assets.icons.home,
      title: 'Home',
      isSelected: _page == Page.home,
      onTap: () => _goTo(Page.home),
    ),
    ImpaktfullUiSidebarNavigationItem(
      leading: theme.assets.icons.settings,
      title: 'Settings',
      items: [
        ImpaktfullUiSidebarNavigationItem(
          title: 'Account',
          isSelected: _page == Page.account,
          onTap: () => _goTo(Page.account),
        ),
      ],
    ),
  ],
  footerItems: [
    ImpaktfullUiSidebarNavigationItem(
      title: 'Help',
      onTap: _onHelpTapped,
    ),
  ],
)''',
  // docs/components/skeleton.mdx
  'skeleton': r'''
const ImpaktfullUiAutoLayout.horizontal(
  spacing: 12,
  children: [
    ImpaktfullUiSkeleton.circle(width: 40, height: 40),
    Expanded(
      child: ImpaktfullUiSkeleton.factor(
        widthFactor: 0.6,
        height: 16,
      ),
    ),
  ],
)''',
  // docs/components/slider.mdx
  'slider': r'''
ImpaktfullUiSlider(
  value: _volume,
  min: 0,
  max: 10,
  step: 1,
  semanticLabel: 'Volume',
  onChanged: (value) => setState(() => _volume = value),
)''',
  // docs/components/snacky-configurator.mdx
  'snacky-configurator': r'''
SnackyController.instance.showMessage(
  (context) => const Snacky(
    title: 'Saved',
    subtitle: 'Your changes are saved',
    type: SnackyType.success,
    canBeClosed: true,
  ),
);''',
  // docs/components/status-bar.mdx
  'status-bar': r'''
ImpaktfullUiStatusBar.light(
  child: PhotoViewer(photo: photo),
)''',
  // docs/components/stepper.mdx
  'stepper': r'''
ImpaktfullUiStepper.simple(
  currentStep: 1,
  amountOfSteps: 4,
)''',
  // docs/components/switch.mdx
  'switch': r'''
ImpaktfullUiSwitch(
  value: _notifications,
  onChanged: (value) => setState(() => _notifications = value),
  semanticLabel: 'Notifications',
)''',
  // docs/components/switch-list-item.mdx
  'switch-list-item': r'''
ImpaktfullUiSwitchListItem(
  title: 'Dark mode',
  subtitle: 'Follows the system when off',
  leading: theme.assets.icons.settings,
  value: _darkMode,
  onChanged: (value) => setState(() => _darkMode = value),
)''',
  // docs/components/tab-bar.mdx
  'tab-bar': r'''
class _InboxScreenState extends State<InboxScreen>
    with SingleTickerProviderStateMixin {
  late final _controller = TabController(length: 2, vsync: this);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiScreen(
      title: 'Inbox',
      bottomNavBarChild: ImpaktfullUiTabBar(
        controller: _controller,
        items: [
          ImpaktfullUiTabBarItem(title: 'Unread', index: 0, controller: _controller),
          ImpaktfullUiTabBarItem(title: 'All', index: 1, controller: _controller),
        ],
      ),
      child: TabBarView(
        controller: _controller,
        children: const [UnreadList(), AllList()],
      ),
    );
  }
}''',
  // docs/components/table.mdx
  'table': r'''
ImpaktfullUiTable(
  columnConfig: const [
    ImpaktfullUiTableColumnConfig.fixedSize(size: 64),
    ImpaktfullUiTableColumnConfig(flex: 3),
    ImpaktfullUiTableColumnConfig(flex: 1),
  ],
  titles: [
    ImpaktfullUiTableHeaderItem.checkbox(
      isSelected: _allSelected,
      onChanged: _onAllSelectedChanged,
    ),
    ImpaktfullUiTableHeaderItem(
      title: 'Name',
      ascending: _ascending,
      onTap: _onSortTapped,
    ),
    const ImpaktfullUiTableHeaderItem(title: 'Status'),
  ],
  content: [
    for (final user in _users)
      ImpaktfullUiTableRow(
        isSelected: _selected.contains(user),
        onTap: () => _onUserTapped(user),
        columns: [
          ImpaktfullUiTableRowItem.checkbox(
            isSelected: _selected.contains(user),
            onChanged: (value) => _onUserSelectedChanged(user, value),
          ),
          ImpaktfullUiTableRowItem.text(
            title: user.name,
            subtitle: user.email,
          ),
          ImpaktfullUiTableRowItem.badge(
            title: user.status,
            badgeType: ImpaktfullUiBadgeType.success,
          ),
        ],
      ),
  ],
)''',
  // docs/components/tag-input-field.mdx
  'tag-input-field': r'''
ImpaktfullUiTagInputField(
  label: 'Topics',
  placeholder: 'Add a topic',
  hint: 'Press enter or a comma to add a topic',
  value: _topics,
  suggestions: const ['flutter', 'dart', 'firebase'],
  onChanged: (value) => setState(() => _topics = value),
)''',
  // docs/components/theme.mdx
  'theme': r'''
final theme = ImpaktfullUiTheme.of(context);
return Text('Hello', style: theme.textStyles.onCanvas.text.medium);''',
  // docs/components/time-picker.mdx
  'time-picker': r'''
ImpaktfullUiTimePicker(
  label: 'Start time',
  value: _startTime,
  onChanged: (value) => setState(() => _startTime = value),
)''',
  // docs/components/tooltip.mdx
  'tooltip': r'''
ImpaktfullUiTooltip(
  message: 'Synced 2 minutes ago',
  child: ImpaktfullUiAssetWidget(
    asset: theme.assets.icons.checkCircle,
  ),
)''',
  // docs/components/touch-feedback.mdx
  'touch-feedback': r'''
ImpaktfullUiTouchFeedback(
  borderRadius: BorderRadius.circular(8),
  tooltip: 'Open the profile',
  onTap: _onProfileTapped,
  child: const Padding(
    padding: EdgeInsets.all(16),
    child: Text('Profile'),
  ),
)''',
  // docs/components/touch-feedback-sequence.mdx
  'touch-feedback-sequence': r'''
ImpaktfullUiTouchFeedbackSequence(
  requiredTaps: 7,
  onTap: _onOpenDebugScreen,
  child: Text('Version $version'),
)''',
  // docs/components/unified-screen-layout.mdx
  'unified-screen-layout': r'''
ImpaktfullUiUnifiedScreenLayout(
  topBuilder: (context) => const Center(child: Logo()),
  centerChild: const LoginForm(),
  bottomBuilder: (context) => const TermsAndConditions(),
)''',
  // docs/components/virtual-keyboard.mdx
  'virtual-keyboard': r'''
final controller = ImpaktfullUiVirtualKeyboardTextEditController(
  config: ImpaktfullUiVirtualQwertyKeyboardConfig(),
);

ImpaktfullUiVirtualKeyboard(
  controller: controller,
  onChanged: (text) => setState(() => _name = text),
  onSubmitted: _onSubmitted,
)''',
  // docs/components/wrap.mdx
  'wrap': r'''
ImpaktfullUiWrap(
  spacing: 8,
  runSpacing: 8,
  children: tags.map((tag) => ImpaktfullUiBadge(type: ImpaktfullUiBadgeType.secondary, title: tag)).toList(),
)''',
  // docs/components/wysiwyg.mdx
  'wysiwyg': r'''
ImpaktfullUiWysiwyg(
  value: _description,
  onChanged: (value) => setState(() => _description = value),
)''',
};
