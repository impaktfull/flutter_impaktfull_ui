import 'package:flutter/scheduler.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/app.dart';
import 'package:impaktfull_ui_example/src/navigator/navigator.dart';
import 'package:impaktfull_ui_example/src/shell/app_section.dart';
import 'package:impaktfull_ui_example/src/shell/app_shell.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_builder_controller.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_preview.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_recipe.dart';
import 'package:impaktfull_ui_example/src/theme_gallery/curated_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The theme gallery: the [CuratedTheme]s, each with a live preview, to
/// apply to the whole app or to open in the theme builder.
class ThemeGalleryScreen extends StatefulWidget {
  const ThemeGalleryScreen({super.key});

  @override
  State<ThemeGalleryScreen> createState() => _ThemeGalleryScreenState();
}

class _ThemeGalleryScreenState extends State<ThemeGalleryScreen> {
  final _controller = ThemeBuilderController.instance;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (!mounted) return;
    // A screen that is built on top (the theme builder, opened on a link)
    // can change the recipe while the frame is being built.
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
      return;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isWide = AppShell.isWide(context);
    final body = LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final padding = width >= 600 ? 40.0 : 16.0;
        final columns = switch (width) {
          >= 1100 => 3,
          >= 640 => 2,
          _ => 1,
        };
        return ImpaktfullUiListView(
          padding: EdgeInsets.fromLTRB(
            padding,
            isWide ? 48 : 24,
            padding,
            padding,
          ),
          spacing: 32,
          children: [
            if (isWide) const _GalleryHeader(),
            if (!isWide) const _GalleryIntro(),
            _ThemeGrid(columns: columns),
          ],
        );
      },
    );
    if (isWide) return ImpaktfullUiScreen(child: body);
    return ImpaktfullUiAdaptiveScreen(
      title: 'Themes',
      actions: [appearanceActionItem(context)],
      builder: (context) => body,
    );
  }
}

class _GalleryHeader extends StatelessWidget {
  const _GalleryHeader();

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 760),
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 12,
        children: [
          Semantics(
            header: true,
            child: Text(
              'Themes',
              style: theme.textStyles.onCanvas.display.large,
            ),
          ),
          const _GalleryIntro(),
        ],
      ),
    );
  }
}

class _GalleryIntro extends StatelessWidget {
  const _GalleryIntro();

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        Text(
          'Named themes, each a few tokens on top of a base theme. Apply one '
          'to the whole app, or customize it in the theme builder and share '
          'the link.',
          style: theme.textStyles.onCanvasTertiary.text.large,
        ),
        ImpaktfullUiWrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.secondaryGrey,
              title: 'Start from scratch',
              leadingAsset: AppSection.themeBuilder.icon(),
              onTap: () => ImpaktfullUiNavigator.instance
                  .goToThemeBuilderWith(ThemeRecipe.defaults),
            ),
          ],
        ),
      ],
    );
  }
}

class _ThemeGrid extends StatelessWidget {
  final int columns;

  const _ThemeGrid({required this.columns});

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
            for (final theme in CuratedTheme.all) ...[
              SizedBox(width: width, child: ThemeGalleryCard(theme: theme)),
            ],
          ],
        );
      },
    );
  }
}

/// A [CuratedTheme] with a live preview in the brightness of the app (or
/// its only one), its name, what makes it, and "Customize" and "Apply".
class ThemeGalleryCard extends StatelessWidget {
  final CuratedTheme theme;

  const ThemeGalleryCard({
    required this.theme,
    super.key,
  });

  static const _descriptionLines = 2;

  static double _lineHeight(TextStyle style) =>
      (style.fontSize ?? 14) * (style.height ?? 1.4);

  /// The themes the previews show, built once per recipe and brightness.
  static final _themes = <(ThemeRecipe, Brightness), ImpaktfullUiTheme>{};

  static ImpaktfullUiTheme _themeOf(
          ThemeRecipe recipe, Brightness brightness) =>
      _themes.putIfAbsent(
        (recipe, brightness),
        () => recipe.buildTheme(brightness),
      );

