import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/finance/finance_demo.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_demo.dart';
import 'package:impaktfull_ui_example/src/demos/workspace/workspace_demo.dart';
import 'package:impaktfull_ui_example/src/screen/showcase/showcase_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// A made-up product built with nothing but the components of impaktfull_ui.
///
/// Where the demos are used outside the app:
/// - README.md, "Built with impaktfull_ui": a screenshot of every demo
///   (`docs/assets/readme/demos/<slug>.png`, rendered by
///   `example/tool/readme_screenshots.dart` through
///   `tool/readme/build_readme_images.sh`), linked to `/#/demos/<slug>` of
///   the live demo. The [slug] is part of those links: do not rename it, and
///   run the script again when a demo changes how it looks.
/// - The landing page of the app shows a live thumbnail of each.
///
/// Every demo fills the space it is given and is responsive on the size of
/// that space: `DemoViewport` hands it a `MediaQuery` of its own size, so
/// `ImpaktfullUiResponsiveLayout` (and `MediaQuery.sizeOf`) inside a demo
/// see the frame and not the window.
enum Demo {
  brewline(
    slug: 'brewline',
    title: 'Brewline',
    category: 'Subscription commerce',
    tagline: 'The back office of a coffee subscription: revenue, orders, '
        'settings and the sign-up of a new roaster.',
    components: [
      'Sidebar navigation',
      'Metric',
      'Line chart',
      'Table',
      'Segmented control',
      'Switch list item',
    ],
  ),
  fernbank(
    slug: 'fernbank',
    title: 'Fernbank',
    category: 'Banking',
    tagline: 'A personal bank: balances, cards, spending by category and '
        'every transaction, searchable and filterable.',
    components: [
      'Bar chart',
      'Pie chart',
      'Table',
      'Popover',
      'Range slider',
      'Button group',
    ],
  ),
  tandem(
    slug: 'tandem',
    title: 'Tandem',
    category: 'Project management',
    tagline: 'A team workspace: projects, a task board, filters, context '
        'menus and a command menu for everything.',
    components: [
      'Breadcrumbs',
      'Context menu',
      'Action menu',
      'Popover',
      'Kbd',
      'Command menu',
    ],
  ),
  harbor(
    slug: 'harbor',
    title: 'Harbor & Pine',
    category: 'Travel booking',
    tagline: 'Book a cabin by the water: dates, guests, reviews and a chat '
        'with your host.',
    components: [
      'Date picker',
      'Rating',
      'Chat',
      'Tag input field',
      'Number input',
      'Stepper',
    ],
  );

  /// The last segment of the route of the demo: `/demos/<slug>`.
  final String slug;
  final String title;

  /// The kind of product, shown above the [title].
  final String category;

  /// One sentence about the product.
  final String tagline;

  /// The components that stand out in the demo, shown on its card.
  final List<String> components;

  const Demo({
    required this.slug,
    required this.title,
    required this.category,
    required this.tagline,
    required this.components,
  });

  String get route => '/demos/$slug';

  ImpaktfullUiAsset get icon => ImpaktfullUiAsset.icon(switch (this) {
        Demo.brewline => PhosphorIcons.coffee,
        Demo.fernbank => PhosphorIcons.bank,
        Demo.tandem => PhosphorIcons.kanban,
        Demo.harbor => PhosphorIcons.tent,
      });

  /// The product itself. It fills the constraints it is given.
  Widget build(BuildContext context) => switch (this) {
        Demo.brewline => const ShowcaseScreen(),
        Demo.fernbank => const FinanceDemo(),
        Demo.tandem => const WorkspaceDemo(),
        Demo.harbor => const StaysDemo(),
      };

  static Demo? bySlug(String slug) {
    for (final demo in values) {
      if (demo.slug == slug) return demo;
    }
    return null;
  }
}
