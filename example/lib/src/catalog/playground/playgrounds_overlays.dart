import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/knob.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/playground.dart';
import 'package:material_ui/material_ui.dart';

void _tapped(String title) => ImpaktfullUiNotification.show(title: title);

class NotificationPlayground extends CatalogPlayground {
  final type = ChoiceKnob.enumValues(
    'Type',
    ImpaktfullUiNotificationType.success,
    ImpaktfullUiNotificationType.values,
  );
  final title = const TextKnob('Title', 'Invoice sent');
  final subtitle = const TextKnob(
    'Subtitle',
    'Acme Corp received INV-2041 for €1,250.',
  );
  final closable = const BoolKnob('Close button', true);

  NotificationPlayground();

  @override
  List<Knob<Object?>> get knobs => [type, title, subtitle, closable];

  @override
  bool get fillWidth => true;

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final subtitle = values(this.subtitle);
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        ImpaktfullUiNotification(
          type: values(type),
          title: values(title),
          subtitle: subtitle.isEmpty ? null : subtitle,
          onCloseTapped: values(closable) ? () => _tapped('Closed') : null,
        ),
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.secondaryGrey,
          title: 'Show as a snack',
          onTap: () => ImpaktfullUiNotification.show(
            context: context,
            type: values(type),
            title: values(title),
            subtitle: subtitle.isEmpty ? null : subtitle,
          ),
        ),
      ],
    );
  }

  @override
  String code(KnobValues values) {
    final subtitle = values(this.subtitle);
    final inline = DartCall('ImpaktfullUiNotification')
        .argIf(values(type) != ImpaktfullUiNotificationType.success, 'type',
            () => dartEnum(values(type)))
        .arg('title', dartString(values(title)))
        .argIf(subtitle.isNotEmpty, 'subtitle', () => dartString(subtitle))
        .argIf(values(closable), 'onCloseTapped', () => '_onCloseTapped')
        .format();
    final snack = DartCall('ImpaktfullUiNotification.show')
        .arg('context', 'context')
        .argIf(values(type) != ImpaktfullUiNotificationType.success, 'type',
            () => dartEnum(values(type)))
        .arg('title', dartString(values(title)))
        .argIf(subtitle.isNotEmpty, 'subtitle', () => dartString(subtitle))
        .format();
    return '// Inline\n$inline\n\n// As a snack, on top of the screen\n$snack;';
  }
}

class ModalPlayground extends CatalogPlayground {
  final title = const TextKnob('Title', 'Delete project?');
  final subtitle = const TextKnob(
    'Subtitle',
    'Website redesign and its 48 tasks are deleted for everyone.',
  );
  final headerIcon = const BoolKnob('Header icon', true);
  final showDividers = const BoolKnob('Dividers', false);
  final blurred = const BoolKnob('Blurred background', false);

  ModalPlayground();

