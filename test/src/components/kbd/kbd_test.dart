import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

void main() {
  testWidgets('shows a keycap per key and reads the full names',
      (tester) async {
    final handle = tester.ensureSemantics();
    await pumpAccessibilityApp(
      tester,
      const Center(child: ImpaktfullUiKbd(keys: ['⌘', '⇧', 'P'])),
    );
    expect(find.text('⌘'), findsOneWidget);
    expect(find.text('⇧'), findsOneWidget);
    expect(find.text('P'), findsOneWidget);
    expect(find.semantics.byLabel('Command Shift P'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('semanticLabel replaces the names of the keys', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpAccessibilityApp(
      tester,
      const Center(
        child: ImpaktfullUiKbd(keys: ['⌘', 'K'], semanticLabel: 'Search'),
      ),
    );
    expect(find.semantics.byLabel('Search'), findsOneWidget);
    expect(find.semantics.byLabel('Command K'), findsNothing);
    handle.dispose();
  });

  const shortcut = SingleActivator(
    LogicalKeyboardKey.keyK,
    meta: true,
    shift: true,
  );

  testWidgets(
    'a shortcut shows the symbols of Apple platforms',
    (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(
        tester,
        const Center(child: ImpaktfullUiKbd.shortcut(shortcut)),
      );
      expect(find.text('⇧'), findsOneWidget);
      expect(find.text('⌘'), findsOneWidget);
      expect(find.text('K'), findsOneWidget);
      // Apple order: shift before command.
      expect(
        tester.getCenter(find.text('⇧')).dx,
        lessThan(tester.getCenter(find.text('⌘')).dx),
      );
      expect(find.semantics.byLabel('Shift Command K'), findsOneWidget);
      handle.dispose();
    },
    variant: TargetPlatformVariant.only(TargetPlatform.macOS),
  );

  testWidgets(
    'a shortcut shows the names of the keys elsewhere',
    (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(
        tester,
        const Center(
          child: ImpaktfullUiKbd.shortcut(
            SingleActivator(
              LogicalKeyboardKey.enter,
              control: true,
              alt: true,
            ),
          ),
        ),
      );
      expect(find.text('Ctrl'), findsOneWidget);
      expect(find.text('Alt'), findsOneWidget);
      expect(find.text('Enter'), findsOneWidget);
      expect(find.semantics.byLabel('Control Alt Enter'), findsOneWidget);
      handle.dispose();
    },
    variant: TargetPlatformVariant.only(TargetPlatform.windows),
  );

  testWidgets(
    'special keys show a symbol and read their name',
    (tester) async {
      final handle = tester.ensureSemantics();
      await pumpAccessibilityApp(
        tester,
        const Center(
          child: ImpaktfullUiKbd.shortcut(
            SingleActivator(LogicalKeyboardKey.arrowUp, meta: true),
          ),
        ),
      );
      expect(find.text('↑'), findsOneWidget);
      expect(find.semantics.byLabel('Meta Arrow up'), findsOneWidget);
      handle.dispose();
    },
    variant: TargetPlatformVariant.only(TargetPlatform.linux),
  );

  testWidgets('a keycap reads its tokens from the theme', (tester) async {
    final base = ImpaktfullUiTheme.getDefault();
    final kbdTheme = base.components.kbd;
    await pumpAccessibilityApp(
      tester,
      Center(
        child: ImpaktfullUiKbd(
          keys: const ['K'],
          theme: kbdTheme.copyWith(
            dimens: kbdTheme.dimens.copyWith(minHeight: 40, minWidth: 40),
          ),
        ),
      ),
    );
    final size = tester.getSize(find
        .ancestor(of: find.text('K'), matching: find.byType(Container))
        .first);
    expect(size.height, greaterThanOrEqualTo(40));
    expect(size.width, greaterThanOrEqualTo(40));
  });
}
