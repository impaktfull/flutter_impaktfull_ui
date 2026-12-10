import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/focus_feedback/focus_feedback.dart';
import 'package:impaktfull_ui/src/components/pie_chart/model/pie_chart_geometry.dart';
import 'package:impaktfull_ui/src/components/pie_chart/model/pie_chart_segment.dart';
import 'package:impaktfull_ui/src/components/pie_chart/model/pie_chart_type.dart';
import 'package:impaktfull_ui/src/components/pie_chart/painter/pie_chart_painter.dart';
import 'package:impaktfull_ui/src/components/pie_chart/pie_chart.localizations.dart';
import 'package:impaktfull_ui/src/components/pie_chart/pie_chart_style.dart';
import 'package:impaktfull_ui/src/util/animation/animation_util.dart';
import 'package:impaktfull_ui/src/util/locale/locale_util.dart';
import 'package:impaktfull_ui/src/widget/chart/chart_legend.dart';
import 'package:impaktfull_ui/src/widget/chart/chart_tooltip.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'model/pie_chart_segment.dart';
export 'model/pie_chart_type.dart';
export 'pie_chart.localizations.dart';
export 'pie_chart_style.dart';

/// A chart of the parts of a whole: every segment is a slice of a circle, or
/// of a ring with [ImpaktfullUiPieChart.donut].
///
/// Hover or tap a segment (or focus the chart and use the arrow keys) to
/// highlight it and show its value in a tooltip. Screen readers announce
/// every segment, e.g. `Photos: 40%`.
class ImpaktfullUiPieChart extends StatefulWidget {
  /// The segments, clockwise from the top (counterclockwise in a
  /// right-to-left layout).
  final List<ImpaktfullUiPieChartSegment> segments;

  final ImpaktfullUiPieChartType type;

  /// The size of the hole of a donut relative to the size of the circle,
  /// between 0 and 1. Defaults to `dimens.holeRatio` of the theme.
  final double? holeRatio;

  /// The text in the middle of a donut, e.g. `64 GB`.
  final String? centerTitle;

  /// The text below [centerTitle], e.g. `of 128 GB used`.
  final String? centerSubtitle;

  /// A widget in the middle of a donut, instead of [centerTitle] and
  /// [centerSubtitle].
  final Widget? center;

  /// Shows a legend with the title and the percentage of every segment below
  /// the chart.
  final bool showLegend;

  /// Formats the value of a segment in the tooltip. Defaults to a short
  /// number in the locale of the app (`1.2K`).
  final String Function(double value)? valueFormatter;

  /// The size of the circle. Defaults to `dimens.size` of the theme.
  final double? size;

  /// What screen readers announce for the chart, e.g. `Storage used per
  /// type`. Defaults to a summary with the amount of segments
  /// (`ImpaktfullUiPieChartLocalizations.summary`).
  final String? semanticLabel;

  final ImpaktfullUiPieChartLocalizations? localizations;
  final ImpaktfullUiPieChartTheme? theme;

  const ImpaktfullUiPieChart({
    required this.segments,
    this.showLegend = true,
    this.valueFormatter,
    this.size,
    this.semanticLabel,
    this.localizations,
    this.theme,
    super.key,
  })  : type = ImpaktfullUiPieChartType.pie,
        holeRatio = null,
        centerTitle = null,
        centerSubtitle = null,
        center = null;

  const ImpaktfullUiPieChart.donut({
    required this.segments,
    this.holeRatio,
    this.centerTitle,
    this.centerSubtitle,
    this.center,
    this.showLegend = true,
    this.valueFormatter,
    this.size,
    this.semanticLabel,
    this.localizations,
    this.theme,
    super.key,
  })  : type = ImpaktfullUiPieChartType.donut,
        assert(
          center == null || (centerTitle == null && centerSubtitle == null),
          'Pass either a center widget or a centerTitle and centerSubtitle',
        );

  @override
  State<ImpaktfullUiPieChart> createState() => _ImpaktfullUiPieChartState();
}

