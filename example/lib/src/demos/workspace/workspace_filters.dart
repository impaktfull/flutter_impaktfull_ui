import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_data.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The filters of the board: OR within a group, AND across the groups.
class WorkspaceFilters {
  final Set<String> assigneeIds;
  final Set<WorkspaceTaskPriority> priorities;

  const WorkspaceFilters({
    this.assigneeIds = const {},
    this.priorities = const {},
  });

  /// The number of active filters, shown on the filter button.
  int get count => assigneeIds.length + priorities.length;

  bool get isEmpty => count == 0;

  bool matches(WorkspaceTask task) =>
      (assigneeIds.isEmpty || assigneeIds.contains(task.assignee.id)) &&
      (priorities.isEmpty || priorities.contains(task.priority));

  WorkspaceFilters toggleAssignee(String id) => WorkspaceFilters(
        assigneeIds: assigneeIds.contains(id)
            ? ({...assigneeIds}..remove(id))
            : {...assigneeIds, id},
        priorities: priorities,
      );

  WorkspaceFilters togglePriority(WorkspaceTaskPriority priority) =>
      WorkspaceFilters(
        assigneeIds: assigneeIds,
        priorities: priorities.contains(priority)
            ? ({...priorities}..remove(priority))
            : {...priorities, priority},
      );
}

/// The filter button of the board with the number of active filters, and
/// the popover with the filters.
class WorkspaceFilterButton extends StatelessWidget {
  final WorkspaceFilters filters;
  final List<WorkspaceTask> tasks;
  final ValueChanged<WorkspaceFilters> onChanged;

  const WorkspaceFilterButton({
    required this.filters,
    required this.tasks,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiPopover(
      semanticLabel: 'Filters',
      targetBuilder: (context, controller) => ImpaktfullUiButton(
        type: ImpaktfullUiButtonType.secondaryGrey,
        size: ImpaktfullUiButtonSize.small,
        title: filters.isEmpty ? 'Filter' : 'Filter · ${filters.count}',
        leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.funnelSimple),
        onTap: controller.toggle,
      ),
      builder: (context) => _WorkspaceFilterPanel(
        initialFilters: filters,
        tasks: tasks,
        onChanged: onChanged,
      ),
    );
  }
}

/// The content of the popover. It keeps its own copy of the filters: the
/// popover is built in an overlay, which the board does not rebuild.
class _WorkspaceFilterPanel extends StatefulWidget {
  final WorkspaceFilters initialFilters;
  final List<WorkspaceTask> tasks;
  final ValueChanged<WorkspaceFilters> onChanged;

  const _WorkspaceFilterPanel({
    required this.initialFilters,
    required this.tasks,
    required this.onChanged,
  });

  @override
  State<_WorkspaceFilterPanel> createState() => _WorkspaceFilterPanelState();
}

class _WorkspaceFilterPanelState extends State<_WorkspaceFilterPanel> {
  late var _filters = widget.initialFilters;

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final shown = widget.tasks.where(_filters.matches).length;
    return SizedBox(
      width: 280,
      child: ImpaktfullUiAutoLayout.vertical(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        children: [
          ImpaktfullUiAutoLayout.horizontal(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  // The count updates in the same frame as the tap.
                  'Showing $shown of ${widget.tasks.length} tasks',
                  style: theme.textStyles.onCardSecondary.text.small,
                ),
              ),
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.link,
                size: ImpaktfullUiButtonSize.small,
                title: 'Clear all',
                onTap: _filters.isEmpty
                    ? null
                    : () => _update(const WorkspaceFilters()),
              ),
            ],
          ),
          Text(
            'Priority',
            style: theme.textStyles.onCardTertiary.text.extraSmall,
          ),
          ImpaktfullUiWrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final priority in WorkspaceTaskPriority.values) ...[
                ImpaktfullUiChip(
                  title: priority.title,
                  value: _filters.priorities.contains(priority),
                  onTap: () => _update(_filters.togglePriority(priority)),
                ),
              ],
            ],
          ),
          Text(
            'Assignee',
            style: theme.textStyles.onCardTertiary.text.extraSmall,
          ),
          ImpaktfullUiAutoLayout.vertical(
            children: [
              for (final member in WorkspaceData.members) ...[
                ImpaktfullUiCheckboxListItem(
                  title: member == WorkspaceData.me
                      ? '${member.name} (you)'
                      : member.name,
                  value: _filters.assigneeIds.contains(member.id),
                  onChanged: (_) => _update(_filters.toggleAssignee(member.id)),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  void _update(WorkspaceFilters filters) {
    setState(() => _filters = filters);
    widget.onChanged(filters);
  }
}
