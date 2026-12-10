@TestOn('vm')
library;

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/demo.dart';
import 'package:impaktfull_ui_example/src/demos/demo_viewport.dart';
import 'package:impaktfull_ui_example/src/util/network_images.dart';
import 'package:material_ui/material_ui.dart' show Material, MaterialType;

import '../test/util/test_app.dart';

/// Renders every demo of the example app on its own, light and dark, to
/// `<SHOT_DIR>/<slug>.png` and `<SHOT_DIR>/<slug>_dark.png`, for the README.
///
/// Used in: README.md, "Built with impaktfull_ui". The script composes each
/// pair into `docs/assets/readme/demos/<slug>.png`, light on the top left and
/// dark on the bottom right, and the README links it to the demo in the live
/// demo (`/#/demos/<slug>`).
///
/// A tool, not a test: `tool/readme/build_readme_images.sh` runs it with
/// `flutter test tool/readme_screenshots.dart --dart-define=SHOT_DIR=<dir>`.
/// It loads the photos of the demos from the network.
void main() {
  const dir = String.fromEnvironment('SHOT_DIR');
  const size = Size(1440, 900);
  setUpAll(loadAppFonts);

  for (final demo in Demo.values) {
    for (final dark in [false, true]) {
      testWidgets('${demo.slug}${dark ? ' dark' : ''}', (tester) async {
        if (dir.isEmpty) fail('Pass --dart-define=SHOT_DIR=<dir>');
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.runAsync(_cachePhotos);
        await tester.pumpWidget(
          ImpaktfullUiApp(
            title: demo.title,
            impaktfullUiTheme: ImpaktfullUiTheme.getDefault(),
            impaktfullUiDarkTheme: ImpaktfullUiTheme.getDefaultDark(),
            themeMode:
                dark ? ImpaktfullUiThemeMode.dark : ImpaktfullUiThemeMode.light,
            showDebugFlag: false,
            // In the example app the shell gives the demo its text style.
            home: Material(
              type: MaterialType.transparency,
              child: DemoViewport(child: Builder(builder: demo.build)),
            ),
          ),
        );
        for (var i = 0; i < 10; i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 100)),
          );
          await tester.pump(const Duration(milliseconds: 100));
        }
        await tester.pump(const Duration(seconds: 2));
        await tester.runAsync(() async {
          final view = tester.binding.renderViews.first;
          final layer = view.debugLayer! as OffsetLayer;
          final image = await layer.toImage(Offset.zero & size);
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          File('$dir/${demo.slug}${dark ? '_dark' : ''}.png')
            ..createSync(recursive: true)
            ..writeAsBytesSync(bytes!.buffer.asUint8List());
        });
        await disposeApp(tester);
        // Let the timers of the demo (a toast, a tooltip) end.
        await tester.pump(const Duration(minutes: 1));
      });
    }
  }
}

/// Downloads and decodes the photos of the demos and puts them in the image
/// cache under the key `Image.network` looks them up with. The test binding
/// answers every request of the app with a 400.
Future<void> _cachePhotos() async {
  final overrides = HttpOverrides.current;
  HttpOverrides.global = null;
  final client = HttpClient();
  try {
    for (final url in [
      NetworkImages.profilePicture,
      NetworkImages.avatar1,
      NetworkImages.avatar2,
      NetworkImages.avatar3,
    ]) {
      final key = NetworkImage(url);
      if (PaintingBinding.instance.imageCache.containsKey(key)) continue;
      final request = await client.getUrl(Uri.parse(url));
      final response = await request.close();
      final bytes = await consolidateHttpClientResponseBytes(response);
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      PaintingBinding.instance.imageCache.putIfAbsent(
        key,
        () => OneFrameImageStreamCompleter(
          SynchronousFuture(ImageInfo(image: frame.image)),
        ),
      );
    }
  } finally {
    client.close();
    HttpOverrides.global = overrides;
  }
}
