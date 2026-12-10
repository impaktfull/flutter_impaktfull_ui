import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/app.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_builder_screen.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_preview.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_recipe.dart';
import 'package:impaktfull_ui_example/src/theme_gallery/curated_theme.dart';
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

  /// The card of the curated theme named [name].
  Finder cardOf(String name) => find.byWidgetPredicate(
        (widget) => widget is ThemeGalleryCard && widget.theme.name == name,
      );

  /// The button [title] of the card of [name], scrolled into view.
  Future<Finder> buttonOf(
    WidgetTester tester,
    String name,
    String title,
  ) async {
    final button = find.descendant(
      of: cardOf(name),
      matching: find.widgetWithText(ImpaktfullUiButton, title),
    );
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    return button;
  }

  test('the curated themes have unique names and recipes', () {
    final themes = CuratedTheme.all;
    expect(themes.length, inInclusiveRange(8, 12));
    expect(themes.map((theme) => theme.name).toSet(), hasLength(themes.length));
    expect(
      themes.map((theme) => theme.recipe).toSet(),
      hasLength(themes.length),
    );
    expect(themes.first.recipe, ThemeRecipe.defaults);
    for (final base in ThemeBase.values) {
      expect(themes.where((theme) => theme.recipe.base == base), isNotEmpty);
    }
  });

  for (final MapEntry(key: device, value: size) in testDevices.entries) {
    for (final mode in testThemeModes) {
      testWidgets('the gallery on a $device in ${mode.name}', (tester) async {
        await pumpApp(tester, route: '/themes', size: size, mode: mode);
        expect(find.byType(ThemeGalleryScreen), findsOneWidget);
        for (final theme in CuratedTheme.all) {
          expect(cardOf(theme.name), findsOneWidget, reason: theme.name);
          expect(
            find.descendant(
              of: cardOf(theme.name),
              matching: find.text(theme.description),
            ),
            findsOneWidget,
          );
        }
        // Every card is scrolled into view once: a layout error of a
        // preview fails the test.
        for (final theme in CuratedTheme.all) {
          await tester.ensureVisible(cardOf(theme.name));
          await tester.pump();
        }
        await disposeApp(tester);
      });
    }
  }

  testWidgets('a preview follows the appearance of the app, or its own',
      (tester) async {
    await pumpApp(tester, route: '/themes', mode: ImpaktfullUiThemeMode.dark);
    Brightness previewOf(String name) => tester
        .widget<ThemeCardPreview>(
          find.descendant(
            of: cardOf(name),
            matching: find.byType(ThemeCardPreview),
          ),
        )
        .theme
        .brightness;
    expect(previewOf('Tide'), Brightness.dark);
    expect(previewOf('Midnight'), Brightness.dark);
    MyApp.of(tester.element(find.byType(ThemeGalleryScreen)))
        .setThemeMode(ImpaktfullUiThemeMode.light);
    await tester.pumpAndSettle();
    expect(previewOf('Tide'), Brightness.light);
    expect(previewOf('Midnight'), Brightness.dark, reason: 'dark only');
    await disposeApp(tester);
  });

  for (final MapEntry(key: device, value: size) in testDevices.entries) {
    testWidgets('"Customize" opens the theme builder on the theme on a $device',
        (tester) async {
      await pumpApp(tester, route: '/themes', size: size);
      final tide = CuratedTheme.all.firstWhere((theme) => theme.name == 'Tide');
      await tester.tap(await buttonOf(tester, 'Tide', 'Customize'));
      await tester.pumpAndSettle();

      expect(find.byType(ThemeBuilderScreen), findsOneWidget);
      expect(find.byType(ThemeGalleryScreen), findsNothing);
      expect(ThemeBuilderController.instance.recipe, tide.recipe);
      final route =
          ModalRoute.of(tester.element(find.byType(ThemeBuilderScreen)))!;
      expect(route.settings.name, tide.recipe.route);
      expect(route.settings.name, startsWith('/theme-builder?theme='));
      // The controls show the theme.
      expect(
        tester
            .widget<Semantics>(find.ancestor(
              of: find.text('Slate'),
              matching: find.byWidgetPredicate(
                (widget) =>
                    widget is Semantics &&
                    widget.properties.label == 'Slate palette',
              ),
            ))
            .properties
            .selected,
        isTrue,
      );
      expect(find.textContaining('canvas: const Color(0xFFF4F7FB)'),
          findsOneWidget);
      await disposeApp(tester);
    });
  }

  testWidgets('"Customize" on a preset opens the builder on that preset',
      (tester) async {
    await pumpApp(tester, route: '/themes');
    await tester.tap(await buttonOf(tester, 'Ant Design', 'Customize'));
    await tester.pumpAndSettle();
    expect(
      ThemeBuilderController.instance.recipe,
      ThemeRecipe(base: ThemeBase.antDesign),
    );
    expect(find.textContaining('ImpaktfullUiAntDesignTheme.light()'),
        findsOneWidget);
    await disposeApp(tester);
  });

  testWidgets('"Apply" applies the theme to the whole app, "Reset" undoes it',
      (tester) async {
    await pumpApp(tester, route: '/themes');
    final grove = CuratedTheme.all.firstWhere((theme) => theme.name == 'Grove');
    final app = tester.state<MyAppState>(find.byType(MyApp));

    // The default theme is the one that is applied.
    expect(
      find.descendant(of: cardOf('impaktfull'), matching: find.text('Applied')),
      findsOneWidget,
    );

    await tester.tap(await buttonOf(tester, 'Grove', 'Apply'));
    await tester.pumpAndSettle();
    expect(app.lightTheme, grove.recipe.buildTheme(Brightness.light));
    expect(app.darkTheme, grove.recipe.buildTheme(Brightness.dark));
    expect(ThemeBuilderController.instance.recipe, grove.recipe);
    expect(ThemeBuilderController.instance.isApplied, isTrue);
    expect(
      find.descendant(of: cardOf('Grove'), matching: find.text('Applied')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: cardOf('impaktfull'), matching: find.text('Applied')),
      findsNothing,
    );
    expect(find.text('Grove is applied'), findsOneWidget);
    // The notification leaves, so it does not cover the card.
    SnackyController.instance.cancelAll();
    await tester.pumpAndSettle();

    await tester.tap(await buttonOf(tester, 'Grove', 'Reset'));
    await tester.pumpAndSettle();
    expect(ThemeBuilderController.instance.isApplied, isFalse);
    expect(app.lightTheme.colors.accent, isNot(const Color(0xFF16A34A)));
    await disposeApp(tester);
  });

  testWidgets('a dark only theme switches the app to dark', (tester) async {
    await pumpApp(tester, route: '/themes');
    await tester.tap(await buttonOf(tester, 'Midnight', 'Apply'));
    await tester.pumpAndSettle();
    final context = tester.element(find.byType(ThemeGalleryScreen));
    expect(ImpaktfullUiTheme.of(context).brightness, Brightness.dark);
    await disposeApp(tester);
  });

  testWidgets('the landing page and the sidebar link to the gallery',
      (tester) async {
    await pumpApp(tester, route: '/');
    await tester.tap(find.text('Browse themes'));
    await tester.pumpAndSettle();
    expect(find.byType(ThemeGalleryScreen), findsOneWidget);

    await tester.tap(find.text('Catalog').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Themes').first);
    await tester.pumpAndSettle();
    expect(find.byType(ThemeGalleryScreen), findsOneWidget);
    await disposeApp(tester);
  });

  testWidgets('the phone navigation has the gallery', (tester) async {
    await pumpApp(tester, route: '/', size: testDevices['phone']!);
    await tester.tap(find.text('Themes').last);
    await tester.pumpAndSettle();
    expect(find.byType(ThemeGalleryScreen), findsOneWidget);
    await disposeApp(tester);
  });
}
