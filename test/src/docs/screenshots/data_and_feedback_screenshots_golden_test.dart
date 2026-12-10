// Docs screenshots: Data and feedback.
//
// Every `docsScreenshot('<name>', ...)` below renders one component (or
// building block) in the default theme, light and dark side by side, to
// `docs/assets/screenshots/<name>.png`. The comment above each scene says
// where that image is used:
// - Docs: the page of the documentation (docs.page) that shows it.
// - README: the README image that `tool/readme/build_readme_images.sh` cuts
//   from it (the hero image, the component tour or the building blocks).
// - Classic theme: `test/src/theme/classic_theme_golden_test.dart` renders
//   the same scene with `getClassic()` and compares it with the screenshot of
//   0.80.1, so change a scene of 0.80.1 only together with its golden there.
//
// Regenerate the images with `flutter test --update-goldens
// test/src/docs/screenshots/` on macOS (after `flutter pub upgrade`), look at
// them, and run `tool/readme/build_readme_images.sh` when a README image
// comes from a scene you changed.

import 'dart:async';

import 'package:alchemist/alchemist.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../util/docs_screenshot_util.dart';
import '../../../util/golden_test_util.dart';

void main() {
  setUp(() => setupComponentTest());

  // --------------------------------------------------------------------------
  // list-item
  // Docs: docs/components/list-item.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'list-item',
    size: const Size(400, 256),
    builder: () => const SizedBox(
      width: 352,
      child: ImpaktfullUiAutoLayout.vertical(
        mainAxisSize: MainAxisSize.min,
        children: [
          ImpaktfullUiListItem(
            title: 'Settings',
            subtitle: 'Notifications, language and privacy',
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.gear),
            onTap: _noop,
          ),
          ImpaktfullUiListItem(
            title: 'Account',
            subtitle: 'jane@example.com',
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.user),
            onTap: _noop,
          ),
          ImpaktfullUiListItem(
            title: 'Log out',
            type: ImpaktfullUiListItemType.danger,
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.signOut),
            onTap: _noop,
          ),
        ],
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // table
  // Docs: docs/components/table.mdx
  // README: the component tour
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'table',
    size: const Size(800, 250),
    builder: () => ImpaktfullUiTable(
      shrinkWrap: true,
      columnConfig: _tableColumns,
      titles: [
        const ImpaktfullUiTableHeaderItem.checkbox(
          isSelected: null,
          onChanged: _noopValue,
        ),
        const ImpaktfullUiTableHeaderItem(
          title: 'Name',
          ascending: true,
          onTap: _noop,
        ),
        const ImpaktfullUiTableHeaderItem(title: 'Status'),
      ],
      content: [
        for (final (index, (name, email, status, badgeType)) in const [
          (
            'Jane Doe',
            'jane@example.com',
            'Active',
            ImpaktfullUiBadgeType.success
          ),
          (
            'John Smith',
            'john@example.com',
            'Pending',
            ImpaktfullUiBadgeType.warning
          ),
          (
            'Emma Peeters',
            'emma@example.com',
            'Blocked',
            ImpaktfullUiBadgeType.error
          ),
        ].indexed)
          ImpaktfullUiTableRow(
            columnConfig: _tableColumns,
            onTap: _noop,
            columns: [
              ImpaktfullUiTableRowItem.checkbox(
                isSelected: index == 0,
                onChanged: _noopValue,
              ),
              ImpaktfullUiTableRowItem.text(title: name, subtitle: email),
              ImpaktfullUiTableRowItem.badge(
                title: status,
                badgeType: badgeType,
              ),
            ],
          ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // avatar
  // Docs: docs/components/avatar.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'avatar',
    size: const Size(320, 120),
    builder: () => const ImpaktfullUiAutoLayout.horizontal(
      spacing: 16,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ImpaktfullUiAvatar(url: null, width: 24, height: 24),
        ImpaktfullUiAvatar(url: null, width: 40, height: 40),
        ImpaktfullUiAvatar(url: null, width: 64, height: 64),
        ImpaktfullUiAvatar(
          url: null,
          placeholderAsset: ImpaktfullUiAsset.icon(PhosphorIcons.users),
          width: 64,
          height: 64,
        ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // badge
  // Docs: docs/components/badge.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'badge',
    size: const Size(330, 110),
    builder: () => const ImpaktfullUiAutoLayout.vertical(
      spacing: 12,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ImpaktfullUiAutoLayout.horizontal(
          spacing: 8,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ImpaktfullUiBadge(
              type: ImpaktfullUiBadgeType.primary,
              title: 'New',
            ),
            ImpaktfullUiBadge(
              type: ImpaktfullUiBadgeType.success,
              title: 'Active',
            ),
            ImpaktfullUiBadge(
              type: ImpaktfullUiBadgeType.warning,
              title: 'Pending',
            ),
            ImpaktfullUiBadge(
              type: ImpaktfullUiBadgeType.error,
              title: 'Blocked',
            ),
          ],
        ),
        ImpaktfullUiAutoLayout.horizontal(
          spacing: 8,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ImpaktfullUiBadge(
              type: ImpaktfullUiBadgeType.neutral,
              title: 'Draft',
            ),
            ImpaktfullUiBadge(
              type: ImpaktfullUiBadgeType.secondary,
              title: 'Verified',
              leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.check),
            ),
            ImpaktfullUiBadge(
              type: ImpaktfullUiBadgeType.primary,
              title: 'Flutter',
              onCloseTapped: _noop,
            ),
          ],
        ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // notification-badge
  // Docs: docs/components/notification-badge.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'notification-badge',
    size: const Size(260, 100),
    builder: () => const ImpaktfullUiAutoLayout.horizontal(
      spacing: 32,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ImpaktfullUiNotificationBadge(
          show: true,
          color: null,
          child: _ThemedIcon(PhosphorIcons.envelope),
        ),
        ImpaktfullUiNotificationBadge(
          show: true,
          text: '3',
          color: null,
          child: _ThemedIcon(PhosphorIcons.bell),
        ),
        ImpaktfullUiNotificationBadge(
          show: true,
          text: '99+',
          color: null,
          child: _ThemedIcon(PhosphorIcons.chatCircle),
        ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // metric
  // Docs: docs/components/metric.mdx
  // README: the hero image and the component tour
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'metric',
    size: const Size(400, 330),
    builder: () => const SizedBox(
      width: 352,
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 16,
        mainAxisSize: MainAxisSize.min,
        children: [
          ImpaktfullUiMetric(
            title: 'Users',
            value: '1.024',
            extraTextValue: '12%',
            leadingExtraTextValue:
                ImpaktfullUiAsset.icon(PhosphorIcons.arrowUp),
            impactType: ImpaktfullUiMetricImpactType.positive,
            leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.users),
            onMoreTapped: _noop,
          ),
          ImpaktfullUiMetric(
            title: 'Revenue',
            value: '€ 12.400',
            extraTextValue: '4%',
            leadingExtraTextValue:
                ImpaktfullUiAsset.icon(PhosphorIcons.arrowDown),
            impactType: ImpaktfullUiMetricImpactType.negative,
            actions: [
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.secondary,
                title: 'Details',
                onTap: _noop,
              ),
            ],
          ),
        ],
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // line-chart
  // Docs: docs/components/line-chart.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'line-chart',
    size: const Size(400, 210),
    builder: () => ImpaktfullUiLineChart<int, double>(
      width: 352,
      height: 160,
      data: [
        _chartData(
          const [12, 18, 15, 22, 30, 26, 34, 41, 38, 45, 50, 48],
          ImpaktfullUiLineChartItemStyle(
            isCurved: true,
            gradientEnabled: true,
          ),
        ),
        _chartData(
          const [10, 12, 14, 13, 18, 20, 21, 25, 24, 28, 30, 29],
          ImpaktfullUiLineChartItemStyle(isCurved: true),
        ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // bar-chart
  // Docs: docs/components/bar-chart.mdx
  // README: the hero image
  // --------------------------------------------------------------------------
  docsScreenshot(
    'bar-chart',
    size: const Size(420, 300),
    builder: () => const ImpaktfullUiBarChart(
      width: 372,
      height: 252,
      categories: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
      series: [
        ImpaktfullUiBarChartSeries(
          title: 'Desktop',
          values: [186, 305, 237, 73, 209, 214],
        ),
        ImpaktfullUiBarChartSeries(
          title: 'Mobile',
          values: [80, 200, 120, 190, 130, 140],
        ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // pie-chart
  // Docs: docs/components/pie-chart.mdx
  // README: the component tour
  // --------------------------------------------------------------------------
  docsScreenshot(
    'pie-chart',
    size: const Size(512, 310),
    builder: () => const Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 220,
          child: ImpaktfullUiPieChart(
            size: 160,
            segments: _storageSegments,
          ),
        ),
        SizedBox(width: 24),
        SizedBox(
          width: 220,
          child: ImpaktfullUiPieChart.donut(
            size: 160,
            centerTitle: '64 GB',
            centerSubtitle: 'of 128 GB',
            segments: _storageSegments,
          ),
        ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // calendar
  // Docs: docs/components/calendar.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'calendar',
    size: const Size(900, 560),
    builder: () => ImpaktfullUiCalendar(
      type: ImpaktfullUiCalendarType.week,
      selectedDate: DateTime(2026, 3, 11),
      events: [
        ImpaktfullUiCalendarEvent(
          title: 'Standup',
          startDate: DateTime(2026, 3, 9, 9),
          endDate: DateTime(2026, 3, 9, 9, 30),
        ),
        ImpaktfullUiCalendarEvent(
          title: 'Design review',
          startDate: DateTime(2026, 3, 10, 10),
          endDate: DateTime(2026, 3, 10, 12),
        ),
        ImpaktfullUiCalendarEvent(
          title: 'Lunch',
          startDate: DateTime(2026, 3, 11, 12),
          endDate: DateTime(2026, 3, 11, 13),
        ),
        ImpaktfullUiCalendarEvent(
          title: 'Workshop',
          startDate: DateTime(2026, 3, 12, 9),
          endDate: DateTime(2026, 3, 12, 11, 30),
        ),
        ImpaktfullUiCalendarEvent(
          title: 'Conference',
          startDate: DateTime(2026, 3, 13),
          endDate: DateTime(2026, 3, 13, 23, 59, 59),
        ),
      ],
      onEventTapped: (_) {},
    ),
  );

  // --------------------------------------------------------------------------
  // markdown
  // Docs: docs/components/markdown.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'markdown',
    size: const Size(400, 290),
    builder: () => ImpaktfullUiMarkdown(
      onLinkTapped: (_) {},
      data: '## Getting started\n'
          '\n'
          'Add **impaktfull_ui** to your app and wrap it in an '
          '[ImpaktfullUiApp](https://impaktfull.com).\n'
          '\n'
          '- Themeable components\n'
          '- Pre-built building blocks\n'
          '\n'
          'Run `flutter pub get` after adding it:\n'
          '\n'
          '```\n'
          'dependencies:\n'
          '  impaktfull_ui: ^0.80.0\n'
          '```\n',
    ),
  );

  // --------------------------------------------------------------------------
  // kbd
  // Docs: docs/components/kbd.mdx
  // --------------------------------------------------------------------------
  docsScreenshot(
    'kbd',
    size: const Size(320, 140),
    builder: () => ImpaktfullUiAutoLayout.vertical(
      spacing: 12,
      children: [
        ImpaktfullUiAutoLayout.horizontal(
          spacing: 8,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Builder(
              builder: (context) => Text(
                'Search',
                style: ImpaktfullUiTheme.of(context)
                    .textStyles
                    .onCanvas
                    .text
                    .small,
              ),
            ),
            const ImpaktfullUiKbd(keys: ['Ctrl', 'K']),
          ],
        ),
        const ImpaktfullUiKbd(keys: ['Shift', 'Enter']),
        const ImpaktfullUiKbd(keys: ['Esc']),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // tooltip
  // Docs: docs/components/tooltip.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'tooltip',
    size: const Size(320, 120),
    alignment: Alignment.topCenter,
    pumpBeforeTest: (tester) async {
      await tester.pumpAndSettle();
      // A tap on the second tooltip closes the first one: open both
      // without a pointer.
      for (final state
          in tester.stateList<RawTooltipState>(find.byType(RawTooltip))) {
        state.ensureTooltipVisible();
      }
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
    },
    builder: () => const ImpaktfullUiTooltip(
      message: 'Synced 2 minutes ago',
      triggerMode: ImpaktfullUiTooltipTriggerMode.tap,
      child: ImpaktfullUiBadge(
        type: ImpaktfullUiBadgeType.success,
        title: 'Synced',
        leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.cloudCheck),
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // accordion
  // Docs: docs/components/accordion.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'accordion',
    size: const Size(400, 300),
    builder: () => SizedBox(
      width: 352,
      child: ImpaktfullUiAutoLayout.vertical(
        mainAxisSize: MainAxisSize.min,
        children: [
          ImpaktfullUiAccordion(
            title: 'How do I reset my password?',
            expanded: true,
            expandedBuilder: (context) => const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ImpaktfullUiAutoLayout.vertical(
                children: [
                  _BodyText(
                    'Tap "Forgot password" on the login screen and follow '
                    'the link in the email we send you.',
                  ),
                ],
              ),
            ),
            onExpansionChanged: (_) {},
          ),
          ImpaktfullUiAccordion(
            title: 'Can I change my email address?',
            subtitle: 'Account settings',
            expanded: false,
            expandedBuilder: (context) => const SizedBox(),
            onExpansionChanged: (_) {},
          ),
          ImpaktfullUiAccordion(
            title: 'How do I delete my account?',
            expanded: false,
            expandedBuilder: (context) => const SizedBox(),
            onExpansionChanged: (_) {},
          ),
        ],
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // chat
  // Docs: docs/components/chat.mdx
  // README: the hero image
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'chat',
    size: const Size(400, 396),
    builder: () => ImpaktfullUiChat(
      senderConfig: const ImpaktfullUiChatSenderConfig.oneToOne(
        me: ImpaktfullUiChatSender(id: 'me', name: 'Me'),
        other: ImpaktfullUiChatSender(
          id: 'jane',
          name: 'Jane',
          isOnline: true,
        ),
      ),
      items: [
        ImpaktfullUiChatItem(
          senderId: 'me',
          message: 'See you tomorrow!',
          timestamp: DateTime(2026, 3, 15, 9, 34),
        ),
        ImpaktfullUiChatItem(
          senderId: 'jane',
          message: 'Great, 12:30 at the usual place?',
          timestamp: DateTime(2026, 3, 15, 9, 32),
        ),
        ImpaktfullUiChatItem(
          senderId: 'me',
          message: 'Yes, I booked a table',
          timestamp: DateTime(2026, 3, 15, 9, 30),
        ),
        ImpaktfullUiChatItem(
          senderId: 'jane',
          message: 'Are we still on for lunch?',
          timestamp: DateTime(2026, 3, 15, 9, 12),
        ),
        ImpaktfullUiChatItem(
          senderId: 'me',
          message: 'Thanks, I will read it tonight',
          timestamp: DateTime(2026, 3, 14, 18, 5),
        ),
        ImpaktfullUiChatItem(
          senderId: 'jane',
          message: 'Hi! I sent you the report',
          timestamp: DateTime(2026, 3, 14, 18),
        ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // placeholder
  // Docs: docs/components/placeholder.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'placeholder',
    size: const Size(360, 230),
    builder: () => const ImpaktfullUiPlaceholder(
      assetBuilder: _trayIcon,
      title: 'No messages yet',
      subtitle: 'Messages from your team will show up here',
      actions: [
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.primary,
          title: 'New message',
          onTap: _noop,
        ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // notification
  // Docs: docs/components/notification.mdx
  // README: the hero image and the component tour
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'notification',
    size: const Size(408, 316),
    builder: () => const ImpaktfullUiAutoLayout.vertical(
      spacing: 12,
      mainAxisSize: MainAxisSize.min,
      children: [
        ImpaktfullUiNotification(
          width: 360,
          type: ImpaktfullUiNotificationType.success,
          title: 'Changes saved',
          subtitle: 'Your profile is up to date',
          onCloseTapped: _noop,
        ),
        ImpaktfullUiNotification(
          width: 360,
          type: ImpaktfullUiNotificationType.error,
          title: 'Upload failed',
          subtitle: 'Check your connection and try again',
          onCloseTapped: _noop,
        ),
        ImpaktfullUiNotification(
          width: 360,
          type: ImpaktfullUiNotificationType.info,
          title: 'A new version is available',
        ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // modal
  // Docs: docs/components/modal.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'modal',
    size: const Size(432, 280),
    padding: EdgeInsets.zero,
    builder: () => const ImpaktfullUiModal.simple(
      title: 'Delete project',
      subtitle: 'This can not be undone',
      content: 'Are you sure you want to delete "Website redesign"?',
      headerChildLocation: ImpaktfullUiModalHeaderChildLocation.leading,
      headerIcon: ImpaktfullUiAsset.icon(PhosphorIcons.trash),
      type: ImpaktfullUiModalType.danger,
      secondaryActionTitle: 'Cancel',
      onSecondaryActionTapped: _noop,
      primaryActionTitle: 'Delete',
      onPrimaryActionTapped: _noop,
    ),
  );

  // --------------------------------------------------------------------------
  // bottom-sheet
  // Docs: docs/components/bottom-sheet.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'bottom-sheet',
    size: const Size(375, 340),
    padding: EdgeInsets.zero,
    alignment: Alignment.bottomCenter,
    builder: () => const ImpaktfullUiBottomSheet(
      title: 'Share',
      subtitle: 'Choose how you want to share',
      showHandle: true,
      actions: [
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.secondaryGrey,
          title: 'Cancel',
          onTap: _noop,
        ),
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.primary,
          title: 'Share',
          onTap: _noop,
        ),
      ],
      child: ImpaktfullUiAutoLayout.vertical(
        mainAxisSize: MainAxisSize.min,
        children: [
          ImpaktfullUiListItem(
            title: 'Email',
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.envelope),
            onTap: _noop,
          ),
          ImpaktfullUiListItem(
            title: 'Message',
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.chatCircle),
            onTap: _noop,
          ),
        ],
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // popover
  // Docs: docs/components/popover.mdx
  // --------------------------------------------------------------------------
  docsScreenshot(
    'popover',
    size: const Size(320, 220),
    alignment: Alignment.topCenter,
    pumpBeforeTest: (tester) async {
      await tester.pumpAndSettle();
      for (final button
          in find.byType(ImpaktfullUiButton).evaluate().toList()) {
        await tester.tap(find.byWidget(button.widget));
        await tester.pumpAndSettle();
      }
    },
    builder: () => ImpaktfullUiPopover(
      alignment: ImpaktfullUiPopoverAlignment.center,
      semanticLabel: 'Filters',
      targetBuilder: (context, controller) => ImpaktfullUiButton(
        type: ImpaktfullUiButtonType.secondaryGrey,
        title: 'Filters',
        leadingAsset: const ImpaktfullUiAsset.icon(PhosphorIcons.funnel),
        onTap: controller.toggle,
      ),
      builder: (context) {
        final theme = ImpaktfullUiTheme.of(context);
        return SizedBox(
          width: 220,
          child: ImpaktfullUiAutoLayout.vertical(
            spacing: 12,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Only show projects that changed this week.',
                style: theme.textStyles.onCard.text.small,
              ),
              const ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.primary,
                title: 'Apply',
                fullWidth: true,
                onTap: _noop,
              ),
            ],
          ),
        );
      },
    ),
  );

  // --------------------------------------------------------------------------
  // context-menu
  // Docs: docs/components/context-menu.mdx
  // --------------------------------------------------------------------------
  docsScreenshot(
    'context-menu',
    size: const Size(320, 272),
    alignment: Alignment.topCenter,
    pumpBeforeTest: (tester) async {
      await tester.pumpAndSettle();
      // A long press (touch) opens it where the finger is, without the
      // keyboard focus ring on its first item.
      for (final menu
          in find.byType(ImpaktfullUiContextMenu).evaluate().toList()) {
        await tester.longPressAt(
          tester.getTopLeft(find.byWidget(menu.widget)) + const Offset(96, 76),
        );
        await tester.pumpAndSettle();
      }
    },
    builder: () => ImpaktfullUiContextMenu(
      items: const [
        ImpaktfullUiMenuItem(
          title: 'Copy',
          leading: ImpaktfullUiAsset.icon(PhosphorIcons.copy),
          shortcut: 'Ctrl+C',
          onTap: _noop,
        ),
        ImpaktfullUiMenuItem(
          title: 'Rename',
          leading: ImpaktfullUiAsset.icon(PhosphorIcons.pencilSimple),
          shortcut: 'F2',
          onTap: _noop,
        ),
        ImpaktfullUiMenuItem(
          title: 'Move to',
          leading: ImpaktfullUiAsset.icon(PhosphorIcons.folder),
        ),
        ImpaktfullUiMenuDivider(),
        ImpaktfullUiMenuItem(
          title: 'Delete',
          leading: ImpaktfullUiAsset.icon(PhosphorIcons.trash),
          shortcut: 'Del',
          isDestructive: true,
          onTap: _noop,
        ),
      ],
      child: ImpaktfullUiCard(
        child: Builder(
          builder: (context) => SizedBox(
            width: 272,
            height: 40,
            child: Align(
              alignment: AlignmentDirectional.topStart,
              child: Text(
                'Website redesign.fig',
                style:
                    ImpaktfullUiTheme.of(context).textStyles.onCard.text.small,
              ),
            ),
          ),
        ),
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // action-menu
  // Docs: docs/components/action-menu.mdx
  // --------------------------------------------------------------------------
  docsScreenshot(
    'action-menu',
    size: const Size(320, 210),
    alignment: Alignment.topCenter,
    pumpBeforeTest: (tester) async {
      await tester.pumpAndSettle();
      for (final button
          in find.byType(ImpaktfullUiIconButton).evaluate().toList()) {
        await tester.tap(find.byWidget(button.widget));
        await tester.pumpAndSettle();
      }
    },
    builder: () => Builder(
      builder: (context) => Row(
        children: [
          Expanded(
            child: Text(
              'Quarterly report',
              style:
                  ImpaktfullUiTheme.of(context).textStyles.onCanvas.text.small,
            ),
          ),
          const ImpaktfullUiActionMenu(
            items: [
              ImpaktfullUiMenuItem(
                title: 'Edit',
                leading: ImpaktfullUiAsset.icon(PhosphorIcons.pencilSimple),
                onTap: _noop,
              ),
              ImpaktfullUiMenuItem(
                title: 'Duplicate',
                leading: ImpaktfullUiAsset.icon(PhosphorIcons.copy),
                onTap: _noop,
              ),
              ImpaktfullUiMenuDivider(),
              ImpaktfullUiMenuItem(
                title: 'Delete',
                leading: ImpaktfullUiAsset.icon(PhosphorIcons.trash),
                isDestructive: true,
                onTap: _noop,
              ),
            ],
          ),
        ],
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // loading-indicator
  // Docs: docs/components/loading-indicator.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'loading-indicator',
    size: const Size(200, 100),
    pumpBeforeTest: pumpNTimes(5, const Duration(milliseconds: 100)),
    builder: () => const ImpaktfullUiLoadingIndicator(),
  );

  // --------------------------------------------------------------------------
  // progress-indicator
  // Docs: docs/components/progress-indicator.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'progress-indicator',
    size: const Size(440, 170),
    builder: () => const ImpaktfullUiAutoLayout.horizontal(
      spacing: 24,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 140,
          child: ImpaktfullUiProgressIndicator(
            value: 0.4,
            showText: true,
            animate: false,
          ),
        ),
        SizedBox.square(
          dimension: 96,
          child: ImpaktfullUiProgressIndicator(
            type: ImpaktfullUiProgressIndicatorType.circle,
            value: 0.75,
            showText: true,
            animate: false,
          ),
        ),
        SizedBox.square(
          dimension: 96,
          child: ImpaktfullUiProgressIndicator(
            type: ImpaktfullUiProgressIndicatorType.halfCircle,
            value: 0.6,
            showText: true,
            animate: false,
          ),
        ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // skeleton
  // Docs: docs/components/skeleton.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'skeleton',
    size: const Size(360, 200),
    pumpBeforeTest: (tester) async {
      await tester.pump();
      await tester
          .pump(const ImpaktfullUiSkeletonDurationsTheme().shimmer ~/ 2);
    },
    builder: () => const SizedBox(
      width: 312,
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 16,
        mainAxisSize: MainAxisSize.min,
        children: [
          _SkeletonListItem(),
          _SkeletonListItem(),
          _SkeletonListItem(),
        ],
      ),
    ),
  );

  // --------------------------------------------------------------------------
  // loading-error-data
  // Docs: docs/components/loading-error-data.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'loading-error-data',
    size: const Size(592, 300),
    builder: () => ImpaktfullUiAutoLayout.horizontal(
      spacing: 16,
      children: [
        SizedBox(
          width: 264,
          height: 252,
          child: ImpaktfullUiLoadingErrorData<int>(
            isLoading: false,
            errorAssetBuilder: (context) =>
                const _ThemedIcon(PhosphorIcons.wifiSlash, size: 48),
            errorTitle: 'Could not load orders',
            errorMessage: 'Check your connection and try again',
            errorActions: const [
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.secondary,
                title: 'Retry',
                onTap: _noop,
              ),
            ],
            builder: (context) => const SizedBox(),
          ),
        ),
        SizedBox(
          width: 264,
          height: 252,
          child: ImpaktfullUiLoadingErrorData<int>(
            isLoading: false,
            items: const [],
            noDataAssetBuilder: (context) =>
                const _ThemedIcon(PhosphorIcons.shoppingCart, size: 48),
            noDataTitle: 'No orders yet',
            noDataMessage: 'Your orders will show up here',
            builder: (context) => const SizedBox(),
          ),
        ),
      ],
    ),
  );

  // --------------------------------------------------------------------------
  // refresh-indicator
  // Docs: docs/components/refresh-indicator.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
  docsScreenshot(
    'refresh-indicator',
    size: const Size(360, 300),
    padding: EdgeInsets.zero,
    pumpBeforeTest: (tester) async {
      await tester.pumpAndSettle();
      for (final finder in [
        find.text('Weekly report').first,
        find.text('Weekly report').last,
      ]) {
        await tester.fling(finder, const Offset(0, 300), 1000);
      }
      for (var i = 0; i < 14; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    },
    builder: () => ImpaktfullUiRefreshIndicator(
      // Never completes: the screenshot shows the indicator while refreshing.
      onRefresh: () => Completer<void>().future,
      child: ListView(
        children: [
          for (final (title, subtitle) in const [
            ('Weekly report', 'Jane Doe'),
            ('Lunch on Friday?', 'John Smith'),
            ('Your order has shipped', 'Webshop'),
            ('Design review notes', 'Emma Peeters'),
            ('Welcome to the team', 'HR'),
          ])
            ImpaktfullUiListItem(
              title: title,
              subtitle: subtitle,
              leading: const ImpaktfullUiAsset.icon(PhosphorIcons.envelope),
            ),
        ],
      ),
    ),
  );
}

const _tableColumns = [
  ImpaktfullUiTableColumnConfig.fixedSize(size: 64),
  ImpaktfullUiTableColumnConfig(flex: 2),
  ImpaktfullUiTableColumnConfig(flex: 1),
];

const _storageSegments = [
  ImpaktfullUiPieChartSegment(title: 'Photos', value: 25.6),
  ImpaktfullUiPieChartSegment(title: 'Videos', value: 16),
  ImpaktfullUiPieChartSegment(title: 'Apps', value: 12.8),
  ImpaktfullUiPieChartSegment(title: 'Other', value: 9.6),
];

ImpaktfullUiLineChartItemData<int, double> _chartData(
  List<double> values,
  ImpaktfullUiLineChartItemStyle style,
) =>
    ImpaktfullUiLineChartItemData<int, double>(
      points: [
        for (final (index, value) in values.indexed)
          ImpaktfullUiLineChartItemDataItem(x: index, y: value),
      ],
      offsetBuilder: (x, y) => Offset(x.toDouble(), y),
      style: style,
    );

class _BodyText extends StatelessWidget {
  final String text;

  const _BodyText(this.text);

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: ImpaktfullUiTheme.of(context).textStyles.onCanvas.text.small,
      );
}

class _SkeletonListItem extends StatelessWidget {
  const _SkeletonListItem();

  @override
  Widget build(BuildContext context) => const Row(
        spacing: 12,
        children: [
          ImpaktfullUiSkeleton.circle(width: 40, height: 40),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 6,
              children: [
                ImpaktfullUiSkeleton.factor(height: 12),
                ImpaktfullUiSkeleton.factor(widthFactor: 0.6, height: 12),
              ],
            ),
          ),
        ],
      );
}

Widget _trayIcon(BuildContext context) =>
    const _ThemedIcon(PhosphorIcons.tray, size: 48);

/// An icon in the text colour of the theme, so it is visible in dark too.
class _ThemedIcon extends StatelessWidget {
  final IconData icon;
  final double size;

  const _ThemedIcon(this.icon, {this.size = 32});

  @override
  Widget build(BuildContext context) => ImpaktfullUiAssetWidget(
        asset: ImpaktfullUiAsset.icon(icon),
        color: ImpaktfullUiTheme.of(context).colors.text,
        size: size,
      );
}

void _noop() {}

void _noopValue(bool? _) {}
