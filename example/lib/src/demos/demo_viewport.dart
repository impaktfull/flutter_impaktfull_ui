import 'package:material_ui/material_ui.dart';

/// Lays [child] out as if the space it is given were the whole window.
///
/// The demos are responsive on `MediaQuery.sizeOf` (that is what
/// `ImpaktfullUiResponsiveLayout` reads). Inside the frame of the example
/// app, next to its sidebar, they must follow the size of the frame instead:
/// this hands them a `MediaQuery` with that size.
class DemoViewport extends StatelessWidget {
  final Widget child;

  const DemoViewport({
    required this.child,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => MediaQuery(
        data: MediaQuery.of(context).copyWith(size: constraints.biggest),
        child: ClipRect(child: child),
      ),
    );
  }
}

/// [child] laid out at [size] and scaled down to the space it is given: a
/// live thumbnail. It can not be tapped or focused, is hidden from screen
/// readers and does not animate.
///
/// Without tickers an entrance animation (the bars of a chart) would stay at
/// its start, so the thumbnail also asks to reduce motion: components then
/// show their end state at once.
class DemoThumbnail extends StatelessWidget {
  final Size size;
  final Widget child;

  const DemoThumbnail({
    required this.child,
    this.size = const Size(1280, 800),
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: IgnorePointer(
        child: ExcludeFocus(
          child: TickerMode(
            enabled: false,
            child: ClipRect(
              child: FittedBox(
                fit: BoxFit.cover,
                alignment: Alignment.topLeft,
                child: SizedBox.fromSize(
                  size: size,
                  child: MediaQuery(
                    data: MediaQuery.of(context).copyWith(
                      size: size,
                      disableAnimations: true,
                    ),
                    child: child,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
