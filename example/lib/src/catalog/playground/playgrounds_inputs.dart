import 'dart:math' as math;

import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/knob.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/playground.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/playground_icon.dart';
import 'package:material_ui/material_ui.dart';

/// Holds a value of a preview that is not a knob: the text typed in an input
/// field of the preview.
class PlaygroundState<T> extends StatefulWidget {
  final T initialValue;
  final Widget Function(
    BuildContext context,
    T value,
    ValueChanged<T> onChanged,
  ) builder;

  const PlaygroundState({
    required this.initialValue,
    required this.builder,
    super.key,
  });

  @override
  State<PlaygroundState<T>> createState() => _PlaygroundStateState<T>();
}

class _PlaygroundStateState<T> extends State<PlaygroundState<T>> {
  late T _value = widget.initialValue;

  @override
  Widget build(BuildContext context) => widget.builder(
      context, _value, (value) => setState(() => _value = value));
}

String? _orNull(String value) => value.isEmpty ? null : value;

class InputFieldPlayground extends CatalogPlayground {
  final label = const TextKnob('Label', 'Email');
  final placeholder = const TextKnob('Placeholder', 'you@company.com');
  final hint = const TextKnob('Hint', 'We never share your email.');
  final error = const TextKnob('Error', '');
  final leading = PlaygroundIcon.knob('Leading icon', PlaygroundIcon.none);
  final obscureText = const BoolKnob('Obscure text', false);
  final multiline = const BoolKnob('Multiline', false);
  final disabled = const BoolKnob('Disabled', false);

  InputFieldPlayground();

  @override
  List<Knob<Object?>> get knobs => [
        label,
        placeholder,
        hint,
        error,
        leading,
        obscureText,
        multiline,
        disabled,
      ];

  @override
  bool get fillWidth => true;

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    return PlaygroundState<String>(
      initialValue: '',
      builder: (context, value, onChanged) => ImpaktfullUiInputField(
        label: _orNull(values(label)),
        placeholder: _orNull(values(placeholder)),
        hint: _orNull(values(hint)),
        error: _orNull(values(error)),
        leadingIcon: values(leading).asset(theme),
        obscureText: values(obscureText),
        multiline: values(multiline),
        value: value,
        onChanged: values(disabled) ? null : onChanged,
      ),
    );
  }

  @override
  String code(KnobValues values) {
    final call = DartCall('ImpaktfullUiInputField');
    for (final (name, knob) in [
      ('label', label),
      ('placeholder', placeholder),
      ('hint', hint),
      ('error', error),
    ]) {
      final value = values(knob);
      call.argIf(value.isNotEmpty, name, () => dartString(value));
    }
    call
        .argIf(
            !values(leading).isNone, 'leadingIcon', () => values(leading).code)
        .argIf(values(obscureText), 'obscureText', () => 'true')
        .argIf(values(multiline), 'multiline', () => 'true')
        .arg('value', '_email')
        .arg(
          'onChanged',
          values(disabled)
              ? 'null'
              : '(value) => setState(() => _email = value)',
        );
    return withTheme(call.format());
  }
}

enum _CheckboxValue {
  checked(true),
  unchecked(false),
  indeterminate(null);

  final bool? value;

  const _CheckboxValue(this.value);

  static _CheckboxValue of(bool? value) =>
      values.firstWhere((item) => item.value == value);
}

class CheckboxPlayground extends CatalogPlayground {
  final value = ChoiceKnob.enumValues(
    'Value',
    _CheckboxValue.checked,
    _CheckboxValue.values,
  );
  final disabled = const BoolKnob('Disabled', false);

  CheckboxPlayground();

