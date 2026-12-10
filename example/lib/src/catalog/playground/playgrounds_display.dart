import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/knob.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/playground.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/playground_icon.dart';
import 'package:impaktfull_ui_example/src/util/network_images.dart';
import 'package:material_ui/material_ui.dart';

void _tapped(String title) => ImpaktfullUiNotification.show(title: title);

String _intTitle(int value) => '$value';

class BadgePlayground extends CatalogPlayground {
  final type = ChoiceKnob.enumValues(
    'Type',
    ImpaktfullUiBadgeType.success,
    ImpaktfullUiBadgeType.values,
  );
  final size = ChoiceKnob.enumValues(
    'Size',
    ImpaktfullUiBadgeSize.small,
    ImpaktfullUiBadgeSize.values,
  );
  final title = const TextKnob('Title', 'Paid');
  final leading = PlaygroundIcon.knob('Leading icon', PlaygroundIcon.none);
  final closable = const BoolKnob('Close button', false);

  BadgePlayground();

  @override
  List<Knob<Object?>> get knobs => [type, size, title, leading, closable];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    return Center(
      child: ImpaktfullUiBadge(
        type: values(type),
        size: values(size),
        title: values(title),
        leadingAsset: values(leading).asset(theme),
        onCloseTapped: values(closable) ? () => _tapped('Removed') : null,
      ),
    );
  }

  @override
  String code(KnobValues values) => withTheme(
        DartCall('ImpaktfullUiBadge')
            .arg('type', dartEnum(values(type)))
            .argIf(values(size) != ImpaktfullUiBadgeSize.small, 'size',
                () => dartEnum(values(size)))
            .arg('title', dartString(values(title)))
            .argIf(!values(leading).isNone, 'leadingAsset',
                () => values(leading).code)
            .argIf(values(closable), 'onCloseTapped', () => '_onRemoveTapped')
            .format(),
      );
}

class AvatarPlayground extends CatalogPlayground {
  final hasImage = const BoolKnob('Image', true);
  final size = const NumberKnob('Size', 56, min: 24, max: 96, step: 8);
  final tappable = const BoolKnob('Tappable', false);

  AvatarPlayground();

  @override
  List<Knob<Object?>> get knobs => [hasImage, size, tappable];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) =>
      Center(
        child: ImpaktfullUiAvatar(
          url: values(hasImage) ? NetworkImages.avatar2 : null,
          width: values(size),
          height: values(size),
          semanticLabel: 'Sofie Janssens',
          onTap: values(tappable) ? () => _tapped('Profile') : null,
        ),
      );

  @override
  String code(KnobValues values) {
    final size = values(this.size);
    return DartCall('ImpaktfullUiAvatar')
        .arg('url', values(hasImage) ? 'user.photoUrl' : 'null')
        .argIf(size != 40, 'width', () => dartNumber(size))
        .argIf(size != 40, 'height', () => dartNumber(size))
        .arg('semanticLabel', 'user.name')
        .argIf(values(tappable), 'onTap', () => '_onProfileTapped')
        .format();
  }
}

class CardPlayground extends CatalogPlayground {
  final tappable = const BoolKnob('Tappable', true);
  final padding = const ChoiceKnob<int>(
    'Padding',
    24,
    options: [16, 24, 32],
    titleOf: _intTitle,
  );

  CardPlayground();

  @override
  List<Knob<Object?>> get knobs => [tappable, padding];

