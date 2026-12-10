import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/components/kbd/kbd.localizations.dart';
import 'package:impaktfull_ui/src/components/kbd/kbd_style.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'kbd.localizations.dart';
export 'kbd_style.dart';

/// A keyboard shortcut, shown as small keycaps: `⌘` `K`.
///
/// Pass the keys as texts:
///
/// ```dart
/// const ImpaktfullUiKbd(keys: ['⌘', 'K'])
/// ```
///
/// or pass the [SingleActivator] of the shortcut, and the keycaps follow the
/// platform: symbols on Apple platforms (`⌘` `⇧` `K`), texts elsewhere
/// (`Ctrl` `Shift` `K`):
///
/// ```dart
/// final isApple = defaultTargetPlatform == TargetPlatform.macOS ||
///     defaultTargetPlatform == TargetPlatform.iOS;
/// ImpaktfullUiKbd.shortcut(
///   SingleActivator(LogicalKeyboardKey.keyK, meta: isApple, control: !isApple),
/// )
/// ```
///
/// Screen readers read the full names of the keys, e.g. `Command K`, from
/// [ImpaktfullUiKbdLocalizations].
class ImpaktfullUiKbd extends StatelessWidget {
  /// The keys, one keycap each, e.g. `['⌘', 'K']`. Empty for
  /// [ImpaktfullUiKbd.shortcut].
  final List<String> keys;

  /// The shortcut to show, see [ImpaktfullUiKbd.shortcut].
  final SingleActivator? shortcut;

  /// What screen readers read instead of the names of the keys.
  final String? semanticLabel;

  /// The names of the keys. Defaults to the localizations of the app.
  final ImpaktfullUiKbdLocalizations? localizations;

  final ImpaktfullUiKbdTheme? theme;

  const ImpaktfullUiKbd({
    required this.keys,
    this.semanticLabel,
    this.localizations,
    this.theme,
    super.key,
  }) : shortcut = null;

