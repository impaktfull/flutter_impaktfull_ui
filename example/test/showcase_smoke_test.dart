import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/app.dart';
import 'package:impaktfull_ui_example/src/screen/showcase/showcase_screen.dart';
import 'package:material_ui/material_ui.dart';

/// Opens every showcase screen on a phone, a tablet and a desktop, in light
/// and in dark, and fails on a layout error (an overflow) or any other
/// exception.
void main() {
  // The fonts of the app instead of the test font, whose wide square glyphs
  // overflow layouts that fit with any real font.
  setUpAll(() async {
    const fonts = {
      'Ubuntu': [
        'assets/fonts/ubuntu/ubuntu_light.ttf',
        'assets/fonts/ubuntu/ubuntu_regular.ttf',
        'assets/fonts/ubuntu/ubuntu_medium.ttf',
        'assets/fonts/ubuntu/ubuntu_bold.ttf',
      ],
      'Geologica': [
        'assets/fonts/geologica/geologica_light.ttf',
        'assets/fonts/geologica/geologica_regular.ttf',
        'assets/fonts/geologica/geologica_medium.ttf',
        'assets/fonts/geologica/geologica_semibold.ttf',
        'assets/fonts/geologica/geologica_bold.ttf',
      ],
    };
    for (final MapEntry(key: family, value: files) in fonts.entries) {
      final loader = FontLoader(family);
      for (final file in files) {
        loader.addFont(rootBundle.load(file));
      }
      await loader.load();
    }
  });

  const sizes = {
    'phone': Size(390, 844),
    'tablet': Size(820, 1180),
    'desktop': Size(1440, 900),
  };

  for (final MapEntry(key: device, value: size) in sizes.entries) {
    for (final mode in [
      ImpaktfullUiThemeMode.light,
      ImpaktfullUiThemeMode.dark,
    ]) {
      testWidgets('showcase on a $device in ${mode.name}', (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(const MyApp());
        await tester.pump();
        tester.state<MyAppState>(find.byType(MyApp)).setThemeMode(mode);
        await tester.pump();

        for (final item in ShowcaseItem.values) {
          await tester.tap(find.text(item.title).first);
          await tester.pump();
          // A layout error (an overflow) fails the test with its details.
          await tester.pump(const Duration(milliseconds: 500));
        }
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(seconds: 10));
      });
    }
  }

  testWidgets('the appearance of the settings switches the theme',
      (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    await tester.pump();
    await tester.tap(find.text('Settings').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(ShowcaseScreen));
    expect(ImpaktfullUiTheme.of(context).brightness, Brightness.dark);
  });

  testWidgets('creating an account without details shows what is missing',
      (tester) async {
    // A phone tall enough to show the whole form.
    tester.view.physicalSize = const Size(390, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    await tester.pump();
    await tester.tap(find.text('Sign up').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Create my free account'));
    await tester.pumpAndSettle();

    expect(find.text('Enter your full name'), findsOneWidget);
    expect(find.text('Enter your work email'), findsOneWidget);
    expect(find.text('Accept the terms to continue'), findsOneWidget);
  });
}
