import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_data.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// What can be done with a task, from its card, its row, its context menu
/// and its action menu.
class WorkspaceTaskActions {
  final ValueChanged<WorkspaceTask> onOpen;
  final ValueChanged<WorkspaceTask> onAssignToMe;
  final void Function(WorkspaceTask task, WorkspaceTaskStatus status) onMove;
  final ValueChanged<WorkspaceTask> onDuplicate;
  final ValueChanged<WorkspaceTask> onDelete;

  const WorkspaceTaskActions({
    required this.onOpen,
    required this.onAssignToMe,
    required this.onMove,
    required this.onDuplicate,
    required this.onDelete,
  });

  /// The items of the context menu and the action menu of [task].
  List<ImpaktfullUiMenuEntry> menuItemsOf(WorkspaceTask task) {
    final next = task.status.next;
    return [
      ImpaktfullUiMenuItem(
        title: 'Open',
        leading: ImpaktfullUiAsset.icon(PhosphorIcons.arrowSquareOut),
        onTap: () => onOpen(task),
      ),
      if (task.assignee != WorkspaceData.me) ...[
        ImpaktfullUiMenuItem(
          title: 'Assign to me',
          leading: ImpaktfullUiAsset.icon(PhosphorIcons.userCirclePlus),
          onTap: () => onAssignToMe(task),
        ),
      ],
      if (next != null) ...[
        ImpaktfullUiMenuItem(
          title: 'Move to ${next.title}',
          leading: ImpaktfullUiAsset.icon(
            PhosphorIcons.arrowRight,
            matchTextDirection: true,
          ),
          onTap: () => onMove(task, next),
        ),
      ],
      ImpaktfullUiMenuItem(
        title: 'Duplicate',
        leading: ImpaktfullUiAsset.icon(PhosphorIcons.copy),
        onTap: () => onDuplicate(task),
      ),
      const ImpaktfullUiMenuDivider(),
      ImpaktfullUiMenuItem(
        title: 'Delete',
        leading: ImpaktfullUiAsset.icon(PhosphorIcons.trash),
        isDestructive: true,
        onTap: () => onDelete(task),
      ),
    ];
  }
}

/// The photo of a member, or their initials when they have none.
class WorkspaceAvatar extends StatelessWidget {
  final WorkspaceMember member;
  final double size;

