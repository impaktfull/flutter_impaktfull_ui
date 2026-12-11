# impaktfull_ui components

One entry per component of the package, in alphabetical order. Each entry says what the component is for, lists its constructors with the key parameters (`*` = required: pass it. A few of them are checked with an `assert` instead of `required` while a deprecated alias still exists, they become `required` in 1.0.0) and shows a minimal snippet. The docs page linked in each entry has every parameter and theme token.

Conventions for all entries:

- Every component also takes `key` and `theme` (its own component theme, e.g. `ImpaktfullUiButtonTheme`, which wins over the theme of the app). Components with texts also take `localizations`. They are left out of the lists below.
- The snippets assume `final theme = ImpaktfullUiTheme.of(context);` and fields and callbacks of your own (`_email`, `_onSaveTapped`, `setState`).
- A required callback that is nullable (`onChanged*` of type `ValueChanged<bool>?`) is required to pass, but `null` disables the component.

Imports: `package:impaktfull_ui/impaktfull_ui.dart` and `package:material_ui/material_ui.dart`.

## ImpaktfullUiAccordion

A header with a title and a chevron that expands and collapses the content below it. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/accordion)

- `ImpaktfullUiAccordion(...)`: `title`*, `expanded`*, `expandedBuilder`* (`WidgetBuilder`), `onExpansionChanged` (`ValueChanged<bool>?`), `subtitle`, `trailingWidgetBuilder`, `revealType` (`ImpaktfullUiAccordionRevealType.expand`, `.topDown` (default), `.reveal`), `animated` (default `true`).

```dart
ImpaktfullUiAccordion(
  title: 'How do I reset my password?',
  expanded: _isExpanded,
  onExpansionChanged: (value) => setState(() => _isExpanded = value),
  expandedBuilder: (context) => const Padding(
    padding: EdgeInsets.all(16),
    child: Text('Tap "Forgot password" on the login screen.'),
  ),
)
```

## ImpaktfullUiActionMenu

A "more" icon button that opens a menu of actions, e.g. Edit, Duplicate and Delete next to a row. The arrow keys move between the items, escape closes the menu. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/action-menu)

- `ImpaktfullUiActionMenu(...)`: `items`* (`List<ImpaktfullUiMenuEntry>`, without an `ImpaktfullUiMenuItem` the button is disabled), `asset` (defaults to the `more` icon), `tooltip`, `buttonBuilder` (`(context, controller)`, your own button that calls `controller.toggle`), `controller` (`ImpaktfullUiPopoverController`), `alignment` (`ImpaktfullUiPopoverAlignment.start`, `center`, `end` (default)), `menuTheme` (`ImpaktfullUiMenuTheme`).
- `ImpaktfullUiMenuItem(title:*, leading:, shortcut:, isDestructive:, onTap:)` (`onTap` `null` disables the item), `ImpaktfullUiMenuDivider()`. The same entries as `ImpaktfullUiContextMenu`.

```dart
ImpaktfullUiActionMenu(
  tooltip: 'More options',
  items: [
    ImpaktfullUiMenuItem(title: 'Edit', leading: theme.assets.icons.edit, onTap: _onEditTapped),
    ImpaktfullUiMenuItem(title: 'Duplicate', leading: theme.assets.icons.copy, onTap: _onDuplicateTapped),
    const ImpaktfullUiMenuDivider(),
    ImpaktfullUiMenuItem(title: 'Delete', leading: theme.assets.icons.delete, isDestructive: true, onTap: _onDeleteTapped),
  ],
)
```

## ImpaktfullUiAdaptiveNavBar

A header that is a nav bar with icon buttons on small screens and a CMS header with buttons on bigger ones. Its actions are `ImpaktfullUiAdaptiveNavBarActionItem`s. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/adaptive-nav-bar)

- `ImpaktfullUiAdaptiveNavBar(...)`: `title`, `subtitle`, `badge`, `onBackTapped`, `onDrawerTapped`, `isDrawerOpen`, `bottomChild`, `actions` (`List<ImpaktfullUiAdaptiveNavBarActionItem>`), `navBarLocalizations`, `cmsHeaderLocalizations`.
- `ImpaktfullUiAdaptiveNavBarActionItem(...)`: `title`*, `asset`*, `onTap` or `onAsyncTap` (one of them is required), `type` (`ImpaktfullUiAdaptiveNavBarActionItemType`, the same values as `ImpaktfullUiButtonType`, default `primary`).

```dart
ImpaktfullUiAdaptiveNavBar(
  title: 'Projects',
  onBackTapped: () => Navigator.of(context).pop(),
  actions: [
    ImpaktfullUiAdaptiveNavBarActionItem(
      title: 'Add',
      asset: theme.assets.icons.add,
      onTap: _onAddTapped,
    ),
  ],
)
```

## ImpaktfullUiAdaptivePageRoute

A page route without a transition on desktop and with the Material transition everywhere else. It has no public constructor: use the static `create`. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/adaptive-page-route)

- `ImpaktfullUiAdaptivePageRoute.create<T>(...)`: `builder`*, `settings`, `fullscreenDialog`.

```dart
Navigator.of(context).push(
  ImpaktfullUiAdaptivePageRoute.create<void>(
    builder: (context) => const SettingsScreen(),
    settings: const RouteSettings(name: '/settings'),
  ),
);
```

## ImpaktfullUiAdaptiveSafeArea

A `SafeArea` with start and end sides (right-to-left aware) and room for the title bar of a macOS window. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/adaptive-safe-area)

- `ImpaktfullUiAdaptiveSafeArea(...)`: `child`*, `top`, `bottom`, `start`, `end` (all default `true`), `hasMacOsMenuBar` (default `true`).

```dart
const ImpaktfullUiAdaptiveSafeArea(
  bottom: false,
  child: MyHeader(),
)
```

## ImpaktfullUiAdaptiveScreen

A screen with an `ImpaktfullUiAdaptiveNavBar` and a builder per screen size. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/adaptive-screen)

- `ImpaktfullUiAdaptiveScreen(...)`: `builder`* (small screens), `mediumBuilder`, `largeBuilder`, `extraLargeBuilder`, `title`, `subtitle`, `badge`, `onBackTapped`, `actions` (`List<ImpaktfullUiAdaptiveNavBarActionItem>`), `isDrawerEnabled`, `drawer`, `floatingActionButton`, `floatingActionButtonAlignment`, `headerBottomChild`.

```dart
ImpaktfullUiAdaptiveScreen(
  title: 'Projects',
  actions: [
    ImpaktfullUiAdaptiveNavBarActionItem(
      title: 'Add',
      asset: theme.assets.icons.add,
      onTap: _onAddTapped,
    ),
  ],
  builder: (context) => const ProjectList(),
  largeBuilder: (context) => const ProjectGrid(),
)
```

## ImpaktfullUiApp

The root widget of an app, instead of `MaterialApp`: sets the theme, the dark theme, the localizations, the snacks and the component overrides. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/app)

- `ImpaktfullUiApp(...)`: `title`*, `home`, `impaktfullUiTheme`, `impaktfullUiDarkTheme`, `themeMode` (`ImpaktfullUiThemeMode.system` (default), `.light`, `.dark`), `materialLightTheme`, `materialDarkTheme` (`ThemeData` of `material_ui`), `locale`, `supportedLocales` (default `[Locale('en')]`), `localizationsDelegates`, `localizations` (`ImpaktfullUiLocalizations`), `navigatorKey`, `initialRoute`, `onGenerateRoute`, `onGenerateInitialRoutes`, `navigatorObservers`, `builder`, `targetPlatform`, `showDebugFlag`, `flavorBannerText`, `flavorBannerColor`, `overrideComponents`, `snackyController`, `snackyBuilder`, `snackyUseNavigationObserver`.
- `ImpaktfullUiApp.of(context)` / `maybeOf(context)`.

```dart
ImpaktfullUiApp(
  title: 'My App',
  impaktfullUiTheme: ImpaktfullUiTheme.getDefault(),
  impaktfullUiDarkTheme: ImpaktfullUiTheme.getDefaultDark(),
  home: const HomeScreen(),
)
```

## ImpaktfullUiAssetWidget

Shows an `ImpaktfullUiAsset` (an icon, SVG, image, Lottie or Rive animation or network image) with one API. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/asset-widget)

- `ImpaktfullUiAssetWidget(...)`: `asset`* (`ImpaktfullUiAsset?`), `color`, `size`, `width`, `height`, `fit`, `semanticLabel`, `excludeFromSemantics`.
- `ImpaktfullUiAsset.icon(IconData)`, `ImpaktfullUiAsset.svg('name.svg', directory:, package:, suffix:)`, `ImpaktfullUiAsset.pixel('name.png', ...)`, `ImpaktfullUiAsset.lottie('name.json', ...)`, `ImpaktfullUiAsset.rive('name.riv', ...)`, `ImpaktfullUiAsset.network(url)`, `ImpaktfullUiAsset.none()`. Every constructor takes `matchTextDirection` to mirror the asset in a right-to-left layout. `svg`, `pixel`, `lottie` and `rive` take the file name, with `directory` for its folder in your assets (e.g. `'assets/images/'`) and `package` for an asset of another package; `suffix` is added before the extension (e.g. for a dark variant).

```dart
ImpaktfullUiAssetWidget(
  asset: theme.assets.icons.warning,
  color: theme.colors.warning,
  size: 24,
  semanticLabel: 'Warning',
)
```

```dart
const ImpaktfullUiAssetWidget(
  asset: ImpaktfullUiAsset.svg('logo.svg', directory: 'assets/images/'),
  excludeFromSemantics: true,
)
```

## ImpaktfullUiAutoComplete

An input field that searches while the user types and shows the results in an overlay under the field. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/auto-complete)

- `ImpaktfullUiAutoComplete<T>(...)`: `onSearchChanged`* (`FutureOr<List<T>> Function(String)`), `itemBuilder`* (`(context, item, index, controller)`), `noDataLabel`*, `onItemSelected` (`(item, controller)`), `placeholder`, `controller` (`ImpaktfullUiAutoCompleteController`), `leadingBuilder`, `topBuilder`, `debounceDuration`.

```dart
ImpaktfullUiAutoComplete<Country>(
  placeholder: 'Search a country',
  noDataLabel: 'No countries found',
  onSearchChanged: (query) => _repository.searchCountries(query),
  itemBuilder: (context, country, index, controller) => ImpaktfullUiListItem(
    title: country.name,
    onTap: () {
      setState(() => _country = country);
      controller.close();
    },
  ),
)
```

## ImpaktfullUiAutoLayout

A row or a column with a fixed spacing between its children, that can wrap. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/auto-layout)

- `ImpaktfullUiAutoLayout.vertical(...)` / `ImpaktfullUiAutoLayout.horizontal(...)`: `children`*, `spacing`, `mainAxisSize`, `mainAxisAlignment`, `crossAxisAlignment` (default `start`), `wrap`.
- `ImpaktfullUiAutoLayout(...)`: the same with `orientation`* (`ImpaktfullUiAutoLayoutOrientation.horizontal` / `.vertical`).

