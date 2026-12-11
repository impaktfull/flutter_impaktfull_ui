import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/util/device_util/device_util.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  tearDown(() => DeviceUtil.debugOverride = null);

  Future<Rect> pumpSafeArea(WidgetTester tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: MediaQuery(
          data: MediaQueryData(
            size: Size(800, 600),
            padding: EdgeInsets.only(top: 20),
          ),
          child: ImpaktfullUiAdaptiveSafeArea(
            hasMacOsMenuBar: false,
            child: SizedBox.expand(key: Key('child')),
          ),
        ),
      ),
    );
    return tester.getRect(find.byKey(const Key('child')));
  }

  testWidgets('macOS without a menu bar adds the height of the menu bar',
      (tester) async {
    DeviceUtil.debugOverride =
        const DeviceUtilOverride.native(TargetPlatform.macOS);
    expect((await pumpSafeArea(tester)).top, 20 + 22);
  });

  for (final platform in [
    TargetPlatform.android,
    TargetPlatform.iOS,
    TargetPlatform.windows,
  ]) {
    testWidgets('${platform.name} only has the safe area', (tester) async {
      DeviceUtil.debugOverride = DeviceUtilOverride.native(platform);
      expect((await pumpSafeArea(tester)).top, 20);
    });
  }
}
