import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';

/// A component on the canvas of a theme of its own, in a card with a hairline
/// border: [toolbar] above it switches it between light and dark and
/// left-to-right and right-to-left.
class PreviewCanvas extends StatelessWidget {
  final ImpaktfullUiTheme theme;
  final bool isRtl;
  final Widget? toolbar;
  final Widget child;

  /// The component is as wide as the canvas instead of its own width.
  final bool fillWidth;
  final double minHeight;
  final EdgeInsetsGeometry padding;

  const PreviewCanvas({
    required this.theme,
    required this.isRtl,
    required this.child,
    this.toolbar,
    this.fillWidth = false,
    this.minHeight = 320,
    this.padding = const EdgeInsets.all(32),
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final appTheme = ImpaktfullUiTheme.of(context);
    final toolbar = this.toolbar;
    final borderRadius = appTheme.dimens.borderRadiusLarge;
    // The border is painted on top of the canvas, which would hide it.
    return ClipRRect(
      borderRadius: borderRadius,
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          border: Border.all(color: appTheme.colors.border),
        ),
        child: ColoredBox(
          color: appTheme.colors.card,
          child: ImpaktfullUiAutoLayout.vertical(
            children: [
              if (toolbar != null) ...[
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 8, 8),
                  child: toolbar,
                ),
                const ImpaktfullUiDivider(),
              ],
              ImpaktfullUiThemeConfigurator(
                theme: theme,
                child: Builder(
                  builder: (context) => ColoredBox(
                    color: ImpaktfullUiTheme.of(context).colors.canvas,
                    child: Directionality(
                      textDirection:
                          isRtl ? TextDirection.rtl : TextDirection.ltr,
                      child: Padding(
                        padding: padding,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(minHeight: minHeight),
                          child: Align(
                            child: fillWidth
                                ? SizedBox(width: double.infinity, child: child)
                                : child,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Preview" with the light / dark and right-to-left switches of a
/// [PreviewCanvas].
class PreviewToolbar extends StatelessWidget {
  final bool isDark;
  final bool isRtl;
  final ValueChanged<bool> onDarkChanged;
  final ValueChanged<bool> onRtlChanged;
  final List<Widget> actions;

  const PreviewToolbar({
    required this.isDark,
    required this.isRtl,
    required this.onDarkChanged,
    required this.onRtlChanged,
    this.actions = const [],
    super.key,
  });

  PreviewToolbar withActions(List<Widget> actions) => PreviewToolbar(
        isDark: isDark,
        isRtl: isRtl,
        onDarkChanged: onDarkChanged,
        onRtlChanged: onRtlChanged,
        actions: actions,
        key: key,
      );

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiAutoLayout.horizontal(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            'PREVIEW',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textStyles.onCardTertiary.text.extraSmall.copyWith(
              fontFamily: 'GeistMono',
              letterSpacing: 0.6,
            ),
          ),
        ),
        ...actions,
        ImpaktfullUiChip(
          title: 'RTL',
          value: isRtl,
          onTap: () => onRtlChanged(!isRtl),
        ),
        SizedBox(
          width: 148,
          child: ImpaktfullUiSegmentedControl<bool>(
            value: isDark,
            items: const [false, true],
            titleBuilder: (context, isDark) => isDark ? 'Dark' : 'Light',
            onChanged: onDarkChanged,
          ),
        ),
      ],
    );
  }
}