```dart
ImpaktfullUiAutoLayout.vertical(
  spacing: 8,
  children: [
    ImpaktfullUiInputField(label: 'Email', value: _email, onChanged: _onEmailChanged),
    ImpaktfullUiInputField(label: 'Password', value: _password, onChanged: _onPasswordChanged),
  ],
)
```

## ImpaktfullUiAvatar

A round profile picture from a URL, with a placeholder icon while it loads or when there is none. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/avatar)

- `ImpaktfullUiAvatar(...)`: `url`* (`String?`), `semanticLabel` (decorative without one), `placeholderAsset`, `width`, `height` (default 40), `fit`, `onTap`.

```dart
ImpaktfullUiAvatar(
  url: user.pictureUrl,
  semanticLabel: user.name,
  onTap: _onProfileTapped,
)
```

## ImpaktfullUiBadge

A small label with a type colour, three sizes, leading and trailing widgets and an optional close button. Wrap a widget in `leading` / `trailing` in `ImpaktfullUiCustomBadgeWidget(child:)` to keep its own size and colour (the badge resizes and colours an `Icon` or `ImpaktfullUiAssetWidget`). [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/badge)

- `ImpaktfullUiBadge(...)`: `type`* (`ImpaktfullUiBadgeType.primary`, `secondary`, `error`, `warning`, `success`, `neutral`), `title`*, `size` (`ImpaktfullUiBadgeSize.small` (default), `medium`, `large`), `leadingAsset`, `leading`, `trailingAsset`, `trailing`, `onTap`, `onCloseTapped`, `semanticLabel`.

```dart
const ImpaktfullUiBadge(
  type: ImpaktfullUiBadgeType.success,
  title: 'Active',
)
```

## ImpaktfullUiBarChart

A chart of vertical bars: one or more series with a value per category, next to each other or stacked, with a tooltip on hover, tap and the arrow keys. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/bar-chart)

- `ImpaktfullUiBarChart(...)`: `categories`* (`List<String>`, e.g. the months), `series`* (`List<ImpaktfullUiBarChartSeries>`), `stacked`, `showValues`, `showLegend` (`null` (default) shows it with more than one series), `maxValue`, `valueFormatter` (`String Function(double)`), `width`, `height`, `semanticLabel` (a summary for screen readers).
- `ImpaktfullUiBarChartSeries(title:*, values:*, color:)`: one value per category, in the same order.

```dart
ImpaktfullUiBarChart(
  height: 240,
  semanticLabel: 'Visitors per month on desktop and mobile',
  categories: const ['Jan', 'Feb', 'Mar', 'Apr'],
  series: const [
    ImpaktfullUiBarChartSeries(title: 'Desktop', values: [186, 305, 237, 73]),
    ImpaktfullUiBarChartSeries(title: 'Mobile', values: [80, 200, 120, 190]),
  ],
  stacked: true,
)
```

## ImpaktfullUiBottomActions

A bar at the bottom of a screen with the main actions, stacked under each other. Pass it as `bottomChild` of an `ImpaktfullUiScreen`. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/bottom-actions)

- `ImpaktfullUiBottomActions(...)`: `children`*, `removeBottomSafeArea`.

```dart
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
    ],
  ),
  child: const CheckoutContent(),
)
```

## ImpaktfullUiBottomNavigation

The bar at the bottom of an app with an `ImpaktfullUiBottomNavigationItem` per main section. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/bottom-navigation)

- `ImpaktfullUiBottomNavigation(...)`: `items`* (`List<Widget>`), `onActionTapped` (shows a round action button), `actionAsset`, `actionSemanticLabel`, `actionPosition` (`start` / `center` / `end`), `removeTop`, `theme`.
- The theme decides the look: `ImpaktfullUiBottomNavigationTheme` is the classic bar (default), `ImpaktfullUiFloatingBottomNavigationTheme` a floating glass capsule. Make every bar float with `bottomNavigation: ImpaktfullUiFloatingBottomNavigationTheme.fromTheme(base)` in the component themes. `ImpaktfullUiBottomNavigationTheme.adaptive(context)` returns the floating theme on iOS (the target platform of the Material theme first, then `defaultTargetPlatform`) and the classic one elsewhere.
- Give the bar to `ImpaktfullUiScreen.bottomChild`: under a floating bar the content runs on under the capsule and its bottom `MediaQuery` padding grows by the space the bar covers. A scrollable with its own padding adds `ImpaktfullUiBottomNavigation.floatingInsetOf(context)`.
- `ImpaktfullUiBottomNavigationItem(...)`: `asset`*, `isSelected`*, `title`, `selectedAsset`, `onTap`, `showTitle`, `badgeShow`, `badgeText`, `badgeColor`.

```dart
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
)
```

## ImpaktfullUiBottomSheet

A sheet with a title, content and actions that slides up from the bottom. Show it with the static `show` / `showSimple`. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/bottom-sheet)

- `ImpaktfullUiBottomSheet(...)`: `title`, `subtitle`, `child`, `actions`, `hasClose` (default `true`), `onCloseTapped` (`Future<bool> Function()?`), `padding`, `showHandle`, `useSafeArea`.
- `ImpaktfullUiBottomSheet.show<T>(context:*, builder:*, routeSettings:, rootNavigator:)`.
- `ImpaktfullUiBottomSheet.showSimple<T>(context:*, title:, subtitle:, child:, actions:, hasClose:, onCloseTapped:, rootNavigator:)`.

```dart
ImpaktfullUiBottomSheet.showSimple<void>(
  context: context,
  title: 'Share',
  subtitle: 'Choose how you want to share',
  child: const ShareOptions(),
);
```

## ImpaktfullUiBreadcrumbs

The path to the current page: `Home › Settings › Profile`. Every item but the last is a link when it has an `onTap`; the last one is the current page. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/breadcrumbs)

- `ImpaktfullUiBreadcrumbs(...)`: `items`* (`List<ImpaktfullUiBreadcrumbItem>`, from the root to the current page), `maxItems` (at least 2: the middle items collapse into a `…` that shows the full path, `null` (default) never collapses).
- `ImpaktfullUiBreadcrumbItem(title:*, onTap:, leading:)` (`leading` is an `ImpaktfullUiAsset?`, e.g. a home icon).

```dart
ImpaktfullUiBreadcrumbs(
  maxItems: 4,
  items: [
    ImpaktfullUiBreadcrumbItem(title: 'Home', leading: theme.assets.icons.home, onTap: _onHomeTapped),
    ImpaktfullUiBreadcrumbItem(title: 'Settings', onTap: _onSettingsTapped),
    const ImpaktfullUiBreadcrumbItem(title: 'Profile'),
  ],
)
```

## ImpaktfullUiButton

The button for every action: primary, secondary, tertiary, link and their destructive variants, with a loading state while an async action runs. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/button)

- `ImpaktfullUiButton(...)`: `type`* (`ImpaktfullUiButtonType.primary`, `secondary`, `secondaryGrey`, `tertiary`, `tertiaryGrey`, `link`, `linkGrey`, `destructivePrimary`, `destructiveSecondary`, `destructiveTertiary`, `destructiveLink`), `title`, `onTap`, `onAsyncTap` (shows a loading indicator until the `Future` completes), `size` (`ImpaktfullUiButtonSize.extraSmall`, `small`, `medium` (default, 44 high), `large` (48), `extraLarge`), `leadingAsset`, `leadingChild`, `trailingAsset`, `trailingChild`, `fullWidth`, `isLoading`, `canRequestFocus`, `tooltip`.
- `onTap` and `onAsyncTap` both `null` disables the button.

```dart
ImpaktfullUiButton(
  type: ImpaktfullUiButtonType.primary,
  title: 'Save',
  leadingAsset: theme.assets.icons.check,
  fullWidth: true,
  onAsyncTap: _save,
)
```

## ImpaktfullUiButtonGroup

Buttons that belong together in one segmented row: one border around all of them and a line between two of them. Every button stays focusable and activatable on its own. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/button-group)

- `ImpaktfullUiButtonGroup(...)`: `children`* (`List<Widget>`: `ImpaktfullUiButton`s and `ImpaktfullUiIconButton`s of any type, from start to end; they lose their own border and shadow).

```dart
ImpaktfullUiButtonGroup(
  children: [
    ImpaktfullUiButton(
      type: ImpaktfullUiButtonType.secondary,
      title: 'Archive',
      onTap: _onArchiveTapped,
    ),
    ImpaktfullUiButton(
      type: ImpaktfullUiButtonType.secondary,
      title: 'Report',
      onTap: _onReportTapped,
    ),
    ImpaktfullUiIconButton(
      asset: theme.assets.icons.moreHorizontal,
      tooltip: 'More',
      onTap: _onMoreTapped,
    ),
  ],
)
```

## ImpaktfullUiCalendar

A calendar of events as a week view with hours or as a list of upcoming events per day. `ImpaktfullUiCalendarWeek` and `ImpaktfullUiCalendarList` are the two views on their own, with the same parameters (without `type`). [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/calendar)

- `ImpaktfullUiCalendar(...)`: `type`* (`ImpaktfullUiCalendarType.week` / `.list`), `selectedDate`*, `events`* (`List<ImpaktfullUiCalendarEvent>`), `onEventTapped`*, `firstDayOfWeek`, `use24HourFormat`.
- `ImpaktfullUiCalendarEvent(title:*, startDate:*, endDate:*)`.

```dart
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
)
```

## ImpaktfullUiCard

A surface with the background, border, rounded corners and shadow of the theme, optionally tappable. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/card)

- `ImpaktfullUiCard(...)`: `child`*, `onTap`, `padding`, `width`, `height`, `borderRadius`, `shadow`, `error` (red border), `alignment`, `useFocusRing`, `cursor`, `onFocus`.

```dart
ImpaktfullUiCard(
  child: ImpaktfullUiAutoLayout.vertical(
    spacing: 4,
    children: [
      Text('Revenue', style: theme.textStyles.onCard.text.small),
      Text('€ 12.400', style: theme.textStyles.onCard.display.small),
    ],
  ),
)
```

## ImpaktfullUiCarousel

Swipeable pages with indicator dots and optional autoplay. Give it a height. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/carousel)

- `ImpaktfullUiCarousel(...)`: `items`*, `index`, `onItemChanged`, `itemMargin`, `autoplay`, `autoplayInterval`, `loop` (default `true`).

```dart
SizedBox(
  height: 240,
  child: ImpaktfullUiCarousel(
    autoplay: true,
    itemMargin: const EdgeInsets.symmetric(horizontal: 16),
    onItemChanged: (index) => setState(() => _index = index),
    items: [
      for (final banner in banners) BannerCard(banner: banner),
    ],
  ),
)
```

## ImpaktfullUiChat

A list of chat messages with date labels, avatars in a group chat and a typing indicator. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/chat)

