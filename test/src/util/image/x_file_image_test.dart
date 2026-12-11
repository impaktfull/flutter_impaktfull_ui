import 'package:cross_file/cross_file.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/src/util/image/x_file_image.dart';

void main() {
  testWidgets('an error names the XFile that failed to load', (tester) async {
    final file = XFile.fromData(
      Uint8List(0),
      name: 'empty.png',
      path: 'files/empty.png',
    );
    final reported = <FlutterErrorDetails>[];
    final originalOnError = FlutterError.onError;
    FlutterError.onError = reported.add;

    // Without an onError listener the image reports the error to FlutterError.
    final stream =
        ImpaktfullUiXFileImage(file).resolve(ImageConfiguration.empty);
    final listener = ImageStreamListener((image, synchronousCall) {});
    stream.addListener(listener);
    for (var i = 0; i < 50 && reported.isEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await tester.pump();
    }
    stream.removeListener(listener);
    FlutterError.onError = originalOnError;

    expect(reported, hasLength(1));
    expect(reported.single.exception, isA<StateError>());
    final information = reported.single.informationCollector!().join('\n');
    // On the web the path of an XFile of bytes is a blob url.
    expect(information, 'XFile: empty.png (${file.path})');
  });
}
