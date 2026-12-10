import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/util/localizations/localizations.dart';

class ImpaktfullUiRatingLocalizations
    extends ImpaktfullUiComponentLocalizations {
  /// What screen readers read as the value of the rating, e.g.
  /// `3.5 of 5 stars`. [value] is already formatted in the locale of the app.
  final String Function(String value, int max) valueLabel;

  const ImpaktfullUiRatingLocalizations({
    this.valueLabel = _defaultValueLabel,
  });

  static ImpaktfullUiRatingLocalizations of(BuildContext context) =>
      ImpaktfullUiLocalizations.of<ImpaktfullUiRatingLocalizations>(context);

  ImpaktfullUiRatingLocalizations copyWith({
    String Function(String value, int max)? valueLabel,
  }) =>
      ImpaktfullUiRatingLocalizations(
        valueLabel: valueLabel ?? this.valueLabel,
      );
}

String _defaultValueLabel(String value, int max) => '$value of $max stars';