  @override
  List<Knob<Object?>> get knobs => [value, disabled];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final current = values(value);
    final disabled = values(this.disabled);
    if (current == _CheckboxValue.indeterminate) {
      return Center(
        child: ImpaktfullUiCheckbox.indeterminate(
          value: null,
          semanticLabel: 'Select all',
          onChanged: disabled
              ? null
              : (checked) => set(value, _CheckboxValue.of(checked)),
        ),
      );
    }
    return Center(
      child: ImpaktfullUiCheckbox(
        value: current.value!,
        semanticLabel: 'Accept the terms',
        onChanged: disabled
            ? null
            : (checked) => set(value, _CheckboxValue.of(checked)),
      ),
    );
  }

  @override
  String code(KnobValues values) {
    final indeterminate = values(value) == _CheckboxValue.indeterminate;
    return DartCall(
      indeterminate
          ? 'ImpaktfullUiCheckbox.indeterminate'
          : 'ImpaktfullUiCheckbox',
    )
        .arg('value', indeterminate ? '_selectAll' : '_acceptTerms')
        .arg(
          'onChanged',
          values(disabled)
              ? 'null'
              : indeterminate
                  ? '(value) => setState(() => _selectAll = value)'
                  : '(value) => setState(() => _acceptTerms = value)',
        )
        .format();
  }
}

class RadioButtonPlayground extends CatalogPlayground {
  final groupValue = const ChoiceKnob<String>(
    'Group value',
    'Monthly',
    options: _plans,
    titleOf: _title,
  );
  final disabled = const BoolKnob('Disabled', false);

  RadioButtonPlayground();

  static const _plans = ['Monthly', 'Yearly', 'Lifetime'];

  static String _title(String value) => value;

  @override
  List<Knob<Object?>> get knobs => [groupValue, disabled];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    return Center(
      child: ImpaktfullUiAutoLayout.horizontal(
        spacing: 24,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final plan in _plans) ...[
            ImpaktfullUiAutoLayout.horizontal(
              spacing: 8,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ImpaktfullUiRadioButton<String>(
                  value: plan,
                  groupValue: values(groupValue),
                  semanticLabel: plan,
                  onChanged:
                      values(disabled) ? null : (plan) => set(groupValue, plan),
                ),
                ExcludeSemantics(
                  child:
                      Text(plan, style: theme.textStyles.onCanvas.text.small),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  @override
  String code(KnobValues values) => DartCall('ImpaktfullUiRadioButton<String>')
      .arg('value', "'Monthly'")
      .arg('groupValue', '_plan')
      .arg(
        'onChanged',
        values(disabled) ? 'null' : '(plan) => setState(() => _plan = plan)',
      )
      .format();
}

class SwitchPlayground extends CatalogPlayground {
  final value = const BoolKnob('Value', true);
  final disabled = const BoolKnob('Disabled', false);

  SwitchPlayground();

  @override
  List<Knob<Object?>> get knobs => [value, disabled];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) =>
      Center(
        child: ImpaktfullUiSwitch(
          value: values(value),
          semanticLabel: 'Notifications',
          onChanged: values(disabled) ? null : (enabled) => set(value, enabled),
        ),
      );

  @override
  String code(KnobValues values) => DartCall('ImpaktfullUiSwitch')
      .arg('value', '_notifications')
      .arg(
        'onChanged',
        values(disabled)
            ? 'null'
            : '(value) => setState(() => _notifications = value)',
      )
      .format();
}

class SliderPlayground extends CatalogPlayground {
  final value = const NumberKnob('Value', 40, min: 0, max: 100);
  final step = const ChoiceKnob<double?>(
    'Step',
    null,
    options: [null, 5, 10, 25],
    titleOf: _stepTitle,
  );
  final disabled = const BoolKnob('Disabled', false);

  SliderPlayground();

  static String _stepTitle(double? step) =>
      step == null ? 'None' : '${step.round()}';

  @override
  List<Knob<Object?>> get knobs => [value, step, disabled];

  @override
  bool get fillWidth => true;

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) =>
      ImpaktfullUiSlider(
        value: values(value),
        min: 0,
        max: 100,
        step: values(step),
        semanticLabel: 'Volume',
        onChanged: values(disabled) ? null : (volume) => set(value, volume),
      );

  @override
  String code(KnobValues values) => DartCall('ImpaktfullUiSlider')
      .arg('value', '_volume')
      .arg('min', '0')
      .arg('max', '100')
      .argIf(values(step) != null, 'step', () => dartNumber(values(step)!))
      .arg(
        'onChanged',
        values(disabled)
            ? 'null'
            : '(value) => setState(() => _volume = value)',
      )
      .format();
}

class RangeSliderPlayground extends CatalogPlayground {
  final start = const NumberKnob('Start', 20, min: 0, max: 100);
  final end = const NumberKnob('End', 80, min: 0, max: 100);
  final divisions = const ChoiceKnob<int?>(
    'Divisions',
    null,
    options: [null, 10, 20],
    titleOf: _divisionsTitle,
  );
  final disabled = const BoolKnob('Disabled', false);

  RangeSliderPlayground();

  static String _divisionsTitle(int? divisions) =>
      divisions == null ? 'None' : '$divisions';

  @override
  List<Knob<Object?>> get knobs => [start, end, divisions, disabled];

  @override
  bool get fillWidth => true;

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final a = values(start);
    final b = values(end);
    return ImpaktfullUiRangeSlider(
      value: RangeValues(math.min(a, b), math.max(a, b)),
      min: 0,
      max: 100,
      divisions: values(divisions),
      semanticLabel: 'Price',
      onChanged: values(disabled)
          ? null
          : (range) {
              set(start, range.start);
              set(end, range.end);
            },
    );
  }

  @override
  String code(KnobValues values) => DartCall('ImpaktfullUiRangeSlider')
      .arg('value', '_price')
      .arg('min', '0')
      .arg('max', '100')
      .argIf(
          values(divisions) != null, 'divisions', () => '${values(divisions)}')
      .arg(
        'onChanged',
        values(disabled) ? 'null' : '(value) => setState(() => _price = value)',
      )
      .format();
}

class RatingPlayground extends CatalogPlayground {
  final value = const NumberKnob('Value', 3.5, min: 0, max: 5, step: 0.5);
  final allowHalf = const BoolKnob('Allow half stars', true);
  final size = ChoiceKnob.enumValues(
    'Size',
    ImpaktfullUiRatingSize.medium,
    ImpaktfullUiRatingSize.values,
  );
  final readOnly = const BoolKnob('Read-only', false);

