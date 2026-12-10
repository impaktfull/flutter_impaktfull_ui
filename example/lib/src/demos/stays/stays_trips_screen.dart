import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_data.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

enum _TripsTab { upcoming, past }

/// The trips of the guest: the ones ahead, and the ones to review.
class StaysTripsScreen extends StatefulWidget {
  final bool isWide;
  final List<StaysTrip> trips;
  final DateTime today;
  final void Function(StaysTrip trip, double rating) onTripRated;
  final ValueChanged<StaysTrip> onMessageHostTapped;
  final VoidCallback onExploreTapped;

  const StaysTripsScreen({
    required this.isWide,
    required this.trips,
    required this.today,
    required this.onTripRated,
    required this.onMessageHostTapped,
    required this.onExploreTapped,
    super.key,
  });

  @override
  State<StaysTripsScreen> createState() => _StaysTripsScreenState();
}

class _StaysTripsScreenState extends State<StaysTripsScreen> {
  var _tab = _TripsTab.upcoming;

  @override
  Widget build(BuildContext context) {
    final upcoming = [
      for (final trip in widget.trips)
        if (!trip.checkOut.isBefore(widget.today)) trip,
    ]..sort((a, b) => a.checkIn.compareTo(b.checkIn));
    final past = [
      for (final trip in widget.trips)
        if (trip.checkOut.isBefore(widget.today)) trip,
    ]..sort((a, b) => b.checkIn.compareTo(a.checkIn));
    final trips = _tab == _TripsTab.upcoming ? upcoming : past;
    return ImpaktfullUiListView(
      padding: EdgeInsets.all(widget.isWide ? 32 : 16),
      spacing: widget.isWide ? 24 : 16,
      children: [
        StaysPageHeader(
          title: 'Trips',
          subtitle: upcoming.isEmpty
              ? 'Nothing booked yet'
              : 'Your next stay starts '
                  '${_relativeDays(upcoming.first.checkIn)}',
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: ImpaktfullUiSegmentedControl<_TripsTab>(
            value: _tab,
            items: _TripsTab.values,
            titleBuilder: (context, tab) => switch (tab) {
              _TripsTab.upcoming => 'Upcoming (${upcoming.length})',
              _TripsTab.past => 'Past (${past.length})',
            },
            onChanged: (tab) => setState(() => _tab = tab),
          ),
        ),
        if (trips.isEmpty) ...[
          ImpaktfullUiPlaceholder(
            asset: ImpaktfullUiAsset.icon(PhosphorIcons.suitcase),
            title: _tab == _TripsTab.upcoming
                ? 'No trips planned'
                : 'No past trips yet',
            subtitle: 'Cabins by the water are waiting. Your bookings show '
                'up here, with everything you need on the day.',
            actions: [
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.primary,
                title: 'Explore cabins',
                onTap: widget.onExploreTapped,
              ),
            ],
          ),
        ],
        for (final trip in trips) ...[
          if (_tab == _TripsTab.upcoming) ...[
            _UpcomingTripCard(
              key: ValueKey('upcoming-${trip.reference}'),
              trip: trip,
              when: _relativeDays(trip.checkIn),
              isWide: widget.isWide,
              onMessageHostTapped: () => widget.onMessageHostTapped(trip),
            ),
          ] else ...[
            _PastTripCard(
              key: ValueKey('past-${trip.reference}'),
              trip: trip,
              isWide: widget.isWide,
              onRated: (rating) => widget.onTripRated(trip, rating),
            ),
          ],
        ],
      ],
    );
  }

  String _relativeDays(DateTime date) {
    final days = date.difference(widget.today).inDays;
    if (days <= 0) return 'today';
    if (days == 1) return 'tomorrow';
    return 'in $days days';
  }
}

class _TripHeader extends StatelessWidget {
  final StaysTrip trip;
  final bool isWide;
  final Widget? trailing;

