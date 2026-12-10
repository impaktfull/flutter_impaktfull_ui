import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_data.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_demo.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_search.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Tandem on its own, in an app of the default theme: every section at
/// every size in light and dark, and the actions on a task.
void main() {
  setUpAll(_loadAppFonts);

  const sizes = {
    'phone': Size(390, 780),
    'tablet': Size(820, 1100),
    'desktop': Size(1130, 740),
    'thumbnail': Size(1280, 800),
  };

  for (final MapEntry(key: device, value: size) in sizes.entries) {
    for (final brightness in Brightness.values) {
      testWidgets('every section on a $device in ${brightness.name}',
          (tester) async {
        await _pumpDemo(tester, size: size, brightness: brightness);
        for (final view in ['List', 'Board']) {
          await tester.tap(find.text(view).first);
          await _settle(tester);
        }
        for (final section in ['My tasks', 'Inbox']) {
          await tester.tap(find.textContaining(section).first);
          await _settle(tester);
        }
        await _dispose(tester);
      });
    }
  }

  testWidgets('deleting a task from its action menu can be undone',
      (tester) async {
    await _pumpDemo(tester);
    const task = 'Hero illustration for the home page';
    expect(_card(task), findsOneWidget);

    await tester.tap(find.byTooltip('Actions for WEB-127'));
    await _settle(tester);
    await tester.tap(find.text('Delete'));
    await _settle(tester);
    expect(_card(task), findsNothing);
    expect(find.text('WEB-127 deleted'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await _settle(tester);
    expect(_card(task), findsOneWidget);
    expect(find.text('WEB-127 restored'), findsOneWidget);
    await _dispose(tester);
  });

  testWidgets('moving a task from its action menu moves it to the next column',
      (tester) async {
    await _pumpDemo(tester);
    await tester.tap(find.byTooltip('Actions for WEB-131'));
    await _settle(tester);
    await tester.tap(find.text('Move to Done'));
    await _settle(tester);
    expect(_notification('WEB-131 moved to Done'), findsOneWidget);
    // In the column of a task that is done.
    expect(
      tester.getRect(_card('Case study: Harbor & Pine')).left,
      tester.getRect(_card('Choose the typeface of the new brand')).left,
    );

    // The list view of wide screens: a table with the same actions.
    await tester.tap(find.text('List'));
    await _settle(tester);
    await tester.tap(find.byTooltip('Actions for WEB-118'));
    await _settle(tester);
    await tester.tap(find.text('Move to In progress'));
    await _settle(tester);
    expect(_notification('WEB-118 moved to In progress'), findsOneWidget);
    await _dispose(tester);
  });

  testWidgets('the filters of the popover filter the board', (tester) async {
    await _pumpDemo(tester);
    expect(_card('Rewrite the pricing page copy'), findsOneWidget);

    await tester.tap(find.text('Filter'));
    await _settle(tester);
    expect(
      find.text('Showing ${WorkspaceData.tasks.length} of '
          '${WorkspaceData.tasks.length} tasks'),
      findsOneWidget,
    );
    await tester.tap(
      find.ancestor(
        of: find.text('Urgent', skipOffstage: false),
        matching: find.byType(ImpaktfullUiChip),
      ),
    );
    await _settle(tester);
    expect(find.text('Showing 1 of ${WorkspaceData.tasks.length} tasks'),
        findsOneWidget);
    expect(find.text('Filter · 1'), findsOneWidget);
    expect(_card('Hero illustration for the home page'), findsNothing);
    expect(_card('Rewrite the pricing page copy'), findsOneWidget);
    await _dispose(tester);
  });

  testWidgets('the search lists recent tasks and finds a task by its id',
      (tester) async {
    await _pumpDemo(tester);
    await tester.tap(find.bySemanticsLabel('Search tasks and projects'));
    await _settle(tester);
    expect(find.text('Recent'), findsOneWidget);

    await tester.enterText(find.byType(EditableText).last, 'web-133');
    await _settle(tester);
    expect(find.text('Tasks'), findsOneWidget);
    await tester.tap(find.text('Track sign-ups per landing page').last);
    await _settle(tester);
    // The detail of the task is open.
    expect(find.text('Labels'), findsOneWidget);
    await _dispose(tester);
  });

  testWidgets('the search button opens the command menu, escape closes it',
      (tester) async {
    await _pumpDemo(tester);
    final button = find.bySemanticsLabel('Search tasks and projects');
    await tester.tap(button);
    await _settle(tester);
    expect(find.byType(ImpaktfullUiCommandMenuWindow), findsOneWidget);
    // The search field of the menu has the focus.
    expect(
      tester
          .widget<EditableText>(find.byType(EditableText).last)
          .focusNode
          .hasFocus,
      isTrue,
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _settle(tester);
    expect(find.byType(ImpaktfullUiCommandMenuWindow), findsNothing);

    // A second tap opens it again.
    await tester.tap(button);
    await _settle(tester);
    expect(find.byType(ImpaktfullUiCommandMenuWindow), findsOneWidget);
    await _dispose(tester);
  });

  testWidgets('the shortcut opens the same command menu as the button',
      (tester) async {
    await _pumpDemo(tester);
    await _pressSearchShortcut(tester);
    expect(find.byType(ImpaktfullUiCommandMenuWindow), findsOneWidget);
    expect(find.text('Recent'), findsOneWidget);

    await _pressSearchShortcut(tester);
    expect(find.byType(ImpaktfullUiCommandMenuWindow), findsNothing);
    await _dispose(tester);
  });

  testWidgets('the search of the bottom navigation opens the command menu',
      (tester) async {
    await _pumpDemo(tester, size: const Size(390, 780));
    await tester.tap(find.text('Search'));
    await _settle(tester);
    expect(find.byType(ImpaktfullUiCommandMenuWindow), findsOneWidget);

    await tester.enterText(find.byType(EditableText).last, 'spring');
    await _settle(tester);
    await tester.tap(find.text('Spring campaign').last);
    await _settle(tester);
    // A project of another team: the menu closed and says so.
    expect(find.byType(ImpaktfullUiCommandMenuWindow), findsNothing);
    expect(_notification('Spring campaign is private'), findsOneWidget);
    await _dispose(tester);
  });

  testWidgets('checking a subtask in the detail updates the card',
      (tester) async {
    await _pumpDemo(tester);
    const task = 'Hero illustration for the home page';
    Finder progress(String text) => find.descendant(
          of: find.ancestor(
            of: find.text(task),
            matching: find.byType(WorkspaceTaskCard),
          ),
          matching: find.text(text),
        );
    expect(progress('2/4'), findsOneWidget);
    await tester.tap(find.text(task));
    await _settle(tester);
    await tester.tap(find.text('Final artwork in light and dark'));
    await _settle(tester);
    expect(find.text('3 of 4'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await _settle(tester);
    expect(progress('3/4'), findsOneWidget);
    await _dispose(tester);
  });
}

/// ⌘K on Apple platforms, Ctrl+K elsewhere (the platform of a test).
Future<void> _pressSearchShortcut(WidgetTester tester) async {
  final shortcut = workspaceSearchShortcut();
  final modifier = shortcut.meta
      ? LogicalKeyboardKey.metaLeft
      : LogicalKeyboardKey.controlLeft;
  await tester.sendKeyDownEvent(modifier);
  await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
  await tester.sendKeyUpEvent(modifier);
  await _settle(tester);
}

/// A notification: it is shown in an overlay that the finders of the test
/// treat as offstage.
Finder _notification(String title) => find.text(title, skipOffstage: false);

/// The card of the task with [title] on the board.
Finder _card(String title) => find.ancestor(
      of: find.text(title),
      matching: find.byType(WorkspaceTaskCard),
    );

Future<void> _pumpDemo(
  WidgetTester tester, {
  Size size = const Size(1130, 740),
  Brightness brightness = Brightness.light,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ImpaktfullUiApp(
      title: 'Tandem',
      showDebugFlag: false,
      impaktfullUiTheme: brightness == Brightness.light
          ? ImpaktfullUiTheme.getDefault()
          : ImpaktfullUiTheme.getDefaultDark(),
      home: const ImpaktfullUiScreen(child: WorkspaceDemo()),
    ),
  );
  await _settle(tester);
}

/// Pumps without waiting for endless animations (a loading indicator).
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _dispose(WidgetTester tester) async {
  // The notifications live in a global controller: let the last one leave
  // while its overlay still exists, or the next test can not show one.
  SnackyController.instance.cancelAll();
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 10));
}

Future<void> _loadAppFonts() async {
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
