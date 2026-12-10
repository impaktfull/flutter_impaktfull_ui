@TestOn('vm')
library;

// The agent skill for apps built with impaktfull_ui (`skills/impaktfull_ui`)
// is checked here, so it can not fall behind the README: every component of
// the "Component List" has an entry in `references/components.md`, every
// building block an entry in `references/building-blocks.md`, and every link
// of `SKILL.md` to a reference points to a file that exists.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const _skillDirectory = 'skills/impaktfull_ui';

/// The top-level entries (`- ImpaktfullUiX`, not the indented sub-items) of
/// the README list under [heading].
List<String> _readmeList(String readme, String heading, String prefix) {
  final start = readme.indexOf(heading);
  expect(start, isNot(-1), reason: 'README.md has no "$heading" heading');
  final end = readme.indexOf('\n#', start + heading.length);
  return readme
      .substring(start, end == -1 ? readme.length : end)
      .split('\n')
      .where((line) => line.startsWith('- $prefix'))
      .map((line) => line.substring('- '.length).trim())
      .toList();
}

/// The `## Name` headings of a markdown file, outside fenced code blocks.
Set<String> _headings(String markdown) =>
    RegExp(r'^## (\w+)\s*$', multiLine: true)
        .allMatches(markdown.replaceAll(RegExp(r'```[\s\S]*?```'), ''))
        .map((match) => match.group(1)!)
        .toSet();

void main() {
  final readme = File('README.md').readAsStringSync();

  test('SKILL.md has a name and a description', () {
    final skill = File('$_skillDirectory/SKILL.md').readAsStringSync();
    final frontMatter = RegExp(r'^---\n([\s\S]*?)\n---\n').firstMatch(skill);
    expect(frontMatter, isNotNull, reason: 'add a YAML front matter block');
    expect(frontMatter!.group(1), contains('name: impaktfull_ui'));
    expect(frontMatter.group(1), contains('description: '));
  });

  test('SKILL.md links to references that exist', () {
    final skill = File('$_skillDirectory/SKILL.md').readAsStringSync();
    final links = RegExp(r'\]\((references/[^)\s]+)\)')
        .allMatches(skill)
        .map((match) => match.group(1)!)
        .toSet();
    expect(links, isNotEmpty);
    final missing =
        links.where((link) => !File('$_skillDirectory/$link').existsSync());
    expect(missing, isEmpty);
  });

  test('every component of the README has an entry in components.md', () {
    final components =
        _readmeList(readme, '### Component List', 'ImpaktfullUi');
    expect(components, isNotEmpty);
    final headings = _headings(
      File('$_skillDirectory/references/components.md').readAsStringSync(),
    );
    final missing = components.where((name) => !headings.contains(name));
    expect(missing, isEmpty,
        reason: 'add a "## <Component>" entry with its parameters and a '
            'snippet to $_skillDirectory/references/components.md');
    final unknown = headings.where((name) => !components.contains(name));
    expect(unknown, isEmpty,
        reason: 'components.md has an entry for a component that the README '
            'does not list');
  });

  test('every building block of the README has an entry in building-blocks.md',
      () {
    final buildingBlocks =
        _readmeList(readme, '### Building Blocks', 'ImpaktfullUiBB');
    expect(buildingBlocks, isNotEmpty);
    final headings = _headings(
      File('$_skillDirectory/references/building-blocks.md').readAsStringSync(),
    );
    final missing = buildingBlocks.where((name) => !headings.contains(name));
    expect(missing, isEmpty,
        reason: 'add a "## <BuildingBlock>" entry to '
            '$_skillDirectory/references/building-blocks.md');
  });
}
