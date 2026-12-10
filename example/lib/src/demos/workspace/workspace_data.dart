import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/util/network_images.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The columns of the board of a project, in order.
enum WorkspaceTaskStatus {
  backlog('Backlog'),
  inProgress('In progress'),
  inReview('In review'),
  done('Done');

  final String title;

  const WorkspaceTaskStatus(this.title);

  /// The next column, or null for [done].
  WorkspaceTaskStatus? get next =>
      index == values.length - 1 ? null : WorkspaceTaskStatus.values[index + 1];

  ImpaktfullUiAsset get icon => ImpaktfullUiAsset.icon(switch (this) {
        WorkspaceTaskStatus.backlog => PhosphorIcons.circleDashed,
        WorkspaceTaskStatus.inProgress => PhosphorIcons.circleHalf,
        WorkspaceTaskStatus.inReview => PhosphorIcons.eye,
        WorkspaceTaskStatus.done => PhosphorIcons.checkCircle,
      });

  ImpaktfullUiBadgeType get badgeType => switch (this) {
        WorkspaceTaskStatus.backlog => ImpaktfullUiBadgeType.neutral,
        WorkspaceTaskStatus.inProgress => ImpaktfullUiBadgeType.warning,
        WorkspaceTaskStatus.inReview => ImpaktfullUiBadgeType.primary,
        WorkspaceTaskStatus.done => ImpaktfullUiBadgeType.success,
      };
}

enum WorkspaceTaskPriority {
  urgent('Urgent', ImpaktfullUiBadgeType.error),
  high('High', ImpaktfullUiBadgeType.warning),
  medium('Medium', ImpaktfullUiBadgeType.neutral),
  low('Low', ImpaktfullUiBadgeType.neutral);

  final String title;
  final ImpaktfullUiBadgeType badgeType;

  const WorkspaceTaskPriority(this.title, this.badgeType);
}

class WorkspaceMember {
  final String id;
  final String name;
  final String role;
  final String? photoUrl;

  const WorkspaceMember({
    required this.id,
    required this.name,
    required this.role,
    this.photoUrl,
  });

  String get firstName => name.split(' ').first;

  String get initials =>
      name.split(' ').take(2).map((part) => part.substring(0, 1)).join();
}

class WorkspaceSubtask {
  final String title;
  final bool isDone;

  const WorkspaceSubtask(this.title, {this.isDone = false});

  WorkspaceSubtask copyWith({bool? isDone}) =>
      WorkspaceSubtask(title, isDone: isDone ?? this.isDone);
}

class WorkspaceComment {
  final WorkspaceMember author;
  final String text;
  final String time;

  const WorkspaceComment({
    required this.author,
    required this.text,
    required this.time,
  });
}

class WorkspaceTask {
  final String id;
  final String title;
  final String description;
  final WorkspaceTaskStatus status;
  final WorkspaceTaskPriority priority;
  final WorkspaceMember assignee;
  final String due;
  final bool isOverdue;
  final List<String> labels;
  final List<WorkspaceSubtask> subtasks;
  final List<WorkspaceComment> comments;

  const WorkspaceTask({
    required this.id,
    required this.title,
    required this.status,
    required this.priority,
    required this.assignee,
    required this.due,
    this.description = '',
    this.isOverdue = false,
    this.labels = const [],
    this.subtasks = const [],
    this.comments = const [],
  });

  int get subtasksDone => subtasks.where((subtask) => subtask.isDone).length;

  WorkspaceTask copyWith({
    String? id,
    String? title,
    WorkspaceTaskStatus? status,
    WorkspaceTaskPriority? priority,
    WorkspaceMember? assignee,
    List<String>? labels,
    List<WorkspaceSubtask>? subtasks,
    List<WorkspaceComment>? comments,
  }) =>
      WorkspaceTask(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description,
        status: status ?? this.status,
        priority: priority ?? this.priority,
        assignee: assignee ?? this.assignee,
        due: due,
        isOverdue: isOverdue,
        labels: labels ?? this.labels,
        subtasks: subtasks ?? this.subtasks,
        comments: comments ?? this.comments,
      );
}

class WorkspaceProject {
  final String name;
  final String team;
  final String key;

