import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_data.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The tasks in a column per status. The columns share the width when it is
/// wide enough, and scroll horizontally when it is not.
class WorkspaceBoard extends StatelessWidget {
  static const _columnWidth = 272.0;
  static const _spacing = 12.0;

  final List<WorkspaceTask> tasks;
  final WorkspaceTaskActions actions;
  final ValueChanged<WorkspaceTaskStatus> onAddTapped;

  /// Whether filters hide some of the tasks, for the text of an empty column.
  final bool isFiltered;

  const WorkspaceBoard({
    required this.tasks,
    required this.actions,
    required this.onAddTapped,
    this.isFiltered = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const statuses = WorkspaceTaskStatus.values;
        final fits = constraints.maxWidth >=
            statuses.length * 196 + (statuses.length - 1) * _spacing;
        final columns = [
          for (final status in statuses)
            _WorkspaceBoardColumn(
              status: status,
              tasks: [
                for (final task in tasks)
                  if (task.status == status) task,
              ],
              actions: actions,
              isFiltered: isFiltered,
              onAddTapped: () => onAddTapped(status),
            ),
        ];
        if (fits) {
          return ImpaktfullUiAutoLayout.horizontal(
            spacing: _spacing,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final column in columns) Expanded(child: column),
            ],
          );
        }
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: ImpaktfullUiAutoLayout.horizontal(
            spacing: _spacing,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final column in columns)
                SizedBox(width: _columnWidth, child: column),
            ],
          ),
        );
      },
    );
  }
}

class _WorkspaceBoardColumn extends StatelessWidget {
  final WorkspaceTaskStatus status;
  final List<WorkspaceTask> tasks;
  final WorkspaceTaskActions actions;
  final VoidCallback onAddTapped;
  final bool isFiltered;

  const _WorkspaceBoardColumn({
    required this.status,
    required this.tasks,
    required this.actions,
    required this.isFiltered,
    required this.onAddTapped,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiContainer(
      color: theme.colors.card2.withValues(alpha: 0.5),
      borderRadius: theme.dimens.borderRadiusLarge,
      padding: const EdgeInsets.all(8),
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 8,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 6),
            child: ImpaktfullUiAutoLayout.horizontal(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ImpaktfullUiAssetWidget(
                  asset: status.icon,
                  color: theme.colors.textTertiary,
                  size: 16,
                ),
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text.rich(
                      TextSpan(
                        text: status.title,
                        style: theme.textStyles.onCard.text.small
                            .copyWith(fontWeight: FontWeight.w500),
                        children: [
                          TextSpan(
                            text: '  ${tasks.length}',
                            style: theme.textStyles.onCardTertiary.text.small,
                          ),
                        ],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                ImpaktfullUiIconButton(
                  asset: ImpaktfullUiAsset.icon(PhosphorIcons.plus),
                  size: 16,
                  tooltip: 'Add a task to ${status.title}',
                  onTap: onAddTapped,
                ),
              ],
            ),
          ),
          if (tasks.isEmpty) ...[
            ImpaktfullUiContainer(
              borderRadius: theme.dimens.borderRadius,
              border: Border.all(color: theme.colors.border),
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
              child: Center(
                child: Text(
                  isFiltered ? 'No tasks match your filters' : 'No tasks yet',
                  textAlign: TextAlign.center,
                  style: theme.textStyles.onCardTertiary.text.small,
                ),
              ),
            ),
          ],
          for (final task in tasks) ...[
            WorkspaceTaskCard(
              key: ValueKey(task.id),
              task: task,
              actions: actions,
            ),
          ],
        ],
      ),
    );
  }
}

/// The tasks as rows: a table on a wide screen, a list per status on a
/// narrow one.
class WorkspaceTaskList extends StatelessWidget {
  final List<WorkspaceTask> tasks;
  final WorkspaceTaskActions actions;

