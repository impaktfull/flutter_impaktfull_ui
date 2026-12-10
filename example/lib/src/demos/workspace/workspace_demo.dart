import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_board.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_data.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_filters.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_inbox.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_search.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_task_detail.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

enum WorkspaceSection {
  project('Board'),
  myTasks('My tasks'),
  inbox('Inbox');

  final String title;

  const WorkspaceSection(this.title);

  ImpaktfullUiAsset icon({bool selected = false}) =>
      ImpaktfullUiAsset.icon(switch (this) {
        WorkspaceSection.project =>
          selected ? PhosphorIcons.kanbanFill : PhosphorIcons.kanban,
        WorkspaceSection.myTasks =>
          selected ? PhosphorIcons.checkSquareFill : PhosphorIcons.checkSquare,
        WorkspaceSection.inbox =>
          selected ? PhosphorIcons.trayFill : PhosphorIcons.tray,
      });
}

enum WorkspaceView {
  board('Board'),
  list('List');

  final String title;

  const WorkspaceView(this.title);
}

/// Tandem, the workspace of a team: the board of a project with filters,
/// context menus and action menus on every task, a command menu (⌘K) to jump
/// anywhere, the tasks of the signed-in member and an inbox. A sidebar on a
/// wide screen, a bottom navigation on a narrow one.
class WorkspaceDemo extends StatefulWidget {
  const WorkspaceDemo({super.key});

  /// The width from which the demo has a sidebar.
  static const wideBreakpoint = 900.0;

  @override
  State<WorkspaceDemo> createState() => _WorkspaceDemoState();
}

class _WorkspaceDemoState extends State<WorkspaceDemo> {
  var _section = WorkspaceSection.project;
  var _view = WorkspaceView.board;
  var _filters = const WorkspaceFilters();
  var _tasks = [...WorkspaceData.tasks];
  var _unread = 2;
  var _nextId = 140;
  OverlayEntry? _searchEntry;

  late final _actions = WorkspaceTaskActions(
    onOpen: _onTaskOpened,
    onAssignToMe: (task) => _replace(
      task.copyWith(assignee: WorkspaceData.me),
      message: '${task.id} is assigned to you',
    ),
    onMove: (task, status) => _replace(
      task.copyWith(status: status),
      message: '${task.id} moved to ${status.title}',
    ),
    onDuplicate: _onTaskDuplicated,
    onDelete: _onTaskDeleted,
  );

  @override
  void dispose() {
    _searchEntry?.remove();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final isWide =
        MediaQuery.sizeOf(context).width >= WorkspaceDemo.wideBreakpoint;
    final content = ColoredBox(
      color: theme.colors.canvas,
      child: _buildSection(context, isWide: isWide),
    );
    return ImpaktfullUiCommandMenu(
      shortcutActivator: workspaceSearchShortcut(),
      autofocus: true,
      builder: (context, theme, controller) => _buildSearchWindow(
        onCloseWindow: controller.hide,
      ),
      child: isWide
          ? ImpaktfullUiAutoLayout.horizontal(
              children: [
                _buildSidebar(context),
                const ImpaktfullUiDivider(vertical: true),
                Expanded(child: content),
              ],
            )
          : ImpaktfullUiAutoLayout.vertical(
              children: [
                Expanded(child: content),
                ImpaktfullUiBottomNavigation(
                  items: [
                    for (final section in WorkspaceSection.values) ...[
                      ImpaktfullUiBottomNavigationItem(
                        asset: section.icon(),
                        selectedAsset: section.icon(selected: true),
                        title: section.title,
                        isSelected: _section == section,
                        badgeShow:
                            section == WorkspaceSection.inbox && _unread > 0,
                        badgeText: section == WorkspaceSection.inbox
                            ? '$_unread'
                            : null,
                        onTap: () => _onSectionTapped(section),
                      ),
                    ],
                    ImpaktfullUiBottomNavigationItem(
                      asset: ImpaktfullUiAsset.icon(
                        PhosphorIcons.magnifyingGlass,
                      ),
                      title: 'Search',
                      isSelected: false,
                      onTap: _openSearch,
                    ),
                  ],
                ),
              ],
            ),
    );
  }

