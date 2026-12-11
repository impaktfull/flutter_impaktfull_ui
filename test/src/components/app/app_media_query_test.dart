import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final light = ImpaktfullUiTheme.getDefault();
  final dark = ImpaktfullUiTheme.getDefaultDark();

  Future<void> pumpWithoutMediaQuery(WidgetTester tester) async {
    // A RawView has no MediaQuery, unlike the View of runApp.
    await tester.pumpWidget(
      RawView(
        view: tester.view,
        child: ImpaktfullUiApp(
          title: 'app',
          showDebugFlag: false,
          impaktfullUiTheme: light,
          impaktfullUiDarkTheme: dark,
          home: const SizedBox(key: Key('home')),
        ),
      ),
      wrapWithView: false,
    );
    await tester.pumpAndSettle();
  }

  ImpaktfullUiTheme themeOf(WidgetTester tester) => ImpaktfullUiTheme.of(
        tester.element(find.byKey(const Key('home'))),
      );

  testWidgets(
      'without a MediaQuery above it the app follows the platform brightness',
      (tester) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    await pumpWithoutMediaQuery(tester);
    expect(themeOf(tester), same(dark));

    tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
    await tester.pumpAndSettle();
    expect(themeOf(tester), same(light));
  });
}
