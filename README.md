# impaktfull_ui

**Polished, accessible Flutter UI that takes on your brand from a handful of tokens.**
100+ themeable components and ready-made screens, in light and dark, on every platform.

[![pub package](https://img.shields.io/pub/v/impaktfull_ui.svg)](https://pub.dev/packages/impaktfull_ui)
[![pub points](https://img.shields.io/pub/points/impaktfull_ui)](https://pub.dev/packages/impaktfull_ui/score)
[![pub likes](https://img.shields.io/pub/likes/impaktfull_ui)](https://pub.dev/packages/impaktfull_ui/score)
[![validate](https://github.com/impaktfull/flutter_impaktfull_ui/actions/workflows/validate.yml/badge.svg)](https://github.com/impaktfull/flutter_impaktfull_ui/actions/workflows/validate.yml)
[![publish to github pages](https://github.com/impaktfull/flutter_impaktfull_ui/actions/workflows/publish_to_githubpages.yaml/badge.svg)](https://github.com/impaktfull/flutter_impaktfull_ui/actions/workflows/publish_to_githubpages.yaml)
[![docs](https://img.shields.io/badge/docs-docs.page-7D64F2)](https://docs.page/impaktfull/flutter_impaktfull_ui)
[![live demo](https://img.shields.io/badge/Live%20Demo-Available-7D64F2)](https://example.impaktfull-ui.opensource.impaktfull.com)
[![license](https://img.shields.io/badge/license-BSD--3--Clause-blue)](https://github.com/impaktfull/flutter_impaktfull_ui/blob/main/LICENSE)

**[Documentation](https://docs.page/impaktfull/flutter_impaktfull_ui)** · **[Live demo](https://example.impaktfull-ui.opensource.impaktfull.com)** · **[pub.dev](https://pub.dev/packages/impaktfull_ui)** · **[Changelog](https://github.com/impaktfull/flutter_impaktfull_ui/blob/main/CHANGELOG.md)**

[![impaktfull_ui components in light and dark: a login form, metrics, a date range picker, notifications, buttons, a chat and a bar chart](https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/docs/assets/readme/hero.png)](https://example.impaktfull-ui.opensource.impaktfull.com)

## Why impaktfull_ui

- 🧩 **100+ components and ready-made screens.** Buttons, inputs, date and time pickers, tables, charts, chat, command menu, navigation, modals, notifications and more, plus login, register and licenses screens in one widget each.
- ✨ **A refined default theme.** The look of [impaktfull.com](https://impaktfull.com): Geist typography, a purple accent, a light and a dark variant that follow the platform.
- 🎨 **Your brand from a few tokens.** Pass your colours, radius, spacing and fonts once and every component follows. Change any token of any component when the design asks for it.
- 🧱 **Design system presets.** Start from a theme in the style of [shadcn/ui](https://ui.shadcn.com) or [Ant Design](https://ant.design), light and dark, built with the same public API you use.
- ♿ **Accessible by default.** Semantics for screen readers, keyboard navigation with a focus ring, "reduce motion" support, and tests against Flutter's text contrast and tap target guidelines.
- 🌍 **Every platform.** Android, iOS, macOS, Windows, Linux and the web, compiled to JS and to Wasm. CI builds the example app for each of them on every pull request.
- 🌐 **Localization and right-to-left.** Every text has an English default and can be translated for the whole app or one widget. Every component mirrors in Arabic or Hebrew.
- ✅ **Tested in every theme.** Each component has golden tests in every shipped theme, light and dark, so a hardcoded colour or size never slips through.
- 🔁 **Safe upgrades.** Public API is never removed in one step: a rename ships as a deprecation, and `dart fix --apply` migrates your code.
- 🤖 **Docs for people and agents.** A docs page with a screenshot for every component, and an [agent skill](https://docs.page/impaktfull/flutter_impaktfull_ui/guides/coding-agents) that teaches coding agents to build with impaktfull_ui.

## Built with impaktfull_ui

Four made-up products, built with nothing but impaktfull_ui components. Every one is responsive and comes in light and dark. Open them in the live demo:

| [![Brewline: subscription commerce, built with impaktfull_ui](https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/docs/assets/readme/demos/brewline.png)](https://example.impaktfull-ui.opensource.impaktfull.com/#/demos/brewline)<br>**[Brewline](https://example.impaktfull-ui.opensource.impaktfull.com/#/demos/brewline)** · Subscription commerce<br>The back office of a coffee subscription: revenue, orders, settings and the sign-up of a new roaster. | [![Fernbank: banking, built with impaktfull_ui](https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/docs/assets/readme/demos/fernbank.png)](https://example.impaktfull-ui.opensource.impaktfull.com/#/demos/fernbank)<br>**[Fernbank](https://example.impaktfull-ui.opensource.impaktfull.com/#/demos/fernbank)** · Banking<br>A personal bank: balances, cards, spending by category and every transaction, searchable and filterable. |
|:-:|:-:|
| [![Tandem: project management, built with impaktfull_ui](https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/docs/assets/readme/demos/tandem.png)](https://example.impaktfull-ui.opensource.impaktfull.com/#/demos/tandem)<br>**[Tandem](https://example.impaktfull-ui.opensource.impaktfull.com/#/demos/tandem)** · Project management<br>A team workspace: projects, a task board, filters, context menus and a command menu for everything. | [![Harbor & Pine: travel booking, built with impaktfull_ui](https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/docs/assets/readme/demos/harbor.png)](https://example.impaktfull-ui.opensource.impaktfull.com/#/demos/harbor)<br>**[Harbor & Pine](https://example.impaktfull-ui.opensource.impaktfull.com/#/demos/harbor)** · Travel booking<br>Book a cabin by the water: dates, guests, reviews and a chat with your host. |

The [live demo](https://example.impaktfull-ui.opensource.impaktfull.com) also has a searchable catalog of every component, with a playground and its code, and a theme builder that gives you the code of your own theme. Its source is in [`example/`](https://github.com/impaktfull/flutter_impaktfull_ui/tree/main/example).

## Quick start

```bash
flutter pub add impaktfull_ui
```

Wrap your app in `ImpaktfullUiApp` (it replaces `MaterialApp`) and use the components:

```dart
import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiApp(
      title: 'My App',
      impaktfullUiTheme: ImpaktfullUiTheme.getDefault(),
      impaktfullUiDarkTheme: ImpaktfullUiTheme.getDefaultDark(),
      home: ImpaktfullUiScreen(
        title: 'Home',
        child: ImpaktfullUiListView(
          padding: const EdgeInsets.all(16),
          spacing: 16,
          children: [
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.primary,
              title: 'Say hi',
              onTap: () => ImpaktfullUiNotification.show(title: 'Hi there!'),
            ),
          ],
        ),
      ),
    );
  }
}
```

Good to know:

- **Flutter 3.47 or newer** (3.50 recommended). impaktfull_ui is built on [`material_ui`](https://pub.dev/packages/material_ui) and [`cupertino_ui`](https://pub.dev/packages/cupertino_ui): when you need a Material widget, import `package:material_ui/material_ui.dart`, not `package:flutter/material.dart`. See [Upgrading](https://docs.page/impaktfull/flutter_impaktfull_ui/upgrading).
- **Fonts.** The package ships no fonts. The default theme asks for Geist and Geist Mono (declared as `GeistMono`): bundle them in your own `pubspec.yaml` (free under the SIL Open Font License), or pass your own families. See [Fonts, images and icons](https://docs.page/impaktfull/flutter_impaktfull_ui/theming/fonts-images-and-icons).

The [Quick Start](https://docs.page/impaktfull/flutter_impaktfull_ui/getting-started) walks through the rest: your brand, your fonts and a first screen.

## Components

Every component is prefixed with `ImpaktfullUi`, reads its look from the theme and takes a `theme` parameter to change it for one widget. A few of them, in light and dark:

| [![Button](https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/docs/assets/readme/tour/button.png)](https://docs.page/impaktfull/flutter_impaktfull_ui/components/button)<br>[Button](https://docs.page/impaktfull/flutter_impaktfull_ui/components/button) | [![Input Field](https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/docs/assets/readme/tour/input-field.png)](https://docs.page/impaktfull/flutter_impaktfull_ui/components/input-field)<br>[Input Field](https://docs.page/impaktfull/flutter_impaktfull_ui/components/input-field) |
|:-:|:-:|
| [![Date Picker](https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/docs/assets/readme/tour/date-picker.png)](https://docs.page/impaktfull/flutter_impaktfull_ui/components/date-picker)<br>[Date Picker](https://docs.page/impaktfull/flutter_impaktfull_ui/components/date-picker) | [![Notification](https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/docs/assets/readme/tour/notification.png)](https://docs.page/impaktfull/flutter_impaktfull_ui/components/notification)<br>[Notification](https://docs.page/impaktfull/flutter_impaktfull_ui/components/notification) |
| [![Table](https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/docs/assets/readme/tour/table.png)](https://docs.page/impaktfull/flutter_impaktfull_ui/components/table)<br>[Table](https://docs.page/impaktfull/flutter_impaktfull_ui/components/table) | [![Metric](https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/docs/assets/readme/tour/metric.png)](https://docs.page/impaktfull/flutter_impaktfull_ui/components/metric)<br>[Metric](https://docs.page/impaktfull/flutter_impaktfull_ui/components/metric) |
| [![Sidebar Navigation](https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/docs/assets/readme/tour/sidebar-navigation.png)](https://docs.page/impaktfull/flutter_impaktfull_ui/components/sidebar-navigation)<br>[Sidebar Navigation](https://docs.page/impaktfull/flutter_impaktfull_ui/components/sidebar-navigation) | [![Pie Chart](https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/docs/assets/readme/tour/pie-chart.png)](https://docs.page/impaktfull/flutter_impaktfull_ui/components/pie-chart)<br>[Pie Chart](https://docs.page/impaktfull/flutter_impaktfull_ui/components/pie-chart) |

**[Browse every component in the docs](https://docs.page/impaktfull/flutter_impaktfull_ui)**, each with its parameters, theme tokens and a screenshot, or try them in the [live demo](https://example.impaktfull-ui.opensource.impaktfull.com).

<details>
<summary><b>All 108 components</b></summary>

### Component List

- ImpaktfullUiAccordion
- ImpaktfullUiActionMenu
- ImpaktfullUiAdaptiveNavBar
  - ImpaktfullUiAdaptiveNavBarActionItem
- ImpaktfullUiAdaptivePageRoute
- ImpaktfullUiAdaptiveSafeArea
- ImpaktfullUiAdaptiveScreen
- ImpaktfullUiApp
- ImpaktfullUiAssetWidget
  - ImpaktfullUiAsset.icon
  - ImpaktfullUiAsset.lottie
  - ImpaktfullUiAsset.network
  - ImpaktfullUiAsset.pixel
  - ImpaktfullUiAsset.rive
  - ImpaktfullUiAsset.svg
- ImpaktfullUiAutoComplete
- ImpaktfullUiAutoLayout
- ImpaktfullUiAvatar
- ImpaktfullUiBadge
  - ImpaktfullUiCustomBadgeWidget
- ImpaktfullUiBarChart
- ImpaktfullUiBottomActions
- ImpaktfullUiBottomNavigation
  - ImpaktfullUiBottomNavigationItem
- ImpaktfullUiBottomSheet
- ImpaktfullUiBreadcrumbs
  - ImpaktfullUiBreadcrumbItem
- ImpaktfullUiButton
- ImpaktfullUiButtonGroup
- ImpaktfullUiCalendar
  - ImpaktfullUiCalendarList
  - ImpaktfullUiCalendarWeek
- ImpaktfullUiCard
- ImpaktfullUiCarousel
- ImpaktfullUiChat
- ImpaktfullUiCheckbox
- ImpaktfullUiCheckboxListItem
- ImpaktfullUiChip
- ImpaktfullUiClampedFractionallySizedBox
- ImpaktfullUiCmsHeader
- ImpaktfullUiColorInputField
- ImpaktfullUiColorPicker
- ImpaktfullUiCommandMenu
  - ImpaktfullUiCommandMenuWindow
- ImpaktfullUiConfetti
- ImpaktfullUiContainer
- ImpaktfullUiContextMenu
- ImpaktfullUiDateInputField
- ImpaktfullUiDatePicker
  - ImpaktfullUiDatePicker.range
- ImpaktfullUiDateTimePicker
- ImpaktfullUiDesktopPageRoute
- ImpaktfullUiDivider
- ImpaktfullUiDropdown
- ImpaktfullUiFilePicker
- ImpaktfullUiFloatingActionButton
- ImpaktfullUiFluidPadding
- ImpaktfullUiFocusFeedback
- ImpaktfullUiGallery
  - ImpaktfullUiGalleryFullScreen
  - ImpaktfullUiGalleryHeroItem
- ImpaktfullUiGridView
- ImpaktfullUiHorizontalTab
  - ImpaktfullUiHorizontalTabs
- ImpaktfullUiHoverFeedback
- ImpaktfullUiIconButton
- ImpaktfullUiImageCrop
- ImpaktfullUiInputField
  - ImpaktfullUiInputFieldAction
- ImpaktfullUiIntroduction
- ImpaktfullUiKbd
- ImpaktfullUiLineChart
- ImpaktfullUiListItem
  - ImpaktfullUiSimpleListItem
- ImpaktfullUiListView
- ImpaktfullUiLoadingErrorData
- ImpaktfullUiLoadingIndicator
- ImpaktfullUiMarkdown
- ImpaktfullUiMasterDetail
  - ImpaktfullUiMasterDetailItemScreen
- ImpaktfullUiMetric
- ImpaktfullUiModal
- ImpaktfullUiMorseCodeTouchFeedback
- ImpaktfullUiNavBar
- ImpaktfullUiNetworkImage
- ImpaktfullUiNotification
- ImpaktfullUiNotificationBadge
- ImpaktfullUiNumberInput
- ImpaktfullUiOptionSelector
- ImpaktfullUiPagination
- ImpaktfullUiPasswordStrengthIndicator
- ImpaktfullUiPieChart
- ImpaktfullUiPinCode
- ImpaktfullUiPlaceholder
- ImpaktfullUiPopover
- ImpaktfullUiProgressIndicator
  - ImpaktfullUiCircleProgressIndicator
  - ImpaktfullUiHalfCircleProgressIndicator
  - ImpaktfullUiLineProgressIndicator
- ImpaktfullUiRadioButton
- ImpaktfullUiRadioButtonListItem
- ImpaktfullUiRangeSlider
- ImpaktfullUiRating
- ImpaktfullUiRefreshIndicator
- ImpaktfullUiResponsiveLayout
- ImpaktfullUiResponsiveRow
- ImpaktfullUiScreen
- ImpaktfullUiSectionTitle
- ImpaktfullUiSegmentedControl
- ImpaktfullUiSelectableListItem
- ImpaktfullUiSeparatedColumn
- ImpaktfullUiSidebarNavigation
  - ImpaktfullUiSidebarNavigationItem
- ImpaktfullUiSkeleton
- ImpaktfullUiSlider
- ImpaktfullUiSnackyConfigurator
- ImpaktfullUiStatusBar
- ImpaktfullUiStepper
- ImpaktfullUiSwitch
- ImpaktfullUiSwitchListItem
- ImpaktfullUiTabBar
  - ImpaktfullUiTabBarItem
- ImpaktfullUiTable
  - ImpaktfullUiTableHeader
    - ImpaktfullUiTableHeaderItem
  - ImpaktfullUiTableRow
    - ImpaktfullUiTableRowItem
- ImpaktfullUiTagInputField
- ImpaktfullUiTheme
  - ImpaktfullUiComponentThemeBuilder
  - ImpaktfullUiThemeBuilder
- ImpaktfullUiTimePicker
- ImpaktfullUiTooltip
- ImpaktfullUiTouchFeedback
- ImpaktfullUiTouchFeedbackSequence
- ImpaktfullUiUnifiedScreenLayout
- ImpaktfullUiVirtualKeyboard
- ImpaktfullUiWrap
- ImpaktfullUiWysiwyg

</details>

## Building blocks

Complete screens composed of components, prefixed with `ImpaktfullUiBB`. They hold no logic: your app keeps the state and gets callbacks like `onLoginTapped`.

[![The login, register and licenses building blocks](https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/docs/assets/readme/building-blocks.png)](https://docs.page/impaktfull/flutter_impaktfull_ui/building-blocks)

<details>
<summary><b>All 6 building blocks</b></summary>

### Building Blocks

- ImpaktfullUiBBForgetPassword
- ImpaktfullUiBBLicenses
- ImpaktfullUiBBLogin
- ImpaktfullUiBBNotFound
- ImpaktfullUiBBRegister
- ImpaktfullUiBBVerifyRegisterCode

</details>

See [Building blocks](https://docs.page/impaktfull/flutter_impaktfull_ui/building-blocks) for how to use them.

## Theming

One theme drives every component. Start from your brand, or from a design system:

```dart
// Your brand: every component follows.
final theme = ImpaktfullUiDefaultTheme.withMinimalChanges(
  primary: const Color(0xFF007AFF),
  accent: const Color(0xFF5856D6),
  secondary: const Color(0xFFFF9500),
  radius: 12,
);

// Or a design system preset, light and dark.
final shadcn = ImpaktfullUiShadcnTheme.light();
final antDesign = ImpaktfullUiAntDesignTheme.dark();
```

Need to change one detail? Every theme class has a `copyWith`, down to a single token of a single component, and `ImpaktfullUiThemeConfigurator` gives part of the tree a theme of its own. Replacing a component altogether goes through `ImpaktfullUiOverridableComponentConfigurator` and `ImpaktfullUiOverridableComponentBuilder`.

Try the themes in light and dark, and put a theme of your own together, in the [live demo](https://example.impaktfull-ui.opensource.impaktfull.com). Read [How theming works](https://docs.page/impaktfull/flutter_impaktfull_ui/theming), [Base tokens](https://docs.page/impaktfull/flutter_impaktfull_ui/theming/base-tokens) and [Design system themes](https://docs.page/impaktfull/flutter_impaktfull_ui/theming/design-system-themes).

## Built for every user and every platform

| Android | iOS | macOS | Windows | Linux | Web (JS) | Web (Wasm) |
|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |

- [Platform support](https://docs.page/impaktfull/flutter_impaktfull_ui/platform-support) and [Files on every platform](https://docs.page/impaktfull/flutter_impaktfull_ui/guides/files): bytes and `XFile` instead of `dart:io`.
- [Accessibility](https://docs.page/impaktfull/flutter_impaktfull_ui/guides/accessibility): what you get for free, and the labels only you can add.
- [Localization](https://docs.page/impaktfull/flutter_impaktfull_ui/guides/localization), [Dates, times and numbers](https://docs.page/impaktfull/flutter_impaktfull_ui/guides/dates-times-and-numbers) and [Right-to-left](https://docs.page/impaktfull/flutter_impaktfull_ui/guides/right-to-left).

## Upgrading

impaktfull_ui is not 1.0.0 yet, but it never removes public API in one step: a renamed API keeps working as a deprecated alias until 1.0.0, and `dart fix --apply` migrates your code.

> **Coming from 0.79.x or older? Upgrade to exactly `0.80.0` first.** It renamed a lot of public API, and it is the only release where both the old and the new names exist. Run `dart fix --apply` there, then move on to the latest version.

> **0.81.0 changes the default look and interactions.** To keep the look of 0.80 while you migrate, use `impaktfullUiTheme: ImpaktfullUiTheme.getClassic()` and `impaktfullUiDarkTheme: ImpaktfullUiTheme.getClassicDark()` (deprecated, removed in 1.0.0). See [Upgrading to 0.81.0](https://docs.page/impaktfull/flutter_impaktfull_ui/migrations/1-0-0#upgrading-to-0810-the-new-default-look).

Every step, and the move to `package:material_ui`, is in [Upgrading](https://docs.page/impaktfull/flutter_impaktfull_ui/upgrading). Every deprecation and its replacement is in the [1.0.0 migration guide](https://docs.page/impaktfull/flutter_impaktfull_ui/migrations/1-0-0) and under **Deprecations** in the [CHANGELOG](https://github.com/impaktfull/flutter_impaktfull_ui/blob/main/CHANGELOG.md).

## Coding agents

[`skills/impaktfull_ui`](https://github.com/impaktfull/flutter_impaktfull_ui/tree/main/skills/impaktfull_ui) is an agent skill for coding agents (Claude Code, and every agent that reads `SKILL.md` skills): the setup, the rules an app follows and every component with its parameters. Copy it into your app:

```bash
mkdir -p .claude/skills
curl -sL https://github.com/impaktfull/flutter_impaktfull_ui/archive/refs/heads/main.tar.gz \
  | tar -xzf - -C .claude/skills --strip-components=2 flutter_impaktfull_ui-main/skills/impaktfull_ui
```

See [Coding agents](https://docs.page/impaktfull/flutter_impaktfull_ui/guides/coding-agents) for other agents and an `AGENTS.md` snippet.

## Contributing

Issues and pull requests are welcome on [GitHub](https://github.com/impaktfull/flutter_impaktfull_ui). Pull request titles follow [Conventional Commits](https://www.conventionalcommits.org) (they become the changelog), and [AGENTS.md](https://github.com/impaktfull/flutter_impaktfull_ui/blob/main/AGENTS.md) describes the conventions and the checks CI runs.

## License

You are free to use this library as long as you give credit to impaktfull. You can use it for commercial and non-commercial projects. See the [LICENSE](https://github.com/impaktfull/flutter_impaktfull_ui/blob/main/LICENSE) file (BSD 3-Clause) for more information.

<details>
<summary>Image credits of the example app</summary>

All images are from [Pexels](https://www.pexels.com/)

#### Avatars

- Photo by Seats Photographix: https://www.pexels.com/photo/playful-28280965/
- Photo by GlassesShop GS: https://www.pexels.com/photo/blonde-beauty-s-eye-catching-glasses-27603433/
- Photo by mücahit koçhan: https://www.pexels.com/photo/a-man-in-sunglasses-and-a-hat-sitting-in-the-back-of-a-red-truck-27670175/
- Photo by Samad Ismayilov: https://www.pexels.com/photo/man-cross-legs-seating-on-white-wooden-chair-1270076/

#### Gallery

- Photo by stein egil liland: https://www.pexels.com/photo/time-lapse-photo-of-northern-lights-1933316/
- Photo by Line Knipst: https://www.pexels.com/photo/enchanting-fly-agaric-mushrooms-in-autumn-forest-28987435/
- Photo by Asad Photo Maldives: https://www.pexels.com/photo/brown-dock-near-coconut-trees-1591372/
- Photo by Krivec Ales: https://www.pexels.com/photo/bird-s-eye-view-photography-of-mountains-552785/
- Photo by Alex Qian: https://www.pexels.com/photo/bird-s-eye-view-photography-of-high-rise-buildings-2304917/

</details>

The fonts of the default theme, [Geist and Geist Mono](https://vercel.com/font), are licensed under the SIL Open Font License; the example app bundles them.
