import 'dart:math';

import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_data.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The "photo" of a cabin: a quiet landscape of hills over water, drawn in
/// the neutral colours of the theme so it suits light, dark and every
/// preset. The demo does not depend on images that load from the network.
class StaysCabinArtwork extends StatelessWidget {
  final StaysCabin cabin;
  final BorderRadiusGeometry? borderRadius;
  final bool showBadge;

  const StaysCabinArtwork({
    required this.cabin,
    this.borderRadius,
    this.showBadge = true,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final radius = borderRadius ?? theme.dimens.borderRadiusLarge;
    return Semantics(
      image: true,
      label: 'Photo of ${cabin.name}',
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(
              painter: _LandscapePainter(
                seed: cabin.seed,
                sky: theme.colors.card2,
                ink: theme.colors.text,
              ),
            ),
            Center(
              child: ImpaktfullUiAssetWidget(
                asset: cabin.setting.icon,
                color: theme.colors.text.withValues(alpha: 0.28),
                size: 32,
              ),
            ),
            if (showBadge && cabin.isGuestFavourite) ...[
              PositionedDirectional(
                top: 12,
                start: 12,
                child: ImpaktfullUiContainer(
                  color: theme.colors.card,
                  borderRadius: theme.dimens.borderRadiusCircle,
                  border: Border.all(color: theme.colors.border),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  child: Text(
                    'Guest favourite',
                    style: theme.textStyles.onCard.text.extraSmall
                        .copyWith(fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _LandscapePainter extends CustomPainter {
  final int seed;
  final Color sky;
  final Color ink;

  const _LandscapePainter({
    required this.seed,
    required this.sky,
    required this.ink,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random(seed);
    canvas.drawRect(Offset.zero & size, Paint()..color = sky);
    final waterLine = size.height * (0.62 + random.nextDouble() * 0.08);
    // Three ridges, the furthest the lightest.
    for (var layer = 0; layer < 3; layer++) {
      final base = waterLine - size.height * (0.28 - layer * 0.08);
      final path = Path()..moveTo(0, waterLine);
      final peaks = 3 + random.nextInt(3);
      path.lineTo(0, base + random.nextDouble() * size.height * 0.1);
      for (var i = 1; i <= peaks; i++) {
        final x = size.width * i / peaks;
        final y = base + (random.nextDouble() - 0.5) * size.height * 0.22;
        final controlX = x - size.width / peaks / 2;
        final controlY = y - size.height * 0.08 * random.nextDouble();
        path.quadraticBezierTo(controlX, controlY, x, y);
      }
      path
        ..lineTo(size.width, waterLine)
        ..close();
      canvas.drawPath(
        path,
        Paint()..color = ink.withValues(alpha: 0.05 + layer * 0.04),
      );
    }
    // The water, with a few strokes of light on it.
    canvas.drawRect(
      Rect.fromLTRB(0, waterLine, size.width, size.height),
      Paint()..color = ink.withValues(alpha: 0.07),
    );
    final stroke = Paint()
      ..color = sky.withValues(alpha: 0.7)
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 5; i++) {
      final y = waterLine + (size.height - waterLine) * (0.2 + i * 0.15);
      final x = size.width * random.nextDouble() * 0.7;
      final width = size.width * (0.08 + random.nextDouble() * 0.18);
      canvas.drawLine(Offset(x, y), Offset(x + width, y), stroke);
    }
  }

  @override
  bool shouldRepaint(_LandscapePainter oldDelegate) =>
      seed != oldDelegate.seed ||
      sky != oldDelegate.sky ||
      ink != oldDelegate.ink;
}

/// ★ 4.92 (148): the average with two decimals and the number of reviews.
class StaysRatingLabel extends StatelessWidget {
  final double rating;
  final int? reviewCount;

  const StaysRatingLabel({
    required this.rating,
    this.reviewCount,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final count = reviewCount;
    return Semantics(
      label: count == null
          ? 'Rated ${StaysData.formatRating(rating)} out of 5'
          : 'Rated ${StaysData.formatRating(rating)} out of 5, '
              '$count reviews',
      child: ExcludeSemantics(
        child: ImpaktfullUiAutoLayout.horizontal(
          spacing: 4,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ImpaktfullUiAssetWidget(
              asset: ImpaktfullUiAsset.icon(PhosphorIcons.starFill),
              color: theme.colors.text,
              size: 14,
            ),
            Text(
              StaysData.formatRating(rating),
              style: theme.textStyles.onCard.text.small
                  .copyWith(fontWeight: FontWeight.w500),
            ),
            if (count != null) ...[
              Text(
                '($count)',
                style: theme.textStyles.onCardTertiary.text.small,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A cabin in the results of Explore.
class StaysCabinCard extends StatelessWidget {
  final StaysCabin cabin;
  final VoidCallback onTap;

  const StaysCabinCard({
    required this.cabin,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiCard(
      onTap: onTap,
      padding: const EdgeInsets.all(8),
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 12,
        children: [
          AspectRatio(
            aspectRatio: 4 / 3,
            child: StaysCabinArtwork(
              cabin: cabin,
              borderRadius: theme.dimens.borderRadius,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
            child: ImpaktfullUiAutoLayout.vertical(
              spacing: 4,
              children: [
                ImpaktfullUiAutoLayout.horizontal(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        cabin.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textStyles.onCard.text.medium
                            .copyWith(fontWeight: FontWeight.w500),
                      ),
                    ),
                    StaysRatingLabel(rating: cabin.rating),
                  ],
                ),
                Text(
                  '${cabin.location} · sleeps ${cabin.sleeps}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textStyles.onCardTertiary.text.small,
                ),
                const SizedBox(height: 4),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: StaysData.formatPrice(cabin.pricePerNight),
                        style: theme.textStyles.onCard.text.small
                            .copyWith(fontWeight: FontWeight.w600),
                      ),
                      TextSpan(
                        text: ' night',
                        style: theme.textStyles.onCardTertiary.text.small,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The title of a section of the demo: an eyebrow, a heading and one line
/// of muted text.
class StaysPageHeader extends StatelessWidget {
  final String? overline;
  final String title;
  final String? subtitle;

  const StaysPageHeader({
    required this.title,
    this.overline,
    this.subtitle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 6,
      children: [
        if (overline != null) ...[
          Text(
            overline!.toUpperCase(),
            style: theme.textStyles.onCanvasTertiary.text.extraSmall.copyWith(
              fontFamily: 'GeistMono',
              letterSpacing: 0.6,
            ),
          ),
        ],
        Semantics(
          header: true,
          child: Text(title, style: theme.textStyles.onCanvas.display.small),
        ),
        if (subtitle != null) ...[
          Text(
            subtitle!,
            style: theme.textStyles.onCanvasTertiary.text.small,
          ),
        ],
      ],
    );
  }
}

/// A small titled block of a detail screen.
class StaysSection extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;

  const StaysSection({
    required this.title,
    required this.child,
    this.subtitle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        ImpaktfullUiSectionTitle(
          title: title,
          subtitle: subtitle,
          margin: EdgeInsets.zero,
        ),
        child,
      ],
    );
  }
}

/// The initials of a person in a circle: the avatar of a host or a guest
/// without a photo.
class StaysInitialsAvatar extends StatelessWidget {
  final String name;
  final String initials;
  final double size;

  const StaysInitialsAvatar({
    required this.name,
    required this.initials,
    this.size = 40,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return Semantics(
      label: name,
      child: ExcludeSemantics(
        child: ImpaktfullUiContainer(
          width: size,
          height: size,
          color: theme.colors.card2,
          borderRadius: theme.dimens.borderRadiusCircle,
          child: Center(
            child: Text(
              initials,
              style: theme.textStyles.onCard.text.extraSmall
                  .copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }
}
