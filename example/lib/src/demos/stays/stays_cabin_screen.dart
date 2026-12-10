import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_booking_card.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_data.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// One cabin: what it is, what guests say about it, and booking it.
class StaysCabinScreen extends StatefulWidget {
  final StaysCabin cabin;
  final bool isWide;
  final VoidCallback onBackTapped;
  final VoidCallback onMessageHostTapped;
  final ValueChanged<StaysTrip> onReserved;

  const StaysCabinScreen({
    required this.cabin,
    required this.isWide,
    required this.onBackTapped,
    required this.onMessageHostTapped,
    required this.onReserved,
    super.key,
  });

  @override
  State<StaysCabinScreen> createState() => _StaysCabinScreenState();
}

class _StaysCabinScreenState extends State<StaysCabinScreen> {
  var _isSaved = false;

  @override
  Widget build(BuildContext context) {
    final cabin = widget.cabin;
    final booking = StaysBookingCard(
      cabin: cabin,
      onReserved: widget.onReserved,
    );
    final details = [
      ImpaktfullUiBreadcrumbs(
        items: [
          ImpaktfullUiBreadcrumbItem(
            title: 'Explore',
            onTap: widget.onBackTapped,
          ),
          ImpaktfullUiBreadcrumbItem(
            title: cabin.country,
            onTap: widget.onBackTapped,
          ),
          ImpaktfullUiBreadcrumbItem(title: cabin.name),
        ],
      ),
      _buildHeader(context),
      AspectRatio(
        aspectRatio: widget.isWide ? 16 / 8 : 4 / 3,
        child: StaysCabinArtwork(cabin: cabin),
      ),
      _StaysHostRow(
        cabin: cabin,
        onMessageHostTapped: widget.onMessageHostTapped,
      ),
      const ImpaktfullUiDivider(),
      StaysSection(
        title: 'About this cabin',
        child: Text(
          cabin.summary,
          style: ImpaktfullUiTheme.of(context).textStyles.onCanvas.text.medium,
        ),
      ),
      StaysSection(
        title: 'What this place offers',
        child: ImpaktfullUiWrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final amenity in cabin.amenities) ...[
              ImpaktfullUiBadge(
                type: ImpaktfullUiBadgeType.neutral,
                size: ImpaktfullUiBadgeSize.medium,
                title: amenity,
              ),
            ],
          ],
        ),
      ),
      _StaysReviews(cabin: cabin),
    ];
    if (!widget.isWide) {
      return ImpaktfullUiListView(
        padding: const EdgeInsets.all(16),
        spacing: 20,
        children: [...details, booking],
      );
    }
    return ImpaktfullUiAutoLayout.horizontal(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ImpaktfullUiListView(
            padding: const EdgeInsets.fromLTRB(32, 32, 24, 32),
            spacing: 24,
            children: details,
          ),
        ),
        SizedBox(
          width: 360,
          child: ImpaktfullUiListView(
            padding: const EdgeInsets.fromLTRB(0, 32, 32, 32),
            children: [booking],
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final cabin = widget.cabin;
    return ImpaktfullUiAutoLayout.horizontal(
      spacing: 16,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: ImpaktfullUiAutoLayout.vertical(
            spacing: 6,
            children: [
              Semantics(
                header: true,
                child: Text(
                  cabin.name,
                  style: theme.textStyles.onCanvas.display.small,
                ),
              ),
              ImpaktfullUiWrap(
                spacing: 12,
                runSpacing: 4,
                children: [
                  StaysRatingLabel(
                    rating: cabin.rating,
                    reviewCount: cabin.reviewCount,
                  ),
                  Text(
                    cabin.location,
                    style: theme.textStyles.onCanvasTertiary.text.small,
                  ),
                  Text(
                    '${cabin.sleeps} guests · ${cabin.bedrooms} '
                    '${cabin.bedrooms == 1 ? 'bedroom' : 'bedrooms'}',
                    style: theme.textStyles.onCanvasTertiary.text.small,
                  ),
                ],
              ),
            ],
          ),
        ),
        ImpaktfullUiButtonGroup(
          children: [
            ImpaktfullUiIconButton(
              asset: ImpaktfullUiAsset.icon(PhosphorIcons.shareNetwork),
              tooltip: 'Share',
              onTap: () => ImpaktfullUiNotification.show(
                context: context,
                title: 'Link copied',
                subtitle: 'harborandpine.com/cabins/${cabin.id}',
              ),
            ),
            ImpaktfullUiIconButton(
              asset: ImpaktfullUiAsset.icon(
                _isSaved ? PhosphorIcons.heartFill : PhosphorIcons.heart,
              ),
              tooltip: _isSaved ? 'Remove from saved' : 'Save',
              onTap: () => setState(() => _isSaved = !_isSaved),
            ),
          ],
        ),
      ],
    );
  }
}

