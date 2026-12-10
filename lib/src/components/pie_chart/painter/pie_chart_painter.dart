import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:impaktfull_ui/src/components/pie_chart/pie_chart_style.dart';
import 'package:impaktfull_ui/src/components/pie_chart/model/pie_chart_geometry.dart';

class PieChartPainter extends CustomPainter {
  final PieChartGeometry geometry;
  final List<Color> segmentColors;
  final List<String> arcSemanticsLabels;
  final int? highlightedSegment;
  final double progress;
  final ImpaktfullUiPieChartTheme theme;

  PieChartPainter({
    required this.geometry,
    required this.segmentColors,
    required this.arcSemanticsLabels,
    required this.highlightedSegment,
    required this.progress,
    required this.theme,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final colors = theme.colors;
    if (colors.background.a > 0) {
      canvas.drawRect(Offset.zero & size, Paint()..color = colors.background);
    }

    if (geometry.arcs.isEmpty) {
      final empty = Path()
        ..addOval(Rect.fromCircle(
          center: geometry.center,
          radius: geometry.outerRadius,
        ));
      if (geometry.innerRadius > 0) {
        empty
          ..addOval(Rect.fromCircle(
            center: geometry.center,
            radius: geometry.innerRadius,
          ))
          ..fillType = PathFillType.evenOdd;
      }
      canvas.drawPath(empty, Paint()..color = colors.emptyTrack);
      return;
    }

    final paint = Paint()..isAntiAlias = true;
    for (final arc in geometry.arcs) {
      var color = segmentColors[arc.segmentIndex];
      final isHighlighted = highlightedSegment == arc.segmentIndex;
      if (highlightedSegment != null && !isHighlighted) {
        color = color.withValues(alpha: color.a * theme.dimens.fadedOpacity);
      }
      paint.color = color;
      var path = geometry.pathOf(arc, progress: progress);
      if (isHighlighted) path = path.shift(geometry.highlightShift(arc));
      canvas.drawPath(path, paint);
    }
  }

  @override
  SemanticsBuilderCallback get semanticsBuilder => (size) => [
        for (final (index, arc) in geometry.arcs.indexed)
          CustomPainterSemantics(
            key: ValueKey('segment-${arc.segmentIndex}'),
            rect: geometry.boundsOf(arc),
            properties: SemanticsProperties(
              label: arcSemanticsLabels[index],
              textDirection: geometry.textDirection,
              sortKey: OrdinalSortKey(index.toDouble()),
            ),
          ),
      ];

  @override
  bool shouldRepaint(covariant PieChartPainter oldDelegate) =>
      oldDelegate.geometry != geometry ||
      !listEquals(oldDelegate.segmentColors, segmentColors) ||
      oldDelegate.highlightedSegment != highlightedSegment ||
      oldDelegate.progress != progress ||
      oldDelegate.theme != theme;

  @override
  bool shouldRebuildSemantics(covariant PieChartPainter oldDelegate) =>
      oldDelegate.geometry != geometry ||
      !listEquals(oldDelegate.arcSemanticsLabels, arcSemanticsLabels);
}
