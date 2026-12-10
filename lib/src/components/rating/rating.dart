import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:impaktfull_ui/src/components/asset/asset_widget.dart';
import 'package:impaktfull_ui/src/components/interaction_feedback/focus_feedback/focus_feedback.dart';
import 'package:impaktfull_ui/src/components/rating/model/rating_size.dart';
import 'package:impaktfull_ui/src/components/rating/rating.localizations.dart';
import 'package:impaktfull_ui/src/components/rating/rating_style.dart';
import 'package:impaktfull_ui/src/util/locale/locale_util.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'model/rating_size.dart';
export 'rating.localizations.dart';
export 'rating_style.dart';

/// A rating with stars: `★★★½☆`.
///
/// It shows [value] out of [max] stars. Any value is drawn exactly, so an
/// average of `3.7` fills 70% of the fourth star.
///
/// With [onChanged] the user rates: a tap (or a drag) on a star picks it,
/// the arrow keys change the value by one star (half a star with
/// [allowHalf]), home and end go to 0 and [max]. On desktop the stars under
/// the pointer show the value a click would pick. Without [onChanged] the
/// rating is read-only.
///
/// ```dart
/// ImpaktfullUiRating(
///   value: _rating,
///   allowHalf: true,
///   onChanged: (value) => setState(() => _rating = value),
/// )
/// ```
///
/// Screen readers read it as a slider with its value, e.g. `3.5 of 5 stars`
/// (see [ImpaktfullUiRatingLocalizations]).
class ImpaktfullUiRating extends StatefulWidget {
  /// The rating, between 0 and [max].
  final double value;

  /// Called with the value the user picked. The rating is read-only when this
  /// is null.
  final ValueChanged<double>? onChanged;

  /// The amount of stars, and the highest value.
  final int max;

  /// Whether the user can pick half a star. Without it, a tap picks a whole
  /// star and the arrow keys change the value by one.
  final bool allowHalf;

  /// The size of the stars.
  final ImpaktfullUiRatingSize size;

  /// What screen readers read for the rating, e.g. `Your rating`.
  final String? semanticLabel;

  /// The texts of the rating. Defaults to the localizations of the app.
  final ImpaktfullUiRatingLocalizations? localizations;

  final ImpaktfullUiRatingTheme? theme;

  const ImpaktfullUiRating({
    required this.value,
    required this.onChanged,
    this.max = 5,
    this.allowHalf = false,
    this.size = ImpaktfullUiRatingSize.medium,
    this.semanticLabel,
    this.localizations,
    this.theme,
    super.key,
  }) : assert(max > 0, 'max is at least 1');

  @override
  State<ImpaktfullUiRating> createState() => _ImpaktfullUiRatingState();
}

class _ImpaktfullUiRatingState extends State<ImpaktfullUiRating> {
  final _focusNode = FocusNode();

  /// The value under the pointer, shown instead of the value while hovering.
  double? _hoverValue;

  bool get _isEnabled => widget.onChanged != null;

  double get _stepSize => widget.allowHalf ? 0.5 : 1;

  /// Only show the focus ring when navigating with a keyboard.
  bool get _showFocus =>
      _focusNode.hasFocus &&
      FocusManager.instance.highlightMode == FocusHighlightMode.traditional;

