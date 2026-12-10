import 'package:alchemist/alchemist.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

import 'material_ui_golden_helpers.dart';

/// Where the screenshots of the documentation are written, relative to the
/// directory of the test file that renders them (`test/src/docs/screenshots/`).
const _screenshotsDirectory = '../../../../docs/assets/screenshots';

/// The space around a component in its panel.
const _panelPadding = EdgeInsets.all(24);

/// The screenshots are rendered at twice their size, so they are sharp on a
/// high density screen.
const _pixelRatio = 2.0;

/// One screenshot of the documentation: [builder] in the default theme in
/// light and in dark, next to each other, written to
/// `docs/assets/screenshots/<name>.png`.
///
/// The page of a component shows it with
/// `![...](https://raw.githubusercontent.com/impaktfull/flutter_impaktfull_ui/main/docs/assets/screenshots/<name>.png)`.
///
/// Like every golden it only runs on macOS, and `flutter test
/// --update-goldens` writes it again: a component that changes fails the
/// test until its screenshot is updated, so the documentation can not show a
/// component that no longer looks like that.
///
/// [size] is the size of one panel, the component is centered in it. Keep it
/// close to the size of the component, so the screenshot has no empty space.
void docsScreenshot(
  String name, {
  required Size size,
  required Widget Function() builder,
  PumpAction? pumpBeforeTest,
  EdgeInsetsGeometry padding = _panelPadding,
  Alignment alignment = Alignment.center,
}) {
  AlchemistConfig.runWithConfig(
    config: AlchemistConfig(
      // A screenshot is only for people: no CI variant with obscured text.
      ciGoldensConfig: const CiGoldensConfig(enabled: false),
      platformGoldensConfig: PlatformGoldensConfig(
        platforms: {HostPlatform.macOS},
        filePathResolver: (fileName, environmentName) =>
            '$_screenshotsDirectory/$fileName.png',
      ),
    ),
    run: () {
      goldenTest(
        'docs screenshot of $name',
        fileName: name,
        pumpBeforeTest: pumpBeforeTest ?? onlyPumpAndSettle,
        builder: () => withAlchemistMaterialUiTheme(
          SizedBox(
            width: size.width * 2 * _pixelRatio,
            height: size.height * _pixelRatio,
            child: FittedBox(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final theme in [
                    ImpaktfullUiTheme.getDefault(),
                    ImpaktfullUiTheme.getDefaultDark(),
                  ])
                    SizedBox.fromSize(
                      size: size,
                      child: ImpaktfullUiApp(
                        showDebugFlag: false,
                        title: 'impaktfull_ui',
                        impaktfullUiTheme: theme,
                        home: ImpaktfullUiContainer(
                          color: theme.colors.canvas,
                          child: Padding(
                            padding: padding,
                            child: Align(
                              alignment: alignment,
                              child: builder(),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
