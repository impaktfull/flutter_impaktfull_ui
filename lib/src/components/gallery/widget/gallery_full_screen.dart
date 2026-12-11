import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/gallery/widget/gallery_full_screen_item.dart';

class ImpaktfullUiGalleryFullScreen extends StatefulWidget {
  final List<ImpaktfullUiGalleryItem> items;
  final ImpaktfullUiGalleryItem initialItem;
  final ImpaktfullUiGalleryTheme theme;

  /// The texts of the fullscreen gallery. Defaults to the localizations of
  /// the app.
  final ImpaktfullUiGalleryLocalizations? localizations;

  const ImpaktfullUiGalleryFullScreen({
    required this.items,
    required this.initialItem,
    required this.theme,
    this.localizations,
    super.key,
  });
  static void show({
    required BuildContext context,
    required ImpaktfullUiGalleryTheme componentTheme,
    required List<ImpaktfullUiGalleryItem> items,
    required ImpaktfullUiGalleryItem initialItem,
    bool barrierDismissible = true,
    ImpaktfullUiGalleryLocalizations? localizations,
  }) =>
      Navigator.of(context).push(
        PageRouteBuilder(
          opaque: false,
          barrierDismissible: barrierDismissible,
          pageBuilder: (context, _, __) => ImpaktfullUiGalleryFullScreen(
            items: items,
            initialItem: initialItem,
            theme: componentTheme,
            localizations: localizations,
          ),
        ),
      );

  @override
  State<ImpaktfullUiGalleryFullScreen> createState() =>
      _ImpaktfullUiGalleryFullScreenState();
}

class _ImpaktfullUiGalleryFullScreenState
    extends State<ImpaktfullUiGalleryFullScreen> {
  late PageController _pageController;
  late int _currentIndex;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.items.indexOf(widget.initialItem);
    _pageController = PageController(initialPage: _currentIndex);
    _focusNode = FocusNode();
    _focusNode.requestFocus();
  }

  @override
  void didUpdateWidget(covariant ImpaktfullUiGalleryFullScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialItem != widget.initialItem) {
      _currentIndex = widget.items.indexOf(widget.initialItem);
      _pageController.jumpToPage(_currentIndex);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations =
        widget.localizations ?? ImpaktfullUiGalleryLocalizations.of(context);
    return KeyboardListener(
      focusNode: _focusNode,
      onKeyEvent: (event) {
        if (event is KeyDownEvent) {
          // The pages are laid out in the reading direction, so the arrow
          // keys are mirrored in a right-to-left layout.
          final isRtl = Directionality.of(context) == TextDirection.rtl;
          final previousKey = isRtl
              ? LogicalKeyboardKey.arrowRight
              : LogicalKeyboardKey.arrowLeft;
          final nextKey = isRtl
              ? LogicalKeyboardKey.arrowLeft
              : LogicalKeyboardKey.arrowRight;
          if (event.logicalKey == previousKey) {
            _onTapPrevious(widget.theme);
          } else if (event.logicalKey == nextKey) {
            _onTapNext(widget.theme);
          }
        }
      },
      child: ImpaktfullUiOverridableComponentBuilder(
        component: widget,
        overrideComponentTheme: widget.theme,
        builder: (context, componentTheme) => Stack(
          children: [
            // The PageView above covers the background and takes its taps: a
            // tap next to the image closes the full screen in the item.
            const Positioned.fill(
              child: ColoredBox(color: Colors.black87),
            ),
            PageView.builder(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              itemCount: widget.items.length,
              itemBuilder: (context, index) {
                final item = widget.items[index];
                return ImpaktfullUiGalleryFullScreenItemWidget(
                  item: item,
                  theme: componentTheme,
                );
              },
            ),
            PositionedDirectional(
              top: 16,
              end: 16,
              child: ImpaktfullUiIconButton(
                onTap: () => Navigator.of(context).pop(),
                asset: componentTheme.assets.close,
                color: componentTheme.colors.icons,
                tooltip: localizations.closeFullscreenTooltip,
              ),
            ),
            if (_currentIndex > 0)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(start: 16),
                  child: ImpaktfullUiIconButton(
                    onTap: () => _onTapPrevious(componentTheme),
                    backgroundColor: componentTheme.colors.iconButtonBackground,
                    asset: componentTheme.assets.arrowLeft
                        .copyWith(matchTextDirection: true),
                    tooltip: localizations.previousTooltip,
                    color: componentTheme.colors.icons,
                  ),
                ),
              ),
            if (_currentIndex < widget.items.length - 1)
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(end: 16),
                  child: ImpaktfullUiIconButton(
                    onTap: () => _onTapNext(componentTheme),
                    backgroundColor: componentTheme.colors.iconButtonBackground,
                    asset: componentTheme.assets.arrowRight
                        .copyWith(matchTextDirection: true),
                    tooltip: localizations.nextTooltip,
                    color: componentTheme.colors.icons,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _onPageChanged(int value) {
    setState(() {
      _currentIndex = value;
    });
  }

  void _onTapPrevious(ImpaktfullUiGalleryTheme componentTheme) {
    if (_currentIndex <= 0) return;
    _pageController.previousPage(
      duration: componentTheme.durations.pageTransition,
      curve: Curves.easeInOut,
    );
  }

  void _onTapNext(ImpaktfullUiGalleryTheme componentTheme) {
    if (_currentIndex >= widget.items.length - 1) return;
    _pageController.nextPage(
      duration: componentTheme.durations.pageTransition,
      curve: Curves.easeInOut,
    );
  }
}
