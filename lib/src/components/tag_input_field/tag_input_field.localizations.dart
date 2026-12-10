import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/util/localizations/localizations.dart';

class ImpaktfullUiTagInputFieldLocalizations
    extends ImpaktfullUiComponentLocalizations {
  /// What screen readers read for the remove button of a tag, e.g.
  /// `Remove flutter`.
  final String Function(String tag) removeTag;

  const ImpaktfullUiTagInputFieldLocalizations({
    this.removeTag = _defaultRemoveTag,
  });

  static ImpaktfullUiTagInputFieldLocalizations of(BuildContext context) =>
      ImpaktfullUiLocalizations.of<ImpaktfullUiTagInputFieldLocalizations>(
          context);

  ImpaktfullUiTagInputFieldLocalizations copyWith({
    String Function(String tag)? removeTag,
  }) =>
      ImpaktfullUiTagInputFieldLocalizations(
        removeTag: removeTag ?? this.removeTag,
      );
}

String _defaultRemoveTag(String tag) => 'Remove $tag';
