import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/finance/finance_data.dart';
import 'package:impaktfull_ui_example/src/demos/finance/finance_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The filters of the transactions, besides the search query and the period.
class FinanceFilters {
  /// The highest amount of the range slider: the upper bound of the range
  /// means "and more" there.
  static const maxAmount = 1000.0;

  final Set<FinanceCategory> categories;

  /// The range of the amount, without its sign.
  final RangeValues amount;

  const FinanceFilters({
    this.categories = const {},
    this.amount = const RangeValues(0, maxAmount),
  });

  /// How many filters are on, for the label of the filter button.
  int get count =>
      categories.length + (amount.start > 0 || amount.end < maxAmount ? 1 : 0);

  bool matches(FinanceTransaction transaction) {
    if (categories.isNotEmpty && !categories.contains(transaction.category)) {
      return false;
    }
    final value = transaction.amount.abs();
    if (value < amount.start) return false;
    if (amount.end < maxAmount && value > amount.end) return false;
    return true;
  }
}

/// Every transaction: searchable, filterable on category and amount, for a
/// week, a month or a year. A table on a wide screen, a list on a narrow
/// one.
class FinanceTransactions extends StatefulWidget {
  const FinanceTransactions({super.key});

  @override
  State<FinanceTransactions> createState() => _FinanceTransactionsState();
}

class _FinanceTransactionsState extends State<FinanceTransactions> {
  final _filterController = ImpaktfullUiPopoverController();
  var _query = '';
  var _period = FinancePeriod.month;
  var _filters = const FinanceFilters();

  List<FinanceTransaction> get _results {
    final query = _query.trim().toLowerCase();
    return [
      for (final transaction in FinanceData.transactions)
        if (transaction.daysAgo <= _period.days &&
            _filters.matches(transaction) &&
            (query.isEmpty ||
                transaction.merchant.toLowerCase().contains(query) ||
                transaction.category.title.toLowerCase().contains(query)))
          transaction,
    ];
  }

  @override
  void dispose() {
    _filterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final results = _results;
    final total = results
        .where((t) => t.status != FinanceTransactionStatus.declined)
        .fold<double>(0, (total, t) => total + t.amount);
    final hasFilters = _query.isNotEmpty || _filters.count > 0;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final padding = width >= 600 ? 32.0 : 16.0;
        // The table needs about 800 next to the padding.
        final isWide = width >= 860;
        return ImpaktfullUiListView(
          padding: EdgeInsets.all(padding),
          spacing: 16,
          children: [
            FinancePageHeader(
              title: 'Transactions',
              subtitle: 'Everything that came in and went out of your '
                  'accounts.',
            ),
            if (isWide) ...[
              ImpaktfullUiAutoLayout.horizontal(
                spacing: 12,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: _buildSearch()),
                  _buildFilterButton(),
                  _buildPeriod(),
                ],
              ),
            ] else ...[
              _buildSearch(),
              // The period moves to a line of its own when the filter button
              // and the period do not fit next to each other.
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _buildFilterButton(),
                  _buildPeriod(),
                ],
              ),
            ],
            ImpaktfullUiAutoLayout.horizontal(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Semantics(
                    liveRegion: true,
                    child: Text(
                      results.length == 1
                          ? '1 transaction · ${formatEuro(total, withSign: true)}'
                          : '${results.length} transactions · ${formatEuro(total, withSign: true)}',
                      style: theme.textStyles.onCanvasTertiary.text.small,
                    ),
                  ),
                ),
                if (hasFilters) ...[
                  ImpaktfullUiButton(
                    type: ImpaktfullUiButtonType.linkGrey,
                    title: 'Clear filters',
                    onTap: _onClearTapped,
                  ),
                ],
              ],
            ),
            if (results.isEmpty) ...[
              ImpaktfullUiCard(
                padding: const EdgeInsets.symmetric(vertical: 32),
                child: ImpaktfullUiPlaceholder(
                  asset: ImpaktfullUiAsset.icon(PhosphorIcons.magnifyingGlass),
                  title: 'No transactions match',
                  subtitle: _query.isEmpty
                      ? 'Try a longer period or fewer filters.'
                      : 'Nothing for “$_query” in this period. Check the '
                          'spelling or search a category, like Groceries.',
                  actions: [
                    ImpaktfullUiButton(
                      type: ImpaktfullUiButtonType.secondaryGrey,
                      title: 'Clear filters',
                      onTap: _onClearTapped,
                    ),
                  ],
                ),
              ),
            ] else if (isWide) ...[
              FinanceTransactionTable(transactions: results),
            ] else ...[
              FinanceTransactionList(transactions: results, showActions: true),
            ],
          ],
        );
      },
    );
  }

  Widget _buildSearch() => ImpaktfullUiInputField(
        value: _query,
        placeholder: 'Search by merchant or category',
        leadingIcon: ImpaktfullUiAsset.icon(PhosphorIcons.magnifyingGlass),
        onChanged: (value) => setState(() => _query = value),
      );

  Widget _buildFilterButton() {
    final count = _filters.count;
    return ImpaktfullUiPopover(
      controller: _filterController,
      semanticLabel: 'Filters',
      targetBuilder: (context, controller) => ImpaktfullUiButton(
        type: ImpaktfullUiButtonType.secondary,
        title: count == 0 ? 'Filters' : 'Filters · $count',
        leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.funnelSimple),
        onTap: controller.toggle,
      ),
      builder: (context) => _FinanceFilterPanel(
        initialFilters: _filters,
        onApplied: (filters) {
          setState(() => _filters = filters);
          _filterController.close();
        },
      ),
    );
  }

  /// A button group: the selected period is the secondary grey button, the
  /// others are secondary ones.
  Widget _buildPeriod() => ImpaktfullUiButtonGroup(
        children: [
          for (final period in FinancePeriod.values)
            MergeSemantics(
              child: Semantics(
                selected: period == _period,
                inMutuallyExclusiveGroup: true,
                child: ImpaktfullUiButton(
                  type: period == _period
                      ? ImpaktfullUiButtonType.secondaryGrey
                      : ImpaktfullUiButtonType.secondary,
                  title: period.title,
                  onTap: () => setState(() => _period = period),
                ),
              ),
            ),
        ],
      );

  void _onClearTapped() => setState(() {
        _query = '';
        _filters = const FinanceFilters();
      });
}

