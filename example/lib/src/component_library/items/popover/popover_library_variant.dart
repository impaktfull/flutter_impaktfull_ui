import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/component_library/items/popover/popover_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';

class PopoverLibraryVariant
    extends ComponentLibraryVariant<PopoverLibraryPrimaryInputs> {
  const PopoverLibraryVariant();

  @override
  String get title => 'Default';

  @override
  List<Widget> build(BuildContext context, PopoverLibraryPrimaryInputs inputs) {
    final theme = ImpaktfullUiTheme.of(context);
    return [
      for (final alignment in ImpaktfullUiPopoverAlignment.values)
        ImpaktfullUiPopover(
          alignment: alignment,
          semanticLabel: 'Filters',
          targetBuilder: (context, controller) => ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.secondaryGrey,
            title: 'Filters (${alignment.name})',
            onTap: controller.toggle,
          ),
          builder: (context) => ImpaktfullUiAutoLayout.vertical(
            spacing: 8,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Filters', style: theme.textStyles.onCard.text.medium),
              Text(
                'Show only the projects that changed this week.',
                style: theme.textStyles.onCardSecondary.text.small,
              ),
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.primary,
                title: 'Apply',
                onTap: () => ImpaktfullUiNotification.show(title: 'Applied'),
              ),
            ],
          ),
        ),
      ImpaktfullUiPopover(
        semanticLabel: 'Help',
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: ImpaktfullUiAssetWidget(
            asset: theme.assets.icons.info,
            color: theme.colors.text,
          ),
        ),
        builder: (context) => Text(
          'A popover shows a short explanation next to the widget it belongs '
          'to.',
          style: theme.textStyles.onCard.text.small,
        ),
      ),
    ];
  }

  @override
  PopoverLibraryPrimaryInputs inputs() => PopoverLibraryPrimaryInputs();
}

class PopoverLibraryPrimaryInputs extends PopoverLibraryInputs {}
