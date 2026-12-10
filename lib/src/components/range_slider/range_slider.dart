import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/focus_feedback/focus_feedback.dart';
import 'package:impaktfull_ui/src/components/range_slider/range_slider.localizations.dart';
import 'package:impaktfull_ui/src/components/range_slider/range_slider_style.dart';
import 'package:impaktfull_ui/src/util/locale/locale_util.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'range_slider.localizations.dart';
export 'range_slider_style.dart';

/// A slider with two thumbs, to pick a range between [min] and [max]: a
/// price from 20 to 80.
///
/// ```dart
/// ImpaktfullUiRangeSlider(
///   value: _price,
///   min: 0,
///   max: 100,
///   divisions: 20,
///   semanticLabel: 'Price',
///   onChanged: (value) => setState(() => _price = value),
/// )
/// ```
///
/// A drag moves the thumb closest to the pointer, a tap moves that thumb to
/// the tapped value. A thumb never passes the other one. With [divisions] the
/// values snap to `divisions` equal steps while dragging.
///
/// Every thumb is focusable with tab and is a slider of its own for screen
/// readers. The arrow keys change the focused thumb by one step (a division,
/// or a tenth of the range without [divisions]), home and end move it as far
/// as it can go.
class ImpaktfullUiRangeSlider extends StatefulWidget {
  /// The selected range, between [min] and [max].
  final RangeValues value;

  /// The lowest value.
  final double min;

  /// The highest value.
  final double max;

  /// Called with the new range while the user changes it. The range slider is
  /// disabled when this is null.
  final ValueChanged<RangeValues>? onChanged;

  /// Called with the range when the user starts to change it.
  final ValueChanged<RangeValues>? onChangeStart;

  /// Called with the range when the user is done changing it.
  final ValueChanged<RangeValues>? onChangeEnd;

  /// The amount of equal steps between [min] and [max] the values snap to.
  /// Null (the default) is a continuous range.
  final int? divisions;

  /// What screen readers read for the range slider, e.g. `Price`. Every thumb
  /// adds its own name to it (see [ImpaktfullUiRangeSliderLocalizations]).
  final String? semanticLabel;

  /// Formats a value for screen readers, e.g. `€ 20`. Defaults to the number
  /// in the locale of the app.
  final String Function(double value)? semanticFormatterCallback;

  /// The texts of the range slider. Defaults to the localizations of the app.
  final ImpaktfullUiRangeSliderLocalizations? localizations;

  final ImpaktfullUiRangeSliderTheme? theme;

  const ImpaktfullUiRangeSlider({
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.onChangeStart,
    this.onChangeEnd,
    this.divisions,
    this.semanticLabel,
    this.semanticFormatterCallback,
    this.localizations,
    this.theme,
    super.key,
  }) : assert(divisions == null || divisions > 0, 'divisions is at least 1');

  @override
  State<ImpaktfullUiRangeSlider> createState() =>
      _ImpaktfullUiRangeSliderState();
}

enum _Thumb { start, end }

class _ImpaktfullUiRangeSliderState extends State<ImpaktfullUiRangeSlider> {
  late RangeValues _value;
  final _startFocusNode = FocusNode();
  final _endFocusNode = FocusNode();

  /// The thumb that is being dragged. Null while the thumbs are on top of
  /// each other and the direction of the drag has not picked one yet.
  _Thumb? _draggedThumb;

  bool _isDragging = false;

  bool get _isEnabled => widget.onChanged != null;

  @override
  void initState() {
    super.initState();
    _value = _clampRange(widget.value);
  }

