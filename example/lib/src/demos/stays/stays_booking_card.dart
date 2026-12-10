import 'package:flutter/foundation.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_data.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_widgets.dart';
import 'package:material_ui/material_ui.dart';

enum _BookingStep {
  dates('Dates'),
  guests('Guests'),
  confirm('Confirm');

  final String title;

  const _BookingStep(this.title);
}

/// Booking a cabin in three steps: the dates, the guests and their requests,
/// and the price before reserving.
class StaysBookingCard extends StatefulWidget {
  final StaysCabin cabin;
  final ValueChanged<StaysTrip> onReserved;

  const StaysBookingCard({
    required this.cabin,
    required this.onReserved,
    super.key,
  });

  /// Cleaning, once per stay.
  static const cleaningFee = 45;

  /// The service fee of Harbor & Pine, on the nights.
  static const serviceFeeRate = 0.08;

  @override
  State<StaysBookingCard> createState() => _StaysBookingCardState();
}

class _StaysBookingCardState extends State<StaysBookingCard> {
  var _step = _BookingStep.dates;

  // The next free long weekend is suggested, so the price is shown at once.
  DateTime? _checkIn = DateTime(2026, 11, 6);
  DateTime? _checkOut = DateTime(2026, 11, 9);
  var _adults = 2;
  var _children = 0;
  var _requests = <String>[];
  String? _datesError;

  int get _nights {
    final checkIn = _checkIn;
    final checkOut = _checkOut;
    if (checkIn == null || checkOut == null) return 0;
    return checkOut.difference(checkIn).inDays;
  }

  int get _nightsPrice => _nights * widget.cabin.pricePerNight;

  int get _serviceFee =>
      (_nightsPrice * StaysBookingCard.serviceFeeRate).round();

