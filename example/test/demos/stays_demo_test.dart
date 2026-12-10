import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_demo.dart';
import 'package:material_ui/material_ui.dart';

/// The flows of Harbor & Pine: searching, booking a cabin, rating a trip and
/// messaging a host, in the frame of the demo on a desktop and on a phone.
void main() {
  setUpAll(() async {
    // The fonts of the app instead of the test font, whose wide glyphs
    // overflow layouts that fit with a real font.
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

  // The size of the frame of a demo next to the sidebar of the app.
  const desktop = Size(1130, 760);
  const phone = Size(390, 780);

  Future<void> openHarbor(
    WidgetTester tester,
    Size size, {
    ImpaktfullUiTheme? theme,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ImpaktfullUiApp(
        title: 'Harbor & Pine',
        showDebugFlag: false,
        impaktfullUiTheme: theme ?? ImpaktfullUiTheme.getDefault(),
        home: const StaysDemo(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> disposeApp(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 10));
  }

  // Every screen in the design system themes that ship with the package: a
  // layout error (an overflow) fails the test.
  final presets = {
    'shadcn/ui': ImpaktfullUiShadcnTheme.light(),
    'shadcn/ui dark': ImpaktfullUiShadcnTheme.dark(),
    'Ant Design': ImpaktfullUiAntDesignTheme.light(),
    'Ant Design dark': ImpaktfullUiAntDesignTheme.dark(),
  };
  for (final MapEntry(key: name, value: theme) in presets.entries) {
    for (final size in [desktop, phone]) {
      testWidgets('every screen in $name at ${size.width.round()} wide',
          (tester) async {
        await openHarbor(tester, size, theme: theme);
        await tester.tap(find.text('Fjordlys'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Continue'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Trips').last);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Past (2)'));
        await tester.pumpAndSettle();
        await tester.tap(find.textContaining('Inbox').last);
        await tester.pumpAndSettle();
        if (size == phone) {
          await tester.tap(find.text('Aino Virtanen'));
          await tester.pumpAndSettle();
        }
        expect(find.text('Message Aino'), findsOneWidget);
        await disposeApp(tester);
      });
    }
  }

  testWidgets('searching filters the cabins and shows an empty state',
      (tester) async {
    await openHarbor(tester, desktop);
    expect(find.text('8 cabins'), findsOneWidget);

    await tester.enterText(
      find.descendant(
        of: find.byType(ImpaktfullUiInputField),
        matching: find.byType(EditableText),
      ),
      'scotland',
    );
    await tester.pump();
    expect(find.text('2 cabins'), findsOneWidget);
    expect(find.text('Loch Eilt Bothy'), findsOneWidget);

    await tester.enterText(
      find.descendant(
        of: find.byType(ImpaktfullUiInputField),
        matching: find.byType(EditableText),
      ),
      'lapland',
    );
    await tester.pump();
    expect(find.text('No cabins match these filters'), findsOneWidget);

    await tester.tap(find.text('Clear filters').last);
    await tester.pump();
    expect(find.text('8 cabins'), findsOneWidget);
    await disposeApp(tester);
  });

  testWidgets('a setting chip filters the cabins', (tester) async {
    await openHarbor(tester, desktop);
    await tester.tap(find.text('Fjord'));
    await tester.pump();
    expect(find.text('2 cabins'), findsOneWidget);
    expect(find.text('Hardanger Treehouse'), findsOneWidget);
    await disposeApp(tester);
  });

  testWidgets('booking a cabin adds it to the trips', (tester) async {
    await openHarbor(tester, desktop);
    await tester.tap(find.text('Fjordlys'));
    await tester.pumpAndSettle();
    expect(find.text('Hosted by Ingrid Solheim'), findsOneWidget);
    expect(find.text('Nov 6 – 9 · 3 nights'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    final adults = find.byWidgetPredicate(
      (widget) => widget is ImpaktfullUiNumberInput && widget.label == 'Adults',
    );
    expect(adults, findsOneWidget);
    expect(tester.widget<ImpaktfullUiNumberInput<int>>(adults).value, 2);
    tester.widget<ImpaktfullUiNumberInput<int>>(adults).onChanged(3);
    await tester.pump();
    expect(tester.widget<ImpaktfullUiNumberInput<int>>(adults).value, 3);

    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    // 3 nights of €212, €45 cleaning and 8 % service fee on the nights.
    expect(find.text('€636'), findsOneWidget);
    expect(find.text('€51'), findsOneWidget);
    final reserve = find.text('Reserve · €732');
    expect(reserve, findsOneWidget);

    await tester.ensureVisible(reserve);
    await tester.tap(reserve);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Upcoming (3)'), findsOneWidget);
    expect(find.text('Nov 6 – 9 · 3 nights · 3 guests'), findsOneWidget);
    await disposeApp(tester);
  });

  testWidgets('rating a past trip asks for stars first', (tester) async {
    await openHarbor(tester, desktop);
    await tester.tap(find.text('Trips').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Past (2)'));
    await tester.pumpAndSettle();
    expect(
      find.text('How was your stay at La Cabane du Héron?'),
      findsOneWidget,
    );

    await tester.tap(find.text('Post review'));
    await tester.pumpAndSettle();
    expect(find.text('Pick a number of stars first'), findsOneWidget);

    final rating = find.byWidgetPredicate(
      (widget) => widget is ImpaktfullUiRating && widget.onChanged != null,
    );
    tester.widget<ImpaktfullUiRating>(rating).onChanged!(4);
    await tester.pump();
    await tester.tap(find.text('Post review'));
    await tester.pumpAndSettle();
    expect(find.text('Post review'), findsNothing);
    expect(find.text('Your rating'), findsNWidgets(2));
    await disposeApp(tester);
  });

  for (final MapEntry(key: device, value: size) in {
    'desktop': desktop,
    'phone': phone,
  }.entries) {
    testWidgets('sending a message to a host on a $device', (tester) async {
      await openHarbor(tester, size);
      await tester.tap(find.textContaining('Inbox').last);
      await tester.pumpAndSettle();
      if (size == phone) {
        await tester.tap(find.text('Aino Virtanen'));
        await tester.pumpAndSettle();
      }
      expect(find.text('Message Aino'), findsOneWidget);

      await tester.enterText(
        find.descendant(
          of: find.byType(ImpaktfullUiInputField),
          matching: find.byType(EditableText),
        ),
        'Can we borrow the rowing boat on the first evening?',
      );
      await tester.pump();
      await tester.tap(find.byTooltip('Send'));
      await tester.pumpAndSettle();
      expect(
        find.text('Can we borrow the rowing boat on the first evening?'),
        findsOneWidget,
      );
      await disposeApp(tester);
    });
  }
}
