import 'package:flutter/services.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_data.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

enum StaysSort {
  recommended('Popular'),
  price('Price'),
  rating('Rating');

  final String title;

  const StaysSort(this.title);
}

/// Every cabin, searchable, filtered on its setting and its price.
class StaysExploreScreen extends StatefulWidget {
  final bool isWide;
  final ValueChanged<StaysCabin> onCabinTapped;

  const StaysExploreScreen({
    required this.isWide,
    required this.onCabinTapped,
    super.key,
  });

  @override
  State<StaysExploreScreen> createState() => _StaysExploreScreenState();
}

class _StaysExploreScreenState extends State<StaysExploreScreen> {
  final _searchFocusNode = FocusNode();
  var _query = '';
  StaysSetting? _setting;
  var _price = const RangeValues(StaysData.minPrice, StaysData.maxPrice);
  var _sort = StaysSort.recommended;

  bool get _isPriceFiltered =>
      _price.start > StaysData.minPrice || _price.end < StaysData.maxPrice;

  bool get _hasFilters =>
      _query.isNotEmpty || _setting != null || _isPriceFiltered;

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onKey);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    _searchFocusNode.dispose();
    super.dispose();
  }

  /// `/` focuses the search, like on most sites with a search field, unless
  /// the user is typing in a field.
  bool _onKey(KeyEvent event) {
    if (!widget.isWide || event is! KeyDownEvent) return false;
    if (event.logicalKey != LogicalKeyboardKey.slash) return false;
    final focused = FocusManager.instance.primaryFocus?.context?.widget;
    if (focused is EditableText) return false;
    _searchFocusNode.requestFocus();
    return true;
  }

  List<StaysCabin> get _results {
    final query = _query.trim().toLowerCase();
    final results = [
      for (final cabin in StaysData.cabins)
        if ((_setting == null || cabin.setting == _setting) &&
            cabin.pricePerNight >= _price.start &&
            cabin.pricePerNight <= _price.end &&
            (query.isEmpty ||
                cabin.name.toLowerCase().contains(query) ||
                cabin.location.toLowerCase().contains(query) ||
                cabin.host.name.toLowerCase().contains(query)))
          cabin,
    ];
    switch (_sort) {
      case StaysSort.recommended:
        break;
      case StaysSort.price:
        results.sort((a, b) => a.pricePerNight.compareTo(b.pricePerNight));
      case StaysSort.rating:
        results.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return results;
  }

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final isWide = widget.isWide;
    final results = _results;
    return ImpaktfullUiListView(
      padding: EdgeInsets.all(isWide ? 32 : 16),
      spacing: isWide ? 24 : 16,
      children: [
        StaysPageHeader(
          overline: 'Autumn by the water',
          title: 'Find your cabin',
          subtitle: '${StaysData.cabins.length} cabins on fjords, lochs and '
              'rivers, each one visited by our team.',
        ),
        ImpaktfullUiInputField(
          value: _query,
          focusNode: _searchFocusNode,
          leadingIcon: ImpaktfullUiAsset.icon(PhosphorIcons.magnifyingGlass),
          placeholder: 'Search by place, country or host',
          trailingInputActions: [
            if (isWide) ...[
              const ImpaktfullUiKbd(
                keys: ['/'],
                semanticLabel: 'Press slash to search',
              ),
            ],
          ],
          onChanged: (value) => setState(() => _query = value),
        ),
        _buildFilters(context),
        ImpaktfullUiAutoLayout.horizontal(
          spacing: 8,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Semantics(
                liveRegion: true,
                child: Text(
                  results.length == 1 ? '1 cabin' : '${results.length} cabins',
                  style: theme.textStyles.onCanvasTertiary.text.small,
                ),
              ),
            ),
            if (_hasFilters) ...[
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.linkGrey,
                title: 'Clear filters',
                onTap: _onClearTapped,
              ),
            ],
          ],
        ),
        if (results.isEmpty) ...[
          ImpaktfullUiPlaceholder(
            asset: ImpaktfullUiAsset.icon(PhosphorIcons.mapPin),
            title: 'No cabins match these filters',
            subtitle: 'Try another setting or a wider price range. New '
                'cabins join every month.',
            actions: [
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.secondaryGrey,
                title: 'Clear filters',
                onTap: _onClearTapped,
              ),
            ],
          ),
        ] else ...[
          _StaysCabinGrid(
            cabins: results,
            onCabinTapped: widget.onCabinTapped,
          ),
        ],
      ],
    );
  }

  Widget _buildFilters(BuildContext context) {
    final chips = SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ImpaktfullUiAutoLayout.horizontal(
        spacing: 8,
        children: [
          ImpaktfullUiChip(
            title: 'All',
            value: _setting == null,
            onTap: () => setState(() => _setting = null),
          ),
          for (final setting in StaysSetting.values) ...[
            ImpaktfullUiChip(
              title: setting.title,
              leading: setting.icon,
              value: _setting == setting,
              onTap: () => setState(
                () => _setting = _setting == setting ? null : setting,
              ),
            ),
          ],
        ],
      ),
    );
    final price = _StaysPriceFilter(
      value: _price,
      isFiltered: _isPriceFiltered,
      onChanged: (value) => setState(() => _price = value),
    );
    final sort = ImpaktfullUiSegmentedControl<StaysSort>(
      value: _sort,
      items: StaysSort.values,
      titleBuilder: (context, sort) => sort.title,
      onChanged: (sort) => setState(() => _sort = sort),
    );
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 12,
      children: [
        chips,
        ImpaktfullUiAutoLayout.horizontal(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            price,
            if (widget.isWide) ...[
              const Spacer(),
              SizedBox(width: 300, child: sort),
            ] else ...[
              Expanded(child: sort),
            ],
          ],
        ),
      ],
    );
  }

  void _onClearTapped() => setState(() {
        _query = '';
        _setting = null;
        _price = const RangeValues(StaysData.minPrice, StaysData.maxPrice);
      });
}

