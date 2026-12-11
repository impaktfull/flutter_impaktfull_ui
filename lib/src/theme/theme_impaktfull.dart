part of 'theme.dart';

/// The impaktfull branding of impaktfull.com: what
/// [ImpaktfullUiTheme.getDefault] and [ImpaktfullUiTheme.getDefaultDark]
/// return.
///
/// It is [ImpaktfullUiDefaultTheme.withMinimalChanges] with the base tokens of
/// the brand (Geist, an ink and paper palette with the purple accent, hairline
/// borders, depth from surface steps instead of drop shadows) and the
/// component tokens that make it calm and compact on top. Like a design system
/// preset, it only reaches the components through their tokens: every value
/// below can be changed again with `copyWith`.
///
/// `withMinimalChanges` itself keeps its own defaults, so a theme that is built
/// with it (and the shadcn/ui and Ant Design themes, which start from it) does
/// not change with this one.
abstract final class _ImpaktfullTheme {
  /// The accent of impaktfull: focus, selection and highlights, used
  /// sparingly.
  static const accent = Color(0xFF7D64F2);

  /// The ink of the brand: the text in light, the canvas in dark.
  static const _ink = Color(0xFF060607);

  static ImpaktfullUiTheme<T> build<T extends Object>({
    required Brightness brightness,
    required String? package,
    required String? assetSuffix,
    required String? fontFamilyDisplay,
    required String? fontFamilyText,
    required String? fontFamilyMono,
    T? customTheme,
  }) {
    final isDark = brightness == Brightness.dark;
    final colors = isDark ? _darkColors : _lightColors;
    final textStyles = _textStyles(
      colors: colors,
      fontFamilyDisplay: fontFamilyDisplay,
      fontFamilyText: fontFamilyText,
    );
    final base = ImpaktfullUiDefaultTheme.withMinimalChanges<T>(
      label: isDark ? 'impaktfull Dark Theme' : 'impaktfull Theme',
      brightness: brightness,
      colors: colors,
      textStyles: textStyles,
      // `radius-s` (10) for a button, an input field and a small surface,
      // `radius` (16) for a card, a dialog and a sheet.
      radius: 10,
      borderRadiusLarge: BorderRadius.circular(16),
      borderRadiusExtraLarge: BorderRadius.circular(20),
      shadows: isDark ? _darkShadows : _lightShadows,
      package: package,
      assetSuffix: assetSuffix,
      customTheme: customTheme,
    );
    final components = _ImpaktfullComponents(fontFamilyMono: fontFamilyMono);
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

  /// White panels on a very light neutral canvas, ink text, and the ink at
  /// 60 % for everything secondary. Borders are the ink at 8 %.
  static const _lightColors = ImpaktfullUiColorTheme(
    primary: _ink,
    accent: accent,
    secondary: accent,
    tertiary: Color(0x99060607),
    canvas: Color(0xFFF6F6F7),
    card: Color(0xFFFFFFFF),
    card2: Color(0xFFF2F2F3),
    border: Color(0x14060607),
    shadow: Color(0x14060607),
    text: _ink,
    textSecondary: Color(0x99060607),
    textTertiary: Color(0x99060607),
    textOnPrimary: Color(0xFFFFFFFF),
    textOnAccent: Color(0xFFFFFFFF),
    textOnSecondary: Color(0xFFFFFFFF),
    textOnDestructive: Color(0xFFFFFFFF),
    warning: Color(0xFFF59E0B),
    error: Color(0xFFDC2626),
    info: Color(0xFF2563EB),
    success: Color(0xFF16A34A),
    destructive: Color(0xFFDC2626),
  );

  /// The website is dark first: a near-black canvas, a card one step up (the
  /// step does the work a shadow does in light), hairlines of white at 8 %,
  /// near-white ink and a muted grey for everything secondary.
  static const _darkColors = ImpaktfullUiColorTheme(
    primary: Color(0xFFEDEDEF),
    accent: accent,
    secondary: accent,
    tertiary: Color(0xFF8A8A93),
    canvas: _ink,
    card: Color(0xFF0F0F12),
    card2: Color(0xFF18181C),
    border: Color(0x14FFFFFF),
    shadow: Color(0x66000000),
    text: Color(0xFFEDEDEF),
    textSecondary: Color(0xFF8A8A93),
    textTertiary: Color(0xFF8A8A93),
    textOnPrimary: _ink,
    textOnAccent: Color(0xFFFFFFFF),
    textOnSecondary: Color(0xFFFFFFFF),
    textOnDestructive: Color(0xFFFFFFFF),
    warning: Color(0xFFF59E0B),
    error: Color(0xFFEF4444),
    info: Color(0xFF3B82F6),
    success: Color(0xFF22C55E),
    destructive: Color(0xFFDC2626),
  );

  /// `hair-strong`: the border of a ghost button, a control that needs more
  /// contrast than a hairline.
  static Color _borderStrong(bool isDark) =>
      isDark ? const Color(0x29FFFFFF) : const Color(0x29060607);

  /// `tint`: the subtle wash of a hovered or selected row.
  static Color _tint(bool isDark) =>
      isDark ? const Color(0x08FFFFFF) : const Color(0x08060607);

  /// Very soft, layered shadows in light: a contact shadow and a faint ambient
  /// one. Depth comes from the surfaces and their hairlines first.
  static const _lightShadows = ImpaktfullUiShadowsTheme(
    extraSmall: [
      BoxShadow(color: Color(0x0A060607), offset: Offset(0, 1), blurRadius: 2),
    ],
    small: [
      BoxShadow(color: Color(0x0A060607), offset: Offset(0, 1), blurRadius: 2),
      BoxShadow(
        color: Color(0x0F060607),
        offset: Offset(0, 4),
        blurRadius: 12,
        spreadRadius: -6,
      ),
    ],
    medium: [
      BoxShadow(color: Color(0x0A060607), offset: Offset(0, 2), blurRadius: 4),
      BoxShadow(
        color: Color(0x14060607),
        offset: Offset(0, 12),
        blurRadius: 32,
        spreadRadius: -8,
      ),
    ],
    large: [
      BoxShadow(color: Color(0x0A060607), offset: Offset(0, 4), blurRadius: 8),
      BoxShadow(
        color: Color(0x1F060607),
        offset: Offset(0, 20),
        blurRadius: 40,
        spreadRadius: -12,
      ),
    ],
    extraLarge: [
      BoxShadow(color: Color(0x0D060607), offset: Offset(0, 8), blurRadius: 16),
      BoxShadow(
        color: Color(0x29060607),
        offset: Offset(0, 32),
        blurRadius: 64,
        spreadRadius: -16,
      ),
    ],
  );

  /// Almost no shadows in dark: a card stands on its surface step. Only what
  /// floats over the page (a menu, a dialog) keeps a dark halo, so it does not
  /// melt into what is under it.
  static const _darkShadows = ImpaktfullUiShadowsTheme(
    extraSmall: [],
    small: [],
    medium: [
      BoxShadow(
        color: Color(0x80000000),
        offset: Offset(0, 12),
        blurRadius: 32,
        spreadRadius: -8,
      ),
    ],
    large: [
      BoxShadow(
        color: Color(0x99000000),
        offset: Offset(0, 20),
        blurRadius: 40,
        spreadRadius: -12,
      ),
    ],
    extraLarge: [
      BoxShadow(
        color: Color(0xB3000000),
        offset: Offset(0, 32),
        blurRadius: 64,
        spreadRadius: -16,
      ),
    ],
  );

  /// One family for display and text, with body text and controls at 14:
  ///
  /// | style | size / line height | weight | letter spacing |
  /// |---|---|---|---|
  /// | text extraLarge / large / medium / small / extraSmall | 18/28, 16/24, 14/20, 13/20, 12/16 | 400 | 0 |
  /// | display extraLarge2 / extraLarge / large / medium / small / extraSmall | 40/44, 32/36, 24/28, 20/24, 18/24, 16/22 | 500 | -0.02em |
  static ImpaktfullUiTextStylesTheme _textStyles({
    required ImpaktfullUiColorTheme colors,
    required String? fontFamilyDisplay,
    required String? fontFamilyText,
  }) {
    final base = ImpaktfullUiTextStylesTheme.getDefault(
      colors: colors,
      fontFamilyDisplay: fontFamilyDisplay,
      fontFamilyText: fontFamilyText,
      fontWeightDisplay: FontWeight.w500,
      fontWeightText: FontWeight.w400,
    );
    TextStyle size(
      TextStyle style,
      double fontSize,
      double lineHeight, {
      bool heading = false,
    }) =>
        style.copyWith(
          fontSize: fontSize,
          height: lineHeight / fontSize,
          letterSpacing: heading ? -0.02 * fontSize : null,
          leadingDistribution: TextLeadingDistribution.even,
        );
    ImpaktfullUiTextStyleTheme refine(ImpaktfullUiTextStyleTheme style) =>
        ImpaktfullUiTextStyleTheme(
          display: ImpaktfullUiTextStyleDisplayTheme(
            extraLarge2: size(style.display.extraLarge2, 40, 44, heading: true),
            extraLarge: size(style.display.extraLarge, 32, 36, heading: true),
            large: size(style.display.large, 24, 28, heading: true),
            medium: size(style.display.medium, 20, 24, heading: true),
            small: size(style.display.small, 18, 24, heading: true),
            extraSmall: size(style.display.extraSmall, 16, 22, heading: true),
          ),
          text: ImpaktfullUiTextStyleTextTheme(
            extraLarge: size(style.text.extraLarge, 18, 28),
            large: size(style.text.large, 16, 24),
            medium: size(style.text.medium, 14, 20),
            small: size(style.text.small, 13, 20),
            extraSmall: size(style.text.extraSmall, 12, 16),
          ),
        );
    return ImpaktfullUiTextStylesTheme(
      onCanvas: refine(base.onCanvas),
      onCanvasAccent: refine(base.onCanvasAccent),
      onCanvasSecondary: refine(base.onCanvasSecondary),
      onCanvasTertiary: refine(base.onCanvasTertiary),
      onCard: refine(base.onCard),
      onCardAccent: refine(base.onCardAccent),
      onCardSecondary: refine(base.onCardSecondary),
      onCardTertiary: refine(base.onCardTertiary),
      onCardDestructive: refine(base.onCardDestructive),
      onPrimary: refine(base.onPrimary),
      onAccent: refine(base.onAccent),
      onSecondary: refine(base.onSecondary),
      onDestructive: refine(base.onDestructive),
    );
  }

  static ImpaktfullUiComponentsTheme _components(
    ImpaktfullUiTheme base, {
    required String? fontFamilyMono,
  }) {
    final isDark = base.brightness == Brightness.dark;
    final components = base.components;
    final colors = base.colors;
    final textStyles = base.textStyles;
    final dimens = base.dimens;
    final shadows = base.shadows;
    final borderStrong = _borderStrong(isDark);
    final tint = _tint(isDark);
    TextStyle weight(TextStyle style, FontWeight fontWeight) =>
        style.copyWith(fontWeight: fontWeight);
    // Small labels (a badge, a chip, an overline) in the mono family.
    TextStyle mono(TextStyle style) => style.copyWith(
          fontFamily: fontFamilyMono ?? style.fontFamily,
          fontSize: 12,
          height: 16 / 12,
          letterSpacing: 0,
        );
    // A status badge: a faint tint of its color with a hairline of the same
    // color, instead of a solid 50 % border.
    Color statusTint(Color color) =>
        color.withValues(alpha: isDark ? 0.12 : 0.08);
    Color statusEdge(Color color) =>
        color.withValues(alpha: isDark ? 0.32 : 0.24);
    // The primary button carries the accent, like `bg-primary` of a coloured
    // shadcn/ui theme. Its text must stay readable: the accent is darkened
    // until `textOnAccent` meets WCAG AA (4.5) on it, a shade the eye still
    // reads as the accent (`0xFF7156F1` for the impaktfull purple, 4.9).
    // Hover and press are a step darker.
    final buttonAccent = _readableShade(colors.accent, colors.textOnAccent);
    final primaryHover = _darker(buttonAccent, 0.03);
    final primaryPressed = _darker(buttonAccent, 0.05);
    // The secondary grey button is filled with the text colour at the
    // strength of a hairline (8 %), so it shows on the canvas and on a card
    // alike, in light and in dark; hover adds a step and press goes to the
    // strength of a strong hairline (16 %).
    final greyFill = colors.text.withValues(alpha: 0.08);
    final greyFillHover = colors.text.withValues(alpha: 0.12);
    final greyFillPressed = colors.text.withValues(alpha: 0.16);
    return components.copyWith(
      badge: components.badge.copyWith(
        colors: ImpaktfullUiBadgeColorTheme(
          // The accent chip of the brand: ink text in a hairline of the accent
          // at 45 %.
          primaryText: colors.text,
          primaryBorder: colors.accent.withValues(alpha: 0.45),
          primaryBackground: colors.accent.withValues(alpha: 0.08),
          secondaryText: colors.text,
          secondaryBorder: colors.secondary.withValues(alpha: 0.45),
          secondaryBackground: colors.secondary.withValues(alpha: 0.08),
          // The chip of the brand: a hairline pill in the muted color.
          neutralText: colors.textTertiary,
          neutralBorder: borderStrong,
          neutralBackground: Colors.transparent,
          errorText: colors.error,
          errorBorder: statusEdge(colors.error),
          errorBackground: statusTint(colors.error),
          warningText: isDark ? colors.warning : const Color(0xFFB45309),
          warningBorder: statusEdge(colors.warning),
          warningBackground: statusTint(colors.warning),
          successText: colors.success,
          successBorder: statusEdge(colors.success),
          successBackground: statusTint(colors.success),
        ),
        dimens: components.badge.dimens.copyWith(
          borderRadius: dimens.borderRadiusCircle,
          closeIconSize: 12,
        ),
        textStyles: ImpaktfullUiBadgeTextStyleTheme(
          small: mono(textStyles.onCard.text.extraSmall),
          medium: mono(textStyles.onCard.text.extraSmall),
          large: mono(textStyles.onCard.text.small),
        ),
      ),
      bottomNavigationItem: components.bottomNavigationItem.copyWith(
        colors: components.bottomNavigationItem.colors.copyWith(
          active: colors.text,
          inactive: colors.textTertiary,
          selectedPill: colors.text.withValues(alpha: 0.08),
        ),
        textStyles: components.bottomNavigationItem.textStyles.copyWith(
          activeLabel:
              weight(textStyles.onCard.text.extraSmall, FontWeight.w500),
          inActiveLabel: weight(
              textStyles.onCardTertiary.text.extraSmall, FontWeight.w500),
        ),
      ),
      bottomSheet: components.bottomSheet.copyWith(
        dimens: components.bottomSheet.dimens.copyWith(
          borderRadius: const BorderRadiusDirectional.vertical(
            top: Radius.circular(16),
          ),
          padding: const EdgeInsetsDirectional.all(20),
          handleWidth: 36,
          closeIconButtonSize: 36,
        ),
        colors: components.bottomSheet.colors.copyWith(
          handle: borderStrong,
          icons: colors.textTertiary,
        ),
        textStyles: components.bottomSheet.textStyles.copyWith(
          subtitle: textStyles.onCardTertiary.text.medium,
        ),
      ),
      button: components.button.copyWith(
        // The primary button carries the accent of the brand with white text,
        // in light and in dark: the one place a screen asks for an action.
        // The secondary one is a ghost with a strong hairline, the secondary
        // grey one a quiet fill of the text colour without a border (the
        // selected button of a button group), the tertiary one is text: all
        // three stay neutral.
        colors: components.button.colors.copyWith(
          primary: buttonAccent,
          primaryBorder: buttonAccent,
          secondary: Colors.transparent,
          secondaryBorder: borderStrong,
          secondaryGrey: greyFill,
          secondaryGreyBorder: Colors.transparent,
          primaryHover: ImpaktfullUiButtonStateColorTheme(
            background: primaryHover,
            border: primaryHover,
          ),
          primaryPressed: ImpaktfullUiButtonStateColorTheme(
            background: primaryPressed,
            border: primaryPressed,
          ),
          secondaryHover: ImpaktfullUiButtonStateColorTheme(
            border: colors.text,
          ),
          secondaryGreyHover: ImpaktfullUiButtonStateColorTheme(
            background: greyFillHover,
          ),
          secondaryGreyPressed: ImpaktfullUiButtonStateColorTheme(
            background: greyFillPressed,
          ),
          tertiaryHover: ImpaktfullUiButtonStateColorTheme(
            background: tint,
          ),
        ),
        // 14 at 500 on every button: a button is a control, not a heading.
        textStyles: ImpaktfullUiButtonTextStyleTheme(
          primary: weight(textStyles.onAccent.text.medium, FontWeight.w500),
          alternative: weight(textStyles.onCard.text.medium, FontWeight.w500),
          grey: weight(textStyles.onCard.text.medium, FontWeight.w500),
          destructivePrimary:
              weight(textStyles.onDestructive.text.medium, FontWeight.w500),
          // The red of a destructive secondary, tertiary or link button is a
          // shade of `destructive` that reads (4.5) on the canvas and on the
          // cards.
          destructiveAlternative: weight(
            textStyles.onCardDestructive.text.medium.copyWith(
              color: _readableOn(
                colors.destructive,
                [colors.canvas, colors.card, colors.card2],
              ),
            ),
            FontWeight.w500,
          ),
        ),
        // Medium is as high as an input field, so a button lines up with the
        // field next to it, and meets the iOS tap target guideline (44); large
        // meets the Android one (48).
        dimens: components.button.dimens.copyWith(
          sizes: const ImpaktfullUiButtonSizesDimensTheme(
            extraSmall: ImpaktfullUiButtonSizeDimensTheme(
              height: 28,
              padding: EdgeInsets.symmetric(horizontal: 10),
              spacing: 6,
              iconSize: 14,
              loadingSize: 14,
            ),
            small: ImpaktfullUiButtonSizeDimensTheme(
              height: 36,
              padding: EdgeInsets.symmetric(horizontal: 12),
              spacing: 6,
              iconSize: 16,
              loadingSize: 16,
            ),
            medium: ImpaktfullUiButtonSizeDimensTheme(
              height: 44,
              padding: EdgeInsets.symmetric(horizontal: 18),
              spacing: 8,
              iconSize: 16,
              loadingSize: 16,
            ),
            large: ImpaktfullUiButtonSizeDimensTheme(
              height: 48,
              padding: EdgeInsets.symmetric(horizontal: 20),
              spacing: 8,
              iconSize: 18,
              loadingSize: 18,
            ),
            extraLarge: ImpaktfullUiButtonSizeDimensTheme(
              height: 56,
              padding: EdgeInsets.symmetric(horizontal: 24),
              spacing: 8,
              iconSize: 20,
              loadingSize: 20,
            ),
          ),
        ),
        shadows: const ImpaktfullUiButtonShadowsTheme(
          primary: [],
          secondary: [],
          destructive: [],
        ),
      ),
      card: components.card.copyWith(
        dimens: components.card.dimens.copyWith(
          borderRadius: dimens.borderRadiusLarge,
          padding: const EdgeInsets.all(20),
        ),
        shadows: ImpaktfullUiCardShadowsTheme(card: shadows.small),
      ),
      checkbox: components.checkbox.copyWith(
        colors: components.checkbox.colors.copyWith(
          borderColor: borderStrong,
        ),
        dimens: components.checkbox.dimens.copyWith(
          size: 18,
          iconSize: 14,
          borderRadius: BorderRadius.circular(5),
        ),
      ),
      // The chip of the brand: a hairline pill with muted mono text, and an
      // accent hairline with ink text when it is selected.
      chip: components.chip.copyWith(
        colors: ImpaktfullUiChipColorTheme(
          background: Colors.transparent,
          backgroundSelected: colors.accent.withValues(alpha: 0.08),
          border: borderStrong,
          borderSelected: colors.accent.withValues(alpha: 0.45),
          text: colors.textTertiary,
          textSelected: colors.text,
        ),
        dimens: components.chip.dimens.copyWith(
          borderRadius: dimens.borderRadiusCircle,
          minHeight: 28,
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
          spacing: 6,
          iconSize: 14,
        ),
        textStyles: ImpaktfullUiChipTextStyleTheme(
          title: mono(textStyles.onCardTertiary.text.extraSmall),
          titleSelected: mono(textStyles.onCard.text.extraSmall),
        ),
      ),
      cmsHeader: components.cmsHeader.copyWith(
        colors: components.cmsHeader.colors.copyWith(
          icons: colors.text,
        ),
        textStyles: components.cmsHeader.textStyles.copyWith(
          title: textStyles.onCard.display.medium,
          subtitle: textStyles.onCardTertiary.text.medium,
        ),
        shadows: const ImpaktfullUiCmsHeaderShadowsTheme(background: []),
      ),
      dateInputField: components.dateInputField.copyWith(
        dimens: components.dateInputField.dimens.copyWith(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
          minHeight: 44,
          iconSize: 16,
        ),
        textStyles: components.dateInputField.textStyles.copyWith(
          placeholder: textStyles.onCardTertiary.text.medium,
        ),
      ),
      datePicker: components.datePicker.copyWith(
        textStyles: components.datePicker.textStyles.copyWith(
          weekday: weight(
              textStyles.onCardTertiary.text.extraSmall, FontWeight.w500),
          // A selected day is on the accent.
          cellSelected: weight(textStyles.onAccent.text.small, FontWeight.w500),
        ),
      ),
      divider: components.divider.copyWith(
        colors: components.divider.colors.copyWith(color: colors.border),
        dimens: components.divider.dimens.copyWith(thickness: 1),
      ),
      dropdown: components.dropdown.copyWith(
        dimens: components.dropdown.dimens.copyWith(
          borderRadius: BorderRadius.circular(12),
          padding: const EdgeInsets.all(4),
          spacing: 2,
        ),
      ),
      filePicker: components.filePicker.copyWith(
        textStyles: components.filePicker.textStyles.copyWith(
          title: weight(textStyles.onCard.text.medium, FontWeight.w500),
          subtitle: textStyles.onCardTertiary.text.small,
        ),
      ),
      floatingActionButton: components.floatingActionButton.copyWith(
        textStyles: components.floatingActionButton.textStyles.copyWith(
          label: weight(textStyles.onAccent.text.medium, FontWeight.w500),
        ),
      ),
      horizontalTab: components.horizontalTab.copyWith(
        // A selected tab is a quiet neutral surface, the others have none.
        colors: components.horizontalTab.colors.copyWith(
          backgroundSelectedTab: colors.card2,
          backgroundUnSelectedTab: Colors.transparent,
        ),
        dimens: components.horizontalTab.dimens.copyWith(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        ),
        textStyles: components.horizontalTab.textStyles.copyWith(
          selected: weight(textStyles.onCard.text.medium, FontWeight.w500),
          unselected:
              weight(textStyles.onCardTertiary.text.medium, FontWeight.w500),
        ),
      ),
      horizontalTabs: components.horizontalTabs.copyWith(
        dimens: components.horizontalTabs.dimens.copyWith(
          height: 40,
          spacing: 4,
        ),
      ),
      iconButton: components.iconButton.copyWith(
        dimens: components.iconButton.dimens.copyWith(
          padding: const EdgeInsets.all(10),
          iconSize: 20,
          borderRadius: dimens.borderRadius,
        ),
      ),
      inputField: components.inputField.copyWith(
        dimens: components.inputField.dimens.copyWith(
          padding: const EdgeInsetsDirectional.only(start: 12, end: 12),
          paddingWithActions:
              const EdgeInsetsDirectional.only(start: 12, end: 4),
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
          minHeight: 44,
          iconSize: 16,
          labelSpacing: 6,
        ),
        textStyles: components.inputField.textStyles.copyWith(
          placeholder: textStyles.onCardTertiary.text.medium,
        ),
      ),
      introduction: components.introduction.copyWith(
        textStyles: components.introduction.textStyles.copyWith(
          title: textStyles.onCanvas.display.large,
        ),
      ),
      listItem: components.listItem.copyWith(
        colors: components.listItem.colors.copyWith(
          icons: colors.textTertiary,
        ),
        dimens: components.listItem.dimens.copyWith(
          leadingSize: 20,
          trailingSize: 16,
        ),
      ),
      loadingErrorData: components.loadingErrorData.copyWith(
        textStyles: components.loadingErrorData.textStyles.copyWith(
          noDataTitle: textStyles.onCanvas.display.extraSmall,
          noDataMessage: textStyles.onCanvasTertiary.text.medium,
          errorTitle: textStyles.onCanvas.display.extraSmall,
          errorMessage: textStyles.onCanvasTertiary.text.medium,
        ),
      ),
      markdown: components.markdown.copyWith(
        textStyles: components.markdown.textStyles.copyWith(
          h1: textStyles.onCanvas.display.large,
          h2: textStyles.onCanvas.display.medium,
          h3: textStyles.onCanvas.display.small,
          h4: textStyles.onCanvas.display.extraSmall,
          h5: weight(textStyles.onCanvas.text.medium, FontWeight.w500),
          h6: weight(textStyles.onCanvasTertiary.text.medium, FontWeight.w500),
          paragraph: textStyles.onCanvas.text.medium,
          orderedList: textStyles.onCanvas.text.medium,
          unorderedList: textStyles.onCanvas.text.medium,
          link:
              weight(textStyles.onCanvas.text.medium, FontWeight.w500).copyWith(
            decoration: TextDecoration.underline,
            decorationColor: colors.accent,
          ),
          code: textStyles.onCanvas.text.small.copyWith(
            fontFamily: fontFamilyMono,
          ),
          alt: textStyles.onCanvasTertiary.text.small,
        ),
      ),
      metric: components.metric.copyWith(
        textStyles: components.metric.textStyles.copyWith(
          title: weight(textStyles.onCardTertiary.text.small, FontWeight.w500),
          value: textStyles.onCard.display.large,
        ),
      ),
      modal: components.modal.copyWith(
        dimens: components.modal.dimens.copyWith(
          borderRadius: dimens.borderRadiusLarge,
          padding: const EdgeInsets.all(20),
          contentPadding: const EdgeInsets.all(20),
          closeIconButtonSize: 36,
        ),
        colors: components.modal.colors.copyWith(
          closeIcon: colors.textTertiary,
          leadingHeaderIcon: colors.text,
          barrier: Colors.black.withValues(alpha: isDark ? 0.6 : 0.4),
        ),
        textStyles: components.modal.textStyles.copyWith(
          subtitle: textStyles.onCardTertiary.text.medium,
          content: textStyles.onCard.text.medium,
        ),
      ),
      navBar: components.navBar.copyWith(
        colors: components.navBar.colors.copyWith(
          icons: colors.text,
        ),
        dimens: components.navBar.dimens.copyWith(
          actionSize: 40,
          minHeight: 56,
          sidePaddingWithActions: 10,
        ),
        textStyles: components.navBar.textStyles.copyWith(
          title: weight(textStyles.onCard.text.large, FontWeight.w500),
          subtitle: textStyles.onCardTertiary.text.small,
        ),
        // A bar is separated from the page by its hairline, not by a shadow.
        shadows: const ImpaktfullUiNavBarShadowsTheme(shadow: []),
      ),
      notification: components.notification.copyWith(
        dimens: components.notification.dimens.copyWith(
          borderRadius: dimens.borderRadiusLarge,
          iconSize: 20,
          closeIconSize: 16,
        ),
        textStyles: components.notification.textStyles.copyWith(
          title: weight(textStyles.onCard.text.medium, FontWeight.w500),
          subtitle: textStyles.onCardTertiary.text.medium,
        ),
      ),
      placeholder: components.placeholder.copyWith(
        textStyles: components.placeholder.textStyles.copyWith(
          title: textStyles.onCanvas.display.extraSmall,
          subtitle: textStyles.onCanvasTertiary.text.medium,
        ),
      ),
      sectionTitle: components.sectionTitle.copyWith(
        textStyles: components.sectionTitle.textStyles.copyWith(
          // The eyebrow of the brand: mono and muted.
          overline: mono(textStyles.onCardTertiary.text.extraSmall),
          subtitle: textStyles.onCardTertiary.text.small,
        ),
      ),
      // A track in a muted surface with the active segment raised on it.
      segmentedControl: components.segmentedControl.copyWith(
        colors: components.segmentedControl.colors.copyWith(
          background: colors.card2,
          activeBackground: isDark ? const Color(0xFF26262B) : colors.card,
          activeBorder: colors.border,
        ),
        dimens: components.segmentedControl.dimens.copyWith(
          borderRadius: dimens.borderRadius,
          activeBorderRadius: dimens.borderRadiusExtraSmall,
          // Segments of 48 inside the padding and the border of 1: the Android
          // tap target guideline.
          padding: const EdgeInsets.all(2),
          activeSpacing: 0,
          spacing: 0,
          height: 54,
        ),
        textStyles: components.segmentedControl.textStyles.copyWith(
          label: weight(textStyles.onCardTertiary.text.small, FontWeight.w500),
          activeLabel: weight(textStyles.onCard.text.small, FontWeight.w500),
        ),
      ),
      sidebarNavigation: components.sidebarNavigation.copyWith(
        dimens: components.sidebarNavigation.dimens.copyWith(
          padding: const EdgeInsetsDirectional.all(12),
          spacing: 2,
        ),
      ),
      sidebarNavigationItem: components.sidebarNavigationItem.copyWith(
        colors: components.sidebarNavigationItem.colors.copyWith(
          background: colors.card2,
          icons: colors.textTertiary,
        ),
        dimens: components.sidebarNavigationItem.dimens.copyWith(
          borderRadius: dimens.borderRadius,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          paddingWithSubItems:
              const EdgeInsetsDirectional.only(start: 10, end: 2),
          // 48 high with a line of 20: the Android tap target guideline.
          titlePadding: const EdgeInsets.symmetric(vertical: 14),
          iconSize: 18,
          contentSpacing: 10,
          spacing: 2,
        ),
      ),
      simpleListItem: components.simpleListItem.copyWith(
        dimens: components.simpleListItem.dimens.copyWith(
          // 48 high with one line of 20: the Android tap target guideline.
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          spacing: 12,
          titleSpacing: 2,
        ),
        textStyles: ImpaktfullUiSimpleListItemTextStyleTheme(
          title: weight(textStyles.onCard.text.medium, FontWeight.w500),
          titleDanger:
              weight(textStyles.onCardDestructive.text.medium, FontWeight.w500),
          subtitle: textStyles.onCardTertiary.text.small,
          subtitleDanger: textStyles.onCardDestructive.text.small,
        ),
      ),
      stepper: components.stepper.copyWith(
        textStyles: components.stepper.textStyles.copyWith(
          subtitle: textStyles.onCardTertiary.text.small,
        ),
      ),
      // A pill with a round thumb: 34 by 20, white on the accent when it is
      // on and on a strong hairline fill when it is off.
      switchTheme: components.switchTheme.copyWith(
        colors: components.switchTheme.colors.copyWith(
          active: const Color(0xFFFFFFFF),
          inactive: const Color(0xFFFFFFFF),
          inactiveBackground: borderStrong,
        ),
        dimens: components.switchTheme.dimens.copyWith(
          thumbSize: 16,
          verticalPadding: 2,
          horizontalPadding: 16,
          borderRadius: dimens.borderRadiusCircle,
          thumbBorderRadius: dimens.borderRadiusCircle,
        ),
      ),
      tableHeaderItem: components.tableHeaderItem.copyWith(
        textStyles: components.tableHeaderItem.textStyles.copyWith(
          title: weight(textStyles.onCardTertiary.text.small, FontWeight.w500),
        ),
      ),
      tableRowItem: components.tableRowItem.copyWith(
        textStyles: components.tableRowItem.textStyles.copyWith(
          subtitle: textStyles.onCardTertiary.text.small,
        ),
      ),
      tooltip: components.tooltip.copyWith(
        textStyles: components.tooltip.textStyles.copyWith(
          text: weight(textStyles.onPrimary.text.extraSmall, FontWeight.w500),
        ),
        dimens: components.tooltip.dimens.copyWith(
          borderRadius: dimens.borderRadiusSmall,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        ),
      ),
    );
  }
}

/// The component tokens of the impaktfull branding, kept on the theme so
/// [ImpaktfullUiTheme.copyWithBaseTokens] can lay them over the rebuilt
/// component themes again: without it, `getDefault().copyWithBaseTokens()`
/// would fall back to the component defaults of `withMinimalChanges`.
class _ImpaktfullComponents extends _BrandComponents {
  final String? fontFamilyMono;