  @override
  void didUpdateWidget(covariant ImpaktfullUiRating oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isEnabled) _hoverValue = null;
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiOverridableComponentBuilder(
      component: widget,
      overrideComponentTheme: widget.theme,
      builder: (context, componentTheme) {
        final localizations =
            widget.localizations ?? ImpaktfullUiRatingLocalizations.of(context);
        final dimens = componentTheme.dimens;
        final starSize = switch (widget.size) {
          ImpaktfullUiRatingSize.small => dimens.starSizeSmall,
          ImpaktfullUiRatingSize.medium => dimens.starSizeMedium,
          ImpaktfullUiRatingSize.large => dimens.starSizeLarge,
        };
        final shownValue = _hoverValue ?? widget.value;
        Widget stars = Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < widget.max; i++) ...[
              if (i > 0) SizedBox(width: dimens.spacing),
              _Star(
                fill: (shownValue - i).clamp(0.0, 1.0),
                size: starSize,
                theme: componentTheme,
              ),
            ],
          ],
        );
        if (_isEnabled) {
          double valueAt(Offset position) => _valueAt(
                position.dx,
                starSize: starSize,
                spacing: dimens.spacing,
              );
          stars = MouseRegion(
            cursor: SystemMouseCursors.click,
            onHover: (event) =>
                setState(() => _hoverValue = valueAt(event.localPosition)),
            onExit: (_) => setState(() => _hoverValue = null),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapUp: (details) => _setValue(valueAt(details.localPosition)),
              onHorizontalDragUpdate: (details) =>
                  _setValue(valueAt(details.localPosition)),
              child: stars,
            ),
          );
        }
        return Semantics(
          container: true,
          slider: _isEnabled,
          enabled: _isEnabled,
          label: widget.semanticLabel,
          value: _valueLabel(widget.value, localizations),
          increasedValue:
              _isEnabled ? _valueLabel(_steppedValue(1), localizations) : null,
          decreasedValue:
              _isEnabled ? _valueLabel(_steppedValue(-1), localizations) : null,
          onIncrease: _isEnabled ? () => _step(1) : null,
          onDecrease: _isEnabled ? () => _step(-1) : null,
          child: Focus(
            focusNode: _focusNode,
            canRequestFocus: _isEnabled,
            skipTraversal: !_isEnabled,
            onKeyEvent: _onKeyEvent,
            onFocusChange: (_) => setState(() {}),
            child: ImpaktfullUiFocusFeedback(
              hasFocus: _showFocus,
              borderRadius: dimens.focusBorderRadius,
              child: ExcludeSemantics(child: stars),
            ),
          ),
        );
      },
    );
  }

  /// The value a tap at [dx] picks: the star under it, or half of it with
  /// `allowHalf`. The first star is on the right in a right-to-left layout.
  double _valueAt(
    double dx, {
    required double starSize,
    required double spacing,
  }) {
    final max = widget.max;
    final width = max * starSize + (max - 1) * spacing;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final position = dx.clamp(0.0, width);
    final x = isRtl ? width - position : position;
    final index = (x / (starSize + spacing)).floor().clamp(0, max - 1);
    final fraction =
        ((x - index * (starSize + spacing)) / starSize).clamp(0.0, 1.0);
    if (widget.allowHalf && fraction <= 0.5) return index + 0.5;
    return index + 1.0;
  }

  double _steppedValue(int direction) {
    final step = _stepSize;
    // A value between two steps (an average of 3.7) moves to the next step.
    final current = widget.value;
    final stepped = direction > 0
        ? ((current + 0.0001) / step).floor() * step + step
        : ((current - 0.0001) / step).ceil() * step - step;
    return stepped.clamp(0.0, widget.max.toDouble());
  }

  void _step(int direction) => _setValue(_steppedValue(direction));

  void _setValue(double value) {
    final onChanged = widget.onChanged;
    if (onChanged == null || value == widget.value) return;
    onChanged(value);
  }

  String _valueLabel(
    double value,
    ImpaktfullUiRatingLocalizations localizations,
  ) {
    final fractionDigits = value == value.roundToDouble()
        ? 0
        : (value * 10) == (value * 10).roundToDouble()
            ? 1
            : 2;
    final formattedValue = ImpaktfullUiLocaleUtil.formatDecimal(
      context,
      value,
      fractionDigits: fractionDigits,
    );
    return localizations.valueLabel(formattedValue, widget.max);
  }

  /// The arrow keys change the value by a step, home and end go to 0 and the
  /// maximum. Left and right follow the reading direction.
  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    if (!_isEnabled) return KeyEventResult.ignored;
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowUp) {
      _step(1);
    } else if (key == LogicalKeyboardKey.arrowDown) {
      _step(-1);
    } else if (key == LogicalKeyboardKey.arrowRight) {
      _step(isRtl ? -1 : 1);
    } else if (key == LogicalKeyboardKey.arrowLeft) {
      _step(isRtl ? 1 : -1);
    } else if (key == LogicalKeyboardKey.home) {
      _setValue(0);
    } else if (key == LogicalKeyboardKey.end) {
      _setValue(widget.max.toDouble());
    } else {
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }
}

/// One star, filled for [fill] (0 to 1) from the start.
class _Star extends StatelessWidget {
  final double fill;
  final double size;
  final ImpaktfullUiRatingTheme theme;

  const _Star({
    required this.fill,
    required this.size,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final asset = theme.assets.star;
    return SizedBox.square(
      dimension: size,
      child: Stack(
        children: [
          ImpaktfullUiAssetWidget(
            asset: asset,
            size: size,
            color: theme.colors.inactive,
          ),
          if (fill > 0)
            ClipRect(
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                widthFactor: fill,
                child: ImpaktfullUiAssetWidget(
                  asset: asset,
                  size: size,
                  color: theme.colors.active,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