  @override
  bool get fillWidth => true;

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: ImpaktfullUiCard(
          padding: EdgeInsets.all(values(padding).toDouble()),
          onTap: values(tappable) ? () => _tapped('Opened') : null,
          child: ImpaktfullUiAutoLayout.vertical(
            spacing: 4,
            children: [
              Text(
                'Weekly report',
                style: theme.textStyles.onCard.text.medium
                    .copyWith(fontWeight: FontWeight.w500),
              ),
              Text(
                'Revenue is up 12% on last week. 3 orders need a refund.',
                style: theme.textStyles.onCardSecondary.text.small,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  String code(KnobValues values) => DartCall('ImpaktfullUiCard')
      .arg('padding', 'const EdgeInsets.all(${values(padding)})')
      .argIf(values(tappable), 'onTap', () => '_onReportTapped')
      .arg('child', "const Text('Weekly report')")
      .format();
}

enum _ContainerColor { card, card2, canvas, accent }

class ContainerPlayground extends CatalogPlayground {
  final color = ChoiceKnob.enumValues(
    'Color',
    _ContainerColor.card,
    _ContainerColor.values,
  );
  final radius = const ChoiceKnob<String>(
    'Radius',
    'borderRadiusLarge',
    options: [
      'borderRadiusSmall',
      'borderRadius',
      'borderRadiusLarge',
      'borderRadiusCircle',
    ],
    titleOf: _radiusTitle,
  );
  final border = const BoolKnob('Border', true);
  final shadow = const BoolKnob('Shadow', false);

  ContainerPlayground();

  static String _radiusTitle(String value) => value;

  @override
  List<Knob<Object?>> get knobs => [color, radius, border, shadow];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    final colors = theme.colors;
    final dimens = theme.dimens;
    final isAccent = values(color) == _ContainerColor.accent;
    return Center(
      child: ImpaktfullUiContainer(
        width: 200,
        height: 120,
        color: switch (values(color)) {
          _ContainerColor.card => colors.card,
          _ContainerColor.card2 => colors.card2,
          _ContainerColor.canvas => colors.canvas,
          _ContainerColor.accent => colors.accent,
        },
        borderRadius: switch (values(radius)) {
          'borderRadiusSmall' => dimens.borderRadiusSmall,
          'borderRadius' => dimens.borderRadius,
          'borderRadiusCircle' => dimens.borderRadiusCircle,
          _ => dimens.borderRadiusLarge,
        },
        border: values(border) ? Border.all(color: colors.border) : null,
        shadow: values(shadow) ? theme.shadows.medium : null,
        child: Center(
          child: Text(
            '200 × 120',
            style: isAccent
                ? theme.textStyles.onAccent.text.small
                : theme.textStyles.onCardTertiary.text.small,
          ),
        ),
      ),
    );
  }

  @override
  String code(KnobValues values) => withTheme(
        DartCall('ImpaktfullUiContainer')
            .arg('width', '200')
            .arg('height', '120')
            .arg('color', 'theme.colors.${values(color).name}')
            .arg('borderRadius', 'theme.dimens.${values(radius)}')
            .argIf(values(border), 'border',
                () => 'Border.all(color: theme.colors.border)')
            .argIf(values(shadow), 'shadow', () => 'theme.shadows.medium')
            .arg('child', 'child')
            .format(),
      );
}

class KbdPlayground extends CatalogPlayground {
  final keys = const ChoiceKnob<String>(
    'Keys',
    'Ctrl+K',
    options: ['Ctrl+K', '⌘+K', '⇧+⌘+P', 'Esc', 'Ctrl+Shift+Enter'],
    titleOf: _title,
  );

  KbdPlayground();

  static String _title(String value) => value;

  @override
  List<Knob<Object?>> get knobs => [keys];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) =>
      Center(child: ImpaktfullUiKbd(keys: values(keys).split('+')));

  @override
  String code(KnobValues values) {
    final keys = values(this.keys).split('+').map(dartString).join(', ');
    return 'const ImpaktfullUiKbd(keys: [$keys])';
  }
}

class BreadcrumbsPlayground extends CatalogPlayground {
  final depth = const NumberKnob('Pages', 3, min: 2, max: 6, step: 1);
  final maxItems = const ChoiceKnob<int?>(
    'Max items',
    null,
    options: [null, 3, 4],
    titleOf: _maxTitle,
  );
  final homeIcon = const BoolKnob('Home icon', false);

  BreadcrumbsPlayground();

  static const _pages = [
    'Home',
    'Projects',
    'Website redesign',
    'Pages',
    'About',
    'Team',
  ];

  static String _maxTitle(int? value) => value == null ? 'All' : '$value';

  @override
  List<Knob<Object?>> get knobs => [depth, maxItems, homeIcon];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    final pages = _pages.take(values(depth).round()).toList();
    return Center(
      child: ImpaktfullUiBreadcrumbs(
        maxItems: values(maxItems),
        items: [
          for (final (index, page) in pages.indexed)
            ImpaktfullUiBreadcrumbItem(
              title: page,
              leading: index == 0 && values(homeIcon)
                  ? theme.assets.icons.home
                  : null,
              onTap: index == pages.length - 1 ? null : () => _tapped(page),
            ),
        ],
      ),
    );
  }

  @override
  String code(KnobValues values) {
    final pages = _pages.take(values(depth).round()).toList();
    return withTheme(
      DartCall('ImpaktfullUiBreadcrumbs')
          .argIf(
              values(maxItems) != null, 'maxItems', () => '${values(maxItems)}')
          .arg(
            'items',
            dartList([
              for (final (index, page) in pages.indexed)
                (DartCall('ImpaktfullUiBreadcrumbItem')
                      ..arg('title', dartString(page))
                      ..argIf(index == 0 && values(homeIcon), 'leading',
                          () => 'theme.assets.icons.home')
                      ..argIf(index != pages.length - 1, 'onTap',
                          () => '() => _goTo(${dartString(page)})'))
                    .format(),
            ]),
          )
          .format(),
    );
  }
}

class ProgressIndicatorPlayground extends CatalogPlayground {
  final type = ChoiceKnob.enumValues(
    'Type',
    ImpaktfullUiProgressIndicatorType.line,
    ImpaktfullUiProgressIndicatorType.values,
  );
  final value = const NumberKnob(
    'Value',
    0.64,
    min: 0,
    max: 1,
    step: 0.01,
    format: _percent,
  );
  final showText = const BoolKnob('Show text', true);

