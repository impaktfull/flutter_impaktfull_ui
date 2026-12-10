@TestOn('vm')
library;

import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/confetti/model/confetti_particle.dart';
import 'package:impaktfull_ui/src/components/confetti/painter/asset_painter.dart';
import 'package:impaktfull_ui/src/components/confetti/painter/confetti_painter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../util/docs_screenshot_util.dart';
import '../../../util/golden_test_util.dart';
import '../../../util/test_file/test_file.dart';
import '../../components/_data_display_golden_helpers.dart';

void main() {
  setUp(() => setupComponentTest());

  docsScreenshot(
    'auto-layout',
    size: const Size(420, 200),
    builder: () => const ImpaktfullUiAutoLayout.horizontal(
      spacing: 16,
      children: [
        _Example(
          title: 'horizontal, spacing 8',
          child: ImpaktfullUiAutoLayout.horizontal(
            spacing: 8,
            children: [
              _Block('1', width: 40, height: 40),
              _Block('2', width: 56, height: 40),
              _Block('3', width: 40, height: 40),
            ],
          ),
        ),
        _Example(
          title: 'vertical, spacing 8',
          child: ImpaktfullUiAutoLayout.vertical(
            spacing: 8,
            children: [
              _Block('1', width: 152, height: 28),
              _Block('2', width: 152, height: 28),
              _Block('3', width: 152, height: 28),
            ],
          ),
        ),
      ],
    ),
  );

  docsScreenshot(
    'container',
    size: const Size(400, 150),
    builder: () => Builder(
      builder: (context) {
        final theme = ImpaktfullUiTheme.of(context);
        final style = theme.textStyles.onCard.text.small;
        return ImpaktfullUiAutoLayout.horizontal(
          spacing: 16,
          children: [
            ImpaktfullUiContainer(
              width: 104,
              height: 72,
              color: theme.colors.card,
              borderRadius: BorderRadius.circular(8),
              child: Center(child: Text('Colour', style: style)),
            ),
            ImpaktfullUiContainer(
              width: 104,
              height: 72,
              color: theme.colors.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.colors.accent, width: 2),
              child: Center(child: Text('Border', style: style)),
            ),
            ImpaktfullUiContainer(
              width: 104,
              height: 72,
              color: theme.colors.card,
              borderRadius: BorderRadius.circular(8),
              shadow: theme.shadows.medium,
              child: Center(child: Text('Shadow', style: style)),
            ),
          ],
        );
      },
    ),
  );

  docsScreenshot(
    'card',
    size: const Size(400, 170),
    builder: () => Builder(
      builder: (context) {
        final theme = ImpaktfullUiTheme.of(context);
        Widget content(String title, String value, String trend) =>
            ImpaktfullUiAutoLayout.vertical(
              mainAxisSize: MainAxisSize.min,
              spacing: 4,
              children: [
                Text(title, style: theme.textStyles.onCardTertiary.text.small),
                Text(value, style: theme.textStyles.onCard.display.small),
                Text(trend, style: theme.textStyles.onCardAccent.text.small),
              ],
            );
        return ImpaktfullUiAutoLayout.horizontal(
          spacing: 16,
          children: [
            ImpaktfullUiCard(
              width: 168,
              child: content('Revenue', '€ 12.400', '+12% this month'),
            ),
            ImpaktfullUiCard(
              width: 168,
              onTap: _noop,
              child: content('Active users', '1.284', '+86 this week'),
            ),
          ],
        );
      },
    ),
  );

  docsScreenshot(
    'divider',
    size: const Size(360, 190),
    builder: () => Builder(
      builder: (context) {
        final theme = ImpaktfullUiTheme.of(context);
        Widget stat(String value, String title) => Expanded(
              child: ImpaktfullUiAutoLayout.vertical(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(value, style: theme.textStyles.onCard.text.large),
                  Text(
                    title,
                    style: theme.textStyles.onCardTertiary.text.small,
                  ),
                ],
              ),
            );
        return ImpaktfullUiCard(
          width: 312,
          child: ImpaktfullUiAutoLayout.vertical(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Inbox', style: theme.textStyles.onCard.text.medium),
              const ImpaktfullUiDivider(
                margin: EdgeInsets.symmetric(vertical: 12),
              ),
              SizedBox(
                height: 52,
                child: ImpaktfullUiAutoLayout.horizontal(
                  children: [
                    stat('12', 'Unread'),
                    const ImpaktfullUiDivider(vertical: true),
                    stat('4', 'Sent'),
                    const ImpaktfullUiDivider(vertical: true),
                    stat('1', 'Drafts'),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ),
  );

  docsScreenshot(
    'separated-column',
    size: const Size(380, 270),
    builder: () => const SizedBox(
      width: 332,
      child: ImpaktfullUiSeparatedColumn(
        title: 'Settings',
        children: [
          ImpaktfullUiListItem(
            title: 'Profile',
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.user),
            onTap: _noop,
          ),
          ImpaktfullUiListItem(
            title: 'Notifications',
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.bell),
            onTap: _noop,
          ),
          ImpaktfullUiListItem(
            title: 'Privacy',
            leading: ImpaktfullUiAsset.icon(PhosphorIcons.lock),
            onTap: _noop,
          ),
        ],
      ),
    ),
  );

  docsScreenshot(
    'wrap',
    size: const Size(360, 130),
    builder: () => SizedBox(
      width: 312,
      child: ImpaktfullUiWrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final title in [
            'Flutter',
            'Dart',
            'Design system',
            'Accessibility',
            'Open source',
            'Web',
            'Mobile',
            'Desktop',
          ])
            ImpaktfullUiBadge(
              type: ImpaktfullUiBadgeType.primary,
              title: title,
            ),
        ],
      ),
    ),
  );

  docsScreenshot(
    'grid-view',
    size: const Size(400, 240),
    builder: () => Builder(
      builder: (context) {
        final theme = ImpaktfullUiTheme.of(context);
        return SizedBox(
          width: 352,
          child: ImpaktfullUiGridView<(IconData, String)>.builder(
            shrinkWrap: true,
            spacing: 8,
            placeholderData: null,
            crossAxisCount: (context, config) => 3,
            itemAspectRatio: (context, config) => 1.3,
            items: [
              (PhosphorIcons.image, 'Photos'),
              (PhosphorIcons.musicNotes, 'Music'),
              (PhosphorIcons.videoCamera, 'Videos'),
              (PhosphorIcons.fileText, 'Documents'),
              (PhosphorIcons.downloadSimple, 'Downloads'),
              (PhosphorIcons.folder, 'Projects'),
            ],
            itemBuilder: (context, item, index) => ImpaktfullUiCard(
              onTap: _noop,
              padding: const EdgeInsets.all(12),
              alignment: Alignment.center,
              child: ImpaktfullUiAutoLayout.vertical(
                mainAxisSize: MainAxisSize.min,
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ImpaktfullUiAssetWidget(
                    asset: ImpaktfullUiAsset.icon(item.$1),
                    color: theme.colors.accent,
                    size: 28,
                  ),
                  Text(item.$2, style: theme.textStyles.onCard.text.small),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );

  docsScreenshot(
    'list-view',
    size: const Size(380, 350),
    builder: () => SizedBox(
      width: 332,
      child: ImpaktfullUiListView<(String, String)>.separated(
        shrinkWrap: true,
        placeholderData: null,
        items: const [
          ('Jane Doe', 'jane@example.com'),
          ('John Smith', 'john@example.com'),
          ('Emma Peeters', 'emma@example.com'),
          ('Lucas Janssens', 'lucas@example.com'),
        ],
        itemBuilder: (context, user, index) => ImpaktfullUiSimpleListItem(
          title: user.$1,
          subtitle: user.$2,
          leadingWidgetBuilder: (context) => ImpaktfullUiAssetWidget(
            asset: ImpaktfullUiAsset.icon(PhosphorIcons.userCircle),
            size: 28,
          ),
          onTap: _noop,
        ),
      ),
    ),
  );

  docsScreenshot(
    'fluid-padding',
    size: const Size(420, 320),
    builder: () => Builder(
      builder: (context) {
        final theme = ImpaktfullUiTheme.of(context);
        return ImpaktfullUiAutoLayout.vertical(
          spacing: 8,
          children: [
            for (final (title, width) in [
              ('Mobile, 390 wide', 390.0),
              ('Tablet, 800 wide', 800.0),
              ('Desktop, 1200 wide', 1200.0),
              ('Large desktop, 1600 wide', 1600.0),
            ])
              _ScreenWidth(
                width: width,
                child: ImpaktfullUiAutoLayout.vertical(
                  spacing: 4,
                  children: [
                    Text(
                      title,
                      style: theme.textStyles.onCanvasTertiary.text.small,
                    ),
                    ImpaktfullUiContainer(
                      width: 372,
                      color: theme.colors.border,
                      borderRadius: BorderRadius.circular(6),
                      child: ImpaktfullUiFluidPadding(
                        topPadding: 6,
                        bottomPadding: 6,
                        child: _Block('', height: 24),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    ),
  );

  docsScreenshot(
    'clamped-fractionally-sized-box',
    size: const Size(400, 240),
    builder: () => const ImpaktfullUiAutoLayout.vertical(
      spacing: 8,
      children: [
        _Track(title: 'widthFactor 0.5', widthFactor: 0.5),
        _Track(
          title: 'widthFactor 0.2, minWidth 120',
          widthFactor: 0.2,
          minWidth: 120,
        ),
        _Track(
          title: 'widthFactor 0.8, maxWidth 160',
          widthFactor: 0.8,
          maxWidth: 160,
        ),
      ],
    ),
  );

  docsScreenshot(
    'responsive-layout',
    size: const Size(440, 310),
    builder: () => Builder(
      builder: (context) {
        final theme = ImpaktfullUiTheme.of(context);
        Widget pane(Widget child) => _ResponsivePane(child: child);
        final layout = ImpaktfullUiResponsiveLayout(
          small: (context) => pane(const _Column(rows: 3)),
          medium: (context) => pane(
            const ImpaktfullUiAutoLayout.horizontal(
              spacing: 6,
              children: [
                Expanded(child: _Column(rows: 3)),
                Expanded(child: _Column(rows: 3)),
              ],
            ),
          ),
          large: (context) => pane(
            const ImpaktfullUiAutoLayout.horizontal(
              spacing: 6,
              children: [
                _Sidebar(),
                Expanded(child: _Column(rows: 3)),
                Expanded(child: _Column(rows: 3)),
              ],
            ),
          ),
          extraLarge: (context) => pane(
            const ImpaktfullUiAutoLayout.horizontal(
              spacing: 6,
              children: [
                _Sidebar(),
                Expanded(child: _Column(rows: 3)),
                Expanded(child: _Column(rows: 3)),
                Expanded(child: _Column(rows: 3)),
              ],
            ),
          ),
        );
        Widget screen(String title, double width) => _ScreenWidth(
              width: width,
              child: SizedBox(
                width: 180,
                child: ImpaktfullUiAutoLayout.vertical(
                  spacing: 4,
                  children: [
                    Text(
                      title,
                      style: theme.textStyles.onCanvasTertiary.text.small,
                    ),
                    SizedBox(height: 96, child: layout),
                  ],
                ),
              ),
            );
        return ImpaktfullUiAutoLayout.vertical(
          spacing: 16,
          children: [
            ImpaktfullUiAutoLayout.horizontal(
              spacing: 16,
              children: [
                screen('small, 390 wide', 390),
                screen('medium, 1200 wide', 1200),
              ],
            ),
            ImpaktfullUiAutoLayout.horizontal(
              spacing: 16,
              children: [
                screen('large, 1600 wide', 1600),
                screen('extraLarge, 2000 wide', 2000),
              ],
            ),
          ],
        );
      },
    ),
  );

  docsScreenshot(
    'responsive-row',
    size: const Size(400, 370),
    builder: () => Builder(
      builder: (context) {
        final theme = ImpaktfullUiTheme.of(context);
        Widget screen(String title, double width) => _ScreenWidth(
              width: width,
              child: SizedBox(
                width: 352,
                child: ImpaktfullUiAutoLayout.vertical(
                  spacing: 4,
                  children: [
                    Text(
                      title,
                      style: theme.textStyles.onCanvasTertiary.text.small,
                    ),
                    const ImpaktfullUiResponsiveRow(
                      maxColumns: 1,
                      mediumMaxColumns: 2,
                      largeMaxColumns: 3,
                      verticalSpacing: 6,
                      horizontalSpacing: 6,
                      children: [
                        _Block('1', height: 24),
                        _Block('2', height: 24),
                        _Block('3', height: 24),
                      ],
                    ),
                  ],
                ),
              ),
            );
        return ImpaktfullUiAutoLayout.vertical(
          spacing: 12,
          children: [
            screen('small, 390 wide: 1 column', 390),
            screen('medium, 1200 wide: 2 columns', 1200),
            screen('large, 1600 wide: 3 columns', 1600),
          ],
        );
      },
    ),
  );

  docsScreenshot(
    'section-title',
    size: const Size(400, 200),
    builder: () => const SizedBox(
      width: 352,
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 8,
        children: [
          ImpaktfullUiSectionTitle(
            overline: 'STEP 2 OF 3',
            title: 'Choose a class',
            subtitle: 'Only classes you teach are shown',
            actions: [
              ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.tertiary,
                size: ImpaktfullUiButtonSize.large,
                title: 'See all',
                onTap: _noop,
              ),
            ],
          ),
          ImpaktfullUiSectionTitle(
            title: 'Recent orders',
            actions: [
              ImpaktfullUiIconButton(
                asset: ImpaktfullUiAsset.icon(PhosphorIcons.funnel),
                onTap: _noop,
              ),
              ImpaktfullUiIconButton(
                asset: ImpaktfullUiAsset.icon(PhosphorIcons.plus),
                onTap: _noop,
              ),
            ],
          ),
        ],
      ),
    ),
  );

  docsScreenshot(
    'cms-header',
    size: const Size(680, 150),
    padding: EdgeInsets.zero,
    builder: () => ImpaktfullUiCmsHeader(
      title: 'Orders',
      subtitle: '128 orders this month',
      badge: 'Beta',
      onBackTapped: _noop,
      actions: const [
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.secondaryGrey,
          size: ImpaktfullUiButtonSize.small,
          title: 'Export',
          leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.downloadSimple),
          onTap: _noop,
        ),
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.primary,
          size: ImpaktfullUiButtonSize.small,
          title: 'New order',
          leadingAsset: ImpaktfullUiAsset.icon(PhosphorIcons.plus),
          onTap: _noop,
        ),
      ],
      bottomChild: ImpaktfullUiHorizontalTabs<int>(
        value: 0,
        onChanged: (_) {},
        tabs: [
          ImpaktfullUiHorizontalTabConfig(title: 'All', value: 0),
          ImpaktfullUiHorizontalTabConfig(title: 'Open', value: 1),
          ImpaktfullUiHorizontalTabConfig(title: 'Shipped', value: 2),
        ],
      ),
    ),
  );

  docsScreenshot(
    'asset-widget',
    size: const Size(400, 130),
    pumpBeforeTest: pumpAssets,
    builder: () => Builder(
      builder: (context) {
        final theme = ImpaktfullUiTheme.of(context);
        Widget asset(String title, ImpaktfullUiAsset asset, {Color? color}) =>
            ImpaktfullUiAutoLayout.vertical(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ImpaktfullUiAssetWidget(asset: asset, color: color, size: 48),
                Text(
                  title,
                  style: theme.textStyles.onCanvasTertiary.text.small,
                ),
              ],
            );
        return DefaultAssetBundle(
          bundle: TestAssetBundle({
            'assets/images/heart.svg':
                readTestFile('example/assets/images/heart.svg'),
            'assets/images/heart.png':
                readTestFile('example/assets/images/heart.png'),
          }),
          child: ImpaktfullUiAutoLayout.horizontal(
            spacing: 32,
            children: [
              asset('Icon', theme.assets.icons.home),
              asset(
                'Coloured icon',
                theme.assets.icons.settings,
                color: theme.colors.accent,
              ),
              asset(
                'SVG',
                const ImpaktfullUiAsset.svg(
                  'heart.svg',
                  directory: 'assets/images',
                ),
                color: theme.colors.error,
              ),
              asset(
                'PNG',
                const ImpaktfullUiAsset.pixel(
                  'heart.png',
                  directory: 'assets/images',
                ),
              ),
            ],
          ),
        );
      },
    ),
  );

  docsScreenshot(
    'network-image',
    size: const Size(400, 200),
    pumpBeforeTest: _pumpNetworkImages,
    builder: () {
      _serveNetworkImages();
      return ImpaktfullUiAutoLayout.horizontal(
        spacing: 16,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: const ImpaktfullUiNetworkImage(
              url: 'https://example.com/components.png',
              width: 216,
              height: 152,
              fit: BoxFit.cover,
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(76),
            child: const ImpaktfullUiNetworkImage(
              url: 'https://example.com/profile_picture.png',
              width: 120,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
        ],
      );
    },
  );

  docsScreenshot(
    'gallery',
    size: const Size(440, 250),
    pumpBeforeTest: pumpAssets,
    builder: () => SizedBox(
      width: 392,
      height: 202,
      child: ImpaktfullUiGallery(
        noDataLabel: 'No photos yet',
        spacing: 8,
        crossAxisCount: (context, config) => 2,
        itemAspectRatio: (context, config) => 2,
        itemFit: BoxFit.cover,
        items: [
          for (final (title, path) in _supportingImages)
            ImpaktfullUiGalleryItem.bytes(
              id: title,
              title: title,
              bytes: readTestFile(path),
            ),
        ],
      ),
    ),
  );

  docsScreenshot(
    'carousel',
    size: const Size(400, 240),
    pumpBeforeTest: pumpAssets,
    builder: () => SizedBox(
      width: 352,
      height: 192,
      child: ImpaktfullUiCarousel(
        items: [
          for (final (_, path) in _supportingImages)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.memory(readTestFile(path), fit: BoxFit.cover),
            ),
        ],
      ),
    ),
  );

  docsScreenshot(
    'image-crop',
    size: const Size(320, 340),
    pumpBeforeTest: _pumpNetworkImages,
    builder: () {
      _serveNetworkImages();
      return const ImpaktfullUiImageCrop(
        size: 240,
        imageUrl: 'https://example.com/profile_picture.png',
        cropOverlay: ImpaktfullUiImageCropCircleOverlay(),
      );
    },
  );

  docsScreenshot(
    'confetti',
    size: const Size(400, 220),
    padding: EdgeInsets.zero,
    builder: () => Builder(
      builder: (context) {
        final theme = ImpaktfullUiTheme.of(context);
        final colors = [
          theme.colors.accent,
          theme.colors.success,
          theme.colors.warning,
          theme.colors.info,
          theme.colors.error,
        ];
        final types = ImpaktfullUiConfettiType.values
            .where((type) => type != ImpaktfullUiConfettiType.snow)
            .toList();
        final random = Random(4);
        // Particles around the card, not over its text.
        const cardRect = Rect.fromLTRB(90, 60, 310, 160);
        final positions = <Offset>[];
        while (positions.length < 40) {
          final position = Offset(
            random.nextDouble() * 400,
            random.nextDouble() * 220,
          );
          if (!cardRect.inflate(8).contains(position)) positions.add(position);
        }
        return SizedBox(
          width: 400,
          height: 220,
          child: Stack(
            alignment: Alignment.center,
            children: [
              ImpaktfullUiCard(
                child: ImpaktfullUiAutoLayout.vertical(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 4,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'You are all set!',
                      style: theme.textStyles.onCard.display.small,
                    ),
                    Text(
                      'Your first sale is in.',
                      style: theme.textStyles.onCardTertiary.text.medium,
                    ),
                  ],
                ),
              ),
              Positioned.fill(
                child: CustomPaint(
                  painter: ImpaktfullUiConfettiPainter(
                    repaint: const AlwaysStoppedAnimation(0),
                    assetPainter: AssetPainter()
                      ..load(ImpaktfullUiAsset.icon(PhosphorIcons.leaf)),
                    particles: [
                      for (final position in positions)
                        ImpaktfullUiConfettiParticle(
                          type: types[random.nextInt(types.length)],
                          color: colors[random.nextInt(colors.length)],
                          position: position,
                          size: 6 + random.nextDouble() * 6,
                          speed: 1,
                          angle: 0,
                          rotation: random.nextDouble() * pi,
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

void _noop() {}

const _supportingImages = [
  ('Components', 'example/assets/images/supporting/components.png'),
  ('Building blocks', 'example/assets/images/supporting/building_blocks.png'),
  ('Examples', 'example/assets/images/supporting/examples.png'),
  ('Styles', 'example/assets/images/supporting/styles.png'),
];

/// The images served to [NetworkImage], by the last segment of their url.
const _networkImages = {
  'components.png': 'example/assets/images/supporting/components.png',
  'profile_picture.png': '.github/assets/profile_picture.png',
};

/// Network images can not be loaded in a test: serve them from files of the
/// repository instead. Reset by [_pumpNetworkImages], a painting debug
/// variable must be unset at the end of a test.
void _serveNetworkImages() {
  debugNetworkImageHttpClientProvider = () => _FileHttpClient();
}

/// Waits until the network images are decoded, which happens in real time.
Future<void> _pumpNetworkImages(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
  }
  await pumpAssets(tester);
  debugNetworkImageHttpClientProvider = null;
}

class _FileHttpClient implements HttpClient {
  @override
  Future<HttpClientRequest> getUrl(Uri url) async => _FileHttpClientRequest(
      readTestFile(_networkImages[url.pathSegments.last]!));

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FileHttpClientRequest implements HttpClientRequest {
  final Uint8List bytes;

  _FileHttpClientRequest(this.bytes);

  @override
  Future<HttpClientResponse> close() async => _FileHttpClientResponse(bytes);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FileHttpClientResponse extends Stream<List<int>>
    implements HttpClientResponse {
  final Uint8List bytes;

  _FileHttpClientResponse(this.bytes);

  @override
  int get statusCode => HttpStatus.ok;

  @override
  int get contentLength => bytes.length;

  @override
  HttpClientResponseCompressionState get compressionState =>
      HttpClientResponseCompressionState.notCompressed;

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int> event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) =>
      Stream<List<int>>.value(bytes).listen(
        onData,
        onError: onError,
        onDone: onDone,
        cancelOnError: cancelOnError,
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// A titled frame around an example of a layout.
class _Example extends StatelessWidget {
  final String title;
  final Widget child;

  const _Example({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 6,
      children: [
        Text(title, style: theme.textStyles.onCanvasTertiary.text.small),
        ImpaktfullUiContainer(
          padding: const EdgeInsets.all(12),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: theme.colors.border),
          color: theme.colors.card,
          child: child,
        ),
      ],
    );
  }
}

/// A coloured box with a label, to show where a layout puts its children.
class _Block extends StatelessWidget {
  final String title;
  final double? width;
  final double? height;

  const _Block(this.title, {this.width, this.height});

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiContainer(
      width: width,
      height: height,
      color: theme.colors.accent,
      borderRadius: BorderRadius.circular(4),
      child: Center(
        child: Text(title, style: theme.textStyles.onAccent.text.small),
      ),
    );
  }
}

/// Lays out [child] as if the screen is [width] wide.
class _ScreenWidth extends StatelessWidget {
  final double width;
  final Widget child;

  const _ScreenWidth({required this.width, required this.child});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return MediaQuery(
      data: mediaQuery.copyWith(size: Size(width, mediaQuery.size.height)),
      child: child,
    );
  }
}

/// A track of the full width, filled by a clamped fractionally sized box.
class _Track extends StatelessWidget {
  final String title;
  final double widthFactor;
  final double? minWidth;
  final double? maxWidth;

  const _Track({
    required this.title,
    required this.widthFactor,
    this.minWidth,
    this.maxWidth,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 4,
      children: [
        Text(title, style: theme.textStyles.onCanvasTertiary.text.small),
        ImpaktfullUiContainer(
          width: 352,
          height: 32,
          color: theme.colors.border,
          borderRadius: BorderRadius.circular(6),
          child: ImpaktfullUiClampedFractionallySizedBox(
            widthFactor: widthFactor,
            minWidth: minWidth,
            maxWidth: maxWidth,
            alignment: Alignment.centerLeft,
            child: const _Block(''),
          ),
        ),
      ],
    );
  }
}

/// The frame of a screen in the responsive layout screenshot.
class _ResponsivePane extends StatelessWidget {
  final Widget child;

  const _ResponsivePane({required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiContainer(
      padding: const EdgeInsets.all(8),
      color: theme.colors.card,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: theme.colors.border),
      child: child,
    );
  }
}

/// A column of content blocks in the responsive layout screenshot.
class _Column extends StatelessWidget {
  final int rows;

  const _Column({required this.rows});

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 6,
      children: [
        for (var i = 0; i < rows; i++)
          Expanded(
            child: ImpaktfullUiContainer(
              color: theme.colors.accent,
              borderRadius: BorderRadius.circular(4),
              child: const SizedBox.expand(),
            ),
          ),
      ],
    );
  }
}

/// The sidebar in the responsive layout screenshot.
class _Sidebar extends StatelessWidget {
  const _Sidebar();

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiContainer(
      width: 28,
      color: theme.colors.border,
      borderRadius: BorderRadius.circular(4),
      child: const SizedBox.expand(),
    );
  }
}
