import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/app.dart';
import 'package:material_ui/material_ui.dart';

/// The sizes every screen of the example app is tested on.
const testDevices = {
  'phone': Size(390, 844),
  'tablet': Size(820, 1180),
  'desktop': Size(1440, 900),
};

const testThemeModes = [
  ImpaktfullUiThemeMode.light,
  ImpaktfullUiThemeMode.dark,
];

/// Loads every font of the app (Geist, Geist Mono and the icon fonts)
/// instead of the test font, whose wide square glyphs overflow layouts that
/// fit with any real font. Call it in `setUpAll`.
///
/// A theme with the font of the platform (a font family of `null`: shadcn/ui,
/// Ant Design, the "System" font of the theme builder) keeps the test font:
/// its layouts must cope with text twice as wide, like at a large text scale.
Future<void> loadAppFonts() async {
  final manifest = json.decode(
    await rootBundle.loadString('FontManifest.json'),
  ) as List<dynamic>;
  for (final family in manifest.cast<Map<String, dynamic>>()) {
    final loader = FontLoader(family['family'] as String);
    for (final font in (family['fonts'] as List).cast<Map<String, dynamic>>()) {
      loader.addFont(rootBundle.load(font['asset'] as String));
    }
    await loader.load();
  }
}

/// Opens the app on [route] at [size] in [mode].
Future<void> pumpApp(
  WidgetTester tester, {
  required String route,
  Size size = const Size(1440, 900),
  ImpaktfullUiThemeMode mode = ImpaktfullUiThemeMode.light,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MyApp(initialRoute: route));
  await tester.pump();
  tester.state<MyAppState>(find.byType(MyApp)).setThemeMode(mode);
  await tester.pump();
  // A layout error (an overflow) fails the test with its details.
  await tester.pump(const Duration(milliseconds: 500));
}

/// Removes the app and lets its timers (notifications, tooltips) end.
Future<void> disposeApp(WidgetTester tester) async {
  // The notifications live in a global controller: let the last one leave
  // while its overlay still exists, or the next test can not show one.
  SnackyController.instance.cancelAll();
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 10));
}
