import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/knob.dart';

/// An icon of the theme (`theme.assets.icons`), or none: the icons of a
/// playground come from the theme, so the code needs no other package.
enum PlaygroundIcon {
  none,
  add,
  arrowRight,
  check,
  copy,
  edit,
  search,
  settings,
  share,
  user;

  ImpaktfullUiAsset? asset(ImpaktfullUiTheme theme) {
    final icons = theme.assets.icons;
    return switch (this) {
      PlaygroundIcon.none => null,
      PlaygroundIcon.add => icons.add,
      PlaygroundIcon.arrowRight => icons.arrowRight,
      PlaygroundIcon.check => icons.check,
      PlaygroundIcon.copy => icons.copy,
      PlaygroundIcon.edit => icons.edit,
      PlaygroundIcon.search => icons.search,
      PlaygroundIcon.settings => icons.settings,
      PlaygroundIcon.share => icons.share,
      PlaygroundIcon.user => icons.user,
    };
  }

  /// The code that reads the icon: `theme.assets.icons.add`.
  String get code => 'theme.assets.icons.$name';

  bool get isNone => this == PlaygroundIcon.none;

  static ChoiceKnob<PlaygroundIcon> knob(
    String label,
    PlaygroundIcon initialValue, {
    bool allowNone = true,
  }) =>
      ChoiceKnob<PlaygroundIcon>(
        label,
        initialValue,
        options: [
          for (final icon in values)
            if (allowNone || icon != PlaygroundIcon.none) icon,
        ],
        titleOf: (icon) => icon.name,
      );
}
