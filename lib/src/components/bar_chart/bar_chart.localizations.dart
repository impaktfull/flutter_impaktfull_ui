import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/util/localizations/localizations.dart';

class ImpaktfullUiBarChartLocalizations
    extends ImpaktfullUiComponentLocalizations {
  /// What screen readers announce for a chart without a `semanticLabel`,
  /// e.g. `Bar chart with 2 series and 6 categories`.
  final String Function(int amountOfSeries, int amountOfCategories) summary;

  /// What screen readers announce for one bar, e.g. `March, Desktop: 300`.
  /// [value] is already formatted.
  final String Function(String category, String series, String value) barLabel;

  const ImpaktfullUiBarChartLocalizations({
    this.summary = _defaultSummary,
    this.barLabel = _defaultBarLabel,
  });

  static ImpaktfullUiBarChartLocalizations of(BuildContext context) =>
      ImpaktfullUiLocalizations.of<ImpaktfullUiBarChartLocalizations>(context);

  ImpaktfullUiBarChartLocalizations copyWith({
    String Function(String category, String series, String value)? barLabel,
    String Function(int amountOfSeries, int amountOfCategories)? summary,
  }) =>
      ImpaktfullUiBarChartLocalizations(
        barLabel: barLabel ?? this.barLabel,
        summary: summary ?? this.summary,
      );
}

String _defaultSummary(int amountOfSeries, int amountOfCategories) {
  final categories = amountOfCategories == 1 ? 'category' : 'categories';
  return 'Bar chart with $amountOfSeries series and '
      '$amountOfCategories $categories';
}

String _defaultBarLabel(String category, String series, String value) =>
    '$category, $series: $value';
