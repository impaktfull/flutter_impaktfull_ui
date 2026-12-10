# Theming impaktfull_ui

Docs: https://docs.page/impaktfull/flutter_impaktfull_ui/theming

## How a theme is built

```
ImpaktfullUiTheme
 ├── colors, textStyles, dimens, durations, shadows, assets   <- base tokens
 ├── components                                               <- one theme per component
 │    ├── button  (ImpaktfullUiButtonTheme: colors, dimens, textStyles, durations, shadows, config)
 │    ├── card    (ImpaktfullUiCardTheme)
 │    └── ...
 ├── brightness                                               <- light or dark
 └── customTheme                                              <- tokens of your own app
```

The component themes are built from the base tokens. A component reads its own component theme, so you can change one token of one component without touching the rest.

| You want to change | Use |
| ------------------ | --- |
| The brand: colours, radius, spacing, fonts | `ImpaktfullUiDefaultTheme.withMinimalChanges(...)` |
| A base token of an existing theme, for every component | `theme.copyWithBaseTokens(...)` |
| One token of one component, in the whole app | `theme.copyWith(components: theme.components.copyWith(...))` |
| One token of one widget | the `theme` parameter of the component |
| The theme of part of the tree | `ImpaktfullUiThemeConfigurator(theme:, child:)` |
| What a component renders altogether | `ImpaktfullUiOverridableComponent` |

## Creating a theme

| Theme | What it is |
| ----- | ---------- |
| `ImpaktfullUiTheme.getDefault()` / `ImpaktfullUiTheme.getDefaultDark()` | The impaktfull branding. Parameters: `fontFamilyDisplay`, `fontFamilyText`, `package`, `assetSuffix`, `customTheme` |
| `ImpaktfullUiDefaultTheme.withMinimalChanges(...)` | Your brand from a few base tokens (below) |
| `ImpaktfullUiTheme.custom(...)` | `withMinimalChanges` with the assets of this package by default (`package: 'impaktfull_ui'`), and a shorter list of colour parameters |
| `ImpaktfullUiShadcnTheme.light()` / `.dark()` | A preset of this package. Parameters: `colors` (`ImpaktfullUiShadcnColors.light` / `.dark` with `copyWith`), `radius`, `fontFamily`, `fontFamilyDisplay`, `label`, `customTheme` |
| `ImpaktfullUiAntDesignTheme.light()` / `.dark()` | A second preset of this package. Parameters: `fontFamily`, `customTheme` |

### Your brand: withMinimalChanges

```dart
final theme = ImpaktfullUiDefaultTheme.withMinimalChanges(
  primary: const Color(0xFF007AFF),
  accent: const Color(0xFF5856D6),
  secondary: const Color(0xFFFF9500),
  radius: 8,
);

final darkTheme = ImpaktfullUiDefaultTheme.withMinimalChanges(
  brightness: Brightness.dark,
  primary: const Color(0xFF007AFF),
  accent: const Color(0xFF5856D6),
  secondary: const Color(0xFFFF9500),
  radius: 8,
);
```

Parameters of `withMinimalChanges`. `primary`, `accent` and `secondary` must be passed (checked with an `assert`) unless you pass a whole `colors:` group; everything else is optional:

