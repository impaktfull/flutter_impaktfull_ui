import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/util/localizations/localizations.dart';

class ImpaktfullUiPieChartLocalizations
    extends ImpaktfullUiComponentLocalizations {
  /// What screen readers announce for a chart without a `semanticLabel`,
  /// e.g. `Pie chart with 4 segments`.
  final String Function(int amountOfSegments) summary;

  /// What screen readers announce for one segment, e.g. `Photos: 40%`.
  /// [percentage] and [value] are already formatted.
  final String Function(String title, String percentage, String value)
      segmentLabel;

  const ImpaktfullUiPieChartLocalizations({
    this.summary = _defaultSummary,
    this.segmentLabel = _defaultSegmentLabel,
  });

  static ImpaktfullUiPieChartLocalizations of(BuildContext context) =>
      ImpaktfullUiLocalizations.of<ImpaktfullUiPieChartLocalizations>(context);

  ImpaktfullUiPieChartLocalizations copyWith({
    String Function(String title, String percentage, String value)?
        segmentLabel,
    String Function(int amountOfSegments)? summary,
  }) =>
      ImpaktfullUiPieChartLocalizations(
        segmentLabel: segmentLabel ?? this.segmentLabel,
        summary: summary ?? this.summary,
      );
}

String _defaultSummary(int amountOfSegments) {
  final segments = amountOfSegments == 1 ? 'segment' : 'segments';
  return 'Pie chart with $amountOfSegments $segments';
}

String _defaultSegmentLabel(String title, String percentage, String value) =>
    '$title: $percentage';
