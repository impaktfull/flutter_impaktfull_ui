import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/util/device_util/device_util.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  tearDown(() => DeviceUtil.debugOverride = null);

  const settings = RouteSettings(name: '/detail');

  for (final platform in TargetPlatform.values) {
    test('${platform.name} gets the route of its platform', () {
      DeviceUtil.debugOverride = DeviceUtilOverride.native(platform);
      final route = ImpaktfullUiAdaptivePageRoute.create<void>(
        builder: (context) => const SizedBox(),
        settings: settings,
        fullscreenDialog: true,
      );
      final isDesktop = platform == TargetPlatform.macOS ||
          platform == TargetPlatform.windows ||
          platform == TargetPlatform.linux;
      expect(
        route,
        isDesktop
            ? isA<ImpaktfullUiDesktopPageRoute<void>>()
            : isA<MaterialPageRoute<void>>(),
      );
      expect(route.settings, settings);
      expect(route.fullscreenDialog, isTrue);
    });
  }

  test('the web gets a material route', () {
    DeviceUtil.debugOverride = const DeviceUtilOverride.web();
    final route = ImpaktfullUiAdaptivePageRoute.create<void>(
      builder: (context) => const SizedBox(),
    );
    expect(route, isA<MaterialPageRoute<void>>());
  });
}
