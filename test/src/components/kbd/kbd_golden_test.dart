import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../../util/golden_test_util.dart';
import '../../../util/golden_test_variant.dart';

void main() {
  setUp(() => setupComponentTest());

  runComponentTest(
    fileName: 'impaktfull_ui_kbd',
    columns: 2,
    goldenTests: () => [
      GoldenTest(
        description: 'two keys',
        child: _cell(const ImpaktfullUiKbd(keys: ['Ctrl', 'K'])),
      ),
      GoldenTest(
        description: 'longer keys',
        child: _cell(const ImpaktfullUiKbd(keys: ['Shift', 'Enter'])),
      ),
      GoldenTest(
        description: 'a single key',
        child: _cell(const ImpaktfullUiKbd(keys: ['/'])),
      ),
      GoldenTest(
        description: 'a shortcut with special keys',
        child: _cell(const ImpaktfullUiKbd.shortcut(
          SingleActivator(LogicalKeyboardKey.arrowUp, alt: true),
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
