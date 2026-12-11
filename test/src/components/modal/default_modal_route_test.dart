import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/modal/routes/blurred_modal_route_wrapper.dart';
import 'package:impaktfull_ui/src/util/device_util/device_util.dart';
import 'package:material_ui/material_ui.dart';

import '../_overlays_test_helpers.dart';

Finder get _scale => find.ancestor(
      of: find.text('Modal'),
      matching: find.byType(ScaleTransition),
    );

Finder get _fade => find.ancestor(
      of: find.text('Modal'),
      matching: find.byType(FadeTransition),
    );

/// Pushes a route without a transition and without captured themes.
Future<NavigatorState> _push(WidgetTester tester) async {
  final context = await pumpOverlayApp(tester);
  final navigator = Navigator.of(context);
  unawaited(navigator.push(ImpaktfullUiDefaultModalRoute<void>(
    context: context,
    transitionDuration: const Duration(milliseconds: 200),
    builder: (context) => const Center(child: Text('Modal')),
  )));
  return navigator;
}

void main() {
  tearDown(() => DeviceUtil.debugOverride = null);

  testWidgets(
      'without a transition it scales in on iOS and macOS, and only fades out',
      (tester) async {
    DeviceUtil.debugOverride =
        const DeviceUtilOverride.native(TargetPlatform.macOS);
    final navigator = await _push(tester);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(_scale, findsOneWidget);
    final scale = tester.widget<ScaleTransition>(_scale).scale.value;
    expect(scale, greaterThan(1));
    // The page below is blurred.
    expect(find.byType(BackdropFilter), findsOneWidget);
    await tester.pumpAndSettle();
    expect(tester.widget<ScaleTransition>(_scale).scale.value, 1);

    navigator.pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(_scale, findsNothing);
    expect(_fade, findsWidgets);
    await tester.pumpAndSettle();
    expect(find.text('Modal'), findsNothing);
  });

  testWidgets('without a transition it fades in on other platforms',
      (tester) async {
    DeviceUtil.debugOverride =
        const DeviceUtilOverride.native(TargetPlatform.android);
    final navigator = await _push(tester);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(_scale, findsNothing);
    final fade = tester.widget<FadeTransition>(
      find.descendant(
        of: find.byType(BlurredModalRouteWrapper),
        matching: _fade,
      ),
    );
    expect(fade.opacity.value, greaterThan(0));
    expect(fade.opacity.value, lessThan(1));
    await tester.pumpAndSettle();
    expect(find.text('Modal'), findsOneWidget);

    navigator.pop();
    await tester.pumpAndSettle();
    expect(find.text('Modal'), findsNothing);
  });

  testWidgets('a header child is shown above the title', (tester) async {
    final context = await pumpOverlayApp(tester);
    unawaited(ImpaktfullUiModal.show<void>(
      context: context,
      builder: (context) => const ImpaktfullUiModal(
        title: 'Title',
        headerChildLocation: ImpaktfullUiModalHeaderChildLocation.top,
        headerChild: Text('Header child'),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Header child'), findsOneWidget);
    expect(
      tester.getCenter(find.text('Header child')).dy,
      lessThan(tester.getCenter(find.text('Title')).dy),
    );
  });

  testWidgets('captured themes of the context that pushed it are applied',
      (tester) async {
    late BuildContext innerContext;
    final context = await pumpOverlayApp(
      tester,
      home: IconTheme(
        data: const IconThemeData(color: Colors.red),
        child: Builder(builder: (context) {
          innerContext = context;
          return const SizedBox.expand();
        }),
      ),
    );
    final navigator = Navigator.of(context);
    unawaited(navigator.push(ImpaktfullUiDefaultModalRoute<void>(
      context: innerContext,
      transitionDuration: Duration.zero,
      themes: InheritedTheme.capture(
        from: innerContext,
        to: navigator.context,
      ),
      builder: (context) => Text(
        'Modal',
        textDirection: TextDirection.ltr,
        style: TextStyle(color: IconTheme.of(context).color),
      ),
    )));
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(find.text('Modal')).style?.color, Colors.red);
  });
}
