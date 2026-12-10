import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/demo.dart';
import 'package:impaktfull_ui_example/src/demos/demo_viewport.dart';
import 'package:impaktfull_ui_example/src/navigator/navigator.dart';
import 'package:impaktfull_ui_example/src/shell/app_section.dart';
import 'package:impaktfull_ui_example/src/shell/app_shell.dart';
import 'package:impaktfull_ui_example/src/widget/code/code_block.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The first screen of the example app: what impaktfull_ui is, and the demos
/// built with it, each with a live preview.
class DemosScreen extends StatelessWidget {
  const DemosScreen({super.key});

  static const installCommand = 'flutter pub add impaktfull_ui';

  @override
  Widget build(BuildContext context) {
    final isWide = AppShell.isWide(context);
    final body = LayoutBuilder(
      builder: (context, constraints) {
        final padding = constraints.maxWidth >= 600 ? 40.0 : 16.0;
        final columns = constraints.maxWidth >= 1100 ? 2 : 1;
        return ImpaktfullUiListView(
          padding: EdgeInsets.fromLTRB(
            padding,
            isWide ? 48 : 24,
            padding,
            padding,
          ),
          spacing: 40,
          children: [
            const _DemosHero(),
            _DemoGrid(columns: columns),
          ],
        );
      },
    );
    if (isWide) return ImpaktfullUiScreen(child: body);
    return ImpaktfullUiAdaptiveScreen(
      title: 'impaktfull_ui',
      actions: [appearanceActionItem(context)],
      builder: (context) => body,
    );
  }
}

class _DemosHero extends StatelessWidget {
  const _DemosHero();

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 760),
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 16,
        children: [
          Text(
            'FLUTTER UI LIBRARY',
            style: theme.textStyles.onCanvasTertiary.text.extraSmall.copyWith(
              fontFamily: 'GeistMono',
              letterSpacing: 0.6,
            ),
          ),
          Semantics(
            header: true,
            child: Text(
              'Premium apps, built from one component library',
              style: theme.textStyles.onCanvas.display.extraLarge,
            ),
          ),
          Text(
            '100+ themeable components for Android, iOS, the web '
            'and the desktop, accessible by default. The four products below '
            'are built with impaktfull_ui and nothing else.',
            style: theme.textStyles.onCanvasTertiary.text.large,
          ),
          const SizedBox(height: 8),
          ImpaktfullUiWrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.primary,
                title: 'Build your theme',
                leadingAsset: AppSection.themeBuilder.icon(),
                onTap: () => ImpaktfullUiNavigator.instance.goToThemeBuilder(),
              ),
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.secondaryGrey,
                title: 'Browse themes',
                leadingAsset: AppSection.themes.icon(),
                onTap: () => ImpaktfullUiNavigator.instance.goToThemes(),
              ),
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.secondaryGrey,
                title: 'Browse the catalog',
                leadingAsset: AppSection.catalog.icon(),
                onTap: () => ImpaktfullUiNavigator.instance.goToCatalog(),
              ),
              const _InstallCommand(),
            ],
          ),
        ],
      ),
    );
  }
}

/// `flutter pub add impaktfull_ui`, copied with a tap.
class _InstallCommand extends StatelessWidget {
  const _InstallCommand();

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiTouchFeedback(
      onTap: () => CodeBlock.copy(context, DemosScreen.installCommand),
      borderRadius: theme.dimens.borderRadius,
      tooltip: 'Copy ${DemosScreen.installCommand}',
      child: ImpaktfullUiContainer(
        borderRadius: theme.dimens.borderRadius,
        border: Border.all(color: theme.colors.border),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        child: ImpaktfullUiAutoLayout.horizontal(
          spacing: 10,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              '\$ ${DemosScreen.installCommand}',
              style: CodeBlock.codeStyle(theme),
            ),
            ImpaktfullUiAssetWidget(
              asset: ImpaktfullUiAsset.icon(PhosphorIcons.copy),
              color: theme.colors.textTertiary,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

class _DemoGrid extends StatelessWidget {
  final int columns;

  const _DemoGrid({required this.columns});

  @override
  Widget build(BuildContext context) {
    const spacing = 24.0;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;
        return ImpaktfullUiWrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final demo in Demo.values) ...[
              SizedBox(width: width, child: _DemoCard(demo: demo)),
            ],
          ],
        );
      },
    );
  }
}

class _DemoCard extends StatelessWidget {
  final Demo demo;

  const _DemoCard({required this.demo});

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return Semantics(
      button: true,
      label: 'Open the ${demo.title} demo',
      child: ImpaktfullUiCard(
        padding: EdgeInsets.zero,
        onTap: () => ImpaktfullUiNavigator.instance.goToDemo(demo),
        child: ImpaktfullUiAutoLayout.vertical(
          children: [
            AspectRatio(
              aspectRatio: 16 / 10,
              child: ColoredBox(
                color: theme.colors.canvas,
                child: DemoThumbnail(child: demo.build(context)),
              ),
            ),
            const ImpaktfullUiDivider(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: ImpaktfullUiAutoLayout.vertical(
                spacing: 12,
                children: [
                  ImpaktfullUiAutoLayout.horizontal(
                    spacing: 12,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ImpaktfullUiContainer(
                        width: 36,
                        height: 36,
                        color: theme.colors.card2,
                        borderRadius: theme.dimens.borderRadius,
                        child: Center(
                          child: ImpaktfullUiAssetWidget(
                            asset: demo.icon,
                            color: theme.colors.text,
                            size: 18,
                          ),
                        ),
                      ),
                      Expanded(
                        child: ImpaktfullUiAutoLayout.vertical(
                          children: [
                            Text(
                              demo.title,
                              style: theme.textStyles.onCard.display.extraSmall,
                            ),
                            Text(
                              demo.category,
                              style: theme.textStyles.onCardTertiary.text.small,
                            ),
                          ],
                        ),
                      ),
                      ImpaktfullUiAssetWidget(
                        asset: ImpaktfullUiAsset.icon(
                          PhosphorIcons.arrowRight,
                          matchTextDirection: true,
                        ),
                        color: theme.colors.textTertiary,
                        size: 18,
                      ),
                    ],
                  ),
                  Text(
                    demo.tagline,
                    style: theme.textStyles.onCardSecondary.text.small,
                  ),
                  ExcludeSemantics(
                    child: ImpaktfullUiWrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        for (final component in demo.components) ...[
                          ImpaktfullUiBadge(
                            type: ImpaktfullUiBadgeType.neutral,
                            title: component,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
