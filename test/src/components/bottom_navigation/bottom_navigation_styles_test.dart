import 'dart:ui' show ImageFilter;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../../util/screen_size_util.dart';
import '../_layout_test_helpers.dart';

List<Widget> _items({int count = 4}) => [
      for (var i = 0; i < count; i++)
        ImpaktfullUiBottomNavigationItem(
          asset: testAsset,
          title: 'Item $i',
          isSelected: i == 0,
          onTap: () {},
        ),
    ];

Widget _atBottom(Widget bar) =>
    Align(alignment: Alignment.bottomCenter, child: bar);

/// The floating bar of the default theme, the theme of `pumpLayoutApp`.
final _floatingTheme = ImpaktfullUiFloatingBottomNavigationTheme.fromTheme(
  ImpaktfullUiTheme.getDefault(),
);

bool _isFloating(WidgetTester tester) =>
    find.byType(BackdropFilter).evaluate().isNotEmpty;

Future<void> _pumpWithBarTheme(
  WidgetTester tester,
  ImpaktfullUiBottomNavigationTheme Function(ImpaktfullUiTheme theme) build,
  Widget widget,
) async {
  final base = ImpaktfullUiTheme.getDefault();
  setScreenSize(tester, smallScreenSize);
  await tester.pumpWidget(ImpaktfullUiApp(
    showDebugFlag: false,
    title: 'impaktfull app',
    impaktfullUiTheme: base.copyWith(
      components: base.components.copyWith(bottomNavigation: build(base)),
    ),
    home: Material(child: widget),
  ));
  await tester.pumpAndSettle();
}

