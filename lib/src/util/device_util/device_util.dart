import 'package:flutter/foundation.dart';

// dart.library.js_interop is available on every web target (JS and Wasm),
// dart.library.html is not available when compiling to Wasm.
import 'device_util_io.dart' if (dart.library.js_interop) 'device_util_web.dart'
    as platform;

/// The device a test pretends to run on, see [DeviceUtil.debugOverride].
@visibleForTesting
class DeviceUtilOverride {
  /// The native platform, or `null` on the web.
  final TargetPlatform? platform;

  /// Whether the web runs in the browser of a phone or a tablet.
  final bool isMobileWeb;

  /// A native app on [platform].
  const DeviceUtilOverride.native(TargetPlatform this.platform)
      : isMobileWeb = false;

  /// A web app, in the browser of a phone or a tablet when [isMobileWeb].
  const DeviceUtilOverride.web({this.isMobileWeb = false}) : platform = null;
}

class DeviceUtil {
  /// Makes every method report the device of the override instead of the
  /// device the code runs on, so a test can check the behaviour of every
  /// platform on one machine. Reset it to `null` in a tear down.
  @visibleForTesting
  static DeviceUtilOverride? debugOverride;

  static bool _isPlatform(TargetPlatform target) =>
      debugOverride!.platform == target;

  // Web
  static bool isWeb() => debugOverride == null
      ? platform.DeviceUtil.isWeb()
      : debugOverride!.platform == null;

  static bool isMobileWeb() => debugOverride == null
      ? platform.DeviceUtil.isMobileWeb()
      : debugOverride!.isMobileWeb;

  // Mobile
  static bool isMobile() => debugOverride == null
      ? platform.DeviceUtil.isMobile()
      : isAndroid() || isIos();

  static bool isAndroid() => debugOverride == null
      ? platform.DeviceUtil.isAndroid()
      : _isPlatform(TargetPlatform.android);

  static bool isIos() => debugOverride == null
      ? platform.DeviceUtil.isIos()
      : _isPlatform(TargetPlatform.iOS);

  // Desktop
  static bool isDesktop() => debugOverride == null
      ? platform.DeviceUtil.isDesktop()
      : isMacOs() || isWindows() || isLinux();

  static bool isMacOs() => debugOverride == null
      ? platform.DeviceUtil.isMacOs()
      : _isPlatform(TargetPlatform.macOS);

  static bool isWindows() => debugOverride == null
      ? platform.DeviceUtil.isWindows()
      : _isPlatform(TargetPlatform.windows);

  static bool isLinux() => debugOverride == null
      ? platform.DeviceUtil.isLinux()
      : _isPlatform(TargetPlatform.linux);

  // General
  static bool isApple() => debugOverride == null
      ? platform.DeviceUtil.isApple()
      : isIos() || isMacOs();
}
