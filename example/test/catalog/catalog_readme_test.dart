@TestOn('vm')
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui_example/src/catalog/catalog.dart';

/// Every component of the "Component List" of the README is in the catalog.
void main() {
  test('every component of the README is in the catalog', () {
    final readme = File('../README.md').readAsStringSync();
    final start = readme.indexOf('### Component List');
    expect(start, isNot(-1), reason: 'No "### Component List" in the README');
    // The list sits in a collapsed block of the README.
    final end = readme.indexOf('</details>', start);
    expect(end, isNot(-1), reason: 'No </details> after the component list');
    final components = [
      for (final line in readme.substring(start, end).split('\n'))
        if (line.startsWith('- ImpaktfullUi')) line.substring(2).trim(),
    ];
    expect(components, isNotEmpty);

    final titles = {for (final entry in Catalog.entries) entry.title};
    final missing = components.where((name) => !titles.contains(name));
    expect(missing, isEmpty, reason: 'Add them to catalog_entries.dart');
  });

  test('every component of the README links to its docs', () {
    for (final entry in Catalog.entries) {
      final docSlug = entry.docSlug;
      if (docSlug == null) continue;
      expect(
        File('../docs/components/$docSlug.mdx').existsSync(),
        isTrue,
        reason: '${entry.title} links to a page that does not exist',
      );
    }
  });
}