  ProgressIndicatorPlayground();

  static String _percent(double value) => '${(value * 100).round()}%';

  @override
  List<Knob<Object?>> get knobs => [type, value, showText];

  @override
  bool get fillWidth => true;

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final indicator = ImpaktfullUiProgressIndicator(
      type: values(type),
      value: values(value),
      showText: values(showText),
      semanticLabel: 'Upload',
    );
    if (values(type) == ImpaktfullUiProgressIndicatorType.line) {
      return Center(child: indicator);
    }
    return Center(child: SizedBox(width: 160, child: indicator));
  }

  @override
  String code(KnobValues values) => DartCall('ImpaktfullUiProgressIndicator')
      .arg('value', dartNumber(values(value)))
      .argIf(values(type) != ImpaktfullUiProgressIndicatorType.line, 'type',
          () => dartEnum(values(type)))
      .argIf(values(showText), 'showText', () => 'true')
      .arg('semanticLabel', "'Upload'")
      .format();
}

class LoadingIndicatorPlayground extends CatalogPlayground {
  final color = const ChoiceKnob<String?>(
    'Color',
    null,
    options: [null, 'accent', 'text'],
    titleOf: _colorTitle,
  );

  LoadingIndicatorPlayground();

  static String _colorTitle(String? value) => value ?? 'Theme';

  @override
  List<Knob<Object?>> get knobs => [color];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final colors = ImpaktfullUiTheme.of(context).colors;
    return Center(
      child: ImpaktfullUiLoadingIndicator(
        color: switch (values(color)) {
          'accent' => colors.accent,
          'text' => colors.text,
          _ => null,
        },
      ),
    );
  }

  @override
  String code(KnobValues values) => withTheme(
        DartCall('ImpaktfullUiLoadingIndicator', isConst: values(color) == null)
            .argIf(values(color) != null, 'color',
                () => 'theme.colors.${values(color)}')
            .format(),
      );
}

class BarChartPlayground extends CatalogPlayground {
  final series = const ChoiceKnob<int>(
    'Series',
    2,
    options: [1, 2, 3],
    titleOf: _intTitle,
  );
  final stacked = const BoolKnob('Stacked', false);
  final showValues = const BoolKnob('Show values', false);

  BarChartPlayground();

  static const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
  static const List<(String, List<double>)> _series = [
    ('Desktop', [186.0, 305, 237, 73, 209, 214]),
    ('Mobile', [80.0, 200, 120, 190, 130, 140]),
    ('Tablet', [40.0, 60, 50, 45, 70, 65]),
  ];

  @override
  List<Knob<Object?>> get knobs => [series, stacked, showValues];

