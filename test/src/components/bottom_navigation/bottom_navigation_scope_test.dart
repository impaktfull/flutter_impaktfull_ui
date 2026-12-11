import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/bottom_navigation/model/bottom_navigation_scope.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('floatingInsetOf rebuilds a widget when the inset changes',
      (tester) async {
    var builds = 0;
    final reader = Builder(builder: (context) {
      builds++;
      return Text(
        ImpaktfullUiBottomNavigation.floatingInsetOf(context)
            .toStringAsFixed(1),
        textDirection: TextDirection.ltr,
      );
    });
    Widget build(double inset) => BottomNavigationFloatingInsetScope(
          inset: inset,
          child: reader,
        );

    await tester.pumpWidget(build(10));
    expect(find.text('10.0'), findsOneWidget);
    expect(builds, 1);

    // The same inset: the reader is not built again.
    await tester.pumpWidget(build(10));
    expect(builds, 1);

    await tester.pumpWidget(build(24));
    expect(find.text('24.0'), findsOneWidget);
    expect(builds, 2);
  });
}
