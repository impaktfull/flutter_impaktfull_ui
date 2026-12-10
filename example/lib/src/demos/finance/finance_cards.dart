import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/finance/finance_data.dart';
import 'package:impaktfull_ui_example/src/demos/finance/finance_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The cards of Lena: freeze one, set its limit and choose where it works.
class FinanceCards extends StatefulWidget {
  const FinanceCards({super.key});

  @override
  State<FinanceCards> createState() => _FinanceCardsState();
}

class _FinanceCardSettings {
  bool isFrozen = false;
  bool contactless = true;
  bool online = true;
  bool abroad = false;
  double limit;

  _FinanceCardSettings({required this.limit});
}

class _FinanceCardsState extends State<FinanceCards> {
  var _card = FinanceData.cards.first;
  final _settings = {
    for (final card in FinanceData.cards)
      card: _FinanceCardSettings(limit: card.monthlyLimit),
  };

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final padding = width >= 600 ? 32.0 : 16.0;
        final isWide = width >= 760;
        final card = _buildCard(context);
        final settings = _buildSettings(context);
        return ImpaktfullUiListView(
          padding: EdgeInsets.all(padding),
          spacing: 24,
          children: [
            FinancePageHeader(
              title: 'Cards',
              subtitle: 'Freeze a card in a tap, and choose where it works.',
              actions: [
                if (width >= 600) ...[
                  ImpaktfullUiButton(
                    type: ImpaktfullUiButtonType.secondaryGrey,
                    title: 'New virtual card',
                    leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.plus),
                    onTap: () => _onNewCardTapped(context),
                  ),
                ] else ...[
                  ImpaktfullUiIconButton(
                    asset: ImpaktfullUiAsset.icon(PhosphorIcons.plus),
                    tooltip: 'New virtual card',
                    onTap: () => _onNewCardTapped(context),
                  ),
                ],
              ],
            ),
            ImpaktfullUiSegmentedControl<FinanceCard>(
              value: _card,
              items: FinanceData.cards,
              titleBuilder: (context, card) => card.type,
              onChanged: (card) => setState(() => _card = card),
            ),
            if (isWide) ...[
              ImpaktfullUiAutoLayout.horizontal(
                spacing: 24,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 340, child: card),
                  Expanded(child: settings),
                ],
              ),
            ] else ...[
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: card,
              ),
              settings,
            ],
          ],
        );
      },
    );
  }

  Widget _buildCard(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final settings = _settings[_card]!;
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        FinancePaymentCard(card: _card, isFrozen: settings.isFrozen),
        ImpaktfullUiAutoLayout.horizontal(
          spacing: 8,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: ImpaktfullUiAutoLayout.vertical(
                spacing: 2,
                children: [
                  Text(
                    _card.name,
                    style: theme.textStyles.onCanvas.text.small
                        .copyWith(fontWeight: FontWeight.w500),
                  ),
                  Text(
                    '${_card.type} · ends in ${_card.lastDigits}',
                    style: theme.textStyles.onCanvasTertiary.text.small,
                  ),
                ],
              ),
            ),
            if (settings.isFrozen) ...[
              ImpaktfullUiBadge(
                type: ImpaktfullUiBadgeType.neutral,
                title: 'Frozen',
                leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.snowflake),
              ),
            ] else ...[
              const ImpaktfullUiBadge(
                type: ImpaktfullUiBadgeType.success,
                title: 'Active',
              ),
            ],
          ],
        ),
        ImpaktfullUiAutoLayout.horizontal(
          spacing: 8,
          children: [
            Expanded(
              child: ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.secondaryGrey,
                title: 'Show PIN',
                fullWidth: true,
                leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.eye),
                onTap: () => ImpaktfullUiNotification.show(
                  context: context,
                  title: 'Confirm it is you',
                  subtitle: 'Open the Fernbank app on your phone to see '
                      'your PIN.',
                  type: ImpaktfullUiNotificationType.info,
                ),
              ),
            ),
            Expanded(
              child: ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.secondaryGrey,
                title: 'Replace',
                fullWidth: true,
                leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.creditCard),
                onTap: () => ImpaktfullUiNotification.show(
                  context: context,
                  title: 'A new card is on its way',
                  subtitle: 'It arrives within 3 working days. The old one '
                      'keeps working until then.',
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSettings(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final settings = _settings[_card]!;
    final share = (_card.spentThisMonth / settings.limit).clamp(0.0, 1.0);
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 24,
      children: [
        ImpaktfullUiCard(
          padding: EdgeInsets.zero,
          child: ImpaktfullUiSeparatedColumn(
            children: [
              ImpaktfullUiSwitchListItem(
                title: 'Freeze card',
                subtitle: 'Payments are declined until you unfreeze it.',
                leading: ImpaktfullUiAsset.icon(PhosphorIcons.snowflake),
                value: settings.isFrozen,
                onChanged: (value) => _update(() => settings.isFrozen = value),
              ),
              ImpaktfullUiSwitchListItem(
                title: 'Contactless payments',
                leading: ImpaktfullUiAsset.icon(PhosphorIcons.wifiHigh),
                value: settings.contactless,
                onChanged: settings.isFrozen
                    ? null
                    : (value) => _update(() => settings.contactless = value),
              ),
              ImpaktfullUiSwitchListItem(
                title: 'Online payments',
                leading: ImpaktfullUiAsset.icon(PhosphorIcons.globe),
                value: settings.online,
                onChanged: settings.isFrozen
                    ? null
                    : (value) => _update(() => settings.online = value),
              ),
              ImpaktfullUiSwitchListItem(
                title: 'Payments abroad',
                subtitle: 'Outside the euro area, without exchange fees.',
                leading: ImpaktfullUiAsset.icon(PhosphorIcons.airplaneTilt),
                value: settings.abroad,
                onChanged: settings.isFrozen
                    ? null
                    : (value) => _update(() => settings.abroad = value),
              ),
            ],
          ),
        ),
        ImpaktfullUiCard(
          padding: const EdgeInsets.all(24),
          child: ImpaktfullUiAutoLayout.vertical(
            spacing: 16,
            children: [
              ImpaktfullUiAutoLayout.horizontal(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: ImpaktfullUiAutoLayout.vertical(
                      spacing: 2,
                      children: [
                        Text(
                          'Monthly limit',
                          style: theme.textStyles.onCard.text.small
                              .copyWith(fontWeight: FontWeight.w500),
                        ),
                        Text(
                          '${formatEuro(_card.spentThisMonth)} spent in '
                          'November',
                          style: theme.textStyles.onCardTertiary.text.small,
                        ),
                      ],
                    ),
                  ),
                  Text(
                    formatEuro(settings.limit),
                    style: theme.textStyles.onCard.display.extraSmall.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
              ImpaktfullUiSlider(
                value: settings.limit,
                min: 500,
                max: 5000,
                step: 100,
                semanticLabel: 'Monthly limit',
                semanticFormatterCallback: (value) => formatEuro(value),
                onChanged: settings.isFrozen
                    ? null
                    : (value) => _update(() => settings.limit = value),
              ),
              ImpaktfullUiProgressIndicator(
                value: share,
                semanticLabel: '${(share * 100).round()}% of the limit used',
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _update(VoidCallback change) => setState(change);

  void _onNewCardTapped(BuildContext context) => ImpaktfullUiNotification.show(
        context: context,
        title: 'Virtual card created',
        subtitle: 'Use it for one shop, and delete it when you are done.',
      );
}
