import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/finance/finance_data.dart';
import 'package:impaktfull_ui_example/src/demos/finance/finance_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The first screen of Fernbank: the balance, the accounts, the card and
/// where the money went this month.
class FinanceOverview extends StatelessWidget {
  final VoidCallback onSendMoneyTapped;
  final VoidCallback onViewAllTapped;

  const FinanceOverview({
    required this.onSendMoneyTapped,
    required this.onViewAllTapped,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final isWide = width >= 760;
        final padding = width >= 600 ? 32.0 : 16.0;
        return ImpaktfullUiListView(
          padding: EdgeInsets.all(padding),
          spacing: isWide ? 24 : 16,
          children: [
            _buildHeader(context, isWide: width >= 600),
            if (isWide) ...[
              ImpaktfullUiAutoLayout.horizontal(
                spacing: 16,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(child: _FinanceBalance()),
                  SizedBox(
                    width: (width - padding * 2) * 0.4,
                    child: const _FinanceCardPreview(),
                  ),
                ],
              ),
            ] else ...[
              const _FinanceBalance(),
              const _FinanceCardPreview(),
            ],
            _FinanceKpis(width: width - padding * 2),
            if (isWide) ...[
              const ImpaktfullUiAutoLayout.horizontal(
                spacing: 16,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 3, child: _FinanceSpendingChart()),
                  Expanded(flex: 2, child: _FinanceCategoryChart()),
                ],
              ),
            ] else ...[
              const _FinanceSpendingChart(),
              const _FinanceCategoryChart(),
            ],
            ImpaktfullUiSectionTitle(
              title: 'Recent transactions',
              margin: EdgeInsets.zero,
              actions: [
                ImpaktfullUiButton(
                  type: ImpaktfullUiButtonType.link,
                  title: 'View all',
                  onTap: onViewAllTapped,
                ),
              ],
            ),
            FinanceTransactionList(
              transactions: FinanceData.transactions.take(5).toList(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, {required bool isWide}) {
    return FinancePageHeader(
      overline: FinanceData.today,
      title: 'Welcome back, ${FinanceData.userFirstName}',
      subtitle: 'You spent less this month than in any month since June.',
      actions: [
        if (isWide) ...[
          ImpaktfullUiButtonGroup(
            children: [
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.secondaryGrey,
                title: 'Request',
                leadingAsset:
                    ImpaktfullUiAsset.icon(PhosphorIcons.arrowDownLeft),
                onTap: () => _onRequestTapped(context),
              ),
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.secondaryGrey,
                title: 'Add money',
                leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.plus),
                onTap: () => _onAddMoneyTapped(context),
              ),
            ],
          ),
          ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.primary,
            title: 'Send money',
            leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.paperPlaneTilt),
            onTap: onSendMoneyTapped,
          ),
        ] else ...[
          ImpaktfullUiIconButton(
            asset: ImpaktfullUiAsset.icon(PhosphorIcons.paperPlaneTilt),
            tooltip: 'Send money',
            onTap: onSendMoneyTapped,
          ),
        ],
      ],
    );
  }

  void _onRequestTapped(BuildContext context) => ImpaktfullUiNotification.show(
        context: context,
        title: 'Payment link copied',
        subtitle: 'Anyone with the link can pay you by bank transfer.',
      );

  void _onAddMoneyTapped(BuildContext context) => ImpaktfullUiNotification.show(
        context: context,
        title: 'Top up with a transfer',
        subtitle: 'Send money to BE68 5390 0754 4021 from any bank.',
        type: ImpaktfullUiNotificationType.info,
      );
}

