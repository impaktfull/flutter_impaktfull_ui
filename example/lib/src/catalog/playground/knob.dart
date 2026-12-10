import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

/// A parameter of a component that can be changed in the playground of the
/// catalog, with the input to change it: built with the components of
/// impaktfull_ui itself.
abstract class Knob<T> {
  final String label;

  /// The value the playground starts with. The code of the playground leaves
  /// out an argument that has the default value of the component, which is
  /// not always this one.
  final T initialValue;

  const Knob(this.label, this.initialValue);

  Widget build(BuildContext context, T value, ValueChanged<T> onChanged);
}

/// One value out of [options]: a segmented control for a few short options,
/// a dropdown for more.
class ChoiceKnob<T> extends Knob<T> {
  final List<T> options;
  final String Function(T value) titleOf;

  const ChoiceKnob(
    super.label,
    super.initialValue, {
    required this.options,
    required this.titleOf,
  });

  /// The values of an enum, titled with their name.
  static ChoiceKnob<T> enumValues<T extends Enum>(
    String label,
    T initialValue,
    List<T> values,
  ) =>
      ChoiceKnob<T>(
        label,
        initialValue,
        options: values,
        titleOf: (value) => value.name,
      );

  bool get _isSegmented =>
      options.length <= 3 &&
      options.every((option) => titleOf(option).length <= 12);

  @override
  Widget build(BuildContext context, T value, ValueChanged<T> onChanged) {
    if (_isSegmented) {
      return ImpaktfullUiSegmentedControl<T>(
        value: value,
        items: options,
        titleBuilder: (context, item) => titleOf(item),
        onChanged: onChanged,
      );
    }
    return _ChoiceKnobDropdown<T>(
      knob: this,
      value: value,
      onChanged: onChanged,
    );
  }
}

class _ChoiceKnobDropdown<T> extends StatefulWidget {
  final ChoiceKnob<T> knob;
  final T value;
  final ValueChanged<T> onChanged;

  const _ChoiceKnobDropdown({
    required this.knob,
    required this.value,
    required this.onChanged,
  });

  @override
  State<_ChoiceKnobDropdown<T>> createState() => _ChoiceKnobDropdownState<T>();
}

class _ChoiceKnobDropdownState<T> extends State<_ChoiceKnobDropdown<T>> {
  final _controller = ImpaktfullUiDropdownController();

  @override
  Widget build(BuildContext context) {
    final knob = widget.knob;
    return ImpaktfullUiDropdown<T>.builder(
      controller: _controller,
      fullWidth: true,
      buttonTitle: knob.titleOf(widget.value),
      noDataLabel: 'No options',
      height: (knob.options.length * 44.0).clamp(0, 320),
      items: [
        for (final option in knob.options)
          ImpaktfullUiDropdownItem<T>(
            title: knob.titleOf(option),
            value: option,
          ),
      ],
      itemBuilder: (context, item, index, controller) =>
          ImpaktfullUiSelectableListItem(
        title: item.title,
        isSelected: item.value == widget.value,
        onChanged: (_) {
          widget.onChanged(item.value);
          controller.close();
        },
      ),
    );
  }
}

/// On or off.
class BoolKnob extends Knob<bool> {
  const BoolKnob(super.label, super.initialValue);

  @override
  Widget build(
    BuildContext context,
    bool value,
    ValueChanged<bool> onChanged,
  ) =>
      ImpaktfullUiSwitch(
        value: value,
        semanticLabel: label,
        onChanged: onChanged,
      );
}

/// A text.
class TextKnob extends Knob<String> {
  const TextKnob(super.label, super.initialValue);

  @override
  Widget build(
    BuildContext context,
    String value,
    ValueChanged<String> onChanged,
  ) =>
      ImpaktfullUiInputField(
        value: value,
        placeholder: label,
        onChanged: onChanged,
      );
}

/// A number between [min] and [max].
class NumberKnob extends Knob<double> {
  final double min;
  final double max;
  final double? step;
  final String Function(double value)? format;

  const NumberKnob(
    super.label,
    super.initialValue, {
    required this.min,
    required this.max,
    this.step,
    this.format,
  });

  String titleOf(double value) =>
      format?.call(value) ??
      (value == value.roundToDouble()
          ? '${value.round()}'
          : value.toStringAsFixed(1));

  @override
  Widget build(
    BuildContext context,
    double value,
    ValueChanged<double> onChanged,
  ) =>
      ImpaktfullUiSlider(
        value: value,
        min: min,
        max: max,
        step: step,
        semanticLabel: label,
        semanticFormatterCallback: titleOf,
        onChanged: onChanged,
      );
}

/// The current value of every knob of a playground.
class KnobValues {
  final Map<Knob<Object?>, Object?> _values;

  KnobValues(List<Knob<Object?>> knobs)
      : _values = {for (final knob in knobs) knob: knob.initialValue};

  KnobValues._(this._values);

  T call<T>(Knob<T> knob) => _values[knob] as T;

  KnobValues copyWith<T>(Knob<T> knob, T value) =>
      KnobValues._({..._values, knob: value});
}
