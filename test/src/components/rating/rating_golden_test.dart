import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../../util/golden_test_util.dart';
import '../../../util/golden_test_variant.dart';

void main() {
  setUp(() => setupComponentTest());

  runComponentTest(
    fileName: 'impaktfull_ui_rating',
    columns: 2,
    goldenTests: () => [
      for (final value in [0.0, 3.0, 3.5, 3.7, 5.0])
        GoldenTest(
          description: 'value $value',
          child: _cell(ImpaktfullUiRating(value: value, onChanged: (_) {})),
        ),
      GoldenTest(
        description: 'read-only',
        child: _cell(const ImpaktfullUiRating(value: 4, onChanged: null)),
      ),
      for (final size in ImpaktfullUiRatingSize.values)
        GoldenTest(
          description: 'size ${size.name}',
          child: _cell(ImpaktfullUiRating(
            value: 2.5,
            size: size,
            onChanged: (_) {},
          )),
        ),
      GoldenTest(
        description: 'max 10',
        child: _cell(ImpaktfullUiRating(
          value: 7,
          max: 10,
          size: ImpaktfullUiRatingSize.small,
          onChanged: (_) {},
        )),
      ),
      GoldenTest(
        description: 'right-to-left',
        child: _cell(Directionality(
          textDirection: TextDirection.rtl,
          child: ImpaktfullUiRating(value: 2.5, onChanged: (_) {}),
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
