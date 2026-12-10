# Creating a New Building Block

This guide explains how to create a new building block in the ImpaktfullUI library.

## Overview

Building blocks are pre-built screens/layouts prefixed with `ImpaktfullUiBB` (e.g., `ImpaktfullUiBBLogin`). They compose multiple components into ready-to-use screens.

## Key Differences from Components

| Aspect | Components | Building Blocks |
|--------|------------|-----------------|
| Prefix | `ImpaktfullUi` | `ImpaktfullUiBB` |
| Theme | Has dedicated theme class | Uses existing component themes |
| Purpose | Single UI element | Complete screen/layout |
| Customization | Via theme override | Via callbacks and builders |

## Quick Reference

| What | Location |
|------|----------|
| Building block files | `lib/src/building_block/<name>/` |
| Library showcase | `example/lib/src/building_block_library/items/<name>/` |
| Exports | `lib/impaktfull_ui.dart` |
| Documentation | `README.md` (Building Blocks section), `docs/building-blocks/<kebab-name>.mdx` and `docs.json` |

## Step-by-Step Guide

### 1. Create the Building Block Directory

Create: `lib/src/building_block/<name>/`

### 2. Create the Main File (`<name>.dart`)

```dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

export '<name>.localizations.dart';

class ImpaktfullUiBB<Name> extends StatelessWidget {
  final String email;
  final ValueChanged<String> onEmailChanged;
  final AsyncCallback onSubmitTapped;
  final WidgetBuilder? topBuilder;
  final WidgetBuilder? bottomBuilder;
  final Widget? Function(BuildContext)? startBuilder;
  final Widget? Function(BuildContext)? endBuilder;
  final Alignment alignment;
  final ImpaktfullUiBB<Name>Localizations? localizations;

  const ImpaktfullUiBB<Name>({
    required this.email,
    required this.onEmailChanged,
    required this.onSubmitTapped,
    this.topBuilder,
    this.bottomBuilder,
    this.startBuilder,
    this.endBuilder,
    this.alignment = Alignment.center,
    this.localizations,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiLocalizationProvider(
      localizations: localizations,
      builder: (context, localizations) => ImpaktfullUiUnifiedScreenLayout(
        startBuilder: startBuilder,
        endBuilder: endBuilder,
        topBuilder: topBuilder,
        bottomBuilder: bottomBuilder,
        alignment: alignment,
        centerChild: ImpaktfullUiAutoLayout.vertical(
          mainAxisSize: MainAxisSize.min,
          spacing: 48,
          children: [
            // Your content here
          ],
        ),
      ),
    );
  }
}
```

### 3. Create Localizations File (`<name>.localizations.dart`)

Every text that users see (titles, labels, placeholders, buttons, tooltips) comes from this class, never from a string literal in the building block. `test/src/localizations/hardcoded_strings_test.dart` fails on hardcoded texts.

```dart
import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/util/localizations/localizations.dart';

class ImpaktfullUiBB<Name>Localizations extends ImpaktfullUiBBLocalizations {
  final String title;
  final String subtitle;

  static ImpaktfullUiBB<Name>Localizations of(BuildContext context) =>
      ImpaktfullUiLocalizations.of<ImpaktfullUiBB<Name>Localizations>(context);

  const ImpaktfullUiBB<Name>Localizations({
    this.title = 'Default Title',
    this.subtitle = 'Default subtitle',
  });

  ImpaktfullUiBB<Name>Localizations copyWith({
    String? title,
    String? subtitle,
  }) =>
      ImpaktfullUiBB<Name>Localizations(
        title: title ?? this.title,
        subtitle: subtitle ?? this.subtitle,
      );
}
```

- The English defaults are the texts of the building block.
- Import it in `<name>.dart` and export it from there (`export '<name>.localizations.dart';`).
- Register it in `ImpaktfullUiLocalizations` (`lib/src/util/localizations/localizations.dart`): a `bb<Name>` field with a `const` default, the `copyWith` parameter and a branch in `of<T>`.
- Add a test that a custom localization shows up to `test/src/localizations/component_localizations_test.dart`.