class _ImpaktfullUiPieChartState extends State<ImpaktfullUiPieChart>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entrance;
  int? _highlighted;
  bool _showFocus = false;

  @override
  void initState() {
    super.initState();
    _entrance = AnimationController(vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final componentTheme =
        widget.theme ?? ImpaktfullUiPieChartTheme.of(context);
    _entrance.duration = ImpaktfullUiAnimationUtil.duration(
      context,
      componentTheme.durations.entrance,
    );
    if (_entrance.isDismissed) _entrance.forward();
  }

  @override
  void didUpdateWidget(covariant ImpaktfullUiPieChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    final highlighted = _highlighted;
    if (highlighted != null && highlighted >= widget.segments.length) {
      _highlighted = null;
    }
  }

  @override
  void dispose() {
    _entrance.dispose();
    super.dispose();
  }

  String _formatValue(double value) =>
      widget.valueFormatter?.call(value) ??
      ImpaktfullUiLocaleUtil.formatCompactNumber(context, value);

  String _formatPercentage(double fraction) =>
      ImpaktfullUiLocaleUtil.formatPercentage(context, fraction);

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiOverridableComponentBuilder<ImpaktfullUiPieChart,
        ImpaktfullUiPieChartTheme>(
      component: widget,
      overrideComponentTheme: widget.theme,
      builder: (context, componentTheme) {
        final localizations = widget.localizations ??
            ImpaktfullUiPieChartLocalizations.of(context);
        final dimens = componentTheme.dimens;
        final series = componentTheme.colors.series;
        final segmentColors = [
          for (final (index, segment) in widget.segments.indexed)
            segment.color ?? series[index % series.length],
        ];
        final textDirection = Directionality.of(context);
        final size = widget.size ?? dimens.size;
        final geometry = PieChartGeometry.compute(
          size: Size.square(size),
          segments: widget.segments,
          holeRatio: widget.type == ImpaktfullUiPieChartType.donut
              ? widget.holeRatio ?? dimens.holeRatio
              : 0,
          highlightOffset: dimens.highlightOffset,
          segmentSpacing: dimens.segmentSpacing,
          textDirection: textDirection,
        );
        final fractions = <int, double>{
          for (final arc in geometry.arcs) arc.segmentIndex: arc.fraction,
        };
        final arcLabels = [
          for (final arc in geometry.arcs)
            localizations.segmentLabel(
              widget.segments[arc.segmentIndex].title,
              _formatPercentage(arc.fraction),
              _formatValue(arc.value),
            ),
        ];
        return Semantics(
          container: true,
          explicitChildNodes: true,
          label: widget.semanticLabel ??
              localizations.summary(geometry.arcs.length),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox.square(
                dimension: size,
                child: _buildChart(
                  componentTheme,
                  geometry,
                  segmentColors,
                  arcLabels,
                ),
              ),
              if (widget.showLegend && widget.segments.isNotEmpty) ...[
                SizedBox(height: dimens.legendSpacing),
                // Without a width from the parent (in a Row), the legend
                // wraps at the width of the circle.
                LayoutBuilder(
                  builder: (context, constraints) => ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: constraints.maxWidth.isFinite
                          ? constraints.maxWidth
                          : size,
                    ),
                    child: ChartLegend(
                      alignment: WrapAlignment.center,
                      entries: [
                        for (final (index, segment) in widget.segments.indexed)
                          ChartLegendEntry(
                            color: segmentColors[index],
                            title: segment.title,
                            value: _formatPercentage(fractions[index] ?? 0),
                          ),
                      ],
                      textStyle: componentTheme.textStyles.legend,
                      valueTextStyle: componentTheme.textStyles.legendValue,
                      dotSize: dimens.legendDotSize,
                      dotSpacing: dimens.legendDotSpacing,
                      itemSpacing: dimens.legendItemSpacing,
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildChart(
    ImpaktfullUiPieChartTheme componentTheme,
    PieChartGeometry geometry,
    List<Color> segmentColors,
    List<String> arcLabels,
  ) {
    final highlighted = _highlighted;
    final highlightedArc = highlighted == null
        ? null
        : geometry.arcs
            .where((arc) => arc.segmentIndex == highlighted)
            .firstOrNull;
    final isRtl = geometry.textDirection == TextDirection.rtl;
    final center = _buildCenter(componentTheme);
    return FocusableActionDetector(
      onShowFocusHighlight: (value) => setState(() => _showFocus = value),
      onFocusChange: (hasFocus) {
        if (!hasFocus) _setHighlighted(null);
      },
      shortcuts: const {
        SingleActivator(LogicalKeyboardKey.arrowLeft): _MoveHighlightIntent(-1),
        SingleActivator(LogicalKeyboardKey.arrowRight): _MoveHighlightIntent(1),
        SingleActivator(LogicalKeyboardKey.escape): DismissIntent(),
      },
      actions: {
        _MoveHighlightIntent: CallbackAction<_MoveHighlightIntent>(
          onInvoke: (intent) => _moveHighlight(
            geometry,
            isRtl ? -intent.direction : intent.direction,
          ),
        ),
        DismissIntent: CallbackAction<DismissIntent>(
          onInvoke: (_) => _setHighlighted(null),
        ),
      },
      child: ImpaktfullUiFocusFeedback(
        hasFocus: _showFocus,
        borderRadius: BorderRadius.all(Radius.circular(geometry.outerRadius)),
        child: MouseRegion(
          onHover: (event) => _setHighlighted(
              geometry.arcAt(event.localPosition)?.segmentIndex),
          onExit: (_) => _setHighlighted(null),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: (details) {
              final segment =
                  geometry.arcAt(details.localPosition)?.segmentIndex;
              _setHighlighted(segment == _highlighted ? null : segment);
            },
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: AnimatedBuilder(
                    animation: _entrance,
                    builder: (context, child) => CustomPaint(
                      painter: PieChartPainter(
                        geometry: geometry,
                        segmentColors: segmentColors,
                        arcSemanticsLabels: arcLabels,
                        highlightedSegment: highlighted,
                        progress:
                            Curves.easeOutCubic.transform(_entrance.value),
                        theme: componentTheme,
                      ),
                    ),
                  ),
                ),
                if (center != null && geometry.innerRadius > 0)
                  Positioned.fill(
                    child: Center(
                      child: ConstrainedBox(
                        // The biggest square that fits in the hole.
                        constraints: BoxConstraints(
                          maxWidth: geometry.innerRadius * math.sqrt2,
                          maxHeight: geometry.innerRadius * math.sqrt2,
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: center,
                        ),
                      ),
                    ),
                  ),
                if (highlightedArc != null)
                  Positioned.fill(
                    child: CustomSingleChildLayout(
                      delegate: ChartTooltipPositionDelegate(
                        anchor: Rect.fromCenter(
                          center: geometry.pointAt(
                            highlightedArc.middleAngle,
                            geometry.outerRadius,
                          ),
                          width: 0,
                          height: 0,
                        ),
                        spacing: componentTheme.dimens.tooltipSpacing,
                      ),
                      child: _buildTooltip(
                        componentTheme,
                        segmentColors,
                        highlightedArc,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget? _buildCenter(ImpaktfullUiPieChartTheme componentTheme) {
    if (widget.center != null) return widget.center;
    final title = widget.centerTitle;
    final subtitle = widget.centerSubtitle;
    if (title == null && subtitle == null) return null;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (title != null)
          Text(
            title,
            style: componentTheme.textStyles.centerTitle,
            textAlign: TextAlign.center,
          ),
        if (subtitle != null)
          Text(
            subtitle,
            style: componentTheme.textStyles.centerSubtitle,
            textAlign: TextAlign.center,
          ),
      ],
    );
  }

  Widget _buildTooltip(
    ImpaktfullUiPieChartTheme componentTheme,
    List<Color> segmentColors,
    PieChartArc arc,
  ) {
    final dimens = componentTheme.dimens;
    final textStyles = componentTheme.textStyles;
    return ChartTooltip(
      title: widget.segments[arc.segmentIndex].title,
      rows: [
        ChartTooltipRow(
          color: segmentColors[arc.segmentIndex],
          title: _formatValue(arc.value),
          value: _formatPercentage(arc.fraction),
        ),
      ],
      background: componentTheme.colors.tooltipBackground,
      border: componentTheme.colors.tooltipBorder,
      borderRadius: dimens.tooltipBorderRadius,
      padding: dimens.tooltipPadding,
      shadows: componentTheme.shadows.tooltip,
      titleTextStyle: textStyles.tooltipTitle,
      labelTextStyle: textStyles.tooltipLabel,
      valueTextStyle: textStyles.tooltipValue,
      dotSize: dimens.tooltipDotSize,
      spacing: dimens.tooltipSpacing,
    );
  }

  void _setHighlighted(int? segment) {
    if (segment == _highlighted || !mounted) return;
    setState(() => _highlighted = segment);
  }

  void _moveHighlight(PieChartGeometry geometry, int direction) {
    final arcs = geometry.arcs;
    if (arcs.isEmpty) return;
    final current = arcs.indexWhere((arc) => arc.segmentIndex == _highlighted);
    final next = current == -1
        ? (direction > 0 ? 0 : arcs.length - 1)
        : (current + direction).clamp(0, arcs.length - 1);
    _setHighlighted(arcs[next].segmentIndex);
  }
}

class _MoveHighlightIntent extends Intent {
  final int direction;

  const _MoveHighlightIntent(this.direction);
}
