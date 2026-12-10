import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/util/localizations/localizations.dart';

/// The names of the keys of an `ImpaktfullUiKbd`.
///
/// Apple platforms show the modifier keys as symbols (⌘, ⌥, ⇧, ⌃), the other
/// platforms show them as a text ([controlKey], [alt], [shift], [meta]).
/// Screen readers always read the full name of every key.
class ImpaktfullUiKbdLocalizations extends ImpaktfullUiComponentLocalizations {
  /// The name of the command key (⌘) that screen readers read.
  final String command;

  /// The name of the control key that screen readers read.
  final String control;

  /// The name of the option key (⌥) that screen readers read.
  final String option;

  /// The alt key, shown on the keycap and read by screen readers.
  final String alt;

  /// The shift key, shown on the keycap (not on Apple platforms, which show
  /// ⇧) and read by screen readers.
  final String shift;

  /// The meta (Windows or Super) key outside of Apple platforms, shown on the
  /// keycap and read by screen readers.
  final String meta;

  /// The enter key, shown on the keycap (not on Apple platforms, which show
  /// ↩) and read by screen readers.
  final String enter;

  /// The name of the escape key that screen readers read.
  final String escape;

  /// The backspace key, shown on the keycap (not on Apple platforms, which
  /// show ⌫) and read by screen readers.
  final String backspace;

  /// The name of the delete key that screen readers read.
  final String delete;

  /// The tab key, shown on the keycap (not on Apple platforms, which show ⇥)
  /// and read by screen readers.
  final String tab;

  /// The space bar, shown on the keycap and read by screen readers.
  final String space;

  /// The name of the arrow up key (↑) that screen readers read.
  final String arrowUp;

  /// The name of the arrow down key (↓) that screen readers read.
  final String arrowDown;

  /// The name of the arrow left key (←) that screen readers read.
  final String arrowLeft;

  /// The name of the arrow right key (→) that screen readers read.
  final String arrowRight;

  /// The control key on the keycap outside of Apple platforms, e.g. `Ctrl`
  /// (`Strg` on a German keyboard).
  final String controlKey;

  /// The escape key on the keycap, e.g. `Esc`.
  final String escapeKey;

  /// The delete key on the keycap outside of Apple platforms, e.g. `Del`.
  final String deleteKey;

  /// What screen readers read for the whole shortcut, from the names of its
  /// keys, e.g. `Command K`.
  final String Function(List<String> keys) shortcutLabel;

  const ImpaktfullUiKbdLocalizations({
    this.command = 'Command',
    this.control = 'Control',
    this.option = 'Option',
    this.alt = 'Alt',
    this.shift = 'Shift',
    this.meta = 'Meta',
    this.enter = 'Enter',
    this.escape = 'Escape',
    this.backspace = 'Backspace',
    this.delete = 'Delete',
    this.tab = 'Tab',
    this.space = 'Space',
    this.arrowUp = 'Arrow up',
    this.arrowDown = 'Arrow down',
    this.arrowLeft = 'Arrow left',
    this.arrowRight = 'Arrow right',
    this.controlKey = 'Ctrl',
    this.escapeKey = 'Esc',
    this.deleteKey = 'Del',
    this.shortcutLabel = _defaultShortcutLabel,
  });

  static ImpaktfullUiKbdLocalizations of(BuildContext context) =>
      ImpaktfullUiLocalizations.of<ImpaktfullUiKbdLocalizations>(context);

  ImpaktfullUiKbdLocalizations copyWith({
    String? alt,
    String? arrowDown,
    String? arrowLeft,
    String? arrowRight,
    String? arrowUp,
    String? backspace,
    String? command,
    String? control,
    String? controlKey,
    String? delete,
    String? deleteKey,
    String? enter,
    String? escape,
    String? escapeKey,
    String? meta,
    String? option,
    String Function(List<String> keys)? shortcutLabel,
    String? shift,
    String? space,
    String? tab,
  }) =>
      ImpaktfullUiKbdLocalizations(
        alt: alt ?? this.alt,
        arrowDown: arrowDown ?? this.arrowDown,
        arrowLeft: arrowLeft ?? this.arrowLeft,
        arrowRight: arrowRight ?? this.arrowRight,
        arrowUp: arrowUp ?? this.arrowUp,
        backspace: backspace ?? this.backspace,
        command: command ?? this.command,
        control: control ?? this.control,
        controlKey: controlKey ?? this.controlKey,
        delete: delete ?? this.delete,
        deleteKey: deleteKey ?? this.deleteKey,
        enter: enter ?? this.enter,
        escape: escape ?? this.escape,
        escapeKey: escapeKey ?? this.escapeKey,
        meta: meta ?? this.meta,
        option: option ?? this.option,
        shortcutLabel: shortcutLabel ?? this.shortcutLabel,
        shift: shift ?? this.shift,
        space: space ?? this.space,
        tab: tab ?? this.tab,
      );
}

String _defaultShortcutLabel(List<String> keys) => keys.join(' ');
