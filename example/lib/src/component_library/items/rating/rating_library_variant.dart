import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/items/rating/rating_library_item.dart';
import 'package:impaktfull_ui_example/src/widget/component/components_library_variant_descriptor.dart';

class RatingLibraryVariant
    extends ComponentLibraryVariant<RatingLibraryPrimaryInputs> {
  const RatingLibraryVariant();

  @override
  String get title => 'Default';

  @override
  List<Widget> build(BuildContext context, RatingLibraryPrimaryInputs inputs) {
    final value = inputs.value.value ?? 0;
    final allowHalf = inputs.allowHalf.value ?? false;
    final size = inputs.size.value ?? ImpaktfullUiRatingSize.medium;
    return [
      ComponentsLibraryVariantDescriptor(
        title: 'Default',
        child: ImpaktfullUiRating(
          value: value,
          allowHalf: allowHalf,
          size: size,
          semanticLabel: 'Your rating',
          onChanged: inputs.value.updateState,
        ),
      ),
      ComponentsLibraryVariantDescriptor(
        title: 'Read-only (onChanged: null)',
        child: ImpaktfullUiRating(
          value: 4.3,
          size: size,
          semanticLabel: 'Average rating',
          onChanged: null,
        ),
      ),
      ComponentsLibraryVariantDescriptor(
        title: 'Max 10',
        child: ImpaktfullUiRating(
          value: value * 2,
          max: 10,
          allowHalf: allowHalf,
          size: ImpaktfullUiRatingSize.small,
          onChanged: (value) => inputs.value.updateState(value / 2),
        ),
      ),
    ];
  }

  @override
  RatingLibraryPrimaryInputs inputs() => RatingLibraryPrimaryInputs();
}

class RatingLibraryPrimaryInputs extends RatingLibraryInputs {}
