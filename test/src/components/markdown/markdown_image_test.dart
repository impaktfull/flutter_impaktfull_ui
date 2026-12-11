import 'dart:convert';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../_data_display_test_helpers.dart';

void main() {
  final bundle = TestAssetBundle({
    'assets/logo.svg': utf8.encode(testSvg),
    'assets/photo.png': testPngBytes,
  });

  Future<void> pumpMarkdown(WidgetTester tester, String data) => pumpSized(
        tester,
        DefaultAssetBundle(
          bundle: bundle,
          child: SingleChildScrollView(
            child: ImpaktfullUiMarkdown(data: data),
          ),
        ),
      );

  /// Lets the bundle and the decoder finish, which happens in real time.
  Future<void> waitForImages(WidgetTester tester) async {
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
    }
  }

  testWidgets('a resource svg is loaded from the asset bundle', (tester) async {
    await pumpMarkdown(tester, '![logo](resource:assets/logo.svg)');
    await waitForImages(tester);

    final svg = tester.widget<SvgPicture>(find.byType(SvgPicture));
    expect((svg.bytesLoader as SvgAssetLoader).assetName, 'assets/logo.svg');
    expect(bundle.requestedKeys, contains('assets/logo.svg'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('a resource image is loaded from the asset bundle',
      (tester) async {
    await pumpMarkdown(tester, '![photo](resource:assets/photo.png)');
    await waitForImages(tester);

    final image = tester.widget<Image>(find.byType(Image));
    expect((image.image as AssetImage).assetName, 'assets/photo.png');
    expect(find.byType(SvgPicture), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a network svg is loaded with SvgPicture.network',
      (tester) async {
    // Like brokenImageUrl: fails to load on the VM and in Chrome.
    const url = 'http://127.0.0.1:9/logo.svg';
    await pumpMarkdown(tester, '![logo]($url)');

    final svg = tester.widget<SvgPicture>(find.byType(SvgPicture));
    expect((svg.bytesLoader as SvgNetworkLoader).url, url);
    expect(find.byType(ImpaktfullUiNetworkImage), findsNothing);
    // The url can not be loaded: flutter_svg shows nothing, without an error.
    await waitForImages(tester);
    expect(tester.takeException(), isNull);
  });
}
