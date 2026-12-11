import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

void main() {
  test('random shows an image of picsum.photos with the given size', () {
    // Sizes of runtime, like the layout of an app.
    final sizes = [120.0, 80.0];
    final image = ImpaktfullUiNetworkImage.random(
      width: sizes[0],
      height: sizes[1],
      fit: BoxFit.cover,
      semanticLabel: 'A random photo',
    );
    expect(image.url, 'https://picsum.photos');
    expect(image.width, 120);
    expect(image.height, 80);
    expect(image.fit, BoxFit.cover);
    expect(image.semanticLabel, 'A random photo');
    expect(image.excludeFromSemantics, isFalse);
  });
}