  RatingPlayground();

  @override
  List<Knob<Object?>> get knobs => [value, allowHalf, size, readOnly];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) =>
      Center(
        child: ImpaktfullUiRating(
          value: values(value),
          allowHalf: values(allowHalf),
          size: values(size),
          semanticLabel: 'Your rating',
          onChanged: values(readOnly) ? null : (rating) => set(value, rating),
        ),
      );

  @override
  String code(KnobValues values) => DartCall('ImpaktfullUiRating')
      .arg('value', '_rating')
      .argIf(values(allowHalf), 'allowHalf', () => 'true')
      .argIf(values(size) != ImpaktfullUiRatingSize.medium, 'size',
          () => dartEnum(values(size)))
      .arg(
        'onChanged',
        values(readOnly)
            ? 'null'
            : '(value) => setState(() => _rating = value)',
      )
      .format();
}

class DropdownPlayground extends CatalogPlayground {
  final buttonTitle = const TextKnob('Button title', 'Select a country');
  final alignment = ChoiceKnob.enumValues(
    'Alignment',
    ImpaktfullUiDropdownAlignment.bottomCenter,
    ImpaktfullUiDropdownAlignment.values,
  );
  final fullWidth = const BoolKnob('Full width', false);

  DropdownPlayground();

  static const _countries = [
    'Belgium',
    'France',
    'Germany',
    'Netherlands',
    'Spain',
  ];

  @override
  List<Knob<Object?>> get knobs => [buttonTitle, alignment, fullWidth];

