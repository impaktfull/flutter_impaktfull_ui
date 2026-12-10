// Runs on the Dart VM and in Chrome (tool/test_web.sh): an image that does not
// load must not break the gallery on any platform.

import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/network_image/widget/network_image_error.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/font_loader.dart';
import '../../../util/network_image_util.dart';
import '../../../util/test_util.dart';

const _broken = ImpaktfullUiGalleryItem.image(
  id: 'broken',
  title: 'Broken',
  description: 'This image does not load',
  imageUrl: brokenImageUrl,
);

const _working = ImpaktfullUiGalleryItem(
  id: 'working',
  title: 'Working',
  child: ColoredBox(
    color: Colors.blue,
    child: SizedBox(width: 50, height: 50),
  ),
);

Finder get _fullScreen => find.byType(ImpaktfullUiGalleryFullScreen);

Finder get _error => find.byType(ImpaktfullUiNetworkImageError);

Future<void> _pumpGallery(
  WidgetTester tester,
  List<ImpaktfullUiGalleryItem> items,
) =>
    pumpAndSettleComponent(
      tester,
      ImpaktfullUiGallery(
        items: items,
        noDataLabel: 'No items',
        crossAxisCount: (context, config) => 3,
      ),
    );

/// Waits until [count] error widgets are shown.
///
/// Decoding bytes happens in real time, the image of a widget is loaded in
/// the fake time of the widget test and only reports the failure after a pump
/// (in Chrome, not on the VM). So this waits a bit of real time and pumps.
Future<void> _waitForErrors(WidgetTester tester, int count) async {
  for (var i = 0; i < 250 && _error.evaluate().length < count; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async => loadImpaktfullUiFonts());

  group('a network image that does not load', () {
    testWidgets('shows the error of the image in the grid', (tester) async {
      await _pumpGallery(tester, const [_broken, _working]);
      await waitForBrokenNetworkImage(tester, brokenImageUrl);

      expect(tester.takeException(), isNull);
      expect(_error, findsOneWidget);
      final cell = find.byType(ImpaktfullUiGalleryHeroItem).first;
      expect(find.descendant(of: cell, matching: _error), findsOneWidget);
      // The error fills the cell of the grid, like the image would.
      expect(tester.getSize(_error), tester.getSize(cell));
    });

    testWidgets('opens in the full screen viewer with the error',
        (tester) async {
      await _pumpGallery(tester, const [_broken, _working]);
      await waitForBrokenNetworkImage(tester, brokenImageUrl);

      await tester.tap(find.byType(ImpaktfullUiGalleryHeroItem).first);
      await tester.pumpAndSettle();
      await waitForBrokenNetworkImage(tester, brokenImageUrl);

      expect(tester.takeException(), isNull);
      expect(_fullScreen, findsOneWidget);
      expect(
        find.descendant(of: _fullScreen, matching: _error),
        findsOneWidget,
      );
      expect(
        find.descendant(of: _fullScreen, matching: find.text('Broken')),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: _fullScreen,
          matching: find.text('This image does not load'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('the full screen viewer pages past it and closes',
        (tester) async {
      await _pumpGallery(tester, const [_broken, _working]);
      await waitForBrokenNetworkImage(tester, brokenImageUrl);
      await tester.tap(find.byType(ImpaktfullUiGalleryHeroItem).first);
      await tester.pumpAndSettle();
      await waitForBrokenNetworkImage(tester, brokenImageUrl);

      await tester.tap(find.byTooltip('Next'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: _fullScreen, matching: find.text('Working')),
        findsOneWidget,
      );

      await tester.tap(find.byTooltip('Previous'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Close fullscreen'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(_fullScreen, findsNothing);
      expect(_error, findsOneWidget);
    });
  });

  testWidgets('bytes that are not an image show the error', (tester) async {
    final item = ImpaktfullUiGalleryItem.bytes(
      id: 'not-an-image',
      bytes: Uint8List.fromList(List<int>.generate(64, (index) => index)),
    );
    await _pumpGallery(tester, [item]);
    await _waitForErrors(tester, 1);

    expect(tester.takeException(), isNull);
    expect(_error, findsOneWidget);
  });
}
