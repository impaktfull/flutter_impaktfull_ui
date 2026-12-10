import 'dart:ui';

import 'package:cupertino_ui/cupertino_ui.dart';

/// Fades in [child] (and the optional blurred background) with [animation].
///
/// [animation] is used as is: apply the curve before passing it.
class BlurredModalRouteWrapper extends StatelessWidget {
  final Widget child;
  final bool hasBlurredBackground;
  final Animation<double> animation;

  /// How much the page below is blurred. The caller resolves it from the
  /// modal theme.
  final double blurSigma;

  /// Whether [child] fades with [animation]. False for a child that animates
  /// itself.
  final bool fadeChild;

  const BlurredModalRouteWrapper({
    required this.child,
    required this.animation,
    required this.hasBlurredBackground,
    this.blurSigma = 8,
    this.fadeChild = true,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (hasBlurredBackground) ...[
          AnimatedBuilder(
            animation: animation,
            builder: (context, child) => Opacity(
              opacity: animation.value,
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: blurSigma,
                  sigmaY: blurSigma,
                ),
                child: Container(),
              ),
            ),
          ),
        ],
        if (fadeChild)
          FadeTransition(
            opacity: animation,
            child: child,
          )
        else
          child,
      ],
    );
  }
}
