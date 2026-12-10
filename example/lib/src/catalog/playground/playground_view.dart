import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/knob.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/playground.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/preview_canvas.dart';
import 'package:impaktfull_ui_example/src/widget/code/code_block.dart';
import 'package:material_ui/material_ui.dart';

/// A [CatalogPlayground]: the component on a [PreviewCanvas], the knobs to
/// change it next to it (under it on a narrow screen) and the code of what it
/// shows under both.
class PlaygroundView extends StatefulWidget {
  final CatalogPlayground playground;
  final ImpaktfullUiTheme previewTheme;
  final bool isRtl;
  final PreviewToolbar toolbar;

  /// The knobs are next to the preview instead of under it.
  final bool isSplit;

  const PlaygroundView({
    required this.playground,
    required this.previewTheme,
    required this.isRtl,
    required this.toolbar,
    required this.isSplit,
    super.key,
  });

  @override
  State<PlaygroundView> createState() => _PlaygroundViewState();
}

class _PlaygroundViewState extends State<PlaygroundView> {
  /// The playground the knob values belong to: a rebuild of the screen
  /// creates a new one, with knobs of its own.
  late final _playground = widget.playground;
  late var _values = KnobValues(_playground.knobs);

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final playground = _playground;
    final canvas = PreviewCanvas(
      theme: widget.previewTheme,
      isRtl: widget.isRtl,
      fillWidth: playground.fillWidth,
      minHeight: widget.isSplit ? 360 : 240,
      toolbar: widget.toolbar.withActions([
        ImpaktfullUiIconButton(
          asset: theme.assets.icons.refresh,
          tooltip: 'Reset',
          onTap: _onResetTapped,
        ),
      ]),
      child: Builder(
        builder: (context) => playground.build(context, _values, _set),
      ),
    );
    final knobs = _KnobsPanel(
      knobs: playground.knobs,
      values: _values,
      onChanged: _set,
    );
    final code = CodeBlock(code: playground.code(_values));
    if (widget.isSplit) {
      return ImpaktfullUiAutoLayout.vertical(
        spacing: 16,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: canvas),
              const SizedBox(width: 16),
              SizedBox(width: 300, child: knobs),
            ],
          ),
          code,
        ],
      );
    }
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [canvas, knobs, code],
    );
  }

  void _set<T>(Knob<T> knob, T value) =>
      setState(() => _values = _values.copyWith(knob, value));

  void _onResetTapped() =>
      setState(() => _values = KnobValues(_playground.knobs));
}

class _KnobsPanel extends StatelessWidget {
  final List<Knob<Object?>> knobs;
  final KnobValues values;
  final KnobSetter onChanged;

  const _KnobsPanel({
    required this.knobs,
    required this.values,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiCard(
      padding: const EdgeInsets.all(20),
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 20,
        children: [
          Text(
            'PARAMETERS',
            style: theme.textStyles.onCardTertiary.text.extraSmall.copyWith(
              fontFamily: 'GeistMono',
              letterSpacing: 0.6,
            ),
          ),
          for (final knob in knobs)
            ImpaktfullUiAutoLayout.vertical(
              spacing: 8,
              children: [
                Text(
                  knob.label,
                  style: theme.textStyles.onCard.text.small
                      .copyWith(fontWeight: FontWeight.w500),
                ),
                knob.build(
                  context,
                  values(knob),
                  (value) => onChanged(knob, value),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
