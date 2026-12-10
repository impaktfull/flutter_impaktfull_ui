import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/finance/finance_data.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// An amount with its sign: income in the success colour with a `+`,
/// spending in the text colour with a `−`. Never the colour alone.
class FinanceAmount extends StatelessWidget {
  final double amount;
  final bool isMuted;
  final TextStyle? style;

  const FinanceAmount({
    required this.amount,
    this.isMuted = false,
    this.style,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final base = style ??
        theme.textStyles.onCard.text.small
            .copyWith(fontWeight: FontWeight.w500);
    final color = isMuted
        ? theme.colors.textTertiary
        : amount > 0
            ? theme.colors.success
            : theme.colors.text;
    return Text(
      formatEuro(amount, withSign: true),
      textAlign: TextAlign.end,
      style: base.copyWith(
        color: color,
        fontFeatures: const [FontFeature.tabularFigures()],
        decoration: isMuted ? TextDecoration.lineThrough : null,
        decorationColor: color,
      ),
    );
  }
}

/// The icon of a category in a quiet square.
class FinanceCategoryIcon extends StatelessWidget {
  final FinanceCategory category;
  final double size;

  const FinanceCategoryIcon({
    required this.category,
    this.size = 36,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiContainer(
      width: size,
      height: size,
      color: theme.colors.card2,
      borderRadius: theme.dimens.borderRadius,
      child: Center(
        child: ImpaktfullUiAssetWidget(
          asset: category.icon,
          color: theme.colors.text,
          size: size / 2,
        ),
      ),
    );
  }
}

/// A payment card, drawn with the primary colour of the theme: ink on paper
/// in light, paper on ink in dark.
class FinancePaymentCard extends StatelessWidget {
  final FinanceCard card;
  final bool isFrozen;
  final double? width;

