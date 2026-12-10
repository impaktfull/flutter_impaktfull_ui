import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui_example/src/catalog/catalog.dart';
import 'package:impaktfull_ui_example/src/catalog/catalog_detail_screen.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/knob.dart';

import '../util/test_app.dart';

/// Opens every component of the catalog on a desktop, and checks the code of
/// every playground.
void main() {
  setUpAll(loadAppFonts);

  test('every slug is unique', () {
    final slugs = Catalog.entries.map((entry) => entry.slug).toList();
    expect(slugs.toSet(), hasLength(slugs.length));
  });

  test('every component has something to show', () {
    for (final entry in Catalog.entries) {
      expect(
        entry.item != null || entry.playground != null || entry.preview != null,
        isTrue,
        reason: '${entry.title} has no variants, playground or preview',
      );
      expect(entry.description, isNotEmpty, reason: entry.title);
    }
  });

  test('every playground writes code with balanced brackets', () {
    for (final entry in Catalog.entries) {
      final playground = entry.playground?.call();
      if (playground == null) continue;
      final code = playground.code(KnobValues(playground.knobs));
      expect(code, contains(entry.title), reason: entry.title);
      for (final (open, close) in [('(', ')'), ('[', ']'), ('{', '}')]) {
        expect(
          open.allMatches(code).length,
          close.allMatches(code).length,
          reason: '$open$close in the code of ${entry.title}:\n$code',
        );
      }
    }
  });

  for (final entry in Catalog.entries) {
    // A test has no network: every network image fails to load. A component
    // shows its error state for that, an error reported for an image fails
    // the test.
    testWidgets('/catalog/${entry.slug}', (tester) async {
      await pumpApp(tester, route: '/catalog/${entry.slug}');
      expect(find.byType(CatalogDetailScreen), findsOneWidget);
      expect(find.text(entry.title), findsOneWidget);
      await disposeApp(tester);
    });
  }
}
