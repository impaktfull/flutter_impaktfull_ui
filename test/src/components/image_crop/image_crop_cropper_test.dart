import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/image_crop/overlay/image_crop_circle_overlay.dart';
import 'package:material_ui/material_ui.dart';

ui.Image _createImage(int width, int height) {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawRect(
    Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()),
    Paint()..color = Colors.red,
  );
  return recorder.endRecording().toImageSync(width, height);
}

ImpaktfullUiImageCropInfo _cropInfo({
  required double width,
  required double height,
}) =>
    ImpaktfullUiImageCropInfo(
      cropRect: Rect.fromLTWH(0, 0, width, height),
      width: width,
      height: height,
      scale: 1,
      position: Offset.zero,
    );

Future<ui.Image> _crop(
  WidgetTester tester, {
  required ImpaktfullUiImageCropInfo cropInfo,
  required ui.Image image,
}) async =>
    (await tester.runAsync(
      () => ImpaktfullUiImageCropCropper().cropImage(
        cropInfo: cropInfo,
        image: image,
      ),
    ))!;

void main() {
  group('ImpaktfullUiImageCropCropper', () {
    testWidgets('a crop with the aspect ratio of the image keeps its size',
        (tester) async {
      final result = await _crop(
        tester,
        cropInfo: _cropInfo(width: 200, height: 100),
        image: _createImage(80, 40),
      );
      expect(result.width, 80);
      expect(result.height, 40);
    });

    testWidgets('a wide crop of a square image keeps the aspect of the crop',
        (tester) async {
      final result = await _crop(
        tester,
        cropInfo: _cropInfo(width: 200, height: 100),
        image: _createImage(60, 60),
      );
      expect(result.width, 60);
      expect(result.height, 30);
    });

    testWidgets('a tall crop of a square image keeps the aspect of the crop',
        (tester) async {
      final result = await _crop(
        tester,
        cropInfo: _cropInfo(width: 100, height: 200),
        image: _createImage(60, 60),
      );
      expect(result.width, 30);
      expect(result.height, 60);
    });

    testWidgets('a tall crop of a wide image uses the height of the image',
        (tester) async {
      final result = await _crop(
        tester,
        cropInfo: _cropInfo(width: 100, height: 200),
        image: _createImage(80, 40),
      );
      expect(result.width, 20);
      expect(result.height, 40);
    });
  });

  test('ImpaktfullUiImageCropInfo.copyWith keeps the scale', () {
    final info = _cropInfo(width: 10, height: 20).copyWith(width: 30);
    expect(info.width, 30);
    expect(info.scale, 1);
  });

  group('ImpaktfullUiImageCropCircleOverlay', () {
    test('passes its colors and border to its painter', () {
      final overlay = ImpaktfullUiImageCropCircleOverlay(
        overlayColor: Colors.red,
        borderColor: Colors.blue,
        isDashedBorder: false,
        borderWidth: 4,
      );
      const rect = Rect.fromLTWH(1, 2, 3, 4);
      final painter = overlay.getCustomPainter(rect)
          as ImpaktfullUiImageCropCircleOverlayPainter;
      expect(painter.cropRect, rect);
      expect(painter.overlayColor, Colors.red);
      expect(painter.borderColor, Colors.blue);
      expect(painter.isDashedBorder, isFalse);
      expect(painter.borderWidth, 4);
    });

    test('its painter always repaints', () {
      final painter = ImpaktfullUiImageCropCircleOverlayPainter(
        cropRect: Rect.zero,
      );
      expect(painter.shouldRepaint(painter), isTrue);
    });
  });
}