- `ImpaktfullUiChat(...)`: `items`* (`List<ImpaktfullUiChatItem>`, newest first), `senderConfig`*, `senderIdsTypingStream`, `itemBuilder`, `padding`, `shrinkWrap`.
- `ImpaktfullUiChat.stream(...)`: the same with `itemsStream`* (a `Stream`) instead of `items`.
- `ImpaktfullUiChatSenderConfig(me:*, others:*)` / `ImpaktfullUiChatSenderConfig.oneToOne(me:*, other:*)`, `ImpaktfullUiChatSender(id:*, name:, avatarUrl:, isOnline:)`, `ImpaktfullUiChatItem(senderId:*, timestamp:*, message:, status:)`.

```dart
ImpaktfullUiChat(
  senderConfig: const ImpaktfullUiChatSenderConfig.oneToOne(
    me: ImpaktfullUiChatSender(id: 'me'),
    other: ImpaktfullUiChatSender(id: 'jane', name: 'Jane'),
  ),
  items: [
    ImpaktfullUiChatItem(
      senderId: 'me',
      message: 'See you tomorrow!',
      timestamp: DateTime(2026, 3, 15, 9, 30),
    ),
  ],
)
```

## ImpaktfullUiCheckbox

A checkbox, checked or unchecked, with an indeterminate variant for a third, mixed state. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/checkbox)

- `ImpaktfullUiCheckbox(...)`: `value`* (`bool`), `onChanged`* (`ValueChanged<bool>?`, `null` disables), `semanticLabel`.
- `ImpaktfullUiCheckbox.indeterminate(...)`: `value`* (`bool?`, `null` is mixed), `onChanged`* (`ValueChanged<bool?>?`), `semanticLabel`.

```dart
ImpaktfullUiCheckbox(
  value: _acceptedTerms,
  onChanged: (value) => setState(() => _acceptedTerms = value),
  semanticLabel: 'Accept the terms',
)
```

## ImpaktfullUiCheckboxListItem

A list item with a title, an optional subtitle and leading icon, and a checkbox at the end. The whole row is the tap target. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/checkbox-list-item)

- `ImpaktfullUiCheckboxListItem(...)`: `title`*, `value`*, `onChanged`* (`null` disables), `subtitle`, `leading` (`ImpaktfullUiAsset?`).
- `ImpaktfullUiCheckboxListItem.indeterminate(...)`: the same with a `bool?` value.

```dart
ImpaktfullUiCheckboxListItem(
  title: 'Email notifications',
  subtitle: 'A summary once a week',
  value: _emailNotifications,
  onChanged: (value) => setState(() => _emailNotifications = value),
)
```

## ImpaktfullUiChip

A selectable pill for filters and for picking one or more options. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/chip)

- `ImpaktfullUiChip(...)`: `title`*, `value`* (selected), `onTap`* (`null` disables), `leading` (`ImpaktfullUiAsset?`).

```dart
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
)
```

## ImpaktfullUiClampedFractionallySizedBox

A box that takes a fraction of the available width, clamped between a minimum and a maximum. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/clamped-fractionally-sized-box)

- `ImpaktfullUiClampedFractionallySizedBox(...)`: `child`*, `widthFactor` (default 1), `minWidth`, `maxWidth`, `alignment`.

```dart
const ImpaktfullUiClampedFractionallySizedBox(
  widthFactor: 0.5,
  minWidth: 320,
  maxWidth: 600,
  child: LoginForm(),
)
```

## ImpaktfullUiCmsHeader

The header of a CMS screen with a title, subtitle, badge, back or drawer button, actions and a bottom child. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/cms-header)

- `ImpaktfullUiCmsHeader(...)`: `title`, `subtitle`, `badge`, `onBackTapped`, `onDrawerTapped`, `isDrawerOpen`, `actions` (`List<Widget>`), `bottomChild`.

```dart
ImpaktfullUiCmsHeader(
  title: 'Products',
  subtitle: '128 products',
  actions: [
    ImpaktfullUiButton(
      type: ImpaktfullUiButtonType.primary,
      title: 'Add product',
      onTap: _onAddTapped,
    ),
  ],
)
```

## ImpaktfullUiColorInputField

A hex colour field with a swatch that opens a colour picker in a modal. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/color-input-field)

- `ImpaktfullUiColorInputField(...)`: `label`, `initialColor`, `onChanged` (`ValueChanged<Color>?`), `alphaEnabled`, `colorPickerType` (`ImpaktfullUiColorPickerType.simple` / `.slider`), `colorPickerColors`.

```dart
ImpaktfullUiColorInputField(
  label: 'Primary color',
  initialColor: _color,
  onChanged: (color) => setState(() => _color = color),
)
```

## ImpaktfullUiColorPicker

Picks a colour from a row of swatches or from a vertical gradient. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/color-picker)

- `ImpaktfullUiColorPicker(...)`: `selectedColor`* (`Color?`), `onChanged`*, `onChangeEnd`, `type` (`ImpaktfullUiColorPickerType.simple` (default) / `.slider`), `allowedColors`, `showActiveColor`.

```dart
ImpaktfullUiColorPicker(
  selectedColor: _color,
  showActiveColor: true,
  onChanged: (color) => setState(() => _color = color),
)
```

## ImpaktfullUiCommandMenu

A search window that opens with a keyboard shortcut or a "Search" button above the whole app. Wrap the app with it (in `ImpaktfullUiApp.builder`) and build an `ImpaktfullUiCommandMenuWindow` in its `builder`. A button below the menu opens it with `ImpaktfullUiCommandMenu.of(context).show()`. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/command-menu)

- `ImpaktfullUiCommandMenu(...)`: `child`*, `builder`* (`(context, theme, controller)`), `shortcutActivator`, `controller`, `autofocus`. `ImpaktfullUiCommandMenu.of(context)` / `maybeOf(context)` return the controller of the closest menu.
- `ImpaktfullUiCommandMenuWindow(...)`: `onCloseWindow`*, `onChanged`* (`ValueChanged<String>`), `value`, `bottomBuilder` (the results), `padding`, `marginInputField`, `hasBlurredBackground`.
- `ImpaktfullUiCommandMenuController()` (a `ChangeNotifier`, dispose the one you create): `show()`, `hide()`, `toggle()`, `isOpen`.

```dart
ImpaktfullUiApp(
  title: 'My App',
  home: const HomeScreen(),
  builder: (context, app) => ImpaktfullUiCommandMenu(
    shortcutActivator: const SingleActivator(LogicalKeyboardKey.keyK, meta: true),
    builder: (context, theme, controller) => ImpaktfullUiCommandMenuWindow(
      onChanged: _onSearchChanged,
      onCloseWindow: controller.hide,
      bottomBuilder: (context) => SearchResults(query: _query),
    ),
    child: app,
  ),
)

// A "Search" button on any screen of the app.
ImpaktfullUiButton(
  type: ImpaktfullUiButtonType.secondaryGrey,
  title: 'Search',
  onTap: () => ImpaktfullUiCommandMenu.of(context).show(),
)
```

## ImpaktfullUiConfetti

Falling confetti, snow or leaves drawn over the content to celebrate. Not shown when the user asked to reduce motion. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/confetti)

- `ImpaktfullUiConfetti(...)`: `type` (`ImpaktfullUiConfettiType.circle`, `square`, `rectangle`, `roundedSquare`, `roundedRectangle`, `snow`, `leaf`; random without one), `asset`, `color`, `randomColors`, `repeat` (default `true`), `duration`, `initialDelay`, `initialYOffset`, `excludedTypesWithRandom`.

```dart
Stack(
  children: [
    const SuccessContent(),
    Positioned.fill(
      child: ImpaktfullUiConfetti(
        repeat: false,
        randomColors: [theme.colors.accent, theme.colors.success, theme.colors.warning],
      ),
    ),
  ],
)
```

## ImpaktfullUiContainer

A box with a colour, border, rounded corners, shadow, padding and margin that clips its child. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/container)

- `ImpaktfullUiContainer(...)`: `child`*, `color`, `border`, `borderRadius`, `shadow`, `padding`, `margin`, `width`, `height`.

```dart
ImpaktfullUiContainer(
  color: theme.colors.card,
  borderRadius: theme.dimens.borderRadius,
  border: Border.all(color: theme.colors.border),
  padding: EdgeInsets.all(theme.dimens.spacing.medium),
  child: const Text('Content'),
)
```

## ImpaktfullUiContextMenu

Shows a menu of actions for its child where the pointer is: on a right click with a mouse and on a long press with touch. The context menu key and shift + F10 open it with the keyboard; on the web, the menu of the browser does not open over the child. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/context-menu)

- `ImpaktfullUiContextMenu(...)`: `child`*, `items`* (`List<ImpaktfullUiMenuEntry>`).
- `ImpaktfullUiMenuItem(title:*, leading:, shortcut:, isDestructive:, onTap:)` (`shortcut` is only shown, register the shortcut itself in your app; `onTap` `null` disables the item), `ImpaktfullUiMenuDivider()`. Its theme is `ImpaktfullUiMenuTheme`, shared with `ImpaktfullUiActionMenu`.

```dart
ImpaktfullUiContextMenu(
  items: [
    ImpaktfullUiMenuItem(title: 'Copy', shortcut: '⌘C', onTap: _onCopyTapped),
    ImpaktfullUiMenuItem(title: 'Rename', onTap: _onRenameTapped),
    const ImpaktfullUiMenuDivider(),
    ImpaktfullUiMenuItem(title: 'Delete', isDestructive: true, onTap: _onDeleteTapped),
  ],
  child: FileTile(file: file),
)
```

## ImpaktfullUiDateInputField

A field that shows a date and opens a date picker in a modal when it is tapped. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/date-input-field)

- `ImpaktfullUiDateInputField(...)`: `value` (`DateTime?`), `onChanged`* (`ValueChanged<DateTime?>`), `label`, `placeholder`, `hint`, `error`, `firstDate`, `lastDate`, `dateFormat` (an `intl` pattern), `firstDayOfWeek`, `leadingIcon`, `leadingBuilder`, `labelActions`, `readOnly`, `isDisabled`, `datePickerLocalizations`.

```dart
ImpaktfullUiDateInputField(
  label: 'Date of birth',
  placeholder: 'Select a date',
  value: _dateOfBirth,
  firstDate: DateTime(1900),
  lastDate: DateTime.now(),
  onChanged: (value) => setState(() => _dateOfBirth = value),
)
```

## ImpaktfullUiDatePicker

A calendar to pick one date or a range of dates, inline or in a modal. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/date-picker)

- `ImpaktfullUiDatePicker(...)`: `selectedDate`* (`DateTime?`), `onDateChanged`*, `firstDate`, `lastDate`, `firstDayOfWeek`, `margin`.
- `ImpaktfullUiDatePicker.range(...)`: `selectedStartDate`*, `selectedEndDate`*, `onStartDateChanged`*, `onEndDateChanged`*, `firstDate`, `lastDate`, `firstDayOfWeek`, `margin`.
- `ImpaktfullUiDatePicker.showModal(context:*, selectedDate:, firstDate:, lastDate:, ...)` returns `Future<DateTime?>`; `ImpaktfullUiDatePicker.showRangeModal(context:*, selectedStartDate:, selectedEndDate:, ...)` returns `Future<DateTimeRange<DateTime>?>`.

```dart
ImpaktfullUiDatePicker(
  selectedDate: _date,
  onDateChanged: (value) => setState(() => _date = value),
)
```