### 4. Export the Building Block

Add to `lib/impaktfull_ui.dart` (alphabetically within the Building Blocks section):

```dart
export 'src/building_block/<name>/<name>.dart';
```

### 5. Add to Example App

#### Create `example/lib/src/building_block_library/items/<name>/<name>_building_block.dart`

```dart
import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/building_block_library/config/building_block_library_item.dart';

class <Name>BuildingBlock extends BuildingBlockLibraryItem {
  const <Name>BuildingBlock();

  @override
  String get title => 'ImpaktfullUiBB<Name>';

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiBB<Name>(
      email: 'example@email.com',
      onEmailChanged: (value) {},
      onSubmitTapped: () => Future.delayed(const Duration(seconds: 2)),
    );
  }
}
```

#### Register in `example/lib/src/building_block_library/config/building_block_library.dart`

```dart
// Add import (alphabetically):
import 'package:impaktfull_ui_example/src/building_block_library/items/<name>/<name>_building_block.dart';

// Add to items list (alphabetically):
const <Name>BuildingBlock(),
```

### 6. Update README.md

Add the building block to the **Building Blocks** section in `README.md` (replace `<Name>` with actual name):

```markdown
- ImpaktfullUiBB<Name>

# Example: for a "ResetPassword" building block:
- ImpaktfullUiBBResetPassword
```

### 7. Write the docs page

Write `docs/building-blocks/<kebab-name>.mdx` (`ImpaktfullUiBBResetPassword` → `reset-password.mdx`), add it to the "Building blocks" group of the sidebar in `docs.json` and to the list in `docs/building-blocks/index.mdx`. Follow the existing pages: usage, every parameter, theming, every text of its localizations and accessibility. Add its screenshot: a `docsScreenshot('<kebab-name>', size:, builder:)` in `test/src/docs/screenshots/` (see `buttons_screenshots_golden_test.dart`), rendered with `flutter test --update-goldens test/src/docs/screenshots/`, shown on the page as `![ImpaktfullUi<Name> in light and dark](https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/docs/assets/screenshots/<kebab-name>.png)`.

`test/src/docs/docs_source_test.dart` checks that every README building block has a page.

## Design Patterns

### Builder Parameters

```dart
final WidgetBuilder? topBuilder;      // Content above main
final WidgetBuilder? bottomBuilder;   // Content below main
final Widget? Function(BuildContext)? startBuilder;  // Left side
final Widget? Function(BuildContext)? endBuilder;    // Right side
```

### Responsive Side Panels

```dart
endBuilder: (context) {
  if (ImpaktfullUiResponsiveLayout.isMediumOrSmaller(context)) {
    return null;
  }
  return Expanded(child: Container(/* side panel */));
},
```

## Existing Building Blocks

- `ImpaktfullUiBBLogin` - Login screen
- `ImpaktfullUiBBRegister` - Registration screen
- `ImpaktfullUiBBForgetPassword` - Password recovery
- `ImpaktfullUiBBVerifyRegisterCode` - Code verification
- `ImpaktfullUiBBNotFound` - 404 screen
- `ImpaktfullUiBBLicenses` - License display

## Checklist

- [ ] Create building block directory
- [ ] Create main file
- [ ] Create localizations file (every user-facing text) and register it in `ImpaktfullUiLocalizations`
- [ ] Export in `impaktfull_ui.dart`
- [ ] Create library item
- [ ] Register in building block library
- [ ] Add to README.md Building Blocks section
- [ ] Write `docs/building-blocks/<kebab-name>.mdx` and add it to `docs.json` and `docs/building-blocks/index.mdx`, with a screenshot in `test/src/docs/screenshots/`
- [ ] Run `./tool/format.sh && ./tool/analyze.sh`
