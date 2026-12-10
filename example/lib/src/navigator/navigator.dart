import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/building_block_library/config/building_block_library.dart';
import 'package:impaktfull_ui_example/src/building_block_library/config/building_block_library_item.dart';
import 'package:impaktfull_ui_example/src/catalog/catalog.dart';
import 'package:impaktfull_ui_example/src/catalog/catalog_detail_screen.dart';
import 'package:impaktfull_ui_example/src/catalog/catalog_screen.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/demos/demo.dart';
import 'package:impaktfull_ui_example/src/demos/demo_screen.dart';
import 'package:impaktfull_ui_example/src/demos/demos_screen.dart';
import 'package:impaktfull_ui_example/src/example_library/config/example_library.dart';
import 'package:impaktfull_ui_example/src/example_library/config/example_library_item.dart';
import 'package:impaktfull_ui_example/src/screen/building_blocks/building_block_library_item_screen.dart';
import 'package:impaktfull_ui_example/src/screen/building_blocks/building_block_library_screen.dart';
import 'package:impaktfull_ui_example/src/screen/examples/example_library_item_screen.dart';
import 'package:impaktfull_ui_example/src/screen/examples/example_library_screen.dart';
import 'package:impaktfull_ui_example/src/screen/settings/settings_screen.dart';
import 'package:impaktfull_ui_example/src/screen/styles/styles_library_item_screen.dart';
import 'package:impaktfull_ui_example/src/screen/styles/styles_library_screen.dart';
import 'package:impaktfull_ui_example/src/shell/app_section.dart';
import 'package:impaktfull_ui_example/src/shell/app_shell.dart';
import 'package:impaktfull_ui_example/src/styles_library/config/styles_library.dart';
import 'package:impaktfull_ui_example/src/styles_library/config/styles_library_item.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_builder_screen.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_recipe.dart';
import 'package:impaktfull_ui_example/src/theme_gallery/theme_gallery_screen.dart';

/// The routes of the example app. Every screen has a route of its own, so a
/// link to it works on the web:
///
/// | route | screen |
/// |---|---|
/// | `/` | the demos |
/// | `/demos/<slug>` | one demo, e.g. `/demos/fernbank` |
/// | `/catalog` | every component, searchable |
/// | `/catalog/<slug>` | one component, e.g. `/catalog/button` |
/// | `/themes` | the theme gallery |
/// | `/theme-builder` | the theme builder, `?theme=<base64url JSON>` opens it on a theme |
///
/// The routes of the earlier versions of the app (`/components/<slug>`,
/// `/library`, `/building-blocks`, `/styles`, `/examples`, `/settings`) keep
/// working.
class ImpaktfullUiNavigator {
  final navigatorKey = GlobalKey<NavigatorState>();

  static ImpaktfullUiNavigator? _instance;

  String get initialRoute => '/';

  ImpaktfullUiNavigator._();