class _StaysHostRow extends StatelessWidget {
  final StaysCabin cabin;
  final VoidCallback onMessageHostTapped;

  const _StaysHostRow({
    required this.cabin,
    required this.onMessageHostTapped,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final host = cabin.host;
    return ImpaktfullUiAutoLayout.horizontal(
      spacing: 12,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        StaysInitialsAvatar(name: host.name, initials: host.initials),
        Expanded(
          child: ImpaktfullUiAutoLayout.vertical(
            spacing: 2,
            children: [
              Text(
                'Hosted by ${host.name}',
                style: theme.textStyles.onCanvas.text.medium
                    .copyWith(fontWeight: FontWeight.w500),
              ),
              Text(
                host.replyTime,
                style: theme.textStyles.onCanvasTertiary.text.small,
              ),
            ],
          ),
        ),
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.secondaryGrey,
          size: ImpaktfullUiButtonSize.small,
          title: 'Message',
          leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.chatCircle),
          onTap: onMessageHostTapped,
        ),
      ],
    );
  }
}

class _StaysReviews extends StatelessWidget {
  final StaysCabin cabin;

  const _StaysReviews({required this.cabin});

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final summary = ImpaktfullUiAutoLayout.vertical(
      spacing: 8,
      children: [
        Text(
          StaysData.formatRating(cabin.rating),
          style: theme.textStyles.onCanvas.display.large,
        ),
        // A fractional average: 4.92 fills 92 % of the fifth star.
        ImpaktfullUiRating(
          value: cabin.rating,
          onChanged: null,
          size: ImpaktfullUiRatingSize.small,
          semanticLabel: 'Average rating',
        ),
        Text(
          '${cabin.reviewCount} reviews',
          style: theme.textStyles.onCanvasTertiary.text.small,
        ),
      ],
    );
    final distribution = ImpaktfullUiAutoLayout.vertical(
      spacing: 6,
      children: [
        for (var i = 0; i < StaysData.ratingDistribution.length; i++) ...[
          ImpaktfullUiAutoLayout.horizontal(
            spacing: 12,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 12,
                child: Text(
                  '${5 - i}',
                  style: theme.textStyles.onCanvasTertiary.text.small,
                ),
              ),
              Expanded(
                child: ImpaktfullUiProgressIndicator(
                  value: StaysData.ratingDistribution[i],
                  animate: false,
                  semanticLabel: '${5 - i} stars: '
                      '${(StaysData.ratingDistribution[i] * 100).round()}%',
                ),
              ),
            ],
          ),
        ],
      ],
    );
    return StaysSection(
      title: 'What guests say',
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 16,
        children: [
          ImpaktfullUiCard(
            padding: const EdgeInsets.all(20),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 360) {
                  return ImpaktfullUiAutoLayout.vertical(
                    spacing: 16,
                    children: [summary, distribution],
                  );
                }
                return ImpaktfullUiAutoLayout.horizontal(
                  spacing: 32,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [summary, Expanded(child: distribution)],
                );
              },
            ),
          ),
          for (final review in StaysData.reviews) ...[
            ImpaktfullUiAutoLayout.vertical(
              spacing: 6,
              children: [
                ImpaktfullUiAutoLayout.horizontal(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      review.author,
                      style: theme.textStyles.onCanvas.text.small
                          .copyWith(fontWeight: FontWeight.w500),
                    ),
                    Text(
                      review.date,
                      style: theme.textStyles.onCanvasTertiary.text.small,
                    ),
                    const Spacer(),
                    ImpaktfullUiRating(
                      value: review.rating,
                      onChanged: null,
                      size: ImpaktfullUiRatingSize.small,
                      semanticLabel: 'Rating of ${review.author}',
                    ),
                  ],
                ),
                Text(
                  review.text,
                  style: theme.textStyles.onCanvasSecondary.text.small,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
