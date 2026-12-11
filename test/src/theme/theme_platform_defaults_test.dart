import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/util/device_util/device_util.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

// The default theme follows the conventions of the platform: Android shows
// a "more" button as vertical dots and shares with the share icon of
// Android, the other platforms show horizontal dots and the export icon.
void main() {
  tearDown(() => DeviceUtil.debugOverride = null);

  ImpaktfullUiTheme defaultThemeOn(TargetPlatform platform) {
    DeviceUtil.debugOverride = DeviceUtilOverride.native(platform);
    return ImpaktfullUiTheme.getDefault();
  }

  test('Android shows vertical dots and the Android share icon', () {
    final theme = defaultThemeOn(TargetPlatform.android);
    final icons = theme.assets.icons;
    expect(theme.components.actionMenu.assets.more, icons.moreVertical);
    expect(theme.components.metric.assets.more, icons.moreVertical);
    expect(icons.share.icon, PhosphorIcons.shareNetwork);
  });

  for (final platform in [
    TargetPlatform.iOS,
    TargetPlatform.macOS,
    TargetPlatform.windows,
    TargetPlatform.linux,
  ]) {
    test('${platform.name} shows horizontal dots and the export icon', () {
      final theme = defaultThemeOn(platform);
      final icons = theme.assets.icons;
      expect(theme.components.actionMenu.assets.more, icons.moreHorizontal);
      expect(theme.components.metric.assets.more, icons.moreHorizontal);
      expect(icons.share.icon, PhosphorIcons.export);
    });
  }
}
