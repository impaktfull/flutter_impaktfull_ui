import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/app.dart';
import 'package:impaktfull_ui_example/src/navigator/navigator.dart';
import 'package:impaktfull_ui_example/src/shell/app_section.dart';
import 'package:impaktfull_ui_example/src/shell/app_shell.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_builder_controller.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_preview.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_recipe.dart';
import 'package:impaktfull_ui_example/src/widget/code/code_block.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

export 'package:impaktfull_ui_example/src/theme_builder/theme_builder_controller.dart';

/// Pick an accent, a base, a radius, a font and light or dark, see the
/// result in a sample app and copy the shortest code that builds it.
class ThemeBuilderScreen extends StatefulWidget {
  /// The query of the route (`/theme-builder?accent=0ea5e9`), a shared
  /// theme.
  final Map<String, String> query;

  const ThemeBuilderScreen({
    this.query = const {},
    super.key,
  });

  @override
  State<ThemeBuilderScreen> createState() => _ThemeBuilderScreenState();
}

class _ThemeBuilderScreenState extends State<ThemeBuilderScreen> {
  final _controller = ThemeBuilderController.instance;

  /// Which variant the preview shows when the recipe has both.
  Brightness? _previewBrightness;

  ThemeRecipe get _recipe => _controller.recipe;

