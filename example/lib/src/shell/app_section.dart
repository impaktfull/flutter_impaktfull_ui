import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The parts of the example app, in its sidebar and bottom navigation.
enum AppSection {
  demos(
    title: 'Demos',
    route: '/',
  ),
  catalog(
    title: 'Catalog',
    route: '/catalog',
  ),
  themes(
    title: 'Themes',
    route: '/themes',
  ),
  themeBuilder(
    title: 'Theme builder',
    route: '/theme-builder',
  );

  final String title;
  final String route;

  const AppSection({
    required this.title,
    required this.route,
  });

  ImpaktfullUiAsset icon({bool selected = false}) =>
      ImpaktfullUiAsset.icon(switch (this) {
        AppSection.demos =>
          selected ? PhosphorIcons.squaresFourFill : PhosphorIcons.squaresFour,
        AppSection.catalog =>
          selected ? PhosphorIcons.stackFill : PhosphorIcons.stack,
        AppSection.themes =>
          selected ? PhosphorIcons.swatchesFill : PhosphorIcons.swatches,
        AppSection.themeBuilder =>
          selected ? PhosphorIcons.paletteFill : PhosphorIcons.palette,
      });
}
