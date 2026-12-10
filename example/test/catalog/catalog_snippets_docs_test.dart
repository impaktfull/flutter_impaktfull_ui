@TestOn('vm')
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui_example/src/catalog/catalog_snippets.dart';

/// The code example the catalog shows for a component is the first example
/// of the docs page of that component, so the catalog and the docs never
/// disagree.
void main() {
  test('every catalog snippet is the first example of its docs page', () {
    final firstExample = RegExp(r'```dart\n(.*?)```', dotAll: true);
    for (final entry in catalogSnippets.entries) {
      final page = File('../docs/components/${entry.key}.mdx');
      expect(page.existsSync(), isTrue, reason: '${page.path} does not exist');
      final example = firstExample.firstMatch(page.readAsStringSync());
      expect(example, isNotNull, reason: '${page.path} has no dart example');
      expect(
        entry.value.trim(),
        example!.group(1)!.trim(),
        reason: 'The snippet of ${entry.key} differs from the first example '
            'of ${page.path}: copy the example of the page.',
      );
    }
  });
}