  @override
  void initState() {
    super.initState();
    if (widget.query.isNotEmpty) {
      final recipe = ThemeRecipe.fromQuery(widget.query);
      final isChanged = recipe != _controller.recipe;
      _controller.recipe = recipe;
      // A link opened while a theme is applied: the app follows it.
      if (isChanged && _controller.isApplied) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _controller.apply(MyApp.of(context), recipe);
        });
      }
    } else if (!_recipe.isDefault) {
      // Back in the builder from another section: the address bar shares
      // the recipe again.
      WidgetsBinding.instance.addPostFrameCallback((_) => _updateUrl(_recipe));
    }
    _controller.addListener(_onChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isWide = AppShell.isWide(context);
    final controls = _ThemeControls(
      recipe: _recipe,
      isApplied: _controller.isApplied,
      onChanged: _onRecipeChanged,
      onAppliedChanged: _onAppliedChanged,
      onCopyLinkTapped: _copyLink,
      onExportTapped: _exportJson,
      onImportTapped: _importJson,
    );
    final output = _buildOutput(context);
    if (!isWide) {
      return ImpaktfullUiAdaptiveScreen(
        title: 'Theme builder',
        actions: [appearanceActionItem(context)],
        builder: (context) => ImpaktfullUiListView(
          padding: const EdgeInsets.all(16),
          spacing: 24,
          children: [
            const _StartFromThemeButton(),
            controls,
            output,
          ],
        ),
      );
    }
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiScreen(
      child: ImpaktfullUiAutoLayout.horizontal(
        children: [
          ImpaktfullUiContainer(
            width: 360,
            color: theme.colors.card,
            child: ImpaktfullUiListView(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
              spacing: 24,
              children: [
                ImpaktfullUiAutoLayout.vertical(
                  spacing: 4,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        'Theme builder',
                        style: theme.textStyles.onCard.display.small,
                      ),
                    ),
                    Text(
                      'Pick a few tokens, see them on real components and '
                      'copy the code. Only what you change ends up in it.',
                      style: theme.textStyles.onCardTertiary.text.small,
                    ),
                    const SizedBox(height: 12),
                    const _StartFromThemeButton(),
                  ],
                ),
                controls,
              ],
            ),
          ),
          const ImpaktfullUiDivider(vertical: true),
          Expanded(
            child: ImpaktfullUiListView(
              padding: const EdgeInsets.all(32),
              children: [output],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOutput(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final recipe = _recipe;
    final brightness = switch (recipe.appearance) {
      ThemeAppearance.light => Brightness.light,
      ThemeAppearance.dark => Brightness.dark,
      ThemeAppearance.both => _previewBrightness ?? theme.brightness,
    };
    final fonts = recipe.requiredFonts;
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        ImpaktfullUiAutoLayout.horizontal(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                'Preview',
                style: theme.textStyles.onCanvas.display.extraSmall,
              ),
            ),
            if (recipe.appearance == ThemeAppearance.both) ...[
              SizedBox(
                width: 180,
                child: ImpaktfullUiSegmentedControl<Brightness>(
                  value: brightness,
                  items: const [Brightness.light, Brightness.dark],
                  titleBuilder: (context, item) =>
                      item == Brightness.light ? 'Light' : 'Dark',
                  onChanged: (value) =>
                      setState(() => _previewBrightness = value),
                ),
              ),
            ],
          ],
        ),
        ThemePreview(theme: recipe.buildTheme(brightness)),
        const SizedBox(height: 8),
        Text(
          'Code',
          style: theme.textStyles.onCanvas.display.extraSmall,
        ),
        CodeBlock(
          title: 'main.dart',
          code: recipe.code(),
          footer: fonts.isEmpty
              ? 'Uses the font of the platform: no font to bundle.'
              : 'Declare ${fonts.join(' and ')} in the fonts of your '
                  'pubspec.yaml (both are free, under the SIL Open Font '
                  'License).',
        ),
      ],
    );
  }

  void _onRecipeChanged(ThemeRecipe recipe) {
    _controller.recipe = recipe;
    _updateUrl(recipe);
    if (_controller.isApplied) _controller.apply(MyApp.of(context), recipe);
  }

  void _onAppliedChanged(bool value) {
    final app = MyApp.of(context);
    if (value) {
      _controller.apply(app, _recipe);
    } else {
      _controller.unapply(app);
    }
  }

  Future<void> _copyLink() async {
    await Clipboard.setData(
      ClipboardData(text: ThemeBuilderController.shareUrl(_recipe)),
    );
    if (!mounted) return;
    ImpaktfullUiNotification.show(
      context: context,
      title: 'Link copied',
      subtitle: 'It opens the theme builder on this theme.',
      type: ImpaktfullUiNotificationType.success,
    );
  }

  void _exportJson() {
    ImpaktfullUiModal.show<void>(
      context: context,
      builder: (context) => ImpaktfullUiModal(
        title: 'Export JSON',
        subtitle: 'The choices of this theme. Paste them in "Import JSON" to '
            'continue later, or share them with your team.',
        width: 480,
        primaryActionTitle: 'Done',
        onPrimaryActionTapped: () => Navigator.of(context).pop(),
        child: CodeBlock(title: 'theme.json', code: _recipe.toPrettyJson()),
      ),
    );
  }

  Future<void> _importJson() async {
    final recipe = await ImpaktfullUiModal.show<ThemeRecipe>(
      context: context,
      builder: (context) => const _ImportJsonModal(),
    );
    if (recipe == null || !mounted) return;
    _onRecipeChanged(recipe);
    ImpaktfullUiNotification.show(
      context: context,
      title: 'Theme imported',
      type: ImpaktfullUiNotificationType.success,
    );
  }

  /// Keeps the address bar on the web in line with the recipe, so the link
  /// shares the theme.
  void _updateUrl(ThemeRecipe recipe) {
    if (!kIsWeb) return;
    SystemNavigator.routeInformationUpdated(
      uri: Uri.parse(recipe.route),
      replace: true,
    );
  }
}

/// "Start from a theme": the theme gallery.
class _StartFromThemeButton extends StatelessWidget {
  const _StartFromThemeButton();

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiButton(
      type: ImpaktfullUiButtonType.secondaryGrey,
      title: 'Start from a theme',
      leadingAsset: AppSection.themes.icon(),
      fullWidth: true,
      onTap: () => ImpaktfullUiNavigator.instance.goToThemes(),
    );
  }
}

/// Paste the JSON of "Export JSON" (or a link) and import it. Pops with the
/// recipe.
class _ImportJsonModal extends StatefulWidget {
  const _ImportJsonModal();

  @override
  State<_ImportJsonModal> createState() => _ImportJsonModalState();
}

