import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../../util/golden_test_util.dart';
import '../../../util/golden_test_variant.dart';

void main() {
  setUp(() => setupComponentTest());

  Widget slider(RangeValues value, {bool enabled = true}) => SizedBox(
        width: 300,
        child: ImpaktfullUiRangeSlider(
          value: value,
          min: 0,
          max: 100,
          onChanged: enabled ? (_) {} : null,
        ),
      );

  runComponentTest(
    fileName: 'impaktfull_ui_range_slider',
    goldenTests: () => [
      GoldenTest(
        description: 'a range',
        child: _cell(slider(const RangeValues(20, 80))),
      ),
      GoldenTest(
        description: 'the full range',
        child: _cell(slider(const RangeValues(0, 100))),
      ),
      GoldenTest(
        description: 'the thumbs on top of each other',
        child: _cell(slider(const RangeValues(50, 50))),
      ),
      GoldenTest(
        description: 'disabled',
        child: _cell(slider(const RangeValues(30, 60), enabled: false)),
      ),
      GoldenTest(
        description: 'right-to-left',
        child: _cell(Directionality(
          textDirection: TextDirection.rtl,
          child: slider(const RangeValues(20, 50)),
        )),
      ),
    ],
  );
}

Widget _cell(Widget child) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        widthFactor: 1,
        heightFactor: 1,
        child: child,
      ),
    );
