import 'package:flutter/widgets.dart';
import 'package:rive/rive.dart';

class RiveAsset extends StatefulWidget {
  final String asset;
  final double? width;
  final double? height;
  final BoxFit fit;

  const RiveAsset({
    required this.asset,
    required this.width,
    required this.height,
    required this.fit,
    super.key,
  });

  @override
  State<RiveAsset> createState() => _RiveAssetState();

  /// The [Fit] of rive for a [BoxFit].
  @visibleForTesting
  static Fit riveFit(BoxFit fit) {
    switch (fit) {
      case BoxFit.contain:
        return Fit.contain;
      case BoxFit.cover:
        return Fit.cover;
      case BoxFit.fill:
        return Fit.fill;
      case BoxFit.fitWidth:
        return Fit.fitWidth;
      case BoxFit.fitHeight:
        return Fit.fitHeight;
      case BoxFit.none:
        return Fit.none;
      case BoxFit.scaleDown:
        return Fit.scaleDown;
    }
  }
}

class _RiveAssetState extends State<RiveAsset> {
  late FileLoader _fileLoader;

  @override
  void initState() {
    super.initState();
    _fileLoader = _createFileLoader();
  }

  @override
  void didUpdateWidget(covariant RiveAsset oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.asset != widget.asset) {
      _fileLoader.dispose();
      _fileLoader = _createFileLoader();
    }
  }

  @override
  void dispose() {
    _fileLoader.dispose();
    super.dispose();
  }

  FileLoader _createFileLoader() {
    final fileLoader =
        FileLoader.fromAsset(widget.asset, riveFactory: Factory.rive);
    // Start loading before RiveWidgetBuilder does. The loader keeps the
    // result in a future that only a second call of `file()` listens to: when
    // the builder is the only caller, a file that fails to load is reported
    // as an uncaught error on top of the RiveFailed state of the builder.
    fileLoader.file().ignore();
    return fileLoader;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: RiveWidgetBuilder(
        fileLoader: _fileLoader,
        builder: (context, state) {
          // Loading a file needs the native library of rive, which the
          // tests do not have.
          // coverage:ignore-start
          if (state is RiveLoaded) {
            return RiveWidget(
              controller: state.controller,
              fit: RiveAsset.riveFit(widget.fit),
            );
          }
          // coverage:ignore-end
          if (state is RiveFailed) {
            debugPrint(state.error.toString());
          }
          return const SizedBox();
        },
      ),
    );
  }
}