class _ImportJsonModalState extends State<_ImportJsonModal> {
  var _text = '';
  String? _error;

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiModal(
      title: 'Import JSON',
      subtitle: 'Paste the JSON of "Export JSON", or a link to a theme.',
      width: 480,
      actions: [
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.secondaryGrey,
          title: 'Cancel',
          onTap: () => Navigator.of(context).pop(),
        ),
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.primary,
          title: 'Import theme',
          onTap: _import,
        ),
      ],
      child: ImpaktfullUiInputField(
        label: 'Theme',
        placeholder: '{"v":1,"accent":"0ea5e9","palette":"slate"}',
        value: _text,
        multiline: true,
        maxLines: 8,
        autofocus: true,
        autocorrect: false,
        error: _error,
        onChanged: (value) => setState(() {
          _text = value;
          _error = null;
        }),
      ),
    );
  }

  void _import() {
    final recipe = ThemeRecipe.tryParse(_text);
    if (recipe == null) {
      setState(() => _error = _text.trim().isEmpty
          ? 'Paste the JSON of a theme first.'
          : 'This is not a theme: paste the JSON of "Export JSON" or a '
              'link of the theme builder.');
      return;
    }
    Navigator.of(context).pop(recipe);
  }
}

/// A preset accent of the palette of the theme builder.
class _Swatch {
  final String name;
  final Color color;

  const _Swatch(this.name, this.color);
}

class _ThemeControls extends StatelessWidget {
  final ThemeRecipe recipe;
  final bool isApplied;
  final ValueChanged<ThemeRecipe> onChanged;
  final ValueChanged<bool> onAppliedChanged;
  final VoidCallback onCopyLinkTapped;
  final VoidCallback onExportTapped;
  final VoidCallback onImportTapped;

  const _ThemeControls({
    required this.recipe,
    required this.isApplied,
    required this.onChanged,
    required this.onAppliedChanged,
    required this.onCopyLinkTapped,
    required this.onExportTapped,
    required this.onImportTapped,
  });

  static const _swatches = [
    _Swatch('Sky', Color(0xFF0EA5E9)),
    _Swatch('Blue', Color(0xFF2563EB)),
    _Swatch('Teal', Color(0xFF0D9488)),
    _Swatch('Green', Color(0xFF16A34A)),
    _Swatch('Amber', Color(0xFFD97706)),
    _Swatch('Orange', Color(0xFFEA580C)),
    _Swatch('Rose', Color(0xFFE11D48)),
    _Swatch('Pink', Color(0xFFDB2777)),
  ];

