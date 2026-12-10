import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/golden_test_util.dart';
import '../../../util/golden_test_variant.dart';
import '../_inputs_test_helpers.dart';

/// The menu renders in the overlay of the app: it is opened with a long press
/// (touch, so no item shows the keyboard focus) before the golden is taken.
void main() {
  setUp(() => setupComponentTest());

  Widget contextMenu({TextDirection textDirection = TextDirection.ltr}) =>
      goldenOverlay(
        Directionality(
          textDirection: textDirection,
          child: Builder(
            builder: (context) {
              final theme = ImpaktfullUiTheme.of(context);
              return ImpaktfullUiContextMenu(
                items: [
                  ImpaktfullUiMenuItem(
                    title: 'Copy',
                    leading: theme.assets.icons.copy,
                    shortcut: 'Ctrl+C',
                    onTap: () {},
                  ),
                  ImpaktfullUiMenuItem(
                    title: 'Share',
                    leading: theme.assets.icons.share,
                    onTap: () {},
                  ),
                  ImpaktfullUiMenuItem(
                    title: 'Download',
                    leading: theme.assets.icons.cloudDownload,
                  ),
                  const ImpaktfullUiMenuDivider(),
                  ImpaktfullUiMenuItem(
                    title: 'Delete',
                    leading: theme.assets.icons.delete,
                    shortcut: 'Del',
                    isDestructive: true,
                    onTap: () {},
                  ),
                ],
                child: const ImpaktfullUiCard(
                  child: SizedBox(height: 40, width: double.infinity),
                ),
              );
            },
          ),
        ),
        height: 260,
      );

  runComponentTest(
    fileName: 'impaktfull_ui_context_menu',
    columns: 2,
    pumpBeforeTest: (tester) async {
      await tester.pumpAndSettle();
      for (final menu
          in find.byType(ImpaktfullUiContextMenu).evaluate().toList()) {
        final rect = tester.getRect(find.byWidget(menu.widget));
        // Where the pointer is: 48 from the start of the card.
        final isRtl = Directionality.of(menu) == TextDirection.rtl;
        await tester.longPressAt(
          Offset(isRtl ? rect.right - 48 : rect.left + 48, rect.top + 24),
        );
        await tester.pumpAndSettle();
      }
    },
    goldenTests: () => [
      GoldenTest(child: contextMenu()),
      GoldenTest(child: contextMenu(textDirection: TextDirection.rtl)),
    ],
  );
}
