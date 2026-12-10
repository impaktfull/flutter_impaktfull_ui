import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/screen/showcase/dashboard/showcase_dashboard_data.dart';
import 'package:impaktfull_ui_example/src/util/network_images.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

enum _DashboardSection {
  overview('Overview'),
  orders('Orders'),
  customers('Customers');

  final String title;

  const _DashboardSection(this.title);
}

/// The admin dashboard of a webshop: KPIs, the revenue chart, the best
/// selling plans and the latest orders. A sidebar on wide screens, a bottom
/// navigation on narrow ones.
class ShowcaseDashboardScreen extends StatefulWidget {
  /// Opens the settings showcase, from the settings item of the navigation.
  final VoidCallback onSettingsTapped;

  const ShowcaseDashboardScreen({
    required this.onSettingsTapped,
    super.key,
  });

  @override
  State<ShowcaseDashboardScreen> createState() =>
      _ShowcaseDashboardScreenState();
}

class _ShowcaseDashboardScreenState extends State<ShowcaseDashboardScreen> {
  var _section = _DashboardSection.overview;
  var _range = ShowcaseDashboardRange.month;

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiResponsiveLayout(
      small: (context) => ImpaktfullUiAutoLayout.vertical(
        children: [
          Expanded(child: _buildSection(context, isWide: false)),
          ImpaktfullUiBottomNavigation(
            items: [
              for (final section in _DashboardSection.values) ...[
                ImpaktfullUiBottomNavigationItem(
                  asset: _iconOf(section),
                  selectedAsset: _iconOf(section, selected: true),
                  title: section.title,
                  isSelected: _section == section,
                  badgeShow: section == _DashboardSection.orders,
                  badgeText: '3',
                  onTap: () => _onSectionTapped(section),
                ),
              ],
              ImpaktfullUiBottomNavigationItem(
                asset: ImpaktfullUiAsset.icon(PhosphorIcons.gearSix),
                title: 'Settings',
                isSelected: false,
                onTap: widget.onSettingsTapped,
              ),
            ],
          ),
        ],
      ),
      medium: (context) => ImpaktfullUiAutoLayout.horizontal(
        children: [
          _buildSidebar(context),
          const ImpaktfullUiDivider(vertical: true),
          Expanded(child: _buildSection(context, isWide: true)),
        ],
      ),
    );
  }

  Widget _buildSidebar(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiSidebarNavigation(
      width: 264,
      header: ImpaktfullUiAutoLayout.horizontal(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImpaktfullUiContainer(
            color: theme.colors.accent,
            borderRadius: theme.dimens.borderRadiusSmall,
            padding: const EdgeInsets.all(8),
            child: ImpaktfullUiAssetWidget(
              asset: ImpaktfullUiAsset.icon(PhosphorIcons.coffee),
              color: theme.colors.textOnAccent,
              size: 20,
            ),
          ),
          Text(
            ShowcaseDashboardData.companyName,
            style: theme.textStyles.onCard.text.large
                .copyWith(fontWeight: FontWeight.w500),
          ),
        ],
      ),
      items: [
        for (final section in _DashboardSection.values) ...[
          ImpaktfullUiSidebarNavigationItem(
            leading: _iconOf(section),
            title: section.title,
            isSelected: _section == section,
            onTap: () => _onSectionTapped(section),
          ),
        ],
      ],
      footerItems: [
        ImpaktfullUiSidebarNavigationItem(
          leading: ImpaktfullUiAsset.icon(PhosphorIcons.gearSix),
          title: 'Settings',
          onTap: widget.onSettingsTapped,
        ),
      ],
      footer: ImpaktfullUiSimpleListItem(
        leadingWidgetBuilder: (context) => const ImpaktfullUiAvatar(
          url: NetworkImages.avatar2,
          semanticLabel: ShowcaseDashboardData.userName,
        ),
        title: ShowcaseDashboardData.userName,
        subtitle: ShowcaseDashboardData.userEmail,
      ),
    );
  }

  Widget _buildSection(BuildContext context, {required bool isWide}) {
    final padding = EdgeInsets.all(isWide ? 32 : 16);
    switch (_section) {
      case _DashboardSection.overview:
        return ImpaktfullUiListView(
          padding: padding,
          spacing: isWide ? 24 : 16,
          children: [
            _buildHeader(context, isWide: isWide),
            ImpaktfullUiSegmentedControl<ShowcaseDashboardRange>(
              value: _range,
              items: ShowcaseDashboardRange.values,
              titleBuilder: (context, range) => range.title,
              onChanged: (range) => setState(() => _range = range),
            ),
            _ShowcaseDashboardKpis(range: _range),
            _ShowcaseDashboardCharts(range: _range, isWide: isWide),
            _ShowcaseDashboardOrders(
              title: 'Recent orders',
              orders: ShowcaseDashboardData.orders.take(5).toList(),
              isWide: isWide,
              onViewAllTapped: () => _onSectionTapped(_DashboardSection.orders),
            ),
          ],
        );
      case _DashboardSection.orders:
        return ImpaktfullUiListView(
          padding: padding,
          spacing: 16,
          children: [
            ImpaktfullUiSectionTitle(
              title: 'Orders',
              subtitle: '1,406 orders in the last 30 days',
              margin: EdgeInsets.zero,
            ),
            const _ShowcaseDashboardOrders(
              orders: ShowcaseDashboardData.orders,
              isWide: true,
            ),
          ],
        );
      case _DashboardSection.customers:
        return ImpaktfullUiPlaceholder(
          asset: ImpaktfullUiAsset.icon(PhosphorIcons.users),
          title: 'Bring your customers along',
          subtitle:
              'Import the subscribers of your previous shop from a CSV file. '
              'Their plans and delivery days come with them.',
          actions: [
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.primary,
              title: 'Import CSV',
              leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.uploadSimple),
              onTap: () => ImpaktfullUiNotification.show(
                context: context,
                title: 'Import started',
                subtitle: 'We will email you when your customers are in.',
                type: ImpaktfullUiNotificationType.info,
              ),
            ),
          ],
        );
    }
  }

  Widget _buildHeader(BuildContext context, {required bool isWide}) {
    return ImpaktfullUiSectionTitle(
      overline: _formatToday(),
      title: '${_greeting()}, Sofie',
      subtitle: 'Here is how ${ShowcaseDashboardData.companyName} is doing.',
      margin: EdgeInsets.zero,
      actions: [
        if (isWide) ...[
          ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.secondaryGrey,
            title: 'Export',
            leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.downloadSimple),
            onTap: () => _onExportTapped(context),
          ),
        ] else ...[
          ImpaktfullUiIconButton(
            asset: ImpaktfullUiAsset.icon(PhosphorIcons.downloadSimple),
            tooltip: 'Export',
            onTap: () => _onExportTapped(context),
          ),
        ],
      ],
    );
  }

  ImpaktfullUiAsset _iconOf(
    _DashboardSection section, {
    bool selected = false,
  }) =>
      ImpaktfullUiAsset.icon(switch (section) {
        _DashboardSection.overview =>
          selected ? PhosphorIcons.houseFill : PhosphorIcons.house,
        _DashboardSection.orders =>
          selected ? PhosphorIcons.receiptFill : PhosphorIcons.receipt,
        _DashboardSection.customers =>
          selected ? PhosphorIcons.usersFill : PhosphorIcons.users,
      });

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 18) return 'Good afternoon';
    return 'Good evening';
  }

  String _formatToday() {
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    final now = DateTime.now();
    return '${weekdays[now.weekday - 1]}, ${months[now.month - 1]} ${now.day}';
  }

  void _onSectionTapped(_DashboardSection section) =>
      setState(() => _section = section);

  void _onExportTapped(BuildContext context) => ImpaktfullUiNotification.show(
        context: context,
        title: 'Report exported',
        subtitle: 'brewline-${_range.name}-report.csv is in your downloads.',
      );
}

