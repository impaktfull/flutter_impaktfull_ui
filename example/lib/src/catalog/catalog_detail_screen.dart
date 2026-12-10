import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/app.dart';
import 'package:impaktfull_ui_example/src/catalog/catalog.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/playground_view.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/preview_canvas.dart';
import 'package:impaktfull_ui_example/src/catalog/variants_view.dart';
import 'package:impaktfull_ui_example/src/navigator/navigator.dart';
import 'package:impaktfull_ui_example/src/shell/app_shell.dart';
import 'package:impaktfull_ui_example/src/util/themes.dart';
import 'package:impaktfull_ui_example/src/widget/code/code_block.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

/// One component: what it is, a live playground with the code of what it
/// shows, and its variants. Every preview can be switched to light or dark
/// and to right-to-left without changing the theme of the app.
class CatalogDetailScreen extends StatefulWidget {
  final CatalogEntry entry;

  const CatalogDetailScreen({
    required this.entry,
    super.key,
  });

  @override
  State<CatalogDetailScreen> createState() => _CatalogDetailScreenState();
}

class _CatalogDetailScreenState extends State<CatalogDetailScreen> {
  Brightness? _brightness;
  var _isRtl = false;

  @override
  Widget build(BuildContext context) {
    final isWide = AppShell.isWide(context);
    final body = LayoutBuilder(
      builder: (context, constraints) {
        final padding = constraints.maxWidth >= 600 ? 40.0 : 16.0;
        return ImpaktfullUiListView(
          padding: EdgeInsets.fromLTRB(
            padding,
            isWide ? 40 : 16,
            padding,
            padding,
          ),
          spacing: 32,
          children: [
            _DetailHeader(entry: widget.entry, isWide: isWide),
            ..._buildContent(context, isSplit: constraints.maxWidth >= 900),
          ],
        );
      },
    );
    if (isWide) return ImpaktfullUiScreen(child: body);
    return ImpaktfullUiAdaptiveScreen(
      title: widget.entry.name,
      onBackTapped: () =>
          ImpaktfullUiNavigator.instance.goBackOrHome('/catalog'),
      actions: [appearanceActionItem(context)],
      builder: (context) => body,
    );
  }

  List<Widget> _buildContent(BuildContext context, {required bool isSplit}) {
    final entry = widget.entry;
    final preview = _PreviewSettings(
      theme: _previewTheme(context),
      isRtl: _isRtl,
      toolbar: PreviewToolbar(
        isDark: _isDark(context),
        isRtl: _isRtl,
        onDarkChanged: (isDark) => setState(
          () => _brightness = isDark ? Brightness.dark : Brightness.light,
        ),
        onRtlChanged: (isRtl) => setState(() => _isRtl = isRtl),
      ),
    );
    final playground = entry.playground;
    final item = entry.item;
    final snippet = entry.snippet;
    return [
      if (playground != null) ...[
        _Section(
          title: 'Playground',
          subtitle: 'Change the parameters, the code follows.',
          child: PlaygroundView(
            key: ValueKey(entry.slug),
            playground: playground(),
            previewTheme: preview.theme,
            isRtl: preview.isRtl,
            toolbar: preview.toolbar,
            isSplit: isSplit,
          ),
        ),
      ] else if (entry.preview != null) ...[
        _Section(
          title: 'Preview',
          child: PreviewCanvas(
            theme: preview.theme,
            isRtl: preview.isRtl,
            toolbar: preview.toolbar,
            child: Builder(builder: entry.preview!),
          ),
        ),
        if (snippet != null) ...[
          _Section(title: 'Usage', child: CodeBlock(code: snippet)),
        ],
      ],
      if (item != null) ...[
        _Section(
          title: 'Variants',
          subtitle: playground == null
              ? 'Open the parameters of a variant to change it.'
              : 'Every variant of the component library.',
          child: VariantsView(
            key: ValueKey('variants-${entry.slug}'),
            item: item,
            previewTheme: preview.theme,
            isRtl: preview.isRtl,
            toolbar: playground == null ? preview.toolbar : null,
            isSplit: isSplit,
          ),
        ),
      ],
      if (playground == null && entry.preview == null && snippet != null) ...[
        _Section(title: 'Usage', child: CodeBlock(code: snippet)),
      ],
    ];
  }

  bool _isDark(BuildContext context) =>
      (_brightness ?? ImpaktfullUiTheme.of(context).brightness) ==
      Brightness.dark;

  /// The light or the dark variant of the theme of the app. A theme without
  /// a dark variant previews the default themes instead.
  ImpaktfullUiTheme _previewTheme(BuildContext context) {
    final app = MyApp.of(context);
    final darkTheme = app.darkTheme;
    final (light, dark) = darkTheme == null
        ? (_brightness == null
            ? (app.lightTheme, app.lightTheme)
            : ExampleThemes.defaultPair)
        : (app.lightTheme, darkTheme);
    return _isDark(context) ? dark : light;
  }
}

class _PreviewSettings {
  final ImpaktfullUiTheme theme;
  final bool isRtl;
  final PreviewToolbar toolbar;

  const _PreviewSettings({
    required this.theme,
    required this.isRtl,
    required this.toolbar,
  });
}

class _DetailHeader extends StatelessWidget {
  final CatalogEntry entry;
  final bool isWide;

  const _DetailHeader({required this.entry, required this.isWide});

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final docUrl = entry.docUrl;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 760),
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 12,
        children: [
          if (isWide) ...[
            ImpaktfullUiBreadcrumbs(
              items: [
                ImpaktfullUiBreadcrumbItem(
                  title: 'Catalog',
                  onTap: () => ImpaktfullUiNavigator.instance.goToCatalog(),
                ),
                ImpaktfullUiBreadcrumbItem(title: entry.group.title),
              ],
            ),
            Semantics(
              header: true,
              child: Text(
                entry.name,
                style: theme.textStyles.onCanvas.display.extraLarge,
              ),
            ),
          ] else ...[
            Text(
              entry.group.title.toUpperCase(),
              style: theme.textStyles.onCanvasTertiary.text.extraSmall
                  .copyWith(fontFamily: 'GeistMono', letterSpacing: 0.6),
            ),
          ],
          SelectableText(
            entry.title,
            style: theme.textStyles.onCanvasSecondary.text.small.copyWith(
              fontFamily: 'GeistMono',
            ),
          ),
          Text(
            entry.description,
            style: theme.textStyles.onCanvasTertiary.text.medium,
          ),
          if (docUrl != null) ...[
            const SizedBox(height: 4),
            ImpaktfullUiAutoLayout.horizontal(
              spacing: 8,
              children: [
                ImpaktfullUiButton(
                  type: ImpaktfullUiButtonType.secondaryGrey,
                  size: ImpaktfullUiButtonSize.small,
                  title: 'Docs',
                  leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.bookOpen),
                  trailingAsset:
                      ImpaktfullUiAsset.icon(PhosphorIcons.arrowUpRight),
                  tooltip: docUrl,
                  onTap: () => launchUrl(Uri.parse(docUrl)),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;

  const _Section({required this.title, required this.child, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final subtitle = this.subtitle;
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        Semantics(
          header: true,
          child: ImpaktfullUiAutoLayout.vertical(
            spacing: 4,
            children: [
              Text(title, style: theme.textStyles.onCanvas.display.extraSmall),
              if (subtitle != null) ...[
                Text(
                  subtitle,
                  style: theme.textStyles.onCanvasTertiary.text.small,
                ),
              ],
            ],
          ),
        ),
        child,
      ],
    );
  }
}
