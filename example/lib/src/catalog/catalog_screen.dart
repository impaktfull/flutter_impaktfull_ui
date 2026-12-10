import 'dart:math' as math;

import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/building_block_library/config/building_block_library.dart';
import 'package:impaktfull_ui_example/src/building_block_library/config/building_block_library_item.dart';
import 'package:impaktfull_ui_example/src/catalog/catalog.dart';
import 'package:impaktfull_ui_example/src/catalog/playground/knob.dart';
import 'package:impaktfull_ui_example/src/navigator/navigator.dart';
import 'package:impaktfull_ui_example/src/shell/app_shell.dart';
import 'package:impaktfull_ui_example/src/widget/component/component_card.dart';
import 'package:material_ui/material_ui.dart';

/// Every component of impaktfull_ui, grouped like the documentation and
/// searchable by name and description, each with a live preview.
class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  /// The live preview of [entry] for a card: its playground with the initial
  /// knobs, its own preview, or the first widget of its first variant.
  static Widget previewOf(BuildContext context, CatalogEntry entry) {
    final playground = entry.playground?.call();
    if (playground != null) {
      return playground.build(
        context,
        KnobValues(playground.knobs),
        <T>(knob, value) {},
      );
    }
    final preview = entry.preview;
    if (preview != null) return preview(context);
    final item = entry.item;
    if (item == null) return const SizedBox();
    final variant = item.getComponentVariants().first;
    final widgets = variant.build(context, variant.inputs());
    return widgets.isEmpty ? const SizedBox() : widgets.first;
  }

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  var _query = '';
  CatalogGroup? _group;

  @override
  Widget build(BuildContext context) {
    final isWide = AppShell.isWide(context);
    final body = LayoutBuilder(
      builder: (context, constraints) => _buildList(
        context,
        width: constraints.maxWidth,
        isWide: isWide,
      ),
    );
    if (isWide) return ImpaktfullUiScreen(child: body);
    return ImpaktfullUiAdaptiveScreen(
      title: 'Catalog',
      actions: [appearanceActionItem(context)],
      builder: (context) => body,
    );
  }

  Widget _buildList(
    BuildContext context, {
    required double width,
    required bool isWide,
  }) {
    final padding = width >= 600 ? 40.0 : 16.0;
    final entries = Catalog.entries
        .where((entry) => _group == null || entry.group == _group)
        .where((entry) => entry.matches(_query))
        .toList();
    final buildingBlocks = _group == null
        ? BuildingBlockLibrary.instance.items
            .where((item) => _matchesBuildingBlock(item, _query))
            .toList()
        : <BuildingBlockLibraryItem>[];
    final columns = math.max(1, ((width - padding * 2 + 16) / 256).floor());
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(padding, isWide ? 48 : 16, padding, 0),
          sliver: SliverToBoxAdapter(
            child: _CatalogHeader(
              isWide: isWide,
              query: _query,
              group: _group,
              onQueryChanged: (query) => setState(() => _query = query),
              onGroupChanged: (group) => setState(() => _group = group),
            ),
          ),
        ),
        if (entries.isEmpty && buildingBlocks.isEmpty) ...[
          SliverPadding(
            padding: EdgeInsets.all(padding),
            sliver: SliverToBoxAdapter(
              child: ImpaktfullUiPlaceholder(
                asset: ImpaktfullUiTheme.of(context).assets.icons.search,
                title: 'No components match "$_query"',
                subtitle: _group == null
                    ? 'Try another word, like "chart", "menu" or "date".'
                    : 'Try another word, or search all the groups.',
                actions: [
                  ImpaktfullUiButton(
                    type: ImpaktfullUiButtonType.secondaryGrey,
                    title: 'Clear the search',
                    onTap: () => setState(() {
                      _query = '';
                      _group = null;
                    }),
                  ),
                ],
              ),
            ),
          ),
        ],
        for (final group in CatalogGroup.values) ...[
          ..._buildGroup(
            context,
            title: group.title,
            entries: entries.where((entry) => entry.group == group).toList(),
            padding: padding,
            columns: columns,
          ),
        ],
        if (buildingBlocks.isNotEmpty) ...[
          _buildSectionTitle(
            context,
            title: 'Building blocks',
            subtitle: 'Ready-made screens, composed of the components above',
            padding: padding,
          ),
          _buildGrid(
            padding: padding,
            columns: columns,
            children: [
              for (final item in buildingBlocks)
                ComponentCard(
                  title: _buildingBlockName(item),
                  description: item.title,
                  onTap: () =>
                      ImpaktfullUiNavigator.instance.goToBuildingBlock(item),
                  child: _BuildingBlockPreview(item: item),
                ),
            ],
          ),
        ],
        SliverToBoxAdapter(child: SizedBox(height: padding)),
      ],
    );
  }

  List<Widget> _buildGroup(
    BuildContext context, {
    required String title,
    required List<CatalogEntry> entries,
    required double padding,
    required int columns,
  }) {
    if (entries.isEmpty) return const [];
    return [
      _buildSectionTitle(
        context,
        title: title,
        subtitle: entries.length == 1
            ? '1 component'
            : '${entries.length} components',
        padding: padding,
      ),
      _buildGrid(
        padding: padding,
        columns: columns,
        children: [
          for (final entry in entries)
            ComponentCard(
              key: ValueKey(entry.slug),
              title: entry.name,
              description: entry.description,
              onTap: () =>
                  ImpaktfullUiNavigator.instance.goToCatalogEntry(entry),
              child: Builder(
                builder: (context) => CatalogScreen.previewOf(context, entry),
              ),
            ),
        ],
      ),
    ];
  }

  Widget _buildSectionTitle(
    BuildContext context, {
    required String title,
    required String subtitle,
    required double padding,
  }) {
    final theme = ImpaktfullUiTheme.of(context);
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(padding, 40, padding, 16),
      sliver: SliverToBoxAdapter(
        child: Semantics(
          header: true,
          child: ImpaktfullUiAutoLayout.horizontal(
            spacing: 12,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(title, style: theme.textStyles.onCanvas.display.extraSmall),
              Text(
                subtitle,
                style: theme.textStyles.onCanvasTertiary.text.small,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGrid({
    required double padding,
    required int columns,
    required List<Widget> children,
  }) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: padding),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: columns,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          mainAxisExtent: ComponentCard.height,
        ),
        delegate: SliverChildListDelegate(children),
      ),
    );
  }

  static String _buildingBlockName(BuildingBlockLibraryItem item) =>
      item.name.replaceAllMapped(
        RegExp(r'(?<=[a-z])[A-Z]'),
        (match) => ' ${match.group(0)}',
      );

  static bool _matchesBuildingBlock(
    BuildingBlockLibraryItem item,
    String query,
  ) {
    final words = query.toLowerCase().split(RegExp(r'\s+'))
      ..removeWhere((word) => word.isEmpty);
    final haystack =
        '${item.title} ${_buildingBlockName(item)} building block screen'
            .toLowerCase();
    return words.every(haystack.contains);
  }
}

