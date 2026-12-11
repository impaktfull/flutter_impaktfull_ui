import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/src/util/device_util/device_util.dart';
import 'package:impaktfull_ui/src/util/vibrate/vibrate.dart';

void main() {
  tearDown(() => DeviceUtil.debugOverride = null);

  /// The haptic feedback types that every method of [Vibrate] sends.
  Future<List<Object?>> hapticFeedback(WidgetTester tester) async {
    final calls = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        calls.add(call);
        return null;
      },
    );
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null));

    Vibrate.vibrate();
    Vibrate.vibrateMedium();
    Vibrate.vibrateHeavy();
    Vibrate.vibrateSelection();
    await tester.pump();

    return calls
        .where((e) => e.method == 'HapticFeedback.vibrate')
        .map((e) => e.arguments)
        .toList();
  }

  testWidgets('does not send haptic feedback on the device of the test host',
      (tester) async {
    expect(DeviceUtil.isMobile(), isFalse);
    expect(await hapticFeedback(tester), isEmpty);
  });

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('sends haptic feedback on ${platform.name}', (tester) async {
      DeviceUtil.debugOverride = DeviceUtilOverride.native(platform);
      expect(await hapticFeedback(tester), [
        'HapticFeedbackType.lightImpact',
        'HapticFeedbackType.mediumImpact',
        'HapticFeedbackType.heavyImpact',
        'HapticFeedbackType.selectionClick',
      ]);
    });
  }

  for (final override in [
    const DeviceUtilOverride.native(TargetPlatform.macOS),
    const DeviceUtilOverride.web(isMobileWeb: true),
  ]) {
    testWidgets(
        'does not send haptic feedback on ${override.platform?.name ?? 'the web'}',
        (tester) async {
      DeviceUtil.debugOverride = override;
      expect(await hapticFeedback(tester), isEmpty);
    });
  }
}
