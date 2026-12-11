import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../../util/font_loader.dart';
import '../../../util/test_util.dart';
import '../_overlays_test_helpers.dart';

void main() {
  setUpAll(() async => loadImpaktfullUiFonts());

  testWidgets(
      'cancelActive replaces the active notification, and a rich one hides '
      'after the default duration', (tester) async {
    final controller = SnackyController();
    await pumpOverlayApp(tester, snackyController: controller);
    var taps = 0;

    ImpaktfullUiNotification.show(
      controller: controller,
      title: 'First',
      showDuration: const Duration(seconds: 30),
    );
    await tester.pumpAndSettle();
    expect(find.text('First'), findsOneWidget);

    ImpaktfullUiNotification.show(
      controller: controller,
      title: 'Second',
      cancelActive: true,
      cancelAll: false,
      onTap: () => taps++,
    );
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('First'), findsNothing);
    expect(find.text('Second'), findsOneWidget);
    await tester.tap(find.text('Second'));
    expect(taps, 1);

    final defaultDuration = Snacky(title: 'Second').showDuration;
    await tester.pump(defaultDuration);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Second'), findsNothing);
    expect(controller.activeSnacky.value, isNull);
    // The timer of the cancelled first notification.
    await tester.pump(const Duration(seconds: 30));
    await tester.pumpAndSettle();
  });

  testWidgets('a type without an icon keeps a space instead of the icon',
      (tester) async {
    final theme = ImpaktfullUiTheme.getDefault().components.notification;
    final assets = theme.assets;
    double titleStart() =>
        tester.getTopLeft(find.text('Saved')).dx -
        tester.getTopLeft(find.byType(ImpaktfullUiNotification)).dx;

    await pumpAndSettleComponent(
      tester,
      const ImpaktfullUiNotification(
        title: 'Saved',
        type: ImpaktfullUiNotificationType.success,
      ),
    );
    final withIcon = titleStart();

    await pumpAndSettleComponent(
      tester,
      ImpaktfullUiNotification(
        title: 'Saved',
        type: ImpaktfullUiNotificationType.success,
        theme: theme.copyWith(
          assets: ImpaktfullUiNotificationAssetsTheme(
            branded: assets.branded,
            chevronRight: assets.chevronRight,
            close: assets.close,
            error: assets.error,
            info: assets.info,
            success: null,
            warning: assets.warning,
          ),
        ),
      ),
    );
    expect(
      find.descendant(
        of: find.byType(ImpaktfullUiNotification),
        matching: find.byType(ImpaktfullUiAssetWidget),
      ),
      findsNothing,
    );
    expect(titleStart(), lessThan(withIcon));
    expect(titleStart(), greaterThanOrEqualTo(theme.dimens.spacing));
  });
}
