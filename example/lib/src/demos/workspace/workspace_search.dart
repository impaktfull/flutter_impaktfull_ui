import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_data.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// ⌘K on Apple platforms, Ctrl+K elsewhere.
SingleActivator workspaceSearchShortcut() {
  final isApple = defaultTargetPlatform == TargetPlatform.macOS ||
      defaultTargetPlatform == TargetPlatform.iOS;
  return SingleActivator(
    LogicalKeyboardKey.keyK,
    meta: isApple,
    control: !isApple,
  );
}

/// The command menu of Tandem: jump to a task or a project. It never opens
/// empty: without a query it lists the recent tasks.
class WorkspaceSearchWindow extends StatefulWidget {
  final List<WorkspaceTask> tasks;
  final VoidCallback onCloseWindow;
  final ValueChanged<WorkspaceTask> onTaskSelected;
  final ValueChanged<WorkspaceProject> onProjectSelected;

  const WorkspaceSearchWindow({
    required this.tasks,
    required this.onCloseWindow,
    required this.onTaskSelected,
    required this.onProjectSelected,
    super.key,
  });

  @override
  State<WorkspaceSearchWindow> createState() => _WorkspaceSearchWindowState();
}

class _WorkspaceSearchWindowState extends State<WorkspaceSearchWindow> {
  var _query = '';

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiCommandMenuWindow(
      value: _query,
      onChanged: (value) => setState(() => _query = value),
      onCloseWindow: widget.onCloseWindow,
      padding: EdgeInsets.zero,
      marginInputField: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      bottomBuilder: (context) => _buildResults(context),
    );
  }

  Widget _buildResults(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final query = _query.trim().toLowerCase();
    final tasks = query.isEmpty
        ? widget.tasks
            .where((task) => task.status != WorkspaceTaskStatus.done)
            .take(4)
            .toList()
        : widget.tasks
            .where((task) =>
                task.title.toLowerCase().contains(query) ||
                task.id.toLowerCase().contains(query))
            .toList();
    final projects = query.isEmpty
        ? const <WorkspaceProject>[]
        : WorkspaceData.projects
            .where((project) => project.name.toLowerCase().contains(query))
            .toList();
    if (tasks.isEmpty && projects.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          'No results for “${_query.trim()}”. Try a task id like WEB-127 or '
          'a project like “Spring campaign”.',
          style: theme.textStyles.onCardTertiary.text.small,
        ),
      );
    }
    return ImpaktfullUiListView(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
      children: [
        _GroupTitle(title: query.isEmpty ? 'Recent' : 'Tasks'),
        for (final task in tasks) ...[
          ImpaktfullUiListItem(
            leading: task.status.icon,
            title: task.title,
            subtitle: '${task.id} · ${task.status.title}',
            onTap: () => widget.onTaskSelected(task),
          ),
        ],
        if (projects.isNotEmpty) ...[
          const _GroupTitle(title: 'Projects'),
          for (final project in projects) ...[
            ImpaktfullUiListItem(
              leading: ImpaktfullUiAsset.icon(PhosphorIcons.folderSimple),
              title: project.name,
              subtitle: project.team,
              onTap: () => widget.onProjectSelected(project),
            ),
          ],
        ],
      ],
    );
  }
}

class _GroupTitle extends StatelessWidget {
  final String title;

  const _GroupTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
      child: Text(
        title,
        style: theme.textStyles.onCardTertiary.text.extraSmall,
      ),
    );
  }
}

/// The button that opens the search, with the shortcut as a hint.
class WorkspaceSearchButton extends StatelessWidget {
  final VoidCallback onTap;
  final bool compact;

  const WorkspaceSearchButton({
    required this.onTap,
    this.compact = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    if (compact) {
      return ImpaktfullUiIconButton(
        asset: ImpaktfullUiAsset.icon(PhosphorIcons.magnifyingGlass),
        tooltip: 'Search',
        onTap: onTap,
      );
    }
    return Semantics(
      button: true,
      label: 'Search tasks and projects',
      child: ImpaktfullUiTouchFeedback(
        onTap: onTap,
        borderRadius: theme.dimens.borderRadius,
        border: Border.all(color: theme.colors.border),
        color: theme.colors.card,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 6, 6, 6),
          child: ImpaktfullUiAutoLayout.horizontal(
            spacing: 8,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ImpaktfullUiAssetWidget(
                asset: ImpaktfullUiAsset.icon(PhosphorIcons.magnifyingGlass),
                color: theme.colors.textTertiary,
                size: 16,
              ),
              ExcludeSemantics(
                child: Text(
                  'Search',
                  style: theme.textStyles.onCardTertiary.text.small,
                ),
              ),
              const SizedBox(width: 24),
              ImpaktfullUiKbd.shortcut(workspaceSearchShortcut()),
            ],
          ),
        ),
      ),
    );
  }
}
