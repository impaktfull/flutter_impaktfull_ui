import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/knob.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/playground.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/playground_icon.dart';
import 'package:material_ui/material_ui.dart';

void _tapped(String title) => ImpaktfullUiNotification.show(title: title);

class ButtonPlayground extends CatalogPlayground {
  final type = ChoiceKnob.enumValues(
    'Type',
    ImpaktfullUiButtonType.primary,
    ImpaktfullUiButtonType.values,
  );
  final size = ChoiceKnob.enumValues(
    'Size',
    ImpaktfullUiButtonSize.medium,
    ImpaktfullUiButtonSize.values,
  );
  final title = const TextKnob('Title', 'Save changes');
  final leading = PlaygroundIcon.knob('Leading icon', PlaygroundIcon.none);
  final trailing = PlaygroundIcon.knob('Trailing icon', PlaygroundIcon.none);
  final fullWidth = const BoolKnob('Full width', false);
  final isLoading = const BoolKnob('Loading', false);
  final disabled = const BoolKnob('Disabled', false);

  ButtonPlayground();

  @override
  List<Knob<Object?>> get knobs => [
        type,
        size,
        title,
        leading,
        trailing,
        fullWidth,
        isLoading,
        disabled,
      ];

  @override
  bool get fillWidth => true;

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    final title = values(this.title);
    final button = ImpaktfullUiButton(
      type: values(type),
      size: values(size),
      title: title.isEmpty ? null : title,
      leadingAsset: values(leading).asset(theme),
      trailingAsset: values(trailing).asset(theme),
      fullWidth: values(fullWidth),
      isLoading: values(isLoading),
      onTap: values(disabled) ? null : () => _tapped('Saved'),
    );
    if (values(fullWidth)) return button;
    return Center(child: button);
  }

  @override
  String code(KnobValues values) {
    final title = values(this.title);
    final call = DartCall('ImpaktfullUiButton')
        .arg('type', dartEnum(values(type)))
        .argIf(values(size) != ImpaktfullUiButtonSize.medium, 'size',
            () => dartEnum(values(size)))
        .argIf(title.isNotEmpty, 'title', () => dartString(title))
        .argIf(
            !values(leading).isNone, 'leadingAsset', () => values(leading).code)
        .argIf(!values(trailing).isNone, 'trailingAsset',
            () => values(trailing).code)
        .argIf(values(fullWidth), 'fullWidth', () => 'true')
        .argIf(values(isLoading), 'isLoading', () => 'true')
        .arg('onTap', values(disabled) ? 'null' : '_onSaveTapped');
    return withTheme(call.format());
  }
}

class IconButtonPlayground extends CatalogPlayground {
  final icon =
      PlaygroundIcon.knob('Icon', PlaygroundIcon.settings, allowNone: false);
  final tooltip = const TextKnob('Tooltip', 'Settings');
  final size = const ChoiceKnob<double?>(
    'Size',
    null,
    options: [null, 20, 24],
    titleOf: _sizeTitle,
  );
  final border = const BoolKnob('Border', false);
  final badge = const BoolKnob('Notification badge', false);
  final disabled = const BoolKnob('Disabled', false);

  IconButtonPlayground();

  static String _sizeTitle(double? size) =>
      size == null ? 'Theme' : '${size.round()}';

  @override
  List<Knob<Object?>> get knobs =>
      [icon, tooltip, size, border, badge, disabled];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    final tooltip = values(this.tooltip);
    return Center(
      child: ImpaktfullUiIconButton(
        asset: values(icon).asset(theme)!,
        tooltip: tooltip.isEmpty ? null : tooltip,
        size: values(size),
        borderColor: values(border) ? theme.colors.border : null,
        showNotificationBadge: values(badge),
        notificationBadgeText: values(badge) ? '3' : null,
        onTap: values(disabled) ? null : () => _tapped(tooltip),
      ),
    );
  }

  @override
  String code(KnobValues values) {
    final tooltip = values(this.tooltip);
    final call = DartCall('ImpaktfullUiIconButton')
        .arg('asset', values(icon).code)
        .argIf(tooltip.isNotEmpty, 'tooltip', () => dartString(tooltip))
        .argIf(values(size) != null, 'size', () => dartNumber(values(size)!))
        .argIf(values(border), 'borderColor', () => 'theme.colors.border')
        .argIf(values(badge), 'showNotificationBadge', () => 'true')
        .argIf(values(badge), 'notificationBadgeText', () => "'3'")
        .arg('onTap', values(disabled) ? 'null' : '_onSettingsTapped');
    return withTheme(call.format());
  }
}

