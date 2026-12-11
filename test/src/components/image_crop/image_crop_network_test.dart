// Serves the image of a url with a fake HttpClient of dart:io: an image that
// really loads can not be served in Chrome without a network.
@TestOn('vm')
library;

import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/image_crop/image_crop_preview.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../util/test_image.dart';
import '../../../util/test_util.dart';

const _imageUrl = 'https://example.com/image.png';

final _requestedUrls = <Uri>[];

/// Serves [testPngBytes] to every [NetworkImage] until the end of the test.
void _serveTestImage() {
  _requestedUrls.clear();
  // Every test downloads the image again.
  imageCache
    ..clear()
    ..clearLiveImages();
  debugNetworkImageHttpClientProvider = () => _FakeHttpClient();
  addTearDown(() => debugNetworkImageHttpClientProvider = null);
}

/// Waits a bit of real time and pumps, until [isDone].
Future<void> _waitFor(
  WidgetTester tester,
  bool Function() isDone, {
  int maxTries = 250,
}) async {
  for (var i = 0; i < maxTries && !isDone(); i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump();
  }
}

ImpaktfullUiImageCropInfo _cropInfo({double scale = 1}) =>
    ImpaktfullUiImageCropInfo(
      cropRect: const Rect.fromLTWH(10, 10, 80, 80),
      width: 100,
      height: 100,
      scale: scale,
      position: Offset.zero,
    );

Widget _preview(ImpaktfullUiImageCropInfo cropInfo) => Builder(
      builder: (context) => ImageCropPreview(
        imageUrl: _imageUrl,
        size: 100,
        cropInfo: cropInfo,
        componentTheme: ImpaktfullUiImageCropTheme.of(context),
      ),
    );

Finder get _previewImage => find.descendant(
      of: find.byType(ImageCropPreview),
      matching: find.byType(Image),
    );

Finder get _previewLoading => find.descendant(
      of: find.byType(ImageCropPreview),
      matching: find.byType(ImpaktfullUiLoadingIndicator),
    );

void main() {
  setUpAll(warmUpImageEncoding);

  group('ImageCropPreview', () {
    testWidgets('shows the cropped image and its file size', (tester) async {
      _serveTestImage();
      await pumpComponent(tester, _preview(_cropInfo()));
      expect(_previewLoading, findsOneWidget);
      expect(_previewImage, findsNothing);

      // The crop starts after the debounce of the theme.
      await tester.pump(const Duration(milliseconds: 300));
      await _waitFor(tester, () => _previewImage.evaluate().isNotEmpty);

      expect(_requestedUrls, [Uri.parse(_imageUrl)]);
      expect(_previewLoading, findsNothing);
      final image = tester.widget<Image>(_previewImage);
      final bytes = (image.image as MemoryImage).bytes;
      // A PNG of the crop
      expect(bytes.sublist(0, 4), [137, 80, 78, 71]);
      expect(find.textContaining('B'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('crops again when the crop info changes', (tester) async {
      _serveTestImage();
      await pumpComponent(tester, _preview(_cropInfo()));
      await tester.pump(const Duration(milliseconds: 300));
      await _waitFor(tester, () => _previewImage.evaluate().isNotEmpty);
      final firstBytes =
          (tester.widget<Image>(_previewImage).image as MemoryImage).bytes;

      await pumpComponent(tester, _preview(_cropInfo(scale: 2)));
      expect(_previewLoading, findsOneWidget);

      await tester.pump(const Duration(milliseconds: 300));
      await _waitFor(tester, () => _previewImage.evaluate().isNotEmpty);
      final secondBytes =
          (tester.widget<Image>(_previewImage).image as MemoryImage).bytes;
      expect(secondBytes, isNot(firstBytes));
      // The downloaded image is reused for the second crop.
      expect(_requestedUrls, hasLength(1));
    });

    testWidgets('removing it before the debounce leaves no pending timer',
        (tester) async {
      _serveTestImage();
      await pumpComponent(tester, _preview(_cropInfo()));
      await tester.pumpWidget(const SizedBox());
      // The test framework fails the test when a timer is still pending.
      expect(_requestedUrls, isEmpty);
    });

    testWidgets('removing it while downloading does not throw', (tester) async {
      _serveTestImage();
      await pumpComponent(tester, _preview(_cropInfo()));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpWidget(const SizedBox());
      await _waitFor(tester, () => false, maxTries: 10);
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets(
      'ImpaktfullUiImageCrop crops the image of its url with the default '
      'controller', (tester) async {
    _serveTestImage();
    Uint8List? cropped;
    await pumpAndSettleComponent(
      tester,
      ImpaktfullUiImageCrop(
        size: 200,
        imageUrl: _imageUrl,
        onCropped: (bytes) => cropped = bytes,
      ),
    );
    await _waitFor(tester, () => _requestedUrls.isNotEmpty);

    await tester.tap(find.byIcon(PhosphorIcons.crop));
    await _waitFor(tester, () => cropped != null);

    expect(cropped, isNotNull);
    expect(cropped!.sublist(0, 4), [137, 80, 78, 71]);
    await tester.pumpAndSettle();
    // The crop replaces the editor.
    expect(find.byIcon(PhosphorIcons.crop), findsNothing);
  });

  testWidgets('ImpaktfullUiImageCropController.cropUrl downloads and crops',
      (tester) async {
    _serveTestImage();
    final image = await tester.runAsync(
      () => ImpaktfullUiImageCropController()
          .cropUrl(cropInfo: _cropInfo(), imageUrl: _imageUrl),
    );
    expect(_requestedUrls, [Uri.parse(_imageUrl)]);
    // The crop is a square of the biggest possible size of the 8 x 4 image.
    expect(image!.width, testPngHeight);
    expect(image.height, testPngHeight);
  });
}

class _FakeHttpClient implements HttpClient {
  @override
  bool autoUncompress = true;

  @override
  Future<HttpClientRequest> getUrl(Uri url) async {
    _requestedUrls.add(url);
    return _FakeHttpClientRequest();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeHttpClientRequest implements HttpClientRequest {
  @override
  Future<HttpClientResponse> close() async => _FakeHttpClientResponse();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeHttpClientResponse extends Stream<List<int>>
    implements HttpClientResponse {
  @override
  int get statusCode => HttpStatus.ok;

  @override
  int get contentLength => testPngBytes.length;

  @override
  HttpClientResponseCompressionState get compressionState =>
      HttpClientResponseCompressionState.notCompressed;

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int> event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) =>
      Stream<List<int>>.value(testPngBytes).listen(
        onData,
        onError: onError,
        onDone: onDone,
        cancelOnError: cancelOnError,
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