  const WorkspaceProject({
    required this.name,
    required this.team,
    required this.key,
  });
}

class WorkspaceActivity {
  final WorkspaceMember actor;
  final String action;
  final String target;
  final String time;
  final bool isMention;

  const WorkspaceActivity({
    required this.actor,
    required this.action,
    required this.target,
    required this.time,
    this.isMention = false,
  });
}

/// The made-up data of Tandem: a marketing team relaunching its website.
abstract final class WorkspaceData {
  static const workspaceName = 'Fieldnote Studio';

  static const noor = WorkspaceMember(
    id: 'noor',
    name: 'Noor Vermeulen',
    role: 'Product designer',
    photoUrl: NetworkImages.avatar2,
  );
  static const mila = WorkspaceMember(
    id: 'mila',
    name: 'Mila Jacobs',
    role: 'Content lead',
  );
  static const tobias = WorkspaceMember(
    id: 'tobias',
    name: 'Tobias Maes',
    role: 'Front-end developer',
    photoUrl: NetworkImages.avatar1,
  );
  static const ines = WorkspaceMember(
    id: 'ines',
    name: 'Ines Claes',
    role: 'SEO specialist',
  );
  static const ravi = WorkspaceMember(
    id: 'ravi',
    name: 'Ravi Desmet',
    role: 'Engineering manager',
    photoUrl: NetworkImages.avatar3,
  );

  /// The person who is signed in.
  static const me = noor;

  static const members = [noor, mila, tobias, ines, ravi];

  static const project = WorkspaceProject(
    name: 'Website relaunch',
    team: 'Marketing',
    key: 'WEB',
  );

  static const projects = [
    project,
    WorkspaceProject(name: 'Spring campaign', team: 'Marketing', key: 'SPR'),
    WorkspaceProject(name: 'Brand guidelines', team: 'Design', key: 'BRD'),
    WorkspaceProject(name: 'Customer portal', team: 'Product', key: 'POR'),
  ];

  static const teams = ['Marketing', 'Design', 'Product'];

  static const labels = [
    'Design',
    'Copy',
    'Front-end',
    'SEO',
    'Research',
    'Accessibility',
    'Analytics',
  ];