class _ShowcaseDashboardKpis extends StatelessWidget {
  final ShowcaseDashboardRange range;

  const _ShowcaseDashboardKpis({
    required this.range,
  });

  @override
  Widget build(BuildContext context) {
    const spacing = 16.0;
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 920
            ? 4
            : constraints.maxWidth >= 440
                ? 2
                : 1;
        final itemWidth =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;
        return ImpaktfullUiWrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final kpi in ShowcaseDashboardData.kpis(range)) ...[
              SizedBox(
                width: itemWidth,
                child: ImpaktfullUiMetric(
                  title: kpi.title,
                  value: kpi.value,
                  // The sign shows the direction, not only the colour.
                  extraTextValue: '${kpi.isTrendUp ? '+' : '−'}${kpi.trend}',
                  impactType: kpi.isGood
                      ? ImpaktfullUiMetricImpactType.positive
                      : ImpaktfullUiMetricImpactType.negative,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _ShowcaseDashboardCharts extends StatelessWidget {
  final ShowcaseDashboardRange range;
  final bool isWide;

  const _ShowcaseDashboardCharts({
    required this.range,
    required this.isWide,
  });

  @override
  Widget build(BuildContext context) {
    final revenue = _ShowcaseDashboardRevenue(range: range);
    const plans = _ShowcaseDashboardPlans();
    if (!isWide) {
      return ImpaktfullUiAutoLayout.vertical(
        spacing: 16,
        children: [revenue, plans],
      );
    }
    return IntrinsicHeight(
      child: ImpaktfullUiAutoLayout.horizontal(
        spacing: 16,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(flex: 2, child: revenue),
          const Expanded(child: plans),
        ],
      ),
    );
  }
}

class _ShowcaseDashboardRevenue extends StatelessWidget {
  final ShowcaseDashboardRange range;

  const _ShowcaseDashboardRevenue({
    required this.range,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final revenue = ShowcaseDashboardData.revenue(range);
    final kpi = ShowcaseDashboardData.kpis(range).first;
    return ImpaktfullUiCard(
      padding: const EdgeInsets.all(24),
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 16,
        children: [
          // The title states the takeaway, not only the metric.
          ImpaktfullUiAutoLayout.vertical(
            spacing: 4,
            children: [
              Text(
                'Revenue ${kpi.isTrendUp ? 'up' : 'down'} ${kpi.trend} on the previous ${range.title}',
                style: theme.textStyles.onCardSecondary.text.small,
              ),
              Text(
                kpi.value,
                style: theme.textStyles.onCard.display.extraSmall,
              ),
            ],
          ),
          ImpaktfullUiLineChart<int, double>(
            height: 200,
            semanticLabel:
                'Revenue of the last ${range.title}, from €${revenue.first.round()} to €${revenue.last.round()}',
            data: [
              ImpaktfullUiLineChartItemData(
                style: ImpaktfullUiLineChartItemStyle(
                  lineColor: theme.colors.accent,
                  strokeWidth: 2.5,
                  isCurved: true,
                  gradientEnabled: true,
                ),
                points: [
                  for (var i = 0; i < revenue.length; i++) ...[
                    ImpaktfullUiLineChartItemDataItem(x: i, y: revenue[i]),
                  ],
                ],
                offsetBuilder: (x, y) => Offset(x.toDouble(), y),
              ),
            ],
          ),
          // No LayoutBuilder: the wide layout measures this card with
          // IntrinsicHeight, so the width of the screen decides.
          ExcludeSemantics(
            child: ImpaktfullUiAutoLayout.horizontal(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final label in _labelsThatFit(
                  ShowcaseDashboardData.revenueLabels(range),
                  MediaQuery.sizeOf(context).width - 96,
                ))
                  Text(
                    label,
                    style: theme.textStyles.onCardTertiary.text.extraSmall,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Every other label when they do not fit, keeping the first and the last.
List<String> _labelsThatFit(List<String> labels, double width) {
  const labelWidth = 72.0;
  var result = labels;
  while (result.length > 2 && result.length * labelWidth > width) {
    result = [
      for (var i = 0; i < result.length; i++)
        if (i.isEven || i == result.length - 1) result[i],
    ];
  }
  return result;
}

class _ShowcaseDashboardPlans extends StatelessWidget {
  const _ShowcaseDashboardPlans();

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiCard(
      padding: const EdgeInsets.all(24),
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 20,
        children: [
          ImpaktfullUiSectionTitle(
            title: 'Top plans',
            subtitle: '3,870 active subscribers',
            margin: EdgeInsets.zero,
          ),
          for (final plan in ShowcaseDashboardData.plans) ...[
            ImpaktfullUiAutoLayout.vertical(
              spacing: 8,
              children: [
                ImpaktfullUiAutoLayout.horizontal(
                  spacing: 8,
                  children: [
                    Expanded(
                      child: Text(
                        plan.name,
                        style: theme.textStyles.onCard.text.small
                            .copyWith(fontWeight: FontWeight.w500),
                      ),
                    ),
                    Text(
                      '${plan.subscribers}',
                      style: theme.textStyles.onCardSecondary.text.small,
                    ),
                  ],
                ),
                ImpaktfullUiProgressIndicator(
                  value: plan.share,
                  semanticLabel:
                      '${plan.name}: ${(plan.share * 100).round()}% of the subscribers',
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ShowcaseDashboardOrders extends StatelessWidget {
  final String? title;
  final List<ShowcaseDashboardOrder> orders;
  final bool isWide;
  final VoidCallback? onViewAllTapped;

  const _ShowcaseDashboardOrders({
    required this.orders,
    required this.isWide,
    this.title,
    this.onViewAllTapped,
  });

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 12,
      children: [
        if (title != null) ...[
          ImpaktfullUiSectionTitle(
            title: title,
            margin: EdgeInsets.zero,
            actions: [
              if (onViewAllTapped != null) ...[
                ImpaktfullUiButton(
                  type: ImpaktfullUiButtonType.link,
                  title: 'View all',
                  onTap: onViewAllTapped,
                ),
              ],
            ],
          ),
        ],
        if (isWide) _buildTable() else _buildList(context),
      ],
    );
  }

  Widget _buildTable() {
    const columnConfig = [
      ImpaktfullUiTableColumnConfig(flex: 2),
      ImpaktfullUiTableColumnConfig(flex: 3),
      ImpaktfullUiTableColumnConfig(flex: 2),
      ImpaktfullUiTableColumnConfig(flex: 2),
      ImpaktfullUiTableColumnConfig(flex: 1),
      ImpaktfullUiTableColumnConfig(flex: 2),
    ];
    return ImpaktfullUiTable(
      shrinkWrap: true,
      columnConfig: columnConfig,
      titles: const [
        ImpaktfullUiTableHeaderItem(title: 'Order'),
        ImpaktfullUiTableHeaderItem(title: 'Customer'),
        ImpaktfullUiTableHeaderItem(title: 'Plan'),
        ImpaktfullUiTableHeaderItem(title: 'Date'),
        ImpaktfullUiTableHeaderItem(title: 'Amount'),
        ImpaktfullUiTableHeaderItem(title: 'Status'),
      ],
      content: [
        for (final order in orders) ...[
          ImpaktfullUiTableRow(
            columnConfig: columnConfig,
            columns: [
              ImpaktfullUiTableRowItem.text(title: order.id),
              ImpaktfullUiTableRowItem.text(
                title: order.customer,
                subtitle: order.email,
              ),
              ImpaktfullUiTableRowItem.text(title: order.plan),
              ImpaktfullUiTableRowItem.text(title: order.date),
              ImpaktfullUiTableRowItem.text(title: order.amount),
              ImpaktfullUiTableRowItem.badge(
                title: order.status.title,
                badgeType: order.status.badgeType,
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildList(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiCard(
      padding: EdgeInsets.zero,
      child: ImpaktfullUiSeparatedColumn(
        children: [
          for (final order in orders) ...[
            ImpaktfullUiSimpleListItem(
              title: order.customer,
              subtitle: '${order.id} · ${order.plan}',
              trailingWidgetBuilder: (context) =>
                  ImpaktfullUiAutoLayout.vertical(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                spacing: 4,
                children: [
                  Text(
                    order.amount,
                    style: theme.textStyles.onCard.text.small
                        .copyWith(fontWeight: FontWeight.w500),
                  ),
                  ImpaktfullUiBadge(
                    type: order.status.badgeType,
                    title: order.status.title,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