  @override
  Widget build(BuildContext context) {
    final appTheme = ImpaktfullUiTheme.of(context);
    final controller = ThemeBuilderController.instance;
    final recipe = theme.recipe;
    final brightness = switch (recipe.appearance) {
      ThemeAppearance.light => Brightness.light,
      ThemeAppearance.dark => Brightness.dark,
      ThemeAppearance.both => appTheme.brightness,
    };
    final isApplied = controller.isAppliedRecipe(recipe);
    final isCurrent = isApplied || (!controller.isApplied && recipe.isDefault);
    return Semantics(
      container: true,
      label: '${theme.name} theme',
      child: ImpaktfullUiCard(
        padding: EdgeInsets.zero,
        child: ImpaktfullUiAutoLayout.vertical(
          children: [
            ThemeCardPreview(theme: _themeOf(recipe, brightness)),
            const ImpaktfullUiDivider(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: ImpaktfullUiAutoLayout.vertical(
                spacing: 12,
                children: [
                  ImpaktfullUiAutoLayout.horizontal(
                    spacing: 8,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          theme.name,
                          style: appTheme.textStyles.onCard.display.extraSmall,
                        ),
                      ),
                      if (isCurrent) ...[
                        const ImpaktfullUiBadge(
                          type: ImpaktfullUiBadgeType.primary,
                          title: 'Applied',
                        ),
                      ],
                    ],
                  ),
                  // Two lines, so the cards of a row line up.
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: _descriptionLines *
                          _lineHeight(
                            appTheme.textStyles.onCardSecondary.text.small,
                          ),
                    ),
                    child: Text(
                      theme.description,
                      style: appTheme.textStyles.onCardSecondary.text.small,
                    ),
                  ),
                  ImpaktfullUiWrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final trait in theme.traits) ...[
                        ImpaktfullUiBadge(
                          type: ImpaktfullUiBadgeType.neutral,
                          title: trait,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  ImpaktfullUiWrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ImpaktfullUiButton(
                        type: ImpaktfullUiButtonType.secondaryGrey,
                        title: 'Customize',
                        leadingAsset:
                            ImpaktfullUiAsset.icon(PhosphorIcons.paintBrush),
                        onTap: () => _customize(context),
                      ),
                      if (isApplied) ...[
                        ImpaktfullUiButton(
                          type: ImpaktfullUiButtonType.tertiaryGrey,
                          title: 'Reset',
                          leadingAsset: ImpaktfullUiAsset.icon(
                            PhosphorIcons.arrowCounterClockwise,
                          ),
                          onTap: () => _reset(context),
                        ),
                      ] else if (!isCurrent) ...[
                        ImpaktfullUiButton(
                          type: ImpaktfullUiButtonType.tertiaryGrey,
                          title: 'Apply',
                          leadingAsset:
                              ImpaktfullUiAsset.icon(PhosphorIcons.check),
                          onTap: () => _apply(context),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Opens the theme builder on this theme. When a theme is applied to the
  /// whole app the builder keeps applying its recipe, so this one is applied.
  void _customize(BuildContext context) {
    final controller = ThemeBuilderController.instance;
    if (controller.isApplied) {
      controller.apply(MyApp.of(context), theme.recipe);
    } else {
      controller.recipe = theme.recipe;
    }
    ImpaktfullUiNavigator.instance.goToThemeBuilderWith(theme.recipe);
  }

  void _apply(BuildContext context) {
    ThemeBuilderController.instance.apply(MyApp.of(context), theme.recipe);
    ImpaktfullUiNotification.show(
      context: context,
      title: '${theme.name} is applied',
      subtitle: 'The demos and the catalog now use it.',
      type: ImpaktfullUiNotificationType.success,
    );
  }

  void _reset(BuildContext context) {
    ThemeBuilderController.instance.unapply(MyApp.of(context));
  }
}
