import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/navigator/navigator.dart';
import 'package:material_ui/material_ui.dart';

/// Previews of the components that have no variants in the component
/// library: the app, the page routes, the feedback wrappers, the status bar
/// and the theme.
abstract final class StandalonePreviews {
  static Widget app(BuildContext context) => const _CaptionedPreview(
        caption: 'The root of every app: this whole catalog runs in one.',
        child: _MiniApp(),
      );

  static Widget adaptivePageRoute(BuildContext context) => _OpenScreenButton(
        title: 'Open a screen (adaptive)',
        routeOf: (builder) =>
            ImpaktfullUiAdaptivePageRoute.create<void>(builder: builder),
      );

  static Widget desktopPageRoute(BuildContext context) => _OpenScreenButton(
        title: 'Open a screen (no transition)',
        routeOf: (builder) => ImpaktfullUiDesktopPageRoute<void>(
          builder: builder,
        ),
      );

  static Widget touchFeedback(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return Center(
      child: ImpaktfullUiTouchFeedback(
        onTap: () => ImpaktfullUiNotification.show(title: 'Tapped'),
        borderRadius: theme.dimens.borderRadiusLarge,
        color: theme.colors.card,
        border: Border.all(color: theme.colors.border),
        child: SizedBox(
          width: 240,
          height: 96,
          child: Center(
            child: Text(
              'Tap, hover or focus me',
              style: theme.textStyles.onCard.text.small,
            ),
          ),
        ),
      ),
    );
  }

  static Widget hoverFeedback(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return Center(
      child: ImpaktfullUiHoverFeedback(
        builder: (context, isHovered) => ImpaktfullUiContainer(
          width: 240,
          height: 96,
          borderRadius: theme.dimens.borderRadiusLarge,
          color: isHovered ? theme.colors.card2 : theme.colors.card,
          border: Border.all(color: theme.colors.border),
          child: Center(
            child: Text(
              isHovered ? 'Hovering' : 'Hover me with a mouse',
              style: theme.textStyles.onCard.text.small,
            ),
          ),
        ),
      ),
    );
  }

  static Widget focusFeedback(BuildContext context) =>
      const Center(child: _FocusFeedbackPreview());

  static Widget statusBar(BuildContext context) => const _CaptionedPreview(
        caption: 'Sets the colour of the icons of the status bar of a phone '
            'for the screen below it. Nothing to see on the web.',
        child: SizedBox(),
      );

  static Widget theme(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final colors = theme.colors;
    final swatches = [
      ('primary', colors.primary),
      ('accent', colors.accent),
      ('canvas', colors.canvas),
      ('card', colors.card),
      ('card2', colors.card2),
      ('text', colors.text),
      ('success', colors.success),
      ('warning', colors.warning),
      ('error', colors.error),
    ];
    return Center(
      child: ImpaktfullUiAutoLayout.vertical(
        spacing: 16,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImpaktfullUiWrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (name, color) in swatches)
                ImpaktfullUiTooltip(
                  message: 'theme.colors.$name',
                  child: ImpaktfullUiContainer(
                    width: 36,
                    height: 36,
                    color: color,
                    borderRadius: theme.dimens.borderRadius,
                    border: Border.all(color: colors.border),
                    child: const SizedBox(),
                  ),
                ),
            ],
          ),
          ImpaktfullUiButton(
            type: ImpaktfullUiButtonType.secondaryGrey,
            title: 'Open the theme builder',
            onTap: () => ImpaktfullUiNavigator.instance.goToThemeBuilder(),
          ),
        ],
      ),
    );
  }
}

class _CaptionedPreview extends StatelessWidget {
  final String caption;
  final Widget child;

  const _CaptionedPreview({required this.caption, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: ImpaktfullUiAutoLayout.vertical(
          spacing: 16,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            child,
            Text(
              caption,
              textAlign: TextAlign.center,
              style: theme.textStyles.onCanvasTertiary.text.small,
            ),
          ],
        ),
      ),
    );
  }
}

/// A screen of an app in a small frame: what `ImpaktfullUiApp` hosts.
class _MiniApp extends StatelessWidget {
  const _MiniApp();

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiContainer(
      width: 240,
      height: 150,
      color: theme.colors.canvas,
      borderRadius: theme.dimens.borderRadiusLarge,
      border: Border.all(color: theme.colors.border),
      child: ImpaktfullUiAutoLayout.vertical(
        children: [
          ImpaktfullUiContainer(
            color: theme.colors.card,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Text(
              'My app',
              style: theme.textStyles.onCard.text.small
                  .copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          const ImpaktfullUiDivider(),
          Expanded(
            child: Center(
              child: ImpaktfullUiButton(
                type: ImpaktfullUiButtonType.primary,
                size: ImpaktfullUiButtonSize.small,
                title: 'Get started',
                onTap: () => ImpaktfullUiNotification.show(title: 'Welcome'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OpenScreenButton extends StatelessWidget {
  final String title;
  final Route<void> Function(WidgetBuilder builder) routeOf;

  const _OpenScreenButton({required this.title, required this.routeOf});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ImpaktfullUiButton(
        type: ImpaktfullUiButtonType.secondaryGrey,
        title: title,
        onTap: () => Navigator.of(context).push(
          routeOf(
            (context) => ImpaktfullUiScreen(
              title: 'Invoice INV-2041',
              onBackTapped: () => Navigator.of(context).pop(),
              child: ImpaktfullUiPlaceholder(
                title: 'A new screen',
                subtitle: 'Go back with the button in the nav bar.',
                asset: ImpaktfullUiTheme.of(context).assets.icons.file,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FocusFeedbackPreview extends StatefulWidget {
  const _FocusFeedbackPreview();

  @override
  State<_FocusFeedbackPreview> createState() => _FocusFeedbackPreviewState();
}

class _FocusFeedbackPreviewState extends State<_FocusFeedbackPreview> {
  var _hasFocus = true;

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiAutoLayout.vertical(
      spacing: 16,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ImpaktfullUiFocusFeedback(
          hasFocus: _hasFocus,
          borderRadius: theme.dimens.borderRadius,
          child: ImpaktfullUiContainer(
            width: 200,
            height: 64,
            color: theme.colors.card,
            borderRadius: theme.dimens.borderRadius,
            border: Border.all(color: theme.colors.border),
            child: Center(
              child: Text(
                _hasFocus ? 'Has focus' : 'No focus',
                style: theme.textStyles.onCard.text.small,
              ),
            ),
          ),
        ),
        ImpaktfullUiButton(
          type: ImpaktfullUiButtonType.secondaryGrey,
          size: ImpaktfullUiButtonSize.small,
          title: _hasFocus ? 'Remove the focus' : 'Give it focus',
          onTap: () => setState(() => _hasFocus = !_hasFocus),
        ),
      ],
    );
  }
}
