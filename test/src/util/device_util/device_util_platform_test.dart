// Runs on the Dart VM and in Chrome, with JS and Wasm (tool/test_web.sh):
// DeviceUtil picks its implementation with a conditional import, so every
// platform must get a working one.

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/src/util/device_util/device_util.dart';

void main() {
  test('isWeb is only true on the web', () {
    expect(DeviceUtil.isWeb(), kIsWeb);
  });

  test('exactly one platform family matches', () {
    final families = [
      DeviceUtil.isWeb(),
      DeviceUtil.isMobile(),
      DeviceUtil.isDesktop(),
    ];
    expect(families.where((matches) => matches), hasLength(1));
  });

  test('mobile, desktop and apple agree with the platform', () {
    expect(
      DeviceUtil.isMobile(),
      DeviceUtil.isAndroid() || DeviceUtil.isIos(),
    );
    expect(
      DeviceUtil.isDesktop(),
      DeviceUtil.isMacOs() || DeviceUtil.isWindows() || DeviceUtil.isLinux(),
    );
    expect(DeviceUtil.isApple(), DeviceUtil.isIos() || DeviceUtil.isMacOs());
    if (!kIsWeb) expect(DeviceUtil.isMobileWeb(), isFalse);
  });

  test('does not recurse on the web', () {
    // Every method called itself when compiled to Wasm, until the stack
    // overflowed
    expect(DeviceUtil.isMobileWeb, returnsNormally);
    expect(DeviceUtil.isDesktop, returnsNormally);
  });

  group('debugOverride', () {
    tearDown(() => DeviceUtil.debugOverride = null);

    Map<String, bool> report() => {
          'web': DeviceUtil.isWeb(),
          'mobileWeb': DeviceUtil.isMobileWeb(),
          'mobile': DeviceUtil.isMobile(),
          'android': DeviceUtil.isAndroid(),
          'ios': DeviceUtil.isIos(),
          'desktop': DeviceUtil.isDesktop(),
          'macOs': DeviceUtil.isMacOs(),
          'windows': DeviceUtil.isWindows(),
          'linux': DeviceUtil.isLinux(),
          'apple': DeviceUtil.isApple(),
        };

    Set<String> matching(DeviceUtilOverride override) {
      DeviceUtil.debugOverride = override;
      return {
        for (final entry in report().entries)
          if (entry.value) entry.key,
      };
    }

    test('reports the native platform of the override', () {
      expect(
        matching(const DeviceUtilOverride.native(TargetPlatform.android)),
        {'mobile', 'android'},
      );
      expect(
        matching(const DeviceUtilOverride.native(TargetPlatform.iOS)),
        {'mobile', 'ios', 'apple'},
      );
      expect(
        matching(const DeviceUtilOverride.native(TargetPlatform.macOS)),
        {'desktop', 'macOs', 'apple'},
      );
      expect(
        matching(const DeviceUtilOverride.native(TargetPlatform.windows)),
        {'desktop', 'windows'},
      );
      expect(
        matching(const DeviceUtilOverride.native(TargetPlatform.linux)),
        {'desktop', 'linux'},
      );
      expect(
        matching(const DeviceUtilOverride.native(TargetPlatform.fuchsia)),
        isEmpty,
      );
    });

    test('reports the web of the override', () {
      for (final isMobileWeb in [false, true]) {
        expect(
          matching(DeviceUtilOverride.web(isMobileWeb: isMobileWeb)),
          {'web', if (isMobileWeb) 'mobileWeb'},
        );
      }
      expect(matching(const DeviceUtilOverride.web()), {'web'});
    });

    test('reports the real device again without an override', () {
      final real = report();
      DeviceUtil.debugOverride =
          const DeviceUtilOverride.native(TargetPlatform.fuchsia);
      DeviceUtil.debugOverride = null;
      expect(report(), real);
    });
  });
}
