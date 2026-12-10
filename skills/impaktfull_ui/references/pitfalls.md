# Rules and pitfalls for apps built with impaktfull_ui

Check these before you finish a change. Each one is a mistake that compiles (or almost compiles) but breaks the theme, dark mode, the web, accessibility or the next major release.

## 1. ImpaktfullUiApp at the root

Every component reads its theme from an `ImpaktfullUiThemeConfigurator` above it, and `ImpaktfullUiApp` adds that, the localizations, the snacks (`ImpaktfullUiNotification.show`) and the component overrides. Use it instead of `MaterialApp` (it builds one inside), and `ImpaktfullUiScreen` instead of `Scaffold`.

- `ImpaktfullUiTheme.of(context)` throws without a configurator above it. In a widget test, pump the widget inside an `ImpaktfullUiApp(title: 'Test', home: ...)`.
- `title` is required. Routes work as with `MaterialApp`: `home`, `navigatorKey`, `initialRoute`, `onGenerateRoute`, `navigatorObservers`, `builder`.
- A theme built in `build` is fine: two themes from the same tokens are equal, so nothing rebuilds.

## 2. Import material_ui, not flutter/material.dart

impaktfull_ui is built on `package:material_ui` and `package:cupertino_ui`, the packages Material and Cupertino moved to in Flutter 3.50 (impaktfull_ui needs Flutter 3.47 or newer). Their `ThemeData`, `Theme` and `MaterialLocalizations` are other types than the ones of `package:flutter/material.dart`.

```dart
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart'; // not package:flutter/material.dart
```

- Add `material_ui` to the `pubspec.yaml` of the app. `dart fix --apply --code=migrate_design_widgets` adds it and replaces the imports of an existing app.
- `materialLightTheme` / `materialDarkTheme` of `ImpaktfullUiApp` take a `ThemeData` of `material_ui`; one of `package:flutter/material.dart` does not compile there.
- Widgets of `package:flutter/material.dart` inside an `ImpaktfullUiApp` keep working while you migrate.
- `impaktfull_ui.dart` re-exports the `snacky` package (`SnackyController`, `Snacky`, `SnackyType`).

## 3. Theme tokens, never hardcoded values

A hardcoded `Color(0xFF...)`, `Colors.white`, `TextStyle(fontSize: 14)`, `BorderRadius.circular(8)` or `EdgeInsets.all(13)` ignores the brand and breaks dark mode.

```dart
final theme = ImpaktfullUiTheme.of(context);
Text('Total', style: theme.textStyles.onCard.text.small);
ColoredBox(color: theme.colors.card);
Padding(padding: EdgeInsets.all(theme.dimens.spacing.medium));
ImpaktfullUiAssetWidget(asset: theme.assets.icons.search, color: theme.colors.text);
```

- Pick the text style by the background the text is on: `onCanvas` on the screen background, `onCard` on a card, `onPrimary` / `onAccent` on a filled button-like surface.
- Prefer the component (`ImpaktfullUiCard`, `ImpaktfullUiDivider`, `ImpaktfullUiSectionTitle`, `ImpaktfullUiPlaceholder`) over rebuilding it from tokens.
- Change the look in the theme (`theme.copyWith(components: ...)`) or with the `theme` parameter of a component, not by wrapping it in `DefaultTextStyle` or `Theme`.
- Do not build a theme inside a widget to read a default from it (`ImpaktfullUiButtonTheme.getDefault(...)`): read `ImpaktfullUiButtonTheme.of(context)`.

See [theming.md](theming.md).

## 4. Light and dark

Pass both themes; the app switches with the platform, or with `themeMode`:

```dart
ImpaktfullUiApp(
  title: 'My App',
  impaktfullUiTheme: ImpaktfullUiTheme.getDefault(),
  impaktfullUiDarkTheme: ImpaktfullUiTheme.getDefaultDark(),
  themeMode: ImpaktfullUiThemeMode.system,
  home: const HomeScreen(),
)
```

For your brand build the dark theme with `ImpaktfullUiDefaultTheme.withMinimalChanges(brightness: Brightness.dark, ...)`. Pick an image per variant with `ImpaktfullUiTheme.of(context).brightness`.

## 5. Disabled means a null callback

There is no `enabled` flag. Pass `null` as the callback to disable a component; it then shows the disabled state and is announced as disabled:

```dart
ImpaktfullUiButton(
  type: ImpaktfullUiButtonType.primary,
  title: 'Save',
  onTap: _isValid ? _onSaveTapped : null,
)
```

- `ImpaktfullUiButton`: both `onTap` and `onAsyncTap` `null`.
- `ImpaktfullUiCheckbox`, `ImpaktfullUiSwitch`, `ImpaktfullUiRadioButton` and their list items: `onChanged: null` (the parameter is required, its value may be `null`).
- `ImpaktfullUiIconButton`, `ImpaktfullUiChip`, `ImpaktfullUiTouchFeedback`: `onTap: null`. `ImpaktfullUiSlider`: `onChanged: null`.
- The exception: `ImpaktfullUiDateInputField(isDisabled: true)`.
- Some callbacks must be passed (they are checked with an `assert`, and become `required` in 1.0.0): `onPageChanged` of `ImpaktfullUiPagination`, `onEventTapped` of `ImpaktfullUiCalendar`, `onChanged` of `ImpaktfullUiHorizontalTabs`, `ImpaktfullUiColorPicker`, `ImpaktfullUiDateInputField` and `ImpaktfullUiCommandMenuWindow`. See the `*` in [components.md](components.md).

