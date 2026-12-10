import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_builder_controller.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_recipe.dart';
import 'package:impaktfull_ui_example/src/theme_gallery/curated_theme.dart';
import 'package:material_ui/material_ui.dart';

/// A theme is shared as `/theme-builder?theme=<base64url of its JSON>`: the
/// JSON leaves out the defaults, the link has no padding, and whatever is not
/// understood falls back to the default instead of failing.
void main() {
  final tide = ThemeRecipe(
    accent: const Color(0xFF0EA5E9),
    palette: ThemePalette.slate,
    look: ThemeLook.crisp,
  );

  group('JSON', () {
    test('only what differs from the defaults, versioned', () {
      expect(ThemeRecipe.defaults.toJson(), {'v': 1});
      expect(tide.toJson(), {
        'v': 1,
        'accent': '0ea5e9',
        'palette': 'slate',
        'look': 'crisp',
      });
      expect(
        ThemeRecipe(
          base: ThemeBase.shadcn,
          radius: 14.5,
          font: ThemeFont.geistMono,
          appearance: ThemeAppearance.dark,
        ).toJson(),
        {
          'v': 1,
          'base': 'shadcn',
          'radius': 14.5,
          'font': 'geistMono',
          'appearance': 'dark',
        },
      );
    });

    test('every curated theme survives a round trip', () {
      for (final theme in CuratedTheme.all) {
        final json = jsonDecode(jsonEncode(theme.recipe.toJson()));
        expect(ThemeRecipe.fromJson(json), theme.recipe, reason: theme.name);
        expect(
          ThemeRecipe.tryParse(theme.recipe.toPrettyJson()),
          theme.recipe,
          reason: theme.name,
        );
      }
    });

    test('unknown keys, values and types fall back to the defaults', () {
      expect(
        ThemeRecipe.fromJson({
          'v': 99,
          'base': 'material',
          'accent': 'not a colour',
          'radius': 'round',
          'font': 3,
          'appearance': null,
          'palette': 'neon',
          'look': ['soft'],
          'sparkles': true,
        }),
        ThemeRecipe.defaults,
      );
      // A later version is read as far as it is understood.
      expect(
        ThemeRecipe.fromJson({'v': 2, 'palette': 'sand', 'gradient': 'x'}),
        ThemeRecipe(palette: ThemePalette.sand),
      );
      expect(ThemeRecipe.fromJson('slate'), ThemeRecipe.defaults);
      expect(ThemeRecipe.fromJson(null), ThemeRecipe.defaults);
      expect(ThemeRecipe.fromJson([1, 2]), ThemeRecipe.defaults);
    });

    test('a radius is a number between 0 and 32', () {
      expect(ThemeRecipe.fromJson({'radius': 99}).resolvedRadius, 32);
      expect(ThemeRecipe.fromJson({'radius': -4}).resolvedRadius, 0);
      expect(ThemeRecipe.fromJson({'radius': '12'}).resolvedRadius, 12);
      expect(ThemeRecipe.fromJson({'radius': double.nan}).radius, isNull);
      expect(ThemeRecipe.fromJson({'radius': double.infinity}).radius, isNull);
    });

    test('an accent is 6 hex digits, with or without #', () {
      expect(
        ThemeRecipe.fromJson({'accent': '#E11D48'}).accent,
        const Color(0xFFE11D48),
      );
      expect(ThemeRecipe.fromJson({'accent': 'e11d4'}).accent, isNull);
      expect(ThemeRecipe.fromJson({'accent': 'ffe11d48'}).accent, isNull);
      expect(ThemeRecipe.fromJson({'accent': 0xFFE11D48}).accent, isNull);
    });
  });

  group('link', () {
    test('base64url of the JSON, without padding', () {
      final link = tide.toLink();
      expect(link, matches(RegExp(r'^[A-Za-z0-9_-]+$')));
      expect(link, isNot(contains('=')));
      final padded = link.padRight((link.length + 3) ~/ 4 * 4, '=');
      expect(
        jsonDecode(utf8.decode(base64Url.decode(padded))),
        tide.toJson(),
      );
      expect(ThemeRecipe.defaults.toLink(), 'eyJ2IjoxfQ');
    });

    test('every curated theme survives the link', () {
      for (final theme in CuratedTheme.all) {
        final recipe = theme.recipe;
        expect(ThemeRecipe.fromLink(recipe.toLink()), recipe,
            reason: theme.name);
        expect(ThemeRecipe.fromQuery(recipe.toQuery()), recipe,
            reason: theme.name);
        final uri = Uri.parse(recipe.route);
        expect(uri.path, '/theme-builder');
        expect(ThemeRecipe.fromQuery(uri.queryParameters), recipe,
            reason: theme.name);
      }
    });

    test('the default theme has no query', () {
      expect(ThemeRecipe.defaults.toQuery(), isEmpty);
      expect(ThemeRecipe.defaults.route, '/theme-builder');
    });

    test('a link with padding or the standard alphabet is read too', () {
      final json = utf8.encode(jsonEncode(tide.toJson()));
      expect(ThemeRecipe.fromLink(base64Url.encode(json)), tide);
      expect(ThemeRecipe.fromLink(base64.encode(json)), tide);
    });

    test('an invalid link is no recipe, and the query falls back', () {
      for (final value in [
        '',
        '!!!',
        'a',
        'bm90IGpzb24', // "not json"
        'WzEsMl0', // [1,2]
        'eyJ2Ijox', // {"v":1 (cut off)
        '_-_-_-_-',
      ]) {
        expect(ThemeRecipe.fromLink(value), isNull, reason: value);
        expect(
          ThemeRecipe.fromQuery({'theme': value}),
          ThemeRecipe.defaults,
          reason: value,
        );
      }
      // The readable parameters next to a broken link still count.
      expect(
        ThemeRecipe.fromQuery({'theme': '!!!', 'accent': '0ea5e9'}),
        ThemeRecipe(accent: const Color(0xFF0EA5E9)),
      );
    });

    test('the readable parameters of the earlier links keep working', () {
      expect(
        ThemeRecipe.fromQuery({
          'base': 'shadcn',
          'accent': 'e11d48',
          'radius': '20',
          'font': 'geist',
          'appearance': 'dark',
        }),
        ThemeRecipe(
          base: ThemeBase.shadcn,
          accent: const Color(0xFFE11D48),
          radius: 20,
          font: ThemeFont.geist,
          appearance: ThemeAppearance.dark,
        ),
      );
      expect(
        ThemeRecipe.fromQuery({'palette': 'stone', 'look': 'soft'}),
        ThemeRecipe(palette: ThemePalette.stone, look: ThemeLook.soft),
      );
      expect(
        ThemeRecipe.fromQuery({
          'base': 'bootstrap',
          'accent': 'red',
          'radius': 'NaN',
          'font': 'comic',
          'appearance': 'sepia',
        }),
        ThemeRecipe.defaults,
      );
    });

    test('pasted text: JSON, a link or the value of the parameter', () {
      final url = ThemeBuilderController.shareUrl(tide);
      expect(
        url,
        'https://example.impaktfull-ui.opensource.impaktfull.com/#'
        '/theme-builder?theme=${tide.toLink()}',
      );
      expect(ThemeRecipe.tryParse(url), tide);
      expect(ThemeRecipe.tryParse('  ${tide.toLink()}\n'), tide);
      expect(ThemeRecipe.tryParse(jsonEncode(tide.toJson())), tide);
      expect(ThemeRecipe.tryParse(tide.toPrettyJson()), tide);
      expect(ThemeRecipe.tryParse(''), isNull);
      expect(ThemeRecipe.tryParse('{"v":1,'), isNull);
      expect(ThemeRecipe.tryParse('[1, 2]'), isNull);
      expect(ThemeRecipe.tryParse('hello world'), isNull);
      expect(ThemeRecipe.tryParse('https://example.com/?theme=%%%'), isNull);
    });
  });
}