class _CatalogHeader extends StatelessWidget {
  final bool isWide;
  final String query;
  final CatalogGroup? group;
  final ValueChanged<String> onQueryChanged;
  final ValueChanged<CatalogGroup?> onGroupChanged;

  const _CatalogHeader({
    required this.isWide,
    required this.query,
    required this.group,
    required this.onQueryChanged,
    required this.onGroupChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final count = Catalog.entries.length;
    final blocks = BuildingBlockLibrary.instance.items.length;
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        if (isWide) ...[
          Text(
            'CATALOG',
            style: theme.textStyles.onCanvasTertiary.text.extraSmall.copyWith(
              fontFamily: 'GeistMono',
              letterSpacing: 0.6,
            ),
          ),
          Semantics(
            header: true,
            child: Text(
              'Every component, live',
              style: theme.textStyles.onCanvas.display.extraLarge,
            ),
          ),
        ],
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Text(
            '$count components and $blocks building blocks. Open one to '
            'change its parameters, switch between light and dark and copy '
            'the code.',
            style: theme.textStyles.onCanvasTertiary.text.medium,
          ),
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: ImpaktfullUiInputField(
            value: query,
            placeholder: 'Search $count components',
            leadingIcon: theme.assets.icons.search,
            autofocus: isWide,
            onChanged: onQueryChanged,
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ImpaktfullUiAutoLayout.horizontal(
            spacing: 8,
            children: [
              ImpaktfullUiChip(
                title: 'All',
                value: group == null,
                onTap: () => onGroupChanged(null),
              ),
              for (final item in CatalogGroup.values)
                ImpaktfullUiChip(
                  title: item.title,
                  value: group == item,
                  onTap: () => onGroupChanged(group == item ? null : item),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BuildingBlockPreview extends StatelessWidget {
  final BuildingBlockLibraryItem item;

  const _BuildingBlockPreview({required this.item});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 640,
      height: 400,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(size: const Size(640, 400)),
        child: item.build(context),
      ),
    );
  }
}