```dart
final date = await ImpaktfullUiDatePicker.showModal(
  context: context,
  selectedDate: _date,
  lastDate: DateTime.now(),
);
```

## ImpaktfullUiDateTimePicker

A date picker with a time picker below it, inline or in a modal. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/date-time-picker)

- `ImpaktfullUiDateTimePicker(...)`: `value`* (`DateTime?`), `onChanged`* (`ValueChanged<DateTime>`), `firstDate`, `lastDate`, `firstDayOfWeek`, `use24HourFormat`, `margin`, `datePickerLocalizations`.
- `ImpaktfullUiDateTimePicker.showModal(context:*, value:, firstDate:, lastDate:, use24HourFormat:, ...)` returns `Future<DateTime?>`.

```dart
ImpaktfullUiDateTimePicker(
  value: _startsAt,
  onChanged: (value) => setState(() => _startsAt = value),
)
```

## ImpaktfullUiDesktopPageRoute

A page route that shows the new screen at once, without a transition. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/desktop-page-route)

- `ImpaktfullUiDesktopPageRoute<T>(...)`: `builder`*, `settings`, `fullscreenDialog`.

```dart
Navigator.of(context).push(
  ImpaktfullUiDesktopPageRoute<void>(
    builder: (context) => const SettingsScreen(),
  ),
);
```

## ImpaktfullUiDivider

A thin horizontal or vertical line in the border colour of the theme. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/divider)

- `ImpaktfullUiDivider(...)`: `margin`, `vertical` (default `false`).

```dart
const ImpaktfullUiDivider(
  margin: EdgeInsets.symmetric(vertical: 8),
)
```

## ImpaktfullUiDropdown

A button that opens a menu below it, with your own content or a list of items. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/dropdown)

- `ImpaktfullUiDropdown(...)`: `child`* (the menu), `buttonTitle` or `button` (a builder, one of them is required), `controller` (`ImpaktfullUiDropdownController` with `open()` / `close()`), `alignment` (`ImpaktfullUiDropdownAlignment.bottomCenter` (default), `bottomLeft`, `bottomRight`), `childWidth`, `height`, `fullWidth`.
- `ImpaktfullUiDropdown<T>.builder(...)`: `items`* (`List<ImpaktfullUiDropdownItem<T>>`), `itemBuilder`* (`(context, item, index, controller)`), `noDataLabel`*, and the other parameters above (no `child`).
- `ImpaktfullUiDropdownItem<T>(title:*, value:*)`.

```dart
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
)
```

## ImpaktfullUiFilePicker

An upload area that shows a picked file with its size, upload progress, a retry and a delete action. It does not pick the file itself: do that in `onTap` (e.g. with `file_selector`). [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/file-picker)

- `ImpaktfullUiFilePicker(...)`: `title`, `subtitle`, `data` (`ImpaktfullUiFilePickerData(title:*, subtitle:, size:, progress:)`), `onTap`, `onRetryTapped`, `onDeleteTapped`, `leadingBuilder`, `progressType` (`ImpaktfullUiFilePickerProgressType.text`, `progressLine`, `progressLineWithText` (default)).

```dart
ImpaktfullUiFilePicker(
  title: 'Click to upload',
  subtitle: 'SVG, PNG or JPG',
  data: _fileName == null
      ? null
      : ImpaktfullUiFilePickerData(title: _fileName!, progress: _progress),
  onTap: _onPickFileTapped,
  onDeleteTapped: _onDeleteFileTapped,
)
```

## ImpaktfullUiFloatingActionButton

The main action of a screen that floats above the content, with an icon and an optional title that expands. Pass it as `floatingActionButton` of an `ImpaktfullUiScreen`. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/floating-action-button)

- `ImpaktfullUiFloatingActionButton(...)`: `asset`*, `title`, `onTap`, `expanded` (shows the title).

```dart
ImpaktfullUiFloatingActionButton(
  asset: theme.assets.icons.add,
  title: 'New message',
  expanded: !_isScrolled,
  onTap: _onNewMessageTapped,
)
```

## ImpaktfullUiFluidPadding

A horizontal padding that grows with the screen width, per breakpoint, to keep content readable on wide screens. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/fluid-padding)

- `ImpaktfullUiFluidPadding(...)`: `child`*, `topPadding`, `bottomPadding`, `breakPoints` (`List<ImpaktfullUiFluidPaddingBreakPoint>`, the theme has defaults).

```dart
const ImpaktfullUiFluidPadding(
  topPadding: 16,
  bottomPadding: 16,
  child: ArticleContent(),
)
```

## ImpaktfullUiFocusFeedback

Draws the focus ring of the theme around its child, for a focusable widget of your own. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/focus-feedback)

- `ImpaktfullUiFocusFeedback(...)`: `child`*, `hasFocus`*, `borderRadius`, `enabled` (whether the ring is drawn), `theme` (`ImpaktfullUiFocusRingTheme`).

```dart
ImpaktfullUiFocusFeedback(
  hasFocus: _focusNode.hasFocus,
  borderRadius: theme.dimens.borderRadius,
  child: MyFocusableField(focusNode: _focusNode),
)
```

## ImpaktfullUiGallery

A grid of images that opens a full screen view to swipe and zoom through them. `ImpaktfullUiGalleryFullScreen.show(...)` opens that view on its own, `ImpaktfullUiGalleryHeroItem(item:)` shows one item with the hero animation of the gallery. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/gallery)

- `ImpaktfullUiGallery(...)`: `items`* (`List<ImpaktfullUiGalleryItem>`), `noDataLabel`*, `crossAxisCount`, `itemAspectRatio`, `spacing`, `itemBorderRadius`, `itemFit`.
- `ImpaktfullUiGalleryItem.image(imageUrl:*)`, `.bytes(bytes:*)`, `.xFile(xFile:*)`, `ImpaktfullUiGalleryItem(child:*)`, all with `id`, `title`, `description`.
- `ImpaktfullUiGalleryFullScreen.show(context:*, componentTheme:*, items:*, initialItem:*)`.

```dart
ImpaktfullUiGallery(
  noDataLabel: 'No photos yet',
  items: [
    for (final photo in photos)
      ImpaktfullUiGalleryItem.image(
        imageUrl: photo.url,
        title: photo.title,
      ),
  ],
)
```

## ImpaktfullUiGridView

A scrollable grid with a loading state, an empty placeholder and pull to refresh. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/grid-view)

- `ImpaktfullUiGridView<T>.builder(...)`: `items`*, `itemBuilder`* (`(context, item, index)`), `crossAxisCount`* (`(context, config)`, `config.maxWidth`), `placeholderData`* (`ImpaktfullUiGridViewPlaceholderData?`), `itemAspectRatio`, `spacing`, `padding`, `isLoading`, `onRefresh`, `shrinkWrap`, `scrollPhysics`, `controller`.
- `ImpaktfullUiGridView<T>(...)`: the same with `children`* instead of `items` and `itemBuilder`.
- `ImpaktfullUiGridViewPlaceholderData(title:*, subtitle:, asset:, showAsset:, showRefreshBtn:, actions:)`.

```dart
ImpaktfullUiGridView<Photo>.builder(
  items: photos,
  isLoading: isLoading,
  spacing: 8,
  padding: const EdgeInsets.all(16),
  crossAxisCount: (context, config) => config.maxWidth > 800 ? 4 : 2,
  itemBuilder: (context, photo, index) => ImpaktfullUiNetworkImage(url: photo.url),
  placeholderData: const ImpaktfullUiGridViewPlaceholderData(title: 'No photos yet'),
  onRefresh: _onRefresh,
)
```

## ImpaktfullUiHorizontalTab

A scrolling row of tabs with an optional badge that selects a value: use `ImpaktfullUiHorizontalTabs<T>` with an `ImpaktfullUiHorizontalTabConfig` per tab. `ImpaktfullUiHorizontalTab` is a single tab, for a row of your own. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/horizontal-tab)

- `ImpaktfullUiHorizontalTabs<T>(...)`: `tabs`* (`List<ImpaktfullUiHorizontalTabConfig<T>>`), `value`, `onChanged`*.
- `ImpaktfullUiHorizontalTabConfig<T>(value:*, title:*, badge:, badgeType:)`.
- `ImpaktfullUiHorizontalTab(...)`: `onTap`*, `title`*, `isSelected`, `badge`, `badgeType`.

```dart
ImpaktfullUiHorizontalTabs<InboxFilter>(
  value: _filter,
  onChanged: (filter) => setState(() => _filter = filter),
  tabs: [
    ImpaktfullUiHorizontalTabConfig(title: 'Inbox', value: InboxFilter.inbox, badge: '12'),
    ImpaktfullUiHorizontalTabConfig(
      title: 'Errors',
      value: InboxFilter.errors,
      badge: '3',
      badgeType: ImpaktfullUiBadgeType.error,
    ),
  ],
)
```

## ImpaktfullUiHoverFeedback

Builds its child with whether a mouse pointer hovers over it. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/hover-feedback)

- `ImpaktfullUiHoverFeedback(...)`: `builder`* (`(context, isHovered)`), `cursor`, `canRequestFocus`.

```dart
ImpaktfullUiHoverFeedback(
  builder: (context, isHovered) => ColoredBox(
    color: isHovered ? theme.colors.card2 : theme.colors.card,
    child: const Text('Hover me'),
  ),
)
```

## ImpaktfullUiIconButton

A round button with only an icon, an optional border, background and notification badge. Always pass a `tooltip`: it is the label for screen readers. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/icon-button)

- `ImpaktfullUiIconButton(...)`: `asset`*, `onTap`* (`null` disables), `tooltip`, `size`, `color`, `backgroundColor`, `borderColor`, `showNotificationBadge`, `notificationBadgeText`, `notificationBadgeColor`, `canRequestFocus`.

```dart
ImpaktfullUiIconButton(
  asset: theme.assets.icons.add,
  tooltip: 'Add',
  onTap: _onAddTapped,
)
```

## ImpaktfullUiImageCrop

Lets the user move and zoom an image behind a square or circle crop area and returns the cropped image as PNG bytes. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/image-crop)

- `ImpaktfullUiImageCrop(...)`: `size`*, `imageUrl`, `controller` (`ImpaktfullUiImageCropController`), `cropOverlay` (`ImpaktfullUiImageCropSquareOverlay()` (default) / `ImpaktfullUiImageCropCircleOverlay()`), `onCropped` (`ValueChanged<Uint8List>?`), `backgroundColor`.
- Crop a local file on every platform with the controller: `cropImageBytes(cropInfo:, bytes:)` or `cropXFile(cropInfo:, xFile:)`.

```dart
ImpaktfullUiImageCrop(
  size: 300,
  imageUrl: user.avatarUrl,
  cropOverlay: const ImpaktfullUiImageCropCircleOverlay(),
  onCropped: (pngBytes) => _repository.uploadAvatar(pngBytes),
)
```

## ImpaktfullUiInputField

A text field with a label, a placeholder, a hint, an error, a validator and actions. `ImpaktfullUiInputFieldAction` is a small button inside the field (in `trailingInputActions`). [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/input-field)