  @override
  bool get fillWidth => true;

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) =>
      ImpaktfullUiBarChart(
        categories: _months,
        stacked: values(stacked),
        showValues: values(showValues),
        height: 220,
        semanticLabel: 'Visitors per month',
        series: [
          for (final (title, data) in _series.take(values(series)))
            ImpaktfullUiBarChartSeries(title: title, values: data),
        ],
      );

  @override
  String code(KnobValues values) => DartCall('ImpaktfullUiBarChart')
      .arg('categories', "const ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun']")
      .arg(
        'series',
        'const ${dartList([
              for (final (title, data) in _series.take(values(series)))
                DartCall('ImpaktfullUiBarChartSeries')
                    .arg('title', dartString(title))
                    .arg('values', '[${data.map(dartNumber).join(', ')}]')
                    .format(),
            ])}',
      )
      .argIf(values(stacked), 'stacked', () => 'true')
      .argIf(values(showValues), 'showValues', () => 'true')
      .arg('semanticLabel', "'Visitors per month'")
      .format();
}

class PieChartPlayground extends CatalogPlayground {
  final type = ChoiceKnob.enumValues(
    'Type',
    ImpaktfullUiPieChartType.donut,
    ImpaktfullUiPieChartType.values,
  );
  final showLegend = const BoolKnob('Legend', true);
  final segments = const ChoiceKnob<int>(
    'Segments',
    4,
    options: [2, 3, 4],
    titleOf: _intTitle,
  );

  PieChartPlayground();

  static const _storage = [
    ('Photos', 25.6),
    ('Videos', 16.0),
    ('Apps', 12.8),
    ('Other', 9.6),
  ];

  static String _gigabytes(double value) => '${value.toStringAsFixed(1)} GB';

  @override
  List<Knob<Object?>> get knobs => [type, segments, showLegend];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final segments = [
      for (final (title, value) in _storage.take(values(this.segments)))
        ImpaktfullUiPieChartSegment(title: title, value: value),
    ];
    if (values(type) == ImpaktfullUiPieChartType.pie) {
      return Center(
        child: ImpaktfullUiPieChart(
          segments: segments,
          showLegend: values(showLegend),
          valueFormatter: _gigabytes,
          semanticLabel: 'Storage used per type',
        ),
      );
    }
    return Center(
      child: ImpaktfullUiPieChart.donut(
        segments: segments,
        showLegend: values(showLegend),
        valueFormatter: _gigabytes,
        centerTitle: '64 GB',
        centerSubtitle: 'of 128 GB',
        semanticLabel: 'Storage: 64 GB of 128 GB used',
      ),
    );
  }

  @override
  String code(KnobValues values) {
    final isDonut = values(type) == ImpaktfullUiPieChartType.donut;
    return DartCall(
      isDonut ? 'ImpaktfullUiPieChart.donut' : 'ImpaktfullUiPieChart',
    )
        .arg(
          'segments',
          'const ${dartList([
                for (final (title, value) in _storage.take(values(segments)))
                  'ImpaktfullUiPieChartSegment(title: ${dartString(title)}, value: ${dartNumber(value)})',
              ])}',
        )
        .argIf(!values(showLegend), 'showLegend', () => 'false')
        .arg('valueFormatter', "(value) => '\${value.toStringAsFixed(1)} GB'")
        .argIf(isDonut, 'centerTitle', () => "'64 GB'")
        .argIf(isDonut, 'centerSubtitle', () => "'of 128 GB'")
        .format();
  }
}

class PlaceholderPlayground extends CatalogPlayground {
  final title = const TextKnob('Title', 'No invoices yet');
  final subtitle = const TextKnob(
    'Subtitle',
    'Invoices you send appear here, with their status.',
  );
  final showAsset = const BoolKnob('Illustration', true);
  final actions = const ChoiceKnob<int>(
    'Actions',
    1,
    options: [0, 1, 2],
    titleOf: _intTitle,
  );

  PlaceholderPlayground();