| Group | Parameters |
| ----- | ---------- |
| colours | `primary`, `accent`, `secondary`, `tertiary`, `canvas`, `card`, `card2`, `border`, `shadow`, `text`, `textSecondary`, `textTertiary`, `textOnPrimary`, `textOnAccent`, `textOnSecondary`, `textOnDestructive`, `warning`, `error`, `success`, `info`, `destructive`, or a whole `colors:` (`ImpaktfullUiColorTheme`) |
| radius | `radius` (the seed, default 8: steps `radius - 4`, `radius - 2`, `radius`, `radius + 4`, `radius + 8`), or a single step: `borderRadiusExtraSmall`, `borderRadiusSmall`, `borderRadius`, `borderRadiusLarge`, `borderRadiusExtraLarge`, `borderRadiusCircle` |
| spacing | `spacingUnit` (default 4: 4 / 8 / 12 / 16 / 24 / 32), or a whole `dimens:` |
| typography | `fontFamilyDisplay` (default `'Ubuntu'`), `fontFamilyText` (default `'Geologica'`), `fontSizeText` (the seed of the text scale, 16), `heightDisplay`, `heightText`, `letterSpacingDisplay`, `letterSpacingText`, `fontWeightDisplay`, `fontWeightText`, or a whole `textStyles:` |
| other | `brightness`, `durations:` (`ImpaktfullUiDurationTheme(short:, medium:, long:)`), `shadows:`, `assets:`, `package`, `assetSuffix`, `label`, `customTheme` |

The dark defaults move the neutral tokens (`canvas`, `card`, `card2`, `border`, `shadow`, `text`, `tertiary`, `textTertiary`) to the dark end of the grey scale. `primary`, `accent`, `secondary` and `warning`, `error`, `info`, `success`, `destructive` stay the same: pass them again for the dark theme.

### Fonts and logo

The package ships no fonts and no logo. The default theme asks for the font families Geist (display and text) and Geist Mono (declared as `GeistMono`, `fontFamilyMono`, for badges, chips and code); `withMinimalChanges` asks for Ubuntu (display) and Geologica (text). Bundle them in the `pubspec.yaml` of the app, pass your own families, or pass `null` for the font of the platform.

```dart
final theme = ImpaktfullUiTheme.getDefault(
  fontFamilyDisplay: 'Inter', // declared in the pubspec.yaml of the app
  fontFamilyText: 'Inter',
);
```

`theme.assets.images.logo` and `splashLogo` render nothing by default. Set them to assets of your app:

```dart
final base = ImpaktfullUiTheme.getDefault();
final theme = base.copyWith(
  assets: base.assets.copyWith(
    images: const ImpaktfullUiImageTheme(
      logo: ImpaktfullUiAsset.svg('logo.svg', directory: 'assets/images/'),
      splashLogo: ImpaktfullUiAsset.svg('splash_logo.svg', directory: 'assets/images/'),
    ),
  ),
);
```

Replace an icon of the theme everywhere (mark directional icons with `matchTextDirection: true`):

```dart
final base = ImpaktfullUiTheme.getDefault();
final theme = base.copyWith(
  assets: base.assets.copyWith(
    icons: base.assets.icons.copyWith(
      close: const ImpaktfullUiAsset.icon(Icons.close_rounded),
      chevronRight: const ImpaktfullUiAsset.icon(Icons.chevron_right_rounded, matchTextDirection: true),
    ),
  ),
);
```

## Light and dark

```dart
ImpaktfullUiApp(
  title: 'My App',
  impaktfullUiTheme: theme,
  impaktfullUiDarkTheme: darkTheme,
  themeMode: ImpaktfullUiThemeMode.system, // or .light / .dark
  home: const HomeScreen(),
)
```

- With `ImpaktfullUiThemeMode.system` (the default) the app follows `MediaQuery.platformBrightness`. Without an `impaktfullUiDarkTheme` it always uses `impaktfullUiTheme`.
- `themeMode` is passed to the `MaterialApp` inside as well. `materialLightTheme` / `materialDarkTheme` set the `ThemeData` (of `material_ui`) for Material widgets you still use.
- `ImpaktfullUiTheme.of(context).brightness` tells a widget which variant it renders on, e.g. to pick an image.

## Reading tokens in your own widgets

```dart
final theme = ImpaktfullUiTheme.of(context);
return ImpaktfullUiContainer(
  color: theme.colors.card,
  borderRadius: theme.dimens.borderRadius,
  border: Border.all(color: theme.colors.border),
  padding: EdgeInsets.all(theme.dimens.spacing.medium),
  child: ImpaktfullUiAutoLayout.vertical(
    spacing: theme.dimens.spacing.small,
    children: [
      Text('Revenue', style: theme.textStyles.onCard.text.small),
      Text('€ 12.400', style: theme.textStyles.onCard.display.small),
      ImpaktfullUiAssetWidget(asset: theme.assets.icons.arrowUp, color: theme.colors.success),
    ],
  ),
);
```