  Widget _buildSidebar(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    Widget groupTitle(String title) => Padding(
          padding: const EdgeInsetsDirectional.only(start: 12, top: 12),
          child: Text(
            title,
            style: theme.textStyles.onCardTertiary.text.extraSmall,
          ),
        );
    return ImpaktfullUiSidebarNavigation(
      width: 248,
      header: ImpaktfullUiAutoLayout.vertical(
        spacing: 16,
        children: [
          ImpaktfullUiAutoLayout.horizontal(
            spacing: 12,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ImpaktfullUiContainer(
                color: theme.colors.primary,
                borderRadius: theme.dimens.borderRadiusSmall,
                padding: const EdgeInsets.all(8),
                child: ImpaktfullUiAssetWidget(
                  asset: ImpaktfullUiAsset.icon(PhosphorIcons.kanban),
                  color: theme.colors.textOnPrimary,
                  size: 18,
                ),
              ),
              Expanded(
                child: ImpaktfullUiAutoLayout.vertical(
                  children: [
                    Text(
                      'Tandem',
                      style: theme.textStyles.onCard.text.medium
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      WorkspaceData.workspaceName,
                      style: theme.textStyles.onCardTertiary.text.extraSmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(
            width: double.infinity,
            child: WorkspaceSearchButton(onTap: _openSearch),
          ),
        ],
      ),
      items: [
        ImpaktfullUiSidebarNavigationItem(
          leading: WorkspaceSection.inbox.icon(
            selected: _section == WorkspaceSection.inbox,
          ),
          title: _unread == 0 ? 'Inbox' : 'Inbox ($_unread)',
          isSelected: _section == WorkspaceSection.inbox,
          onTap: () => _onSectionTapped(WorkspaceSection.inbox),
        ),
        ImpaktfullUiSidebarNavigationItem(
          leading: WorkspaceSection.myTasks.icon(
            selected: _section == WorkspaceSection.myTasks,
          ),
          title: 'My tasks',
          isSelected: _section == WorkspaceSection.myTasks,
          onTap: () => _onSectionTapped(WorkspaceSection.myTasks),
        ),
        groupTitle('Projects'),
        for (final project in WorkspaceData.projects) ...[
          ImpaktfullUiSidebarNavigationItem(
            leading: ImpaktfullUiAsset.icon(
              project == WorkspaceData.project &&
                      _section == WorkspaceSection.project
                  ? PhosphorIcons.folderSimpleFill
                  : PhosphorIcons.folderSimple,
            ),
            title: project.name,
            isSelected: project == WorkspaceData.project &&
                _section == WorkspaceSection.project,
            onTap: () => _onProjectSelected(project),
          ),
        ],
        groupTitle('Teams'),
        for (final team in WorkspaceData.teams) ...[
          ImpaktfullUiSidebarNavigationItem(
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.usersThree),
            title: team,
            onTap: () => _showComingSoon('$team team'),
          ),
        ],
      ],
      footerItems: [
        ImpaktfullUiSidebarNavigationItem(
          leading: ImpaktfullUiAsset.icon(PhosphorIcons.userPlus),
          title: 'Invite people',
          onTap: () => ImpaktfullUiNotification.show(
            context: context,
            title: 'Invite link copied',
            subtitle: 'Anyone with the link can join $_workspaceShortName.',
          ),
        ),
      ],
      footer: ImpaktfullUiSimpleListItem(
        leadingWidgetBuilder: (context) =>
            const WorkspaceAvatar(member: WorkspaceData.me, size: 32),
        title: WorkspaceData.me.name,
        subtitle: WorkspaceData.me.role,
      ),
    );
  }

  static const _workspaceShortName = 'Fieldnote Studio';

  Widget _buildSection(BuildContext context, {required bool isWide}) {
    final padding = EdgeInsets.all(isWide ? 24 : 16);
    switch (_section) {
      case WorkspaceSection.project:
        return _buildProject(context, isWide: isWide, padding: padding);
      case WorkspaceSection.myTasks:
        final mine = [
          for (final task in _tasks)
            if (task.assignee == WorkspaceData.me) task,
        ];
        final open =
            mine.where((task) => task.status != WorkspaceTaskStatus.done);
        return ImpaktfullUiListView(
          padding: padding,
          spacing: 16,
          children: [
            ImpaktfullUiSectionTitle(
              title: 'My tasks',
              subtitle: open.isEmpty
                  ? 'Nothing left on your plate'
                  : '${open.length} open in ${WorkspaceData.project.name}',
              margin: EdgeInsets.zero,
            ),
            if (mine.isEmpty) ...[
              ImpaktfullUiCard(
                child: ImpaktfullUiPlaceholder(
                  asset: ImpaktfullUiAsset.icon(PhosphorIcons.coffee),
                  title: 'No tasks assigned to you',
                  subtitle: 'Pick one from the board, or ask your team.',
                  actions: [
                    ImpaktfullUiButton(
                      type: ImpaktfullUiButtonType.secondaryGrey,
                      title: 'Open the board',
                      onTap: () => _onSectionTapped(WorkspaceSection.project),
                    ),
                  ],
                ),
              ),
            ] else ...[
              WorkspaceTaskList(tasks: mine, actions: _actions),
            ],
          ],
        );
      case WorkspaceSection.inbox:
        return WorkspaceInbox(
          padding: padding,
          unread: _unread,
          onMarkAllReadTapped: () => setState(() => _unread = 0),
        );
    }
  }

  Widget _buildProject(
    BuildContext context, {
    required bool isWide,
    required EdgeInsets padding,
  }) {
    final theme = ImpaktfullUiTheme.of(context);
    final shown = _tasks.where(_filters.matches).toList();
    final done =
        _tasks.where((task) => task.status == WorkspaceTaskStatus.done).length;
    final members = {for (final task in _tasks) task.assignee}.toList();
    final newTaskButton = ImpaktfullUiButton(
      type: ImpaktfullUiButtonType.primary,
      size: ImpaktfullUiButtonSize.small,
      title: 'New task',
      leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.plus),
      onTap: () => _onAddTapped(WorkspaceTaskStatus.backlog),
    );
    return ImpaktfullUiListView(
      padding: padding,
      spacing: 20,
      children: [
        ImpaktfullUiBreadcrumbs(
          items: [
            ImpaktfullUiBreadcrumbItem(
              title: 'Workspace',
              leading: ImpaktfullUiAsset.icon(PhosphorIcons.house),
              onTap: () => _onSectionTapped(WorkspaceSection.inbox),
            ),
            ImpaktfullUiBreadcrumbItem(
              title: WorkspaceData.project.team,
              onTap: () =>
                  _showComingSoon('${WorkspaceData.project.team} team'),
            ),
            ImpaktfullUiBreadcrumbItem(title: WorkspaceData.project.name),
          ],
        ),
        ImpaktfullUiAutoLayout.horizontal(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: ImpaktfullUiAutoLayout.vertical(
                spacing: 4,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      WorkspaceData.project.name,
                      style: theme.textStyles.onCanvas.display.small,
                    ),
                  ),
                  Text(
                    'Ships March 14 · $done of ${_tasks.length} tasks done',
                    style: theme.textStyles.onCanvasTertiary.text.small,
                  ),
                ],
              ),
            ),
            if (isWide) ...[
              WorkspaceAvatarStack(members: members),
              ImpaktfullUiButtonGroup(
                children: [
                  // Secondary, like the icon button next to it: a filled
                  // (secondary grey) button in a group reads as selected.
                  ImpaktfullUiButton(
                    type: ImpaktfullUiButtonType.secondary,
                    size: ImpaktfullUiButtonSize.small,
                    title: 'Share',
                    leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.users),
                    onTap: () => _showComingSoon('Sharing'),
                  ),
                  ImpaktfullUiIconButton(
                    asset: ImpaktfullUiAsset.icon(PhosphorIcons.link),
                    tooltip: 'Copy link',
                    onTap: () => ImpaktfullUiNotification.show(
                      context: context,
                      title: 'Link copied',
                      subtitle: 'tandem.app/fieldnote/web',
                    ),
                  ),
                ],
              ),
            ],
            newTaskButton,
          ],
        ),
        ImpaktfullUiProgressIndicator(
          value: _tasks.isEmpty ? 0 : done / _tasks.length,
          animate: false,
          semanticLabel: 'Progress of ${WorkspaceData.project.name}',
        ),
        ImpaktfullUiWrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            SizedBox(
              width: 176,
              child: ImpaktfullUiSegmentedControl<WorkspaceView>(
                value: _view,
                items: WorkspaceView.values,
                titleBuilder: (context, view) => view.title,
                onChanged: (view) => setState(() => _view = view),
              ),
            ),
            WorkspaceFilterButton(
              filters: _filters,
              tasks: _tasks,
              onChanged: (filters) => setState(() => _filters = filters),
            ),
            if (!_filters.isEmpty) ...[
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.linkGrey,
                size: ImpaktfullUiButtonSize.small,
                title: 'Clear filters',
                onTap: () =>
                    setState(() => _filters = const WorkspaceFilters()),
              ),
            ],
          ],
        ),
        switch (_view) {
          WorkspaceView.board => WorkspaceBoard(
              tasks: shown,
              actions: _actions,
              isFiltered: !_filters.isEmpty,
              onAddTapped: _onAddTapped,
            ),
          WorkspaceView.list => WorkspaceTaskList(
              tasks: shown,
              actions: _actions,
            ),
        },
        ExcludeSemantics(
          child: Text(
            'Tip: right-click (or long-press) a task for its actions.',
            style: theme.textStyles.onCanvasTertiary.text.extraSmall,
          ),
        ),
      ],
    );
  }

  Widget _buildSearchWindow({required VoidCallback onCloseWindow}) =>
      WorkspaceSearchWindow(
        tasks: _tasks,
        onCloseWindow: onCloseWindow,
        onTaskSelected: (task) {
          onCloseWindow();
          _onTaskOpened(task);
        },
        onProjectSelected: (project) {
          onCloseWindow();
          _onProjectSelected(project);
        },
      );

  /// The search of the button: the same window as the one of ⌘K.
  void _openSearch() {
    if (_searchEntry != null) return;
    final entry = OverlayEntry(
      builder: (context) => _buildSearchWindow(onCloseWindow: _closeSearch),
    );
    Overlay.of(context).insert(entry);
    _searchEntry = entry;
  }

  void _closeSearch() {
    _searchEntry?.remove();
    _searchEntry = null;
  }

  void _onSectionTapped(WorkspaceSection section) =>
      setState(() => _section = section);

  void _onProjectSelected(WorkspaceProject project) {
    if (project != WorkspaceData.project) {
      _showComingSoon(project.name);
      return;
    }
    _onSectionTapped(WorkspaceSection.project);
  }

  void _showComingSoon(String title) => ImpaktfullUiNotification.show(
        context: context,
        title: '$title is private',
        subtitle: 'Ask an owner of $_workspaceShortName for access.',
        type: ImpaktfullUiNotificationType.info,
      );

  void _onTaskOpened(WorkspaceTask task) => showWorkspaceTaskDetail(
        context,
        task: task,
        onChanged: (task) => _replace(task),
      );

  void _onAddTapped(WorkspaceTaskStatus status) {
    final task = WorkspaceTask(
      id: 'WEB-${_nextId++}',
      title: 'New task',
      status: status,
      priority: WorkspaceTaskPriority.medium,
      assignee: WorkspaceData.me,
      due: 'Mar 14',
    );
    setState(() => _tasks = [..._tasks, task]);
    _onTaskOpened(task);
  }

  void _onTaskDuplicated(WorkspaceTask task) {
    final index = _tasks.indexWhere((item) => item.id == task.id);
    final copy = task.copyWith(
      id: 'WEB-${_nextId++}',
      title: '${task.title} (copy)',
    );
    setState(() => _tasks = [..._tasks]..insert(index + 1, copy));
    ImpaktfullUiNotification.show(
      context: context,
      title: 'Duplicated as ${copy.id}',
    );
  }

  void _onTaskDeleted(WorkspaceTask task) {
    final index = _tasks.indexWhere((item) => item.id == task.id);
    if (index == -1) return;
    setState(() => _tasks = [..._tasks]..removeAt(index));
    // Undo instead of "are you sure?".
    ImpaktfullUiNotification.show(
      context: context,
      title: '${task.id} deleted',
      subtitle: task.title,
      type: ImpaktfullUiNotificationType.info,
      trailing: ImpaktfullUiButton(
        type: ImpaktfullUiButtonType.secondaryGrey,
        size: ImpaktfullUiButtonSize.small,
        title: 'Undo',
        onTap: () {
          if (!mounted) return;
          setState(() {
            _tasks = [..._tasks]..insert(index.clamp(0, _tasks.length), task);
          });
          ImpaktfullUiNotification.show(
            context: context,
            title: '${task.id} restored',
          );
        },
      ),
    );
  }

  void _replace(WorkspaceTask task, {String? message}) {
    if (!mounted) return;
    setState(() {
      _tasks = [
        for (final item in _tasks) item.id == task.id ? task : item,
      ];
    });
    if (message != null) {
      ImpaktfullUiNotification.show(context: context, title: message);
    }
  }
}
