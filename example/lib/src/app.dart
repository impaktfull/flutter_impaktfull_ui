import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/navigator/navigator.dart';
import 'package:impaktfull_ui_example/src/util/themes.dart';

class MyApp extends StatefulWidget {
  /// The route the app opens on. Defaults to the route of the platform (the
  /// URL on the web).
  final String? initialRoute;

  const MyApp({
    this.initialRoute,
    super.key,
  });

  @override
  State<MyApp> createState() => MyAppState();

  static MyAppState of(BuildContext context, {bool useRootNavigator = false}) =>
      context.findRootAncestorStateOfType<MyAppState>()!;
}

class MyAppState extends State<MyApp> {
  ImpaktfullUiTheme _theme = ExampleThemes.defaultLight;
  ImpaktfullUiTheme? _darkTheme = ExampleThemes.defaultDark;
  ImpaktfullUiThemeMode _themeMode = ImpaktfullUiThemeMode.system;
  TargetPlatform? _targetPlatform;

  /// Light, dark or the brightness of the platform. Only switches between two
  /// themes when the active theme has a dark variant, see
  /// [ExampleThemes.pairOf].
  ImpaktfullUiThemeMode get themeMode => _themeMode;

  TargetPlatform? get targetPlatform => _targetPlatform;

  /// The light theme of the app, or the only theme when [darkTheme] is null.
  ImpaktfullUiTheme get lightTheme => _theme;

  /// The dark variant of [lightTheme], when it has one.
  ImpaktfullUiTheme? get darkTheme => _darkTheme;

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiApp(
      title: 'impaktfull ui',
      impaktfullUiTheme: _theme,
      impaktfullUiDarkTheme: _darkTheme,
      themeMode: _themeMode,
      targetPlatform: _targetPlatform,
      showDebugFlag: false,
      builder: (context, app) => ImpaktfullUiCommandMenu(
        shortcutActivator: const SingleActivator(
          LogicalKeyboardKey.space,
          meta: true,
          control: true,
        ),
        builder: (context, theme, controller) => ImpaktfullUiCommandMenuWindow(
          onCloseWindow: () => controller.hide(),
          onChanged: (value) {},
          hasBlurredBackground: true,
        ),
        child: app,
      ),
      navigatorKey: ImpaktfullUiNavigator.instance.navigatorKey,
      initialRoute:
          widget.initialRoute ?? ImpaktfullUiNavigator.instance.initialRoute,
      onGenerateRoute: ImpaktfullUiNavigator.instance.onGenerateRoute,
    );
  }

  /// Shows [theme]. A theme with a dark variant keeps its variant, so the
  /// appearance can still be switched with [setThemeMode].
  void setTheme(ImpaktfullUiTheme theme) {
    final (light, dark) = ExampleThemes.pairOf(theme);
    setState(() {
      _theme = light;
      _darkTheme = dark;
      _themeMode = theme == dark
          ? ImpaktfullUiThemeMode.dark
          : ImpaktfullUiThemeMode.light;
    });
  }

  /// Switches between the light and the dark variant of the active theme, or
  /// of the default theme when the active theme has no dark variant.
  void setThemeMode(ImpaktfullUiThemeMode themeMode) {
    setState(() {
      if (_darkTheme == null) {
        final (light, dark) = ExampleThemes.defaultPair;
        _theme = light;
        _darkTheme = dark;
      }
      _themeMode = themeMode;
    });
  }

  /// Shows [light] and [dark] (the themes of the theme builder) with
  /// [themeMode].
  void setThemes({
    required ImpaktfullUiTheme light,
    required ImpaktfullUiTheme? dark,
    required ImpaktfullUiThemeMode themeMode,
  }) {
    setState(() {
      _theme = light;
      _darkTheme = dark;
      _themeMode = themeMode;
    });
  }

  /// Back to the default themes of the app, keeping the appearance.
  void resetThemes() {
    final (light, dark) = ExampleThemes.defaultPair;
    setState(() {
      _theme = light;
      _darkTheme = dark;
    });
  }

  void setTargetPlatform(TargetPlatform? targetPlatform) {
    if (_targetPlatform == targetPlatform) return;
    _targetPlatform = targetPlatform;
    setState(() {});
  }
}