  @override
  List<Knob<Object?>> get knobs => [title, subtitle, showAsset, actions];

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiPlaceholder(
      title: values(title),
      subtitle: values(subtitle),
      asset: values(showAsset) ? theme.assets.icons.file : null,
      showAsset: values(showAsset),
      actions: [
        if (values(actions) >= 2)
          ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.secondaryGrey,
            title: 'Import',
            onTap: () => _tapped('Import'),
          ),
        if (values(actions) >= 1)
          ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.primary,
            title: 'New invoice',
            onTap: () => _tapped('New invoice'),
          ),
      ],
    );
  }

  @override
  String code(KnobValues values) => withTheme(
        DartCall('ImpaktfullUiPlaceholder')
            .arg('title', dartString(values(title)))
            .arg('subtitle', dartString(values(subtitle)))
            .argIf(values(showAsset), 'asset', () => 'theme.assets.icons.file')
            .argIf(!values(showAsset), 'showAsset', () => 'false')
            .argIf(
              values(actions) > 0,
              'actions',
              () => dartList([
                if (values(actions) >= 2)
                  DartCall('ImpaktfullUiButton')
                      .arg('type', 'ImpaktfullUiButtonType.secondaryGrey')
                      .arg('title', "'Import'")
                      .arg('onTap', '_onImportTapped')
                      .format(),
                DartCall('ImpaktfullUiButton')
                    .arg('type', 'ImpaktfullUiButtonType.primary')
                    .arg('title', "'New invoice'")
                    .arg('onTap', '_onNewInvoiceTapped')
                    .format(),
              ]),
            )
            .format(),
      );
}

class ListItemPlayground extends CatalogPlayground {
  final title = const TextKnob('Title', 'Notifications');
  final subtitle = const TextKnob('Subtitle', 'Email, push and SMS');
  final leading = PlaygroundIcon.knob('Leading icon', PlaygroundIcon.settings);
  final trailing = PlaygroundIcon.knob('Trailing icon', PlaygroundIcon.none);
  final tappable = const BoolKnob('Tappable', true);
  final danger = const BoolKnob('Danger', false);

  ListItemPlayground();

  @override
  List<Knob<Object?>> get knobs =>
      [title, subtitle, leading, trailing, tappable, danger];

  @override
  bool get fillWidth => true;

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final theme = ImpaktfullUiTheme.of(context);
    final subtitle = values(this.subtitle);
    return ImpaktfullUiCard(
      padding: EdgeInsets.zero,
      child: ImpaktfullUiListItem(
        title: values(title),
        subtitle: subtitle.isEmpty ? null : subtitle,
        leading: values(leading).asset(theme),
        trailing: values(trailing).asset(theme),
        type: values(danger)
            ? ImpaktfullUiListItemType.danger
            : ImpaktfullUiListItemType.neutral,
        onTap: values(tappable) ? () => _tapped(values(title)) : null,
      ),
    );
  }

  @override
  String code(KnobValues values) {
    final subtitle = values(this.subtitle);
    return withTheme(
      DartCall('ImpaktfullUiListItem')
          .arg('title', dartString(values(title)))
          .argIf(subtitle.isNotEmpty, 'subtitle', () => dartString(subtitle))
          .argIf(!values(leading).isNone, 'leading', () => values(leading).code)
          .argIf(
              !values(trailing).isNone, 'trailing', () => values(trailing).code)
          .argIf(
              values(danger), 'type', () => 'ImpaktfullUiListItemType.danger')
          .argIf(values(tappable), 'onTap', () => '_onNotificationsTapped')
          .format(),
    );
  }
}

class MetricPlayground extends CatalogPlayground {
  final title = const TextKnob('Title', 'Monthly revenue');
  final value = const TextKnob('Value', '€48,210');
  final trend = const TextKnob('Trend', '+12.4%');
  final impactType = ChoiceKnob.enumValues(
    'Impact',
    ImpaktfullUiMetricImpactType.positive,
    ImpaktfullUiMetricImpactType.values,
  );

  MetricPlayground();

  @override
  List<Knob<Object?>> get knobs => [title, value, trend, impactType];

  @override
  bool get fillWidth => true;

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final trend = values(this.trend);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 320),
        child: ImpaktfullUiMetric(
          title: values(title),
          value: values(value),
          extraTextValue: trend.isEmpty ? null : trend,
          impactType: values(impactType),
        ),
      ),
    );
  }

  @override
  String code(KnobValues values) {
    final trend = values(this.trend);
    return DartCall('ImpaktfullUiMetric')
        .arg('title', dartString(values(title)))
        .arg('value', dartString(values(value)))
        .argIf(trend.isNotEmpty, 'extraTextValue', () => dartString(trend))
        .argIf(values(impactType) != ImpaktfullUiMetricImpactType.custom,
            'impactType', () => dartEnum(values(impactType)))
        .format();
  }
}