  const WorkspaceTaskList({
    required this.tasks,
    required this.actions,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (tasks.isEmpty) {
          return ImpaktfullUiCard(
            child: ImpaktfullUiPlaceholder(
              asset: ImpaktfullUiAsset.icon(PhosphorIcons.funnelSimpleX),
              title: 'No tasks match your filters',
              subtitle: 'Clear the filters to see every task of the project.',
            ),
          );
        }
        if (constraints.maxWidth >= 828) return _buildTable(context);
        return _buildList(context);
      },
    );
  }

  Widget _buildTable(BuildContext context) {
    // A flex column is at least 250 wide (`minColumnWidth`): only the title
    // grows, the other columns have the width of their content.
    const columnConfig = [
      ImpaktfullUiTableColumnConfig(flex: 1),
      ImpaktfullUiTableColumnConfig.fixedSize(size: 136),
      ImpaktfullUiTableColumnConfig.fixedSize(size: 96),
      ImpaktfullUiTableColumnConfig.fixedSize(size: 152),
      ImpaktfullUiTableColumnConfig.fixedSize(size: 136),
      ImpaktfullUiTableColumnConfig.fixedSize(size: 56),
    ];
    return ImpaktfullUiTable(
      shrinkWrap: true,
      columnConfig: columnConfig,
      titles: const [
        ImpaktfullUiTableHeaderItem(title: 'Task'),
        ImpaktfullUiTableHeaderItem(title: 'Status'),
        ImpaktfullUiTableHeaderItem(title: 'Priority'),
        ImpaktfullUiTableHeaderItem(title: 'Assignee'),
        ImpaktfullUiTableHeaderItem(title: 'Due'),
        ImpaktfullUiTableHeaderItem(),
      ],
      content: [
        for (final task in tasks) ...[
          ImpaktfullUiTableRow(
            key: ValueKey(task.id),
            columnConfig: columnConfig,
            onTap: () => actions.onOpen(task),
            columns: [
              ImpaktfullUiTableRowItem.text(
                title: task.title,
                subtitle: task.id,
              ),
              ImpaktfullUiTableRowItem.badge(
                title: task.status.title,
                badgeType: task.status.badgeType,
              ),
              ImpaktfullUiTableRowItem.badge(
                title: task.priority.title,
                badgeType: task.priority.badgeType,
              ),
              ImpaktfullUiTableRowItem.custom(
                builder: (context, theme) => ImpaktfullUiAutoLayout.horizontal(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    WorkspaceAvatar(member: task.assignee),
                    Flexible(
                      child: Text(
                        task.assignee.name,
                        overflow: TextOverflow.ellipsis,
                        style: ImpaktfullUiTheme.of(context)
                            .textStyles
                            .onCard
                            .text
                            .small,
                      ),
                    ),
                  ],
                ),
              ),
              ImpaktfullUiTableRowItem.text(
                title: task.isOverdue ? '${task.due} · overdue' : task.due,
              ),
              ImpaktfullUiTableRowItem.custom(
                builder: (context, theme) => Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: ImpaktfullUiActionMenu(
                    tooltip: 'Actions for ${task.id}',
                    items: actions.menuItemsOf(task),
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildList(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        for (final status in WorkspaceTaskStatus.values)
          if (tasks.any((task) => task.status == status)) ...[
            ImpaktfullUiAutoLayout.vertical(
              spacing: 8,
              children: [
                Text(
                  status.title,
                  style: theme.textStyles.onCanvasTertiary.text.small,
                ),
                ImpaktfullUiCard(
                  padding: EdgeInsets.zero,
                  child: ImpaktfullUiSeparatedColumn(
                    children: [
                      for (final task in tasks)
                        if (task.status == status) ...[
                          ImpaktfullUiContextMenu(
                            key: ValueKey(task.id),
                            items: actions.menuItemsOf(task),
                            child: ImpaktfullUiSimpleListItem(
                              title: task.title,
                              subtitle:
                                  '${task.id} · ${task.priority.title} · ${task.due}',
                              onTap: () => actions.onOpen(task),
                              leadingWidgetBuilder: (context) =>
                                  WorkspaceAvatar(
                                member: task.assignee,
                                size: 32,
                              ),
                              trailingWidgetBuilder: (context) =>
                                  ImpaktfullUiActionMenu(
                                tooltip: 'Actions for ${task.id}',
                                items: actions.menuItemsOf(task),
                              ),
                            ),
                          ),
                        ],
                    ],
                  ),
                ),
              ],
            ),
          ],
      ],
    );
  }
}
