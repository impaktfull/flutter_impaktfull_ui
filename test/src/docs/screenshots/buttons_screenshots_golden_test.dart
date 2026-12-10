// Docs screenshots: Buttons.
//
// Every `docsScreenshot('<name>', ...)` below renders one component (or
// building block) in the default theme, light and dark side by side, to
// `docs/assets/screenshots/<name>.png`. The comment above each scene says
// where that image is used:
// - Docs: the page of the documentation (docs.page) that shows it.
// - README: the README image that `tool/readme/build_readme_images.sh` cuts
//   from it (the hero image, the component tour or the building blocks).
// - Classic theme: `test/src/theme/classic_theme_golden_test.dart` renders
//   the same scene with `getClassic()` and compares it with the screenshot of
//   0.80.1, so change a scene of 0.80.1 only together with its golden there.
//
// Regenerate the images with `flutter test --update-goldens
// test/src/docs/screenshots/` on macOS (after `flutter pub upgrade`), look at
// them, and run `tool/readme/build_readme_images.sh` when a README image
// comes from a scene you changed.

import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../util/docs_screenshot_util.dart';
import '../../../util/golden_test_util.dart';

void main() {
  setUp(() => setupComponentTest());

  // --------------------------------------------------------------------------
  // button
  // Docs: docs/components/button.mdx
  // README: the hero image and the component tour
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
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

  // --------------------------------------------------------------------------
  // icon-button
  // Docs: docs/components/icon-button.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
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

  // --------------------------------------------------------------------------
  // floating-action-button
  // Docs: docs/components/floating-action-button.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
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

  // --------------------------------------------------------------------------
  // button-group
  // Docs: docs/components/button-group.mdx
  // --------------------------------------------------------------------------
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
            // The selected one.
            ImpaktfullUiButton(
              type: ImpaktfullUiButtonType.secondaryGrey,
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

  // --------------------------------------------------------------------------
  // segmented-control
  // Docs: docs/components/segmented-control.mdx
  // README: the hero image
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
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

  // --------------------------------------------------------------------------
  // chip
  // Docs: docs/components/chip.mdx
  // Classic theme: compared with the screenshot of 0.80.1
  // --------------------------------------------------------------------------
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
