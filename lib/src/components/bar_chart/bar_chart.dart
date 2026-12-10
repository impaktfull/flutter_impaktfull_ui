import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/bar_chart/bar_chart.localizations.dart';
import 'package:impaktfull_ui/src/components/bar_chart/bar_chart_style.dart';
import 'package:impaktfull_ui/src/components/bar_chart/model/bar_chart_geometry.dart';
import 'package:impaktfull_ui/src/components/bar_chart/model/bar_chart_series.dart';
import 'package:impaktfull_ui/src/components/bar_chart/painter/bar_chart_painter.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/focus_feedback/focus_feedback.dart';
import 'package:impaktfull_ui/src/util/animation/animation_util.dart';
import 'package:impaktfull_ui/src/util/locale/locale_util.dart';
import 'package:impaktfull_ui/src/widget/chart/chart_legend.dart';
import 'package:impaktfull_ui/src/widget/chart/chart_tooltip.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'bar_chart.localizations.dart';
export 'bar_chart_style.dart';
export 'model/bar_chart_series.dart';

/// A chart of vertical bars: one or more [series] with a value for every one
/// of the [categories], next to each other or [stacked].
///
/// Hover or tap a category (or focus the chart and use the arrow keys) to
/// highlight it and show its values in a tooltip. Screen readers announce
/// every bar, e.g. `March, Desktop: 300`.
class ImpaktfullUiBarChart extends StatefulWidget {
  /// The titles of the categories, from start to end, e.g. the months.
  final List<String> categories;

  /// The series of the chart. Every series has a value per category.
  final List<ImpaktfullUiBarChartSeries> series;

  /// Puts the bars of a category on top of each other instead of next to
  /// each other.
  final bool stacked;

  /// Shows the value above every bar (or above every stack).
  final bool showValues;

  /// Shows a legend with the title of every series above the chart. `null`
  /// shows it when there is more than one series.
  final bool? showLegend;

  /// The highest value of the axis. Without it, the axis ends at the first
  /// round number above the highest value. The axis always includes 0: a bar
  /// starts at 0.
  final double? maxValue;

  /// Formats the values of the axis, the labels, the tooltip and what screen
  /// readers announce. Defaults to a short number in the locale of the app
  /// (`1.2K`).
  final String Function(double value)? valueFormatter;

  final double? width;

  /// The height of the chart, legend included. Defaults to `dimens.height` of
  /// the theme.
  final double? height;

  /// What screen readers announce for the chart, e.g. `Visitors per month on
  /// desktop and mobile`. Defaults to a summary with the amount of series and
  /// categories (`ImpaktfullUiBarChartLocalizations.summary`).
  final String? semanticLabel;

  final ImpaktfullUiBarChartLocalizations? localizations;
  final ImpaktfullUiBarChartTheme? theme;

  const ImpaktfullUiBarChart({
    required this.categories,
    required this.series,
    this.stacked = false,
    this.showValues = false,
    this.showLegend,
    this.maxValue,
    this.valueFormatter,
    this.width,
    this.height,
    this.semanticLabel,
    this.localizations,
    this.theme,
    super.key,
  });

  @override
  State<ImpaktfullUiBarChart> createState() => _ImpaktfullUiBarChartState();
}

