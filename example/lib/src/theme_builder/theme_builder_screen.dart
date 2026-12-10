import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/app.dart';
import 'package:impaktfull_ui_example/src/shell/app_shell.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_preview.dart';
import 'package:impaktfull_ui_example/src/theme_builder/theme_recipe.dart';
import 'package:impaktfull_ui_example/src/widget/code/code_block.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The choices of the theme builder, kept while the user visits the rest of
/// the app, and whether they are applied to the whole app.
class ThemeBuilderController extends ChangeNotifier {
  static final instance = ThemeBuilderController();

  var _recipe = ThemeRecipe.defaults;
  var _isApplied = false;

  ThemeRecipe get recipe => _recipe;

  bool get isApplied => _isApplied;

  set recipe(ThemeRecipe value) {
    if (value == _recipe) return;
    _recipe = value;
    notifyListeners();
  }

  set isApplied(bool value) {
    if (value == _isApplied) return;
    _isApplied = value;
    notifyListeners();
  }
}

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
      _controller.recipe = ThemeRecipe.fromQuery(widget.query);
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
    );
    final output = _buildOutput(context);
    if (!isWide) {
      return ImpaktfullUiAdaptiveScreen(
        title: 'Theme builder',
        actions: [appearanceActionItem(context)],
        builder: (context) => ImpaktfullUiListView(
          padding: const EdgeInsets.all(16),
          spacing: 24,
          children: [controls, output],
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
    if (_controller.isApplied) _apply(recipe);
  }

  void _onAppliedChanged(bool value) {
    _controller.isApplied = value;
    if (value) {
      _apply(_recipe);
    } else {
      MyApp.of(context).resetThemes();
    }
  }

  void _apply(ThemeRecipe recipe) {
    final app = MyApp.of(context);
    app.setThemes(
      light: recipe.buildTheme(Brightness.light),
      dark: recipe.buildTheme(Brightness.dark),
      themeMode: switch (recipe.appearance) {
        ThemeAppearance.light => ImpaktfullUiThemeMode.light,
        ThemeAppearance.dark => ImpaktfullUiThemeMode.dark,
        ThemeAppearance.both => app.themeMode,
      },
    );
  }

  /// Keeps the address bar on the web in line with the recipe, so the link
  /// shares the theme.
  void _updateUrl(ThemeRecipe recipe) {
    if (!kIsWeb) return;
    final query = recipe.toQuery();
    SystemNavigator.routeInformationUpdated(
      uri: Uri(
        path: '/theme-builder',
        queryParameters: query.isEmpty ? null : query,
      ),
      replace: true,
    );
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

  const _ThemeControls({
    required this.recipe,
    required this.isApplied,
    required this.onChanged,
    required this.onAppliedChanged,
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
          title: 'Corner radius',
          note: base.isCustomizable
              ? 'The radius of a control. Cards and dialogs follow.'
              : 'Ant Design keeps its radius of 6.',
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
