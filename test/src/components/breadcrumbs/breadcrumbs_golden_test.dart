import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

import '../../../util/golden_test_util.dart';
import '../../../util/golden_test_variant.dart';

void main() {
  setUp(() => setupComponentTest());

  List<ImpaktfullUiBreadcrumbItem> items(List<String> titles) => [
        for (final (index, title) in titles.indexed)
          ImpaktfullUiBreadcrumbItem(
            title: title,
            onTap: index == titles.length - 1 ? null : () {},
          ),
      ];

  runComponentTest(
    fileName: 'impaktfull_ui_breadcrumbs',
    goldenTests: () => [
      GoldenTest(
        description: 'a path',
        child: _cell(ImpaktfullUiBreadcrumbs(
          items: items(['Home', 'Settings', 'Profile']),
        )),
      ),
      GoldenTest(
        description: 'with a leading icon',
        child: _cell(ImpaktfullUiBreadcrumbs(
          items: [
            ImpaktfullUiBreadcrumbItem(
              title: 'Home',
              leading: const ImpaktfullUiAsset.icon(Icons.home),
              onTap: () {},
            ),
            const ImpaktfullUiBreadcrumbItem(title: 'Invoices'),
          ],
        )),
      ),
      GoldenTest(
        description: 'collapsed with maxItems: 3',
        child: _cell(ImpaktfullUiBreadcrumbs(
          maxItems: 3,
          items: items(['Home', 'Projects', 'Website', 'Pages', 'About']),
        )),
      ),
      GoldenTest(
        description: 'wraps when it does not fit on one line',
        child: _cell(SizedBox(
          width: 220,
          child: ImpaktfullUiBreadcrumbs(
            items: items(['Home', 'Projects', 'Website', 'Pages', 'About']),
          ),
        )),
      ),
      GoldenTest(
        description: 'right-to-left',
        child: _cell(Directionality(
          textDirection: TextDirection.rtl,
          child: ImpaktfullUiBreadcrumbs(
            items: items(['Home', 'Settings', 'Profile']),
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
