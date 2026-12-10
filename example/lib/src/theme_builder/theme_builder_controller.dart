import 'package:flutter/foundation.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/app.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_recipe.dart';

/// The choices of the theme builder, kept while the user visits the rest of
/// the app, and whether they are applied to the whole app.
///
/// The theme gallery applies a theme through it too: the applied theme is
/// always the [recipe] of the theme builder, so "Customize" after "Apply"
/// continues where the app is.
class ThemeBuilderController extends ChangeNotifier {
  static final instance = ThemeBuilderController();

  var _recipe = ThemeRecipe.defaults;
  var _isApplied = false;

  ThemeRecipe get recipe => _recipe;

  bool get isApplied => _isApplied;

  /// Whether [recipe] is the theme of the whole app.
  bool isAppliedRecipe(ThemeRecipe recipe) => _isApplied && _recipe == recipe;

  set recipe(ThemeRecipe value) {
    if (value == _recipe) return;
    _recipe = value;
    notifyListeners();
  }

  set isApplied(bool value) {
    if (value == _isApplied) return;
    _isApplied = value;
    notifyListeners();
  }

  /// Makes [recipe] the recipe of the theme builder and the theme of the
  /// whole [app].
  void apply(MyAppState app, ThemeRecipe recipe) {
    this.recipe = recipe;
    isApplied = true;
    app.setThemes(
      light: recipe.buildTheme(Brightness.light),
      dark: recipe.buildTheme(Brightness.dark),
      themeMode: switch (recipe.appearance) {
        ThemeAppearance.light => ImpaktfullUiThemeMode.light,
        ThemeAppearance.dark => ImpaktfullUiThemeMode.dark,
        ThemeAppearance.both => app.themeMode,
      },
    );
  }

  /// The live demo, the app a link opens outside the web.
  static const liveDemoUrl =
      'https://example.impaktfull-ui.opensource.impaktfull.com';

  /// The link that opens the theme builder on [recipe]: the address of this
  /// app on the web (its routes are in the fragment), else the live demo.
  static String shareUrl(ThemeRecipe recipe) {
    final route = recipe.route;
    if (!kIsWeb) return '$liveDemoUrl/#$route';
    final base = Uri.base;
    return '${base.origin}${base.path}#$route';
  }

  /// Back to the default themes of the [app]. The recipe stays in the theme
  /// builder.
  void unapply(MyAppState app) {
    isApplied = false;
    app.resetThemes();
  }
}
