import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/demo.dart';
import 'package:impaktfull_ui_example/src/screen/showcase/showcase_screen.dart';

import 'package:material_ui/material_ui.dart';

import 'util/test_app.dart';

/// Opens the demos on a phone, a tablet and a desktop, in light and in dark,
/// and fails on a layout error (an overflow) or any other exception.
void main() {
  setUpAll(loadAppFonts);

  for (final MapEntry(key: device, value: size) in testDevices.entries) {
    for (final mode in testThemeModes) {
      testWidgets('the demos on a $device in ${mode.name}', (tester) async {
        await pumpApp(tester, route: '/', size: size, mode: mode);
        expect(find.text('Premium apps, built from one component library'),
            findsOneWidget);
        await disposeApp(tester);
      });

      for (final demo in Demo.values) {
        testWidgets('${demo.title} on a $device in ${mode.name}',
            (tester) async {
          await pumpApp(tester, route: demo.route, size: size, mode: mode);
          if (demo == Demo.brewline) {
            for (final item in ShowcaseItem.values) {
              await tester.tap(find.text(item.title).first);
              await tester.pump();
              await tester.pump(const Duration(milliseconds: 500));
            }
          }
          await disposeApp(tester);
        });
      }
    }
  }

  testWidgets('the appearance of the Brewline settings switches the theme',
      (tester) async {
    await pumpApp(tester, route: Demo.brewline.route);
    await tester.tap(find.text('Settings').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark').last);
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(ShowcaseScreen));
    expect(ImpaktfullUiTheme.of(context).brightness, Brightness.dark);
  });

  testWidgets('creating an account without details shows what is missing',
      (tester) async {
    // A phone tall enough to show the whole form.
    await pumpApp(
      tester,
      route: Demo.brewline.route,
      size: const Size(390, 1400),
    );
    await tester.tap(find.text('Sign up').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Create my free account'));
    await tester.pumpAndSettle();

    expect(find.text('Enter your full name'), findsOneWidget);
    expect(find.text('Enter your work email'), findsOneWidget);
    expect(find.text('Accept the terms to continue'), findsOneWidget);
  });
}
