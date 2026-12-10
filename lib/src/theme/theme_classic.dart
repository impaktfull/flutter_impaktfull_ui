part of 'theme.dart';

/// The default theme of 0.80: what `ImpaktfullUiTheme.getClassic` and
/// `ImpaktfullUiTheme.getClassicDark` return.
///
/// The base tokens are the ones `getDefault` and `getDefaultDark` built in
/// 0.80 ([ImpaktfullUiDefaultTheme.withMinimalChanges] with the impaktfull
/// colours and Ubuntu and Geologica), and [_ClassicComponents] puts the
/// interaction defaults of 0.80 back on top of the component themes.
abstract final class _ClassicTheme {
  static const _accent = Color(0xFF7d64f2);

  static ImpaktfullUiTheme<T> build<T extends Object>({
    required Brightness brightness,
    required String? package,
    required String? assetSuffix,
    required String? fontFamilyDisplay,
    required String? fontFamilyText,
    T? customTheme,
  }) {
    final isDark = brightness == Brightness.dark;
    final base = isDark
        ? ImpaktfullUiDefaultTheme.withMinimalChanges<T>(
            label: 'impaktfull Classic Dark Theme',
            brightness: Brightness.dark,
            primary: const Color(0xFFF5F5F5),
            textOnPrimary: const Color(0xFF1A1A1A),
            accent: _accent,
            secondary: _accent,
            package: package,
            assetSuffix: assetSuffix,
            fontFamilyDisplay: fontFamilyDisplay,
            fontFamilyText: fontFamilyText,
            customTheme: customTheme,
          )
        : ImpaktfullUiDefaultTheme.withMinimalChanges<T>(
            label: 'impaktfull Classic Theme',
            primary: const Color(0xFF1A1A1A),
            accent: _accent,
            secondary: _accent,
            package: package,
            assetSuffix: assetSuffix,
            fontFamilyDisplay: fontFamilyDisplay,
            fontFamilyText: fontFamilyText,
            customTheme: customTheme,
          );
    const components = _ClassicComponents();
    return ImpaktfullUiTheme<T>._(
      label: base.label,
      brightness: base.brightness,
      assets: base.assets,
      colors: base.colors,
      textStyles: base.textStyles,
      dimens: base.dimens,
      durations: base.durations,
      shadows: base.shadows,
      components: components.apply(base),
      customTheme: base.customThemeOrNull,
      brandComponents: components,
    );
  }
}

/// The interaction defaults of 0.80, laid over the component themes that
/// [ImpaktfullUiComponentsTheme.getDefault] builds from the base tokens.
///
/// Kept on the theme so [ImpaktfullUiTheme.copyWithBaseTokens] keeps a
/// classic theme classic.
class _ClassicComponents extends _BrandComponents {
  const _ClassicComponents();

  @override
  ImpaktfullUiComponentsTheme apply(ImpaktfullUiTheme base) {
    final components = base.components;
    final touchFeedback = components.touchFeedback;
    final buttonColors = components.button.colors;
    final dropdown = components.dropdown;
    final modal = components.modal;
    final commandMenu = components.commandMenu;
    final tooltip = components.tooltip;
    return components.copyWith(
      // The overlay colours of the Material `ThemeData` (an ink splash on
      // Android), on a solid background too, and nothing scales.
      touchFeedback: ImpaktfullUiTouchFeedbackTheme(
        colors: const ImpaktfullUiTouchFeedbackColorTheme(),
        solidColors: const ImpaktfullUiTouchFeedbackColorTheme(),
        focusRing: touchFeedback.focusRing,
        motion: touchFeedback.motion.copyWith(
          scale: 1,
          surfaceScale: 1,
          // The default `hoverDuration` of an `InkWell`.
          hoverDuration: const Duration(milliseconds: 50),
        ),
      ),
      // No hover and pressed colours: the overlay of the touch feedback is the
      // feedback of every button. `copyWith` can not set them to null.
      button: components.button.copyWith(
        colors: ImpaktfullUiButtonColorTheme(
          primary: buttonColors.primary,
          primaryBorder: buttonColors.primaryBorder,
          secondary: buttonColors.secondary,
          secondaryBorder: buttonColors.secondaryBorder,
          tertiary: buttonColors.tertiary,
          tertiaryBorder: buttonColors.tertiaryBorder,
          destructive: buttonColors.destructive,
          destructiveBorder: buttonColors.destructiveBorder,
          raisedBackground: buttonColors.raisedBackground,
          primaryDisabled: buttonColors.primaryDisabled,
          secondaryPressed: buttonColors.secondaryPressed,
          secondaryDisabled: buttonColors.secondaryDisabled,
          tertiaryHover: buttonColors.tertiaryHover,
          tertiaryPressed: buttonColors.tertiaryPressed,
          tertiaryDisabled: buttonColors.tertiaryDisabled,
          destructiveDisabled: buttonColors.destructiveDisabled,
        ),
      ),
      // A fade, eased out when it opens and in when it closes, as long both
      // ways.
      dropdown: dropdown.copyWith(
        transition: const ImpaktfullUiOverlayTransitionTheme(
          scale: 1,
          curve: Curves.easeOut,
          reverseCurve: Curves.easeIn,
        ),
        durations: dropdown.durations.copyWith(
          overlayReverse: dropdown.durations.overlay,
        ),
      ),
      // The route transition of 0.80 (a fade, the scale of a Cupertino dialog
      // on iOS and macOS) in 150ms both ways. `copyWith` can not set the
      // transition to null.
      modal: ImpaktfullUiModalTheme(
        colors: modal.colors,
        textStyles: modal.textStyles,
        dimens: modal.dimens,
        assets: modal.assets,
        durations: const ImpaktfullUiModalDurationsTheme(
          transition: Duration(milliseconds: 150),
          transitionReverse: Duration(milliseconds: 150),
        ),
        transition: null,
      ),
      // The window appears at once.
      commandMenu: commandMenu.copyWith(
        transition: const ImpaktfullUiOverlayTransitionTheme(scale: 1),
        durations: commandMenu.durations.copyWith(transition: Duration.zero),
      ),
      // The fade of a Material `Tooltip`: 150ms in and 75ms out, with
      // `Curves.fastOutSlowIn` both ways.
      tooltip: tooltip.copyWith(
        transition: const ImpaktfullUiOverlayTransitionTheme(
          scale: 1,
          curve: Curves.fastOutSlowIn,
          reverseCurve: Curves.fastOutSlowIn,
        ),
        durations: tooltip.durations.copyWith(
          transition: const Duration(milliseconds: 150),
          transitionReverse: const Duration(milliseconds: 75),
        ),
      ),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is _ClassicComponents;

  @override
  int get hashCode => runtimeType.hashCode;
}
