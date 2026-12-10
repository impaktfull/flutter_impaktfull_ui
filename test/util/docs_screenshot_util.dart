import 'dart:async';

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
///
/// Inside [runDocsScreenshotScenes] the scene is rendered with the themes of
/// a [DocsScreenshotScenes] instead, into its own directory.
void docsScreenshot(
  String name, {
  required Size size,
  required Widget Function() builder,
  PumpAction? pumpBeforeTest,
  EdgeInsetsGeometry padding = _panelPadding,
  Alignment alignment = Alignment.center,
}) {
  // Read when the test is declared, so it does not depend on the zone the
  // test body runs in.
  final scenes = Zone.current[_scenesKey] as DocsScreenshotScenes?;
  if (scenes != null) {
    if (!scenes.include(name)) return;
    _goldenTest(
      name,
      description: '${scenes.description} $name',
      directory: scenes.directory,
      themes: scenes.themes,
      size: scenes.sizes[name] ?? size,
      builder: builder,
      pumpBeforeTest: pumpBeforeTest,
      padding: padding,
      alignment: alignment,
    );
    return;
  }
  _goldenTest(
    name,
    description: 'docs screenshot of $name',
    directory: _screenshotsDirectory,
    themes: [
      ImpaktfullUiTheme.getDefault(),
      ImpaktfullUiTheme.getDefaultDark(),
    ],
    size: size,
    builder: builder,
    pumpBeforeTest: pumpBeforeTest,
    padding: padding,
    alignment: alignment,
  );
}

/// The scenes of the documentation screenshots, rendered with other themes:
/// see [runDocsScreenshotScenes].
class DocsScreenshotScenes {
  /// The name of the tests, followed by the name of the scene.
  final String description;

  /// Where the goldens are, relative to the directory of the test file that
  /// runs [runDocsScreenshotScenes].
  final String directory;

  /// The themes of the panels, from left to right.
  final List<ImpaktfullUiTheme> themes;

  /// Whether the scene with this name is rendered.
  final bool Function(String name) include;

  /// The size of a panel of a scene, when it is not the one of the
  /// documentation (a component that changed size since).
  final Map<String, Size> sizes;

  const DocsScreenshotScenes({
    required this.description,
    required this.directory,
    required this.themes,
    required this.include,
    this.sizes = const {},
  });
}

const _scenesKey = #docsScreenshotScenes;

/// Runs [declare] (the `main` of one or more docs screenshot test files) so
/// that every `docsScreenshot` it declares renders with [scenes] instead.
///
/// The same scenes, other themes: the classic theme test compares them with
/// the screenshots of an older release.
void runDocsScreenshotScenes(
  DocsScreenshotScenes scenes,
  void Function() declare,
) =>
    runZoned(declare, zoneValues: {_scenesKey: scenes});

void _goldenTest(
  String name, {
  required String description,
  required String directory,
  required List<ImpaktfullUiTheme> themes,
  required Size size,
  required Widget Function() builder,
  required PumpAction? pumpBeforeTest,
  required EdgeInsetsGeometry padding,
  required Alignment alignment,
}) {
  AlchemistConfig.runWithConfig(
    config: AlchemistConfig(
      // A screenshot is only for people: no CI variant with obscured text.
      ciGoldensConfig: const CiGoldensConfig(enabled: false),
      platformGoldensConfig: PlatformGoldensConfig(
        platforms: {HostPlatform.macOS},
        filePathResolver: (fileName, environmentName) =>
            '$directory/$fileName.png',
      ),
    ),
    run: () {
      goldenTest(
        description,
        fileName: name,
        pumpBeforeTest: pumpBeforeTest ?? onlyPumpAndSettle,
        builder: () => withAlchemistMaterialUiTheme(
          SizedBox(
            width: size.width * themes.length * _pixelRatio,
            height: size.height * _pixelRatio,
            child: FittedBox(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final theme in themes)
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