class _ImpaktfullUiBarChartState extends State<ImpaktfullUiBarChart>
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
        widget.theme ?? ImpaktfullUiBarChartTheme.of(context);
    _entrance.duration = ImpaktfullUiAnimationUtil.duration(
      context,
      componentTheme.durations.entrance,
    );
    if (_entrance.isDismissed) _entrance.forward();
  }

  @override
  void didUpdateWidget(covariant ImpaktfullUiBarChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    final highlighted = _highlighted;
    if (highlighted != null && highlighted >= widget.categories.length) {
      _highlighted = null;
    }
  }

  @override
  void dispose() {
    _entrance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiOverridableComponentBuilder<ImpaktfullUiBarChart,
        ImpaktfullUiBarChartTheme>(
      component: widget,
      overrideComponentTheme: widget.theme,
      builder: (context, componentTheme) {
        final localizations = widget.localizations ??
            ImpaktfullUiBarChartLocalizations.of(context);
        final seriesColors = [
          for (final (index, series) in widget.series.indexed)
            series.color ??
                componentTheme
                    .colors.series[index % componentTheme.colors.series.length],
        ];
        final showLegend = widget.showLegend ?? widget.series.length > 1;
        final dimens = componentTheme.dimens;
        return Semantics(
          container: true,
          explicitChildNodes: true,
          label: widget.semanticLabel ??
              localizations.summary(
                widget.series.length,
                widget.categories.length,
              ),
          child: SizedBox(
            width: widget.width,
            height: widget.height ?? dimens.height,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (showLegend) ...[
                  ChartLegend(
                    entries: [
                      for (final (index, series) in widget.series.indexed)
                        ChartLegendEntry(
                          color: seriesColors[index],
                          title: series.title,
                        ),
                    ],
                    textStyle: componentTheme.textStyles.legend,
                    valueTextStyle: componentTheme.textStyles.legend,
                    dotSize: dimens.legendDotSize,
                    dotSpacing: dimens.legendDotSpacing,
                    itemSpacing: dimens.legendItemSpacing,
                  ),
                  SizedBox(height: dimens.legendSpacing),
                ],
                Expanded(
                  child: _buildChart(
                    context,
                    componentTheme,
                    localizations,
                    seriesColors,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _format(double value) =>
      widget.valueFormatter?.call(value) ??
      ImpaktfullUiLocaleUtil.formatCompactNumber(context, value);

  Widget _buildChart(
    BuildContext context,
    ImpaktfullUiBarChartTheme theme,
    ImpaktfullUiBarChartLocalizations localizations,
    List<Color> seriesColors,
  ) {
    // The labels on the canvas inherit what a Text inherits (e.g. the
    // fallback fonts), so they look like the texts around the chart.
    final defaultTextStyle = DefaultTextStyle.of(context).style;
    final componentTheme = theme.copyWith(
      textStyles: theme.textStyles.copyWith(
        axisLabel: defaultTextStyle.merge(theme.textStyles.axisLabel),
        valueLabel: defaultTextStyle.merge(theme.textStyles.valueLabel),
      ),
    );
    final textDirection = Directionality.of(context);
    final textScaler = MediaQuery.textScalerOf(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final geometry = BarChartGeometry.compute(
          size: constraints.biggest,
          amountOfCategories: widget.categories.length,
          series: widget.series,
          stacked: widget.stacked,
          showValues: widget.showValues,
          maxValue: widget.maxValue,
          formatValue: _format,
          theme: componentTheme,
          textDirection: textDirection,
          textScaler: textScaler,
        );
        final barLabels = [
          for (final bar in geometry.bars)
            localizations.barLabel(
              widget.categories[bar.categoryIndex],
              widget.series[bar.seriesIndex].title,
              _format(bar.value),
            ),
        ];
        final highlighted = _highlighted;
        final dimens = componentTheme.dimens;
        return FocusableActionDetector(
          onShowFocusHighlight: (value) => setState(() => _showFocus = value),
          onFocusChange: (hasFocus) {
            if (!hasFocus) _setHighlighted(null);
          },
          shortcuts: const {
            SingleActivator(LogicalKeyboardKey.arrowLeft):
                _MoveHighlightIntent(-1),
            SingleActivator(LogicalKeyboardKey.arrowRight):
                _MoveHighlightIntent(1),
            SingleActivator(LogicalKeyboardKey.escape): DismissIntent(),
          },
          actions: {
            _MoveHighlightIntent: CallbackAction<_MoveHighlightIntent>(
              onInvoke: (intent) => _moveHighlight(
                textDirection == TextDirection.rtl
                    ? -intent.direction
                    : intent.direction,
              ),
            ),
            DismissIntent: CallbackAction<DismissIntent>(
              onInvoke: (_) => _setHighlighted(null),
            ),
          },
          child: ImpaktfullUiFocusFeedback(
            hasFocus: _showFocus,
            borderRadius: dimens.tooltipBorderRadius,
            child: MouseRegion(
              onHover: (event) =>
                  _setHighlighted(geometry.categoryAt(event.localPosition)),
              onExit: (_) => _setHighlighted(null),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapUp: (details) {
                  final category = geometry.categoryAt(details.localPosition);
                  _setHighlighted(category == _highlighted ? null : category);
                },
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: AnimatedBuilder(
                        animation: _entrance,
                        builder: (context, child) => CustomPaint(
                          painter: BarChartPainter(
                            geometry: geometry,
                            categories: widget.categories,
                            seriesColors: seriesColors.isEmpty
                                ? componentTheme.colors.series
                                : seriesColors,
                            barSemanticsLabels: barLabels,
                            highlightedCategory: highlighted,
                            progress:
                                Curves.easeOutCubic.transform(_entrance.value),
                            theme: componentTheme,
                            textScaler: textScaler,
                          ),
                        ),
                      ),
                    ),
                    if (highlighted != null && widget.series.isNotEmpty)
                      Positioned.fill(
                        child: CustomSingleChildLayout(
                          delegate: ChartTooltipPositionDelegate(
                            anchor: geometry.barsRectOf(highlighted),
                            spacing: dimens.tooltipSpacing,
                          ),
                          child: _buildTooltip(
                            componentTheme,
                            seriesColors,
                            highlighted,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTooltip(
    ImpaktfullUiBarChartTheme componentTheme,
    List<Color> seriesColors,
    int category,
  ) {
    final dimens = componentTheme.dimens;
    final textStyles = componentTheme.textStyles;
    return ChartTooltip(
      title: widget.categories[category],
      rows: [
        for (final (index, series) in widget.series.indexed)
          ChartTooltipRow(
            color: seriesColors[index],
            title: series.title,
            value: _format(series.valueAt(category)),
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

  void _setHighlighted(int? category) {
    if (category == _highlighted || !mounted) return;
    setState(() => _highlighted = category);
  }

  void _moveHighlight(int direction) {
    final amount = widget.categories.length;
    if (amount == 0) return;
    final current = _highlighted;
    final next = current == null
        ? (direction > 0 ? 0 : amount - 1)
        : (current + direction).clamp(0, amount - 1);
    _setHighlighted(next);
  }
}

class _MoveHighlightIntent extends Intent {
  final int direction;

  const _MoveHighlightIntent(this.direction);
}