  int get _total => _nightsPrice + StaysBookingCard.cleaningFee + _serviceFee;

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final cabin = widget.cabin;
    return ImpaktfullUiCard(
      padding: const EdgeInsets.all(20),
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 20,
        children: [
          ImpaktfullUiAutoLayout.horizontal(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: StaysData.formatPrice(cabin.pricePerNight),
                        style: theme.textStyles.onCard.display.extraSmall,
                      ),
                      TextSpan(
                        text: ' night',
                        style: theme.textStyles.onCardTertiary.text.small,
                      ),
                    ],
                  ),
                ),
              ),
              StaysRatingLabel(
                rating: cabin.rating,
                reviewCount: cabin.reviewCount,
              ),
            ],
          ),
          ImpaktfullUiStepper(
            items: [
              for (final step in _BookingStep.values) ...[
                ImpaktfullUiStepperItem(
                  title: step.title,
                  isCompleted: step.index < _step.index,
                ),
              ],
            ],
          ),
          switch (_step) {
            _BookingStep.dates => _buildDates(context),
            _BookingStep.guests => _buildGuests(context),
            _BookingStep.confirm => _buildConfirm(context),
          },
        ],
      ),
    );
  }

  Widget _buildDates(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final checkIn = _checkIn;
    final checkOut = _checkOut;
    final error = _datesError;
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        ImpaktfullUiDatePicker.range(
          selectedStartDate: checkIn,
          selectedEndDate: checkOut,
          firstDate: StaysData.today,
          lastDate: DateTime(2027, 12, 31),
          onStartDateChanged: (value) => setState(() {
            _checkIn = value;
            _datesError = null;
          }),
          onEndDateChanged: (value) => setState(() {
            _checkOut = value;
            _datesError = null;
          }),
        ),
        Semantics(
          liveRegion: true,
          child: Text(
            error ??
                (checkIn != null && checkOut != null && _nights > 0
                    ? '${StaysData.formatRange(checkIn, checkOut)} · '
                        '$_nights ${_nights == 1 ? 'night' : 'nights'}'
                    : 'Pick the day you arrive and the day you leave'),
            style: error == null
                ? theme.textStyles.onCardTertiary.text.small
                : theme.textStyles.onCardDestructive.text.small,
          ),
        ),
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.primary,
          title: 'Continue',
          fullWidth: true,
          onTap: _onDatesContinueTapped,
        ),
      ],
    );
  }

  Widget _buildGuests(BuildContext context) {
    final cabin = widget.cabin;
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        ImpaktfullUiNumberInput<int>(
          label: 'Adults',
          value: _adults,
          min: 1,
          max: cabin.sleeps - _children,
          onChanged: (value) => setState(() => _adults = value),
        ),
        ImpaktfullUiNumberInput<int>(
          label: 'Children',
          value: _children,
          min: 0,
          max: cabin.sleeps - _adults,
          onChanged: (value) => setState(() => _children = value),
        ),
        ImpaktfullUiTagInputField(
          label: 'Requests for ${cabin.host.firstName}',
          placeholder: 'Firewood, a baby cot, …',
          hint: 'Optional. ${cabin.host.firstName} confirms them by message.',
          value: _requests,
          suggestions: StaysData.requestSuggestions,
          onChanged: (value) => setState(() => _requests = value),
        ),
        _buildNavigation(
          primaryTitle: 'Continue',
          onPrimaryTapped: () => setState(() => _step = _BookingStep.confirm),
        ),
      ],
    );
  }

  Widget _buildConfirm(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final cabin = widget.cabin;
    final guests = _adults + _children;
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        ImpaktfullUiAutoLayout.vertical(
          spacing: 4,
          children: [
            Text(
              '${StaysData.formatRange(_checkIn!, _checkOut!)} · '
              '$guests ${guests == 1 ? 'guest' : 'guests'}',
              style: theme.textStyles.onCard.text.medium
                  .copyWith(fontWeight: FontWeight.w500),
            ),
            Text(
              _requests.isEmpty
                  ? 'No special requests'
                  : 'Requests: ${_requests.join(', ')}',
              style: theme.textStyles.onCardTertiary.text.small,
            ),
          ],
        ),
        const ImpaktfullUiDivider(),
        _PriceRow(
          title: '${StaysData.formatPrice(cabin.pricePerNight)} × $_nights '
              '${_nights == 1 ? 'night' : 'nights'}',
          amount: _nightsPrice,
        ),
        const _PriceRow(
          title: 'Cleaning',
          amount: StaysBookingCard.cleaningFee,
        ),
        _PriceRow(
          title: 'Service fee',
          amount: _serviceFee,
        ),
        const ImpaktfullUiDivider(),
        _PriceRow(
          title: 'Total',
          amount: _total,
          isTotal: true,
        ),
        _buildNavigation(
          primaryTitle: 'Reserve · ${StaysData.formatPrice(_total)}',
          onPrimaryTapped: null,
          onPrimaryAsyncTapped: _onReserveTapped,
        ),
        Text(
          'You will not be charged until ${cabin.host.firstName} accepts. '
          'Free cancellation until 7 days before check-in.',
          textAlign: TextAlign.center,
          style: theme.textStyles.onCardTertiary.text.extraSmall,
        ),
      ],
    );
  }

  Widget _buildNavigation({
    required String primaryTitle,
    required VoidCallback? onPrimaryTapped,
    AsyncCallback? onPrimaryAsyncTapped,
  }) {
    return ImpaktfullUiAutoLayout.horizontal(
      spacing: 8,
      children: [
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.secondaryGrey,
          title: 'Back',
          onTap: () => setState(
            () => _step = _BookingStep.values[_step.index - 1],
          ),
        ),
        Expanded(
          child: ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.primary,
            title: primaryTitle,
            fullWidth: true,
            onTap: onPrimaryTapped,
            onAsyncTap: onPrimaryAsyncTapped,
          ),
        ),
      ],
    );
  }

  void _onDatesContinueTapped() {
    if (_checkIn == null || _checkOut == null || _nights < 1) {
      setState(() => _datesError = 'Pick a check-out date after check-in');
      return;
    }
    setState(() => _step = _BookingStep.guests);
  }

  Future<void> _onReserveTapped() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    final cabin = widget.cabin;
    ImpaktfullUiNotification.show(
      context: context,
      title: 'Request sent to ${cabin.host.firstName}',
      subtitle: '${cabin.name}, ${StaysData.formatRange(_checkIn!, _checkOut!)}'
          '. You will hear back within a day.',
    );
    widget.onReserved(
      StaysTrip(
        cabin: cabin,
        checkIn: _checkIn!,
        checkOut: _checkOut!,
        guests: _adults + _children,
        reference: 'HP-5${cabin.seed}${_nights}06',
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String title;
  final int amount;
  final bool isTotal;

  const _PriceRow({
    required this.title,
    required this.amount,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final style = isTotal
        ? theme.textStyles.onCard.text.medium
            .copyWith(fontWeight: FontWeight.w600)
        : theme.textStyles.onCardSecondary.text.small;
    return ImpaktfullUiAutoLayout.horizontal(
      spacing: 8,
      children: [
        Expanded(child: Text(title, style: style)),
        Text(
          StaysData.formatPrice(amount),
          style: style.copyWith(
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}