- `ImpaktfullUiInputField(...)`: `value`* (`String?`), `onChanged`* (`ValueChanged<String>?`), `label`, `placeholder`, `hint`, `error`, `leadingIcon`, `leadingBuilder`, `topBuilder`, `trailingAction`, `trailingInputActions`, `labelActions`, `validator` (returns `ImpaktfullUiInputFieldValidatorResult.valid()`, `.invalid(errorMessage:)` or `.pendingFinalValidation()`), `obscureText`, `textInputType`, `textInputAction`, `autofill` (autofill hints), `multiline`, `maxLines`, `readOnly`, `onTap`, `onSubmitted`, `onFocusChange`, `controller`, `focusNode`, `autofocus`, `autocorrect`, `textAlign`, `textCapitalization`, `inputFormatters`.
- `ImpaktfullUiInputFieldAction(onTap:*, title:, asset:)`.

```dart
ImpaktfullUiInputField(
  label: 'Email',
  placeholder: 'name@example.com',
  value: _email,
  textInputType: TextInputType.emailAddress,
  autofill: const [AutofillHints.email],
  onChanged: (value) => setState(() => _email = value),
)
```

## ImpaktfullUiIntroduction

An onboarding flow with a page per step, a page indicator, a skip, a next and a done button. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/introduction)

- `ImpaktfullUiIntroduction(...)`: `pages` (`List<ImpaktfullUiIntroductionPage>`), `initialIndex`, `onDone`, `onSkip`, `onPageChanged`.
- `ImpaktfullUiIntroductionPage(title:*, subtitle:, asset:, child:)`.

```dart
ImpaktfullUiScreen(
  child: ImpaktfullUiIntroduction(
    pages: const [
      ImpaktfullUiIntroductionPage(title: 'Welcome', subtitle: 'Everything in one app.'),
      ImpaktfullUiIntroductionPage(title: 'Ready?', subtitle: 'Let us get started.'),
    ],
    onSkip: _onIntroductionFinished,
    onDone: _onIntroductionFinished,
  ),
)
```

## ImpaktfullUiKbd

A keyboard shortcut shown as small keycaps: `⌘` `K`. Screen readers read the full names of the keys (`Command K`). [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/kbd)

- `ImpaktfullUiKbd(...)`: `keys`* (`List<String>`, one keycap each), `semanticLabel`.
- `ImpaktfullUiKbd.shortcut(activator, ...)`: a `SingleActivator` (positional), the keycaps follow the platform (`⌘` `⇧` `K` on Apple platforms, `Ctrl` `Shift` `K` elsewhere), `semanticLabel`.

```dart
Row(
  children: [
    const Text('Search'),
    const Spacer(),
    ImpaktfullUiKbd.shortcut(
      const SingleActivator(LogicalKeyboardKey.keyK, meta: true),
    ),
  ],
)
```

## ImpaktfullUiLineChart

A chart of one or more lines, straight or curved, with an optional gradient below them. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/line-chart)

- `ImpaktfullUiLineChart<T, E>(...)`: `data`* (`List<ImpaktfullUiLineChartItemData<T, E>>`), `width`, `height`, `semanticLabel` (a summary for screen readers).
- `ImpaktfullUiLineChartItemData<T, E>(points:*, offsetBuilder:*, style:, minX:, maxX:, minY:, maxY:)`, `ImpaktfullUiLineChartItemDataItem(x:*, y:*)`, `ImpaktfullUiLineChartItemStyle(lineColor:, isCurved:, strokeWidth:, gradientEnabled:, gradientColors:, gradientStops:)`.

```dart
ImpaktfullUiLineChart<DateTime, double>(
  height: 120,
  semanticLabel: 'Revenue of the last 6 months, rising from 10k to 25k',
  data: [
    ImpaktfullUiLineChartItemData(
      points: [
        for (final entry in _revenue)
          ImpaktfullUiLineChartItemDataItem(x: entry.month, y: entry.amount),
      ],
      offsetBuilder: (month, amount) => Offset(month.millisecondsSinceEpoch.toDouble(), amount),
      style: ImpaktfullUiLineChartItemStyle(isCurved: true, gradientEnabled: true),
    ),
  ],
)
```

## ImpaktfullUiListItem

A row with a title, a subtitle, a leading and a trailing asset, that shows a chevron when it can be tapped. `ImpaktfullUiSimpleListItem` is the lighter variant with builders for the leading, center and trailing widgets. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/list-item)

- `ImpaktfullUiListItem(...)`: `title`*, `subtitle`, `leading` (`ImpaktfullUiAsset?`), `trailing` (`ImpaktfullUiAsset?`), `onTap`, `onAsyncTap`, `type` (`ImpaktfullUiListItemType.neutral` / `.danger`).
- `ImpaktfullUiSimpleListItem(...)`: `title`*, `subtitle`, `leadingWidgetBuilder`, `centerWidgetBuilder`, `trailingWidgetBuilder`, `onTap`, `padding`, `borderRadius`, `type` (`ImpaktfullUiSimpleListItemType.neutral` / `.danger`).

```dart
ImpaktfullUiListItem(
  title: 'Settings',
  subtitle: 'Notifications, language and privacy',
  leading: theme.assets.icons.settings,
  onTap: _onSettingsTapped,
)
```

## ImpaktfullUiListView

A scrollable list with spacing or separators, a loading state, an empty placeholder and pull to refresh. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/list-view)

- `ImpaktfullUiListView<T>.builder(...)`: `items`*, `itemBuilder`* (`(context, item, index)`), `placeholderData`* (`ImpaktfullUiListViewPlaceholderData?`, the empty state), `spacing`, `padding`, `isLoading`, `onRefresh`, `itemsPerRow`, `shrinkWrap`, `reversed`, `scrollDirection`, `scrollPhysics`, `controller`, `leadingBuilder`, `trailingBuilder`, `useSafeArea`.
- `ImpaktfullUiListView<T>.separated(...)`: the same with `separatorBuilder` instead of `spacing`.
- `ImpaktfullUiListView(...)`: the same with `children`* instead of `items` and `itemBuilder`. `ImpaktfullUiListView.child(child:*)`: one scrollable child.
- `ImpaktfullUiListViewPlaceholderData(title:*, subtitle:, asset:, showAsset:, showRefreshBtn:, actions:)`.

```dart
ImpaktfullUiListView<User>.builder(
  items: users,
  isLoading: isLoading,
  spacing: 8,
  padding: const EdgeInsets.all(16),
  itemBuilder: (context, user, index) => ImpaktfullUiSimpleListItem(
    title: user.name,
    onTap: () => _onUserTapped(user),
  ),
  placeholderData: const ImpaktfullUiListViewPlaceholderData(title: 'No users found'),
  onRefresh: _onRefresh,
)
```

## ImpaktfullUiLoadingErrorData

Switches between a loading indicator, an error, an empty state and the content of a screen. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/loading-error-data)

- `ImpaktfullUiLoadingErrorData<T>(...)`: `isLoading`*, `builder`*, `items` (an empty list shows the no data state), `errorTitle`, `errorMessage` (the error state shows when one of them is set), `errorActions`, `errorAsset`, `errorAssetBuilder`, `noDataTitle`, `noDataMessage`, `noDataActions`, `noDataAsset`, `noDataAssetBuilder`.

```dart
ImpaktfullUiLoadingErrorData<Project>(
  isLoading: _isLoading,
  items: _projects,
  errorTitle: _error == null ? null : 'Something went wrong',
  errorMessage: _error,
  noDataTitle: 'No projects yet',
  builder: (context) => ProjectList(projects: _projects),
)
```

## ImpaktfullUiLoadingIndicator

A spinner for work of unknown length: circular, or the Lottie animation of the theme. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/loading-indicator)

- `ImpaktfullUiLoadingIndicator(...)`: `color`, `semanticLabel` (default `Loading`, from the localizations).
- `ImpaktfullUiLoadingIndicator.custom(...)`: `asset`* (e.g. a Lottie asset), `color`, `semanticLabel`.

```dart
const Center(
  child: ImpaktfullUiLoadingIndicator(semanticLabel: 'Loading messages'),
)
```

## ImpaktfullUiMarkdown

Renders a Markdown text with the headings, paragraphs, lists, links, code and images of the theme. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/markdown)

- `ImpaktfullUiMarkdown(...)`: `data`*, `onLinkTapped` (`FutureOr<void> Function(String url)?`).

```dart
ImpaktfullUiMarkdown(
  data: '# Release notes\n\nA **new** look for the [settings](https://example.com).',
  onLinkTapped: _onLinkTapped,
)
```

## ImpaktfullUiMasterDetail

A list with its detail next to it on big screens and on top of it on small screens. Return an `ImpaktfullUiMasterDetailItemScreen` from `detail` to give the detail its own title and actions. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/master-detail)

- `ImpaktfullUiMasterDetail(...)`: `navigation`* (the master), `detail`* (`Widget? Function(BuildContext)?`, `null` when nothing is selected), `title`, `subtitle`, `actions` (`List<ImpaktfullUiAdaptiveNavBarActionItem>`), `emptyDetail`, `onCloseDetail`, `onBackTapped`, `detailFlex`, `headerBottomChild`, `closeDetailBeforeMaster`.
- `ImpaktfullUiMasterDetailItemScreen(...)`: `child`*, `title`, `subtitle`, `actions`, `headerBottomChild`, `keepOriginalMasterTitle`.

```dart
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
      child: UserDetail(user: user),
    );
  },
)
```

## ImpaktfullUiMetric

A card with a title, a large value, an optional trend and actions, for a dashboard. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/metric)

- `ImpaktfullUiMetric(...)`: `title`*, `value`* (`String`), `subtitle`, `extraTextValue` (the trend), `leadingExtraTextValue`, `impactType` (`ImpaktfullUiMetricImpactType.positive`, `neutral`, `negative`, `branded`, `custom` (default)), `leadingAsset`, `leadingBuilder`, `leftValueBuilder`, `bottomValueBuilder`, `onTap`, `onMoreTapped`, `actions`.

```dart
ImpaktfullUiMetric(
  title: 'Users',
  value: '1.024',
  extraTextValue: '12%',
  leadingExtraTextValue: theme.assets.icons.arrowUp,
  impactType: ImpaktfullUiMetricImpactType.positive,
  onMoreTapped: _onMoreTapped,
)
```

## ImpaktfullUiModal

A dialog with a header, content and actions. Show it with the static `show` / `showSimple`. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/modal)

- `ImpaktfullUiModal(...)`: `title`, `subtitle`, `child`, `headerIcon`, `headerIconColor`, `headerChild`, `headerChildLocation`, `primaryActionTitle` + `onPrimaryActionTapped`, `secondaryActionTitle` + `onSecondaryActionTapped`, `actions`, `hasClose`, `onCloseTapped` (`Future<bool> Function()?`), `isDismissible`, `showDividers`, `width` (default 400), `childPadding`, `type` (`ImpaktfullUiModalType.neutral` / `.danger`).
- `ImpaktfullUiModal.simple(...)`: the same with a `content` text instead of `child`.
- `ImpaktfullUiModal.show<T>(context:*, builder:*, hasBlurredBackground:, barrierDismissible:, rootNavigator:)`, `ImpaktfullUiModal.showSimple<T>(context:*, title:, subtitle:, child:, actions:, ...)`.