  const _ImpaktfullComponents({required this.fontFamilyMono});

  /// [base] with the components of the branding, built from its base tokens
  /// and its brightness.
  @override
  ImpaktfullUiComponentsTheme apply(ImpaktfullUiTheme base) =>
      _ImpaktfullTheme._components(base, fontFamilyMono: fontFamilyMono);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _ImpaktfullComponents && fontFamilyMono == other.fontFamilyMono;

  @override
  int get hashCode => fontFamilyMono.hashCode;
}

/// [color] with [amount] less HSL lightness.
Color _darker(Color color, double amount) {
  final hsl = HSLColor.fromColor(color);
  return hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0)).toColor();
}

/// The contrast ratio of [a] and [b], as WCAG defines it.
double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final lighter = la > lb ? la : lb;
  final darker = la > lb ? lb : la;
  return (lighter + 0.05) / (darker + 0.05);
}

/// [color] as text on [surfaces]: darkened (on light surfaces) or lightened
/// (on dark ones) in small steps until it meets WCAG AA for normal text (4.5)
/// on each of them, or [color] itself when it already does.
Color _readableOn(Color color, List<Color> surfaces) {
  final lighten = surfaces.first.computeLuminance() < 0.5;
  bool readable(Color shade) =>
      surfaces.every((surface) => _contrast(shade, surface) >= 4.5);
  var shade = color;
  for (var i = 0; i < 40 && !readable(shade); i++) {
    shade = _darker(shade, lighten ? -0.01 : 0.01);
  }
  return shade;
}

/// [color], darkened in small steps until [text] on it meets WCAG AA for
/// normal text (4.5), or [color] itself when it already does or [text] is
/// darker than [color].
Color _readableShade(Color color, Color text) {
  if (text.computeLuminance() < color.computeLuminance()) return color;
  var shade = color;
  for (var i = 0; i < 40 && _contrast(shade, text) < 4.5; i++) {
    shade = _darker(shade, 0.01);
  }
  return shade;
}