  const FinancePaymentCard({
    required this.card,
    this.isFrozen = false,
    this.width,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final onCard = theme.colors.textOnPrimary;
    final muted = onCard.withValues(alpha: 0.64);
    final label = theme.textStyles.onPrimary.text.extraSmall.copyWith(
      color: muted,
      letterSpacing: 0.4,
    );
    return Semantics(
      label: '${card.name}, ${card.type} ending in ${card.lastDigits}'
          '${isFrozen ? ', frozen' : ''}',
      child: ExcludeSemantics(
        child: AnimatedOpacity(
          opacity: isFrozen ? 0.55 : 1,
          duration: ImpaktfullUiAnimationUtil.duration(
            context,
            theme.durations.short,
          ),
          child: AspectRatio(
            aspectRatio: 1.586,
            child: ImpaktfullUiContainer(
              width: width,
              color: theme.colors.primary,
              borderRadius: theme.dimens.borderRadiusLarge,
              shadow: theme.shadows.medium,
              padding: const EdgeInsets.all(20),
              child: ImpaktfullUiAutoLayout.vertical(
                children: [
                  ImpaktfullUiAutoLayout.horizontal(
                    spacing: 8,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          FinanceData.bankName,
                          style: theme.textStyles.onPrimary.text.medium
                              .copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                      ImpaktfullUiAssetWidget(
                        asset: ImpaktfullUiAsset.icon(
                          isFrozen
                              ? PhosphorIcons.snowflake
                              : PhosphorIcons.wifiHigh,
                        ),
                        color: muted,
                        size: 20,
                      ),
                    ],
                  ),
                  const Spacer(),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      '••••  ••••  ••••  ${card.lastDigits}',
                      style: theme.textStyles.onPrimary.text.large.copyWith(
                        fontFamily: 'GeistMono',
                        letterSpacing: 1,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ImpaktfullUiAutoLayout.horizontal(
                    spacing: 16,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: ImpaktfullUiAutoLayout.vertical(
                          spacing: 2,
                          children: [
                            Text('CARD HOLDER', style: label),
                            Text(
                              FinanceData.userName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textStyles.onPrimary.text.small,
                            ),
                          ],
                        ),
                      ),
                      ImpaktfullUiAutoLayout.vertical(
                        spacing: 2,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('EXPIRES', style: label),
                          Text(
                            card.expiry,
                            style: theme.textStyles.onPrimary.text.small,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The actions on one transaction.
List<ImpaktfullUiMenuEntry> financeTransactionActions(
  BuildContext context,
  FinanceTransaction transaction,
) =>
    [
      ImpaktfullUiMenuItem(
        title: 'Download receipt',
        leading: ImpaktfullUiAsset.icon(PhosphorIcons.downloadSimple),
        onTap: () => ImpaktfullUiNotification.show(
          context: context,
          title: 'Receipt downloaded',
          subtitle: 'fernbank-${transaction.id.toLowerCase()}.pdf',
        ),
      ),
      ImpaktfullUiMenuItem(
        title: 'Split with a friend',
        leading: ImpaktfullUiAsset.icon(PhosphorIcons.usersThree),
        onTap: transaction.isIncome
            ? null
            : () => ImpaktfullUiNotification.show(
                  context: context,
                  title: 'Split request sent',
                  subtitle:
                      '${formatEuro(transaction.amount.abs() / 2)} requested '
                      'from Noor Haddad.',
                ),
      ),
      const ImpaktfullUiMenuDivider(),
      ImpaktfullUiMenuItem(
        title: 'Report a problem',
        leading: ImpaktfullUiAsset.icon(PhosphorIcons.flag),
        isDestructive: true,
        onTap: () => ImpaktfullUiNotification.show(
          context: context,
          title: 'We are on it',
          subtitle: 'Our team looks into ${transaction.merchant} within a day.',
          type: ImpaktfullUiNotificationType.info,
        ),
      ),
    ];

/// The transactions in a card, one row each: for a narrow screen.
class FinanceTransactionList extends StatelessWidget {
  final List<FinanceTransaction> transactions;
  final bool showActions;

  const FinanceTransactionList({
    required this.transactions,
    this.showActions = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiCard(
      padding: EdgeInsets.zero,
      child: ImpaktfullUiSeparatedColumn(
        children: [
          for (final transaction in transactions) ...[
            ImpaktfullUiSimpleListItem(
              title: transaction.merchant,
              subtitle: '${transaction.date} · ${transaction.category.title}',
              leadingWidgetBuilder: (context) =>
                  FinanceCategoryIcon(category: transaction.category),
              trailingWidgetBuilder: (context) =>
                  ImpaktfullUiAutoLayout.horizontal(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 4,
                children: [
                  ImpaktfullUiAutoLayout.vertical(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    spacing: 4,
                    children: [
                      FinanceAmount(
                        amount: transaction.amount,
                        isMuted: transaction.status ==
                            FinanceTransactionStatus.declined,
                      ),
                      if (transaction.status !=
                          FinanceTransactionStatus.completed) ...[
                        ImpaktfullUiBadge(
                          type: transaction.status.badgeType,
                          title: transaction.status.title,
                        ),
                      ] else ...[
                        Text(
                          transaction.method,
                          style:
                              theme.textStyles.onCardTertiary.text.extraSmall,
                        ),
                      ],
                    ],
                  ),
                  if (showActions) ...[
                    ImpaktfullUiActionMenu(
                      tooltip: 'Actions for ${transaction.merchant}',
                      items: financeTransactionActions(context, transaction),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// The transactions in a table: for a wide screen.
class FinanceTransactionTable extends StatelessWidget {
  final List<FinanceTransaction> transactions;

  const FinanceTransactionTable({
    required this.transactions,
    super.key,
  });

  // The merchant takes the space that is left; a flex column of a table is
  // at least `minColumnWidth` (250) wide, so the others have a size.
  static const _columns = [
    ImpaktfullUiTableColumnConfig(flex: 1),
    ImpaktfullUiTableColumnConfig.fixedSize(size: 112),
    ImpaktfullUiTableColumnConfig.fixedSize(size: 128),
    ImpaktfullUiTableColumnConfig.fixedSize(size: 128),
    ImpaktfullUiTableColumnConfig.fixedSize(size: 120),
    ImpaktfullUiTableColumnConfig.fixedSize(size: 56),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiTable(
      shrinkWrap: true,
      columnConfig: _columns,
      titles: const [
        ImpaktfullUiTableHeaderItem(title: 'Merchant'),
        ImpaktfullUiTableHeaderItem(title: 'Date'),
        ImpaktfullUiTableHeaderItem(title: 'Paid with'),
        ImpaktfullUiTableHeaderItem(title: 'Status'),
        ImpaktfullUiTableHeaderItem(title: 'Amount'),
        ImpaktfullUiTableHeaderItem(),
      ],
      content: [
        for (final transaction in transactions) ...[
          ImpaktfullUiTableRow(
            columnConfig: _columns,
            columns: [
              ImpaktfullUiTableRowItem.custom(
                builder: (context, rowTheme) =>
                    ImpaktfullUiAutoLayout.horizontal(
                  spacing: 12,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    FinanceCategoryIcon(
                      category: transaction.category,
                      size: 32,
                    ),
                    Expanded(
                      child: ImpaktfullUiAutoLayout.vertical(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            transaction.merchant,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textStyles.onCard.text.small
                                .copyWith(fontWeight: FontWeight.w500),
                          ),
                          Text(
                            transaction.category.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style:
                                theme.textStyles.onCardTertiary.text.extraSmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              ImpaktfullUiTableRowItem.text(title: transaction.date),
              ImpaktfullUiTableRowItem.text(title: transaction.method),
              ImpaktfullUiTableRowItem.badge(
                title: transaction.status.title,
                badgeType: transaction.status.badgeType,
              ),
              ImpaktfullUiTableRowItem.custom(
                builder: (context, rowTheme) => Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: FinanceAmount(
                    amount: transaction.amount,
                    isMuted:
                        transaction.status == FinanceTransactionStatus.declined,
                  ),
                ),
              ),
              ImpaktfullUiTableRowItem.custom(
                padding: EdgeInsets.zero,
                builder: (context, rowTheme) => Center(
                  child: ImpaktfullUiActionMenu(
                    tooltip: 'Actions for ${transaction.merchant}',
                    items: financeTransactionActions(context, transaction),
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// The title of a screen of Fernbank, with an optional overline above it and
/// actions at the end.
class FinancePageHeader extends StatelessWidget {
  final String? overline;
  final String title;
  final String? subtitle;
  final List<Widget> actions;

  const FinancePageHeader({
    required this.title,
    this.overline,
    this.subtitle,
    this.actions = const [],
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final overline = this.overline;
    final subtitle = this.subtitle;
    return ImpaktfullUiAutoLayout.horizontal(
      spacing: 16,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: ImpaktfullUiAutoLayout.vertical(
            spacing: 4,
            children: [
              if (overline != null) ...[
                Text(
                  overline.toUpperCase(),
                  style: theme.textStyles.onCanvasTertiary.text.extraSmall
                      .copyWith(fontFamily: 'GeistMono', letterSpacing: 0.6),
                ),
              ],
              Semantics(
                header: true,
                child: Text(
                  title,
                  style: theme.textStyles.onCanvas.display.small,
                ),
              ),
              if (subtitle != null) ...[
                Text(
                  subtitle,
                  style: theme.textStyles.onCanvasTertiary.text.small,
                ),
              ],
            ],
          ),
        ),
        ...actions,
      ],
    );
  }
}