enum _SkeletonShape { listItem, box, circle, factor }

class SkeletonPlayground extends CatalogPlayground {
  final shape = ChoiceKnob.enumValues(
    'Shape',
    _SkeletonShape.listItem,
    _SkeletonShape.values,
  );

  SkeletonPlayground();

  @override
  List<Knob<Object?>> get knobs => [shape];

  @override
  bool get fillWidth => true;

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    return Center(
      child: switch (values(shape)) {
        _SkeletonShape.box =>
          const ImpaktfullUiSkeleton.box(width: 160, height: 16),
        _SkeletonShape.circle =>
          const ImpaktfullUiSkeleton.circle(width: 48, height: 48),
        _SkeletonShape.factor =>
          const ImpaktfullUiSkeleton.factor(widthFactor: 0.6, height: 16),
        _SkeletonShape.listItem => const SizedBox(
            width: 320,
            child: ImpaktfullUiAutoLayout.horizontal(
              spacing: 12,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ImpaktfullUiSkeleton.circle(width: 40, height: 40),
                Expanded(
                  child: ImpaktfullUiAutoLayout.vertical(
                    spacing: 8,
                    children: [
                      ImpaktfullUiSkeleton.factor(widthFactor: 0.7, height: 14),
                      ImpaktfullUiSkeleton.factor(widthFactor: 0.4, height: 12),
                    ],
                  ),
                ),
              ],
            ),
          ),
      },
    );
  }

  @override
  String code(KnobValues values) => switch (values(shape)) {
        _SkeletonShape.box =>
          'const ImpaktfullUiSkeleton.box(width: 160, height: 16)',
        _SkeletonShape.circle =>
          'const ImpaktfullUiSkeleton.circle(width: 48, height: 48)',
        _SkeletonShape.factor =>
          'const ImpaktfullUiSkeleton.factor(widthFactor: 0.6, height: 16)',
        _SkeletonShape.listItem => '''const ImpaktfullUiAutoLayout.horizontal(
  spacing: 12,
  children: [
    ImpaktfullUiSkeleton.circle(width: 40, height: 40),
    Expanded(
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 8,
        children: [
          ImpaktfullUiSkeleton.factor(widthFactor: 0.7, height: 14),
          ImpaktfullUiSkeleton.factor(widthFactor: 0.4, height: 12),
        ],
      ),
    ),
  ],
)''',
      };
}

class SectionTitlePlayground extends CatalogPlayground {
  final overline = const TextKnob('Overline', 'Billing');
  final title = const TextKnob('Title', 'Invoices');
  final subtitle = const TextKnob('Subtitle', '12 invoices this year');
  final action = const BoolKnob('Action', true);

  SectionTitlePlayground();

  @override
  List<Knob<Object?>> get knobs => [overline, title, subtitle, action];

  @override
  bool get fillWidth => true;

  @override
  Widget build(BuildContext context, KnobValues values, KnobSetter set) {
    final overline = values(this.overline);
    final subtitle = values(this.subtitle);
    return Center(
      child: ImpaktfullUiSectionTitle(
        overline: overline.isEmpty ? null : overline,
        title: values(title),
        subtitle: subtitle.isEmpty ? null : subtitle,
        margin: EdgeInsets.zero,
        actions: [
          if (values(action))
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.secondaryGrey,
              title: 'Export',
              onTap: () => _tapped('Exported'),
            ),
        ],
      ),
    );
  }

  @override
  String code(KnobValues values) {
    final overline = values(this.overline);
    final subtitle = values(this.subtitle);
    return DartCall('ImpaktfullUiSectionTitle')
        .argIf(overline.isNotEmpty, 'overline', () => dartString(overline))
        .arg('title', dartString(values(title)))
        .argIf(subtitle.isNotEmpty, 'subtitle', () => dartString(subtitle))
        .argIf(
          values(action),
          'actions',
          () => dartList([
            DartCall('ImpaktfullUiButton')
                .arg('type', 'ImpaktfullUiButtonType.secondaryGrey')
                .arg('title', "'Export'")
                .arg('onTap', '_onExportTapped')
                .format(),
          ]),
        )
        .format();
  }
}
