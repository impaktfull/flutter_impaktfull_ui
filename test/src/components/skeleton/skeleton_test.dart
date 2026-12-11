import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../../util/test_util.dart';

void main() {
  /// The decoration and the size of the skeleton.
  (BoxDecoration, Size) skeletonOf(WidgetTester tester) {
    final container = find
        .descendant(
          of: find.byType(ImpaktfullUiSkeleton),
          matching: find.byType(Container),
        )
        .first;
    return (
      tester.widget<Container>(container).decoration! as BoxDecoration,
      tester.getSize(container),
    );
  }

  Widget sized(Widget child) => Align(
        alignment: Alignment.topLeft,
        child: SizedBox(width: 200, height: 100, child: child),
      );

  testWidgets('circle is round in the given size', (tester) async {
    double size = 40;
    await pumpComponent(
      tester,
      sized(Align(
        alignment: Alignment.topLeft,
        child: ImpaktfullUiSkeleton.circle(width: size, height: size),
      )),
    );
    final (decoration, skeletonSize) = skeletonOf(tester);
    expect(skeletonSize, const Size(40, 40));
    expect(
      decoration.borderRadius,
      const BorderRadius.all(Radius.circular(99999)),
    );
  });

  testWidgets('factor takes a part of the available space', (tester) async {
    double widthFactor = 0.5;
    await pumpComponent(
      tester,
      sized(Align(
        alignment: Alignment.topLeft,
        child: ImpaktfullUiSkeleton.factor(widthFactor: widthFactor),
      )),
    );
    final (decoration, skeletonSize) = skeletonOf(tester);
    expect(skeletonSize, const Size(100, 100));
    expect(
      decoration.borderRadius,
      ImpaktfullUiTheme.getDefault().components.skeleton.dimens.borderRadius,
    );
  });

  testWidgets('factor with a fixed height only scales the width',
      (tester) async {
    await pumpComponent(
      tester,
      sized(Align(
        alignment: Alignment.topLeft,
        child: ImpaktfullUiSkeleton.factor(
          widthFactor: 0.25,
          height: 12,
          borderRadius: BorderRadius.circular(3),
        ),
      )),
    );
    final (decoration, skeletonSize) = skeletonOf(tester);
    expect(skeletonSize, const Size(50, 12));
    expect(decoration.borderRadius, BorderRadius.circular(3));
  });
}
