import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../util/docs_screenshot_util.dart';
import '../../../util/golden_test_util.dart';

void main() {
  setUp(() => setupComponentTest());

  docsScreenshot(
    'button',
    size: const Size(340, 160),
    builder: () => const ImpaktfullUiAutoLayout.vertical(
      spacing: 12,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ImpaktfullUiAutoLayout.horizontal(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.primary,
              title: 'Save',
              onTap: _noop,
            ),
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.secondary,
              title: 'Cancel',
              onTap: _noop,
            ),
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.tertiary,
              title: 'Skip',
              onTap: _noop,
            ),
          ],
        ),
        ImpaktfullUiAutoLayout.horizontal(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.destructivePrimary,
              title: 'Delete',
              onTap: _noop,
            ),
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.secondaryGrey,
              title: 'Disabled',
            ),
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.link,
              title: 'Learn more',
              onTap: _noop,
            ),
          ],
        ),
      ],
    ),
  );

  docsScreenshot(
    'icon-button',
    size: const Size(360, 110),
    builder: () => Builder(
      builder: (context) {
        final theme = ImpaktfullUiTheme.of(context);
        final icons = theme.assets.icons;
        return ImpaktfullUiAutoLayout.horizontal(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ImpaktfullUiIconButton(
              asset: icons.edit,
              tooltip: 'Edit',
              onTap: _noop,
            ),
            ImpaktfullUiIconButton(
              asset: icons.search,
              tooltip: 'Search',
              showNotificationBadge: true,
              onTap: _noop,
            ),
            ImpaktfullUiIconButton(
              asset: icons.home,
              tooltip: 'Inbox',
              notificationBadgeText: '3',
              onTap: _noop,
            ),
            ImpaktfullUiIconButton(
              asset: icons.add,
              tooltip: 'Add',
              color: theme.colors.textOnAccent,
              backgroundColor: theme.colors.accent,
              onTap: _noop,
            ),
            ImpaktfullUiIconButton(
              asset: icons.delete,
              tooltip: 'Delete',
              color: theme.colors.destructive,
              onTap: _noop,
            ),
            ImpaktfullUiIconButton(
              asset: icons.share,
              tooltip: 'Share',
              onTap: null,
            ),
          ],
        );
      },
    ),
  );

  docsScreenshot(
    'floating-action-button',
    size: const Size(320, 110),
    builder: () => Builder(
      builder: (context) {
        final icons = ImpaktfullUiTheme.of(context).assets.icons;
        return ImpaktfullUiAutoLayout.horizontal(
          mainAxisSize: MainAxisSize.min,
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ImpaktfullUiFloatingActionButton(asset: icons.add, onTap: _noop),
            ImpaktfullUiFloatingActionButton(
              asset: icons.edit,
              title: 'New message',
              expanded: true,
              onTap: _noop,
            ),
          ],
        );
      },
    ),
  );

  docsScreenshot(
    'button-group',
    size: const Size(360, 150),
    builder: () => const ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      children: [
        ImpaktfullUiButtonGroup(
          children: [
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.secondary,
              title: 'Day',
              onTap: _noop,
            ),
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.secondary,
              title: 'Week',
              onTap: _noop,
            ),
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.secondary,
              title: 'Month',
              onTap: _noop,
            ),
          ],
        ),
        ImpaktfullUiButtonGroup(
          children: [
            ImpaktfullUiIconButton(
              asset: ImpaktfullUiAsset.icon(PhosphorIconsRegular.textB),
              tooltip: 'Bold',
              onTap: _noop,
            ),
            ImpaktfullUiIconButton(
              asset: ImpaktfullUiAsset.icon(PhosphorIconsRegular.textItalic),
              tooltip: 'Italic',
              onTap: _noop,
            ),
            ImpaktfullUiIconButton(
              asset: ImpaktfullUiAsset.icon(PhosphorIconsRegular.textUnderline),
              tooltip: 'Underline',
              onTap: _noop,
            ),
          ],
        ),
      ],
    ),
  );

  docsScreenshot(
    'segmented-control',
    size: const Size(340, 180),
    builder: () => Builder(
      builder: (context) {
        final theme = ImpaktfullUiTheme.of(context);
        final icons = theme.assets.icons;
        return SizedBox(
          width: 292,
          child: ImpaktfullUiAutoLayout.vertical(
            mainAxisSize: MainAxisSize.min,
            spacing: 16,
            children: [
              ImpaktfullUiSegmentedControl<String>(
                value: 'Week',
                items: const ['Day', 'Week', 'Month'],
                onChanged: (_) {},
              ),
              ImpaktfullUiSegmentedControl<String>(
                value: 'List',
                items: const ['List', 'Grid'],
                leadingBuilder: (context, item) => ImpaktfullUiAssetWidget(
                  asset: item == 'List'
                      ? icons.list
                      : const ImpaktfullUiAsset.icon(PhosphorIcons.squaresFour),
                  color: theme.colors.text,
                  size: 16,
                ),
                onChanged: (_) {},
              ),
            ],
          ),
        );
      },
    ),
  );

  docsScreenshot(
    'chip',
    size: const Size(360, 130),
    builder: () => const SizedBox(
      width: 312,
      child: ImpaktfullUiWrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          ImpaktfullUiChip(title: 'Unread', value: true, onTap: _noop),
          ImpaktfullUiChip(
            title: 'Starred',
            value: false,
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.star),
            onTap: _noop,
          ),
          ImpaktfullUiChip(title: 'Today', value: true, onTap: _noop),
          ImpaktfullUiChip(title: 'Mentions', value: false, onTap: _noop),
          ImpaktfullUiChip(title: 'Archived', value: false, onTap: null),
        ],
      ),
    ),
  );
}

void _noop() {}