  @override
  bool get fillWidth => true;

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    return PlaygroundState<String?>(
      initialValue: null,
      builder: (context, value, onChanged) => Align(
        alignment: Alignment.topCenter,
        child: ImpaktfullUiDropdown<String>.builder(
          buttonTitle: value ?? values(buttonTitle),
          alignment: values(alignment),
          fullWidth: values(fullWidth),
          childWidth: 240,
          height: 240,
          noDataLabel: 'No countries',
          items: [
            for (final country in _countries)
              ImpaktfullUiDropdownItem(title: country, value: country),
          ],
          itemBuilder: (context, item, index, controller) =>
              ImpaktfullUiSelectableListItem(
            title: item.title,
            isSelected: item.value == value,
            onChanged: (_) {
              onChanged(item.value);
              controller.close();
            },
          ),
        ),
      ),
    );
  }

  @override
  String code(KnobValues values) =>
      DartCall('ImpaktfullUiDropdown<String>.builder')
          .arg('buttonTitle', "_country ?? ${dartString(values(buttonTitle))}")
          .argIf(
              values(alignment) != ImpaktfullUiDropdownAlignment.bottomCenter,
              'alignment',
              () => dartEnum(values(alignment)))
          .argIf(values(fullWidth), 'fullWidth', () => 'true')
          .arg('noDataLabel', "'No countries'")
          .arg(
            'items',
            dartList([
              for (final country in _countries.take(2))
                "ImpaktfullUiDropdownItem(title: '$country', value: '$country')",
              '// ...',
            ]).replaceAll('// ...,', '// ...'),
          )
          .arg(
            'itemBuilder',
            '(context, item, index, controller) =>\n'
                '    ${DartCall('ImpaktfullUiSelectableListItem').arg('title', 'item.title').arg('isSelected', 'item.value == _country').arg('onChanged', '(_) {\n  setState(() => _country = item.value);\n  controller.close();\n}').format().replaceAll('\n', '\n    ')}',
          )
          .format();
}

class TagInputFieldPlayground extends CatalogPlayground {
  final label = const TextKnob('Label', 'Skills');
  final placeholder = const TextKnob('Placeholder', 'Add a skill');
  final hint = const TextKnob('Hint', 'Press enter to add a tag.');
  final error = const TextKnob('Error', '');
  final suggestions = const BoolKnob('Suggestions', true);
  final disabled = const BoolKnob('Disabled', false);

  TagInputFieldPlayground();

  static const _suggestions = [
    'accessibility',
    'animations',
    'dart',
    'design systems',
    'flutter',
    'testing',
  ];

  @override
  List<Knob<Object?>> get knobs =>
      [label, placeholder, hint, error, suggestions, disabled];

  @override
  bool get fillWidth => true;

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) =>
      PlaygroundState<List<String>>(
        initialValue: const ['flutter', 'dart'],
        builder: (context, value, onChanged) => ImpaktfullUiTagInputField(
          label: _orNull(values(label)),
          placeholder: _orNull(values(placeholder)),
          hint: _orNull(values(hint)),
          error: _orNull(values(error)),
          suggestions: values(suggestions) ? _suggestions : const [],
          value: value,
          onChanged: values(disabled) ? null : onChanged,
        ),
      );

  @override
  String code(KnobValues values) {
    final call = DartCall('ImpaktfullUiTagInputField');
    for (final (name, knob) in [
      ('label', label),
      ('placeholder', placeholder),
      ('hint', hint),
      ('error', error),
    ]) {
      final value = values(knob);
      call.argIf(value.isNotEmpty, name, () => dartString(value));
    }
    call
        .argIf(values(suggestions), 'suggestions',
            () => "const ['accessibility', 'dart', 'flutter', 'testing']")
        .arg('value', '_skills')
        .arg(
          'onChanged',
          values(disabled)
              ? 'null'
              : '(skills) => setState(() => _skills = skills)',
        );
    return call.format();
  }
}
