import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/app.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_builder_screen.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_recipe.dart';
import 'package:impaktfull_ui_example/src/theme_gallery/theme_gallery_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../util/test_app.dart';

void main() {
  setUpAll(loadAppFonts);
  setUp(() {
    ThemeBuilderController.instance
      ..recipe = ThemeRecipe.defaults
      ..isApplied = false;
  });

  for (final MapEntry(key: device, value: size) in testDevices.entries) {
    for (final mode in testThemeModes) {
      testWidgets('the theme builder on a $device in ${mode.name}',
          (tester) async {
        await pumpApp(tester, route: '/theme-builder', size: size, mode: mode);
        expect(find.text('Apply to the whole app'), findsOneWidget);
        expect(find.textContaining('ImpaktfullUiTheme.getDefault()'),
            findsOneWidget);
        await disposeApp(tester);
      });

      testWidgets('a shared shadcn/ui theme on a $device in ${mode.name}',
          (tester) async {
        await pumpApp(
          tester,
          route:
              '/theme-builder?base=shadcn&accent=e11d48&radius=20&font=geist',
          size: size,
          mode: mode,
        );
        expect(
          ThemeBuilderController.instance.recipe,
          ThemeRecipe(
            base: ThemeBase.shadcn,
            accent: const Color(0xFFE11D48),
            radius: 20,
            font: ThemeFont.geist,
          ),
        );
        await disposeApp(tester);
      });
    }
  }

  testWidgets('a swatch changes the code and the preview', (tester) async {
    await pumpApp(tester, route: '/theme-builder');
    await tester.tap(find.bySemanticsLabel('Teal'));
    await tester.pumpAndSettle();
    expect(
        ThemeBuilderController.instance.recipe.accent, const Color(0xFF0D9488));
    expect(
        find.textContaining('accent: const Color(0xFF0D9488)'), findsOneWidget);
    await disposeApp(tester);
  });

  testWidgets('applying the theme changes the theme of the whole app',
      (tester) async {
    await pumpApp(tester, route: '/theme-builder');
    await tester.tap(find.bySemanticsLabel('Rose'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Apply to the whole app'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apply to the whole app'));
    await tester.pumpAndSettle();

    final app = tester.state<MyAppState>(find.byType(MyApp));
    expect(app.lightTheme,
        ThemeBuilderController.instance.recipe.buildTheme(Brightness.light));
    expect(app.lightTheme.colors.accent, const Color(0xFFE11D48));

    await tester.ensureVisible(find.text('Apply to the whole app'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apply to the whole app'));
    await tester.pumpAndSettle();
    expect(app.lightTheme.colors.accent, isNot(const Color(0xFFE11D48)));
    await disposeApp(tester);
  });

  group('palette, look and sharing', () {
    final tide = ThemeRecipe(
      accent: const Color(0xFF0EA5E9),
      palette: ThemePalette.slate,
      look: ThemeLook.crisp,
    );

    for (final MapEntry(key: device, value: size) in testDevices.entries) {
      for (final mode in testThemeModes) {
        testWidgets('a theme link on a $device in ${mode.name}',
            (tester) async {
          await pumpApp(
            tester,
            route: '/theme-builder?theme=${tide.toLink()}',
            size: size,
            mode: mode,
          );
          expect(ThemeBuilderController.instance.recipe, tide);
          expect(find.textContaining('canvas: const Color(0xFFF4F7FB)'),
              findsOneWidget);
          await disposeApp(tester);
        });
      }
    }

    testWidgets('a broken theme link opens the default theme', (tester) async {
      await pumpApp(tester, route: '/theme-builder?theme=not-a-theme');
      expect(ThemeBuilderController.instance.recipe, ThemeRecipe.defaults);
      await disposeApp(tester);
    });

    testWidgets('a palette and a look change the code', (tester) async {
      await pumpApp(tester, route: '/theme-builder');
      final palette = find.bySemanticsLabel('Olive palette');
      await tester.ensureVisible(palette);
      await tester.pumpAndSettle();
      await tester.tap(palette);
      await tester.pumpAndSettle();
      expect(
          ThemeBuilderController.instance.recipe.palette, ThemePalette.olive);
      expect(find.textContaining('canvas: const Color(0xFFF3F5EF)'),
          findsOneWidget);

      await tester.ensureVisible(find.text('Round'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Round'));
      await tester.pumpAndSettle();
      final recipe = ThemeBuilderController.instance.recipe;
      expect(recipe.look, ThemeLook.round);
      expect(recipe.resolvedRadius, 24);
      expect(
          find.textContaining('ImpaktfullUiDimensTheme.getDefault(radius: 24)'),
          findsOneWidget);
      await disposeApp(tester);
    });

    testWidgets('shadcn/ui has no palettes and looks', (tester) async {
      await pumpApp(tester, route: '/theme-builder?base=shadcn');
      expect(find.bySemanticsLabel('Slate palette'), findsNothing);
      expect(
        find.text('shadcn/ui keeps the neutral surfaces of its design system.'),
        findsOneWidget,
      );
      await disposeApp(tester);
    });

    testWidgets('"Copy link" copies the link of the theme', (tester) async {
      final copied = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied.add((call.arguments as Map)['text'] as String);
          }
          return null;
        },
      );
      addTearDown(() => tester.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null));

      await pumpApp(tester, route: tide.route);
      await tester.ensureVisible(find.text('Copy link'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Copy link'));
      await tester.pumpAndSettle();
      expect(copied, [ThemeBuilderController.shareUrl(tide)]);
      expect(ThemeRecipe.tryParse(copied.single), tide);
      expect(find.text('Link copied'), findsOneWidget);
      await disposeApp(tester);
    });

    testWidgets('"Export JSON" shows the JSON of the theme', (tester) async {
      await pumpApp(tester, route: tide.route);
      await tester.ensureVisible(find.text('Export JSON'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Export JSON'));
      await tester.pumpAndSettle();
      expect(find.textContaining('"palette": "slate"'), findsOneWidget);
      await tester.tap(find.widgetWithText(ImpaktfullUiButton, 'Done'));
      await tester.pumpAndSettle();
      expect(find.textContaining('"palette": "slate"'), findsNothing);
      await disposeApp(tester);
    });

    for (final MapEntry(key: device, value: size) in testDevices.entries) {
      testWidgets(
          '"Import JSON" on a $device reads a theme and says what is '
          'wrong', (tester) async {
        await pumpApp(tester, route: '/theme-builder', size: size);
        await tester.ensureVisible(find.text('Import JSON'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Import JSON'));
        await tester.pumpAndSettle();

        final field = find.descendant(
          of: find.byType(ImpaktfullUiModal),
          matching: find.byType(EditableText),
        );
        await tester.enterText(field, '{"v":1,');
        await tester.tap(find.text('Import theme'));
        await tester.pumpAndSettle();
        expect(find.textContaining('This is not a theme'), findsOneWidget);
        expect(ThemeBuilderController.instance.recipe, ThemeRecipe.defaults);

        await tester.enterText(field, tide.toPrettyJson());
        await tester.tap(find.text('Import theme'));
        await tester.pumpAndSettle();
        expect(find.byType(ImpaktfullUiModal), findsNothing);
        expect(ThemeBuilderController.instance.recipe, tide);
        expect(find.text('Theme imported'), findsOneWidget);
        await disposeApp(tester);
      });
    }

    testWidgets('"Start from a theme" opens the gallery', (tester) async {
      await pumpApp(tester, route: '/theme-builder');
      await tester.tap(find.text('Start from a theme'));
      await tester.pumpAndSettle();
      expect(find.byType(ThemeGalleryScreen), findsOneWidget);
      await disposeApp(tester);
    });
  });
}
