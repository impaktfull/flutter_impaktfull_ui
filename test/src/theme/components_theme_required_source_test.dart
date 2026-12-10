// Reads the sources with dart:io, so it only runs on the Dart VM.
@TestOn('vm')
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The parameters `ImpaktfullUiComponentsTheme(...)` required in 0.80.1.
///
/// A component theme added later is optional, with a default, so code that
/// creates the class itself keeps compiling (see `iconButton` or `kbd`).
/// Making one of these optional is fine; adding one is a breaking change.
const _requiredIn0801 = {
  'accordion',
  'autoComplete',
  'avatar',
  'badge',
  'bbLicenses',
  'bottomActions',
  'bottomNavigation',
  'bottomNavigationItem',
  'bottomSheet',
  'button',
  'calendar',
  'card',
  'chat',
  'checkbox',
  'cmsHeader',
  'colorInputField',
  'colorPicker',
  'commandMenu',
  'confetti',
  'dateInputField',
  'datePicker',
  'dateTimePicker',
  'divider',
  'dropdown',
  'filePicker',
  'floatingActionButton',
  'fluidPadding',
  'gallery',
  'gridView',
  'horizontalTab',
  'horizontalTabs',
  'imageCrop',
  'inputField',
  'introduction',
  'lineChart',
  'listItem',
  'listView',
  'loadingErrorData',
  'loadingIndicator',
  'markdown',
  'metric',
  'modal',
  'navBar',
  'networkImage',
  'notification',
  'notificationBadge',
  'numberInput',
  'optionSelector',
  'pagination',
  'passwordStrengthIndicator',
  'pinCode',
  'placeholder',
  'progressIndicator',
  'radioButton',
  'radioButtonListItem',
  'refreshIndicator',
  'responsiveLayout',
  'screen',
  'sectionTitle',
  'segmentedControl',
  'selectableListItem',
  'separatedColumn',
  'sidebarNavigation',
  'sidebarNavigationItem',
  'simpleListItem',
  'skeleton',
  'slider',
  'snackyConfigurator',
  'stepper',
  'switchListItem',
  'switchTheme',
  'tabBar',
  'tabBarItem',
  'table',
  'tableHeader',
  'tableHeaderItem',
  'tableRow',
  'tableRowItem',
  'timePicker',
  'tooltip',
  'unifiedScreenLayout',
  'virtualKeyboard',
  'wysiwyg',
};

void main() {
  test('a new component theme is not a required parameter', () {
    final source =
        File('lib/src/theme/component_theme.dart').readAsStringSync();
    final start = source.indexOf('  ImpaktfullUiComponentsTheme({');
    expect(start, isNot(-1));
    final end = source.indexOf('})', start);
    final required = RegExp(r'required this\.(\w+)')
        .allMatches(source.substring(start, end))
        .map((match) => match.group(1)!)
        .toSet();
    expect(
      required.difference(_requiredIn0801),
      isEmpty,
      reason: 'Make a new component theme optional with a default, like '
          'iconButton, so creating ImpaktfullUiComponentsTheme does not break.',
    );
  });
}