| Token group | Members |
| ----------- | ------- |
| `theme.colors` | `primary`, `accent`, `secondary`, `tertiary`, `canvas` (screen background), `card`, `card2`, `border`, `shadow`, `text`, `textSecondary`, `textTertiary`, `textOnPrimary`, `textOnAccent`, `textOnSecondary`, `textOnDestructive`, `warning`, `error`, `info`, `success`, `destructive` |
| `theme.textStyles` | `onCanvas`, `onCanvasAccent`, `onCanvasSecondary`, `onCanvasTertiary`, `onCard`, `onCardAccent`, `onCardSecondary`, `onCardTertiary`, `onCardDestructive`, `onPrimary`, `onAccent`, `onSecondary`, `onDestructive` (pick by the background the text is on) |
| `theme.textStyles.onCard.display` | `extraLarge2`, `extraLarge`, `large`, `medium`, `small`, `extraSmall` (headings, `fontFamilyDisplay`) |
| `theme.textStyles.onCard.text` | `extraLarge`, `large`, `medium`, `small`, `extraSmall` (body text, `fontFamilyText`) |
| `theme.dimens` | `borderRadiusExtraSmall`, `borderRadiusSmall`, `borderRadius`, `borderRadiusLarge`, `borderRadiusExtraLarge`, `borderRadiusCircle` (`BorderRadiusGeometry`), `spacing` |
| `theme.dimens.spacing` | `extraSmall`, `small`, `medium`, `large`, `extraLarge`, `extraLarge2` (`double`) |
| `theme.durations` | `short`, `medium`, `long` |
| `theme.shadows` | `extraSmall`, `small`, `medium`, `large`, `extraLarge` (`List<BoxShadow>`) |
| `theme.assets` | `icons` (`add`, `arrowLeft`, `check`, `chevronRight`, `close`, `delete`, `edit`, `home`, `search`, `settings`, `user`, ... every icon the components use), `images` (`logo`, `splashLogo`), `lotties` (`loading`) |
| `theme.components` | one theme per component: `button`, `card`, `inputField`, `listItem`, `switchTheme`, ... |

- Every component theme has its own `of`: `ImpaktfullUiButtonTheme.of(context)` is `ImpaktfullUiTheme.of(context).components.button`.
- In a builder: `ImpaktfullUiThemeBuilder(builder: (context, theme) => ...)` and `ImpaktfullUiComponentThemeBuilder<ImpaktfullUiCardTheme>(builder: (context, cardTheme) => ...)`.
- Wrap durations of your own animations in `ImpaktfullUiAnimationUtil.duration(context, duration)` so they respect "reduce motion".

## Changing a token

Every theme class (the theme, `components`, every component theme and every token group) has a `copyWith`. Pass only what changes.

One component, in the whole app:

```dart
final base = ImpaktfullUiTheme.getDefault();
final theme = base.copyWith(
  components: base.components.copyWith(
    card: base.components.card.copyWith(
      dimens: base.components.card.dimens.copyWith(
        borderRadius: BorderRadius.circular(24),
      ),
    ),
  ),
);
```

One widget:

```dart
final cardTheme = ImpaktfullUiCardTheme.of(context);
return ImpaktfullUiCard(
  theme: cardTheme.copyWith(
    colors: cardTheme.colors.copyWith(background: theme.colors.card2),
  ),
  child: const Text('Highlighted'),
);
```

A base token, for every component: `copyWith(colors: ...)` only replaces `theme.colors` and leaves the component themes (built from the old colours) alone. `copyWithBaseTokens` replaces base tokens and builds every component theme again, discarding earlier component changes, so apply those after it:

```dart
final base = ImpaktfullUiTheme.getDefault();
final theme = base.copyWithBaseTokens(
  colors: base.colors.copyWith(accent: const Color(0xFF00B894)),
);
// theme.components.button.colors.primary is the new accent
```

`copyWithBaseTokens` takes `colors`, `textStyles`, `dimens`, `durations`, `shadows`, `assets`, `brightness`, `label` and `customTheme`.

## A theme for part of the tree

```dart
ImpaktfullUiThemeConfigurator(
  theme: ImpaktfullUiTheme.getDefaultDark(),
  child: const PromoBanner(),
)
```

`ImpaktfullUiTheme.of(context)` returns the theme of the nearest configurator (`ImpaktfullUiApp` adds the top one).

## Tokens of your own app: customTheme

```dart
class MyAppTheme {
  final Color highlight;

  const MyAppTheme({required this.highlight});
}

final theme = ImpaktfullUiTheme.getDefault<MyAppTheme>(
  customTheme: const MyAppTheme(highlight: Color(0xFFFFD60A)),
);

Color highlightOf(BuildContext context) =>
    ImpaktfullUiTheme.of<MyAppTheme>(context).customTheme.highlight;
```

`customTheme` throws when the theme has none, `customThemeOrNull` returns `null`. A theme is a value: two themes built from the same tokens are equal, so building the theme again in `build` rebuilds nothing. Keep a `customTheme` constant (or give it an `==`), and functions in tokens top level or static, or every build looks like a new theme.

## Replacing what a component renders

When tokens are not enough, override the component. The app keeps using `ImpaktfullUiButton`, the override decides what it renders. Overrides match on the exact type arguments.

```dart
ImpaktfullUiApp(
  title: 'My App',
  overrideComponents: [
    ImpaktfullUiOverridableComponent<ImpaktfullUiButton, ImpaktfullUiButtonTheme>(
      builder: (context, component, theme) => MyButton(
        title: component.title,
        onTap: component.onTap,
        color: theme.colors.primary,
      ),
    ),
  ],
  home: const HomeScreen(),
)
```

For part of the tree, wrap it in `ImpaktfullUiOverridableComponentConfigurator(overrideComponents:, child:)`. An override replaces the semantics, focus and keyboard handling of the component too: keep it accessible.

## Common component tweaks

Turn the focus ring off everywhere (only when the app shows focus in another way):

```dart
final base = ImpaktfullUiTheme.getDefault();
final theme = base.copyWith(
  components: base.components.copyWith(
    touchFeedback: base.components.touchFeedback.copyWith(
      focusRing: base.components.touchFeedback.focusRing.copyWith(enabled: false),
    ),
  ),
);
```

Bigger tap targets for the standalone checkbox, radio button and switch (the control looks the same, but takes at least this much space):

```dart
final base = ImpaktfullUiTheme.getDefault();
final components = base.components;
final theme = base.copyWith(
  components: components.copyWith(
    checkbox: components.checkbox.copyWith(
      dimens: components.checkbox.dimens.copyWith(minTapTargetSize: const Size.square(48)),
    ),
    radioButton: components.radioButton.copyWith(
      dimens: components.radioButton.dimens.copyWith(minTapTargetSize: const Size.square(48)),
    ),
    switchTheme: components.switchTheme.copyWith(
      dimens: components.switchTheme.dimens.copyWith(minTapTargetSize: const Size.square(48)),
    ),
  ),
);
```

A tinted notification per type:

```dart
final base = ImpaktfullUiTheme.getDefault();
final notification = base.components.notification;
final theme = base.copyWith(
  components: base.components.copyWith(
    notification: notification.copyWith(
      colors: notification.colors.copyWith(
        matchBorderWithType: true,
        successBackground: const Color(0xFFF6FFED),
        successText: const Color(0xFF135200),
      ),
    ),
  ),
);
```

The docs page of each component lists its tokens: `https://docs.page/impaktfull/flutter_impaktfull_ui/components/<name>`.