class ButtonGroupPlayground extends CatalogPlayground {
  final count = const ChoiceKnob<int>(
    'Buttons',
    3,
    options: [2, 3, 4],
    titleOf: _intTitle,
  );
  final withMore = const BoolKnob('Icon button at the end', true);

  ButtonGroupPlayground();

  static String _intTitle(int value) => '$value';

  static const _titles = ['Day', 'Week', 'Month', 'Year'];

  @override
  List<Knob<Object?>> get knobs => [count, withMore];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    return Center(
      child: ImpaktfullUiButtonGroup(
        children: [
          for (final title in _titles.take(values(count))) ...[
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.secondary,
              title: title,
              onTap: () => _tapped(title),
            ),
          ],
          if (values(withMore)) ...[
            ImpaktfullUiIconButton(
              asset: theme.assets.icons.moreHorizontal,
              tooltip: 'More',
              onTap: () => _tapped('More'),
            ),
          ],
        ],
      ),
    );
  }

  @override
  String code(KnobValues values) {
    final children = [
      for (final title in _titles.take(values(count)))
        DartCall('ImpaktfullUiButton')
            .arg('type', 'ImpaktfullUiButtonType.secondary')
            .arg('title', dartString(title))
            .arg('onTap', '() => _onPeriodTapped(${dartString(title)})')
            .format(),
      if (values(withMore))
        DartCall('ImpaktfullUiIconButton')
            .arg('asset', 'theme.assets.icons.moreHorizontal')
            .arg('tooltip', "'More'")
            .arg('onTap', '_onMoreTapped')
            .format(),
    ];
    return withTheme(
      DartCall('ImpaktfullUiButtonGroup')
          .arg('children', dartList(children))
          .format(),
    );
  }
}

class ChipPlayground extends CatalogPlayground {
  final title = const TextKnob('Title', 'Vegetarian');
  final value = const BoolKnob('Selected (value)', true);
  final leading = PlaygroundIcon.knob('Leading icon', PlaygroundIcon.none);
  final disabled = const BoolKnob('Disabled', false);

  ChipPlayground();

  @override
  List<Knob<Object?>> get knobs => [title, value, leading, disabled];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    return Center(
      child: ImpaktfullUiChip(
        title: values(title),
        value: values(value),
        leading: values(leading).asset(theme),
        onTap: values(disabled) ? null : () => set(value, !values(value)),
      ),
    );
  }

  @override
  String code(KnobValues values) => withTheme(
        DartCall('ImpaktfullUiChip')
            .arg('title', dartString(values(title)))
            .arg('value', '_isVegetarian')
            .argIf(
                !values(leading).isNone, 'leading', () => values(leading).code)
            .arg(
              'onTap',
              values(disabled)
                  ? 'null'
                  : '() => setState(() => _isVegetarian = !_isVegetarian)',
            )
            .format(),
      );
}

class SegmentedControlPlayground extends CatalogPlayground {
  final count = const ChoiceKnob<int>(
    'Segments',
    3,
    options: [2, 3, 4],
    titleOf: _intTitle,
  );
  final selected = const ChoiceKnob<int>(
    'Value',
    1,
    options: [0, 1, 2, 3],
    titleOf: _segmentTitle,
  );

  SegmentedControlPlayground();

  static const _segments = ['7 days', '30 days', '3 months', '12 months'];

  static String _intTitle(int value) => '$value';

  static String _segmentTitle(int value) => _segments[value];

  @override
  List<Knob<Object?>> get knobs => [count, selected];

  @override
  bool get fillWidth => true;

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final items = _segments.take(values(count)).toList();
    final value = items[values(selected).clamp(0, items.length - 1)];
    return ImpaktfullUiSegmentedControl<String>(
      value: value,
      items: items,
      titleBuilder: (context, item) => item,
      onChanged: (item) => set(selected, _segments.indexOf(item)),
    );
  }

  @override
  String code(KnobValues values) {
    final items = _segments.take(values(count)).map(dartString).toList();
    return DartCall('ImpaktfullUiSegmentedControl<String>')
        .arg('value', '_range')
        .arg('items', '[${items.join(', ')}]')
        .arg('titleBuilder', '(context, item) => item')
        .arg('onChanged', '(range) => setState(() => _range = range)')
        .format();
  }
}