```dart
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
);
```

## ImpaktfullUiMorseCodeTouchFeedback

Calls `onTap` only after its child is tapped as the morse code of a text, e.g. to open a hidden debug screen. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/morse-code-touch-feedback)

- `ImpaktfullUiMorseCodeTouchFeedback(...)`: `text`*, `onTap`*, `child`*, `shortDuration`, `ignoreChildPointerEvents`.

```dart
ImpaktfullUiMorseCodeTouchFeedback(
  text: 'sos',
  onTap: _onOpenDebugScreen,
  child: const Text('impaktfull'),
)
```

## ImpaktfullUiNavBar

The bar at the top of a screen with a title, a subtitle, a badge, a back or menu button and actions. `ImpaktfullUiScreen` builds one from its `title`, so you rarely need it on its own. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/nav-bar)

- `ImpaktfullUiNavBar(...)`: `title`, `subtitle`, `badge`, `onBackTapped`, `onDrawerTapped`, `isDrawerOpen`, `actions` (`List<Widget>`), `bottomChild`, `centerTitle`, `isFullScreen`.

```dart
ImpaktfullUiNavBar(
  title: 'Projects',
  onBackTapped: () => Navigator.of(context).pop(),
  actions: [
    ImpaktfullUiIconButton(
      asset: theme.assets.icons.add,
      tooltip: 'Add project',
      onTap: _onAddTapped,
    ),
  ],
)
```

## ImpaktfullUiNetworkImage

An image loaded from a URL, with an alt text and a fallback when it can not be loaded. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/network-image)

- `ImpaktfullUiNetworkImage(...)`: `url`*, `width`, `height`, `fit`, `semanticLabel`, `excludeFromSemantics`.
- `ImpaktfullUiNetworkImage.random(...)`: a random placeholder photo, for prototypes.

```dart
ImpaktfullUiNetworkImage(
  url: product.imageUrl,
  width: 120,
  height: 120,
  fit: BoxFit.cover,
  semanticLabel: product.name,
)
```

## ImpaktfullUiNotification

An alert with an icon, a title and a subtitle in five types, inline or as a snack (toast) with the static `show`. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/notification)

- `ImpaktfullUiNotification(...)`: `title`*, `subtitle`, `type` (`ImpaktfullUiNotificationType.success` (default), `warning`, `error`, `info`, `branded`), `onTap`, `onCloseTapped`, `width`, `alignment`, `leadingWidgetBuilder`, `centerWidgetBuilder`, `trailingWidgetBuilder`, `bottomWidgetBuilder`.
- `ImpaktfullUiNotification.show(title:*, subtitle:, type:, context:, showDuration:, onTap:, leading:, trailing:, width:, cancelActive:, cancelAll:, controller:)`: shows a snack through the `ImpaktfullUiApp`.

```dart
ImpaktfullUiNotification.show(
  title: 'Profile saved',
  subtitle: 'Your changes are visible to your team.',
  type: ImpaktfullUiNotificationType.success,
  context: context,
);
```

## ImpaktfullUiNotificationBadge

A dot or a count in a corner of an icon, an avatar or any other widget. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/notification-badge)

- `ImpaktfullUiNotificationBadge(...)`: `show`*, `child`*, `color`* (`Color?`, `null` for the theme colour), `text`, `size`, `location` (`ImpaktfullUiNotificationBadgeLocation.topRight` (default), `topLeft`, `bottomRight`, `bottomLeft`), `semanticLabel`.

```dart
ImpaktfullUiNotificationBadge(
  show: unreadCount > 0,
  text: unreadCount > 99 ? '99+' : '$unreadCount',
  color: null,
  child: ImpaktfullUiAssetWidget(asset: theme.assets.icons.list),
)
```

## ImpaktfullUiNumberInput

A number field with a minus and a plus button, an optional minimum, maximum and step. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/number-input)

- `ImpaktfullUiNumberInput<T extends num>(...)`: `value`*, `onChanged`*, `label`, `min`, `max`, `step`.

```dart
ImpaktfullUiNumberInput<int>(
  label: 'Quantity',
  value: _quantity,
  min: 1,
  max: 99,
  onChanged: (value) => setState(() => _quantity = value),
)
```

## ImpaktfullUiOptionSelector

A list of options to pick one from, usually shown in a modal or screen with the static `show`. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/option-selector)

- `ImpaktfullUiOptionSelector<T>(...)`: `options`*, `value`, `titleBuilder` (`String Function(T)`), `padding`.
- `ImpaktfullUiOptionSelector.show<T>(context:*, title:*, options:*, value:, titleBuilder:, subtitle:)` returns `Future<T?>`.

```dart
final country = await ImpaktfullUiOptionSelector.show<Country>(
  context: context,
  title: 'Country',
  options: _countries,
  value: _country,
  titleBuilder: (country) => country.name,
);
```

## ImpaktfullUiPagination

A previous and a next button with the current page between them. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/pagination)

- `ImpaktfullUiPagination(...)`: `page`*, `itemsPerPage`*, `amountOfItems`*, `onPageChanged`*.
- `ImpaktfullUiPagination.withAmountOfPages(...)`: `page`*, `itemsPerPage`*, `amountOfPages`*, `onPageChanged`*.

```dart
ImpaktfullUiPagination(
  page: _page,
  itemsPerPage: 20,
  amountOfItems: 200,
  onPageChanged: (page) => setState(() => _page = page),
)
```

## ImpaktfullUiPasswordStrengthIndicator

A row of bars that shows the strength of a password, with the requirements it meets and misses. It does not compute the strength: pass it. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/password-strength-indicator)

- `ImpaktfullUiPasswordStrengthIndicator(...)`: `strengthIndicatorIndex`* (`int?`, `null` or 0 (weak) to the last index of `strengthIndicators`), `requirements`* (`List<ImpaktfullUiPasswordStrengthIndicatorRequirement>`), `strengthIndicators` (`List<Color>?`, the colour per level).
- `ImpaktfullUiPasswordStrengthIndicatorRequirement(requirement:*, isMet:*)`.

```dart
ImpaktfullUiPasswordStrengthIndicator(
  strengthIndicatorIndex: _strength,
  requirements: [
    ImpaktfullUiPasswordStrengthIndicatorRequirement(
      requirement: 'At least 8 characters',
      isMet: _password.length >= 8,
    ),
  ],
)
```

## ImpaktfullUiPieChart

A chart of the parts of a whole: a pie, or a donut with a title in the middle, with a legend and a tooltip on hover, tap and the arrow keys. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/pie-chart)

- `ImpaktfullUiPieChart(...)`: `segments`* (`List<ImpaktfullUiPieChartSegment>`, clockwise from the top), `showLegend` (default `true`), `valueFormatter` (`String Function(double)`), `size`, `semanticLabel`.
- `ImpaktfullUiPieChart.donut(...)`: the same parameters, plus `holeRatio` (0 to 1), `centerTitle`, `centerSubtitle` or `center` (a widget instead of the two texts).
- `ImpaktfullUiPieChartSegment(title:*, value:*, color:)`: the chart shows every value as a part of the total.

```dart
ImpaktfullUiPieChart.donut(
  semanticLabel: 'Storage used per type',
  centerTitle: '64 GB',
  centerSubtitle: 'of 128 GB used',
  valueFormatter: (value) => '${value.round()} GB',
  segments: const [
    ImpaktfullUiPieChartSegment(title: 'Photos', value: 32),
    ImpaktfullUiPieChartSegment(title: 'Apps', value: 20),
    ImpaktfullUiPieChartSegment(title: 'Documents', value: 12),
  ],
)
```

## ImpaktfullUiPinCode

A number pad with a row of dots that shows how many digits of a pin code are entered. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/pin-code)

- `ImpaktfullUiPinCode(...)`: `code`*, `onChanged`*, `length` (default 4), `onSubmitted`.

```dart
SizedBox(
  height: 400,
  child: ImpaktfullUiPinCode(
    code: _code,
    length: 6,
    onChanged: (code) => setState(() => _code = code),
    onSubmitted: _unlock,
  ),
)
```

## ImpaktfullUiPlaceholder

An empty state with an illustration, a title, a subtitle and actions. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/placeholder)

- `ImpaktfullUiPlaceholder(...)`: `title`, `subtitle`, `actions`, `asset`, `assetBuilder`, `showAsset`, `titleStyle`, `subtitleStyle`, `margin`.

```dart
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
)
```

## ImpaktfullUiPopover

Your own content in a floating card next to a target widget: a filter form behind a "Filters" button, the details of an avatar. It opens below the target (above it when there is no room), closes on a tap outside and escape, and moves the keyboard focus into it and back. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/popover)

- `ImpaktfullUiPopover(...)`: `builder`* (`WidgetBuilder`, the content), `child` (the target, a tap on it toggles the popover) or `targetBuilder` (`(context, controller)`, for a target that handles taps itself, like a button), `controller`, `alignment` (`ImpaktfullUiPopoverAlignment.start` (default), `center`, `end`, follow the reading direction), `semanticLabel`.
- `ImpaktfullUiPopoverController()`: `open()`, `close()`, `toggle()`, `isOpen`. A `ChangeNotifier`: dispose one you created yourself.

```dart
ImpaktfullUiPopover(
  alignment: ImpaktfullUiPopoverAlignment.end,
  semanticLabel: 'Filters',
  targetBuilder: (context, controller) => ImpaktfullUiButton(
    type: ImpaktfullUiButtonType.secondaryGrey,
    title: 'Filters',
    onTap: controller.toggle,
  ),
  builder: (context) => const FilterForm(),
)
```

## ImpaktfullUiProgressIndicator

The progress of a task (0 to 1) as a line, a circle or a half circle, with an optional percentage. `ImpaktfullUiLineProgressIndicator`, `ImpaktfullUiCircleProgressIndicator` and `ImpaktfullUiHalfCircleProgressIndicator` are the three shapes on their own, with the same parameters (without `type`). [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/progress-indicator)

- `ImpaktfullUiProgressIndicator(...)`: `value`* (0 to 1), `type` (`ImpaktfullUiProgressIndicatorType.line` (default), `circle`, `halfCircle`), `showText`, `color`, `width`, `animate`, `semanticLabel`.

```dart
const ImpaktfullUiProgressIndicator(
  value: 0.4,
  showText: true,
  semanticLabel: 'Upload',
)
```

## ImpaktfullUiRadioButton

A radio button that selects one value out of a group. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/radio-button)

- `ImpaktfullUiRadioButton<T>(...)`: `value`*, `groupValue`* (the selected value), `onChanged`* (`ValueChanged<T>?`, `null` disables), `semanticLabel`.

```dart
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
)
```

## ImpaktfullUiRadioButtonListItem

A list item with a title, an optional subtitle and leading icon, and a radio button at the end. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/radio-button-list-item)

