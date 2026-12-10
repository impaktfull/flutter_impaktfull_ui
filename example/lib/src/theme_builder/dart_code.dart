/// A tiny model of Dart expressions, to print generated code the way
/// `dart format` lays it out: on one line when it fits in 80 columns, else
/// one named argument per line with a trailing comma.
sealed class DartExpression {
  const DartExpression();

  /// The expression on one line.
  String get oneLine;

  /// The expression, starting at [column] of a line that is indented with
  /// [indent] spaces and followed by [trailing] characters (`,` or `;`).
  String format(int column, int indent, [int trailing = 0]);
}

/// Code that is printed as it is: `null`, `'Geist'`, `const Color(...)`.
class DartRaw extends DartExpression {
  final String code;

  const DartRaw(this.code);

  @override
  String get oneLine => code;

  @override
  String format(int column, int indent, [int trailing = 0]) => code;
}

class DartArgument {
  final String name;
  final DartExpression value;

  const DartArgument(this.name, this.value);
}

/// A call with named arguments: `ImpaktfullUiTheme.getDefault(...)`.
class DartCall extends DartExpression {
  static const lineLength = 80;

  final String target;
  final List<DartArgument> arguments;

  const DartCall(this.target, [this.arguments = const []]);

  @override
  String get oneLine =>
      '$target(${arguments.map((a) => '${a.name}: ${a.value.oneLine}').join(', ')})';

  /// The call at the start of a line indented with [indent], followed by
  /// [trailing] characters.
  String formatAt(int indent, [int trailing = 0]) =>
      format(indent, indent, trailing);

  @override
  String format(int column, int indent, [int trailing = 0]) {
    final line = oneLine;
    if (arguments.isEmpty || column + line.length + trailing <= lineLength) {
      return line;
    }
    final argumentIndent = indent + 2;
    final buffer = StringBuffer('$target(\n');
    for (final argument in arguments) {
      final prefix = '${' ' * argumentIndent}${argument.name}: ';
      buffer
        ..write(prefix)
        ..write(argument.value.format(prefix.length, argumentIndent, 1))
        ..write(',\n');
    }
    buffer.write('${' ' * indent})');
    return buffer.toString();
  }
}
