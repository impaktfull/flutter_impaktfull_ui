// Docs screenshots: Interaction and building blocks.
//
// Every `docsScreenshot('<name>', ...)` below renders one component (or
// building block) in the default theme, light and dark side by side, to
// `docs/assets/screenshots/<name>.png`. The comment above each scene says
// where that image is used:
// - Docs: the page of the documentation (docs.page) that shows it.
// - README: the README image that `tool/readme/build_readme_images.sh` cuts
//   from it (the hero image, the component tour or the building blocks).
// - Classic theme: `test/src/theme/classic_theme_golden_test.dart` renders
//   the same scene with `getClassic()` and compares it with the screenshot of
//   0.80.1, so change a scene of 0.80.1 only together with its golden there.
//
// Regenerate the images with `flutter test --update-goldens
// test/src/docs/screenshots/` on macOS (after `flutter pub upgrade`), look at
// them, and run `tool/readme/build_readme_images.sh` when a README image
// comes from a scene you changed.

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../util/docs_screenshot_util.dart';
import '../../../util/golden_test_util.dart';

/// One panel of a building block: the size of a phone.
const _phoneSize = Size(390, 760);

void main() {
  setUp(() => setupComponentTest());

  // --------------------------------------------------------------------------
  // touch-feedback
  // Docs: docs/components/touch-feedback.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'touch-feedback',
    size: const Size(340, 210),
    // "Notifications" is hovered.
    pumpBeforeTest: (tester) => _hoverAll(tester, find.text('Notifications')),
    builder: () => const ImpaktfullUiAutoLayout.vertical(
      spacing: 8,
      children: [
        _TouchFeedbackRow(icon: PhosphorIconsRegular.user, title: 'Profile'),
        _TouchFeedbackRow(
          icon: PhosphorIconsRegular.bell,
          title: 'Notifications',
        ),
        _TouchFeedbackRow(icon: PhosphorIconsRegular.lock, title: 'Privacy'),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // hover-feedback
  // Docs: docs/components/hover-feedback.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'hover-feedback',
    size: const Size(340, 120),
    // The second card is hovered.
    pumpBeforeTest: (tester) =>
        _hoverAll(tester, find.byKey(const ValueKey('hovered'))),
    builder: () => const ImpaktfullUiAutoLayout.horizontal(
      spacing: 16,
      mainAxisSize: MainAxisSize.min,
      children: [
        _HoverCard(key: ValueKey('idle')),
        _HoverCard(key: ValueKey('hovered')),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // focus-feedback
  // Docs: docs/components/focus-feedback.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'focus-feedback',
    size: const Size(340, 120),
    builder: () => const ImpaktfullUiAutoLayout.horizontal(
      spacing: 24,
      mainAxisSize: MainAxisSize.min,
      children: [
        _FocusBox(hasFocus: true, title: 'Focused'),
        _FocusBox(hasFocus: false, title: 'Not focused'),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // login
  // Docs: docs/building-blocks/login.mdx
  // README: the hero image, the building blocks image
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'login',
    size: _phoneSize,
    padding: EdgeInsets.zero,
    builder: () => _phone(
      ImpaktfullUiScreen(
        child: ImpaktfullUiBBLogin(
          email: 'jane.doe@example.com',
          password: 'correct-horse',
          onEmailChanged: (_) {},
          onPasswordChanged: (_) {},
          onLoginTapped: () async {},
          onRegisterTapped: _noop,
        ),
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // register
  // Docs: docs/building-blocks/register.mdx
  // README: the building blocks image
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'register',
    size: _phoneSize,
    padding: EdgeInsets.zero,
    builder: () => _phone(
      ImpaktfullUiScreen(
        child: ImpaktfullUiBBRegister(
          email: 'jane.doe@example.com',
          password: 'correct-horse',
          onEmailChanged: (_) {},
          onPasswordChanged: (_) {},
          onRegisterTapped: () async {},
          onBackToLoginTapped: _noop,
        ),
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // forget-password
  // Docs: docs/building-blocks/forget-password.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'forget-password',
    size: _phoneSize,
    padding: EdgeInsets.zero,
    builder: () => _phone(
      ImpaktfullUiScreen(
        child: ImpaktfullUiBBForgetPassword(
          email: 'jane.doe@example.com',
          onEmailChanged: (_) {},
          onResetPasswordTapped: () async {},
          onBackToLoginTapped: _noop,
        ),
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // verify-register-code
  // Docs: docs/building-blocks/verify-register-code.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'verify-register-code',
    size: _phoneSize,
    padding: EdgeInsets.zero,
    builder: () => _phone(
      ImpaktfullUiScreen(
        child: ImpaktfullUiBBVerifyRegisterCode(
          code: '482913',
          onCodeChanged: (_) {},
          onVerifyCodeTapped: () async {},
          onBackTapped: _noop,
        ),
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // not-found
  // Docs: docs/building-blocks/not-found.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'not-found',
    size: _phoneSize,
    padding: EdgeInsets.zero,
    builder: () => _phone(
      const ImpaktfullUiScreen(
        child: ImpaktfullUiBBNotFound(
          actions: [
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.secondary,
              title: 'Go back',
              onTap: _noop,
            ),
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.primary,
              title: 'Home',
              onTap: _noop,
            ),
          ],
        ),
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // licenses
  // Docs: docs/building-blocks/licenses.mdx
  // README: the building blocks image
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  group('licenses', () {
    setUp(() {
      LicenseRegistry.reset();
      LicenseRegistry.addLicense(
        () => Stream.fromIterable([
          for (final (package, license) in [
            ('cross_file', _bsdLicense),
            ('flutter', _bsdLicense),
            ('impaktfull_ui', _mitLicense),
            ('intl', _bsdLicense),
            ('phosphoricons_flutter', _mitLicense),
            ('url_launcher', _bsdLicense),
            ('vector_graphics', _bsdLicense),
          ])
            LicenseEntryWithLineBreaks([package], license),
        ]),
      );
    });
    tearDown(LicenseRegistry.reset);

    docsScreenshot(
      'licenses',
      size: _phoneSize,
      padding: EdgeInsets.zero,
      // impaktfull_ui is expanded in both panels, to show a license text.
      pumpBeforeTest: (tester) async {
        await tester.pumpAndSettle();
        final title = find.text('impaktfull_ui');
        for (var i = title.evaluate().length - 1; i >= 0; i--) {
          await tester.tap(title.at(i), warnIfMissed: false);
          await tester.pumpAndSettle();
        }
      },
      builder: () => _phone(ImpaktfullUiBBLicenses(onBackTapped: _noop)),
    );
  });
}

void _noop() {}

const _mitLicense = 'MIT License\n\n'
    'Copyright (c) 2024 impaktfull\n\n'
    'Permission is hereby granted, free of charge, to any person obtaining a '
    'copy of this software and associated documentation files, to deal in '
    'the Software without restriction.';

const _bsdLicense = 'BSD 3-Clause License\n\n'
    'Redistribution and use in source and binary forms, with or without '
    'modification, are permitted provided that the conditions are met.';

/// Hovers every widget that [finder] finds with a mouse of its own: one per
/// panel, so the light and the dark panel both show the hovered state.
Future<void> _hoverAll(WidgetTester tester, Finder finder) async {
  await tester.pumpAndSettle();
  final count = finder.evaluate().length;
  for (var i = 0; i < count; i++) {
    final mouse = TestGesture(
      dispatcher: tester.sendEventToBinding,
      kind: PointerDeviceKind.mouse,
      pointer: 100 + i,
      device: 100 + i,
    );
    await mouse.addPointer(location: Offset.zero);
    await mouse.moveTo(tester.getCenter(finder.at(i)));
  }
  await tester.pumpAndSettle();
}

/// A building block fills the panel, with the media query of a phone.
Widget _phone(Widget child) => SizedBox.fromSize(
      size: _phoneSize,
      child: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(size: _phoneSize),
          child: child,
        ),
      ),
    );

class _TouchFeedbackRow extends StatelessWidget {
  final IconData icon;
  final String title;

  const _TouchFeedbackRow({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiTouchFeedback(
      color: theme.colors.card,
      border: Border.all(color: theme.colors.border),
      borderRadius: BorderRadius.circular(8),
      onTap: _noop,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: ImpaktfullUiAutoLayout.horizontal(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: theme.colors.text),
            Expanded(
                child: Text(title, style: theme.textStyles.onCard.text.medium)),
            Icon(
              PhosphorIconsRegular.caretRight,
              size: 16,
              color: theme.colors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}

class _HoverCard extends StatelessWidget {
  const _HoverCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiHoverFeedback(
      builder: (context, isHovered) => ImpaktfullUiContainer(
        width: 130,
        height: 56,
        color: isHovered ? theme.colors.accent : theme.colors.card,
        border: Border.all(
          color: isHovered ? theme.colors.accent : theme.colors.border,
        ),
        borderRadius: BorderRadius.circular(8),
        child: Center(
          child: Text(
            isHovered ? 'Hovered' : 'Hover me',
            style: isHovered
                ? theme.textStyles.onAccent.text.medium
                : theme.textStyles.onCard.text.medium,
          ),
        ),
      ),
    );
  }
}

class _FocusBox extends StatelessWidget {
  final bool hasFocus;
  final String title;

  const _FocusBox({
    required this.hasFocus,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiFocusFeedback(
      hasFocus: hasFocus,
      borderRadius: BorderRadius.circular(8),
      child: ImpaktfullUiContainer(
        width: 130,
        height: 56,
        color: theme.colors.card,
        border: Border.all(color: theme.colors.border),
        borderRadius: BorderRadius.circular(8),
        child: Center(
          child: Text(title, style: theme.textStyles.onCard.text.medium),
        ),
      ),
    );
  }
}
