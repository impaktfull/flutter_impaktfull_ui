@TestOn('vm')
library;

// The documentation on docs.page (`docs.json` and `docs/`) is checked here, so
// it can not fall behind the package: every component and building block of
// the README has a page, every page is in the sidebar, every link and image
// (of the pages and of the README) points to something that exists, and every
// page is valid MDX.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const _rawGitHubPrefix =
    'https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/';

/// Pages of a component without anything to show on its own (a route, a
/// style of the status bar, a gesture): they have no screenshot.
const _pagesWithoutScreenshot = {
  'adaptive-page-route',
  'adaptive-safe-area',
  'desktop-page-route',
  'morse-code-touch-feedback',
  'status-bar',
  'touch-feedback-sequence',
};

/// The MDX components a page may use, see https://docs.page.
const _allowedTags = {'Info', 'Warning'};

/// `ImpaktfullUiCheckboxListItem` → `checkbox-list-item`
String _kebab(String name) => name
    .replaceAllMapped(
        RegExp(r'(?<=[a-z0-9])([A-Z])'), (match) => '-${match.group(1)}')
    .toLowerCase();

/// `/components/button` → `docs/components/button.mdx`, `/` → `docs/index.mdx`
File? _pageFile(String href) {
  final path = href.split('#').first;
  final trimmed = path == '/' ? '' : path;
  for (final candidate in [
    'docs$trimmed.mdx',
    'docs$trimmed/index.mdx',
  ]) {
    final file = File(candidate);
    if (file.existsSync()) return file;
  }
  return null;
}

/// The top-level entries of the README list under [heading], without
/// [prefix]. The list ends at the next heading.
List<String> _readmeList(String readme, String heading, String prefix) {
  final start = readme.indexOf(heading);
  expect(start, isNot(-1), reason: 'README.md has no "$heading" heading');
  final end = readme.indexOf('\n#', start + heading.length);
  return readme
      .substring(start, end == -1 ? readme.length : end)
      .split('\n')
      .where((line) => line.startsWith('- $prefix'))
      .map((line) => line.substring('- $prefix'.length).trim())
      .toList();
}

/// The text of [page] outside fenced code blocks and inline code.
String _prose(String page) {
  final withoutBlocks = page.replaceAll(RegExp(r'```[\s\S]*?```'), '');
  return withoutBlocks.replaceAll(RegExp(r'`[^`\n]*`'), '');
}