  static const tasks = [
    WorkspaceTask(
      id: 'WEB-118',
      title: 'Audit the redirects of the old blog',
      status: WorkspaceTaskStatus.backlog,
      priority: WorkspaceTaskPriority.medium,
      assignee: ines,
      due: 'Mar 12',
      labels: ['SEO'],
      description: 'Map every URL of the old blog to its new page, so we keep '
          'the search ranking of our top 40 articles.',
    ),
    WorkspaceTask(
      id: 'WEB-121',
      title: 'Interview five customers about pricing',
      status: WorkspaceTaskStatus.backlog,
      priority: WorkspaceTaskPriority.low,
      assignee: mila,
      due: 'Mar 18',
      labels: ['Research'],
    ),
    WorkspaceTask(
      id: 'WEB-124',
      title: 'Cookie banner that passes the GDPR review',
      status: WorkspaceTaskStatus.backlog,
      priority: WorkspaceTaskPriority.high,
      assignee: tobias,
      due: 'Mar 8',
      labels: ['Front-end'],
    ),
    WorkspaceTask(
      id: 'WEB-127',
      title: 'Hero illustration for the home page',
      status: WorkspaceTaskStatus.inProgress,
      priority: WorkspaceTaskPriority.high,
      assignee: noor,
      due: 'Mar 4',
      labels: ['Design'],
      description: 'One illustration that works in light and dark, exported '
          'as SVG with a reduced-motion still.',
      subtasks: [
        WorkspaceSubtask('Moodboard with three directions', isDone: true),
        WorkspaceSubtask('Sketch the chosen direction', isDone: true),
        WorkspaceSubtask('Final artwork in light and dark'),
        WorkspaceSubtask('Hand over SVG to front-end'),
      ],
      comments: [
        WorkspaceComment(
          author: mila,
          text: 'Direction B tested best with the sales team. Go for it!',
          time: '2h ago',
        ),
        WorkspaceComment(
          author: tobias,
          text: 'Keep the SVG under 40 KB and I can inline it.',
          time: '1h ago',
        ),
      ],
    ),
    WorkspaceTask(
      id: 'WEB-129',
      title: 'Rewrite the pricing page copy',
      status: WorkspaceTaskStatus.inProgress,
      priority: WorkspaceTaskPriority.urgent,
      assignee: mila,
      due: 'Mar 1',
      isOverdue: true,
      labels: ['Copy'],
      subtasks: [
        WorkspaceSubtask('Headline and plans', isDone: true),
        WorkspaceSubtask('FAQ'),
        WorkspaceSubtask('Legal review'),
      ],
    ),
    WorkspaceTask(
      id: 'WEB-130',
      title: 'Navigation for screen readers and keyboards',
      status: WorkspaceTaskStatus.inProgress,
      priority: WorkspaceTaskPriority.medium,
      assignee: tobias,
      due: 'Mar 6',
      labels: ['Front-end', 'Accessibility'],
      subtasks: [
        WorkspaceSubtask('Skip link', isDone: true),
        WorkspaceSubtask('Focus order of the mega menu', isDone: true),
        WorkspaceSubtask('Test with VoiceOver and NVDA', isDone: true),
        WorkspaceSubtask('Fix the contrast of the footer links'),
      ],
    ),
    WorkspaceTask(
      id: 'WEB-131',
      title: 'Case study: Harbor & Pine',
      status: WorkspaceTaskStatus.inReview,
      priority: WorkspaceTaskPriority.medium,
      assignee: mila,
      due: 'Mar 3',
      labels: ['Copy', 'Design'],
      comments: [
        WorkspaceComment(
          author: ravi,
          text: 'Can we add the 38% conversion number from their report?',
          time: 'Yesterday',
        ),
      ],
    ),
    WorkspaceTask(
      id: 'WEB-133',
      title: 'Track sign-ups per landing page',
      status: WorkspaceTaskStatus.inReview,
      priority: WorkspaceTaskPriority.high,
      assignee: ines,
      due: 'Mar 5',
      labels: ['Analytics'],
    ),
    WorkspaceTask(
      id: 'WEB-112',
      title: 'Choose the typeface of the new brand',
      status: WorkspaceTaskStatus.done,
      priority: WorkspaceTaskPriority.medium,
      assignee: noor,
      due: 'Feb 20',
      labels: ['Design'],
    ),
    WorkspaceTask(
      id: 'WEB-114',
      title: 'Set up the staging environment',
      status: WorkspaceTaskStatus.done,
      priority: WorkspaceTaskPriority.high,
      assignee: ravi,
      due: 'Feb 22',
      labels: ['Front-end'],
    ),
    WorkspaceTask(
      id: 'WEB-116',
      title: 'Sitemap and page inventory',
      status: WorkspaceTaskStatus.done,
      priority: WorkspaceTaskPriority.low,
      assignee: ines,
      due: 'Feb 24',
      labels: ['SEO', 'Research'],
    ),
  ];

  static const activity = [
    WorkspaceActivity(
      actor: mila,
      action: 'mentioned you in',
      target: 'WEB-131 Case study: Harbor & Pine',
      time: '12 min ago',
      isMention: true,
    ),
    WorkspaceActivity(
      actor: tobias,
      action: 'moved to In review',
      target: 'WEB-133 Track sign-ups per landing page',
      time: '48 min ago',
    ),
    WorkspaceActivity(
      actor: ravi,
      action: 'assigned you',
      target: 'WEB-127 Hero illustration for the home page',
      time: '2h ago',
    ),
    WorkspaceActivity(
      actor: ines,
      action: 'commented on',
      target: 'WEB-118 Audit the redirects of the old blog',
      time: 'Yesterday',
    ),
    WorkspaceActivity(
      actor: mila,
      action: 'mentioned you in',
      target: 'WEB-129 Rewrite the pricing page copy',
      time: 'Yesterday',
      isMention: true,
    ),
    WorkspaceActivity(
      actor: ravi,
      action: 'completed',
      target: 'WEB-114 Set up the staging environment',
      time: 'Feb 22',
    ),
  ];
}
