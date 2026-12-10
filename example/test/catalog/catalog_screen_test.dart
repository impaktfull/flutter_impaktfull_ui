import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/catalog/catalog.dart';
import 'package:impaktfull_ui_example/src/catalog/catalog_detail_screen.dart';
import 'package:impaktfull_ui_example/src/catalog/catalog_screen.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/preview_canvas.dart';
import 'package:material_ui/material_ui.dart';

import '../util/test_app.dart';

/// Opens the catalog and a few of its components on a phone, a tablet and a
/// desktop, in light and in dark, and fails on a layout error (an overflow)
/// or any other exception.
void main() {
  setUpAll(loadAppFonts);

  for (final MapEntry(key: device, value: size) in testDevices.entries) {
    for (final mode in testThemeModes) {
      testWidgets('the catalog on a $device in ${mode.name}', (tester) async {
        await pumpApp(tester, route: '/catalog', size: size, mode: mode);
        expect(find.byType(CatalogScreen), findsOneWidget);
        expect(
          find.text('Search ${Catalog.entries.length} components'),
          findsOneWidget,
        );
        await tester.drag(find.byType(Scrollable).last, const Offset(0, -3000));
        await tester.pump(const Duration(milliseconds: 500));
        await disposeApp(tester);
      });
    }

    for (final slug in [
      'button',
      'input-field',
      'bar-chart',
      'popover',
      'kbd'
    ]) {
      testWidgets('/catalog/$slug on a $device', (tester) async {
        await pumpApp(tester, route: '/catalog/$slug', size: size);
        final entry = Catalog.bySlug(slug)!;
        expect(find.byType(CatalogDetailScreen), findsOneWidget);
        expect(find.text(entry.description), findsOneWidget);
        await tester.drag(
            find.byType(Scrollable).first, const Offset(0, -2000));
        await tester.pump(const Duration(milliseconds: 500));
        await disposeApp(tester);
      });
    }
  }

  testWidgets('searching for "chart" shows the charts only', (tester) async {
    await pumpApp(tester, route: '/catalog');
    await tester.enterText(find.byType(EditableText).first, 'chart');
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Bar Chart'), findsOneWidget);
    expect(find.text('Line Chart'), findsOneWidget);
    expect(find.text('Pie Chart'), findsOneWidget);
    expect(find.text('Button'), findsNothing);
    await disposeApp(tester);
  });

  testWidgets('a search without results suggests clearing it', (tester) async {
    await pumpApp(tester, route: '/catalog');
    await tester.enterText(find.byType(EditableText).first, 'xylophone');
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('No components match "xylophone"'), findsOneWidget);

    await tester.tap(find.text('Clear the search'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('No components match "xylophone"'), findsNothing);
    expect(find.text('Adaptive Page Route'), findsOneWidget);
    await disposeApp(tester);
  });

  testWidgets('a group shows only its components', (tester) async {
    await pumpApp(tester, route: '/catalog');
    await tester.tap(find.text('Buttons').first);
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Icon Button'), findsOneWidget);
    expect(find.text('Adaptive Page Route'), findsNothing);
    await disposeApp(tester);
  });

  testWidgets('tapping a card opens its component', (tester) async {
    await pumpApp(tester, route: '/catalog');
    await tester.enterText(find.byType(EditableText).first, 'kbd');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.text('Kbd'));
    await tester.pumpAndSettle();
    expect(find.byType(CatalogDetailScreen), findsOneWidget);
    expect(find.text('ImpaktfullUiKbd'), findsOneWidget);
    await disposeApp(tester);
  });

  testWidgets('a knob changes the preview and the code', (tester) async {
    await pumpApp(tester, route: '/catalog/button');
    String code() => tester
        .widgetList<SelectableText>(find.byType(SelectableText))
        .map((text) => text.textSpan?.toPlainText() ?? text.data ?? '')
        .join('\n');
    expect(code(), contains('ImpaktfullUiButtonType.primary'));
    expect(code(), isNot(contains('ImpaktfullUiButtonType.secondary')));

    await tester.tap(
      find.byType(ImpaktfullUiDropdown<ImpaktfullUiButtonType>).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('secondary').hitTestable().first);
    await tester.pumpAndSettle();

    expect(code(), contains('ImpaktfullUiButtonType.secondary'));
    final button = tester.widget<ImpaktfullUiButton>(
      find.widgetWithText(ImpaktfullUiButton, 'Save changes'),
    );
    expect(button.type, ImpaktfullUiButtonType.secondary);
    await disposeApp(tester);
  });

  testWidgets('a text knob changes the code', (tester) async {
    await pumpApp(tester, route: '/catalog/button');
    await tester.enterText(
      find.byWidgetPredicate(
        (widget) =>
            widget is EditableText && widget.controller.text == 'Save changes',
      ),
      'Publish',
    );
    await tester.pump(const Duration(milliseconds: 500));
    final code = tester
        .widgetList<SelectableText>(find.byType(SelectableText))
        .map((text) => text.textSpan?.toPlainText() ?? text.data ?? '')
        .join('\n');
    expect(code, contains("title: 'Publish'"));
    await disposeApp(tester);
  });

  testWidgets('the preview switches to dark without the app', (tester) async {
    await pumpApp(tester, route: '/catalog/badge');
    await tester.tap(
      find
          .descendant(
            of: find.byType(PreviewToolbar),
            matching: find.text('Dark'),
          )
          .first,
    );
    await tester.pump(const Duration(milliseconds: 500));

    final badge = tester.element(find.byType(ImpaktfullUiBadge).first);
    expect(ImpaktfullUiTheme.of(badge).brightness, Brightness.dark);
    final screen = tester.element(find.byType(CatalogDetailScreen));
    expect(ImpaktfullUiTheme.of(screen).brightness, Brightness.light);
    await disposeApp(tester);
  });

  testWidgets('the preview switches to right-to-left', (tester) async {
    await pumpApp(tester, route: '/catalog/badge');
    await tester.tap(find.text('RTL'));
    await tester.pump(const Duration(milliseconds: 500));

    final badge = tester.element(find.byType(ImpaktfullUiBadge).first);
    expect(Directionality.of(badge), TextDirection.rtl);
    await disposeApp(tester);
  });
}
