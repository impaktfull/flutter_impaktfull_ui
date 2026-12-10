// The first code example of every page in docs/components, generated from
// the docs. Shown for a component that has no playground.

const catalogSnippets = <String, String>{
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
  'adaptive-page-route': r'''
Navigator.of(context).push(
  ImpaktfullUiAdaptivePageRoute.create<void>(
    builder: (context) => const SettingsScreen(),
    settings: const RouteSettings(name: '/settings'),
  ),
);''',
  'adaptive-safe-area': r'''
ImpaktfullUiAdaptiveSafeArea(
  bottom: false,
  child: const MyHeader(),
)''',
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
  'asset-widget': r'''
ImpaktfullUiAssetWidget(
  asset: theme.assets.icons.warning,
  color: theme.colors.warning,
  size: 24,
  semanticLabel: 'Warning',
)''',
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
  'auto-layout': r'''
ImpaktfullUiAutoLayout.vertical(
  spacing: 8,
  children: [
    ImpaktfullUiInputField(label: 'Email', value: _email, onChanged: _onEmailChanged),
    ImpaktfullUiInputField(label: 'Password', value: _password, onChanged: _onPasswordChanged),
  ],
)''',
  'avatar': r'''
ImpaktfullUiAvatar(
  url: user.pictureUrl,
  semanticLabel: user.name,
  onTap: _onProfileTapped,
)''',
  'badge': r'''
const ImpaktfullUiBadge(
  type: ImpaktfullUiBadgeType.success,
  title: 'Active',
)''',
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
  'bottom-sheet': r'''
ImpaktfullUiBottomSheet.showSimple(
  context: context,
  title: 'Share',
  subtitle: 'Choose how you want to share',
  child: const ShareOptions(),
);''',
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
  'button': r'''
ImpaktfullUiButton(
  type: ImpaktfullUiButtonType.primary,
  title: 'Save',
  onTap: _onSaveTapped,
)''',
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
  'checkbox': r'''
ImpaktfullUiCheckbox(
  value: _acceptedTerms,
  onChanged: (value) => setState(() => _acceptedTerms = value),
  semanticLabel: 'Accept the terms',
)''',
  'checkbox-list-item': r'''
ImpaktfullUiCheckboxListItem(
  title: 'Email notifications',
  subtitle: 'A summary once a week',
  leading: theme.assets.icons.info,
  value: _emailNotifications,
  onChanged: (value) => setState(() => _emailNotifications = value),
)''',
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
  'clamped-fractionally-sized-box': r'''
ImpaktfullUiClampedFractionallySizedBox(
  widthFactor: 0.5,
  minWidth: 320,
  maxWidth: 600,
  child: _LoginForm(),
)''',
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
  'color-input-field': r'''
ImpaktfullUiColorInputField(
  label: 'Primary color',
  initialColor: _color,
  colorPickerType: ImpaktfullUiColorPickerType.simple,
  onChanged: (color) => setState(() => _color = color),
)''',
  'color-picker': r'''
ImpaktfullUiColorPicker(
  selectedColor: _color,
  showActiveColor: true,
  onChanged: (color) => setState(() => _color = color),
)''',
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
  'container': r'''
ImpaktfullUiContainer(
  color: theme.colors.card,
  borderRadius: BorderRadius.circular(8),
  border: Border.all(color: theme.colors.border),
  padding: const EdgeInsets.all(16),
  child: const Text('Content'),
)''',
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
  'date-input-field': r'''
ImpaktfullUiDateInputField(
  label: 'Date of birth',
  placeholder: 'Select a date',
  value: _dateOfBirth,
  firstDate: DateTime(1900),
  lastDate: DateTime.now(),
  onChanged: (value) => setState(() => _dateOfBirth = value),
)''',
  'date-picker': r'''
ImpaktfullUiDatePicker(
  selectedDate: _date,
  onDateChanged: (value) => setState(() => _date = value),
)''',
  'date-time-picker': r'''
ImpaktfullUiDateTimePicker(
  value: _startsAt,
  onChanged: (value) => setState(() => _startsAt = value),
)''',
  'desktop-page-route': r'''
Navigator.of(context).push(
  ImpaktfullUiDesktopPageRoute<void>(
    builder: (context) => const SettingsScreen(),
  ),
);''',
  'divider': r'''
ImpaktfullUiDivider(
  margin: const EdgeInsets.symmetric(vertical: 8),
)''',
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
  'floating-action-button': r'''
ImpaktfullUiFloatingActionButton(
  asset: theme.assets.icons.add,
  title: 'New message',
  expanded: !_isScrolled,
  onTap: _onNewMessageTapped,
)''',
  'fluid-padding': r'''
ImpaktfullUiFluidPadding(
  topPadding: 16,
  bottomPadding: 16,
  child: _Content(),
)''',
  'focus-feedback': r'''
ImpaktfullUiFocusFeedback(
  hasFocus: _focusNode.hasFocus,
  borderRadius: BorderRadius.circular(8),
  child: _MyFocusableField(focusNode: _focusNode),
)''',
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
  'hover-feedback': r'''
final theme = ImpaktfullUiTheme.of(context);
ImpaktfullUiHoverFeedback(
  builder: (context, isHovered) => Container(
    color: isHovered ? theme.colors.accent : theme.colors.card,
    padding: const EdgeInsets.all(16),
    child: const Text('Hover me'),
  ),
)''',
  'icon-button': r'''
ImpaktfullUiIconButton(
  asset: theme.assets.icons.add,
  tooltip: 'Add',
  onTap: _onAddTapped,
)''',
  'image-crop': r'''
ImpaktfullUiImageCrop(
  size: 300,
  imageUrl: user.avatarUrl,
  cropOverlay: const ImpaktfullUiImageCropCircleOverlay(),
  onCropped: (pngBytes) => _repository.uploadAvatar(pngBytes),
)''',
  'input-field': r'''
ImpaktfullUiInputField(
  label: 'Email',
  placeholder: 'name@example.com',
  value: _email,
  textInputType: TextInputType.emailAddress,
  autofill: const [AutofillHints.email],
  onChanged: (value) => setState(() => _email = value),
)''',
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
  'kbd': r'''
const ImpaktfullUiKbd(keys: ['Ctrl', 'K'])''',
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
  'list-item': r'''
ImpaktfullUiListItem(
  title: 'Settings',
  subtitle: 'Notifications, language and privacy',
  leading: theme.assets.icons.settings,
  onTap: _onSettingsTapped,
)''',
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
  'loading-indicator': r'''
const Center(
  child: ImpaktfullUiLoadingIndicator(
    semanticLabel: 'Loading messages',
  ),
)''',
  'markdown': r'''
ImpaktfullUiMarkdown(
  data: '# Release notes\n\nA **new** look for the [settings](https://example.com/settings).',
  onLinkTapped: (url) => launchUrl(Uri.parse(url)),
)''',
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
  'morse-code-touch-feedback': r'''
ImpaktfullUiMorseCodeTouchFeedback(
  text: 'sos',
  onTap: _onOpenDebugScreen,
  child: const Text('impaktfull'),
)''',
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
  'network-image': r'''
ImpaktfullUiNetworkImage(
  url: product.imageUrl,
  width: 120,
  height: 120,
  fit: BoxFit.cover,
  semanticLabel: product.name,
)''',
  'notification': r'''
ImpaktfullUiNotification.show(
  title: 'Profile saved',
  subtitle: 'Your changes are visible to your team.',
  type: ImpaktfullUiNotificationType.success,
  context: context,
)''',
  'notification-badge': r'''
ImpaktfullUiNotificationBadge(
  show: unreadCount > 0,
  text: unreadCount > 99 ? '99+' : '$unreadCount',
  color: null,
  child: ImpaktfullUiAssetWidget(
    asset: theme.assets.icons.list,
  ),
)''',
  'number-input': r'''
ImpaktfullUiNumberInput<int>(
  label: 'Quantity',
  value: _quantity,
  min: 1,
  max: 99,
  onChanged: (value) => setState(() => _quantity = value),
)''',
  'option-selector': r'''
final country = await ImpaktfullUiOptionSelector.show<Country>(
  context: context,
  title: 'Country',
  options: _countries,
  value: _country,
  titleBuilder: (country) => country.name,
);
if (country != null) setState(() => _country = country);''',
  'pagination': r'''
ImpaktfullUiPagination(
  page: _page,
  itemsPerPage: 20,
  amountOfItems: 200,
  onPageChanged: (page) => setState(() => _page = page),
)''',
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
  'popover': r'''
ImpaktfullUiPopover(
  semanticLabel: 'Help',
  builder: (context) => const Text('Synced every 5 minutes.'),
  child: const ImpaktfullUiAssetWidget(
    asset: ImpaktfullUiAsset.icon(PhosphorIcons.info),
  ),
)''',
  'progress-indicator': r'''
ImpaktfullUiProgressIndicator(
  value: 0.4,
  showText: true,
  semanticLabel: 'Upload',
)''',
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
  'rating': r'''
ImpaktfullUiRating(
  value: _rating,
  semanticLabel: 'Your rating',
  onChanged: (value) => setState(() => _rating = value),
)''',
  'refresh-indicator': r'''
ImpaktfullUiRefreshIndicator(
  onRefresh: () async => _repository.loadMessages(),
  child: ListView.builder(
    itemCount: _messages.length,
    itemBuilder: (context, index) => MessageItem(message: _messages[index]),
  ),
)''',
  'responsive-layout': r'''
ImpaktfullUiResponsiveLayout(
  small: (context) => const _PhoneLayout(),
  large: (context) => const _DesktopLayout(),
)''',
  'responsive-row': r'''
ImpaktfullUiResponsiveRow(
  maxColumns: 1,
  mediumMaxColumns: 2,
  largeMaxColumns: 3,
  horizontalSpacing: 16,
  verticalSpacing: 16,
  children: metrics.map((metric) => _MetricCard(metric: metric)).toList(),
)''',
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
  'segmented-control': r'''
ImpaktfullUiSegmentedControl<Period>(
  value: _period,
  items: Period.values,
  titleBuilder: (context, period) => period.title,
  onChanged: (period) => setState(() => _period = period),
)''',
  'selectable-list-item': r'''
ImpaktfullUiSelectableListItem(
  title: 'English',
  isSelected: _language == 'en',
  onChanged: (isSelected) => setState(() => _language = 'en'),
)''',
  'separated-column': r'''
ImpaktfullUiSeparatedColumn(
  title: 'Account',
  children: [
    ImpaktfullUiSimpleListItem(title: 'Profile', onTap: _onProfileTapped),
    ImpaktfullUiSimpleListItem(title: 'Notifications', onTap: _onNotificationsTapped),
    ImpaktfullUiSimpleListItem(title: 'Log out', onTap: _onLogOutTapped),
  ],
)''',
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
  'slider': r'''
ImpaktfullUiSlider(
  value: _volume,
  min: 0,
  max: 10,
  step: 1,
  semanticLabel: 'Volume',
  onChanged: (value) => setState(() => _volume = value),
)''',
  'snacky-configurator': r'''
SnackyController.instance.showMessage(
  (context) => const Snacky(
    title: 'Saved',
    subtitle: 'Your changes are saved',
    type: SnackyType.success,
    canBeClosed: true,
  ),
);''',
  'status-bar': r'''
ImpaktfullUiStatusBar.light(
  child: PhotoViewer(photo: photo),
)''',
  'stepper': r'''
ImpaktfullUiStepper.simple(
  currentStep: 1,
  amountOfSteps: 4,
)''',
  'switch': r'''
ImpaktfullUiSwitch(
  value: _notifications,
  onChanged: (value) => setState(() => _notifications = value),
  semanticLabel: 'Notifications',
)''',
  'switch-list-item': r'''
ImpaktfullUiSwitchListItem(
  title: 'Dark mode',
  subtitle: 'Follows the system when off',
  leading: theme.assets.icons.settings,
  value: _darkMode,
  onChanged: (value) => setState(() => _darkMode = value),
)''',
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
  'tag-input-field': r'''
ImpaktfullUiTagInputField(
  label: 'Topics',
  placeholder: 'Add a topic',
  hint: 'Press enter or a comma to add a topic',
  value: _topics,
  suggestions: const ['flutter', 'dart', 'firebase'],
  onChanged: (value) => setState(() => _topics = value),
)''',
  'theme': r'''
final theme = ImpaktfullUiTheme.of(context);
return Text('Hello', style: theme.textStyles.onCanvas.text.medium);''',
  'time-picker': r'''
ImpaktfullUiTimePicker(
  label: 'Start time',
  value: _startTime,
  onChanged: (value) => setState(() => _startTime = value),
)''',
  'tooltip': r'''
ImpaktfullUiTooltip(
  message: 'Synced 2 minutes ago',
  child: ImpaktfullUiAssetWidget(
    asset: theme.assets.icons.checkCircle,
  ),
)''',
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
  'touch-feedback-sequence': r'''
ImpaktfullUiTouchFeedbackSequence(
  requiredTaps: 7,
  onTap: _onOpenDebugScreen,
  child: Text('Version $version'),
)''',
  'unified-screen-layout': r'''
ImpaktfullUiUnifiedScreenLayout(
  topBuilder: (context) => const Center(child: Logo()),
  centerChild: const LoginForm(),
  bottomBuilder: (context) => const TermsAndConditions(),
)''',
  'virtual-keyboard': r'''
final controller = ImpaktfullUiVirtualKeyboardTextEditController(
  config: ImpaktfullUiVirtualQwertyKeyboardConfig(),
);

ImpaktfullUiVirtualKeyboard(
  controller: controller,
  onChanged: (text) => setState(() => _name = text),
  onSubmitted: _onSubmitted,
)''',
  'wrap': r'''
ImpaktfullUiWrap(
  spacing: 8,
  runSpacing: 8,
  children: tags.map((tag) => ImpaktfullUiBadge(type: ImpaktfullUiBadgeType.secondary, title: tag)).toList(),
)''',
  'wysiwyg': r'''
ImpaktfullUiWysiwyg(
  value: _description,
  onChanged: (value) => setState(() => _description = value),
)''',
};
