import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/container/container.dart';

/// The card-like surface of a popover and of a menu: a background, a border,
/// rounded corners and a shadow around [child].
class ImpaktfullUiPopoverSurface extends StatelessWidget {
  final Widget child;
  final Color background;
  final Color? border;
  final double borderWidth;
  final BorderRadiusGeometry borderRadius;
  final List<BoxShadow> shadow;
  final EdgeInsetsGeometry padding;

  const ImpaktfullUiPopoverSurface({
    required this.child,
    required this.background,
    required this.border,
    required this.borderWidth,
    required this.borderRadius,
    required this.shadow,
    required this.padding,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final border = this.border;
    return ImpaktfullUiContainer(
      color: background,
      borderRadius: borderRadius,
      shadow: shadow,
      border: border == null || borderWidth <= 0
          ? null
          : Border.all(
              color: border,
              width: borderWidth,
              strokeAlign: BorderSide.strokeAlignOutside,
            ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Padding(
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}