  const _TripHeader({
    required this.trip,
    required this.isWide,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final size = isWide ? const Size(144, 104) : const Size(88, 72);
    return ImpaktfullUiAutoLayout.horizontal(
      spacing: 16,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox.fromSize(
          size: size,
          child: StaysCabinArtwork(
            cabin: trip.cabin,
            showBadge: false,
            borderRadius: theme.dimens.borderRadius,
          ),
        ),
        Expanded(
          child: ImpaktfullUiAutoLayout.vertical(
            spacing: 4,
            children: [
              Text(
                trip.cabin.name,
                style: theme.textStyles.onCard.text.medium
                    .copyWith(fontWeight: FontWeight.w500),
              ),
              Text(
                trip.cabin.location,
                style: theme.textStyles.onCardTertiary.text.small,
              ),
              Text(
                '${StaysData.formatRange(trip.checkIn, trip.checkOut)} · '
                '${trip.nights} nights · ${trip.guests} guests',
                style: theme.textStyles.onCardSecondary.text.small,
              ),
            ],
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

class _UpcomingTripCard extends StatelessWidget {
  final StaysTrip trip;
  final String when;
  final bool isWide;
  final VoidCallback onMessageHostTapped;

  const _UpcomingTripCard({
    required this.trip,
    required this.when,
    required this.isWide,
    required this.onMessageHostTapped,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final host = trip.cabin.host;
    final badge = ImpaktfullUiBadge(
      type: ImpaktfullUiBadgeType.neutral,
      title: when[0].toUpperCase() + when.substring(1),
    );
    final message = ImpaktfullUiButton(
      type: ImpaktfullUiButtonType.secondaryGrey,
      size: ImpaktfullUiButtonSize.small,
      title: isWide ? 'Message ${host.firstName}' : 'Message',
      leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.chatCircle),
      onTap: onMessageHostTapped,
    );
    final directions = ImpaktfullUiButton(
      type: ImpaktfullUiButtonType.secondaryGrey,
      size: ImpaktfullUiButtonSize.small,
      title: 'Directions',
      leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.mapPin),
      onTap: () => ImpaktfullUiNotification.show(
        context: context,
        title: 'Directions to ${trip.cabin.name}',
        subtitle: 'Sent to your phone, with the last '
            'kilometres that maps do not know.',
        type: ImpaktfullUiNotificationType.info,
      ),
    );
    return ImpaktfullUiCard(
      padding: const EdgeInsets.all(16),
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 16,
        children: [
          _TripHeader(
            trip: trip,
            isWide: isWide,
            trailing: isWide ? badge : null,
          ),
          const ImpaktfullUiDivider(),
          ImpaktfullUiWrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              if (!isWide) badge,
              if (isWide) ...[
                ImpaktfullUiButtonGroup(
                  children: [message, directions],
                ),
              ] else ...[
                ImpaktfullUiAutoLayout.horizontal(
                  spacing: 8,
                  children: [
                    Expanded(child: message),
                    Expanded(child: directions),
                  ],
                ),
              ],
              Text(
                'Booking ${trip.reference}',
                style: theme.textStyles.onCardTertiary.text.small.copyWith(
                  fontFamily: 'GeistMono',
                  height: 2.2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PastTripCard extends StatefulWidget {
  final StaysTrip trip;
  final bool isWide;
  final ValueChanged<double> onRated;

  const _PastTripCard({
    required this.trip,
    required this.isWide,
    required this.onRated,
    super.key,
  });

  @override
  State<_PastTripCard> createState() => _PastTripCardState();
}

class _PastTripCardState extends State<_PastTripCard> {
  var _rating = 0.0;
  var _review = '';
  String? _error;

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final trip = widget.trip;
    final rating = trip.rating;
    return ImpaktfullUiCard(
      padding: const EdgeInsets.all(16),
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 16,
        children: [
          _TripHeader(trip: trip, isWide: widget.isWide),
          const ImpaktfullUiDivider(),
          if (rating != null) ...[
            ImpaktfullUiAutoLayout.horizontal(
              spacing: 12,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Your rating',
                  style: theme.textStyles.onCardTertiary.text.small,
                ),
                ImpaktfullUiRating(
                  value: rating,
                  onChanged: null,
                  size: ImpaktfullUiRatingSize.small,
                  semanticLabel: 'Your rating',
                ),
              ],
            ),
          ] else ...[
            ImpaktfullUiAutoLayout.vertical(
              spacing: 4,
              children: [
                Text(
                  'How was your stay at ${trip.cabin.name}?',
                  style: theme.textStyles.onCard.text.medium
                      .copyWith(fontWeight: FontWeight.w500),
                ),
                Text(
                  'Your review helps ${trip.cabin.host.firstName} and the '
                  'next guests.',
                  style: theme.textStyles.onCardTertiary.text.small,
                ),
              ],
            ),
            ImpaktfullUiRating(
              value: _rating,
              size: ImpaktfullUiRatingSize.large,
              semanticLabel: 'Rate ${trip.cabin.name}',
              onChanged: (value) => setState(() {
                _rating = value;
                _error = null;
              }),
            ),
            ImpaktfullUiInputField(
              label: 'Review',
              placeholder: 'What made the stay special?',
              value: _review,
              multiline: true,
              maxLines: 4,
              error: _error,
              onChanged: (value) => setState(() => _review = value),
            ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.primary,
                title: 'Post review',
                onTap: _onPostTapped,
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _onPostTapped() {
    if (_rating == 0) {
      setState(() => _error = 'Pick a number of stars first');
      return;
    }
    ImpaktfullUiNotification.show(
      context: context,
      title: 'Thank you for your review',
      subtitle: '${widget.trip.cabin.host.firstName} will love to read it.',
    );
    widget.onRated(_rating);
  }
}
