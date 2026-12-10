import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/widget/component/components_library_variant_descriptor.dart';

/// A card of the catalog: a live, scaled down preview of a component above
/// its name and a short description.
class ComponentCard extends StatelessWidget {
  /// The height of a card, for the grid that lays them out.
  static const height = 268.0;
  static const _previewHeight = 152.0;

  final Widget child;
  final String title;
  final String? description;
  final VoidCallback onTap;

  const ComponentCard({
    required this.child,
    required this.title,
    required this.onTap,
    this.description,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    var isScrollable = false;
    var preview = child;
    if (preview is ComponentsLibraryVariantDescriptor) {
      isScrollable = preview.isScrollable;
      preview = preview.child;
    }
    final description = this.description;
    return Semantics(
      button: true,
      label: title,
      excludeSemantics: true,
      child: ImpaktfullUiCard(
        onTap: onTap,
        padding: EdgeInsets.zero,
        child: ImpaktfullUiAutoLayout.vertical(
          children: [
            SizedBox(
              height: _previewHeight,
              child: _ComponentPreview(
                isScrollable: isScrollable,
                child: preview,
              ),
            ),
            const ImpaktfullUiDivider(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: ImpaktfullUiAutoLayout.vertical(
                  spacing: 4,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textStyles.onCard.text.medium
                          .copyWith(fontWeight: FontWeight.w500),
                    ),
                    if (description != null) ...[
                      Text(
                        description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textStyles.onCardTertiary.text.small,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// [child] laid out on a canvas one and a half times the size of the card and
/// scaled down into it: it can not be tapped, focused or read out.
class _ComponentPreview extends StatelessWidget {
  final bool isScrollable;
  final Widget child;

  const _ComponentPreview({
    required this.isScrollable,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ColoredBox(
      color: theme.colors.canvas,
      child: LayoutBuilder(
        builder: (context, constraints) => ClipRect(
          child: FittedBox(
            fit: BoxFit.cover,
            child: SizedBox(
              width: constraints.maxWidth * 1.5,
              height: constraints.maxHeight * 1.5,
              child: ExcludeSemantics(
                child: IgnorePointer(
                  child: ExcludeFocus(
                    child: TickerMode(
                      enabled: false,
                      // Without tickers an entrance animation (the bars of a
                      // chart) would stay at its start: with reduce motion
                      // components show their end state at once.
                      child: MediaQuery(
                        data: MediaQuery.of(context).copyWith(
                          disableAnimations: true,
                        ),
                        // A preview taller than the card is cut off, not
                        // reported as an overflow.
                        child: Center(
                          child: UnconstrainedBox(
                            constrainedAxis: Axis.horizontal,
                            clipBehavior: Clip.hardEdge,
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: isScrollable
                                  ? SingleChildScrollView(child: child)
                                  : child,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
