import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/components/pie_chart/model/pie_chart_segment.dart';

/// One drawn segment of a pie chart. Angles are clockwise from the top in a
/// left-to-right layout, and counterclockwise in a right-to-left one.
class PieChartArc {
  final int segmentIndex;
  final double value;

  /// The part of the total, between 0 and 1.
  final double fraction;
  final double startAngle;
  final double sweepAngle;

  const PieChartArc({
    required this.segmentIndex,
    required this.value,
    required this.fraction,
    required this.startAngle,
    required this.sweepAngle,
  });

  double get endAngle => startAngle + sweepAngle;

  double get middleAngle => startAngle + sweepAngle / 2;
}

/// Where everything of a pie chart goes, for a given size.
class PieChartGeometry {
  final Offset center;
  final double outerRadius;
  final double innerRadius;
  final double highlightOffset;
  final double segmentSpacing;
  final List<PieChartArc> arcs;
  final TextDirection textDirection;

  const PieChartGeometry._({
    required this.center,
    required this.outerRadius,
    required this.innerRadius,
    required this.highlightOffset,
    required this.segmentSpacing,
    required this.arcs,
    required this.textDirection,
  });

  factory PieChartGeometry.compute({
    required Size size,
    required List<ImpaktfullUiPieChartSegment> segments,
    required double holeRatio,
    required double highlightOffset,
    required double segmentSpacing,
    required TextDirection textDirection,
  }) {
    final outerRadius = math.max(
      0.0,
      math.min(size.width, size.height) / 2 - highlightOffset,
    );
    final total = segments.fold<double>(
        0, (total, segment) => total + math.max(0, segment.value));
    final arcs = <PieChartArc>[];
    if (total > 0) {
      var angle = 0.0;
      for (final (index, segment) in segments.indexed) {
        if (segment.value <= 0) continue;
        final fraction = segment.value / total;
        final sweep = fraction * math.pi * 2;
        arcs.add(PieChartArc(
          segmentIndex: index,
          value: segment.value,
          fraction: fraction,
          startAngle: angle,
          sweepAngle: sweep,
        ));
        angle += sweep;
      }
    }
    return PieChartGeometry._(
      center: size.center(Offset.zero),
      outerRadius: outerRadius,
      innerRadius: outerRadius * holeRatio.clamp(0.0, 0.95),
      highlightOffset: highlightOffset,
      // One segment is a full circle, without a gap.
      segmentSpacing: arcs.length > 1 ? segmentSpacing : 0,
      arcs: arcs,
      textDirection: textDirection,
    );
  }

  double get _direction => textDirection == TextDirection.rtl ? -1 : 1;

  /// The angle of the canvas for [angle] of an arc.
  double _canvasAngle(double angle) => -math.pi / 2 + _direction * angle;

  /// The point at [angle] and [radius] from the center.
  Offset pointAt(double angle, double radius) {
    final canvasAngle = _canvasAngle(angle);
    return center +
        Offset(math.cos(canvasAngle) * radius, math.sin(canvasAngle) * radius);
  }

  /// How far [arc] moves out when it is highlighted.
  Offset highlightShift(PieChartArc arc) =>
      pointAt(arc.middleAngle, highlightOffset) - center;

  /// The path of [arc], with its sweep scaled by [progress] (0 to 1).
  Path pathOf(PieChartArc arc, {double progress = 1}) {
    final start = arc.startAngle * progress;
    final sweep = arc.sweepAngle * progress;
    final path = Path();
    if (sweep <= 0 || outerRadius <= 0) return path;
    final outerRect = Rect.fromCircle(center: center, radius: outerRadius);
    final innerRect = Rect.fromCircle(center: center, radius: innerRadius);
    if (sweep >= math.pi * 2 - 0.0001) {
      path.addOval(outerRect);
      if (innerRadius > 0) {
        path
          ..addOval(innerRect)
          ..fillType = PathFillType.evenOdd;
      }
      return path;
    }

    final halfGap = segmentSpacing / 2;
    final outerInset = math.asin(math.min(1.0, halfGap / outerRadius));
    final outerSweep = sweep - outerInset * 2;
    if (outerSweep <= 0) return path;
    path.arcTo(
      outerRect,
      _canvasAngle(start + outerInset),
      _direction * outerSweep,
      true,
    );

    final innerInset = innerRadius > 0
        ? math.asin(math.min(1.0, halfGap / innerRadius))
        : double.infinity;
    final innerSweep = sweep - innerInset * 2;
    if (innerRadius > halfGap && innerSweep > 0) {
      path
        ..lineTo(
          pointAt(start + sweep - innerInset, innerRadius).dx,
          pointAt(start + sweep - innerInset, innerRadius).dy,
        )
        ..arcTo(
          innerRect,
          _canvasAngle(start + sweep - innerInset),
          -_direction * innerSweep,
          false,
        );
    } else {
      // The corner where the two edges, each half a gap from the middle of the
      // gap, meet.
      final distance = math.min(
        outerRadius / 2,
        math.max(innerRadius, halfGap / math.sin(sweep / 2)),
      );
      final corner = pointAt(start + sweep / 2, distance);
      path.lineTo(corner.dx, corner.dy);
    }
    path.close();
    return path;
  }

  /// The arc at [position], or null.
  PieChartArc? arcAt(Offset position) {
    final delta = position - center;
    final distance = delta.distance;
    if (distance < innerRadius || distance > outerRadius + highlightOffset) {
      return null;
    }
    final canvasAngle = math.atan2(delta.dy, delta.dx);
    final angle = ((canvasAngle + math.pi / 2) * _direction) % (math.pi * 2);
    for (final arc in arcs) {
      if (angle >= arc.startAngle && angle < arc.endAngle) return arc;
    }
    return null;
  }

  /// The smallest rect around [arc].
  Rect boundsOf(PieChartArc arc) {
    final points = <Offset>[];
    const steps = 12;
    for (var i = 0; i <= steps; i++) {
      final angle = arc.startAngle + arc.sweepAngle * i / steps;
      points
        ..add(pointAt(angle, outerRadius))
        ..add(pointAt(angle, innerRadius));
    }
    var rect = Rect.fromPoints(points.first, points.first);
    for (final point in points) {
      rect = rect.expandToInclude(Rect.fromPoints(point, point));
    }
    return rect;
  }
}
