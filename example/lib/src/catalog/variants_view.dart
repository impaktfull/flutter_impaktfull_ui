import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/preview_canvas.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_inputs.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/widget/component/components_library_variant_descriptor.dart';
import 'package:material_ui/material_ui.dart';

/// The variants of a component of the component library: tabs to pick one,
/// its widgets on a [PreviewCanvas] and its parameters next to it.
class VariantsView extends StatefulWidget {
  final ComponentLibraryItem item;
  final ImpaktfullUiTheme previewTheme;
  final bool isRtl;
  final PreviewToolbar? toolbar;
  final bool isSplit;

  const VariantsView({
    required this.item,
    required this.previewTheme,
    required this.isRtl,
    required this.isSplit,
    this.toolbar,
    super.key,
  });

  @override
  State<VariantsView> createState() => _VariantsViewState();
}

class _VariantsViewState extends State<VariantsView> {
  late final _variants = widget.item.getComponentVariants();
  late var _selected = _variants.first;
  var _showInputs = false;

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        if (_variants.length > 1) ...[
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ImpaktfullUiAutoLayout.horizontal(
              spacing: 8,
              children: [
                for (final variant in _variants)
                  ImpaktfullUiChip(
                    title: variant.title,
                    value: identical(variant, _selected),
                    onTap: () => setState(() => _selected = variant),
                  ),
              ],
            ),
          ),
        ],
        _VariantView(
          key: ObjectKey(_selected),
          variant: _selected,
          previewTheme: widget.previewTheme,
          isRtl: widget.isRtl,
          isSplit: widget.isSplit,
          showInputs: _showInputs,
          toolbar: widget.toolbar,
          actions: [
            ImpaktfullUiIconButton(
              asset: theme.assets.icons.settings,
              tooltip: _showInputs ? 'Hide the parameters' : 'Parameters',
              onTap: () => setState(() => _showInputs = !_showInputs),
            ),
          ],
        ),
      ],
    );
  }
}

class _VariantView<T extends ComponentLibraryInputs?> extends StatefulWidget {
  final ComponentLibraryVariant<T> variant;
  final ImpaktfullUiTheme previewTheme;
  final bool isRtl;
  final bool isSplit;
  final bool showInputs;
  final PreviewToolbar? toolbar;
  final List<Widget> actions;

  const _VariantView({
    required this.variant,
    required this.previewTheme,
    required this.isRtl,
    required this.isSplit,
    required this.showInputs,
    required this.toolbar,
    required this.actions,
    super.key,
  });

  @override
  State<_VariantView<T>> createState() => _VariantViewState<T>();
}

class _VariantViewState<T extends ComponentLibraryInputs?>
    extends State<_VariantView<T>> {
  late final T _inputs = widget.variant.inputs();
  late final _inputItems =
      _inputs?.buildInputItems() ?? const <ComponentLibraryInputItem>[];

  @override
  void initState() {
    super.initState();
    _inputs?.setup(_onUpdate);
  }

  @override
  void dispose() {
    _inputs?.dispose(_onUpdate);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canvas = PreviewCanvas(
      theme: widget.previewTheme,
      isRtl: widget.isRtl,
      minHeight: 160,
      padding: const EdgeInsets.all(24),
      fillWidth: true,
      toolbar: widget.toolbar?.withActions(widget.actions) ??
          _ActionsOnlyToolbar(actions: widget.actions),
      child: Builder(
        builder: (context) {
          final widgets = widget.variant.build(context, _inputs);
          return ImpaktfullUiAutoLayout.vertical(
            spacing: 16,
            children: [
              for (final child in widgets)
                ComponentsLibraryVariantDescriptor(child: child),
            ],
          );
        },
      ),
    );
    if (!widget.showInputs || _inputItems.isEmpty) return canvas;
    final inputs = _InputsPanel(items: _inputItems);
    if (widget.isSplit) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: canvas),
          const SizedBox(width: 16),
          SizedBox(width: 300, child: inputs),
        ],
      );
    }
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [canvas, inputs],
    );
  }

  void _onUpdate() {
    if (mounted) setState(() {});
  }
}

class _ActionsOnlyToolbar extends StatelessWidget {
  final List<Widget> actions;

  const _ActionsOnlyToolbar({required this.actions});

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiAutoLayout.horizontal(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            'VARIANT',
            style: theme.textStyles.onCardTertiary.text.extraSmall.copyWith(
              fontFamily: 'GeistMono',
              letterSpacing: 0.6,
            ),
          ),
        ),
        ...actions,
      ],
    );
  }
}

class _InputsPanel extends StatelessWidget {
  final List<ComponentLibraryInputItem> items;

  const _InputsPanel({required this.items});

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
          for (final item in items)
            ImpaktfullUiAutoLayout.vertical(
              spacing: 8,
              children: [
                Text(
                  item.label,
                  style: theme.textStyles.onCard.text.small
                      .copyWith(fontWeight: FontWeight.w500),
                ),
                if (item.extraInfo != null) ...[
                  Text(
                    item.extraInfo!,
                    style: theme.textStyles.onCardTertiary.text.extraSmall,
                  ),
                ],
                item.build(context),
              ],
            ),
        ],
      ),
    );
  }
}