- `ImpaktfullUiRadioButtonListItem<T>(...)`: `title`*, `value`*, `groupValue`*, `onChanged`* (`null` disables), `subtitle`, `leading` (`ImpaktfullUiAsset?`).

```dart
ImpaktfullUiRadioButtonListItem<SortOrder>(
  title: 'Newest first',
  value: SortOrder.newest,
  groupValue: _sortOrder,
  onChanged: (value) => setState(() => _sortOrder = value),
)
```

## ImpaktfullUiRangeSlider

A slider with two thumbs to pick a range between a minimum and a maximum, e.g. a price from 20 to 80. Every thumb is focusable and a slider of its own for screen readers. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/range-slider)

- `ImpaktfullUiRangeSlider(...)`: `value`* (`RangeValues`), `min`*, `max`*, `onChanged`* (`ValueChanged<RangeValues>?`, `null` disables), `onChangeStart`, `onChangeEnd`, `divisions` (the values snap to that many equal steps, `null` (default) is continuous), `semanticLabel`, `semanticFormatterCallback` (`String Function(double)`).

```dart
ImpaktfullUiRangeSlider(
  value: _price,
  min: 0,
  max: 100,
  divisions: 20,
  semanticLabel: 'Price',
  semanticFormatterCallback: (value) => '€ ${value.round()}',
  onChanged: (value) => setState(() => _price = value),
)
```

## ImpaktfullUiRating

A rating with stars: `★★★½☆`. Read-only for an average (3.7 fills 70% of the fourth star), or the user rates with a tap, a drag or the arrow keys. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/rating)

- `ImpaktfullUiRating(...)`: `value`* (`double`, between 0 and `max`), `onChanged`* (`ValueChanged<double>?`, `null` is read-only), `max` (default `5`), `allowHalf`, `size` (`ImpaktfullUiRatingSize.small`, `medium` (default), `large`), `semanticLabel`.

```dart
ImpaktfullUiRating(
  value: _rating,
  allowHalf: true,
  semanticLabel: 'Your rating',
  onChanged: (value) => setState(() => _rating = value),
)
```

## ImpaktfullUiRefreshIndicator

Pull to refresh for a scrollable widget, in the colours of the theme. `ImpaktfullUiListView` and `ImpaktfullUiGridView` have it built in (`onRefresh`). [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/refresh-indicator)

- `ImpaktfullUiRefreshIndicator(...)`: `onRefresh`* (`Future<void> Function()?`), `child`*.

```dart
ImpaktfullUiRefreshIndicator(
  onRefresh: _onRefresh,
  child: ListView.builder(
    itemCount: _messages.length,
    itemBuilder: (context, index) => MessageItem(message: _messages[index]),
  ),
)
```

## ImpaktfullUiResponsiveLayout

Shows another widget for small, medium, large and extra large screens (breakpoints from the theme). The static helpers answer the same question in code. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/responsive-layout)

- `ImpaktfullUiResponsiveLayout(...)`: `small`* (`WidgetBuilder`), `medium`, `large`, `extraLarge` (a missing size uses the next smaller one).
- `ImpaktfullUiResponsiveLayout.isSmallOrSmaller(context)`, `isMediumOrSmaller`, `isLargeOrSmaller`, `isSmallOrBigger`, `isMediumOrBigger`, `isLargeOrBigger`, `isExtraLargeOrBigger`.

```dart
ImpaktfullUiResponsiveLayout(
  small: (context) => const PhoneLayout(),
  large: (context) => const DesktopLayout(),
)
```

## ImpaktfullUiResponsiveRow

Lays out its children in rows with a number of columns per screen size. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/responsive-row)

- `ImpaktfullUiResponsiveRow(...)`: `children`*, `maxColumns` (default 1), `mediumMaxColumns`, `largeMaxColumns`, `extraLargeMaxColumns`, `horizontalSpacing`, `verticalSpacing`.

```dart
ImpaktfullUiResponsiveRow(
  maxColumns: 1,
  mediumMaxColumns: 2,
  largeMaxColumns: 3,
  horizontalSpacing: 16,
  verticalSpacing: 16,
  children: [for (final metric in metrics) MetricCard(metric: metric)],
)
```

## ImpaktfullUiScreen

A screen with a nav bar, a drawer, a floating action button and a bottom child. Use it for every screen instead of `Scaffold`. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/screen)

- `ImpaktfullUiScreen(...)`: `child`*, `title` (shows a nav bar), `subtitle`, `onBackTapped`, `actions` (`List<Widget>`), `centerTitle`, `isFullScreen`, `drawer` + `isDrawerEnabled`, `floatingActionButton`, `floatingActionButtonAlignment`, `bottomChild` (bottom navigation, bottom actions), `bottomNavBarChild` (e.g. an `ImpaktfullUiTabBar` under the nav bar), `canPop`, `onPopInvoked`, `resizeToAvoidBottomInset`.
- `ImpaktfullUiScreen.of(context)` / `maybeOf(context)`.

```dart
ImpaktfullUiScreen(
  title: 'Profile',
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
  child: const ProfileContent(),
)
```

## ImpaktfullUiSectionTitle

The title of a section with an optional overline, subtitle and actions. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/section-title)

- `ImpaktfullUiSectionTitle(...)`: `title`*, `subtitle`, `overline`, `actions`, `margin`, `textAlign`.

```dart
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
)
```

## ImpaktfullUiSegmentedControl

A row of equal-width segments to pick one value, with an animated indicator. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/segmented-control)

- `ImpaktfullUiSegmentedControl<T>(...)`: `value`*, `items`*, `onChanged`*, `titleBuilder` (`(context, item) => String`), `leadingBuilder`, `trailingBuilder`.

```dart
ImpaktfullUiSegmentedControl<Period>(
  value: _period,
  items: Period.values,
  titleBuilder: (context, period) => period.title,
  onChanged: (period) => setState(() => _period = period),
)
```

## ImpaktfullUiSelectableListItem

A list item that shows a check mark at the end when it is selected. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/selectable-list-item)

- `ImpaktfullUiSelectableListItem(...)`: `title`*, `isSelected`*, `onChanged` (`ValueChanged<bool>?`), `subtitle`, `leading` (`ImpaktfullUiAsset?`), `trailingBuilder`.

```dart
ImpaktfullUiSelectableListItem(
  title: 'English',
  isSelected: _language == 'en',
  onChanged: (isSelected) => setState(() => _language = 'en'),
)
```

## ImpaktfullUiSeparatedColumn

A column of children with a divider between them, on a card background with an optional title. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/separated-column)

- `ImpaktfullUiSeparatedColumn(...)`: `children`*, `title`, `showFirstDivider`, `showLastDivider`, `titleMargin`, `separatorMargin`.

```dart
ImpaktfullUiSeparatedColumn(
  title: 'Account',
  children: [
    ImpaktfullUiSimpleListItem(title: 'Profile', onTap: _onProfileTapped),
    ImpaktfullUiSimpleListItem(title: 'Log out', onTap: _onLogOutTapped),
  ],
)
```

## ImpaktfullUiSidebarNavigation

The navigation at the side of a tablet or desktop app, with a logo, `ImpaktfullUiSidebarNavigationItem`s (with sub items), a footer and a secondary column. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/sidebar-navigation)

- `ImpaktfullUiSidebarNavigation(...)`: `asset` (logo), `header`, `content`, `items`, `secondaryContent`, `secondaryItems`, `footerItems`, `footer`, `width` (default 350).
- `ImpaktfullUiSidebarNavigationItem(...)`: `title`*, `onTap`, `leading` (`ImpaktfullUiAsset?`), `isSelected`, `items` (sub items, makes it expandable).

```dart
ImpaktfullUiSidebarNavigation(
  asset: theme.assets.images.logo,
  items: [
    ImpaktfullUiSidebarNavigationItem(
      leading: theme.assets.icons.home,
      title: 'Home',
      isSelected: _page == AppPage.home,
      onTap: () => _goTo(AppPage.home),
    ),
  ],
  footerItems: [
    ImpaktfullUiSidebarNavigationItem(title: 'Help', onTap: _onHelpTapped),
  ],
)
```

## ImpaktfullUiSkeleton

A shimmering box or circle in the shape of content that is still loading. It has no default constructor. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/skeleton)

- `ImpaktfullUiSkeleton.box(width:*, height:*, borderRadius:)`, `ImpaktfullUiSkeleton.circle(width:*, height:*)`, `ImpaktfullUiSkeleton.factor(widthFactor:, heightFactor:, width:, height:, borderRadius:)`.

```dart
const ImpaktfullUiAutoLayout.horizontal(
  spacing: 12,
  children: [
    ImpaktfullUiSkeleton.circle(width: 40, height: 40),
    Expanded(child: ImpaktfullUiSkeleton.factor(widthFactor: 0.6, height: 16)),
  ],
)
```

## ImpaktfullUiSlider

A slider to pick a value between a minimum and a maximum, with an optional legend. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/slider)

- `ImpaktfullUiSlider(...)`: `value`*, `min`*, `max`*, `onChanged` (`null` disables), `step`, `semanticLabel`, `semanticFormatterCallback`, `legendBuilder`, `legendAlignment` (`ImpaktfullUiSliderLegendAlignment.aboveSlider` (default), `belowSlider`, `behindSlider`).

```dart
ImpaktfullUiSlider(
  value: _volume,
  min: 0,
  max: 10,
  step: 1,
  semanticLabel: 'Volume',
  onChanged: (value) => setState(() => _volume = value),
)
```

## ImpaktfullUiSnackyConfigurator

Shows the snacks (toasts) of the `snacky` package (re-exported by impaktfull_ui) as notifications in the style of the theme. `ImpaktfullUiApp` adds it for you: use `ImpaktfullUiNotification.show` or `SnackyController.instance` to show a snack. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/snacky-configurator)

- `ImpaktfullUiSnackyConfigurator(...)`: `app`*, `snackyController`, `snackyBuilder`, `locale`.

```dart
SnackyController.instance.showMessage(
  (context) => const Snacky(
    title: 'Saved',
    subtitle: 'Your changes are saved',
    type: SnackyType.success,
    canBeClosed: true,
  ),
);
```

## ImpaktfullUiStatusBar

Sets the colour of the icons and text of the system status bar for the screen below it. It has no default constructor. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/status-bar)

- `ImpaktfullUiStatusBar.light(child:*)` (light icons, for a dark background), `ImpaktfullUiStatusBar.dark(child:*)`, `ImpaktfullUiStatusBar.custom(child:*, isDark:*)`, `ImpaktfullUiStatusBar.onBackgroundColor(backgroundColor:*, child:*)`.

```dart
ImpaktfullUiStatusBar.light(
  child: PhotoViewer(photo: photo),
)
```

## ImpaktfullUiStepper

Shows the progress through the steps of a flow, as bars or as icons, with an optional title per step. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/stepper)

- `ImpaktfullUiStepper.simple(currentStep:*, amountOfSteps:*)`: bars.
- `ImpaktfullUiStepper(...)`: `items`* (`List<ImpaktfullUiStepperItem>`), `orientation` (`ImpaktfullUiStepperOrientation.horizontal` (default) / `.vertical`).
- `ImpaktfullUiStepperItem(isCompleted:*, title:, subtitle:, asset:)`.

