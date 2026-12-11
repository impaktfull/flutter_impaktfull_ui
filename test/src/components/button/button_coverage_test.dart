import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/util/device_util/device_util.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

const _hover = ImpaktfullUiButtonStateColorTheme(
  background: Color(0xFF00000A),
);
const _pressed = ImpaktfullUiButtonStateColorTheme(
  background: Color(0xFF00000B),
);

ImpaktfullUiButtonTheme get _defaultTheme =>
    ImpaktfullUiTheme.getDefault().components.button;

/// The theme of a primary button with the given hover and pressed colours.
ImpaktfullUiButtonTheme _stateTheme({
  required ImpaktfullUiButtonStateColorTheme? pressed,
}) {
  final theme = _defaultTheme;
  final colors = theme.colors;
  return theme.copyWith(
    colors: ImpaktfullUiButtonColorTheme(
      primary: const Color(0xFF000001),
      primaryBorder: colors.primaryBorder,
      secondary: colors.secondary,
      secondaryBorder: colors.secondaryBorder,
      tertiary: colors.tertiary,
      tertiaryBorder: colors.tertiaryBorder,
      destructive: colors.destructive,
      destructiveBorder: colors.destructiveBorder,
      raisedBackground: colors.raisedBackground,
      primaryHover: _hover,
      primaryPressed: pressed,
    ),
  );
}

Finder get _touchFeedback => find.descendant(
      of: find.byType(ImpaktfullUiButton),
      matching: find.byType(ImpaktfullUiTouchFeedback),
    );

void main() {
  testWidgets('shows the leading and trailing child next to the title',
      (tester) async {
    await pumpAndSettleComponent(
      tester,
      Center(
        child: ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.primary,
          title: 'Save',
          leadingChild: const Text('Leading'),
          trailingChild: const Text('Trailing'),
          onTap: () {},
        ),
      ),
    );
    final title = tester.getCenter(find.text('Save'));
    expect(tester.getCenter(find.text('Leading')).dx, lessThan(title.dx));
    expect(tester.getCenter(find.text('Trailing')).dx, greaterThan(title.dx));
  });

  testWidgets('a raised button handles a ButtonActivateIntent', (tester) async {
    var taps = 0;
    await pumpAndSettleComponent(
      tester,
      Center(
        child: ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.primary,
          title: 'Save',
          theme: _defaultTheme.copyWith(
            config: const ImpaktfullUiButtonConfig(isRaised: true),
          ),
          onTap: () => taps++,
        ),
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    final focused = FocusManager.instance.primaryFocus!.context!;
    Actions.invoke(focused, const ButtonActivateIntent());
    await tester.pump();
    expect(taps, 1);
  });

  testWidgets('a press ends when the theme loses its pressed colours during it',
      (tester) async {
    Widget build(ImpaktfullUiButtonTheme theme) => Center(
          child: ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.primary,
            title: 'Save',
            theme: theme,
            onTap: () {},
          ),
        );
    await pumpAndSettleComponent(tester, build(_stateTheme(pressed: _pressed)));
    expect(
      tester.widget<ImpaktfullUiTouchFeedback>(_touchFeedback).color,
      const Color(0xFF000001),
    );

    final gesture = await tester.startGesture(
      tester.getCenter(find.text('Save')),
      kind: PointerDeviceKind.touch,
    );
    await tester.pump();
    expect(
      tester.widget<ImpaktfullUiTouchFeedback>(_touchFeedback).color,
      _pressed.background,
    );

    // The theme loses its pressed colours while the button is pressed.
    await pumpComponent(tester, build(_stateTheme(pressed: null)));
    expect(
      tester.widget<ImpaktfullUiTouchFeedback>(_touchFeedback).color,
      const Color(0xFF000001),
    );

    // The pressed colours come back: the button is no longer pressed.
    await pumpComponent(tester, build(_stateTheme(pressed: _pressed)));
    expect(
      tester.widget<ImpaktfullUiTouchFeedback>(_touchFeedback).color,
      const Color(0xFF000001),
    );

    await gesture.up();
    await tester.pumpAndSettle();
    expect(
      tester.widget<ImpaktfullUiTouchFeedback>(_touchFeedback).color,
      const Color(0xFF000001),
    );
  });

  testWidgets('vibrateOnTap gives haptic feedback on mobile', (tester) async {
    DeviceUtil.debugOverride =
        const DeviceUtilOverride.native(TargetPlatform.android);
    addTearDown(() => DeviceUtil.debugOverride = null);
    final platformCalls = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        platformCalls.add(call);
        return null;
      },
    );
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null));
    var taps = 0;
    await pumpAndSettleComponent(
      tester,
      Center(
        child: ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.primary,
          title: 'Save',
          theme: _defaultTheme.copyWith(
            config: const ImpaktfullUiButtonConfig(vibrateOnTap: true),
          ),
          onTap: () => taps++,
        ),
      ),
    );
    platformCalls.clear();
    await tester.tap(find.text('Save'));
    await tester.pump();
    expect(taps, 1);
    final haptics = platformCalls
        .where((call) => call.method == 'HapticFeedback.vibrate')
        .toList();
    expect(haptics, isNotEmpty);
  });

  testWidgets('a theme without shadows draws no shadow', (tester) async {
    final theme = _defaultTheme;
    await pumpAndSettleComponent(
      tester,
      Center(
        child: ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.primary,
          title: 'Save',
          theme: ImpaktfullUiButtonTheme(
            colors: theme.colors,
            dimens: theme.dimens,
            durations: theme.durations,
            textStyles: theme.textStyles,
            config: theme.config,
          ),
          onTap: () {},
        ),
      ),
    );
    expect(
      tester.widget<ImpaktfullUiTouchFeedback>(_touchFeedback).shadow,
      isEmpty,
    );
  });
}
