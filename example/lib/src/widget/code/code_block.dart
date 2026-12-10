import 'package:flutter/services.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Dart code in a card: Geist Mono with light syntax highlighting, a title
/// and a button that copies the code to the clipboard.
class CodeBlock extends StatelessWidget {
  final String code;

  /// Shown above the code, e.g. `main.dart`.
  final String? title;

  /// Shown under the code, e.g. which fonts the code needs.
  final String? footer;

  /// The code scrolls in its card instead of growing with it.
  final bool expand;

  const CodeBlock({
    required this.code,
    this.title,
    this.footer,
    this.expand = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final codeText = SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(16),
      child: SelectableText.rich(
        DartHighlighter.of(theme).highlight(code),
        style: codeStyle(theme),
      ),
    );
    return ImpaktfullUiCard(
      padding: EdgeInsets.zero,
      child: ImpaktfullUiAutoLayout.vertical(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 8, 8),
            child: ImpaktfullUiAutoLayout.horizontal(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ImpaktfullUiAssetWidget(
                  asset: ImpaktfullUiAsset.icon(PhosphorIcons.code),
                  color: theme.colors.textTertiary,
                  size: 16,
                ),
                Expanded(
                  child: Text(
                    title ?? 'Dart',
                    style: theme.textStyles.onCardTertiary.text.small,
                  ),
                ),
                ImpaktfullUiButton(
                  type: ImpaktfullUiButtonType.secondaryGrey,
                  size: ImpaktfullUiButtonSize.small,
                  title: 'Copy',
                  leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.copy),
                  onTap: () => copy(context, code),
                ),
              ],
            ),
          ),
          const ImpaktfullUiDivider(),
          if (expand) ...[
            Expanded(child: SingleChildScrollView(child: codeText)),
          ] else ...[
            codeText,
          ],
          if (footer != null) ...[
            const ImpaktfullUiDivider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Text(
                footer!,
                style: theme.textStyles.onCardTertiary.text.small,
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// The style of code: the mono family of the default theme, at 13.
  static TextStyle codeStyle(ImpaktfullUiTheme theme) =>
      theme.textStyles.onCard.text.small.copyWith(
        fontFamily: 'GeistMono',
        fontSize: 13,
        height: 20 / 13,
        letterSpacing: 0,
      );

  /// Copies [code] and confirms it with a notification.
  static Future<void> copy(BuildContext context, String code) async {
    await Clipboard.setData(ClipboardData(text: code));
    if (!context.mounted) return;
    ImpaktfullUiNotification.show(
      context: context,
      title: 'Copied to the clipboard',
      type: ImpaktfullUiNotificationType.success,
    );
  }
}

/// A small highlighter for the Dart snippets of the example app: comments,
/// strings, numbers, keywords and types, in the muted colours of the theme.
class DartHighlighter {
  final Color plain;
  final Color comment;
  final Color keyword;
  final Color type;
  final Color string;
  final Color number;

  const DartHighlighter({
    required this.plain,
    required this.comment,
    required this.keyword,
    required this.type,
    required this.string,
    required this.number,
  });

  factory DartHighlighter.of(ImpaktfullUiTheme theme) {
    final isDark = theme.brightness == Brightness.dark;
    return DartHighlighter(
      plain: theme.colors.text,
      comment: theme.colors.textTertiary,
      keyword: isDark ? const Color(0xFFC4B5FD) : const Color(0xFF6D28D9),
      type: isDark ? const Color(0xFF7DD3FC) : const Color(0xFF0369A1),
      string: isDark ? const Color(0xFF86EFAC) : const Color(0xFF15803D),
      number: isDark ? const Color(0xFFFDBA74) : const Color(0xFFC2410C),
    );
  }

  static const _keywords = {
    'final',
    'const',
    'var',
    'true',
    'false',
    'null',
    'return',
    'class',
    'extends',
    'import',
    'void',
    'await',
    'async',
    'if',
    'else',
    'for',
    'in',
    'new',
    'super',
    'this',
    'static',
  };

  static final _token = RegExp(
    r"(//[^\n]*)|('(?:[^'\\\n]|\\.)*')|(\b0x[0-9A-Fa-f]+\b|\b\d+(?:\.\d+)?\b)|(\b[A-Za-z_]\w*\b)",
  );

  TextSpan highlight(String code) {
    final spans = <TextSpan>[];
    var index = 0;
    for (final match in _token.allMatches(code)) {
      if (match.start > index) {
        spans.add(TextSpan(text: code.substring(index, match.start)));
      }
      final text = match.group(0)!;
      final Color? color;
      if (match.group(1) != null) {
        color = comment;
      } else if (match.group(2) != null) {
        color = string;
      } else if (match.group(3) != null) {
        color = number;
      } else if (_keywords.contains(text)) {
        color = keyword;
      } else if (text.startsWith(RegExp('[A-Z]'))) {
        color = type;
      } else {
        color = null;
      }
      spans.add(
        TextSpan(
          text: text,
          style: color == null ? null : TextStyle(color: color),
        ),
      );
      index = match.end;
    }
    if (index < code.length) spans.add(TextSpan(text: code.substring(index)));
    return TextSpan(style: TextStyle(color: plain), children: spans);
  }
}
