import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../../util/golden_test_util.dart';
import '../../../util/golden_test_variant.dart';

void main() {
  setUp(() => setupComponentTest());

  Widget field(
    List<String> value, {
    bool enabled = true,
    String? error,
    String? hint,
  }) =>
      SizedBox(
        width: 320,
        child: ImpaktfullUiTagInputField(
          label: 'Topics',
          placeholder: 'Add a topic',
          hint: hint,
          error: error,
          value: value,
          onChanged: enabled ? (_) {} : null,
        ),
      );

  runComponentTest(
    fileName: 'impaktfull_ui_tag_input_field',
    goldenTests: () => [
      GoldenTest(
        description: 'empty, with a placeholder and a hint',
        child: _cell(field(const [], hint: 'Press enter or a comma')),
      ),
      GoldenTest(
        description: 'with tags',
        child: _cell(field(const ['flutter', 'dart', 'firebase'])),
      ),
      GoldenTest(
        description: 'tags on more lines',
        child: _cell(field(const [
          'flutter',
          'dart',
          'firebase',
          'accessibility',
          'design systems',
          'testing',
        ])),
      ),
      GoldenTest(
        description: 'with an error',
        child: _cell(field(const ['flutter'], error: 'Add at most 3 topics')),
      ),
      GoldenTest(
        description: 'disabled',
        child: _cell(field(const ['flutter', 'dart'], enabled: false)),
      ),
      GoldenTest(
        description: 'right-to-left',
        child: _cell(Directionality(
          textDirection: TextDirection.rtl,
          child: field(const ['flutter', 'dart']),
        )),
      ),
    ],
  );
}

Widget _cell(Widget child) => Padding(
      padding: const EdgeInsets.all(8),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        widthFactor: 1,
        heightFactor: 1,
        child: child,
      ),
    );
