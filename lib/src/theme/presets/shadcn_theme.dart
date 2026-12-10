import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

export 'shadcn_colors.dart';

/// An [ImpaktfullUiTheme] in the style of shadcn/ui.
///
/// This is not a port of shadcn/ui and it is not affiliated with it: the
/// components of this package are built differently, so a few details cannot
/// be reached from a theme. The
/// [design system themes](https://docs.page/impaktfull/flutter_impaktfull_ui/theming/design-system-themes)
/// page lists what differs.
///
/// ```dart
/// ImpaktfullUiApp(
///   title: 'My App',
///   impaktfullUiTheme: ImpaktfullUiShadcnTheme.light(fontFamily: 'Geist'),
///   home: const MyHomeScreen(),
/// )
/// ```
///
/// Sources of the tokens:
/// - <https://ui.shadcn.com/docs/theming> for the `default` base color. Every
///   hex below is a conversion of the published `oklch` value.
/// - the component sources of `shadcn-ui/ui` under
///   `apps/v4/registry/new-york-v4/ui/` for the classes of each component
///   (`h-9`, `px-4`, `rounded-md`, `ring-[3px]`, ...).
/// - the Tailwind v4 `theme.css` for the scale (`--spacing: 0.25rem`,
///   `--shadow-*`).
///
/// This package ships no fonts and does not bundle Geist. Declare the family
/// in the `pubspec.yaml` of the app and pass it as `fontFamily`; without one
/// the theme renders with the platform font.
abstract final class ImpaktfullUiShadcnTheme {
  /// `--background: oklch(1 0 0)`
  static const background = Color(0xFFFFFFFF);

  /// `--foreground: oklch(0.145 0 0)`
  static const foreground = Color(0xFF0A0A0A);

  /// `--card: oklch(1 0 0)`
  static const card = Color(0xFFFFFFFF);

  /// `--primary: oklch(0.205 0 0)`
  static const primary = Color(0xFF171717);

  /// `--primary-foreground: oklch(0.985 0 0)`
  static const primaryForeground = Color(0xFFFAFAFA);

  /// `--secondary`, `--muted` and `--accent`: `oklch(0.97 0 0)`
  static const muted = Color(0xFFF5F5F5);

  /// `--muted-foreground: oklch(0.556 0 0)`
  static const mutedForeground = Color(0xFF737373);

  /// `--destructive: oklch(0.577 0.245 27.325)`
  static const destructive = Color(0xFFE7000B);

  /// `--border` and `--input`: `oklch(0.922 0 0)`
  static const border = Color(0xFFE5E5E5);

  /// `--ring: oklch(0.708 0 0)`
  static const ring = Color(0xFFA1A1A1);

  /// `--background: oklch(0.145 0 0)` of `.dark`
  static const backgroundDark = Color(0xFF0A0A0A);

  /// `--foreground: oklch(0.985 0 0)` of `.dark`
  static const foregroundDark = Color(0xFFFAFAFA);

  /// `--card: oklch(0.205 0 0)` of `.dark`
  static const cardDark = Color(0xFF171717);

  /// `--primary: oklch(0.922 0 0)` of `.dark`
  static const primaryDark = Color(0xFFE5E5E5);

  /// `--primary-foreground: oklch(0.205 0 0)` of `.dark`
  static const primaryForegroundDark = Color(0xFF171717);

  /// `--muted: oklch(0.269 0 0)` of `.dark`
  static const mutedDark = Color(0xFF262626);

  /// `--muted-foreground: oklch(0.708 0 0)` of `.dark`
  static const mutedForegroundDark = Color(0xFFA1A1A1);

  /// `--destructive: oklch(0.704 0.191 22.216)` of `.dark`
  static const destructiveDark = Color(0xFFFF6467);

  /// `--border: oklch(1 0 0 / 10%)` of `.dark`
  static const borderDark = Color(0x1AFFFFFF);

  /// `--ring: oklch(0.556 0 0)` of `.dark`
  static const ringDark = Color(0xFF737373);

  /// The Tailwind colors the blocks of shadcn/ui reach for, since it has no
  /// warning, success or info token of its own: `amber-500`, `green-600` and
  /// `blue-600`.
  static const warning = Color(0xFFF0B100);

  /// See [warning].
  static const success = Color(0xFF00A63E);

  /// See [warning].
  static const info = Color(0xFF155DFC);

  /// `--radius-sm: calc(var(--radius) - 4px)`, with `--radius: 0.625rem`.
  static const radiusSmall = 6.0;

  /// `--radius-md: calc(var(--radius) - 2px)`: the radius of a button, an
  /// input field, a badge and a table.
  static const radiusMedium = 8.0;

  /// `--radius-lg: var(--radius)`: the radius of a dialog and of a tab list.
  static const radiusLarge = 10.0;

  /// `--radius-xl: calc(var(--radius) + 4px)`: the radius of a card.
  static const radiusExtraLarge = 14.0;

  /// `ring-[3px]`: the width of the focus ring, the most recognizable state
  /// of shadcn/ui.
  static const focusRingWidth = 3.0;