/// The content of the filter popover. It keeps a draft of the filters, so
/// nothing changes until "Show results" is tapped.
class _FinanceFilterPanel extends StatefulWidget {
  final FinanceFilters initialFilters;
  final ValueChanged<FinanceFilters> onApplied;

  const _FinanceFilterPanel({
    required this.initialFilters,
    required this.onApplied,
  });

  @override
  State<_FinanceFilterPanel> createState() => _FinanceFilterPanelState();
}

class _FinanceFilterPanelState extends State<_FinanceFilterPanel> {
  late var _categories = {...widget.initialFilters.categories};
  late var _amount = widget.initialFilters.amount;

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final upper = _amount.end >= FinanceFilters.maxAmount
        ? '${formatEuroShort(FinanceFilters.maxAmount)}+'
        : formatEuroShort(_amount.end);
    return SizedBox(
      width: 320,
      child: ImpaktfullUiAutoLayout.vertical(
        mainAxisSize: MainAxisSize.min,
        spacing: 16,
        children: [
          Text(
            'Category',
            style: theme.textStyles.onCard.text.small
                .copyWith(fontWeight: FontWeight.w500),
          ),
          ImpaktfullUiWrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final category in FinanceCategory.values) ...[
                ImpaktfullUiChip(
                  title: category.title,
                  value: _categories.contains(category),
                  onTap: () => setState(() {
                    if (!_categories.remove(category)) {
                      _categories.add(category);
                    }
                  }),
                ),
              ],
            ],
          ),
          const ImpaktfullUiDivider(),
          ImpaktfullUiAutoLayout.horizontal(
            spacing: 8,
            children: [
              Expanded(
                child: Text(
                  'Amount',
                  style: theme.textStyles.onCard.text.small
                      .copyWith(fontWeight: FontWeight.w500),
                ),
              ),
              Text(
                '${formatEuroShort(_amount.start)} – $upper',
                style: theme.textStyles.onCardTertiary.text.small.copyWith(
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          ImpaktfullUiRangeSlider(
            value: _amount,
            min: 0,
            max: FinanceFilters.maxAmount,
            divisions: 20,
            semanticLabel: 'Amount',
            semanticFormatterCallback: formatEuroShort,
            onChanged: (value) => setState(() => _amount = value),
          ),
          ImpaktfullUiAutoLayout.horizontal(
            spacing: 8,
            children: [
              Expanded(
                child: ImpaktfullUiButton(
                  type: ImpaktfullUiButtonType.secondaryGrey,
                  title: 'Reset',
                  fullWidth: true,
                  onTap: () => setState(() {
                    _categories = {};
                    _amount = const RangeValues(0, FinanceFilters.maxAmount);
                  }),
                ),
              ),
              Expanded(
                child: ImpaktfullUiButton(
                  type: ImpaktfullUiButtonType.primary,
                  title: 'Show results',
                  fullWidth: true,
                  onTap: () => widget.onApplied(
                    FinanceFilters(categories: _categories, amount: _amount),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