```dart
ImpaktfullUiStepper.simple(
  currentStep: 1,
  amountOfSteps: 4,
)
```

## ImpaktfullUiSwitch

A switch that turns a setting on or off. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/switch)

- `ImpaktfullUiSwitch(...)`: `value`*, `onChanged`* (`ValueChanged<bool>?`, `null` disables), `semanticLabel`.

```dart
ImpaktfullUiSwitch(
  value: _notifications,
  onChanged: (value) => setState(() => _notifications = value),
  semanticLabel: 'Notifications',
)
```

## ImpaktfullUiSwitchListItem

A list item with a title, an optional subtitle and leading icon, and a switch at the end. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/switch-list-item)

- `ImpaktfullUiSwitchListItem(...)`: `title`*, `value`*, `onChanged`* (`null` disables), `subtitle`, `leading` (`ImpaktfullUiAsset?`).

```dart
ImpaktfullUiSwitchListItem(
  title: 'Dark mode',
  subtitle: 'Follows the system when off',
  value: _darkMode,
  onChanged: (value) => setState(() => _darkMode = value),
)
```

## ImpaktfullUiTabBar

A row of `ImpaktfullUiTabBarItem`s driven by a `TabController`, with a marker under the selected tab. Put it in `bottomNavBarChild` of an `ImpaktfullUiScreen` and the pages in a `TabBarView` with the same controller. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/tab-bar)

- `ImpaktfullUiTabBar(...)`: `controller`*, `items`* (`List<Widget>`).
- `ImpaktfullUiTabBarItem(...)`: `index`*, `controller`*, `title`*.

```dart
ImpaktfullUiScreen(
  title: 'Inbox',
  bottomNavBarChild: ImpaktfullUiTabBar(
    controller: _tabController,
    items: [
      ImpaktfullUiTabBarItem(title: 'Unread', index: 0, controller: _tabController),
      ImpaktfullUiTabBarItem(title: 'All', index: 1, controller: _tabController),
    ],
  ),
  child: TabBarView(
    controller: _tabController,
    children: const [UnreadList(), AllList()],
  ),
)
```

## ImpaktfullUiTable

A table with a header, rows of text, badge, checkbox or custom cells, a loading state and horizontal scrolling. `ImpaktfullUiTableHeader` (of `ImpaktfullUiTableHeaderItem`s) and `ImpaktfullUiTableRow` (of `ImpaktfullUiTableRowItem`s) are its parts; `ImpaktfullUiTable` builds the header from `titles`. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/table)

- `ImpaktfullUiTable(...)`: `titles`* (`List<ImpaktfullUiTableHeaderItem>`), `content`* (`List<ImpaktfullUiTableRow>`), `columnConfig` (`ImpaktfullUiTableColumnConfig(flex:)`, `.fixedSize(size:)`, `.size(minWidth:, maxWidth:)`), `isLoading`, `shrinkWrap`.
- `ImpaktfullUiTableHeaderItem(title:, onTap:, ascending:)`, `ImpaktfullUiTableHeaderItem.checkbox(isSelected:*, onChanged:*)`.
- `ImpaktfullUiTableRow(columns:*, onTap:, isSelected:)`.
- `ImpaktfullUiTableRowItem.text(title:*, subtitle:)`, `.checkbox(isSelected:*, onChanged:*)`, `.badge(title:*, badgeType:)`, `.custom(builder:*)`.

```dart
ImpaktfullUiTable(
  columnConfig: const [
    ImpaktfullUiTableColumnConfig(flex: 3),
    ImpaktfullUiTableColumnConfig(flex: 1),
  ],
  titles: [
    ImpaktfullUiTableHeaderItem(title: 'Name', ascending: _ascending, onTap: _onSortTapped),
    const ImpaktfullUiTableHeaderItem(title: 'Status'),
  ],
  content: [
    for (final user in _users)
      ImpaktfullUiTableRow(
        onTap: () => _onUserTapped(user),
        columns: [
          ImpaktfullUiTableRowItem.text(title: user.name, subtitle: user.email),
          ImpaktfullUiTableRowItem.badge(title: user.status, badgeType: ImpaktfullUiBadgeType.success),
        ],
      ),
  ],
)
```

## ImpaktfullUiTagInputField

An input field where what the user types becomes tags: enter or a comma adds a tag, backspace in an empty field removes the last one, and matching suggestions show below the field. It looks like an `ImpaktfullUiInputField`. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/tag-input-field)

- `ImpaktfullUiTagInputField(...)`: `value`* (`List<String>`, the tags), `onChanged`* (`ValueChanged<List<String>>?`, `null` disables), `label`, `placeholder`, `hint`, `error`, `suggestions` (`List<String>`, the ones that contain the typed text and are not a tag yet show), `maxSuggestions` (default `5`), `focusNode`.

```dart
ImpaktfullUiTagInputField(
  label: 'Topics',
  placeholder: 'Add a topic',
  value: _topics,
  suggestions: const ['flutter', 'dart', 'firebase'],
  onChanged: (value) => setState(() => _topics = value),
)
```

## ImpaktfullUiTheme

The theme and the widgets that provide and read it: `ImpaktfullUiThemeConfigurator` (a theme for a subtree), `ImpaktfullUiThemeBuilder` (builds with the theme) and `ImpaktfullUiComponentThemeBuilder<T>` (builds with one component theme). See [theming.md](theming.md). [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/theme)

- `ImpaktfullUiTheme.of(context)`, `ImpaktfullUiTheme.getDefault()`, `ImpaktfullUiTheme.getDefaultDark()`, `ImpaktfullUiTheme.custom(...)`, `copyWith(...)`, `copyWithBaseTokens(...)`.
- `ImpaktfullUiThemeConfigurator(theme:*, child:*)`.
- `ImpaktfullUiThemeBuilder(builder:*)` (`(context, theme)`).
- `ImpaktfullUiComponentThemeBuilder<T>(builder:*, overrideComponentTheme:)` (`(context, componentTheme)`).

```dart
ImpaktfullUiThemeBuilder(
  builder: (context, theme) => Text(
    'Hello',
    style: theme.textStyles.onCanvas.text.medium,
  ),
)
```

## ImpaktfullUiTimePicker

Two fields to type the hours and minutes of a time, with an AM/PM toggle in the 12-hour format. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/time-picker)

- `ImpaktfullUiTimePicker(...)`: `value`* (`TimeOfDay?`), `onChanged`*, `label`, `use24HourFormat`.

```dart
ImpaktfullUiTimePicker(
  label: 'Start time',
  value: _startTime,
  onChanged: (value) => setState(() => _startTime = value),
)
```

## ImpaktfullUiTooltip

A short message that appears on hover, long press or tap, in the colours of the theme. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/tooltip)

- `ImpaktfullUiTooltip(...)`: `message`* (`String?`), `child`*, `triggerMode` (`ImpaktfullUiTooltipTriggerMode.longTap` (default) / `.tap`).

```dart
ImpaktfullUiTooltip(
  message: 'Synced 2 minutes ago',
  child: ImpaktfullUiAssetWidget(asset: theme.assets.icons.checkCircle),
)
```

## ImpaktfullUiTouchFeedback

The tap, hover, focus and pressed feedback that every interactive component is built on. Use it to make a custom widget tappable with the look, keyboard support and semantics of the package. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/touch-feedback)

- `ImpaktfullUiTouchFeedback(...)`: `onTap`* (`null` disables), `child`*, `onDoubleTap`, `onLongPress`, `onTapDown`, `onTapUp`, `onTapCancel`, `onFocus`, `tooltip`, `borderRadius`, `color`, `border`, `shadow`, `cursor`, `focusNode`, `canRequestFocus`, `autofocus`, `useFocusColor`.

```dart
ImpaktfullUiTouchFeedback(
  borderRadius: theme.dimens.borderRadius,
  tooltip: 'Open the profile',
  onTap: _onProfileTapped,
  child: const Padding(
    padding: EdgeInsets.all(16),
    child: Text('Profile'),
  ),
)
```

## ImpaktfullUiTouchFeedbackSequence

Calls `onTap` only after its child is tapped a number of times in a row, e.g. to open a hidden debug screen. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/touch-feedback-sequence)

- `ImpaktfullUiTouchFeedbackSequence(...)`: `child`*, `onTap`*, `requiredTaps` (default 2), `ignoreChildPointerEvents`.

```dart
ImpaktfullUiTouchFeedbackSequence(
  requiredTaps: 7,
  onTap: _onOpenDebugScreen,
  child: Text('Version $version'),
)
```

## ImpaktfullUiUnifiedScreenLayout

A layout with a centered column of limited width and optional parts above, below and next to it. The building blocks are laid out with it. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/unified-screen-layout)

- `ImpaktfullUiUnifiedScreenLayout(...)`: `centerChild`*, `topBuilder`, `bottomBuilder`, `startBuilder`, `endBuilder` (return `null` to show nothing), `alignment`.

```dart
ImpaktfullUiUnifiedScreenLayout(
  topBuilder: (context) => const Center(child: Logo()),
  centerChild: const LoginForm(),
  bottomBuilder: (context) => const TermsAndConditions(),
)
```

## ImpaktfullUiVirtualKeyboard

An on-screen keyboard with its own input line, for kiosks and devices without a system keyboard. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/virtual-keyboard)

- `ImpaktfullUiVirtualKeyboard(...)`: `controller`* (`ImpaktfullUiVirtualKeyboardTextEditController(config:*, text:)`, e.g. with `ImpaktfullUiVirtualQwertyKeyboardConfig()`), `onChanged`, `onSubmitted`, `obscureText`, `width`.
- `ImpaktfullUiVirtualKeyboard.show(context:*, controller:*, onChanged:, onSubmitted:, obscureText:)`.

```dart
ImpaktfullUiVirtualKeyboard(
  controller: _keyboardController,
  onChanged: (text) => setState(() => _name = text),
  onSubmitted: _onSubmitted,
)
```

## ImpaktfullUiWrap

A horizontal wrap with a spacing between children and between runs. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/wrap)

- `ImpaktfullUiWrap(...)`: `children`*, `spacing`, `runSpacing`.

```dart
ImpaktfullUiWrap(
  spacing: 8,
  runSpacing: 8,
  children: [
    for (final tag in tags) ImpaktfullUiBadge(type: ImpaktfullUiBadgeType.secondary, title: tag),
  ],
)
```

## ImpaktfullUiWysiwyg

A Markdown editor with formatting actions and a preview. [Docs](https://docs.page/impaktfull/flutter_impaktfull_ui/components/wysiwyg)

- `ImpaktfullUiWysiwyg(...)`: `value`* (`String?`), `onChanged`*, `showPreview` (default `true`), `actions` (`List<ImpaktfullUiWysiwygAction>`, default `ImpaktfullUiWysiwygAction.basicValues`), `type` (`ImpaktfullUiWysiwygType.markdown`).

```dart
ImpaktfullUiWysiwyg(
  value: _description,
  onChanged: (value) => setState(() => _description = value),
)
```
