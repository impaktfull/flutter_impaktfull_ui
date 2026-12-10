import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_data.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Opens [task] in a modal: its status, checklist, labels and comments.
/// Every change is reported with [onChanged] right away.
Future<void> showWorkspaceTaskDetail(
  BuildContext context, {
  required WorkspaceTask task,
  required ValueChanged<WorkspaceTask> onChanged,
}) =>
    ImpaktfullUiModal.show<void>(
      context: context,
      builder: (context) => _WorkspaceTaskDetail(
        task: task,
        onChanged: onChanged,
      ),
    );

class _WorkspaceTaskDetail extends StatefulWidget {
  final WorkspaceTask task;
  final ValueChanged<WorkspaceTask> onChanged;

  const _WorkspaceTaskDetail({
    required this.task,
    required this.onChanged,
  });

  @override
  State<_WorkspaceTaskDetail> createState() => _WorkspaceTaskDetailState();
}

class _WorkspaceTaskDetailState extends State<_WorkspaceTaskDetail> {
  late var _task = widget.task;
  var _comment = '';

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final next = _task.status.next;
    final width = MediaQuery.sizeOf(context).width;
    return ImpaktfullUiModal(
      width: width < 720 ? width - 32 : 640,
      title: _task.title,
      subtitle: '${_task.id} · ${WorkspaceData.project.name}',
      showDividers: true,
      childPadding: EdgeInsets.zero,
      actions: [
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.secondaryGrey,
          title: 'Close',
          onTap: () => Navigator.of(context).pop(),
        ),
        if (next != null) ...[
          ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.primary,
            title: 'Move to ${next.title}',
            onTap: () => _update(_task.copyWith(status: next)),
          ),
        ],
      ],
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ImpaktfullUiAutoLayout.vertical(
          spacing: 24,
          children: [
            ImpaktfullUiStepper(
              items: [
                for (final status in WorkspaceTaskStatus.values) ...[
                  ImpaktfullUiStepperItem(
                    title: status.title,
                    isCompleted: status.index < _task.status.index ||
                        _task.status == WorkspaceTaskStatus.done,
                  ),
                ],
              ],
            ),
            ImpaktfullUiWrap(
              spacing: 24,
              runSpacing: 12,
              children: [
                _Property(
                  title: 'Assignee',
                  child: ImpaktfullUiAutoLayout.horizontal(
                    spacing: 8,
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      WorkspaceAvatar(member: _task.assignee, size: 20),
                      Text(
                        _task.assignee.name,
                        style: theme.textStyles.onCard.text.small,
                      ),
                    ],
                  ),
                ),
                _Property(
                  title: 'Priority',
                  child: ImpaktfullUiBadge(
                    type: _task.priority.badgeType,
                    title: _task.priority.title,
                  ),
                ),
                _Property(
                  title: 'Due',
                  child: Text(
                    _task.isOverdue ? '${_task.due} · overdue' : _task.due,
                    style: theme.textStyles.onCard.text.small.copyWith(
                      color: _task.isOverdue ? theme.colors.destructive : null,
                    ),
                  ),
                ),
              ],
            ),
            if (_task.description.isNotEmpty) ...[
              Text(
                _task.description,
                style: theme.textStyles.onCardSecondary.text.small,
              ),
            ],
            if (_task.subtasks.isNotEmpty) ...[
              ImpaktfullUiAutoLayout.vertical(
                spacing: 4,
                children: [
                  _Heading(
                    title: 'Checklist',
                    trailing:
                        '${_task.subtasksDone} of ${_task.subtasks.length}',
                  ),
                  for (var i = 0; i < _task.subtasks.length; i++) ...[
                    ImpaktfullUiCheckboxListItem(
                      title: _task.subtasks[i].title,
                      value: _task.subtasks[i].isDone,
                      onChanged: (value) => _update(
                        _task.copyWith(
                          subtasks: [
                            for (var j = 0; j < _task.subtasks.length; j++)
                              j == i
                                  ? _task.subtasks[j].copyWith(isDone: value)
                                  : _task.subtasks[j],
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
            ImpaktfullUiTagInputField(
              label: 'Labels',
              placeholder: 'Add a label',
              hint: 'Press enter to add a label',
              value: _task.labels,
              suggestions: WorkspaceData.labels,
              onChanged: (labels) => _update(_task.copyWith(labels: labels)),
            ),
            ImpaktfullUiAutoLayout.vertical(
              spacing: 12,
              children: [
                _Heading(
                  title: 'Comments',
                  trailing: '${_task.comments.length}',
                ),
                if (_task.comments.isEmpty) ...[
                  Text(
                    'No comments yet. Ask a question or share an update.',
                    style: theme.textStyles.onCardTertiary.text.small,
                  ),
                ],
                for (final comment in _task.comments) ...[
                  _CommentTile(comment: comment),
                ],
                ImpaktfullUiAutoLayout.horizontal(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: ImpaktfullUiInputField(
                        placeholder: 'Write a comment…',
                        value: _comment,
                        onChanged: (value) => setState(() => _comment = value),
                        onSubmitted: (_) => _onCommentSubmitted(),
                      ),
                    ),
                    ImpaktfullUiButton(
                      type: ImpaktfullUiButtonType.secondaryGrey,
                      title: 'Comment',
                      onTap: _onCommentSubmitted,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _onCommentSubmitted() {
    final text = _comment.trim();
    if (text.isEmpty) return;
    setState(() => _comment = '');
    _update(
      _task.copyWith(
        comments: [
          ..._task.comments,
          WorkspaceComment(
            author: WorkspaceData.me,
            text: text,
            time: 'Just now',
          ),
        ],
      ),
    );
  }

  void _update(WorkspaceTask task) {
    setState(() => _task = task);
    widget.onChanged(task);
  }
}

class _Property extends StatelessWidget {
  final String title;
  final Widget child;

  const _Property({
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 6,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(title, style: theme.textStyles.onCardTertiary.text.extraSmall),
        child,
      ],
    );
  }
}

class _Heading extends StatelessWidget {
  final String title;
  final String trailing;

  const _Heading({
    required this.title,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiAutoLayout.horizontal(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: theme.textStyles.onCard.text.small
              .copyWith(fontWeight: FontWeight.w500),
        ),
        Text(trailing, style: theme.textStyles.onCardTertiary.text.small),
      ],
    );
  }
}

class _CommentTile extends StatelessWidget {
  final WorkspaceComment comment;

  const _CommentTile({required this.comment});

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiAutoLayout.horizontal(
      spacing: 12,
      children: [
        WorkspaceAvatar(member: comment.author, size: 28),
        Expanded(
          child: ImpaktfullUiAutoLayout.vertical(
            spacing: 2,
            children: [
              ImpaktfullUiAutoLayout.horizontal(
                spacing: 8,
                children: [
                  Text(
                    comment.author.name,
                    style: theme.textStyles.onCard.text.small
                        .copyWith(fontWeight: FontWeight.w500),
                  ),
                  Text(
                    comment.time,
                    style: theme.textStyles.onCardTertiary.text.extraSmall,
                  ),
                ],
              ),
              Text(
                comment.text,
                style: theme.textStyles.onCardSecondary.text.small,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
