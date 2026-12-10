import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// A sample of an app in [theme]: a form, a chart and a list, with buttons,
/// chips, a switch, a checkbox, tabs and a segmented control. It can be used:
/// every control keeps its own state.
class ThemePreview extends StatelessWidget {
  final ImpaktfullUiTheme theme;

  const ThemePreview({
    required this.theme,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiThemeConfigurator(
      theme: theme,
      child: ImpaktfullUiContainer(
        color: theme.colors.canvas,
        borderRadius: ImpaktfullUiTheme.of(context).dimens.borderRadiusLarge,
        border: Border.all(color: theme.colors.border),
        padding: const EdgeInsets.all(24),
        child: DefaultTextStyle(
          style: theme.textStyles.onCanvas.text.medium,
          child: LayoutBuilder(
            builder: (context, constraints) {
              const form = _PreviewForm();
              const insights = _PreviewInsights();
              const tasks = _PreviewTasks();
              if (constraints.maxWidth < 640) {
                return const ImpaktfullUiAutoLayout.vertical(
                  spacing: 16,
                  children: [form, insights, tasks],
                );
              }
              return const ImpaktfullUiAutoLayout.horizontal(
                spacing: 16,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: form),
                  Expanded(
                    child: ImpaktfullUiAutoLayout.vertical(
                      spacing: 16,
                      children: [insights, tasks],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

enum _Visibility { private, team, public }

class _PreviewForm extends StatefulWidget {
  const _PreviewForm();

  @override
  State<_PreviewForm> createState() => _PreviewFormState();
}

class _PreviewFormState extends State<_PreviewForm> {
  var _name = 'Website relaunch';
  var _email = 'maya@northpeak.studio';
  var _visibility = _Visibility.team;
  final _labels = {'Marketing'};
  var _notify = true;
  var _publicLink = false;

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiCard(
      padding: const EdgeInsets.all(20),
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 16,
        children: [
          ImpaktfullUiAutoLayout.vertical(
            spacing: 4,
            children: [
              Text(
                'Create a project',
                style: theme.textStyles.onCard.display.extraSmall,
              ),
              Text(
                'Projects keep tasks, files and people together.',
                style: theme.textStyles.onCardTertiary.text.small,
              ),
            ],
          ),
          ImpaktfullUiInputField(
            label: 'Project name',
            value: _name,
            onChanged: (value) => setState(() => _name = value),
          ),
          ImpaktfullUiInputField(
            label: 'Owner',
            value: _email,
            leadingIcon: ImpaktfullUiAsset.icon(PhosphorIcons.envelopeSimple),
            onChanged: (value) => setState(() => _email = value),
          ),
          ImpaktfullUiSegmentedControl<_Visibility>(
            value: _visibility,
            items: _Visibility.values,
            titleBuilder: (context, item) => switch (item) {
              _Visibility.private => 'Private',
              _Visibility.team => 'Team',
              _Visibility.public => 'Public',
            },
            onChanged: (value) => setState(() => _visibility = value),
          ),
          ImpaktfullUiWrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final label in const ['Design', 'Marketing', 'Research'])
                ImpaktfullUiChip(
                  title: label,
                  value: _labels.contains(label),
                  onTap: () => setState(() {
                    if (!_labels.remove(label)) _labels.add(label);
                  }),
                ),
            ],
          ),
          ImpaktfullUiAutoLayout.vertical(
            children: [
              ImpaktfullUiCheckboxListItem(
                title: 'Notify the team',
                value: _notify,
                onChanged: (value) => setState(() => _notify = value),
              ),
              ImpaktfullUiSwitchListItem(
                title: 'Share a public link',
                value: _publicLink,
                onChanged: (value) => setState(() => _publicLink = value),
              ),
            ],
          ),
          ImpaktfullUiAutoLayout.horizontal(
            spacing: 8,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.secondaryGrey,
                title: 'Cancel',
                onTap: () {},
              ),
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.primary,
                title: 'Create project',
                onTap: () => ImpaktfullUiNotification.show(
                  context: context,
                  title: '$_name is ready',
                  subtitle: 'Your team can find it in the sidebar.',
                  type: ImpaktfullUiNotificationType.success,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

enum _Range { week, month }

class _PreviewInsights extends StatefulWidget {
  const _PreviewInsights();

  @override
  State<_PreviewInsights> createState() => _PreviewInsightsState();
}

class _PreviewInsightsState extends State<_PreviewInsights> {
  var _range = _Range.week;

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final isWeek = _range == _Range.week;
    return ImpaktfullUiCard(
      padding: EdgeInsets.zero,
      child: ImpaktfullUiAutoLayout.vertical(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
            child: ImpaktfullUiHorizontalTabs<_Range>(
              value: _range,
              tabs: [
                ImpaktfullUiHorizontalTabConfig(
                  title: 'This week',
                  value: _Range.week,
                ),
                ImpaktfullUiHorizontalTabConfig(
                  title: 'This month',
                  value: _Range.month,
                ),
              ],
              onChanged: (value) => setState(() => _range = value),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: ImpaktfullUiAutoLayout.vertical(
              spacing: 12,
              children: [
                ImpaktfullUiAutoLayout.vertical(
                  spacing: 4,
                  children: [
                    Text(
                      isWeek
                          ? 'Tasks done, up 18% on last week'
                          : 'Tasks done, up 9% on last month',
                      style: theme.textStyles.onCardTertiary.text.small,
                    ),
                    Text(
                      isWeek ? '64' : '247',
                      style: theme.textStyles.onCard.display.small,
                    ),
                  ],
                ),
                ImpaktfullUiBarChart(
                  height: 120,
                  categories: isWeek
                      ? const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri']
                      : const ['W1', 'W2', 'W3', 'W4'],
                  series: [
                    ImpaktfullUiBarChartSeries(
                      title: 'Tasks done',
                      values: isWeek
                          ? const [9, 14, 11, 17, 13]
                          : const [52, 61, 58, 76],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PreviewTasks extends StatelessWidget {
  const _PreviewTasks();

  static const _tasks = [
    ('Homepage hero copy', 'Maya · due today', 'In review'),
    ('Pricing page layout', 'Jonas · due Friday', 'In progress'),
    ('Launch announcement', 'Lea · done Monday', 'Done'),
  ];

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiCard(
      padding: EdgeInsets.zero,
      child: ImpaktfullUiSeparatedColumn(
        children: [
          for (final (title, subtitle, status) in _tasks) ...[
            ImpaktfullUiSimpleListItem(
              title: title,
              subtitle: subtitle,
              trailingWidgetBuilder: (context) => ImpaktfullUiBadge(
                type: switch (status) {
                  'Done' => ImpaktfullUiBadgeType.success,
                  'In review' => ImpaktfullUiBadgeType.warning,
                  _ => ImpaktfullUiBadgeType.neutral,
                },
                title: status,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