class _FinanceBalance extends StatelessWidget {
  const _FinanceBalance();

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    const saved = FinanceData.incomeThisMonth - FinanceData.spentThisMonth;
    return ImpaktfullUiCard(
      padding: EdgeInsets.zero,
      child: ImpaktfullUiAutoLayout.vertical(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: ImpaktfullUiAutoLayout.vertical(
              spacing: 4,
              children: [
                Text(
                  'Total balance',
                  style: theme.textStyles.onCardTertiary.text.small,
                ),
                Text(
                  formatEuro(FinanceData.totalBalance),
                  style: theme.textStyles.onCard.display.large.copyWith(
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                ImpaktfullUiAutoLayout.horizontal(
                  spacing: 6,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ImpaktfullUiAssetWidget(
                      asset: ImpaktfullUiAsset.icon(PhosphorIcons.arrowUpRight),
                      color: theme.colors.success,
                      size: 14,
                    ),
                    Flexible(
                      child: Text(
                        '${formatEuro(saved, withSign: true)} this month',
                        style: theme.textStyles.onCard.text.small
                            .copyWith(color: theme.colors.success),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const ImpaktfullUiDivider(),
          ImpaktfullUiSeparatedColumn(
            children: [
              for (final account in FinanceData.accounts) ...[
                ImpaktfullUiSimpleListItem(
                  title: account.name,
                  subtitle: account.iban,
                  leadingWidgetBuilder: (context) => ImpaktfullUiContainer(
                    width: 36,
                    height: 36,
                    color: theme.colors.card2,
                    borderRadius: theme.dimens.borderRadius,
                    child: Center(
                      child: ImpaktfullUiAssetWidget(
                        asset: account.icon,
                        color: theme.colors.text,
                        size: 18,
                      ),
                    ),
                  ),
                  trailingWidgetBuilder: (context) => Text(
                    formatEuro(account.balance),
                    style: theme.textStyles.onCard.text.small.copyWith(
                      fontWeight: FontWeight.w500,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _FinanceCardPreview extends StatelessWidget {
  const _FinanceCardPreview();

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final card = FinanceData.cards.first;
    final share = card.spentThisMonth / card.monthlyLimit;
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        FinancePaymentCard(card: card),
        ImpaktfullUiAutoLayout.vertical(
          spacing: 8,
          children: [
            ImpaktfullUiAutoLayout.horizontal(
              spacing: 8,
              children: [
                Expanded(
                  child: Text(
                    'Spent with this card',
                    style: theme.textStyles.onCanvasTertiary.text.small,
                  ),
                ),
                Text(
                  '${formatEuro(card.spentThisMonth)} of ${formatEuro(card.monthlyLimit)}',
                  style: theme.textStyles.onCanvas.text.small.copyWith(
                    fontWeight: FontWeight.w500,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
            ImpaktfullUiProgressIndicator(
              value: share,
              semanticLabel:
                  '${(share * 100).round()}% of the monthly limit of the card',
            ),
          ],
        ),
      ],
    );
  }
}

class _FinanceKpis extends StatelessWidget {
  final double width;

  const _FinanceKpis({required this.width});

  @override
  Widget build(BuildContext context) {
    const spacing = 16.0;
    final columns = width >= 640 ? 3 : 1;
    final itemWidth = (width - spacing * (columns - 1)) / columns;
    const saved = FinanceData.incomeThisMonth - FinanceData.spentThisMonth;
    return ImpaktfullUiWrap(
      spacing: spacing,
      runSpacing: spacing,
      children: [
        SizedBox(
          width: itemWidth,
          child: ImpaktfullUiMetric(
            title: 'Income in November',
            value: formatEuro(FinanceData.incomeThisMonth),
          ),
        ),
        SizedBox(
          width: itemWidth,
          child: ImpaktfullUiMetric(
            title: 'Spent in November',
            value: formatEuro(FinanceData.spentThisMonth),
            // Less spending is good news.
            extraTextValue: '−7%',
            impactType: ImpaktfullUiMetricImpactType.positive,
          ),
        ),
        SizedBox(
          width: itemWidth,
          child: ImpaktfullUiMetric(
            title: 'Saved in November',
            value: formatEuro(saved),
            extraTextValue: '+11%',
            impactType: ImpaktfullUiMetricImpactType.positive,
          ),
        ),
      ],
    );
  }
}

class _FinanceSpendingChart extends StatelessWidget {
  const _FinanceSpendingChart();

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiCard(
      padding: const EdgeInsets.all(24),
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 20,
        children: [
          // The title states the takeaway, not only the metric.
          ImpaktfullUiAutoLayout.vertical(
            spacing: 4,
            children: [
              Text(
                'Spending down 7% on October',
                style: theme.textStyles.onCard.display.extraSmall,
              ),
              Text(
                'November is your lowest month since June.',
                style: theme.textStyles.onCardTertiary.text.small,
              ),
            ],
          ),
          ImpaktfullUiBarChart(
            height: 220,
            categories: FinanceData.spendingMonths,
            showLegend: false,
            valueFormatter: formatEuroShort,
            semanticLabel: 'Spending per month from June to November, from '
                '${formatEuro(FinanceData.spendingPerMonth.first)} to '
                '${formatEuro(FinanceData.spendingPerMonth.last)}',
            series: const [
              ImpaktfullUiBarChartSeries(
                title: 'Spent',
                values: FinanceData.spendingPerMonth,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FinanceCategoryChart extends StatelessWidget {
  const _FinanceCategoryChart();

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final housing = FinanceData.spendingByCategory.first.$2;
    final share = (housing / FinanceData.spentThisMonth * 100).round();
    return ImpaktfullUiCard(
      padding: const EdgeInsets.all(24),
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 20,
        children: [
          ImpaktfullUiAutoLayout.vertical(
            spacing: 4,
            children: [
              Text(
                'Housing is $share% of your spending',
                style: theme.textStyles.onCard.display.extraSmall,
              ),
              Text(
                'Where your money went in November.',
                style: theme.textStyles.onCardTertiary.text.small,
              ),
            ],
          ),
          Center(
            child: ImpaktfullUiPieChart.donut(
              size: 160,
              centerTitle: formatEuroShort(FinanceData.spentThisMonth),
              centerSubtitle: 'November',
              valueFormatter: formatEuroShort,
              semanticLabel: 'Spending by category in November',
              segments: [
                for (final (category, amount)
                    in FinanceData.spendingByCategory) ...[
                  ImpaktfullUiPieChartSegment(
                    title: category.title,
                    value: amount,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