  static ImpaktfullUiNavigator get instance =>
      _instance ??= ImpaktfullUiNavigator._();

  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final page = _pageOf(settings.name ?? '/');
    if (page == null) return null;
    return ImpaktfullUiDesktopPageRoute<void>(
      builder: (_) => page,
      settings: settings,
      fullscreenDialog: false,
    );
  }

  Widget? _pageOf(String name) {
    final uri = Uri.tryParse(name);
    final segments = [
      for (final segment in uri?.pathSegments ?? const <String>[])
        if (segment.isNotEmpty) segment,
    ];
    final path = '/${segments.join('/')}';
    switch (path) {
      case '/':
      case '/demos':
        return const AppShell(
          section: AppSection.demos,
          child: DemosScreen(),
        );
      case '/catalog':
      case '/components':
      case '/library':
        return const AppShell(
          section: AppSection.catalog,
          child: CatalogScreen(),
        );
      case '/themes':
        return const AppShell(
          section: AppSection.themes,
          child: ThemeGalleryScreen(),
        );
      case '/theme-builder':
        return AppShell(
          section: AppSection.themeBuilder,
          child: ThemeBuilderScreen(query: uri?.queryParameters ?? const {}),
        );
      case '/settings':
        return const AppShell(
          section: AppSection.themeBuilder,
          showBottomNavigation: false,
          child: SettingsScreen(),
        );
      case '/building-blocks':
        return const AppShell(
          section: AppSection.catalog,
          showBottomNavigation: false,
          child: BuildignBlockLibraryScreen(),
        );
      case '/examples':
        return const AppShell(
          section: AppSection.demos,
          showBottomNavigation: false,
          child: ExampleLibraryScreen(),
        );
      case '/styles':
        return const AppShell(
          section: AppSection.themeBuilder,
          showBottomNavigation: false,
          child: StylesLibraryScreen(),
        );
    }
    if (segments.length != 2) return null;
    final slug = segments.last;
    switch (segments.first) {
      case 'demos':
        final demo = Demo.bySlug(slug);
        if (demo == null) return null;
        return AppShell(
          section: AppSection.demos,
          demo: demo,
          showBottomNavigation: false,
          child: DemoScreen(demo: demo),
        );
      case 'catalog':
      case 'components':
        final entry = Catalog.bySlug(slug);
        if (entry == null) return null;
        return AppShell(
          section: AppSection.catalog,
          showBottomNavigation: false,
          child: CatalogDetailScreen(entry: entry),
        );
      case 'building-blocks':
        for (final item in BuildingBlockLibrary.instance.items) {
          if (item.slug != slug) continue;
          return AppShell(
            section: AppSection.catalog,
            showBottomNavigation: false,
            child: BuildingBlockLibraryItemScreen(item: item),
          );
        }
      case 'examples':
        for (final item in ExampleLibrary.instance.examples) {
          if (item.slug != slug) continue;
          return AppShell(
            section: AppSection.demos,
            showBottomNavigation: false,
            child: ExampleLibraryItemScreen(item: item),
          );
        }
      case 'styles':
        for (final item in StylesLibrary.instance.items) {
          if (item.slug != slug) continue;
          return AppShell(
            section: AppSection.themeBuilder,
            showBottomNavigation: false,
            child: StylesLibraryItemScreen(item: item),
          );
        }
    }
    return null;
  }

  NavigatorState? get _navigator => navigatorKey.currentState;

  /// Opens a section of the app, replacing whatever was open.
  void goToSection(AppSection section) =>
      _navigator?.pushNamedAndRemoveUntil(section.route, (route) => false);

  void goToHome() => goToSection(AppSection.demos);

  void goToCatalog() => goToSection(AppSection.catalog);

  void goToThemeBuilder() => goToSection(AppSection.themeBuilder);

  void goToThemes() => goToSection(AppSection.themes);

  /// Opens the theme builder on [recipe], with the link of the recipe as its
  /// route so the address bar shares it.
  void goToThemeBuilderWith(ThemeRecipe recipe) =>
      _navigator?.pushNamedAndRemoveUntil(recipe.route, (route) => false);

  /// Opens [demo] on top of the demos, so back returns to them.
  void goToDemo(Demo demo) => _navigator?.pushNamedAndRemoveUntil(
        demo.route,
        (route) => route.settings.name == AppSection.demos.route,
      );

  void goToCatalogEntry(CatalogEntry entry) =>
      _navigator?.pushNamed('/catalog/${entry.slug}');

  /// Back to the previous screen, or to [fallback] when the app was opened
  /// on this screen (a link on the web).
  void goBackOrHome([String fallback = '/']) {
    final navigator = _navigator;
    if (navigator == null) return;
    if (navigator.canPop()) {
      navigator.pop();
    } else {
      navigator.pushReplacementNamed(fallback);
    }
  }

  void goToLibrary() => goToCatalog();

  void goToSettings() => _navigator?.pushNamed('/settings');

  void goToComponents() => goToCatalog();

  void goToBuildingBlocks() => _navigator?.pushNamed('/building-blocks');

  void goToExamples() => _navigator?.pushNamed('/examples');

  void goToStyles() => _navigator?.pushNamed('/styles');

  void goToComponent(ComponentLibraryItem item) =>
      _navigator?.pushNamed('/catalog/${item.slug}');

  void goToBuildingBlock(BuildingBlockLibraryItem item) =>
      _navigator?.pushNamed('/building-blocks/${item.slug}');

  void goToExample(ExampleLibraryItem item) =>
      _navigator?.pushNamed('/examples/${item.slug}');

  void goToStyle(StylesLibraryItem item) =>
      _navigator?.pushNamed('/styles/${item.slug}');

  void goBack() => goBackOrHome();
}
