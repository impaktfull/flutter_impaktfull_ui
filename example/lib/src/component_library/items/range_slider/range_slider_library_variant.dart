import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/items/range_slider/range_slider_library_item.dart';
import 'package:impaktfull_ui_example/src/widget/component/components_library_variant_descriptor.dart';

class RangeSliderLibraryVariant
    extends ComponentLibraryVariant<RangeSliderLibraryPrimaryInputs> {
  const RangeSliderLibraryVariant();

  @override
  String get title => 'Default';

  @override
  List<Widget> build(
    BuildContext context,
    RangeSliderLibraryPrimaryInputs inputs,
  ) {
    final start = inputs.start.value ?? 0;
    final end = inputs.end.value ?? 100;
    final value = RangeValues(math.min(start, end), math.max(start, end));
    final divisions = inputs.divisions.value ?? 0;
    void onChanged(RangeValues value) {
      inputs.start.updateState(value.start);
      inputs.end.updateState(value.end);
    }

    return [
      ComponentsLibraryVariantDescriptor(
        title: 'Default',
        child: ImpaktfullUiRangeSlider(
          value: value,
          min: 0,
          max: 100,
          semanticLabel: 'Price',
          onChanged: onChanged,
        ),
      ),
      ComponentsLibraryVariantDescriptor(
        title: 'With divisions',
        child: ImpaktfullUiRangeSlider(
          value: value,
          min: 0,
          max: 100,
          divisions: divisions == 0 ? null : divisions,
          semanticLabel: 'Price',
          onChanged: onChanged,
        ),
      ),
      ComponentsLibraryVariantDescriptor(
        title: 'Disabled (onChanged: null)',
        child: ImpaktfullUiRangeSlider(
          value: value,
          min: 0,
          max: 100,
          onChanged: null,
        ),
      ),
    ];
  }

  @override
  RangeSliderLibraryPrimaryInputs inputs() => RangeSliderLibraryPrimaryInputs();
}

class RangeSliderLibraryPrimaryInputs extends RangeSliderLibraryInputs {}
