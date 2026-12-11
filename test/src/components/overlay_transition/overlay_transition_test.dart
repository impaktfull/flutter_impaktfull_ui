import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/src/components/overlay_transition/overlay_transition.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  // The scale is the inner transform, below the translation.
  double scaleOf(WidgetTester tester) => tester
      .widgetList<Transform>(find.byType(Transform))
      .last
      .transform
      .storage[0];

  testWidgets('a new animation or curve is used from the next frame',
      (tester) async {
    final first = AnimationController(vsync: tester, value: 0.5);
    final second = AnimationController(vsync: tester, value: 0.25);
    addTearDown(first.dispose);
    addTearDown(second.dispose);
    Future<void> pump(Animation<double> animation, Curve curve) =>
        tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: ImpaktfullUiOverlayTransition(
              animation: animation,
              theme: ImpaktfullUiOverlayTransitionTheme(
                scale: 0.5,
                curve: curve,
              ),
              child: const SizedBox(width: 10, height: 10),
            ),
          ),
        );

    await pump(first, Curves.linear);
    expect(scaleOf(tester), closeTo(0.75, 0.001));

    // A curve that is still at the start halfway.
    await pump(first, const Threshold(0.9));
    expect(scaleOf(tester), closeTo(0.5, 0.001));

    await pump(second, Curves.linear);
    expect(scaleOf(tester), closeTo(0.625, 0.001));
  });
}
