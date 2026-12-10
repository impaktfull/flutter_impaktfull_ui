import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../accessibility/_accessibility_test_helpers.dart';

void main() {
  final taps = <String>[];

  setUp(taps.clear);

  List<ImpaktfullUiBreadcrumbItem> items(List<String> titles) => [
        for (final title in titles)
          ImpaktfullUiBreadcrumbItem(
            title: title,
            onTap: () => taps.add(title),
          ),
      ];

  testWidgets('a tap on an item calls its onTap', (tester) async {
    await pumpAccessibilityApp(
      tester,
      Center(
        child: ImpaktfullUiBreadcrumbs(
          items: items(['Home', 'Settings', 'Profile']),
        ),
      ),
    );
    await tester.tap(find.text('Settings'));
    expect(taps, ['Settings']);
  });

  testWidgets('the last item is the current page: a tap does nothing',
      (tester) async {
    await pumpAccessibilityApp(
      tester,
      Center(
        child: ImpaktfullUiBreadcrumbs(
          items: items(['Home', 'Settings', 'Profile']),
        ),
      ),
    );
    await tester.tap(find.text('Profile'), warnIfMissed: false);
    expect(taps, isEmpty);
  });

  testWidgets('semantics: links, the current page and a label', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpAccessibilityApp(
      tester,
      Center(
        child: ImpaktfullUiBreadcrumbs(
          items: items(['Home', 'Settings', 'Profile']),
        ),
      ),
    );
    expect(find.semantics.byLabel('Breadcrumbs'), findsOneWidget);
    final home = find.semantics.byLabel('Home').evaluate().single;
    expect(home.flagsCollection.isLink, isTrue);
    final current = find.semantics.byLabel('Profile').evaluate().single;
    expect(current.value, 'Current page');
    expect(current.flagsCollection.isLink, isFalse);
    expect(current.getSemanticsData().hasAction(SemanticsAction.tap), isFalse);
    handle.dispose();
  });

  testWidgets('more items than maxItems collapse into a … that shows them',
      (tester) async {
    await pumpAccessibilityApp(
      tester,
      Center(
        child: ImpaktfullUiBreadcrumbs(
          maxItems: 3,
          items: items(['Home', 'Projects', 'Website', 'Pages', 'About']),
        ),
      ),
    );
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Projects'), findsNothing);
    expect(find.text('Website'), findsNothing);
    expect(find.text('Pages'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);

    await tester.tap(find.byTooltip('Show the full path'));
    await tester.pumpAndSettle();
    for (final title in ['Home', 'Projects', 'Website', 'Pages', 'About']) {
      expect(find.text(title), findsOneWidget);
    }
  });

  testWidgets('without maxItems nothing collapses', (tester) async {
    await pumpAccessibilityApp(
      tester,
      Center(
        child: ImpaktfullUiBreadcrumbs(
          items: items(['A', 'B', 'C', 'D', 'E', 'F']),
        ),
      ),
    );
    for (final title in ['A', 'B', 'C', 'D', 'E', 'F']) {
      expect(find.text(title), findsOneWidget);
    }
    expect(find.byTooltip('Show the full path'), findsNothing);
  });

  for (final key in [LogicalKeyboardKey.enter, LogicalKeyboardKey.space]) {
    testWidgets(
        'a link is focusable and activated with '
        '${key == LogicalKeyboardKey.enter ? 'enter' : 'space'}',
        (tester) async {
      await pumpAccessibilityApp(
        tester,
        Center(
          child: ImpaktfullUiBreadcrumbs(
            items: items(['Home', 'Settings', 'Profile']),
          ),
        ),
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
      expect(taps, ['Settings']);
    });
  }

  testWidgets(
      'right-to-left: the path starts on the right and the chevrons '
      'are mirrored', (tester) async {
    await pumpAccessibilityApp(
      tester,
      Center(
        child: ImpaktfullUiBreadcrumbs(
          items: items(['Home', 'Settings']),
        ),
      ),
      textDirection: TextDirection.rtl,
    );
    expect(
      tester.getCenter(find.text('Home')).dx,
      greaterThan(tester.getCenter(find.text('Settings')).dx),
    );
    final separator = tester.widget<ImpaktfullUiAssetWidget>(
      find.byWidgetPredicate((widget) =>
          widget is ImpaktfullUiAssetWidget &&
          widget.asset?.matchTextDirection == true),
    );
    expect(separator.asset?.matchTextDirection, isTrue);
  });
}