## 6. Parameter names follow Flutter

Do not guess a name from another UI library. The names are:

| Concept | Name | Not |
| ------- | ---- | --- |
| A tap on the component | `onTap` | `onPressed`, `onPress`, `onClick` |
| A long press, a double tap | `onLongPress`, `onDoubleTap` | `onLongTap` |
| A tap on one part of it | `on<Thing>Tapped`: `onCloseTapped`, `onBackTapped`, `onMoreTapped`, `onEventTapped`, `onLinkTapped`, `onPrimaryActionTapped`, `onDeleteTapped`, `onRetryTapped` | `onCloseTap`, `primaryActionOnTap` |
| An async tap with a loading state | `onAsyncTap` (button, list item, nav bar action) | |
| A new value | `onChanged` (+ `onChangeEnd` on the colour picker) | `onValueChanged`, `onChangedEmail` |
| A second value of the same component | `on<Thing>Changed`: `onEmailChanged`, `onPasswordChanged`, `onStartDateChanged`, `onPageChanged`, `onDateChanged`, `onItemChanged` | |
| Submit, focus | `onSubmitted`, `onFocusChange` | `onSubmit`, `onFocusChanged` |
| The value of an input or selection | `value` (+ `groupValue` for a radio button) | `selectedValue`, `text`, `date` |
| The main text of a display component | `title` (+ `subtitle`, `titleBuilder`), `buttonTitle` on the dropdown | `label`, `text` |
| The text above an input field | `label` (input field, date, colour, number input, time picker) | `title` |
| Screen reader text | `semanticLabel`, or `tooltip` on icon buttons | |

Domain names stay where they fit better: `ImpaktfullUiPinCode.code`, `selectedDate` with `onDateChanged` on `ImpaktfullUiDatePicker`, `ImpaktfullUiPagination.page`, `ImpaktfullUiChip.value` (selected), `isSelected` on navigation and list items.

## 7. Icons and images are ImpaktfullUiAsset

Components take an `ImpaktfullUiAsset`, not an `IconData` or a `Widget`, for `leadingAsset`, `asset`, `leading` (list items) and so on:

```dart
ImpaktfullUiListItem(
  title: 'Settings',
  leading: theme.assets.icons.settings, // an icon of the theme
  trailing: const ImpaktfullUiAsset.icon(Icons.open_in_new), // any IconData
  onTap: _onSettingsTapped,
)
```

- `ImpaktfullUiAsset.icon(IconData)`, `ImpaktfullUiAsset.svg('logo.svg', directory: 'assets/images/')`, `ImpaktfullUiAsset.pixel('photo.png', directory: 'assets/images/')`, `ImpaktfullUiAsset.lottie(...)`, `ImpaktfullUiAsset.rive(...)`, `ImpaktfullUiAsset.network(url)`. Declare your own files in the `assets:` of the `pubspec.yaml` of the app.
- Prefer `theme.assets.icons.<name>` for common icons, so a theme can replace them all at once.
- Show an asset yourself with `ImpaktfullUiAssetWidget(asset: ..., color: ..., size: ...)`.
- Mark directional icons (arrows, chevrons) with `matchTextDirection: true` so they mirror in a right-to-left layout.
- The package ships no fonts and no logo: bundle the fonts of the theme (Ubuntu and Geologica by default) or pass your own, and set `theme.assets.images.logo`.

## 8. Localizations

Every text of the components and building blocks comes from a localizations class with English defaults. Translate them on the app, and register the Material delegates of `material_ui` for the date data of `intl`:

```dart
ImpaktfullUiApp(
  title: 'My App',
  locale: const Locale('nl'),
  supportedLocales: const [Locale('en'), Locale('nl')],
  localizationsDelegates: GlobalMaterialLocalizations.delegates,
  localizations: const ImpaktfullUiLocalizations(
    bbLogin: ImpaktfullUiBBLoginLocalizations(
      title: 'Welkom terug!',
      loginBtn: 'Inloggen',
    ),
    accessibility: ImpaktfullUiAccessibilityLocalizations(
      loading: 'Laden',
      close: 'Sluiten',
    ),
  ),
  home: const HomeScreen(),
)
```

- `ImpaktfullUiLocalizations` groups one class per component (`datePicker`, `pagination`, `navBar`, `listView`, `bbLogin`, ...) and `accessibility` for the texts only screen readers announce. Pass only what you translate.
- Texts with a value are functions: `ImpaktfullUiPaginationLocalizations(pageLabel: (page, amountOfPages) => 'Pagina $page van $amountOfPages')`.
- For more than one language, build `ImpaktfullUiLocalizations` for the current locale (e.g. from your own generated localizations) and pass it again when the locale changes.
- A single widget: the `localizations` parameter of the component wins over the app.
- `ImpaktfullUiApp` defaults to `supportedLocales: [Locale('en')]`: add your locales, or the app stays in English. The locale also sets the right-to-left direction, the first day of the week and the date formats.