  @override
  List<Knob<Object?>> get knobs =>
      [title, subtitle, headerIcon, showDividers, blurred];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    final subtitle = values(this.subtitle);
    return Center(
      child: ImpaktfullUiButton(
        type: ImpaktfullUiButtonType.destructivePrimary,
        title: 'Delete project',
        onTap: () => ImpaktfullUiModal.showSimple<void>(
          context: context,
          title: values(title),
          subtitle: subtitle.isEmpty ? null : subtitle,
          headerIcon: values(headerIcon) ? theme.assets.icons.delete : null,
          showDividers: values(showDividers),
          hasBlurredBackground: values(blurred),
          actions: [
            Builder(
              builder: (context) => ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.secondaryGrey,
                title: 'Cancel',
                onTap: () => Navigator.of(context).pop(),
              ),
            ),
            Builder(
              builder: (context) => ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.destructivePrimary,
                title: 'Delete',
                onTap: () {
                  Navigator.of(context).pop();
                  _tapped('Project deleted');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  String code(KnobValues values) {
    final subtitle = values(this.subtitle);
    final call = DartCall('ImpaktfullUiModal.showSimple')
        .arg('context', 'context')
        .arg('title', dartString(values(title)))
        .argIf(subtitle.isNotEmpty, 'subtitle', () => dartString(subtitle))
        .argIf(
            values(headerIcon), 'headerIcon', () => 'theme.assets.icons.delete')
        .argIf(values(showDividers), 'showDividers', () => 'true')
        .argIf(values(blurred), 'hasBlurredBackground', () => 'true')
        .arg(
          'actions',
          dartList([
            DartCall('ImpaktfullUiButton')
                .arg('type', 'ImpaktfullUiButtonType.secondaryGrey')
                .arg('title', "'Cancel'")
                .arg('onTap', '() => Navigator.of(context).pop()')
                .format(),
            DartCall('ImpaktfullUiButton')
                .arg('type', 'ImpaktfullUiButtonType.destructivePrimary')
                .arg('title', "'Delete'")
                .arg('onTap', '_onDeleteTapped')
                .format(),
          ]),
        );
    return withTheme('${call.format()};');
  }
}

class PopoverPlayground extends CatalogPlayground {
  final alignment = ChoiceKnob.enumValues(
    'Alignment',
    ImpaktfullUiPopoverAlignment.start,
    ImpaktfullUiPopoverAlignment.values,
  );
  final withAction = const BoolKnob('Action in the popover', true);

  PopoverPlayground();

  @override
  List<Knob<Object?>> get knobs => [alignment, withAction];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    return Align(
      alignment: Alignment.topCenter,
      child: ImpaktfullUiPopover(
        alignment: values(alignment),
        semanticLabel: 'Filters',
        targetBuilder: (context, controller) => ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.secondaryGrey,
          title: 'Filters',
          trailingAsset: theme.assets.icons.chevronDown,
          onTap: controller.toggle,
        ),
        builder: (context) => SizedBox(
          width: 240,
          child: ImpaktfullUiAutoLayout.vertical(
            spacing: 8,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Filters',
                style: theme.textStyles.onCard.text.medium
                    .copyWith(fontWeight: FontWeight.w500),
              ),
              Text(
                'Show only the projects that changed this week.',
                style: theme.textStyles.onCardSecondary.text.small,
              ),
              if (values(withAction)) ...[
                const SizedBox(height: 4),
                ImpaktfullUiButton(
                  type: ImpaktfullUiButtonType.primary,
                  title: 'Apply',
                  fullWidth: true,
                  onTap: () => _tapped('Filters applied'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  String code(KnobValues values) => withTheme(
        DartCall('ImpaktfullUiPopover')
            .argIf(values(alignment) != ImpaktfullUiPopoverAlignment.start,
                'alignment', () => dartEnum(values(alignment)))
            .arg('semanticLabel', "'Filters'")
            .arg(
              'targetBuilder',
              '(context, controller) => ${DartCall('ImpaktfullUiButton').arg('type', 'ImpaktfullUiButtonType.secondaryGrey').arg('title', "'Filters'").arg('trailingAsset', 'theme.assets.icons.chevronDown').arg('onTap', 'controller.toggle').format()}',
            )
            .arg(
              'builder',
              values(withAction)
                  ? '(context) => const FiltersForm()'
                  : "(context) => const Text('Show only the projects that changed this week.')",
            )
            .format(),
      );
}

ImpaktfullUiMenuItem _menuItem(
  String title,
  ImpaktfullUiAsset? leading, {
  String? shortcut,
  bool isDestructive = false,
}) =>
    ImpaktfullUiMenuItem(
      title: title,
      leading: leading,
      shortcut: shortcut,
      isDestructive: isDestructive,
      onTap: () => _tapped(title),
    );

String _menuItemCode(
  String title,
  String icon, {
  required bool showIcons,
  String? shortcut,
  bool isDestructive = false,
}) =>
    DartCall('ImpaktfullUiMenuItem')
        .arg('title', dartString(title))
        .argIf(showIcons, 'leading', () => 'theme.assets.icons.$icon')
        .argIf(shortcut != null, 'shortcut', () => dartString(shortcut!))
        .argIf(isDestructive, 'isDestructive', () => 'true')
        .arg('onTap', '_on${title}Tapped')
        .format();

class ContextMenuPlayground extends CatalogPlayground {
  final showIcons = const BoolKnob('Icons', true);
  final showShortcuts = const BoolKnob('Shortcuts', true);
  final destructive = const BoolKnob('Destructive item', true);

  ContextMenuPlayground();

  @override
  List<Knob<Object?>> get knobs => [showIcons, showShortcuts, destructive];

  @override
  bool get fillWidth => true;

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    final icons = theme.assets.icons;
    final showIcons = values(this.showIcons);
    final showShortcuts = values(this.showShortcuts);
    return ImpaktfullUiContextMenu(
      items: [
        _menuItem('Copy', showIcons ? icons.copy : null,
            shortcut: showShortcuts ? '⌘C' : null),
        _menuItem('Share', showIcons ? icons.share : null),
        _menuItem('Download', showIcons ? icons.cloudDownload : null),
        if (values(destructive)) ...[
          const ImpaktfullUiMenuDivider(),
          _menuItem('Delete', showIcons ? icons.delete : null,
              shortcut: showShortcuts ? '⌘⌫' : null, isDestructive: true),
        ],
      ],
      child: ImpaktfullUiContainer(
        height: 140,
        borderRadius: theme.dimens.borderRadiusLarge,
        border: Border.all(color: theme.colors.border),
        color: theme.colors.card,
        child: Center(
          child: Text(
            'Right click or long press here',
            style: theme.textStyles.onCardTertiary.text.small,
          ),
        ),
      ),
    );
  }

  @override
  String code(KnobValues values) {
    final showIcons = values(this.showIcons);
    final showShortcuts = values(this.showShortcuts);
    return withTheme(
      DartCall('ImpaktfullUiContextMenu')
          .arg(
            'items',
            dartList([
              _menuItemCode('Copy', 'copy',
                  showIcons: showIcons, shortcut: showShortcuts ? '⌘C' : null),
              _menuItemCode('Share', 'share', showIcons: showIcons),
              _menuItemCode('Download', 'cloudDownload', showIcons: showIcons),
              if (values(destructive)) ...[
                'const ImpaktfullUiMenuDivider()',
                _menuItemCode('Delete', 'delete',
                    showIcons: showIcons,
                    shortcut: showShortcuts ? '⌘⌫' : null,
                    isDestructive: true),
              ],
            ]),
          )
          .arg('child', 'const FileTile()')
          .format(),
    );
  }
}

class ActionMenuPlayground extends CatalogPlayground {
  final alignment = ChoiceKnob.enumValues(
    'Alignment',
    ImpaktfullUiPopoverAlignment.end,
    ImpaktfullUiPopoverAlignment.values,
  );
  final customButton = const BoolKnob('Button with a title', false);

  ActionMenuPlayground();

  @override
  List<Knob<Object?>> get knobs => [alignment, customButton];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    final icons = theme.assets.icons;
    final items = [
      _menuItem('Edit', icons.edit),
      _menuItem('Duplicate', icons.copy),
      const ImpaktfullUiMenuDivider(),
      _menuItem('Delete', icons.delete, isDestructive: true),
    ];
    return Align(
      alignment: Alignment.topCenter,
      child: ImpaktfullUiActionMenu(
        items: items,
        alignment: values(alignment),
        tooltip: 'More actions',
        buttonBuilder: values(customButton)
            ? (context, controller) => ImpaktfullUiButton(
                  type: ImpaktfullUiButtonType.secondaryGrey,
                  title: 'Actions',
                  trailingAsset: icons.chevronDown,
                  onTap: controller.toggle,
                )
            : null,
      ),
    );
  }

  @override
  String code(KnobValues values) => withTheme(
        DartCall('ImpaktfullUiActionMenu')
            .argIf(values(alignment) != ImpaktfullUiPopoverAlignment.end,
                'alignment', () => dartEnum(values(alignment)))
            .arg('tooltip', "'More actions'")
            .argIf(
              values(customButton),
              'buttonBuilder',
              () =>
                  '(context, controller) => ${DartCall('ImpaktfullUiButton').arg('type', 'ImpaktfullUiButtonType.secondaryGrey').arg('title', "'Actions'").arg('trailingAsset', 'theme.assets.icons.chevronDown').arg('onTap', 'controller.toggle').format()}',
            )
            .arg(
              'items',
              dartList([
                _menuItemCode('Edit', 'edit', showIcons: true),
                _menuItemCode('Duplicate', 'copy', showIcons: true),
                'const ImpaktfullUiMenuDivider()',
                _menuItemCode('Delete', 'delete',
                    showIcons: true, isDestructive: true),
              ]),
            )
            .format(),
      );
}

class TooltipPlayground extends CatalogPlayground {
  final message = const TextKnob('Message', 'Copy the invoice number');
  final triggerMode = ChoiceKnob.enumValues(
    'Trigger mode',
    ImpaktfullUiTooltipTriggerMode.longTap,
    ImpaktfullUiTooltipTriggerMode.values,
  );

  TooltipPlayground();

  @override
  List<Knob<Object?>> get knobs => [message, triggerMode];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    return Center(
      child: ImpaktfullUiTooltip(
        message: values(message),
        triggerMode: values(triggerMode),
        child: ImpaktfullUiContainer(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          borderRadius: theme.dimens.borderRadius,
          border: Border.all(color: theme.colors.border),
          color: theme.colors.card,
          child: Text(
            'INV-2041',
            style: theme.textStyles.onCard.text.small,
          ),
        ),
      ),
    );
  }

  @override
  String code(KnobValues values) => DartCall('ImpaktfullUiTooltip')
      .arg('message', dartString(values(message)))
      .argIf(values(triggerMode) != ImpaktfullUiTooltipTriggerMode.longTap,
          'triggerMode', () => dartEnum(values(triggerMode)))
      .arg('child', "const Text('INV-2041')")
      .format();
}
