import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_data.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

enum WorkspaceInboxFilter {
  all('All'),
  mentions('Mentions');

  final String title;

  const WorkspaceInboxFilter(this.title);
}

/// What happened in the workspace: mentions, assignments and comments.
class WorkspaceInbox extends StatefulWidget {
  final EdgeInsets padding;
  final int unread;
  final VoidCallback onMarkAllReadTapped;

  const WorkspaceInbox({
    required this.padding,
    required this.unread,
    required this.onMarkAllReadTapped,
    super.key,
  });

  @override
  State<WorkspaceInbox> createState() => _WorkspaceInboxState();
}

class _WorkspaceInboxState extends State<WorkspaceInbox> {
  var _filter = WorkspaceInboxFilter.all;

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final items = [
      for (final item in WorkspaceData.activity)
        if (_filter == WorkspaceInboxFilter.all || item.isMention) item,
    ];
    return ImpaktfullUiListView(
      padding: widget.padding,
      spacing: 16,
      children: [
        ImpaktfullUiSectionTitle(
          title: 'Inbox',
          subtitle: widget.unread == 0
              ? 'You are all caught up'
              : '${widget.unread} unread updates',
          margin: EdgeInsets.zero,
          actions: [
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.secondaryGrey,
              size: ImpaktfullUiButtonSize.small,
              title: 'Mark all as read',
              leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.checks),
              onTap: widget.unread == 0 ? null : widget.onMarkAllReadTapped,
            ),
          ],
        ),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: SizedBox(
            width: 240,
            child: ImpaktfullUiSegmentedControl<WorkspaceInboxFilter>(
              value: _filter,
              items: WorkspaceInboxFilter.values,
              titleBuilder: (context, filter) => filter.title,
              onChanged: (filter) => setState(() => _filter = filter),
            ),
          ),
        ),
        ImpaktfullUiCard(
          padding: EdgeInsets.zero,
          child: ImpaktfullUiSeparatedColumn(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                ImpaktfullUiSimpleListItem(
                  leadingWidgetBuilder: (context) =>
                      WorkspaceAvatar(member: items[i].actor, size: 32),
                  title: '${items[i].actor.firstName} ${items[i].action}',
                  subtitle: items[i].target,
                  trailingWidgetBuilder: (context) =>
                      ImpaktfullUiAutoLayout.horizontal(
                    spacing: 8,
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        items[i].time,
                        style: theme.textStyles.onCardTertiary.text.extraSmall,
                      ),
                      if (WorkspaceData.activity.indexOf(items[i]) <
                          widget.unread) ...[
                        Semantics(
                          label: 'Unread',
                          child: ImpaktfullUiContainer(
                            width: 8,
                            height: 8,
                            color: theme.colors.accent,
                            borderRadius: theme.dimens.borderRadiusCircle,
                            child: const SizedBox(),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