  /// The keys of [shortcut]: its modifiers in the order of the platform
  /// (`⌃` `⌥` `⇧` `⌘` on Apple platforms, `Ctrl` `Alt` `Shift` `Meta`
  /// elsewhere), followed by its trigger.
  const ImpaktfullUiKbd.shortcut(
    SingleActivator this.shortcut, {
    this.semanticLabel,
    this.localizations,
    this.theme,
    super.key,
  }) : keys = const [];

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiOverridableComponentBuilder(
      component: this,
      overrideComponentTheme: theme,
      builder: (context, componentTheme) {
        final localizations =
            this.localizations ?? ImpaktfullUiKbdLocalizations.of(context);
        final shortcut = this.shortcut;
        final keycaps = shortcut == null
            ? [
                for (final key in keys)
                  _Keycap(key, _spokenName(key, localizations)),
              ]
            : _keycapsOf(shortcut, localizations);
        final colors = componentTheme.colors;
        final dimens = componentTheme.dimens;
        final textStyle =
            componentTheme.textStyles.key.copyWith(color: colors.text);
        final children = <Widget>[];
        for (final keycap in keycaps) {
          if (children.isNotEmpty) {
            children.add(SizedBox(width: dimens.spacing));
          }
          children.add(
            Container(
              constraints: BoxConstraints(
                minHeight: dimens.minHeight,
                minWidth: dimens.minWidth,
              ),
              padding: dimens.padding,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.background,
                borderRadius: dimens.borderRadius,
                border: Border.all(
                  color: colors.border,
                  width: dimens.borderWidth,
                ),
              ),
              child: Text(
                keycap.label,
                style: textStyle,
                maxLines: 1,
              ),
            ),
          );
        }
        final spokenNames = keycaps.map((keycap) => keycap.spokenName).toList();
        return Semantics(
          container: true,
          label: semanticLabel ?? localizations.shortcutLabel(spokenNames),
          child: ExcludeSemantics(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: children,
            ),
          ),
        );
      },
    );
  }

  static bool get _isApple =>
      defaultTargetPlatform == TargetPlatform.macOS ||
      defaultTargetPlatform == TargetPlatform.iOS;

  static List<_Keycap> _keycapsOf(
    SingleActivator shortcut,
    ImpaktfullUiKbdLocalizations localizations,
  ) {
    final isApple = _isApple;
    final trigger = shortcut.trigger;
    return [
      if (isApple) ...[
        if (shortcut.control) _Keycap('⌃', localizations.control),
        if (shortcut.alt) _Keycap('⌥', localizations.option),
        if (shortcut.shift) _Keycap('⇧', localizations.shift),
        if (shortcut.meta) _Keycap('⌘', localizations.command),
      ] else ...[
        if (shortcut.control)
          _Keycap(localizations.controlKey, localizations.control),
        if (shortcut.alt) _Keycap(localizations.alt, localizations.alt),
        if (shortcut.shift) _Keycap(localizations.shift, localizations.shift),
        if (shortcut.meta) _Keycap(localizations.meta, localizations.meta),
      ],
      _keycapOfTrigger(trigger, localizations, isApple: isApple),
    ];
  }

  static _Keycap _keycapOfTrigger(
    LogicalKeyboardKey key,
    ImpaktfullUiKbdLocalizations localizations, {
    required bool isApple,
  }) {
    if (key == LogicalKeyboardKey.arrowUp) {
      return _Keycap('↑', localizations.arrowUp);
    } else if (key == LogicalKeyboardKey.arrowDown) {
      return _Keycap('↓', localizations.arrowDown);
    } else if (key == LogicalKeyboardKey.arrowLeft) {
      return _Keycap('←', localizations.arrowLeft);
    } else if (key == LogicalKeyboardKey.arrowRight) {
      return _Keycap('→', localizations.arrowRight);
    } else if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter) {
      return _Keycap(isApple ? '↩' : localizations.enter, localizations.enter);
    } else if (key == LogicalKeyboardKey.escape) {
      return _Keycap(localizations.escapeKey, localizations.escape);
    } else if (key == LogicalKeyboardKey.backspace) {
      return _Keycap(
          isApple ? '⌫' : localizations.backspace, localizations.backspace);
    } else if (key == LogicalKeyboardKey.delete) {
      return _Keycap(
          isApple ? '⌦' : localizations.deleteKey, localizations.delete);
    } else if (key == LogicalKeyboardKey.tab) {
      return _Keycap(isApple ? '⇥' : localizations.tab, localizations.tab);
    } else if (key == LogicalKeyboardKey.space) {
      return _Keycap(localizations.space, localizations.space);
    }
    final label = key.keyLabel;
    final shownLabel = label.length == 1 ? label.toUpperCase() : label;
    return _Keycap(shownLabel, shownLabel);
  }

  /// The name screen readers read for a key that was passed as a text: the
  /// full name of a symbol (`⌘` is `Command`), or the text itself.
  static String _spokenName(
    String key,
    ImpaktfullUiKbdLocalizations localizations,
  ) {
    switch (key) {
      case '⌘':
        return localizations.command;
      case '⌃':
        return localizations.control;
      case '⌥':
        return localizations.option;
      case '⇧':
        return localizations.shift;
      case '↩':
      case '↵':
      case '⏎':
        return localizations.enter;
      case '⎋':
        return localizations.escape;
      case '⌫':
        return localizations.backspace;
      case '⌦':
        return localizations.delete;
      case '⇥':
        return localizations.tab;
      case '↑':
        return localizations.arrowUp;
      case '↓':
        return localizations.arrowDown;
      case '←':
        return localizations.arrowLeft;
      case '→':
        return localizations.arrowRight;
    }
    return key;
  }
}

class _Keycap {
  /// The text on the keycap.
  final String label;

  /// What screen readers read for the key.
  final String spokenName;

  const _Keycap(this.label, this.spokenName);
}