void main() {
  final docsJson =
      jsonDecode(File('docs.json').readAsStringSync()) as Map<String, dynamic>;
  final sidebarHrefs = [
    for (final group in docsJson['sidebar'] as List<dynamic>)
      for (final page in (group as Map<String, dynamic>)['pages'] as List)
        (page as Map<String, dynamic>)['href'] as String,
  ];
  final internalHrefs =
      sidebarHrefs.where((href) => href.startsWith('/')).toSet();
  final pages = Directory('docs')
      .listSync(recursive: true)
      .whereType<File>()
      .where((file) => file.path.endsWith('.mdx'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));
  final readme = File('README.md').readAsStringSync();

  test('every page of the sidebar exists', () {
    final missing = internalHrefs.where((href) => _pageFile(href) == null);
    expect(missing, isEmpty,
        reason: 'docs.json links to pages that do not exist in docs/');
  });

  test('every page is in the sidebar', () {
    final linked = internalHrefs.map((href) => _pageFile(href)?.path).toSet();
    final orphans =
        pages.map((page) => page.path).where((path) => !linked.contains(path));
    expect(orphans, isEmpty,
        reason: 'add these pages to the sidebar in docs.json');
  });

  // docs.page shows the tabs as a bar at the top and the sidebar of the
  // selected tab only: a group without a tab would be shown on none.
  test('every group of the sidebar is in a tab', () {
    final tabs = {
      for (final tab in docsJson['tabs'] as List<dynamic>)
        (tab as Map<String, dynamic>)['id'] as String: tab['href'] as String,
    };
    final groups =
        (docsJson['sidebar'] as List<dynamic>).cast<Map<String, dynamic>>();
    final withoutTab = groups
        .where((group) => !tabs.containsKey(group['tab']))
        .map((group) => group['group']);
    expect(withoutTab, isEmpty,
        reason: 'give these groups a "tab" of docs.json: ${tabs.keys}');
    for (final MapEntry(key: id, value: href) in tabs.entries) {
      final hrefsOfTab = [
        for (final group in groups.where((group) => group['tab'] == id))
          for (final page
              in (group['pages'] as List).cast<Map<String, dynamic>>())
            page['href'],
      ];
      expect(hrefsOfTab, contains(href),
          reason: 'the tab "$id" opens $href, a page in one of its groups');
    }
  });

  // The first page of the Components and the Building blocks tab lists every
  // page of its tab.
  for (final (tab, overview) in [
    ('components', '/components'),
    ('building-blocks', '/building-blocks'),
  ]) {
    test('$overview links to every page of its tab', () {
      final content = _pageFile(overview)!.readAsStringSync();
      final missing = [
        for (final group in (docsJson['sidebar'] as List<dynamic>)
            .cast<Map<String, dynamic>>()
            .where((group) => group['tab'] == tab))
          for (final page
              in (group['pages'] as List).cast<Map<String, dynamic>>())
            if (page['href'] != overview &&
                !content.contains('](${page['href']})'))
              page['href'],
      ];
      expect(missing, isEmpty,
          reason: 'add a row for these pages to ${_pageFile(overview)!.path}');
    });
  }

  test('every component of the README has a page', () {
    final components =
        _readmeList(readme, '### Component List', 'ImpaktfullUi');
    expect(components, isNotEmpty);
    final missing = components
        .map((name) => '/components/${_kebab(name)}')
        .where((href) => !internalHrefs.contains(href));
    expect(missing, isEmpty,
        reason: 'write docs/components/<name>.mdx and add it to docs.json');
  });

  test('every building block of the README has a page', () {
    final buildingBlocks =
        _readmeList(readme, '### Building Blocks', 'ImpaktfullUiBB');
    expect(buildingBlocks, isNotEmpty);
    final missing = buildingBlocks
        .map((name) => '/building-blocks/${_kebab(name)}')
        .where((href) => !internalHrefs.contains(href));
    expect(missing, isEmpty,
        reason: 'write docs/building-blocks/<name>.mdx and add it to '
            'docs.json');
  });

  test('the README counts its components and building blocks right', () {
    final components =
        _readmeList(readme, '### Component List', 'ImpaktfullUi');
    final buildingBlocks =
        _readmeList(readme, '### Building Blocks', 'ImpaktfullUiBB');
    expect(readme, contains('All ${components.length} components'),
        reason: 'update the <summary> of the component list');
    expect(readme, contains('All ${buildingBlocks.length} building blocks'),
        reason: 'update the <summary> of the building block list');
  });

  test('the README shows files of the repository that exist', () {
    final missing = RegExp(RegExp.escape(_rawGitHubPrefix) + r'([^)\s]+)')
        .allMatches(readme)
        .map((match) => match.group(1)!)
        .where((path) => !File(path).existsSync());
    expect(missing, isEmpty,
        reason: 'the README shows images by their URL on main: run '
            'tool/readme/build_readme_images.sh after a renamed screenshot');
  });

  test('every component and building block page shows its screenshot', () {
    final missing = <String>[];
    for (final page in pages) {
      final directory = page.parent.path.split('/').last;
      if (directory != 'components' && directory != 'building-blocks') {
        continue;
      }
      final slug = page.uri.pathSegments.last.replaceAll('.mdx', '');
      if (slug == 'index' || _pagesWithoutScreenshot.contains(slug)) continue;
      final screenshot = '${_rawGitHubPrefix}docs/assets/screenshots/$slug.png';
      if (!page.readAsStringSync().contains(screenshot)) missing.add(page.path);
    }
    expect(missing, isEmpty,
        reason: 'add a docsScreenshot to test/src/docs/screenshots/ and show '
            'it on the page');
  });

  test('every screenshot is shown on a page', () {
    final directory = Directory('docs/assets/screenshots');
    if (!directory.existsSync()) return;
    final allPages = pages.map((page) => page.readAsStringSync()).join();
    final unused = directory
        .listSync()
        .whereType<File>()
        .map((file) => file.uri.pathSegments.last)
        .where((name) => !allPages.contains('docs/assets/screenshots/$name'));
    expect(unused, isEmpty,
        reason: 'remove the docsScreenshot of a page that no longer exists');
  });

  test('every docs screenshot scene says where its image is used', () {
    // The README images are cut from the screenshots named in this script.
    final readmeScript =
        File('tool/readme/build_readme_images.sh').readAsStringSync();
    final scene = RegExp(
      r"((?:  +// .*\n)*)  +docsScreenshot\(\n +'([a-z0-9-]+)'",
    );
    final group = RegExp(
      r"((?:  +// .*\n)*)  +group\('([a-z0-9-]+)', \(\) \{",
    );
    final files = Directory('test/src/docs/screenshots')
        .listSync()
        .whereType<File>()
        .where((file) => file.path.endsWith('_golden_test.dart'));
    final problems = <String>[];
    var scenes = 0;
    for (final file in files) {
      final source = file.readAsStringSync();
      final comments = {
        for (final match in group.allMatches(source))
          match.group(2)!: match.group(1)!,
        for (final match in scene.allMatches(source))
          if (match.group(1)!.isNotEmpty) match.group(2)!: match.group(1)!,
      };
      for (final match in scene.allMatches(source)) {
        scenes++;
        final name = match.group(2)!;
        final comment = comments[name] ?? '';
        final docs = RegExp(r'// Docs: (\S+)').firstMatch(comment)?.group(1);
        if (docs == null) {
          problems.add('$name: no "// Docs: <page>" comment');
        } else if (!File(docs).existsSync() ||
            !File(docs)
                .readAsStringSync()
                .contains('docs/assets/screenshots/$name.png')) {
          problems.add('$name: $docs does not show its screenshot');
        }
        final inReadme = RegExp('[\\s"(]$name:').hasMatch(readmeScript);
        if (inReadme != comment.contains('// README:')) {
          problems.add(inReadme
              ? '$name: a README image is made from it, add "// README: ..."'
              : '$name: no README image is made from it, remove "// README:"');
        }
      }
    }
    expect(scenes, greaterThan(100));
    expect(problems, isEmpty);
  });

  for (final page in pages) {
    group(page.path, () {
      final content = page.readAsStringSync();

      test('has a title and a description', () {
        final frontMatter = RegExp(r'^---\n([\s\S]*?)\n---\n').firstMatch(
          content,
        );
        expect(frontMatter, isNotNull, reason: 'add a front matter block');
        expect(frontMatter!.group(1), contains('title: '));
        expect(frontMatter.group(1), contains('description: '));
      });

      test('links to pages that exist', () {
        final broken = RegExp(r'\]\((/[^)\s]*)\)')
            .allMatches(_prose(content))
            .map((match) => match.group(1)!)
            .where((href) => _pageFile(href) == null);
        expect(broken, isEmpty);
      });

      test('shows files of the repository that exist', () {
        final missing = RegExp(RegExp.escape(_rawGitHubPrefix) + r'([^)\s]+)')
            .allMatches(content)
            .map((match) => match.group(1)!)
            .where((path) => !File(path).existsSync());
        expect(missing, isEmpty,
            reason: 'a renamed golden or file breaks the image on docs.page');
      });

      test('is valid MDX', () {
        final prose = _prose(content);
        final tags = RegExp(r'</?([A-Za-z][\w.]*)')
            .allMatches(prose)
            .map((match) => match.group(1)!)
            .where((tag) => !_allowedTags.contains(tag));
        expect(tags, isEmpty,
            reason: 'MDX reads `<` as a component: put generic types in '
                'backticks, `List<T>`');
        expect(prose, isNot(contains('{')),
            reason: 'MDX reads `{` as an expression: put it in backticks');
        expect(prose, isNot(contains('<!--')),
            reason: 'MDX has no HTML comments');
      });
    });
  }
}