  /// `shadow-xs`: `0 1px 2px 0 rgb(0 0 0 / 0.05)`, on the outline button and
  /// on an input field.
  static const shadowExtraSmall = [
    BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 2),
  ];

  /// `shadow-sm`: `0 1px 3px 0 rgb(0 0 0 / 0.1), 0 1px 2px -1px rgb(0 0 0 /
  /// 0.1)`, on a card. The negative spread of the second layer is
  /// `spreadRadius: -1`.
  static const shadowSmall = [
    BoxShadow(color: Color(0x1A000000), offset: Offset(0, 1), blurRadius: 3),
    BoxShadow(
      color: Color(0x1A000000),
      offset: Offset(0, 1),
      blurRadius: 2,
      spreadRadius: -1,
    ),
  ];

  /// `shadow-lg`: `0 10px 15px -3px rgb(0 0 0 / 0.1), 0 4px 6px -4px rgb(0 0 0
  /// / 0.1)`, on a dialog and a popover.
  static const shadowLarge = [
    BoxShadow(color: Color(0x1A000000), offset: Offset(0, 10), blurRadius: 15),
    BoxShadow(
      color: Color(0x1A000000),
      offset: Offset(0, 4),
      blurRadius: 6,
      spreadRadius: -4,
    ),
  ];

  /// `--radius: 0.625rem`, the seed of the radius scale of shadcn/ui.
  static const radius = radiusLarge;

  /// The light theme of shadcn/ui: the `:root` block of its `default` base
  /// color.
  ///
  /// Pass the tokens of your own shadcn/ui theme to follow it, the same way a
  /// shadcn/ui project is themed by replacing its CSS variables:
  ///
  /// - [colors]: the colour variables of `:root`
  ///   ([ImpaktfullUiShadcnColors.light] by default).
  /// - [radius]: `--radius` (10 by default). The steps follow it like in
  ///   shadcn/ui: `--radius-sm` is `radius - 4`, `--radius-md` (a control)
  ///   `radius - 2`, `--radius-lg` (a dialog) `radius` and `--radius-xl` (a
  ///   card) `radius + 4`.
  /// - [fontFamily]: `--font-sans`, the font of every text, and
  ///   [fontFamilyDisplay] for the display styles (headings) when they use
  ///   another family. This package bundles no fonts: declare them in the
  ///   `pubspec.yaml` of the app.
  /// - [label]: the name of the theme, `shadcn/ui` by default.
  ///
  /// Every component that is not set here keeps the look of
  /// [ImpaktfullUiDefaultTheme.withMinimalChanges]; change a single
  /// component afterwards with `copyWith`.
  static ImpaktfullUiTheme<T> light<T extends Object>({
    ImpaktfullUiShadcnColors colors = ImpaktfullUiShadcnColors.light,
    double radius = ImpaktfullUiShadcnTheme.radius,
    String? fontFamily,
    String? fontFamilyDisplay,
    String? label,
    T? customTheme,
  }) =>
      _build(
        brightness: Brightness.light,
        colors: colors,
        radius: radius,
        fontFamily: fontFamily,
        fontFamilyDisplay: fontFamilyDisplay,
        label: label ?? 'shadcn/ui',
        customTheme: customTheme,
      );

  /// The dark theme of shadcn/ui: the `.dark` block of its `default` base
  /// color.
  ///
  /// Takes the same tokens as [light], with the colour variables of `.dark`
  /// ([ImpaktfullUiShadcnColors.dark] by default).
  static ImpaktfullUiTheme<T> dark<T extends Object>({
    ImpaktfullUiShadcnColors colors = ImpaktfullUiShadcnColors.dark,
    double radius = ImpaktfullUiShadcnTheme.radius,
    String? fontFamily,
    String? fontFamilyDisplay,
    String? label,
    T? customTheme,
  }) =>
      _build(
        brightness: Brightness.dark,
        colors: colors,
        radius: radius,
        fontFamily: fontFamily,
        fontFamilyDisplay: fontFamilyDisplay,
        label: label ?? 'shadcn/ui (dark)',
        customTheme: customTheme,
      );

  /// A step of the radius scale: `radius + delta`, never below 0.
  static double _radiusStep(double radius, double delta) =>
      (radius + delta).clamp(0, double.infinity).toDouble();

  static ImpaktfullUiTheme<T> _build<T extends Object>({
    required Brightness brightness,
    required ImpaktfullUiShadcnColors colors,
    required double radius,
    required String label,
    String? fontFamily,
    String? fontFamilyDisplay,
    T? customTheme,
  }) {
    final isDark = brightness == Brightness.dark;
    final primaryColor = colors.primary;
    final onPrimary = colors.primaryForeground;
    final mutedColor = colors.muted;
    final mutedText = colors.mutedForeground;
    final accentColor = colors.accent;
    final borderColor = colors.border;
    final textColor = colors.foreground;
    final destructiveColor = colors.destructive;
    final backgroundColor = colors.background;
    final cardColor = colors.card;
    final ringColor = colors.ring;
    // `focus-visible:ring-ring/50`.
    final focusRing = ringColor.withValues(alpha: 0.5);
    final radiusSmall = _radiusStep(radius, -4);
    final radiusMedium = _radiusStep(radius, -2);
    final radiusLarge = radius;
    final radiusExtraLarge = _radiusStep(radius, 4);

    final base = ImpaktfullUiDefaultTheme.withMinimalChanges<T>(
      label: label,
      brightness: brightness,
      // `--primary` is the background of a primary button, which this package
      // takes from `accent`.
      accent: primaryColor,
      textOnAccent: onPrimary,
      primary: primaryColor,
      textOnPrimary: onPrimary,
      // `--secondary` is a surface, not a text color, so `textSecondary` has
      // to be passed too: it follows `secondary` otherwise.
      secondary: colors.secondary,
      textSecondary: mutedText,
      tertiary: mutedText,
      textTertiary: mutedText,
      canvas: backgroundColor,
      card: cardColor,
      card2: mutedColor,
      border: borderColor,
      text: textColor,
      shadow: Colors.black,
      destructive: destructiveColor,
      error: destructiveColor,
      warning: colors.warning,
      success: colors.success,
      info: colors.info,
      // `rounded-md` is the radius of a control, so it is the seed. The two
      // steps above it are shadcn's own `--radius-lg` and `--radius-xl`
      // instead of the `+ 4` / `+ 8` of the seed.
      radius: radiusMedium,
      borderRadiusLarge: BorderRadius.circular(radiusLarge),
      borderRadiusExtraLarge: BorderRadius.circular(radiusExtraLarge),
      // `--spacing: 0.25rem`, the same unit as the default theme.
      spacingUnit: 4,
      // `text-sm` with `font-medium` on a control, `leading-normal` (1.5) for
      // text. Tailwind's `-0.011em` tracking on `text-sm` is not applied by
      // shadcn itself.
      // `text-sm` (14) is the size of body text and of the text in a
      // control, so `small` is `text-xs` (12) and `large` `text-base`.
      fontSizeText: 14,
      heightText: 1.5,
      fontFamilyDisplay: fontFamilyDisplay ?? fontFamily,
      fontFamilyText: fontFamily,
      package: null,
      customTheme: customTheme,
    );
    final components = base.components;
    final touchFeedbackColors = ImpaktfullUiTouchFeedbackColorTheme(
      hover: (isDark ? Colors.white : Colors.black).withValues(alpha: 0.04),
      highlight: (isDark ? Colors.white : Colors.black).withValues(alpha: 0.08),
      splash: Colors.transparent,
    );
    return base.copyWith(
      components: components.copyWith(
        button: components.button.copyWith(
          // `font-medium` (500) on every button, instead of the bold of the
          // default theme. There is no font weight per component in the base
          // tokens, so the five styles are given it here.
          textStyles: ImpaktfullUiButtonTextStyleTheme(
            primary: components.button.textStyles.primary
                .copyWith(fontWeight: FontWeight.w500, fontSize: 14),
            alternative: components.button.textStyles.alternative
                .copyWith(fontWeight: FontWeight.w500, fontSize: 14),
            grey: components.button.textStyles.grey
                .copyWith(fontWeight: FontWeight.w500, fontSize: 14),
            destructivePrimary: components.button.textStyles.destructivePrimary
                .copyWith(fontWeight: FontWeight.w500, fontSize: 14),
            destructiveAlternative: components
                .button.textStyles.destructiveAlternative
                .copyWith(fontWeight: FontWeight.w500, fontSize: 14),
          ),
          // `size-4` icons, `gap-2`, and the heights of `button.tsx`:
          // `sm` is `h-8 px-3`, the default `h-9 px-4`, `lg` is `h-10 px-6`.
          // shadcn/ui has no size below `sm` or above `lg`; those two follow
          // the same step of 4.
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
                height: 32,
                padding: EdgeInsets.symmetric(horizontal: 12),
                spacing: 6,
                iconSize: 16,
                loadingSize: 16,
              ),
              medium: ImpaktfullUiButtonSizeDimensTheme(
                height: 36,
                padding: EdgeInsets.symmetric(horizontal: 16),
                spacing: 8,
                iconSize: 16,
                loadingSize: 16,
              ),
              large: ImpaktfullUiButtonSizeDimensTheme(
                height: 40,
                padding: EdgeInsets.symmetric(horizontal: 24),
                spacing: 8,
                iconSize: 16,
                loadingSize: 16,
              ),
              extraLarge: ImpaktfullUiButtonSizeDimensTheme(
                height: 44,
                padding: EdgeInsets.symmetric(horizontal: 32),
                spacing: 8,
                iconSize: 18,
                loadingSize: 18,
              ),
            ),
          ),
          colors: components.button.colors.copyWith(
            // `hover:bg-primary/90` on a solid button, `hover:bg-accent` on
            // the outline and the ghost one. A disabled button is
            // `disabled:opacity-50`, which is what this package already does
            // when a state has no colors, so `*Disabled` stays null.
            primaryHover: ImpaktfullUiButtonStateColorTheme(
              background: primaryColor.withValues(alpha: 0.9),
            ),
            destructiveHover: ImpaktfullUiButtonStateColorTheme(
              background: destructiveColor.withValues(alpha: 0.9),
            ),
            // shadcn/ui has no `active:` color: a pressed button keeps its
            // hover color.
            primaryPressed: ImpaktfullUiButtonStateColorTheme(
              background: primaryColor.withValues(alpha: 0.9),
            ),
            destructivePressed: ImpaktfullUiButtonStateColorTheme(
              background: destructiveColor.withValues(alpha: 0.9),
            ),
            secondaryHover: ImpaktfullUiButtonStateColorTheme(
              background: accentColor,
              text: textColor,
            ),
            // The `secondary` variant of `button.tsx` is the grey secondary
            // button: `bg-secondary hover:bg-secondary/80` without a border.
            // The `secondary` type of this package is shadcn/ui's `outline`.
            secondaryGrey: colors.secondary,
            secondaryGreyBorder: Colors.transparent,
            secondaryGreyHover: ImpaktfullUiButtonStateColorTheme(
              background: colors.secondary.withValues(alpha: 0.8),
            ),
            secondaryGreyPressed: ImpaktfullUiButtonStateColorTheme(
              background: colors.secondary.withValues(alpha: 0.8),
            ),
            tertiaryHover: ImpaktfullUiButtonStateColorTheme(
              background: accentColor,
              text: textColor,
            ),
          ),
          // Only the outline button carries `shadow-xs`; the solid ones have
          // no shadow.
          shadows: const ImpaktfullUiButtonShadowsTheme(
            primary: [],
            secondary: shadowExtraSmall,
            destructive: [],
          ),
        ),
        // The selected button of a group is a step stronger than
        // `bg-secondary`, which is also the hover of an `outline` button:
        // `bg-input`, the border colour in light and white at 15 % in dark.
        buttonGroup: components.buttonGroup.copyWith(
          colors: components.buttonGroup.colors.copyWith(
            selected: isDark ? textColor.withValues(alpha: 0.15) : borderColor,
          ),
        ),
        // `input.tsx`: `h-9 rounded-md border bg-transparent px-3 py-1
        // text-base shadow-xs md:text-sm`, and on focus
        // `border-ring ring-ring/50 ring-[3px]`.
        inputField: components.inputField.copyWith(
          colors: components.inputField.colors.copyWith(
            borderFocused: ringColor,
            focusRing: focusRing,
          ),
          dimens: components.inputField.dimens.copyWith(
            minHeight: 36,
            padding: const EdgeInsetsDirectional.only(start: 12, end: 12),
            paddingWithActions:
                const EdgeInsetsDirectional.only(start: 12, end: 4),
            contentPadding: const EdgeInsets.symmetric(vertical: 4),
            borderWidth: 1,
            focusRingWidth: focusRingWidth,
          ),
        ),
        // The ring of everything that is not an input field: `outline-none`
        // plus `focus-visible:ring-[3px]`, with no offset.
        touchFeedback: components.touchFeedback.copyWith(
          focusRing: ImpaktfullUiFocusRingTheme(
            color: focusRing,
            width: focusRingWidth,
            offset: 0,
          ),
          // `hover:bg-accent` is a solid surface, not an overlay, so the
          // overlay stays subtle and the components that own a hover color
          // use theirs.
          colors: touchFeedbackColors,
          // The same overlay on a solid primary: shadcn/ui only has
          // `hover:bg-primary/90`, which the button theme draws.
          solidColors: touchFeedbackColors,
          // shadcn/ui does not scale a pressed element.
          motion: components.touchFeedback.motion.copyWith(
            scale: 1,
            surfaceScale: 1,
          ),
        ),
        // `rounded-xl border py-6 shadow-sm`, with `px-6` on its content.
        card: components.card.copyWith(
          dimens: components.card.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusExtraLarge),
            padding: const EdgeInsets.all(24),
          ),
          shadows: const ImpaktfullUiCardShadowsTheme(card: shadowSmall),
        ),
        // `dialog.tsx`: `rounded-lg border p-6 shadow-lg`, over an overlay of
        // `bg-black/50` without a blur.
        modal: components.modal.copyWith(
          colors: components.modal.colors.copyWith(
            barrier: Colors.black.withValues(alpha: 0.5),
          ),
          dimens: components.modal.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusLarge),
            padding: const EdgeInsets.all(24),
            barrierBlurSigma: 0,
          ),
        ),
        // `size-4 rounded-[4px] border border-input`, with a `size-3.5` check.
        checkbox: components.checkbox.copyWith(
          dimens: components.checkbox.dimens.copyWith(
            size: 16,
            iconSize: 14,
            borderRadius: BorderRadius.circular(4),
            borderWidth: 1,
            activeBorderWidth: 1,
          ),
        ),
        // `toggle.tsx` with `variant="outline"`: `h-9 px-2 rounded-md border
        // border-input bg-transparent text-sm font-medium` with `gap-2` and
        // `size-4` icons. When it is on it is `bg-accent
        // text-accent-foreground`, and the border stays `border-input`.
        chip: components.chip.copyWith(
          colors: ImpaktfullUiChipColorTheme(
            background: Colors.transparent,
            backgroundSelected: mutedColor,
            border: borderColor,
            borderSelected: borderColor,
            text: textColor,
            textSelected: isDark ? foregroundDark : primary,
          ),
          dimens: components.chip.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusMedium),
            minHeight: 36,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            spacing: 8,
            iconSize: 16,
          ),
          textStyles: ImpaktfullUiChipTextStyleTheme(
            title: base.textStyles.onCard.text.medium
                .copyWith(fontWeight: FontWeight.w500),
            titleSelected: base.textStyles.onCard.text.medium
                .copyWith(fontWeight: FontWeight.w500),
          ),
        ),
        // `switch.tsx`: a `h-[1.15rem] w-8` track with a `size-4` thumb, so
        // the track is the thumb plus 1.2 above and below it.
        switchTheme: components.switchTheme.copyWith(
          colors: components.switchTheme.colors.copyWith(
            inactiveBackground: isDark ? mutedColor : borderColor,
            activeBackground: primaryColor,
            active: isDark ? onPrimary : backgroundColor,
            inactive: isDark ? textColor : backgroundColor,
          ),
          dimens: components.switchTheme.dimens.copyWith(
            thumbSize: 16,
            verticalPadding: 1.2,
            horizontalPadding: 14.8,
            borderRadius: BorderRadius.circular(
                ImpaktfullUiDimensTheme.borderRadiusCircleMax),
            thumbBorderRadius: BorderRadius.circular(
                ImpaktfullUiDimensTheme.borderRadiusCircleMax),
          ),
        ),
        // `badge.tsx` paints a solid surface per variant, where the default
        // theme derives one from a single color (a 5 % tint with a 50 %
        // border), so every color is given here.
        badge: components.badge.copyWith(
          colors: ImpaktfullUiBadgeColorTheme(
            primaryText: onPrimary,
            primaryBorder: Colors.transparent,
            primaryBackground: primaryColor,
            secondaryText: colors.secondaryForeground,
            secondaryBorder: Colors.transparent,
            secondaryBackground: colors.secondary,
            neutralText: textColor,
            neutralBorder: borderColor,
            neutralBackground: Colors.transparent,
            errorText: Colors.white,
            errorBorder: Colors.transparent,
            errorBackground: destructiveColor,
            warningText: Colors.white,
            warningBorder: Colors.transparent,
            warningBackground: colors.warning,
            successText: Colors.white,
            successBorder: Colors.transparent,
            successBackground: colors.success,
          ),
        ),
        // `table.tsx`: `hover:bg-muted/50` on a row,
        // `data-[state=selected]:bg-muted`, and a `border-b` under it.
        tableRow: components.tableRow.copyWith(
          colors: components.tableRow.colors.copyWith(
            backgroundHover: mutedColor.withValues(alpha: 0.5),
            backgroundSelected: mutedColor,
            border: borderColor,
          ),
        ),
        // `table.tsx`: `[&_th]:p-2`, `[&_td]:p-2` and a `text-muted-foreground`
        // header.
        tableHeader: components.tableHeader.copyWith(
          colors: components.tableHeader.colors.copyWith(border: borderColor),
        ),
        tableHeaderItem: components.tableHeaderItem.copyWith(
          dimens: components.tableHeaderItem.dimens.copyWith(
            padding: const EdgeInsets.all(8),
          ),
        ),
        tableRowItem: components.tableRowItem.copyWith(
          dimens: components.tableRowItem.dimens.copyWith(
            padding: const EdgeInsets.all(8),
          ),
        ),
        // `tooltip.tsx`: `bg-primary text-primary-foreground rounded-md px-3
        // py-1.5 text-xs`.
        tooltip: components.tooltip.copyWith(
          colors: components.tooltip.colors.copyWith(background: primaryColor),
          textStyles: components.tooltip.textStyles.copyWith(
            text: TextStyle(fontSize: 12, color: onPrimary),
          ),
          dimens: components.tooltip.dimens.copyWith(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          ),
        ),
        // `dropdown-menu.tsx`: `rounded-md border bg-popover p-1 shadow-md`
        // with `sideOffset={4}`, and `min-w-[8rem]`.
        dropdown: components.dropdown.copyWith(
          dimens: components.dropdown.dimens.copyWith(
            padding: const EdgeInsets.all(4),
            spacing: 4,
            minWidth: 128,
          ),
        ),
        // `popover.tsx`: `w-72 rounded-md border p-4 shadow-md` with
        // `sideOffset={4}`.
        popover: components.popover.copyWith(
          dimens: components.popover.dimens.copyWith(
            maxWidth: 288,
            padding: const EdgeInsets.all(16),
            spacing: 4,
          ),
        ),
        // `dropdown-menu.tsx` and `context-menu.tsx`: the menu of a dropdown,
        // with items of `rounded-sm px-2 py-1.5 text-sm` and `gap-2`, and a
        // separator of `-mx-1 my-1 h-px`.
        menu: components.menu.copyWith(
          dimens: components.menu.dimens.copyWith(
            itemBorderRadius: BorderRadius.circular(radiusSmall),
            itemPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            itemSpacing: 8,
            minWidth: 128,
            padding: const EdgeInsets.all(4),
          ),
        ),
        // An item of that menu: `rounded-sm px-2 py-1.5 text-sm` with
        // `gap-2`, which is also what a list of this package looks like in
        // shadcn/ui.
        simpleListItem: components.simpleListItem.copyWith(
          dimens: components.simpleListItem.dimens.copyWith(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            borderRadius: BorderRadius.circular(radiusSmall),
            spacing: 8,
          ),
        ),
        listItem: components.listItem.copyWith(
          dimens: components.listItem.dimens.copyWith(leadingSize: 16),
        ),
        // `radio-group.tsx`: `size-4 rounded-full border` with a `size-2`
        // indicator, so the dot is `16 - 2 * 4`.
        // `.cn-radio-group-item`: a `size-4` circle with `border-input`, that
        // turns `bg-primary` with `border-primary` when it is checked, and
        // `.cn-radio-group-indicator-icon`: a `size-2` dot of
        // `bg-primary-foreground` in the middle of it.
        radioButton: components.radioButton.copyWith(
          colors: components.radioButton.colors.copyWith(
            borderSelected: primaryColor,
            centerSelectedBackground: onPrimary,
          ),
          dimens: components.radioButton.dimens.copyWith(
            size: 16,
            borderWidth: 1,
            // `size-2` in the middle of a `size-4` circle.
            dotInset: 4,
          ),
        ),
        // `slider.tsx`: a `h-1.5` track with a `size-4` thumb.
        slider: components.slider.copyWith(
          dimens: components.slider.dimens.copyWith(
            trackHeight: 6,
            thumbSize: 16,
            thumbBorderWidth: 1,
            height: 24,
            // Both design systems draw a round thumb on a round track.
            trackBorderRadius: BorderRadius.circular(
              ImpaktfullUiDimensTheme.borderRadiusCircleMax,
            ),
            thumbBorderRadius: BorderRadius.circular(
              ImpaktfullUiDimensTheme.borderRadiusCircleMax,
            ),
          ),
        ),
        // `tabs.tsx`: a `bg-muted rounded-lg p-[3px] h-9` list with a
        // `rounded-md` trigger that gets `bg-background` while it is active.
        // There is no underline under an active tab.
        tabBar: components.tabBar.copyWith(
          colors: components.tabBar.colors.copyWith(background: mutedColor),
          dimens: components.tabBar.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusLarge),
            padding: const EdgeInsets.all(3),
            height: 36,
            spacing: 4,
          ),
        ),
        tabBarItem: components.tabBarItem.copyWith(
          colors: components.tabBarItem.colors.copyWith(
            // Only the active tab has a background of its own; the others let
            // the `bg-muted` of the list show through.
            background: Colors.transparent,
            selectedBackground: isDark ? cardColor : backgroundColor,
          ),
          dimens: components.tabBarItem.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusMedium),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            // An active tab is a filled box, not an underline, so there is no
            // marker under the title and no space for one either.
            selectedMarkerHeight: 0,
            spacing: 0,
          ),
        ),
        // `alert.tsx`: `rounded-lg border px-4 py-3 text-sm`, a grid of a
        // `size-4` icon and the text with `gap-x-3` between them and
        // `gap-y-0.5` between the title and the description.
        notification: components.notification.copyWith(
          // `[&>svg]:text-current`: the icon of an alert has the colour of its
          // text, so a default alert is monochrome and only the destructive
          // one is red. This package has a type per colour, which is more
          // than the two variants of shadcn/ui, so every type but the error
          // one takes the colour of the text.
          colors: components.notification.colors.copyWith(
            info: textColor,
            success: textColor,
            warning: textColor,
            branded: textColor,
            error: destructiveColor,
          ),
          textStyles: components.notification.textStyles.copyWith(
            title: base.textStyles.onCard.text.small
                .copyWith(fontWeight: FontWeight.w500),
            subtitle: base.textStyles.onCardSecondary.text.small,
          ),
          dimens: components.notification.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusLarge),
            // `items-start`: the icon sits next to the first line of the
            // title, nudged down by the `translate-y-0.5` of the svg.
            alignment: ImpaktfullUiNotificationAlignment.top,
            // `px-4 py-3` with the `gap-x-3` at the end of the icon.
            leadingPadding:
                const EdgeInsetsDirectional.fromSTEB(16, 14, 12, 12),
            contentPadding: const EdgeInsets.symmetric(vertical: 12),
            spacing: 16,
            titleSpacing: 2,
            iconSize: 16,
            // The close of a snack is a `size-4` icon in a small box, not the
            // `size-9` icon button of the app: that one is as tall as an
            // alert of a single line.
            closeIconSize: 16,
            closePadding: const EdgeInsets.all(4),
          ),
        ),
        // `pagination.tsx`: a row with `gap-1`.
        pagination: components.pagination.copyWith(
          dimens: components.pagination.dimens.copyWith(spacing: 4),
        ),
        // `avatar.tsx` has no border around it.
        avatar: components.avatar.copyWith(
          dimens: components.avatar.dimens.copyWith(borderWidth: 0),
        ),
        // `sheet.tsx`: `p-6`, with the radius of a dialog.
        bottomSheet: components.bottomSheet.copyWith(
          dimens: components.bottomSheet.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusLarge),
            padding: const EdgeInsetsDirectional.all(24),
          ),
        ),
        // `progress.tsx`: a `h-2 rounded-full` bar.
        progressIndicator: components.progressIndicator.copyWith(
          dimens: components.progressIndicator.dimens.copyWith(
            borderRadius: BorderRadius.circular(
              ImpaktfullUiDimensTheme.borderRadiusCircleMax,
            ),
            width: 8,
          ),
        ),
        // `skeleton.tsx`: `bg-accent animate-pulse rounded-md`.
        skeleton: components.skeleton.copyWith(
          colors: components.skeleton.colors.copyWith(
            background: mutedColor,
            highlight: isDark ? mutedText : borderColor,
          ),
          dimens: components.skeleton.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusMedium),
          ),
        ),
        // `separator.tsx`: a 1px line in `bg-border`.
        divider: components.divider.copyWith(
          colors: components.divider.colors.copyWith(color: borderColor),
          dimens: components.divider.dimens.copyWith(thickness: 1),
        ),
        // `table.tsx`: a `border-b` between the rows, no border around it.
        table: components.table.copyWith(
          colors: components.table.colors.copyWith(
            border: borderColor,
            divider: borderColor,
          ),
          dimens: components.table.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusMedium),
            borderWidth: 1,
          ),
        ),
        // shadcn/ui has no segmented control: its `TabsList` is the same
        // thing, so a segmented control looks like the tabs above.
        segmentedControl: components.segmentedControl.copyWith(
          colors: components.segmentedControl.colors.copyWith(
            // `bg-muted` with a `bg-background` box on the active item, and
            // no border around either of them.
            background: mutedColor,
            border: Colors.transparent,
            activeBackground: isDark ? cardColor : backgroundColor,
            activeBorder: Colors.transparent,
          ),
          dimens: components.segmentedControl.dimens.copyWith(
            // `rounded-lg p-[3px]` on the list, `rounded-md` on the trigger
            // that fills its share of it: the triggers of a `TabsList` sit
            // next to each other, with no gap between them.
            borderRadius: BorderRadius.circular(radiusLarge),
            activeBorderRadius: BorderRadius.circular(radiusMedium),
            activeSpacing: 0,
            spacing: 0,
            padding: const EdgeInsets.all(3),
            height: 36,
          ),
        ),
        // `tabs.tsx` again, for the scrolling tabs of this package.
        horizontalTabs: components.horizontalTabs.copyWith(
          colors: components.horizontalTabs.colors.copyWith(
            background: mutedColor,
          ),
          dimens: components.horizontalTabs.dimens.copyWith(
            // A `TabsList` is a `bg-muted rounded-lg p-[3px]` track, not a bar
            // that runs from edge to edge, so the space at the sides is a
            // margin around it instead of padding inside it.
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(3),
            borderRadius: BorderRadius.circular(radiusLarge),
            height: 36,
            spacing: 4,
          ),
        ),
        horizontalTab: components.horizontalTab.copyWith(
          colors: components.horizontalTab.colors.copyWith(
            backgroundUnSelectedTab: Colors.transparent,
            backgroundSelectedTab: isDark ? cardColor : backgroundColor,
          ),
          dimens: components.horizontalTab.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusMedium),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          ),
        ),
        // `button.tsx` with `size="icon"`: `size-9` with a `rounded-md`.
        iconButton: components.iconButton.copyWith(
          dimens: components.iconButton.dimens.copyWith(
            padding: const EdgeInsets.all(10),
            iconSize: 16,
            borderRadius: BorderRadius.circular(radiusMedium),
            disabledOpacity: 0.5,
          ),
        ),
        // `command.tsx`: the dialog of a command menu is `rounded-lg`, its
        // list is `max-h-[300px]` and its items are `gap-2 px-2 py-1.5`.
        commandMenu: components.commandMenu.copyWith(
          dimens: components.commandMenu.dimens.copyWith(
            windowBorderRadius: BorderRadius.circular(radiusLarge),
            spacing: 8,
            maxHeight: 300,
          ),
        ),
        // `sidebar.tsx`: a menu button is `rounded-md p-2 text-sm` with
        // `gap-2`, in a `p-2` group.
        sidebarNavigation: components.sidebarNavigation.copyWith(
          dimens: components.sidebarNavigation.dimens.copyWith(
            padding: const EdgeInsets.all(8),
            spacing: 4,
            borderWidth: 1,
          ),
        ),
        sidebarNavigationItem: components.sidebarNavigationItem.copyWith(
          dimens: components.sidebarNavigationItem.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusMedium),
            padding: const EdgeInsets.all(8),
            contentSpacing: 8,
            spacing: 4,
          ),
        ),
        // `sonner.tsx`, the toaster of shadcn/ui: `rounded-lg border p-4`.
        snackyConfigurator: components.snackyConfigurator.copyWith(
          dimens: components.snackyConfigurator.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusLarge),
          ),
        ),
        // `input.tsx` again, for the fields that wrap one.
        dateInputField: components.dateInputField.copyWith(
          dimens: components.dateInputField.dimens.copyWith(
            minHeight: 36,
            padding: const EdgeInsetsDirectional.only(start: 12, end: 12),
            contentPadding: const EdgeInsets.symmetric(vertical: 4),
            borderWidth: 1,
            iconSize: 16,
          ),
        ),
        colorInputField: components.colorInputField.copyWith(
          dimens: components.colorInputField.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusMedium),
            swatchSize: 36,
            borderWidth: 1,
          ),
        ),
        numberInput: components.numberInput.copyWith(
          dimens: components.numberInput.dimens.copyWith(
            spacing: 8,
            buttonSpacing: 4,
          ),
        ),
        // `input-otp.tsx`: `h-9 w-9` boxes that touch each other, in groups.
        pinCode: components.pinCode.copyWith(
          dimens: components.pinCode.dimens.copyWith(
            valueBorderRadius: BorderRadius.circular(radiusMedium),
            fieldSpacing: 0,
            spacing: 8,
          ),
        ),
        // `calendar.tsx`: `size-8` day cells at `rounded-md`, in `p-3`.
        datePicker: components.datePicker.copyWith(
          dimens: components.datePicker.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusMedium),
            spacing: 12,
            selectedBorderWidth: 1,
          ),
        ),
        timePicker: components.timePicker.copyWith(
          dimens: components.timePicker.dimens.copyWith(
            spacing: 4,
            fieldSpacing: 8,
          ),
        ),
        // `accordion.tsx`: `border-b` with `py-4` on the trigger, and
        // `progress.tsx`, `avatar.tsx` and the rest of the small ones.
        stepper: components.stepper.copyWith(
          dimens: components.stepper.dimens.copyWith(
            borderRadius: BorderRadius.circular(
              ImpaktfullUiDimensTheme.borderRadiusCircleMax,
            ),
            height: 8,
            titleSpacing: 8,
          ),
        ),
        // `badge.tsx` as a dot on something: a 2px ring in the background of
        // the page, so it reads as a hole.
        notificationBadge: components.notificationBadge.copyWith(
          colors: components.notificationBadge.colors.copyWith(
            background: destructiveColor,
            border: backgroundColor,
          ),
          dimens: components.notificationBadge.dimens.copyWith(
            borderWidth: 2,
            textPadding: const EdgeInsets.symmetric(horizontal: 4),
          ),
        ),
        // `carousel.tsx`: the dots under a carousel.
        carousel: components.carousel.copyWith(
          dimens: components.carousel.dimens.copyWith(
            indicatorBorderRadius: BorderRadius.circular(
              ImpaktfullUiDimensTheme.borderRadiusCircleMax,
            ),
            indicatorSize: 8,
            indicatorSpacing: const EdgeInsets.symmetric(horizontal: 4),
            indicatorPadding: const EdgeInsets.all(16),
          ),
        ),
        // `spinner.tsx`: `size-4` with a 2px stroke.
        loadingIndicator: components.loadingIndicator.copyWith(
          dimens: components.loadingIndicator.dimens.copyWith(
            size: 16,
            strokeWidth: 2,
          ),
        ),
        // A list of items is a menu of items: the same `px-2 py-1.5`.
        listView: components.listView.copyWith(
          dimens: components.listView.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusMedium),
            padding: const EdgeInsets.all(8),
          ),
        ),
        // `popover.tsx` / `select.tsx`: a list in a popover is
        // `max-h-[300px]`.
        optionSelector: components.optionSelector.copyWith(
          dimens: components.optionSelector.dimens.copyWith(maxHeight: 300),
        ),
        // `command.tsx` again: the suggestions of a combobox.
        autoComplete: components.autoComplete.copyWith(
          colors: components.autoComplete.colors.copyWith(
            highlightedItem: accentColor,
          ),
          dimens: components.autoComplete.dimens.copyWith(spacing: 4),
        ),
        // An empty state: `gap-2` between the illustration, the text and the
        // actions.
        placeholder: components.placeholder.copyWith(
          // The title of an empty state is `text-lg font-semibold`, not a
          // display style: the display scale has no seed, so without this it
          // stays 24 next to the 14 of the text around it.
          textStyles: components.placeholder.textStyles.copyWith(
            title: base.textStyles.onCanvas.text.large
                .copyWith(fontWeight: FontWeight.w600),
            subtitle: base.textStyles.onCanvasSecondary.text.small,
          ),
          dimens: components.placeholder.dimens.copyWith(
            spacing: 16,
            titleSpacing: 4,
            actionSpacing: 8,
          ),
        ),
        // `card.tsx` again: a statistic is a card with a `gap-1.5` header.
        metric: components.metric.copyWith(
          dimens: components.metric.dimens.copyWith(
            padding: const EdgeInsets.all(24),
            spacing: 6,
            contentSpacing: 8,
          ),
        ),
        // The upload area of a form: `rounded-lg border p-4`.
        filePicker: components.filePicker.copyWith(
          dimens: components.filePicker.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusLarge),
            padding: const EdgeInsets.all(16),
            spacing: 12,
            contentSpacing: 8,
            itemPadding: const EdgeInsets.all(8),
          ),
        ),
        // `dialog.tsx` around an image.
        gallery: components.gallery.copyWith(
          dimens: components.gallery.dimens.copyWith(
            itemBorderRadius: BorderRadius.circular(radiusMedium),
            padding: const EdgeInsets.all(16),
          ),
        ),
        // The floating button of a page, round like `size="icon"` is square.
        floatingActionButton: components.floatingActionButton.copyWith(
          dimens: components.floatingActionButton.dimens.copyWith(
            borderRadius: BorderRadius.circular(radiusMedium),
            padding: const EdgeInsets.all(12),
            iconSize: 16,
          ),
        ),
        // `label.tsx` above a group: `text-sm font-medium` with `gap-2`. The
        // subtitle keeps its default, `textTertiary`, which is the
        // `text-muted-foreground` of a `CardDescription` here.
        sectionTitle: components.sectionTitle.copyWith(
          dimens: components.sectionTitle.dimens.copyWith(spacing: 8),
        ),
        // A header bar: `h-16` with `px-4` and a `border-b`.
        navBar: components.navBar.copyWith(
          dimens: components.navBar.dimens.copyWith(
            minHeight: 64,
            sidePadding: 16,
            sidePaddingWithActions: 8,
            spacing: 8,
            borderWidth: 1,
            actionSize: 36,
          ),
        ),
        gridView: components.gridView.copyWith(
          dimens: components.gridView.dimens.copyWith(imageSize: 40),
        ),
        // `calendar.tsx`: `p-3` around the month, `size-8` day cells.
        calendar: components.calendar.copyWith(
          dimens: components.calendar.dimens.copyWith(
            listPadding: const EdgeInsets.all(12),
            eventPadding: const EdgeInsets.all(4),
            eventSpacing: 4,
            eventContentSpacing: 8,
            listItemSpacing: 8,
            dividerHeight: 1,
          ),
        ),
        // The same dialog as a date picker.
        dateTimePicker: components.dateTimePicker.copyWith(
          dimens: components.dateTimePicker.dimens.copyWith(spacing: 12),
        ),
        // The swatches of a colour field: `size-8 rounded-md`.
        colorPicker: components.colorPicker.copyWith(
          dimens: components.colorPicker.dimens.copyWith(
            simpleColorPickerItemBorderRadius:
                BorderRadius.circular(radiusMedium),
            simpleColorPickerItemSize: 32,
            spacing: 8,
            sectionSpacing: 24,
          ),
        ),
        // The control at the end of a list item: `size-4`, like a checkbox.
        selectableListItem: components.selectableListItem.copyWith(
          dimens: components.selectableListItem.dimens.copyWith(
            leadingHeight: 16,
            leadingWidth: 16,
            trailingHeight: 16,
            trailingWidth: 16,
          ),
        ),
      ),
    );
  }
}
