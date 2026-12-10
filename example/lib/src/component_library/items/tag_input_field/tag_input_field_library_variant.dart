import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/items/tag_input_field/tag_input_field_library_item.dart';
import 'package:impaktfull_ui_example/src/widget/component/components_library_variant_descriptor.dart';

class TagInputFieldLibraryVariant
    extends ComponentLibraryVariant<TagInputFieldLibraryPrimaryInputs> {
  const TagInputFieldLibraryVariant();

  @override
  String get title => 'Default';

  @override
  List<Widget> build(
    BuildContext context,
    TagInputFieldLibraryPrimaryInputs inputs,
  ) {
    final error = inputs.error.value;
    return [
      ComponentsLibraryVariantDescriptor(
        title: 'Default',
        child: _TagInputField(
          label: inputs.label.value,
          placeholder: inputs.placeholder.value,
          hint: inputs.hint.value,
          error: error == null || error.isEmpty ? null : error,
        ),
      ),
      ComponentsLibraryVariantDescriptor(
        title: 'With suggestions',
        child: _TagInputField(
          label: inputs.label.value,
          placeholder: inputs.placeholder.value,
          suggestions: const [
            'accessibility',
            'animations',
            'dart',
            'design systems',
            'firebase',
            'flutter',
            'testing',
          ],
        ),
      ),
      ComponentsLibraryVariantDescriptor(
        title: 'Disabled (onChanged: null)',
        child: ImpaktfullUiTagInputField(
          label: inputs.label.value,
          value: const ['flutter', 'dart'],
          onChanged: null,
        ),
      ),
    ];
  }

  @override
  TagInputFieldLibraryPrimaryInputs inputs() =>
      TagInputFieldLibraryPrimaryInputs();
}

class TagInputFieldLibraryPrimaryInputs extends TagInputFieldLibraryInputs {}

class _TagInputField extends StatefulWidget {
  final String? label;
  final String? placeholder;
  final String? hint;
  final String? error;
  final List<String> suggestions;

  const _TagInputField({
    required this.label,
    required this.placeholder,
    this.hint,
    this.error,
    this.suggestions = const [],
  });

  @override
  State<_TagInputField> createState() => _TagInputFieldState();
}

class _TagInputFieldState extends State<_TagInputField> {
  var _tags = const ['flutter', 'dart'];

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiTagInputField(
      label: widget.label,
      placeholder: widget.placeholder,
      hint: widget.hint,
      error: widget.error,
      suggestions: widget.suggestions,
      value: _tags,
      onChanged: (tags) => setState(() => _tags = tags),
    );
  }
}
