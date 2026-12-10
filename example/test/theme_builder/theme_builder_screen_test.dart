import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/app.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_builder_screen.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_recipe.dart';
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
          route: '/theme-builder?base=shadcn&accent=e11d48&radius=20&font=geist',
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
    expect(ThemeBuilderController.instance.recipe.accent,
        const Color(0xFF0D9488));
    expect(find.textContaining('accent: const Color(0xFF0D9488)'),
        findsOneWidget);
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
    expect(app.lightTheme, ThemeBuilderController.instance.recipe
        .buildTheme(Brightness.light));
    expect(app.lightTheme.colors.accent, const Color(0xFFE11D48));

    await tester.ensureVisible(find.text('Apply to the whole app'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apply to the whole app'));
    await tester.pumpAndSettle();
    expect(app.lightTheme.colors.accent, isNot(const Color(0xFFE11D48)));
    await disposeApp(tester);
  });
}