  @override
  void didUpdateWidget(covariant ImpaktfullUiRangeSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value ||
        widget.min != oldWidget.min ||
        widget.max != oldWidget.max) {
      _value = _clampRange(widget.value);
    }
  }

  @override
  void dispose() {
    _startFocusNode.dispose();
    _endFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiOverridableComponentBuilder(
      component: widget,
      overrideComponentTheme: widget.theme,
      builder: (context, componentTheme) {
        final localizations = widget.localizations ??
            ImpaktfullUiRangeSliderLocalizations.of(context);
        final colors = componentTheme.colors;
        final dimens = componentTheme.dimens;
        return LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final startFraction = _fractionOf(_value.start);
            final endFraction = _fractionOf(_value.end);
            final trackTop = (dimens.height - dimens.trackHeight) / 2;
            final thumbTop = (dimens.height - dimens.thumbSize) / 2;
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onHorizontalDragStart: _isEnabled
                  ? (details) => _onDragStart(details.localPosition.dx, width)
                  : null,
              onHorizontalDragUpdate: _isEnabled
                  ? (details) => _onDragUpdate(details, width)
                  : null,
              onHorizontalDragEnd: _isEnabled ? (_) => _onDragEnd() : null,
              onHorizontalDragCancel: _isEnabled ? _onDragEnd : null,
              onTapUp: _isEnabled
                  ? (details) => _onTapUp(details.localPosition.dx, width)
                  : null,
              child: Opacity(
                opacity: _isEnabled ? 1 : dimens.disabledOpacity,
                child: SizedBox(
                  width: width,
                  height: dimens.height,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      PositionedDirectional(
                        start: 0,
                        end: 0,
                        top: trackTop,
                        height: dimens.trackHeight,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: colors.track,
                            borderRadius: dimens.trackBorderRadius,
                            border: Border.all(
                              color: colors.trackBorder,
                              width: dimens.trackBorderWidth,
                              strokeAlign: BorderSide.strokeAlignOutside,
                            ),
                          ),
                        ),
                      ),
                      PositionedDirectional(
                        start: startFraction * width,
                        width: (endFraction - startFraction) * width,
                        top: trackTop,
                        height: dimens.trackHeight,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: colors.activeTrack,
                            borderRadius: dimens.trackBorderRadius,
                            border: Border.all(
                              color: colors.activeTrack,
                              width: dimens.trackBorderWidth,
                              strokeAlign: BorderSide.strokeAlignOutside,
                            ),
                          ),
                        ),
                      ),
                      for (final thumb in _Thumb.values)
                        PositionedDirectional(
                          start: _fractionOf(_valueOf(thumb)) * width -
                              dimens.thumbSize / 2,
                          top: thumbTop,
                          child: _buildThumb(
                            componentTheme,
                            localizations,
                            thumb: thumb,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildThumb(
    ImpaktfullUiRangeSliderTheme componentTheme,
    ImpaktfullUiRangeSliderLocalizations localizations, {
    required _Thumb thumb,
  }) {
    final colors = componentTheme.colors;
    final dimens = componentTheme.dimens;
    final focusNode = _focusNodeOf(thumb);
    final isStart = thumb == _Thumb.start;
    final value = _valueOf(thumb);
    final isEnabled = _isEnabled;
    return Semantics(
      container: true,
      slider: true,
      enabled: isEnabled,
      label: isStart
          ? localizations.startThumbLabel(widget.semanticLabel)
          : localizations.endThumbLabel(widget.semanticLabel),
      value: _format(value),
      increasedValue: _format(_steppedValue(thumb, 1)),
      decreasedValue: _format(_steppedValue(thumb, -1)),
      onIncrease: isEnabled ? () => _step(thumb, 1) : null,
      onDecrease: isEnabled ? () => _step(thumb, -1) : null,
      child: Focus(
        focusNode: focusNode,
        canRequestFocus: isEnabled,
        skipTraversal: !isEnabled,
        onKeyEvent: (node, event) => _onKeyEvent(thumb, event),
        onFocusChange: (_) => setState(() {}),
        child: ImpaktfullUiFocusFeedback(
          hasFocus: focusNode.hasFocus &&
              FocusManager.instance.highlightMode ==
                  FocusHighlightMode.traditional,
          borderRadius: dimens.thumbBorderRadius,
          child: Container(
            width: dimens.thumbSize,
            height: dimens.thumbSize,
            decoration: BoxDecoration(
              color: colors.thumb,
              borderRadius: dimens.thumbBorderRadius,
              border: Border.all(
                color: colors.thumbBorder,
                width: dimens.thumbBorderWidth,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
              boxShadow: componentTheme.shadows.thumb,
            ),
          ),
        ),
      ),
    );
  }

  FocusNode _focusNodeOf(_Thumb thumb) =>
      thumb == _Thumb.start ? _startFocusNode : _endFocusNode;

  double _valueOf(_Thumb thumb) =>
      thumb == _Thumb.start ? _value.start : _value.end;

  double get _range => widget.max - widget.min;

  /// The position of [value] between min (0) and max (1).
  double _fractionOf(double value) {
    if (_range <= 0) return 0;
    return ((value - widget.min) / _range).clamp(0.0, 1.0);
  }

  /// [value] between min and max, on a division when there are divisions.
  double _snap(double value) {
    final min = widget.min;
    final max = widget.max;
    if (max <= min) return min;
    final clamped = value.clamp(min, max).toDouble();
    final divisions = widget.divisions;
    if (divisions == null) return clamped;
    final step = _range / divisions;
    return (min + ((clamped - min) / step).round() * step)
        .clamp(min, max)
        .toDouble();
  }

  RangeValues _clampRange(RangeValues value) {
    final min = widget.min;
    final max = widget.max;
    if (max <= min) return RangeValues(min, min);
    final start = value.start.clamp(min, max).toDouble();
    final end = value.end.clamp(start, max).toDouble();
    return RangeValues(start, end);
  }

  /// The value under [dx]. In a right-to-left layout the minimum is on the
  /// right.
  double _valueAt(double dx, double width) {
    if (width <= 0) return widget.min;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final x = dx.clamp(0.0, width);
    final fraction = isRtl ? (width - x) / width : x / width;
    return _snap(widget.min + _range * fraction);
  }

  /// [value] for [thumb], kept on its side of the other thumb.
  RangeValues _withValue(_Thumb thumb, double value) {
    if (thumb == _Thumb.start) {
      return RangeValues(value.clamp(widget.min, _value.end), _value.end);
    }
    return RangeValues(_value.start, value.clamp(_value.start, widget.max));
  }

  /// The thumb closest to [value], or null when the thumbs are on top of each
  /// other and [value] is on them.
  _Thumb? _closestThumb(double value) {
    final toStart = (value - _value.start).abs();
    final toEnd = (value - _value.end).abs();
    if (_value.start == _value.end) {
      if (value < _value.start) return _Thumb.start;
      if (value > _value.end) return _Thumb.end;
      return null;
    }
    return toStart <= toEnd ? _Thumb.start : _Thumb.end;
  }

  void _onDragStart(double dx, double width) {
    _isDragging = true;
    widget.onChangeStart?.call(_value);
    final value = _valueAt(dx, width);
    _draggedThumb = _closestThumb(value);
    final thumb = _draggedThumb;
    if (thumb != null) _setValue(_withValue(thumb, value));
  }

  void _onDragUpdate(DragUpdateDetails details, double width) {
    if (!_isDragging) return;
    final value = _valueAt(details.localPosition.dx, width);
    var thumb = _draggedThumb;
    if (thumb == null) {
      // The thumbs are on top of each other: the direction of the drag picks
      // the one that can move that way.
      final isRtl = Directionality.of(context) == TextDirection.rtl;
      final delta = isRtl ? -details.delta.dx : details.delta.dx;
      if (delta == 0) return;
      thumb = delta < 0 ? _Thumb.start : _Thumb.end;
      _draggedThumb = thumb;
    }
    _setValue(_withValue(thumb, value));
  }

  void _onDragEnd() {
    if (!_isDragging) return;
    _isDragging = false;
    _draggedThumb = null;
    widget.onChangeEnd?.call(_value);
  }

  void _onTapUp(double dx, double width) {
    final value = _valueAt(dx, width);
    final thumb = _closestThumb(value) ?? _Thumb.end;
    widget.onChangeStart?.call(_value);
    _setValue(_withValue(thumb, value));
    widget.onChangeEnd?.call(_value);
  }

  void _setValue(RangeValues value) {
    if (!_isEnabled || value == _value) return;
    setState(() => _value = value);
    widget.onChanged?.call(value);
  }

  double get _stepSize {
    final divisions = widget.divisions;
    if (divisions != null) return _range / divisions;
    return _range / 10;
  }

  double _steppedValue(_Thumb thumb, int direction) {
    final value = _snap(_valueOf(thumb) + _stepSize * direction);
    if (thumb == _Thumb.start) return value.clamp(widget.min, _value.end);
    return value.clamp(_value.start, widget.max);
  }

  void _step(_Thumb thumb, int direction) =>
      _moveTo(thumb, _steppedValue(thumb, direction));

  /// Moves [thumb] to [value] in one change: the keyboard and the actions of
  /// screen readers.
  void _moveTo(_Thumb thumb, double value) {
    final newValue = _withValue(thumb, value);
    if (!_isEnabled || newValue == _value) return;
    widget.onChangeStart?.call(_value);
    _setValue(newValue);
    widget.onChangeEnd?.call(_value);
  }

  String _format(double value) {
    final formatter = widget.semanticFormatterCallback;
    if (formatter != null) return formatter(value);
    final isWholeNumber = value == value.roundToDouble();
    return ImpaktfullUiLocaleUtil.formatDecimal(
      context,
      value,
      fractionDigits: isWholeNumber ? 0 : 2,
    );
  }

  /// The arrow keys move the focused thumb by a step, home and end move it as
  /// far as it can go. Left and right follow the reading direction: in a
  /// right-to-left layout the minimum is on the right.
  KeyEventResult _onKeyEvent(_Thumb thumb, KeyEvent event) {
    if (!_isEnabled) return KeyEventResult.ignored;
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowUp) {
      _step(thumb, 1);
    } else if (key == LogicalKeyboardKey.arrowDown) {
      _step(thumb, -1);
    } else if (key == LogicalKeyboardKey.arrowRight) {
      _step(thumb, isRtl ? -1 : 1);
    } else if (key == LogicalKeyboardKey.arrowLeft) {
      _step(thumb, isRtl ? 1 : -1);
    } else if (key == LogicalKeyboardKey.home) {
      _moveTo(thumb, widget.min);
    } else if (key == LogicalKeyboardKey.end) {
      _moveTo(thumb, widget.max);
    } else {
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }
}