  static const _radii = [0.0, 6.0, 10.0, 16.0, 24.0];

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final base = recipe.base;
    final defaultAccent =
        base.defaultAccent ?? recipe.buildTheme(theme.brightness).colors.accent;
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 24,
      children: [
        _ControlGroup(
          title: 'Start from',
          child: ImpaktfullUiSegmentedControl<ThemeBase>(
            value: base,
            items: ThemeBase.values,
            titleBuilder: (context, item) => item.title,
            onChanged: (value) => onChanged(recipe.copyWith(base: value)),
          ),
        ),
        _ControlGroup(
          title: 'Accent',
          note: base.isCustomizable
              ? 'The primary button, selection and focus.'
              : 'Ant Design sets its blue per component: it keeps it.',
          child: !base.isCustomizable
              ? null
              : ImpaktfullUiAutoLayout.vertical(
                  spacing: 12,
                  children: [
                    ImpaktfullUiWrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        _SwatchButton(
                          name: base == ThemeBase.impaktfull
                              ? 'impaktfull purple (default)'
                              : 'Neutral (default)',
                          color: defaultAccent,
                          isSelected: recipe.accent == null,
                          onTap: () =>
                              onChanged(recipe.copyWith(resetAccent: true)),
                        ),
                        for (final swatch in _swatches) ...[
                          _SwatchButton(
                            name: swatch.name,
                            color: swatch.color,
                            isSelected: recipe.accent?.toARGB32() ==
                                swatch.color.toARGB32(),
                            onTap: () => onChanged(
                              recipe.copyWith(accent: swatch.color),
                            ),
                          ),
                        ],
                      ],
                    ),
                    ImpaktfullUiColorInputField(
                      // A new field when the accent changes elsewhere, so
                      // the hex in the field follows the swatches.
                      key: ValueKey(
                        '${base.name}-${recipe.accent?.toARGB32()}',
                      ),
                      label: 'Any colour',
                      initialColor: recipe.accent ?? defaultAccent,
                      onChanged: (color) => onChanged(
                        recipe.copyWith(accent: color.withValues(alpha: 1)),
                      ),
                    ),
                  ],
                ),
        ),
        _ControlGroup(
          title: 'Palette',
          note: base.hasPalettesAndLooks
              ? 'The colour of the canvas, the cards, the borders and the text.'
              : '${base.title} keeps the neutral surfaces of its design '
                  'system.',
          child: !base.hasPalettesAndLooks
              ? null
              : ImpaktfullUiWrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final palette in ThemePalette.values) ...[
                      _PaletteButton(
                        palette: palette,
                        isSelected: recipe.resolvedPalette == palette,
                        onTap: () =>
                            onChanged(recipe.copyWith(palette: palette)),
                      ),
                    ],
                  ],
                ),
        ),
        _ControlGroup(
          title: 'Look',
          note: base.hasPalettesAndLooks
              ? recipe.resolvedLook.description
              : '${base.title} keeps the corners and shadows of its design '
                  'system.',
          child: !base.hasPalettesAndLooks
              ? null
              : ImpaktfullUiSegmentedControl<ThemeLook>(
                  value: recipe.resolvedLook,
                  items: ThemeLook.values,
                  titleBuilder: (context, item) => item.title,
                  // A look comes with its radius: a radius of its own is
                  // picked again after it.
                  onChanged: (value) => onChanged(
                    recipe.copyWith(look: value, resetRadius: true),
                  ),
                ),
        ),
        _ControlGroup(
          title: 'Corner radius',
          note: !base.isCustomizable
              ? 'Ant Design keeps its radius of 6.'
              : recipe.look != null
                  ? 'The radius of a control, ${recipe.defaultRadius.round()} '
                      'in the ${recipe.look!.title} look. Cards and dialogs '
                      'follow.'
                  : 'The radius of a control. Cards and dialogs follow.',
          child: !base.isCustomizable
              ? null
              : ImpaktfullUiSegmentedControl<double>(
                  value: recipe.resolvedRadius,
                  // A radius from a shared link is one of the choices too.
                  items: ({..._radii, recipe.resolvedRadius}.toList()..sort()),
                  titleBuilder: (context, item) => item.round().toString(),
                  onChanged: (value) =>
                      onChanged(recipe.copyWith(radius: value)),
                ),
        ),
        _ControlGroup(
          title: 'Font',
          child: ImpaktfullUiSegmentedControl<ThemeFont>(
            value: recipe.resolvedFont,
            items: ThemeFont.values,
            titleBuilder: (context, item) => item.title,
            onChanged: (value) => onChanged(recipe.copyWith(font: value)),
          ),
        ),
        _ControlGroup(
          title: 'Appearance',
          child: ImpaktfullUiSegmentedControl<ThemeAppearance>(
            value: recipe.appearance,
            items: ThemeAppearance.values,
            titleBuilder: (context, item) => item.title,
            onChanged: (value) => onChanged(recipe.copyWith(appearance: value)),
          ),
        ),
        const ImpaktfullUiDivider(),
        ImpaktfullUiSwitchListItem(
          title: 'Apply to the whole app',
          subtitle: 'See the demos and the catalog in your theme',
          value: isApplied,
          onChanged: onAppliedChanged,
        ),
        _ControlGroup(
          title: 'Share',
          note: 'The link opens the theme builder on this theme. The JSON '
              'keeps it for later.',
          child: ImpaktfullUiAutoLayout.vertical(
            spacing: 8,
            children: [
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.secondaryGrey,
                title: 'Copy link',
                leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.link),
                fullWidth: true,
                onTap: onCopyLinkTapped,
              ),
              ImpaktfullUiAutoLayout.horizontal(
                spacing: 8,
                children: [
                  Expanded(
                    child: ImpaktfullUiButton(
                      type: ImpaktfullUiButtonType.secondaryGrey,
                      title: 'Export JSON',
                      leadingAsset:
                          ImpaktfullUiAsset.icon(PhosphorIcons.downloadSimple),
                      fullWidth: true,
                      onTap: onExportTapped,
                    ),
                  ),
                  Expanded(
                    child: ImpaktfullUiButton(
                      type: ImpaktfullUiButtonType.secondaryGrey,
                      title: 'Import JSON',
                      leadingAsset:
                          ImpaktfullUiAsset.icon(PhosphorIcons.uploadSimple),
                      fullWidth: true,
                      onTap: onImportTapped,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (!recipe.isDefault) ...[
          ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.secondaryGrey,
            title: 'Start over',
            leadingAsset:
                ImpaktfullUiAsset.icon(PhosphorIcons.arrowCounterClockwise),
            fullWidth: true,
            onTap: () => onChanged(ThemeRecipe.defaults),
          ),
        ],
      ],
    );
  }
}

