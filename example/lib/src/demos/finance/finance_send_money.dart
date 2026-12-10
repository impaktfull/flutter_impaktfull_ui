import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/finance/finance_data.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Shows the modal to send money to someone.
void showFinanceSendMoney(BuildContext context) => ImpaktfullUiModal.show(
      context: context,
      builder: (context) => const _FinanceSendMoneyModal(),
    );

class _FinanceSendMoneyModal extends StatefulWidget {
  const _FinanceSendMoneyModal();

  @override
  State<_FinanceSendMoneyModal> createState() => _FinanceSendMoneyModalState();
}

class _FinanceSendMoneyModalState extends State<_FinanceSendMoneyModal> {
  var _to = '';
  var _amount = '';
  var _note = '';
  var _showErrors = false;

  double? get _parsedAmount {
    final value = double.tryParse(_amount.replaceAll(',', '.').trim());
    if (value == null || value <= 0) return null;
    return value;
  }

  String? get _toError =>
      _showErrors && _to.trim().isEmpty ? 'Enter a name or an IBAN' : null;

  String? get _amountError {
    if (!_showErrors) return null;
    final amount = _parsedAmount;
    if (amount == null) return 'Enter an amount, like 25.00';
    final balance = FinanceData.accounts.first.balance;
    if (amount > balance) {
      return 'More than the ${formatEuro(balance)} on Everyday';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiModal(
      title: 'Send money',
      subtitle:
          'From Everyday · ${formatEuro(FinanceData.accounts.first.balance)}',
      width: 440,
      actions: [
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.secondaryGrey,
          title: 'Cancel',
          onTap: () => Navigator.of(context).pop(),
        ),
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.primary,
          title: 'Send',
          onAsyncTap: _onSendTapped,
        ),
      ],
      child: ImpaktfullUiAutoLayout.vertical(
        mainAxisSize: MainAxisSize.min,
        spacing: 16,
        children: [
          ImpaktfullUiAutoLayout.vertical(
            spacing: 8,
            children: [
              Text(
                'Recent',
                style: theme.textStyles.onCardTertiary.text.small,
              ),
              ImpaktfullUiWrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final payee in FinanceData.recentPayees) ...[
                    ImpaktfullUiChip(
                      title: payee,
                      value: _to == payee,
                      onTap: () => setState(() => _to = payee),
                    ),
                  ],
                ],
              ),
            ],
          ),
          ImpaktfullUiInputField(
            label: 'To',
            placeholder: 'Name or IBAN',
            value: _to,
            error: _toError,
            onChanged: (value) => setState(() => _to = value),
          ),
          ImpaktfullUiInputField(
            label: 'Amount',
            placeholder: '0.00',
            value: _amount,
            error: _amountError,
            leadingIcon: ImpaktfullUiAsset.icon(PhosphorIcons.currencyEur),
            textInputType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (value) => setState(() => _amount = value),
          ),
          ImpaktfullUiInputField(
            label: 'Note (optional)',
            placeholder: 'Dinner at Ondine',
            value: _note,
            onChanged: (value) => setState(() => _note = value),
          ),
        ],
      ),
    );
  }

  Future<void> _onSendTapped() async {
    setState(() => _showErrors = true);
    if (_toError != null || _amountError != null) return;
    final navigator = Navigator.of(context);
    // The time a bank takes to confirm an instant transfer.
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    navigator.pop();
    ImpaktfullUiNotification.show(
      context: context,
      title: '${formatEuro(_parsedAmount!)} sent to ${_to.trim()}',
      subtitle: 'It arrives in seconds with an instant transfer.',
    );
  }
}
