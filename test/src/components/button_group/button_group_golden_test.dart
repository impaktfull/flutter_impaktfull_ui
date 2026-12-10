import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../../util/golden_test_util.dart';
import '../../../util/golden_test_variant.dart';

void main() {
  setUp(() => setupComponentTest());

  List<Widget> buttons(ImpaktfullUiButtonType type, List<String> titles) => [
        for (final title in titles)
          ImpaktfullUiButton(type: type, title: title, onTap: () {}),
      ];

  runComponentTest(
    fileName: 'impaktfull_ui_button_group',
    goldenTests: () => [
      for (final type in [
        ImpaktfullUiButtonType.secondary,
        ImpaktfullUiButtonType.primary,
        ImpaktfullUiButtonType.tertiary,
      ])
        GoldenTest(
          description: '${type.name} buttons',
          child: _cell(ImpaktfullUiButtonGroup(
            children: buttons(type, ['Day', 'Week', 'Month']),
          )),
        ),
      GoldenTest(
        description: 'the selected button is secondary grey',
        child: _cell(ImpaktfullUiButtonGroup(
          children: [
            ...buttons(ImpaktfullUiButtonType.secondary, ['Day']),
            ...buttons(ImpaktfullUiButtonType.secondaryGrey, ['Week']),
            ...buttons(ImpaktfullUiButtonType.secondary, ['Month']),
          ],
        )),
      ),
      GoldenTest(
        description: 'buttons with an icon button',
        child: _cell(ImpaktfullUiButtonGroup(
          children: [
            ...buttons(ImpaktfullUiButtonType.secondary, ['Archive', 'Report']),
            ImpaktfullUiIconButton(
              asset: const ImpaktfullUiAsset.icon(Icons.more_horiz),
              tooltip: 'More',
              onTap: () {},
            ),
          ],
        )),
      ),
      GoldenTest(
        description: 'icon buttons',
        child: _cell(ImpaktfullUiButtonGroup(
          children: [
            for (final icon in [
              Icons.format_bold,
              Icons.format_italic,
              Icons.format_underline,
            ])
              ImpaktfullUiIconButton(
                asset: ImpaktfullUiAsset.icon(icon),
                tooltip: icon.codePoint.toString(),
                onTap: () {},
              ),
          ],
        )),
      ),
      GoldenTest(
        description: 'a disabled button',
        child: _cell(ImpaktfullUiButtonGroup(
          children: [
            ...buttons(ImpaktfullUiButtonType.secondary, ['Undo']),
            const ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.secondary,
              title: 'Redo',
              onTap: null,
            ),
          ],
        )),
      ),
      GoldenTest(
        description: 'right-to-left',
        child: _cell(Directionality(
          textDirection: TextDirection.rtl,
          child: ImpaktfullUiButtonGroup(
            children: buttons(
              ImpaktfullUiButtonType.secondary,
              ['Day', 'Week', 'Month'],
            ),
          ),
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
