import 'package:impaktfull_ui_example/src/catalog/playground/knob.dart';
import 'package:material_ui/material_ui.dart';

/// Changes the value of a knob, for a preview that is interactive itself (a
/// switch that is toggled in the preview updates its `value` knob).
typedef KnobSetter = void Function<T>(Knob<T> knob, T value);

/// The live preview of a component in the catalog: its [knobs], the widget
/// they configure and the Dart code of that same configuration.
///
/// [build] and [code] read the same [KnobValues], so the code always shows
/// what the preview renders.
abstract class CatalogPlayground {
  const CatalogPlayground();

  List<Knob<Object?>> get knobs;

  Widget build(BuildContext context, KnobValues values, KnobSetter set);

  String code(KnobValues values);

  /// Whether the preview stretches to the width of the preview area (an
  /// input field, a chart) instead of being centered at its own size.
  bool get fillWidth => false;
}

/// Prefixes [code] with `final theme = ImpaktfullUiTheme.of(context);` when
/// it reads the theme.
String withTheme(String code) => code.contains('theme.')
    ? 'final theme = ImpaktfullUiTheme.of(context);\n\n$code'
    : code;

/// A constructor call in Dart, printed the way `dart format` would: one
/// argument per line with a trailing comma, or on one line without any.
class DartCall {
  final String name;
  final List<(String?, String)> _arguments = [];
  final bool isConst;

  DartCall(this.name, {this.isConst = false});

  /// Adds `name: code`, or a positional [code] when [name] is null.
  DartCall arg(String? name, String code) {
    _arguments.add((name, code));
    return this;
  }

  /// Adds the argument only when [condition] is true: a parameter that has
  /// its default value is left out of the code.
  DartCall argIf(bool condition, String name, String Function() code) {
    if (condition) arg(name, code());
    return this;
  }

  @override
  String toString() => format();

  String format([int indent = 0]) {
    final prefix = isConst ? 'const ' : '';
    if (_arguments.isEmpty) return '$prefix$name()';
    final pad = '  ' * (indent + 1);
    final buffer = StringBuffer('$prefix$name(\n');
    for (final (name, code) in _arguments) {
      final indented = code.replaceAll('\n', '\n$pad');
      buffer.writeln(name == null ? '$pad$indented,' : '$pad$name: $indented,');
    }
    buffer.write('${'  ' * indent})');
    return buffer.toString();
  }
}

/// A list literal of [items], one per line.
String dartList(List<String> items) {
  if (items.isEmpty) return '[]';
  final buffer = StringBuffer('[\n');
  for (final item in items) {
    buffer.writeln('  ${item.replaceAll('\n', '\n  ')},');
  }
  buffer.write(']');
  return buffer.toString();
}

/// [value] as a Dart string literal.
String dartString(String value) =>
    "'${value.replaceAll(r'\', r'\\').replaceAll("'", r"\'").replaceAll(r'$', r'\$')}'";

/// [value] as a Dart number literal: `4` or `4.5`.
String dartNumber(double value) => value == value.roundToDouble()
    ? '${value.round()}'
    : '${(value * 100).round() / 100}';

/// An enum value as Dart code: `ImpaktfullUiButtonType.primary`.
String dartEnum(Enum value) => value.toString();
