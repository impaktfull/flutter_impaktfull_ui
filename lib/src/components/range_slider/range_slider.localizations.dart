import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/util/localizations/localizations.dart';

class ImpaktfullUiRangeSliderLocalizations
    extends ImpaktfullUiComponentLocalizations {
  /// What screen readers read for the thumb of the start of the range. [label]
  /// is the `semanticLabel` of the range slider, e.g. `Price, minimum`.
  final String Function(String? label) startThumbLabel;

  /// What screen readers read for the thumb of the end of the range. [label]
  /// is the `semanticLabel` of the range slider, e.g. `Price, maximum`.
  final String Function(String? label) endThumbLabel;

  const ImpaktfullUiRangeSliderLocalizations({
    this.startThumbLabel = _defaultStartThumbLabel,
    this.endThumbLabel = _defaultEndThumbLabel,
  });

  static ImpaktfullUiRangeSliderLocalizations of(BuildContext context) =>
      ImpaktfullUiLocalizations.of<ImpaktfullUiRangeSliderLocalizations>(
          context);

  ImpaktfullUiRangeSliderLocalizations copyWith({
    String Function(String? label)? endThumbLabel,
    String Function(String? label)? startThumbLabel,
  }) =>
      ImpaktfullUiRangeSliderLocalizations(
        endThumbLabel: endThumbLabel ?? this.endThumbLabel,
        startThumbLabel: startThumbLabel ?? this.startThumbLabel,
      );
}

String _defaultStartThumbLabel(String? label) =>
    label == null ? 'Minimum' : '$label, minimum';

String _defaultEndThumbLabel(String? label) =>
    label == null ? 'Maximum' : '$label, maximum';