void main() {
  group('style', () {
    test('the default theme is the classic bar', () {
      for (final theme in [
        ImpaktfullUiTheme.getDefault(),
        ImpaktfullUiTheme.getDefaultDark(),
      ]) {
        expect(
          theme.components.bottomNavigation.runtimeType,
          ImpaktfullUiBottomNavigationTheme,
        );
      }
    });

    testWidgets('classic is the default: fixed, edge to edge, no glass',
        (tester) async {
      await pumpLayoutApp(
        tester,
        _atBottom(ImpaktfullUiBottomNavigation(items: _items())),
      );
      expect(_isFloating(tester), isFalse);
      final rect = tester.getRect(find.byType(ImpaktfullUiBottomNavigation));
      expect(rect.left, 0);
      expect(rect.right, smallScreenSize.width);
      expect(rect.bottom, smallScreenSize.height);
    });

    testWidgets('floating is a capsule with a margin and a blur',
        (tester) async {
      await pumpLayoutApp(
        tester,
        _atBottom(ImpaktfullUiBottomNavigation(
          theme: _floatingTheme,
          items: _items(),
        )),
      );
      expect(_isFloating(tester), isTrue);
      final filter =
          tester.widget<BackdropFilter>(find.byType(BackdropFilter)).filter;
      expect(filter, ImageFilter.blur(sigmaX: 20, sigmaY: 20));
      // 8 above, the capsule of 64 and 12 below.
      expect(
        tester.getSize(find.byType(ImpaktfullUiBottomNavigation)).height,
        84,
      );
      final capsule = tester.getRect(find.byType(BackdropFilter));
      expect(capsule.left, 16);
      expect(capsule.right, smallScreenSize.width - 16);
      expect(capsule.height, 64);
    });

    testWidgets('a floating bar keeps clear of the home indicator',
        (tester) async {
      await pumpLayoutApp(
        tester,
        _atBottom(MediaQuery(
          data: const MediaQueryData(
            size: smallScreenSize,
            padding: EdgeInsets.only(bottom: 34),
          ),
          child: ImpaktfullUiBottomNavigation(
            theme: _floatingTheme,
            items: _items(),
          ),
        )),
      );
      expect(
        tester.getSize(find.byType(ImpaktfullUiBottomNavigation)).height,
        8 + 64 + 34,
      );
    });

    testWidgets('a floating theme in the app makes every bar float',
        (tester) async {
      await _pumpWithBarTheme(
        tester,
        ImpaktfullUiFloatingBottomNavigationTheme.fromTheme,
        _atBottom(ImpaktfullUiBottomNavigation(items: _items())),
      );
      expect(_isFloating(tester), isTrue);
    });

    testWidgets('the theme of the widget wins over the app theme',
        (tester) async {
      await _pumpWithBarTheme(
        tester,
        ImpaktfullUiFloatingBottomNavigationTheme.fromTheme,
        _atBottom(ImpaktfullUiBottomNavigation(
          theme: ImpaktfullUiTheme.getDefault().components.bottomNavigation,
          items: _items(),
        )),
      );
      expect(_isFloating(tester), isFalse);
    });
  });

  group('adaptive', () {
    /// Pumps a bar with the adaptive theme of [context], on a device of
    /// [device], with the Material theme of the app targeting [target] when
    /// given.
    Future<ImpaktfullUiBottomNavigationTheme> pumpAdaptive(
      WidgetTester tester, {
      required TargetPlatform device,
      TargetPlatform? target,
      ImpaktfullUiBottomNavigationTheme? classic,
      ImpaktfullUiFloatingBottomNavigationTheme? floating,
      Set<TargetPlatform> floatingPlatforms = const {TargetPlatform.iOS},
    }) async {
      late ImpaktfullUiBottomNavigationTheme resolved;
      debugDefaultTargetPlatformOverride = device;
      try {
        final bar = Builder(builder: (context) {
          resolved = ImpaktfullUiBottomNavigationTheme.adaptive(
            context,
            classic: classic,
            floating: floating,
            floatingPlatforms: floatingPlatforms,
          );
          return ImpaktfullUiBottomNavigation(theme: resolved, items: _items());
        });
        final Widget child = target == null
            ? bar
            : Builder(
                builder: (context) => Theme(
                  data: Theme.of(context).copyWith(platform: target),
                  child: bar,
                ),
              );
        await pumpLayoutApp(tester, _atBottom(child));
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
      return resolved;
    }

    testWidgets('an iOS device floats', (tester) async {
      final theme = await pumpAdaptive(tester, device: TargetPlatform.iOS);
      expect(theme, isA<ImpaktfullUiFloatingBottomNavigationTheme>());
      expect(_isFloating(tester), isTrue);
    });

    for (final device in [
      TargetPlatform.android,
      TargetPlatform.macOS,
      TargetPlatform.windows,
      TargetPlatform.linux,
      TargetPlatform.fuchsia,
    ]) {
      testWidgets('a ${device.name} device is classic', (tester) async {
        final theme = await pumpAdaptive(tester, device: device);
        expect(theme.runtimeType, ImpaktfullUiBottomNavigationTheme);
        expect(_isFloating(tester), isFalse);
      });
    }

    testWidgets('an iOS target platform floats on an Android device',
        (tester) async {
      await pumpAdaptive(
        tester,
        device: TargetPlatform.android,
        target: TargetPlatform.iOS,
      );
      expect(_isFloating(tester), isTrue);
    });

    testWidgets('an Android target platform on an iOS device is classic',
        (tester) async {
      await pumpAdaptive(
        tester,
        device: TargetPlatform.iOS,
        target: TargetPlatform.android,
      );
      expect(_isFloating(tester), isFalse);
    });

    testWidgets('the themes of the caller are used', (tester) async {
      final classic = ImpaktfullUiTheme.getDefault()
          .components
          .bottomNavigation
          .copyWith(
            dimens: const ImpaktfullUiBottomNavigationDimensTheme(height: 90),
          );
      final floating = _floatingTheme.copyWith(
        floatingDimens: _floatingTheme.floatingDimens.copyWith(height: 70),
      );
      expect(
        await pumpAdaptive(
          tester,
          device: TargetPlatform.iOS,
          classic: classic,
          floating: floating,
        ),
        same(floating),
      );
      expect(
        await pumpAdaptive(
          tester,
          device: TargetPlatform.android,
          classic: classic,
          floating: floating,
        ),
        same(classic),
      );
    });

    testWidgets('a custom set of floating platforms', (tester) async {
      const platforms = {TargetPlatform.android, TargetPlatform.macOS};
      for (final (device, floats) in [
        (TargetPlatform.android, true),
        (TargetPlatform.macOS, true),
        (TargetPlatform.iOS, false),
      ]) {
        final theme = await pumpAdaptive(
          tester,
          device: device,
          floatingPlatforms: platforms,
        );
        expect(
          theme is ImpaktfullUiFloatingBottomNavigationTheme,
          floats,
          reason: '$device',
        );
      }
    });

    testWidgets(
        'an app with a floating theme gives its classic tokens on '
        'a classic platform', (tester) async {
      late ImpaktfullUiBottomNavigationTheme resolved;
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      try {
        await _pumpWithBarTheme(
          tester,
          ImpaktfullUiFloatingBottomNavigationTheme.fromTheme,
          Builder(builder: (context) {
            resolved = ImpaktfullUiBottomNavigationTheme.adaptive(context);
            return const SizedBox();
          }),
        );
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
      expect(resolved.runtimeType, ImpaktfullUiBottomNavigationTheme);
      expect(resolved.colors, _floatingTheme.colors);
    });
  });

  group('action', () {
    Finder action() => find.bySemanticsLabel('Add');

    testWidgets('there is no action button without onActionTapped',
        (tester) async {
      await pumpLayoutApp(
        tester,
        _atBottom(ImpaktfullUiBottomNavigation(items: _items())),
      );
      expect(action(), findsNothing);
    });

    testWidgets('the action button calls onActionTapped', (tester) async {
      var taps = 0;
      await pumpLayoutApp(
        tester,
        _atBottom(ImpaktfullUiBottomNavigation(
          onActionTapped: () => taps++,
          items: _items(),
        )),
      );
      await tester.tap(action());
      expect(taps, 1);
    });

    testWidgets('a classic bar puts the action in the middle by default',
        (tester) async {
      await pumpLayoutApp(
        tester,
        _atBottom(ImpaktfullUiBottomNavigation(
          onActionTapped: () {},
          items: _items(),
        )),
      );
      final x = tester.getCenter(action()).dx;
      expect(x, greaterThan(tester.getCenter(find.text('Item 1')).dx));
      expect(x, lessThan(tester.getCenter(find.text('Item 2')).dx));
      // Five equal slots: the action is the middle one.
      expect(x, smallScreenSize.width / 2);
    });

    testWidgets('a classic bar puts the action at the start or the end',
        (tester) async {
      for (final (position, before, after) in [
        (ImpaktfullUiBottomNavigationActionPosition.start, null, 'Item 0'),
        (ImpaktfullUiBottomNavigationActionPosition.end, 'Item 3', null),
      ]) {
        await pumpLayoutApp(
          tester,
          _atBottom(ImpaktfullUiBottomNavigation(
            onActionTapped: () {},
            actionPosition: position,
            items: _items(),
          )),
        );
        final x = tester.getCenter(action()).dx;
        if (before != null) {
          expect(x, greaterThan(tester.getCenter(find.text(before)).dx));
        }
        if (after != null) {
          expect(x, lessThan(tester.getCenter(find.text(after)).dx));
        }
      }
    });

    testWidgets('a floating bar puts the action beside the capsule',
        (tester) async {
      await pumpLayoutApp(
        tester,
        _atBottom(ImpaktfullUiBottomNavigation(
          theme: _floatingTheme,
          onActionTapped: () {},
          items: _items(),
        )),
      );
      final capsule = tester.getRect(find.byType(BackdropFilter));
      final button = tester.getRect(action());
      expect(button.size, const Size(64, 64));
      expect(button.left, capsule.right + 10);
      expect(button.right, smallScreenSize.width - 16);
    });

    testWidgets('start follows the reading direction', (tester) async {
      for (final (direction, actionIsLeft) in [
        (TextDirection.ltr, true),
        (TextDirection.rtl, false),
      ]) {
        await pumpLayoutApp(
          tester,
          Directionality(
            textDirection: direction,
            child: _atBottom(ImpaktfullUiBottomNavigation(
              theme: _floatingTheme,
              onActionTapped: () {},
              actionPosition: ImpaktfullUiBottomNavigationActionPosition.start,
              items: _items(),
            )),
          ),
        );
        final capsule = tester.getRect(find.byType(BackdropFilter));
        final button = tester.getRect(action());
        expect(button.right < capsule.left, actionIsLeft, reason: '$direction');
      }
    });

    testWidgets('the action button is a button with a custom label',
        (tester) async {
      final handle = tester.ensureSemantics();
      await pumpLayoutApp(
        tester,
        _atBottom(ImpaktfullUiBottomNavigation(
          onActionTapped: () {},
          actionSemanticLabel: 'New post',
          items: _items(),
        )),
      );
      expect(
        tester.getSemantics(find.bySemanticsLabel('New post')),
        isSemantics(
          label: 'New post',
          isButton: true,
          hasTapAction: true,
        ),
      );
      handle.dispose();
    });

    testWidgets('the action icon comes from actionAsset or the theme',
        (tester) async {
      const custom = ImpaktfullUiAsset.icon(Icons.edit);
      await pumpLayoutApp(
        tester,
        _atBottom(ImpaktfullUiBottomNavigation(
          onActionTapped: () {},
          actionAsset: custom,
          items: _items(),
        )),
      );
      expect(find.byIcon(Icons.edit), findsOneWidget);
    });
  });

  group('theme', () {
    testWidgets('a theme passed to the widget overrides the app theme',
        (tester) async {
      await pumpLayoutApp(
        tester,
        _atBottom(Builder(
          builder: (context) {
            final theme = ImpaktfullUiFloatingBottomNavigationTheme.fromTheme(
              ImpaktfullUiTheme.of(context),
            );
            return ImpaktfullUiBottomNavigation(
              theme: theme.copyWith(
                floatingColors: theme.floatingColors.copyWith(
                  glass: const Color(0xFF00FF00),
                ),
                floatingDimens: theme.floatingDimens.copyWith(
                  height: 80,
                  margin: EdgeInsets.zero,
                  blurSigma: 0,
                ),
              ),
              items: _items(),
            );
          },
        )),
      );
      expect(find.byType(BackdropFilter), findsNothing);
      expect(
        tester.getSize(find.byType(ImpaktfullUiBottomNavigation)).height,
        80,
      );
      final glass = tester.widgetList<Container>(find.byType(Container)).where(
            (container) =>
                container.decoration is BoxDecoration &&
                (container.decoration! as BoxDecoration).color ==
                    const Color(0xFF00FF00),
          );
      expect(glass, hasLength(1));
    });

    testWidgets('a classic height and top line come from the theme',
        (tester) async {
      await pumpLayoutApp(
        tester,
        _atBottom(Builder(
          builder: (context) {
            final theme = ImpaktfullUiBottomNavigationTheme.of(context);
            return ImpaktfullUiBottomNavigation(
              theme: theme.copyWith(
                colors: theme.colors.copyWith(border: const Color(0xFFFF0000)),
                dimens: theme.dimens.copyWith(height: 76, borderWidth: 2),
              ),
              items: _items(),
            );
          },
        )),
      );
      final bar = find.byType(ImpaktfullUiBottomNavigation);
      // The line is drawn inside the decoration, around the 76 of the row.
      expect(tester.getSize(bar).height, 78);
    });

    test('a floating theme survives copyWith and the components theme', () {
      final base = ImpaktfullUiTheme.getDefault();
      final ImpaktfullUiBottomNavigationTheme asBase = _floatingTheme;
      // The copyWith of the base type returns the subclass.
      final copy = asBase.copyWith(
        colors: asBase.colors.copyWith(background: const Color(0xFF000000)),
      );
      expect(copy, isA<ImpaktfullUiFloatingBottomNavigationTheme>());
      expect(
        (copy as ImpaktfullUiFloatingBottomNavigationTheme).floatingDimens,
        _floatingTheme.floatingDimens,
      );
      final components =
          base.components.copyWith(bottomNavigation: _floatingTheme);
      expect(components.bottomNavigation, same(_floatingTheme));
      expect(
        components.copyWith().bottomNavigation,
        isA<ImpaktfullUiFloatingBottomNavigationTheme>(),
      );
    });

    testWidgets('of(context) returns the floating theme of the app',
        (tester) async {
      late ImpaktfullUiBottomNavigationTheme resolved;
      await _pumpWithBarTheme(
        tester,
        ImpaktfullUiFloatingBottomNavigationTheme.fromTheme,
        Builder(builder: (context) {
          resolved = ImpaktfullUiBottomNavigationTheme.of(context);
          return const SizedBox();
        }),
      );
      expect(resolved, isA<ImpaktfullUiFloatingBottomNavigationTheme>());
    });

    test('equality compares the subclass and every floating token', () {
      final classic =
          ImpaktfullUiTheme.getDefault().components.bottomNavigation;
      final sameBase = ImpaktfullUiFloatingBottomNavigationTheme(
        assets: classic.assets,
        colors: classic.colors,
        dimens: classic.dimens,
        textStyles: classic.textStyles,
        shadows: classic.shadows,
      );
      expect(classic == sameBase, isFalse);
      expect(sameBase == classic, isFalse);
      expect(
        _floatingTheme,
        ImpaktfullUiFloatingBottomNavigationTheme.fromTheme(
          ImpaktfullUiTheme.getDefault(),
        ),
      );
      expect(
        _floatingTheme.hashCode,
        ImpaktfullUiFloatingBottomNavigationTheme.fromTheme(
          ImpaktfullUiTheme.getDefault(),
        ).hashCode,
      );
      for (final changed in [
        _floatingTheme.copyWith(
          floatingColors: _floatingTheme.floatingColors
              .copyWith(glassEdge: const Color(0xFF000001)),
        ),
        _floatingTheme.copyWith(
          floatingDimens: _floatingTheme.floatingDimens.copyWith(blurSigma: 1),
        ),
        _floatingTheme.copyWith(
          floatingShadows:
              const ImpaktfullUiFloatingBottomNavigationShadowsTheme(
            capsule: [],
          ),
        ),
        _floatingTheme.copyWith(
          dimens: _floatingTheme.dimens.copyWith(actionSize: 1),
        ),
      ]) {
        expect(_floatingTheme == changed, isFalse);
      }
    });

    test('light and dark derive their glass from the theme', () {
      final light = ImpaktfullUiFloatingBottomNavigationTheme.fromTheme(
        ImpaktfullUiTheme.getDefault(),
      );
      final dark = ImpaktfullUiFloatingBottomNavigationTheme.fromTheme(
        ImpaktfullUiTheme.getDefaultDark(),
      );
      expect(
        light.floatingColors.glass,
        ImpaktfullUiTheme.getDefault().colors.card.withValues(alpha: 0.72),
      );
      expect(
        dark.floatingColors.glass,
        ImpaktfullUiTheme.getDefaultDark().colors.card.withValues(alpha: 0.78),
      );
      expect(
        light.floatingColors.glassEdge,
        isNot(dark.floatingColors.glassEdge),
      );
    });
  });

  group('items', () {
    BoxDecoration? pillOf(WidgetTester tester, String title) {
      final container = tester.widget<Container>(find
          .ancestor(of: find.text(title), matching: find.byType(Container))
          .first);
      return container.decoration as BoxDecoration?;
    }

    testWidgets('the selected item of a floating bar is on a pill',
        (tester) async {
      await pumpLayoutApp(
        tester,
        _atBottom(ImpaktfullUiBottomNavigation(
          theme: _floatingTheme,
          items: _items(),
        )),
      );
      final pill = ImpaktfullUiTheme.getDefault()
          .components
          .bottomNavigationItem
          .colors
          .selectedPill;
      expect(pillOf(tester, 'Item 0')?.color, pill);
      expect(pillOf(tester, 'Item 1'), isNull);
      // The item fills the capsule, inside its padding of 4 and its edge of 1.
      expect(
        tester
            .getSize(find.byType(ImpaktfullUiBottomNavigationItem).first)
            .height,
        64 - 8 - 2,
      );
    });

    testWidgets('a classic bar has no indicator unless the theme sets one',
        (tester) async {
      Future<int> indicators({Color? indicator}) async {
        await pumpLayoutApp(
          tester,
          _atBottom(Builder(
            builder: (context) {
              final theme = ImpaktfullUiBottomNavigationItemTheme.of(context);
              return ImpaktfullUiBottomNavigation(
                items: [
                  for (var i = 0; i < 2; i++)
                    ImpaktfullUiBottomNavigationItem(
                      asset: testAsset,
                      title: 'Item $i',
                      isSelected: i == 0,
                      theme: theme.copyWith(
                        colors: theme.colors.copyWith(indicator: indicator),
                      ),
                    ),
                ],
              );
            },
          )),
        );
        return tester
            .widgetList<Container>(find.byType(Container))
            .where((container) =>
                container.decoration is BoxDecoration &&
                (container.decoration! as BoxDecoration).color ==
                    const Color(0xFF123456))
            .length;
      }

      expect(await indicators(), 0);
      expect(await indicators(indicator: const Color(0xFF123456)), 1);
      final size = tester.getSize(find
          .ancestor(
              of: find.byType(ImpaktfullUiAssetWidget),
              matching: find.byType(Container))
          .first);
      expect(size, const Size(64, 32));
    });
  });

  group('content under a floating bar', () {
    Future<void> pumpScreen(
      WidgetTester tester, {
      required ImpaktfullUiBottomNavigationTheme? theme,
      required Widget child,
      double safeBottom = 0,
    }) async {
      setScreenSize(tester, smallScreenSize);
      await tester.pumpWidget(ImpaktfullUiApp(
        showDebugFlag: false,
        title: 'impaktfull app',
        home: MediaQuery(
          data: MediaQueryData(
            size: smallScreenSize,
            padding: EdgeInsets.only(bottom: safeBottom),
          ),
          child: ImpaktfullUiScreen(
            bottomChild: ImpaktfullUiBottomNavigation(
              theme: theme,
              items: _items(),
            ),
            child: child,
          ),
        ),
      ));
      await tester.pumpAndSettle();
    }

    testWidgets('the content runs on under the bar, padded by its space',
        (tester) async {
      late double padding;
      late double inset;
      await pumpScreen(
        tester,
        theme: _floatingTheme,
        safeBottom: 34,
        child: Builder(builder: (context) {
          padding = MediaQuery.paddingOf(context).bottom;
          inset = ImpaktfullUiBottomNavigation.floatingInsetOf(context);
          return const SizedBox.expand(key: Key('content'));
        }),
      );
      expect(padding, 8 + 64 + 34);
      expect(inset, 8 + 64 + 34);
      expect(
        tester.getRect(find.byKey(const Key('content'))).bottom,
        smallScreenSize.height,
      );
      expect(
        tester.getRect(find.byType(ImpaktfullUiBottomNavigation)).bottom,
        smallScreenSize.height,
      );
    });

    testWidgets('the content of a classic bar ends above it', (tester) async {
      late double inset;
      await pumpScreen(
        tester,
        theme: null,
        child: Builder(builder: (context) {
          inset = ImpaktfullUiBottomNavigation.floatingInsetOf(context);
          return const SizedBox.expand(key: Key('content'));
        }),
      );
      expect(inset, 0);
      expect(
        tester.getRect(find.byKey(const Key('content'))).bottom,
        tester.getRect(find.byType(ImpaktfullUiBottomNavigation)).top,
      );
    });

    testWidgets('the last row of a list comes to rest above the bar',
        (tester) async {
      await pumpScreen(
        tester,
        theme: _floatingTheme,
        child: ListView(
          children: [
            for (var i = 0; i < 30; i++)
              SizedBox(height: 50, child: Text('Row $i')),
          ],
        ),
      );
      await tester.drag(find.byType(ListView), const Offset(0, -5000));
      await tester.pumpAndSettle();
      final lastRow = tester.getRect(find.text('Row 29'));
      final capsule = tester.getRect(find.byType(BackdropFilter));
      expect(lastRow.bottom, lessThanOrEqualTo(capsule.top));
    });
  });
}
