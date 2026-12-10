import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/finance/finance_demo.dart';
import 'package:material_ui/material_ui.dart';

/// Fernbank on its own, in an app with the default theme: the search, the
/// filters, the sections and sending money.
void main() {
  // The fonts of the app instead of the test font, whose wide square glyphs
  // overflow layouts that fit with any real font.
  setUpAll(() async {
    final manifest = json.decode(
      await rootBundle.loadString('FontManifest.json'),
    ) as List<dynamic>;
    for (final family in manifest.cast<Map<String, dynamic>>()) {
      final loader = FontLoader(family['family'] as String);
      for (final font
          in (family['fonts'] as List).cast<Map<String, dynamic>>()) {
        loader.addFont(rootBundle.load(font['asset'] as String));
      }
      await loader.load();
    }
  });

  Future<void> pumpDemo(WidgetTester tester, {required Size size}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ImpaktfullUiApp(
        title: 'Fernbank',
        showDebugFlag: false,
        impaktfullUiTheme: ImpaktfullUiTheme.getDefault(),
        home: const FinanceDemo(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> disposeDemo(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 10));
  }

  testWidgets('the search filters the transactions', (tester) async {
    await pumpDemo(tester, size: const Size(1130, 740));
    await tester.tap(find.text('Transactions').first);
    await tester.pumpAndSettle();
    expect(find.text('15 transactions · +€2,013.36'), findsOneWidget);

    await tester.enterText(find.byType(EditableText), 'marché');
    await tester.pumpAndSettle();
    expect(find.text('2 transactions · −€156.45'), findsOneWidget);
    expect(find.text('Northline Rail'), findsNothing);

    await tester.enterText(find.byType(EditableText), 'nothing like this');
    await tester.pumpAndSettle();
    expect(find.text('No transactions match'), findsOneWidget);

    await tester.tap(find.text('Clear filters').last);
    await tester.pumpAndSettle();
    expect(find.text('15 transactions · +€2,013.36'), findsOneWidget);
    await disposeDemo(tester);
  });

  testWidgets('the period is a button group with the selected period filled',
      (tester) async {
    final handle = tester.ensureSemantics();
    await pumpDemo(tester, size: const Size(1130, 740));
    await tester.tap(find.text('Transactions').first);
    await tester.pumpAndSettle();

    ImpaktfullUiButtonType typeOf(String title) => tester
        .widget<ImpaktfullUiButton>(
          find.widgetWithText(ImpaktfullUiButton, title),
        )
        .type;
    void expectSelected(String title, {required bool selected}) => expect(
          tester.getSemantics(find.widgetWithText(ImpaktfullUiButton, title)),
          isSemantics(
            label: title,
            isButton: true,
            hasSelectedState: true,
            isSelected: selected,
            isInMutuallyExclusiveGroup: true,
          ),
        );

    expect(
      find.ancestor(
        of: find.widgetWithText(ImpaktfullUiButton, 'Week'),
        matching: find.byType(ImpaktfullUiButtonGroup),
      ),
      findsOneWidget,
    );
    expect(typeOf('Month'), ImpaktfullUiButtonType.secondaryGrey);
    expect(typeOf('Week'), ImpaktfullUiButtonType.secondary);
    expectSelected('Month', selected: true);
    expectSelected('Week', selected: false);
    expect(find.text('15 transactions · +€2,013.36'), findsOneWidget);

    await tester.tap(find.widgetWithText(ImpaktfullUiButton, 'Week'));
    await tester.pumpAndSettle();
    expect(typeOf('Week'), ImpaktfullUiButtonType.secondaryGrey);
    expect(typeOf('Month'), ImpaktfullUiButtonType.secondary);
    expectSelected('Week', selected: true);
    expectSelected('Month', selected: false);
    expect(find.textContaining(RegExp(r'^8 transactions')), findsOneWidget);
    await disposeDemo(tester);
    handle.dispose();
  });

  testWidgets('the filter popover filters on a category', (tester) async {
    await pumpDemo(tester, size: const Size(390, 780));
    await tester.tap(find.text('Transactions').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Filters'));
    await tester.pumpAndSettle();
    expect(find.text('Category'), findsOneWidget);
    await tester.tap(find.text('Groceries').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Show results'));
    await tester.pumpAndSettle();

    expect(find.text('Filters · 1'), findsOneWidget);
    expect(find.text('3 transactions · −€163.85'), findsOneWidget);
    await disposeDemo(tester);
  });

  testWidgets('freezing a card disables its settings', (tester) async {
    await pumpDemo(tester, size: const Size(1130, 740));
    await tester.tap(find.text('Cards').first);
    await tester.pumpAndSettle();
    expect(find.text('Active'), findsOneWidget);

    await tester.tap(find.text('Freeze card'));
    await tester.pumpAndSettle();
    expect(find.text('Frozen'), findsOneWidget);
    await disposeDemo(tester);
  });

  testWidgets('sending money without details shows what is missing',
      (tester) async {
    await pumpDemo(tester, size: const Size(1130, 740));
    await tester.tap(find.text('Send money').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a name or an IBAN'), findsOneWidget);
    expect(find.text('Enter an amount, like 25.00'), findsOneWidget);

    await tester.tap(find.text('Noor Haddad'));
    await tester.enterText(find.byType(EditableText).at(1), '25');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(find.text('Send money'), findsWidgets);
    expect(find.text('€25.00 sent to Noor Haddad'), findsOneWidget);
    await disposeDemo(tester);
  });
}
