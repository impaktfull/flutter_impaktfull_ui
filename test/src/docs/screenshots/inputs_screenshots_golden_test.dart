import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/auto_complete/widget/auto_complete_overlay.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../util/docs_screenshot_util.dart';
import '../../../util/golden_test_util.dart';

void main() {
  setUp(() => setupComponentTest());

  final icons = ImpaktfullUiTheme.getDefault().assets.icons;

  docsScreenshot(
    'input-field',
    size: const Size(360, 256),
    builder: () => ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        ImpaktfullUiInputField(
          label: 'Email',
          value: 'jane.doe@example.com',
          leadingIcon:
              const ImpaktfullUiAsset.icon(PhosphorIconsRegular.envelope),
          hint: 'We never share your email',
          onChanged: _noopValue,
        ),
        ImpaktfullUiInputField(
          label: 'Password',
          value: 'secret',
          obscureText: true,
          error: 'Use at least 8 characters',
          onChanged: _noopValue,
        ),
      ],
    ),
  );

  docsScreenshot(
    'auto-complete',
    size: const Size(360, 316),
    builder: () => ImpaktfullUiAutoLayout.vertical(
      spacing: 8,
      children: [
        ImpaktfullUiAutoComplete<String>(
          placeholder: 'Search a country',
          noDataLabel: 'No countries found',
          leadingBuilder: () => ImpaktfullUiAssetWidget(
            asset: icons.search,
            size: 20,
          ),
          topBuilder: () => const [
            ImpaktfullUiBadge(
              type: ImpaktfullUiBadgeType.neutral,
              title: 'France',
            ),
            ImpaktfullUiBadge(
              type: ImpaktfullUiBadgeType.neutral,
              title: 'Spain',
            ),
          ],
          onSearchChanged: (query) => [],
          itemBuilder: (context, item, index, controller) => Text(item),
        ),
        // The results open in an overlay of the app, shown inline here.
        SizedBox(
          height: 172,
          child: ImpaktfullUiAutoCompleteOverlay<String>(
            initialSearchQuery: '',
            onSearchChanged: (query) =>
                ['Belgium', 'Germany', 'The Netherlands'],
            itemBuilder: (context, item, index) =>
                ImpaktfullUiSimpleListItem(title: item, onTap: _noop),
            noDataLabel: 'No countries found',
            isShownAboveInputField: false,
            debounceDuration: Duration.zero,
          ),
        ),
      ],
    ),
  );

  docsScreenshot(
    'number-input',
    size: const Size(360, 220),
    builder: () => ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        ImpaktfullUiNumberInput<int>(
          label: 'Quantity',
          value: 2,
          min: 0,
          max: 10,
          onChanged: _noopValue,
        ),
        ImpaktfullUiNumberInput<double>(
          label: 'Price',
          value: 12.5,
          step: 0.5,
          onChanged: _noopValue,
        ),
      ],
    ),
  );

  docsScreenshot(
    'pin-code',
    size: const Size(320, 420),
    builder: () => const ImpaktfullUiPinCode(
      code: '12',
      length: 4,
      onChanged: _noopValue,
      onSubmitted: _noopValue,
    ),
  );

  docsScreenshot(
    'password-strength-indicator',
    size: const Size(360, 140),
    builder: () => const ImpaktfullUiPasswordStrengthIndicator(
      strengthIndicatorIndex: 2,
      requirements: [
        ImpaktfullUiPasswordStrengthIndicatorRequirement(
          requirement: 'At least 8 characters',
          isMet: true,
        ),
        ImpaktfullUiPasswordStrengthIndicatorRequirement(
          requirement: 'At least 1 number',
          isMet: true,
        ),
        ImpaktfullUiPasswordStrengthIndicatorRequirement(
          requirement: 'At least 1 special character',
          isMet: false,
        ),
      ],
    ),
  );

  docsScreenshot(
    'checkbox',
    size: const Size(200, 96),
    builder: () => const ImpaktfullUiAutoLayout.horizontal(
      spacing: 24,
      mainAxisSize: MainAxisSize.min,
      children: [
        ImpaktfullUiCheckbox(value: false, onChanged: _noopValue),
        ImpaktfullUiCheckbox(value: true, onChanged: _noopValue),
        ImpaktfullUiCheckbox.indeterminate(value: null, onChanged: _noopValue),
      ],
    ),
  );

  docsScreenshot(
    'checkbox-list-item',
    size: const Size(360, 234),
    builder: () => ImpaktfullUiAutoLayout.vertical(
      children: [
        ImpaktfullUiCheckboxListItem(
          title: 'Email notifications',
          subtitle: 'A summary of your week',
          leading: const ImpaktfullUiAsset.icon(PhosphorIconsRegular.envelope),
          value: true,
          onChanged: _noopValue,
        ),
        const ImpaktfullUiCheckboxListItem(
          title: 'Push notifications',
          value: false,
          onChanged: _noopValue,
        ),
        const ImpaktfullUiCheckboxListItem(
          title: 'SMS notifications',
          value: false,
          onChanged: null,
        ),
      ],
    ),
  );

  docsScreenshot(
    'radio-button',
    size: const Size(160, 96),
    builder: () => const ImpaktfullUiAutoLayout.horizontal(
      spacing: 24,
      mainAxisSize: MainAxisSize.min,
      children: [
        ImpaktfullUiRadioButton<int>(
          value: 1,
          groupValue: 1,
          onChanged: _noopValue,
        ),
        ImpaktfullUiRadioButton<int>(
          value: 2,
          groupValue: 1,
          onChanged: _noopValue,
        ),
      ],
    ),
  );

  docsScreenshot(
    'radio-button-list-item',
    size: const Size(360, 248),
    builder: () => const ImpaktfullUiAutoLayout.vertical(
      children: [
        ImpaktfullUiRadioButtonListItem<String>(
          title: 'Standard delivery',
          subtitle: '3 to 5 working days',
          value: 'standard',
          groupValue: 'standard',
          onChanged: _noopValue,
        ),
        ImpaktfullUiRadioButtonListItem<String>(
          title: 'Express delivery',
          subtitle: 'Tomorrow',
          value: 'express',
          groupValue: 'standard',
          onChanged: _noopValue,
        ),
        ImpaktfullUiRadioButtonListItem<String>(
          title: 'Pick up in store',
          value: 'store',
          groupValue: 'standard',
          onChanged: null,
        ),
      ],
    ),
  );

  docsScreenshot(
    'switch',
    size: const Size(240, 100),
    builder: () => const ImpaktfullUiAutoLayout.horizontal(
      spacing: 24,
      mainAxisSize: MainAxisSize.min,
      children: [
        ImpaktfullUiSwitch(value: false, onChanged: _noopValue),
        ImpaktfullUiSwitch(value: true, onChanged: _noopValue),
        ImpaktfullUiSwitch(value: true, onChanged: null),
      ],
    ),
  );

  docsScreenshot(
    'switch-list-item',
    size: const Size(360, 256),
    builder: () => ImpaktfullUiAutoLayout.vertical(
      children: [
        ImpaktfullUiSwitchListItem(
          title: 'Dark mode',
          subtitle: 'Follows the system by default',
          leading: const ImpaktfullUiAsset.icon(PhosphorIconsRegular.moon),
          value: true,
          onChanged: _noopValue,
        ),
        const ImpaktfullUiSwitchListItem(
          title: 'Notifications',
          value: false,
          onChanged: _noopValue,
        ),
        const ImpaktfullUiSwitchListItem(
          title: 'Location',
          value: false,
          onChanged: null,
        ),
      ],
    ),
  );

  docsScreenshot(
    'selectable-list-item',
    size: const Size(360, 252),
    builder: () => ImpaktfullUiAutoLayout.vertical(
      children: [
        ImpaktfullUiSelectableListItem(
          title: 'English',
          subtitle: 'United Kingdom',
          leading: const ImpaktfullUiAsset.icon(PhosphorIconsRegular.globe),
          isSelected: true,
          onChanged: _noopValue,
        ),
        const ImpaktfullUiSelectableListItem(
          title: 'Nederlands',
          subtitle: 'Belgium',
          isSelected: false,
          onChanged: _noopValue,
        ),
        const ImpaktfullUiSelectableListItem(
          title: 'Français',
          isSelected: false,
        ),
      ],
    ),
  );

  docsScreenshot(
    'slider',
    size: const Size(360, 184),
    builder: () => ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        const ImpaktfullUiSlider(
          value: 30,
          min: 0,
          max: 100,
          onChanged: _noopValue,
        ),
        SizedBox(
          height: 72,
          child: ImpaktfullUiSlider(
            value: 60,
            min: 0,
            max: 100,
            legendAlignment: ImpaktfullUiSliderLegendAlignment.aboveSlider,
            legendBuilder: (context, value) => Center(
              child: Text(
                '${value.toStringAsFixed(0)}%',
                style: ImpaktfullUiTheme.of(context)
                    .textStyles
                    .onCanvas
                    .text
                    .small,
              ),
            ),
            onChanged: _noopValue,
          ),
        ),
      ],
    ),
  );

  docsScreenshot(
    'range-slider',
    size: const Size(360, 150),
    builder: () => const ImpaktfullUiAutoLayout.vertical(
      children: [
        ImpaktfullUiRangeSlider(
          value: RangeValues(20, 80),
          min: 0,
          max: 100,
          onChanged: _noopValue,
        ),
        ImpaktfullUiRangeSlider(
          value: RangeValues(40, 60),
          min: 0,
          max: 100,
          divisions: 10,
          onChanged: _noopValue,
        ),
      ],
    ),
  );

  docsScreenshot(
    'rating',
    size: const Size(320, 110),
    builder: () => const ImpaktfullUiAutoLayout.vertical(
      spacing: 12,
      children: [
        ImpaktfullUiRating(value: 4, onChanged: _noopValue),
        ImpaktfullUiRating(
          value: 3.5,
          allowHalf: true,
          size: ImpaktfullUiRatingSize.small,
          onChanged: null,
        ),
      ],
    ),
  );

  docsScreenshot(
    'tag-input-field',
    size: const Size(360, 200),
    builder: () => ImpaktfullUiTagInputField(
      label: 'Topics',
      placeholder: 'Add a topic',
      hint: 'Press enter or a comma to add a topic',
      value: const ['flutter', 'dart', 'accessibility'],
      onChanged: _noopValue,
    ),
  );

  docsScreenshot(
    'dropdown',
    size: const Size(300, 250),
    alignment: Alignment.topLeft,
    pumpBeforeTest: (tester) async {
      await tester.pumpAndSettle();
      for (final button
          in find.byType(ImpaktfullUiButton).evaluate().toList()) {
        await tester.tap(find.byWidget(button.widget));
        await tester.pumpAndSettle();
      }
    },
    builder: () => ImpaktfullUiDropdown<String>.builder(
      buttonTitle: 'Sort by',
      items: const [
        ImpaktfullUiDropdownItem(title: 'Name', value: 'name'),
        ImpaktfullUiDropdownItem(title: 'Date added', value: 'date'),
        ImpaktfullUiDropdownItem(title: 'Price', value: 'price'),
      ],
      noDataLabel: 'No options',
      childWidth: 200,
      alignment: ImpaktfullUiDropdownAlignment.bottomLeft,
      height: 160,
      itemBuilder: (context, item, index, controller) =>
          ImpaktfullUiSimpleListItem(title: item.title, onTap: _noop),
    ),
  );

  docsScreenshot(
    'option-selector',
    size: const Size(320, 220),
    builder: () => const ImpaktfullUiOptionSelector<String>(
      options: ['Belgium', 'France', 'The Netherlands'],
      value: 'France',
    ),
  );

  docsScreenshot(
    'color-input-field',
    size: const Size(360, 208),
    builder: () => ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        ImpaktfullUiColorInputField(
          label: 'Primary color',
          initialColor: const Color(0xFF7F5AF0),
          onChanged: _noopValue,
        ),
        ImpaktfullUiColorInputField(
          label: 'Overlay color',
          initialColor: const Color(0x80000000),
          alphaEnabled: true,
          onChanged: _noopValue,
        ),
      ],
    ),
  );

  docsScreenshot(
    'color-picker',
    size: const Size(360, 150),
    builder: () => ImpaktfullUiColorPicker(
      selectedColor: Colors.blue,
      showActiveColor: true,
      onChanged: _noopValue,
    ),
  );

  docsScreenshot(
    'date-input-field',
    size: const Size(360, 224),
    builder: () => ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        ImpaktfullUiDateInputField(
          label: 'Birthday',
          value: DateTime(1990, 3, 14),
          hint: 'Your date of birth',
          onChanged: _noopValue,
        ),
        ImpaktfullUiDateInputField(
          label: 'Start date',
          value: null,
          placeholder: 'Select a date',
          onChanged: _noopValue,
        ),
      ],
    ),
  );

  docsScreenshot(
    'date-picker',
    size: const Size(360, 380),
    builder: () => ImpaktfullUiDatePicker.range(
      selectedStartDate: DateTime(2026, 3, 9),
      selectedEndDate: DateTime(2026, 3, 14),
      onStartDateChanged: _noopValue,
      onEndDateChanged: _noopValue,
    ),
  );

  docsScreenshot(
    'date-time-picker',
    size: const Size(360, 470),
    builder: () => ImpaktfullUiDateTimePicker(
      value: DateTime(2026, 3, 14, 14, 30),
      onChanged: _noopValue,
    ),
  );

  docsScreenshot(
    'time-picker',
    size: const Size(320, 130),
    builder: () => const SizedBox(
      width: 280,
      child: ImpaktfullUiTimePicker(
        label: 'Start time',
        value: TimeOfDay(hour: 14, minute: 30),
        onChanged: _noopValue,
      ),
    ),
  );

  docsScreenshot(
    'file-picker',
    size: const Size(400, 318),
    builder: () => const ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        ImpaktfullUiFilePicker(
          title: 'Click to upload',
          subtitle: 'SVG, PNG, JPG or GIF (max. 800x400px)',
          onTap: _noop,
        ),
        ImpaktfullUiFilePicker(
          data: ImpaktfullUiFilePickerData(
            title: 'invoice-march.pdf',
            subtitle: 'Uploading',
            size: 1536000,
            progress: 0.4,
          ),
          onDeleteTapped: _noop,
        ),
      ],
    ),
  );

  docsScreenshot(
    'virtual-keyboard',
    size: const Size(548, 240),
    builder: () => TickerMode(
      enabled: false,
      child: ImpaktfullUiVirtualKeyboard(
        controller: ImpaktfullUiVirtualKeyboardTextEditController(
          text: 'Hello world',
          config: ImpaktfullUiVirtualQwertyKeyboardConfig(),
        ),
        width: 500,
      ),
    ),
  );

  docsScreenshot(
    'wysiwyg',
    size: const Size(448, 354),
    builder: () => const ImpaktfullUiWysiwyg(
      value: '# Release notes\n\nThe **new dashboard** is _faster_ than '
          'ever.\n\n- Dark mode\n- Keyboard shortcuts',
      onChanged: _noopValue,
    ),
  );
}

void _noop() {}

void _noopValue(Object? _) {}