/// A button that opens a popover with the price range.
class _StaysPriceFilter extends StatelessWidget {
  final RangeValues value;
  final bool isFiltered;
  final ValueChanged<RangeValues> onChanged;

  const _StaysPriceFilter({
    required this.value,
    required this.isFiltered,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiPopover(
      semanticLabel: 'Price per night',
      alignment: ImpaktfullUiPopoverAlignment.end,
      targetBuilder: (context, controller) => ImpaktfullUiButton(
        type: ImpaktfullUiButtonType.secondaryGrey,
        title: isFiltered
            ? '${StaysData.formatPrice(value.start)} – '
                '${StaysData.formatPrice(value.end)}'
            : 'Price',
        leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.slidersHorizontal),
        onTap: controller.toggle,
      ),
      builder: (context) => SizedBox(
        width: 288,
        child: _StaysPriceRange(
          initialValue: value,
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _StaysPriceRange extends StatefulWidget {
  final RangeValues initialValue;
  final ValueChanged<RangeValues> onChanged;

  const _StaysPriceRange({
    required this.initialValue,
    required this.onChanged,
  });

  @override
  State<_StaysPriceRange> createState() => _StaysPriceRangeState();
}

class _StaysPriceRangeState extends State<_StaysPriceRange> {
  late var _value = widget.initialValue;

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 12,
      mainAxisSize: MainAxisSize.min,
      children: [
        ImpaktfullUiAutoLayout.vertical(
          spacing: 2,
          children: [
            Text(
              'Price per night',
              style: theme.textStyles.onCard.text.medium
                  .copyWith(fontWeight: FontWeight.w500),
            ),
            Text(
              'Before cleaning and service fees',
              style: theme.textStyles.onCardTertiary.text.small,
            ),
          ],
        ),
        ImpaktfullUiRangeSlider(
          value: _value,
          min: StaysData.minPrice,
          max: StaysData.maxPrice,
          divisions: 22,
          semanticLabel: 'Price per night',
          semanticFormatterCallback: StaysData.formatPrice,
          onChanged: (value) {
            setState(() => _value = value);
            widget.onChanged(value);
          },
        ),
        ImpaktfullUiAutoLayout.horizontal(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              StaysData.formatPrice(_value.start),
              style: theme.textStyles.onCard.text.small,
            ),
            Text(
              _value.end >= StaysData.maxPrice
                  ? '${StaysData.formatPrice(_value.end)}+'
                  : StaysData.formatPrice(_value.end),
              style: theme.textStyles.onCard.text.small,
            ),
          ],
        ),
      ],
    );
  }
}

class _StaysCabinGrid extends StatelessWidget {
  final List<StaysCabin> cabins;
  final ValueChanged<StaysCabin> onCabinTapped;

  const _StaysCabinGrid({
    required this.cabins,
    required this.onCabinTapped,
  });

  @override
  Widget build(BuildContext context) {
    const spacing = 16.0;
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 720
            ? 3
            : constraints.maxWidth >= 520
                ? 2
                : 1;
        final width =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;
        return ImpaktfullUiWrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final cabin in cabins) ...[
              SizedBox(
                width: width,
                child: StaysCabinCard(
                  cabin: cabin,
                  onTap: () => onCabinTapped(cabin),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
