// The classic theme is the promise that an app keeps the look of 0.80 with
// one line. This test holds it to that: it renders the scenes of the docs
// screenshots (`test/src/docs/screenshots/`) with `getClassic()` and
// `getClassicDark()` and compares them with the screenshots of 0.80.1
// (`goldens/classic/`, copied from `docs/assets/screenshots/` of 0.80.1),
// pixel for pixel. Never update these goldens: a difference is a change of
// the classic look. Like every golden it only runs on macOS.
// ignore_for_file: deprecated_member_use_from_same_package

import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../util/docs_screenshot_util.dart';
import '../docs/screenshots/app_and_navigation_screenshots_golden_test.dart'
    as app_and_navigation;
import '../docs/screenshots/buttons_screenshots_golden_test.dart' as buttons;
import '../docs/screenshots/data_and_feedback_screenshots_golden_test.dart'
    as data_and_feedback;
import '../docs/screenshots/inputs_screenshots_golden_test.dart' as inputs;
import '../docs/screenshots/interaction_and_building_blocks_screenshots_golden_test.dart'
    as interaction_and_building_blocks;
import '../docs/screenshots/layout_and_media_screenshots_golden_test.dart'
    as layout_and_media;

/// Every screenshot of the documentation of 0.80.1: one per component and
/// building block of 0.80.1.
const _screenshotsOf0801 = {
  'accordion',
  'adaptive-nav-bar',
  'adaptive-screen',
  'app',
  'asset-widget',
  'auto-complete',
  'auto-layout',
  'avatar',
  'badge',
  'bottom-actions',
  'bottom-navigation',
  'bottom-sheet',
  'button',
  'calendar',
  'card',
  'carousel',
  'chat',
  'checkbox-list-item',
  'checkbox',
  'chip',
  'clamped-fractionally-sized-box',
  'cms-header',
  'color-input-field',
  'color-picker',
  'command-menu',
  'confetti',
  'container',
  'date-input-field',
  'date-picker',
  'date-time-picker',
  'divider',
  'dropdown',
  'file-picker',
  'floating-action-button',
  'fluid-padding',
  'focus-feedback',
  'forget-password',
  'gallery',
  'grid-view',
  'horizontal-tab',
  'hover-feedback',
  'icon-button',
  'image-crop',
  'input-field',
  'introduction',
  'licenses',
  'line-chart',
  'list-item',
  'list-view',
  'loading-error-data',
  'loading-indicator',
  'login',
  'markdown',
  'master-detail',
  'metric',
  'modal',
  'nav-bar',
  'network-image',
  'not-found',
  'notification-badge',
  'notification',
  'number-input',
  'option-selector',
  'pagination',
  'password-strength-indicator',
  'pin-code',
  'placeholder',
  'progress-indicator',
  'radio-button-list-item',
  'radio-button',
  'refresh-indicator',
  'register',
  'responsive-layout',
  'responsive-row',
  'screen',
  'section-title',
  'segmented-control',
  'selectable-list-item',
  'separated-column',
  'sidebar-navigation',
  'skeleton',
  'slider',
  'snacky-configurator',
  'stepper',
  'switch-list-item',
  'switch',
  'tab-bar',
  'table',
  'theme',
  'time-picker',
  'tooltip',
  'touch-feedback',
  'unified-screen-layout',
  'verify-register-code',
  'virtual-keyboard',
  'wrap',
  'wysiwyg',
};

/// The screenshots of 0.80.1 that the classic theme does not match, with the
/// reason. Only a difference that is on purpose belongs here.
const _excluded = <String, String>{};

/// The scenes whose panel changed size since 0.80.1, at their size of 0.80.1.
const _sizesOf0801 = {
  // The input fields of the default theme of 0.81.0 are higher.
  'date-input-field': Size(360, 216),
};

void main() {
  runDocsScreenshotScenes(
    DocsScreenshotScenes(
      description: 'the classic theme looks like 0.80.1:',
      directory: 'goldens/classic',
      themes: [
        ImpaktfullUiTheme.getClassic(),
        ImpaktfullUiTheme.getClassicDark(),
      ],
      include: (name) =>
          _screenshotsOf0801.contains(name) && !_excluded.containsKey(name),
      sizes: _sizesOf0801,
    ),
    () {
      app_and_navigation.main();
      buttons.main();
      data_and_feedback.main();
      inputs.main();
      interaction_and_building_blocks.main();
      layout_and_media.main();
    },
  );
}
