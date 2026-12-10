---
name: impaktfull_ui
description: Build Flutter apps with the impaktfull_ui package (ImpaktfullUi* components, ImpaktfullUiBB* building blocks, ImpaktfullUiTheme). Use when building or changing a Flutter app that depends on impaktfull_ui - adding a screen, a form, a list, navigation, a dialog or a snack, theming the app (colours, fonts, light and dark), translating its texts, or fixing analyzer warnings about deprecated impaktfull_ui APIs.
---

# impaktfull_ui

impaktfull_ui is a Flutter UI library: about a hundred themeable components (`ImpaktfullUi*`), ready-made screens called building blocks (`ImpaktfullUiBB*`) and a token based theme (`ImpaktfullUiTheme`). It runs on Android, iOS, macOS, Windows, Linux and the web (JS and Wasm), and works with screen readers, keyboards and right-to-left layouts.

Full documentation: https://docs.page/impaktfull/flutter_impaktfull_ui (a page per component with every parameter and theme token).

## Setup

```yaml
# pubspec.yaml (Flutter 3.47 or newer, 3.50 recommended)
dependencies:
  impaktfull_ui: ^0.80.0
  material_ui: ^1.11.0
```

```dart
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiApp(
      title: 'My App',
      impaktfullUiTheme: ImpaktfullUiTheme.getDefault(),
      impaktfullUiDarkTheme: ImpaktfullUiTheme.getDefaultDark(),
      home: const HomeScreen(),
    );
  }
}
```

- `ImpaktfullUiApp` replaces `MaterialApp`. It provides the theme, the localizations, the snacks and the overridden components. Every component needs it (or at least an `ImpaktfullUiThemeConfigurator`) above it.
- impaktfull_ui is built on `package:material_ui` (Material moved out of the framework in Flutter 3.50). Import `package:material_ui/material_ui.dart` (or `package:flutter/widgets.dart` when you only need widgets), **not** `package:flutter/material.dart`. A `ThemeData` passed to `materialLightTheme` / `materialDarkTheme` and `GlobalMaterialLocalizations` must come from `material_ui`. `dart fix --apply --code=migrate_design_widgets` migrates an existing app.
- Without a theme the app uses `ImpaktfullUiTheme.getDefault()`, the impaktfull branding. The package ships no fonts: bundle Geist and Geist Mono (declared as `GeistMono`) in the app, or pass your own families (see references/theming.md). An app that upgrades from 0.80 and wants to keep its old look uses `ImpaktfullUiTheme.getClassic()` / `getClassicDark()` (deprecated, removed in 1.0.0) while it migrates.

## Workflow

1. **Pick a component.** Search [references/components.md](references/components.md) for the job (a list, a form field, a dialog, navigation). Prefer a component of the package over a Material widget or a hand-made one: it follows the theme, dark mode, right-to-left, keyboard and screen readers for free. For a whole screen (login, register, licenses, not found), check [references/building-blocks.md](references/building-blocks.md) first.
2. **Use its exact parameters.** The entries list the constructors and their key parameters. When you need one that is not listed, open the docs page linked in the entry, or the source in the pub cache (`lib/src/components/<name>/<name>.dart`). Never guess a parameter name.
3. **Style with the theme.** Read tokens with `ImpaktfullUiTheme.of(context)` (`theme.colors.accent`, `theme.textStyles.onCard.text.small`, `theme.dimens.spacing.medium`, `theme.assets.icons.add`). Change the look of the whole app in the theme, of one widget with its `theme` parameter. See [references/theming.md](references/theming.md).
4. **Check the rules** in [references/pitfalls.md](references/pitfalls.md) before you finish, and run `flutter analyze`: a deprecation warning names its replacement, and `dart fix --apply` applies it.

## Rules

- **Never hardcode a colour, text style, radius or spacing** in a screen: use the tokens of `ImpaktfullUiTheme.of(context)`, so the screen follows the brand and dark mode.
- **Icons are `ImpaktfullUiAsset`s**: `theme.assets.icons.<name>` for the icons of the theme, `ImpaktfullUiAsset.icon(Icons.x)`, `.svg('x.svg')`, `.pixel('x.png')`, `.network(url)`, `.lottie(...)`, `.rive(...)`. Show one with `ImpaktfullUiAssetWidget(asset: ...)`.
- **Disable a component by passing `null` as its callback** (`onTap: null`, `onChanged: null`). There is no `enabled` flag (the only exception is `ImpaktfullUiDateInputField.isDisabled`).
- **Names follow Flutter**: `onTap`, `onChanged`, `onSubmitted`, `onFocusChange`, `value` (+ `groupValue` for radio buttons). A tap on one part of a component is `on<Thing>Tapped` (`onCloseTapped`, `onBackTapped`, `onPrimaryActionTapped`). Display components take a `title` (+ `subtitle`), input fields a `label`.
- **State lives in your app.** Components and building blocks are controlled: pass `value` and update it in `onChanged`.
- **Async actions**: `ImpaktfullUiButton(onAsyncTap: ...)` shows a loading indicator until the `Future` completes.
- **Every text is translatable** through `ImpaktfullUiLocalizations` on `ImpaktfullUiApp(localizations: ...)` or the `localizations` parameter of a component. Do not hardcode English in semantics labels of a multilingual app.
- **Accessibility**: give an icon-only button a `tooltip`, an image or chart a `semanticLabel`, a standalone checkbox, switch, radio button or slider a `semanticLabel`.
- **Every platform**: no `dart:io` or `Platform.isX` in code that runs on the web; pass bytes (`Uint8List`) or an `XFile` for local files.
- **Do not use deprecated APIs** (old names such as `label:` on a button-like component, `onCloseTap`, `ImpaktfullUiCarrousel`). They are removed in 1.0.0.

## References

| File | Read it when |
| ---- | ------------ |
| [references/components.md](references/components.md) | Choosing or using any `ImpaktfullUi*` component: what it is for, its constructors, key parameters and a snippet |
| [references/building-blocks.md](references/building-blocks.md) | Adding a login, register, forget password, verify code, licenses or not found screen |
| [references/theming.md](references/theming.md) | Setting up the brand, light and dark, fonts and logo, reading tokens in your own widgets, changing a component everywhere or once |
| [references/pitfalls.md](references/pitfalls.md) | Before finishing a change, when something does not compile or look right, for localization, assets, accessibility, the web and deprecations |
