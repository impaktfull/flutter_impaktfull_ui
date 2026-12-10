import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/finance/finance_cards.dart';
import 'package:impaktfull_ui_example/src/demos/finance/finance_data.dart';
import 'package:impaktfull_ui_example/src/demos/finance/finance_overview.dart';
import 'package:impaktfull_ui_example/src/demos/finance/finance_send_money.dart';
import 'package:impaktfull_ui_example/src/demos/finance/finance_transactions.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

enum FinanceSection {
  overview('Overview'),
  transactions('Transactions'),
  cards('Cards');

  final String title;

  const FinanceSection(this.title);

  ImpaktfullUiAsset icon({bool selected = false}) =>
      ImpaktfullUiAsset.icon(switch (this) {
        FinanceSection.overview =>
          selected ? PhosphorIcons.houseFill : PhosphorIcons.house,
        FinanceSection.transactions =>
          selected ? PhosphorIcons.receiptFill : PhosphorIcons.receipt,
        FinanceSection.cards =>
          selected ? PhosphorIcons.creditCardFill : PhosphorIcons.creditCard,
      });
}

/// Fernbank, a personal bank: balances, spending, every transaction and the
/// cards of Lena. A sidebar on a wide screen, a bottom navigation on a narrow
/// one.
class FinanceDemo extends StatefulWidget {
  const FinanceDemo({super.key});

  /// The width from which the demo has a sidebar.
  static const wideBreakpoint = 900.0;

  @override
  State<FinanceDemo> createState() => _FinanceDemoState();
}

class _FinanceDemoState extends State<FinanceDemo> {
  var _section = FinanceSection.overview;

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final isWide =
        MediaQuery.sizeOf(context).width >= FinanceDemo.wideBreakpoint;
    final content = ColoredBox(
      color: theme.colors.canvas,
      child: switch (_section) {
        FinanceSection.overview => FinanceOverview(
            onSendMoneyTapped: () => showFinanceSendMoney(context),
            onViewAllTapped: () =>
                _onSectionTapped(FinanceSection.transactions),
          ),
        FinanceSection.transactions => const FinanceTransactions(),
        FinanceSection.cards => const FinanceCards(),
      },
    );
    // A screen of its own: the canvas behind the hairlines, and a material
    // for the texts.
    return ImpaktfullUiScreen(
      child: isWide ? _buildWide(context, content) : _buildNarrow(content),
    );
  }

  Widget _buildNarrow(Widget content) {
    return ImpaktfullUiAutoLayout.vertical(
      children: [
        Expanded(child: content),
        ImpaktfullUiBottomNavigation(
          items: [
            for (final section in FinanceSection.values) ...[
              ImpaktfullUiBottomNavigationItem(
                asset: section.icon(),
                selectedAsset: section.icon(selected: true),
                title: section.title,
                isSelected: _section == section,
                onTap: () => _onSectionTapped(section),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildWide(BuildContext context, Widget content) {
    return ImpaktfullUiAutoLayout.horizontal(
      children: [
        _buildSidebar(context),
        const ImpaktfullUiDivider(vertical: true),
        Expanded(child: content),
      ],
    );
  }

  Widget _buildSidebar(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiSidebarNavigation(
      width: 248,
      header: ImpaktfullUiAutoLayout.horizontal(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImpaktfullUiContainer(
            color: theme.colors.accent,
            borderRadius: theme.dimens.borderRadiusSmall,
            padding: const EdgeInsets.all(8),
            child: ImpaktfullUiAssetWidget(
              asset: ImpaktfullUiAsset.icon(PhosphorIcons.bank),
              color: theme.colors.textOnAccent,
              size: 20,
            ),
          ),
          Text(
            FinanceData.bankName,
            style: theme.textStyles.onCard.text.large
                .copyWith(fontWeight: FontWeight.w500),
          ),
        ],
      ),
      items: [
        for (final section in FinanceSection.values) ...[
          ImpaktfullUiSidebarNavigationItem(
            leading: section.icon(selected: _section == section),
            title: section.title,
            isSelected: _section == section,
            onTap: () => _onSectionTapped(section),
          ),
        ],
      ],
      footerItems: [
        ImpaktfullUiSidebarNavigationItem(
          leading: ImpaktfullUiAsset.icon(PhosphorIcons.paperPlaneTilt),
          title: 'Send money',
          onTap: () => showFinanceSendMoney(context),
        ),
      ],
      footer: ImpaktfullUiSimpleListItem(
        leadingWidgetBuilder: (context) => ImpaktfullUiContainer(
          width: 36,
          height: 36,
          color: theme.colors.card2,
          borderRadius: theme.dimens.borderRadiusCircle,
          child: Center(
            child: Text(
              'LV',
              style: theme.textStyles.onCard.text.extraSmall
                  .copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ),
        title: FinanceData.userName,
        subtitle: FinanceData.userEmail,
      ),
    );
  }

  void _onSectionTapped(FinanceSection section) =>
      setState(() => _section = section);
}
