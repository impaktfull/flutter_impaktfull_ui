import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

void main() {
  // Built at runtime, like the items of an app.
  final url = ['https://example.com', 'image.png'].join('/');

  test('hasInfo is true with a title or a description', () {
    expect(ImpaktfullUiGalleryItem.image(imageUrl: url).hasInfo, isFalse);
    expect(
      ImpaktfullUiGalleryItem.image(imageUrl: url, title: 'Title').hasInfo,
      isTrue,
    );
    expect(
      ImpaktfullUiGalleryItem.image(imageUrl: url, description: 'A photo')
          .hasInfo,
      isTrue,
    );
  });

  test('the image of a url is its hero tag', () {
    final item = ImpaktfullUiGalleryItem.image(imageUrl: url);
    expect(item.imageUrl, url);
    expect(item.heroTag, url);
  });
}