  const WorkspaceAvatar({
    required this.member,
    this.size = 24,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final photoUrl = member.photoUrl;
    if (photoUrl != null) {
      return ImpaktfullUiAvatar(
        url: photoUrl,
        width: size,
        height: size,
        semanticLabel: member.name,
      );
    }
    return Semantics(
      label: member.name,
      child: ExcludeSemantics(
        child: ImpaktfullUiContainer(
          width: size,
          height: size,
          color: theme.colors.card2,
          borderRadius: theme.dimens.borderRadiusCircle,
          border: Border.all(color: theme.colors.border),
          child: Center(
            child: Text(
              member.initials,
              style: theme.textStyles.onCardSecondary.text.extraSmall.copyWith(
                fontSize: size * 0.38,
                fontWeight: FontWeight.w600,
                height: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Overlapping avatars of [members], with a `+n` for the ones that do not
/// fit.
class WorkspaceAvatarStack extends StatelessWidget {
  final List<WorkspaceMember> members;
  final int max;
  final double size;

  const WorkspaceAvatarStack({
    required this.members,
    this.max = 4,
    this.size = 28,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final shown = members.take(max).toList();
    final rest = members.length - shown.length;
    final overlap = size * 0.3;
    final count = shown.length + (rest > 0 ? 1 : 0);
    return Semantics(
      label: members.map((member) => member.name).join(', '),
      child: ExcludeSemantics(
        child: SizedBox(
          width: size + (count - 1) * (size - overlap),
          height: size,
          child: Stack(
            children: [
              for (var i = 0; i < shown.length; i++) ...[
                PositionedDirectional(
                  start: i * (size - overlap),
                  child: ImpaktfullUiContainer(
                    borderRadius: theme.dimens.borderRadiusCircle,
                    border: Border.all(color: theme.colors.card, width: 2),
                    child: WorkspaceAvatar(
                      member: shown[i],
                      size: size - 4,
                    ),
                  ),
                ),
              ],
              if (rest > 0) ...[
                PositionedDirectional(
                  start: shown.length * (size - overlap),
                  child: ImpaktfullUiContainer(
                    width: size,
                    height: size,
                    color: theme.colors.card2,
                    borderRadius: theme.dimens.borderRadiusCircle,
                    border: Border.all(color: theme.colors.card, width: 2),
                    child: Center(
                      child: Text(
                        '+$rest',
                        style: theme.textStyles.onCardSecondary.text.extraSmall,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// A small icon with a text in the muted colour: a due date, a count.
class WorkspaceMeta extends StatelessWidget {
  final ImpaktfullUiAsset asset;
  final String title;
  final Color? color;

  const WorkspaceMeta({
    required this.asset,
    required this.title,
    this.color,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final color = this.color ?? theme.colors.textTertiary;
    return ImpaktfullUiAutoLayout.horizontal(
      spacing: 4,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ImpaktfullUiAssetWidget(asset: asset, color: color, size: 14),
        Text(
          title,
          style: theme.textStyles.onCardTertiary.text.extraSmall
              .copyWith(color: color),
        ),
      ],
    );
  }
}

/// A task on the board: its labels, title, progress and assignee. A tap
/// opens it, a right click or a long press shows its context menu.
class WorkspaceTaskCard extends StatelessWidget {
  final WorkspaceTask task;
  final WorkspaceTaskActions actions;

  const WorkspaceTaskCard({
    required this.task,
    required this.actions,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final isDone = task.status == WorkspaceTaskStatus.done;
    return ImpaktfullUiContextMenu(
      items: actions.menuItemsOf(task),
      child: ImpaktfullUiCard(
        padding: const EdgeInsets.fromLTRB(14, 10, 6, 14),
        onTap: () => actions.onOpen(task),
        child: ImpaktfullUiAutoLayout.vertical(
          spacing: 10,
          children: [
            ImpaktfullUiAutoLayout.horizontal(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    task.id,
                    style: theme.textStyles.onCardTertiary.text.extraSmall
                        .copyWith(fontFamily: 'GeistMono'),
                  ),
                ),
                if (task.comments.isNotEmpty) ...[
                  WorkspaceMeta(
                    asset: ImpaktfullUiAsset.icon(PhosphorIcons.chatCircle),
                    title: '${task.comments.length}',
                  ),
                ],
                ImpaktfullUiActionMenu(
                  tooltip: 'Actions for ${task.id}',
                  items: actions.menuItemsOf(task),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: Text(
                task.title,
                style: theme.textStyles.onCard.text.small.copyWith(
                  fontWeight: FontWeight.w500,
                  decoration: isDone ? TextDecoration.lineThrough : null,
                  color: isDone ? theme.colors.textTertiary : null,
                ),
              ),
            ),
            ImpaktfullUiWrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                ImpaktfullUiBadge(
                  type: task.priority.badgeType,
                  title: task.priority.title,
                ),
                for (final label in task.labels) ...[
                  ImpaktfullUiBadge(
                    type: ImpaktfullUiBadgeType.neutral,
                    title: label,
                  ),
                ],
              ],
            ),
            if (task.subtasks.isNotEmpty) ...[
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: ImpaktfullUiAutoLayout.horizontal(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ImpaktfullUiProgressIndicator(
                        value: task.subtasksDone / task.subtasks.length,
                        animate: false,
                        semanticLabel: 'Subtasks of ${task.id}',
                      ),
                    ),
                    Text(
                      '${task.subtasksDone}/${task.subtasks.length}',
                      style: theme.textStyles.onCardTertiary.text.extraSmall,
                    ),
                  ],
                ),
              ),
            ],
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: ImpaktfullUiAutoLayout.horizontal(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: WorkspaceMeta(
                        asset: ImpaktfullUiAsset.icon(
                          PhosphorIcons.calendarBlank,
                        ),
                        title: task.isOverdue && !isDone
                            ? '${task.due} · overdue'
                            : task.due,
                        color: task.isOverdue && !isDone
                            ? theme.colors.destructive
                            : null,
                      ),
                    ),
                  ),
                  ImpaktfullUiTooltip(
                    message: task.assignee.name,
                    child: WorkspaceAvatar(member: task.assignee),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