class _ControlGroup extends StatelessWidget {
  final String title;
  final String? note;
  final Widget? child;

  const _ControlGroup({
    required this.title,
    this.note,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 8,
      children: [
        Semantics(
          header: true,
          child: Text(
            title,
            style: theme.textStyles.onCard.text.small
                .copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        if (note != null) ...[
          Text(
            note!,
            style: theme.textStyles.onCardTertiary.text.extraSmall,
          ),
        ],
        if (child != null) ...[
          const SizedBox(height: 4),
          child!,
        ],
      ],
    );
  }
}

/// A round swatch of an accent, with a check when it is the accent.
class _SwatchButton extends StatelessWidget {
  final String name;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _SwatchButton({
    required this.name,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final onColor =
        color.computeLuminance() > 0.5 ? Colors.black : Colors.white;
    return Semantics(
      button: true,
      selected: isSelected,
      label: name,
      child: ImpaktfullUiTouchFeedback(
        onTap: onTap,
        tooltip: name,
        borderRadius: theme.dimens.borderRadiusCircle,
        child: ImpaktfullUiContainer(
          width: 28,
          height: 28,
          color: color,
          borderRadius: theme.dimens.borderRadiusCircle,
          border: Border.all(
            color: isSelected ? theme.colors.text : theme.colors.border,
            width: isSelected ? 2 : 1,
          ),
          child: isSelected
              ? Center(
                  child: ImpaktfullUiAssetWidget(
                    asset: ImpaktfullUiAsset.icon(PhosphorIcons.check),
                    color: onColor,
                    size: 16,
                  ),
                )
              : const SizedBox(),
        ),
      ),
    );
  }
}

/// A [ThemePalette] to pick: its light and dark canvas side by side and its
/// name, outlined when it is the palette.
class _PaletteButton extends StatelessWidget {
  final ThemePalette palette;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaletteButton({
    required this.palette,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final borderRadius = theme.dimens.borderRadius;
    return Semantics(
      button: true,
      selected: isSelected,
      label: '${palette.title} palette',
      child: ExcludeSemantics(
        child: ImpaktfullUiTouchFeedback(
          onTap: onTap,
          borderRadius: borderRadius,
          child: ImpaktfullUiContainer(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            borderRadius: borderRadius,
            color: isSelected ? theme.colors.card2 : null,
            border: Border.all(
              color: isSelected ? theme.colors.text : theme.colors.border,
              width: isSelected ? 1.5 : 1,
            ),
            child: ImpaktfullUiAutoLayout.horizontal(
              spacing: 8,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _PaletteSwatch(palette: palette),
                Text(
                  palette.title,
                  style: theme.textStyles.onCard.text.small
                      .copyWith(fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The [ThemePalette.swatch] on the light canvas of the palette, a dot in a
/// ring.
class _PaletteSwatch extends StatelessWidget {
  final ThemePalette palette;

  const _PaletteSwatch({required this.palette});

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiContainer(
      width: 20,
      height: 20,
      color: palette.light.card2,
      borderRadius: theme.dimens.borderRadiusCircle,
      border: Border.all(color: theme.colors.border),
      child: Center(
        child: ImpaktfullUiContainer(
          width: 10,
          height: 10,
          color: palette.swatch,
          borderRadius: theme.dimens.borderRadiusCircle,
          child: const SizedBox(),
        ),
      ),
    );
  }
}