## 9. Every platform, the web included

The package runs on Android, iOS, macOS, Windows, Linux and the web (JS and Wasm). Keep shared code that way:

- No `dart:io` (`File`, `Platform`) in code that runs on the web. Use `defaultTargetPlatform` or `kIsWeb` instead of `Platform.isIOS`.
- Local files: pass bytes (`Uint8List`) or an `XFile` (from `cross_file`, what `image_picker` and `file_selector` return). `ImpaktfullUiGalleryItem.bytes(bytes:)`, `ImpaktfullUiGalleryItem.xFile(xFile:)`, `imageCropController.cropImageBytes(cropInfo:, bytes:)`, `imageCropController.cropXFile(cropInfo:, xFile:)`. The `File` variants (`ImpaktfullUiGalleryItem.file`, `cropImageFile`) are deprecated and do not work on the web.
- `ImpaktfullUiFilePicker` shows a file, it does not pick one: pick it with a plugin that supports every platform.
- No `dart:html` or `package:js` (they do not compile to Wasm): use `package:web` behind a conditional import.

## 10. Accessibility

The components announce their role, state and value, are focusable and react to enter and space. Add what only the app knows:

- `tooltip` on every `ImpaktfullUiIconButton` (it is its screen reader label).
- `semanticLabel` on a standalone `ImpaktfullUiCheckbox`, `ImpaktfullUiSwitch`, `ImpaktfullUiRadioButton`, `ImpaktfullUiSlider`, and on images and charts: `ImpaktfullUiNetworkImage`, `ImpaktfullUiAssetWidget`, `ImpaktfullUiAvatar`, `ImpaktfullUiLineChart`, `ImpaktfullUiProgressIndicator` (or `excludeFromSemantics: true` for a decorative image).
- Prefer the list item variants (`ImpaktfullUiCheckboxListItem`, `ImpaktfullUiSwitchListItem`, `ImpaktfullUiRadioButtonListItem`): the whole row is one tap target with the title as label.
- Semantics labels are user facing texts: translate them like the rest of the app, and the texts of the package through `ImpaktfullUiAccessibilityLocalizations`.
- Wrap durations of your own animations in `ImpaktfullUiAnimationUtil.duration(context, duration)`, and do not start endless animations when `ImpaktfullUiAnimationUtil.reduceMotion(context)` is true.
- Make a custom tappable widget with `ImpaktfullUiTouchFeedback(onTap:, tooltip:, child:)` instead of a `GestureDetector`: it adds focus, activation with enter and space, the focus ring and the tooltip. Wrap it in `Semantics(button: true, label: ...)` when it acts as a button.
- The standalone checkbox, radio button and switch are smaller than 48x48; opt in to `minTapTargetSize` in their theme dimens (see [theming.md](theming.md)) instead of padding them by hand.

## 11. Deprecated APIs and dart fix

impaktfull_ui never renames or removes a public API in one step: the old name stays as a deprecated alias until 1.0.0, and `dart fix` migrates it.

- Never write a deprecated name in new code. The analyzer reports it (`deprecated_member_use`) and the message names the replacement, e.g. `label` on a badge, a dropdown item, a tab or the floating action button (`title`), `onCloseTap` (`onCloseTapped`), `onSubmit` (`onSubmitted`), `fab` (`floatingActionButton`), `ImpaktfullUiCarrousel` (`ImpaktfullUiCarousel`), `ImpaktfullUiCheckBox` (`ImpaktfullUiCheckbox`), `DefaultTheme` (`ImpaktfullUiDefaultTheme`).
- Fix existing code with `dart fix --dry-run`, then `dart fix --apply`, then `flutter analyze`.
- Coming from 0.79.x or older: go to exactly `impaktfull_ui: 0.80.0` first, run `dart fix --apply` there, and only then move to a later version. 0.80.0 is the only release that has both the old and the new names.
- `dart fix` can not migrate the global `theme` getter and the unprefixed extensions: replace `theme` with `ImpaktfullUiTheme.of(context)`.
- Every deprecation and its replacement: https://docs.page/impaktfull/flutter_impaktfull_ui/migrations/1-0-0

## 12. Checklist

- [ ] The app root is `ImpaktfullUiApp`, screens are `ImpaktfullUiScreen`.
- [ ] Imports are `package:impaktfull_ui/impaktfull_ui.dart` and `package:material_ui/material_ui.dart`.
- [ ] No hardcoded colours, text styles, radii or spacing: tokens of `ImpaktfullUiTheme.of(context)`.
- [ ] Every parameter name exists on the constructor (see [components.md](components.md) or the docs page).
- [ ] Disabled states use a `null` callback.
- [ ] Icon buttons have a `tooltip`, images and standalone controls a `semanticLabel`.
- [ ] No `dart:io` or `Platform.isX` in shared code.
- [ ] `flutter analyze` reports no deprecation of impaktfull_ui.
