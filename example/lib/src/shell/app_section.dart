import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The three parts of the example app, in its sidebar and bottom navigation.
enum AppSection {
  demos(
    title: 'Demos',
    route: '/',
  ),
  catalog(
    title: 'Catalog',
    route: '/catalog',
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
        AppSection.themeBuilder =>
          selected ? PhosphorIcons.paletteFill : PhosphorIcons.palette,
      });
}
