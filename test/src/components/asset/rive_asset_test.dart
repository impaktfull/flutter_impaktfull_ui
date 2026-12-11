import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/asset/rive_asset.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rive/rive.dart' show Fit;

import '../../../util/test_util.dart';

/// Answers every asset request of the bundle with "not found", and records
/// the requested keys.
List<String> _mockMissingAssets(WidgetTester tester) {
  final requestedKeys = <String>[];
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMessageHandler('flutter/assets', (message) async {
    requestedKeys.add(utf8.decode(message!.buffer.asUint8List()));
    return null;
  });
  addTearDown(() => messenger.setMockMessageHandler('flutter/assets', null));
  return requestedKeys;
}

/// Lets the rive file loader fail, which happens in real time.
Future<void> _waitForLoading(WidgetTester tester) async {
  for (var i = 0; i < 5; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump();
  }
}

Widget _rive(String asset) => Center(
      child: ImpaktfullUiAssetWidget(
        asset: ImpaktfullUiAsset.rive(asset, directory: 'assets'),
        width: 40,
        height: 20,
      ),
    );

void main() {
  testWidgets(
      'a rive asset that can not be loaded keeps its size and only logs the '
      'error', (tester) async {
    final requestedKeys = _mockMissingAssets(tester);
    final logs = <String?>[];
    final originalDebugPrint = debugPrint;
    debugPrint = (message, {wrapWidth}) => logs.add(message);
    addTearDown(() => debugPrint = originalDebugPrint);

    await pumpComponent(tester, _rive('missing.riv'));
    await _waitForLoading(tester);
    debugPrint = originalDebugPrint;

    // Not reported as an uncaught error.
    expect(tester.takeException(), isNull);
    expect(requestedKeys, ['assets/missing.riv']);
    expect(logs.single, contains('assets/missing.riv'));
    final riveAsset = tester.widget<RiveAsset>(find.byType(RiveAsset));
    expect(riveAsset.fit, BoxFit.contain);
    expect(tester.getSize(find.byType(RiveAsset)), const Size(40, 20));
  });

  testWidgets('loads the new file when the asset changes', (tester) async {
    final requestedKeys = _mockMissingAssets(tester);
    final originalDebugPrint = debugPrint;
    debugPrint = (message, {wrapWidth}) {};
    addTearDown(() => debugPrint = originalDebugPrint);

    await pumpComponent(tester, _rive('first.riv'));
    await _waitForLoading(tester);
    await pumpComponent(tester, _rive('first.riv'));
    await _waitForLoading(tester);
    expect(requestedKeys, ['assets/first.riv']);

    await pumpComponent(tester, _rive('second.riv'));
    await _waitForLoading(tester);
    expect(requestedKeys, ['assets/first.riv', 'assets/second.riv']);

    await tester.pumpWidget(const SizedBox());
    debugPrint = originalDebugPrint;
    expect(tester.takeException(), isNull);
  });

  test('riveFit maps every BoxFit to the Fit of rive', () {
    expect(RiveAsset.riveFit(BoxFit.contain), Fit.contain);
    expect(RiveAsset.riveFit(BoxFit.cover), Fit.cover);
    expect(RiveAsset.riveFit(BoxFit.fill), Fit.fill);
    expect(RiveAsset.riveFit(BoxFit.fitWidth), Fit.fitWidth);
    expect(RiveAsset.riveFit(BoxFit.fitHeight), Fit.fitHeight);
    expect(RiveAsset.riveFit(BoxFit.none), Fit.none);
    expect(RiveAsset.riveFit(BoxFit.scaleDown), Fit.scaleDown);
  });

  test('ImpaktfullUiAsset.rive only sets the rive asset', () {
    final name = ['animation', 'riv'].join('.');
    final asset = ImpaktfullUiAsset.rive(name, matchTextDirection: true);
    expect(asset.riveAsset, 'animation.riv');
    expect(asset.matchTextDirection, isTrue);
    expect(asset.svgAsset, isNull);
    expect(asset.isNone, isFalse);
  });

  group('matchTextDirection', () {
    // The IconData does not mirror itself, so the asset widget does.
    Widget icon(TextDirection textDirection) => Directionality(
          textDirection: textDirection,
          child: const Center(
            child: ImpaktfullUiAssetWidget(
              asset: ImpaktfullUiAsset.icon(
                IconData(0xe000),
                matchTextDirection: true,
              ),
              size: 24,
            ),
          ),
        );

    Finder flip() => find.descendant(
          of: find.byType(ImpaktfullUiAssetWidget),
          matching: find.byType(Transform),
        );

    testWidgets('mirrors the asset right to left', (tester) async {
      await pumpComponent(tester, icon(TextDirection.rtl));
      expect(flip(), findsOneWidget);
      final transform = tester.widget<Transform>(flip()).transform;
      expect(transform.getRow(0)[0], -1);
    });

    testWidgets('does not mirror the asset left to right', (tester) async {
      await pumpComponent(tester, icon(TextDirection.ltr));
      expect(flip(), findsNothing);
    });
  });
}
