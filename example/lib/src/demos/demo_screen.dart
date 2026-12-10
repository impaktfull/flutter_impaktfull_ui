import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/catalog/catalog.dart';
import 'package:impaktfull_ui_example/src/demos/demo.dart';
import 'package:impaktfull_ui_example/src/demos/demo_viewport.dart';
import 'package:impaktfull_ui_example/src/navigator/navigator.dart';
import 'package:impaktfull_ui_example/src/shell/app_shell.dart';
import 'package:material_ui/material_ui.dart';

/// One demo: in a frame under its title on a wide screen, full screen with a
/// back button on a phone.
class DemoScreen extends StatelessWidget {
  final Demo demo;

  const DemoScreen({
    required this.demo,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (!AppShell.isWide(context)) {
      return ImpaktfullUiAdaptiveScreen(
        title: demo.title,
        onBackTapped: () => ImpaktfullUiNavigator.instance.goBackOrHome(),
        actions: [appearanceActionItem(context)],
        builder: (context) => DemoViewport(child: demo.build(context)),
      );
    }
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiScreen(
      child: ImpaktfullUiAutoLayout.vertical(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(32, 24, 32, 20),
            child: ImpaktfullUiAutoLayout.horizontal(
              spacing: 24,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: ImpaktfullUiAutoLayout.vertical(
                    spacing: 4,
                    children: [
                      Text(
                        demo.category.toUpperCase(),
                        style: theme.textStyles.onCanvasTertiary.text.extraSmall
                            .copyWith(
                          fontFamily: 'GeistMono',
                          letterSpacing: 0.6,
                        ),
                      ),
                      Semantics(
                        header: true,
                        child: Text(
                          demo.title,
                          style: theme.textStyles.onCanvas.display.small,
                        ),
                      ),
                      Text(
                        demo.tagline,
                        style: theme.textStyles.onCanvasTertiary.text.small,
                      ),
                    ],
                  ),
                ),
                if (MediaQuery.sizeOf(context).width >= 1200) ...[
                  _DemoComponents(demo: demo),
                ],
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: ImpaktfullUiContainer(
                color: theme.colors.canvas,
                borderRadius: theme.dimens.borderRadiusLarge,
                border: Border.all(color: theme.colors.border),
                shadow: theme.shadows.small,
                child: ClipRRect(
                  borderRadius: theme.dimens.borderRadiusLarge,
                  child: DemoViewport(child: demo.build(context)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The components that stand out in [demo], each a link to the catalog.
class _DemoComponents extends StatelessWidget {
  final Demo demo;

  const _DemoComponents({required this.demo});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: ImpaktfullUiWrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          for (final component in demo.components) ...[
            Builder(builder: (context) {
              final entry = Catalog.bySlug(
                component.toLowerCase().replaceAll(' ', '-'),
              );
              return ImpaktfullUiBadge(
                type: ImpaktfullUiBadgeType.neutral,
                title: component,
                onTap: entry == null
                    ? null
                    : () =>
                        ImpaktfullUiNavigator.instance.goToCatalogEntry(entry),
              );
            }),
          ],
        ],
      ),
    );
  }
}
