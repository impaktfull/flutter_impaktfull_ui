import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

void main() {
  /// The trigger, the keycap on Apple platforms, the keycap elsewhere and
  /// what screen readers read for it.
  const triggers = <(LogicalKeyboardKey, String, String, String)>[
    (LogicalKeyboardKey.arrowDown, '↓', '↓', 'Arrow down'),
    (LogicalKeyboardKey.arrowLeft, '←', '←', 'Arrow left'),
    (LogicalKeyboardKey.arrowRight, '→', '→', 'Arrow right'),
    (LogicalKeyboardKey.enter, '↩', 'Enter', 'Enter'),
    (LogicalKeyboardKey.numpadEnter, '↩', 'Enter', 'Enter'),
    (LogicalKeyboardKey.escape, 'Esc', 'Esc', 'Escape'),
    (LogicalKeyboardKey.backspace, '⌫', 'Backspace', 'Backspace'),
    (LogicalKeyboardKey.delete, '⌦', 'Del', 'Delete'),
    (LogicalKeyboardKey.tab, '⇥', 'Tab', 'Tab'),
    (LogicalKeyboardKey.space, 'Space', 'Space', 'Space'),
    (LogicalKeyboardKey.f5, 'F5', 'F5', 'F5'),
  ];

  for (final (key, appleLabel, label, spokenName) in triggers) {
    testWidgets(
      'the trigger ${key.keyLabel} shows its symbol on Apple platforms',
      (tester) async {
        final handle = tester.ensureSemantics();
        // Not const: the shortcut of a running app.
        final shortcut = SingleActivator(key, alt: true);
        await pumpAccessibilityApp(
          tester,
          Center(child: ImpaktfullUiKbd.shortcut(shortcut)),
        );
        expect(find.text('⌥'), findsOneWidget);
        expect(find.text(appleLabel), findsOneWidget);
        expect(find.semantics.byLabel('Option $spokenName'), findsOneWidget);
        handle.dispose();
      },
      variant: TargetPlatformVariant.only(TargetPlatform.macOS),
    );
    testWidgets(
      'the trigger ${key.keyLabel} shows its name outside Apple platforms',
      (tester) async {
        final handle = tester.ensureSemantics();
        final shortcut = SingleActivator(key, control: true);
        await pumpAccessibilityApp(
          tester,
          Center(child: ImpaktfullUiKbd.shortcut(shortcut)),
        );
        expect(find.text('Ctrl'), findsOneWidget);
        expect(find.text(label), findsOneWidget);
        expect(find.semantics.byLabel('Control $spokenName'), findsOneWidget);
        handle.dispose();
      },
      variant: TargetPlatformVariant.only(TargetPlatform.windows),
    );
  }

  testWidgets('a shortcut with every modifier on Apple platforms',
      (tester) async {
    final handle = tester.ensureSemantics();
    final shortcut = SingleActivator(
      LogicalKeyboardKey.keyA,
      control: true,
      alt: true,
      shift: true,
      meta: true,
    );
    await pumpAccessibilityApp(
      tester,
      Center(child: ImpaktfullUiKbd.shortcut(shortcut)),
    );
    expect(
      find.semantics.byLabel('Control Option Shift Command A'),
      findsOneWidget,
    );
    handle.dispose();
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('a shortcut with every modifier elsewhere', (tester) async {
    final handle = tester.ensureSemantics();
    final shortcut = SingleActivator(
      LogicalKeyboardKey.keyA,
      control: true,
      alt: true,
      shift: true,
      meta: true,
    );
    await pumpAccessibilityApp(
      tester,
      Center(child: ImpaktfullUiKbd.shortcut(shortcut)),
    );
    for (final label in ['Ctrl', 'Alt', 'Shift', 'Meta', 'A']) {
      expect(find.text(label), findsOneWidget);
    }
    expect(find.semantics.byLabel('Control Alt Shift Meta A'), findsOneWidget);
    handle.dispose();
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));

  /// A symbol passed as a text and what screen readers read for it.
  const symbols = <(String, String)>[
    ('⌃', 'Control'),
    ('⌥', 'Option'),
    ('↩', 'Enter'),
    ('↵', 'Enter'),
    ('⏎', 'Enter'),
    ('⎋', 'Escape'),
    ('⌫', 'Backspace'),
    ('⌦', 'Delete'),
    ('⇥', 'Tab'),
    ('↑', 'Arrow up'),
    ('↓', 'Arrow down'),
    ('←', 'Arrow left'),
    ('→', 'Arrow right'),
  ];

  for (final (symbol, spokenName) in symbols) {
    testWidgets('the key $symbol is read as $spokenName', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(
        tester,
        Center(child: ImpaktfullUiKbd(keys: [symbol])),
      );
      expect(find.text(symbol), findsOneWidget);
      expect(find.semantics.byLabel(spokenName), findsOneWidget);
      handle.dispose();
    });
  }
}
