import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

// Every theme class of the theme tree, from `ImpaktfullUiTheme.colors` down to
// the tokens of every component: `copyWith` without arguments gives an equal
// theme, every parameter of `copyWith` sets its own field, and a copy with
// every field of another theme equals that theme. theme_copy_with_source_test
// checks that every field has a parameter, this file checks what they do.
//
// The two themes are the default theme and the dark Ant Design theme, so most
// tokens differ between them.
void main() {
  final light = ImpaktfullUiTheme.getDefault();
  final other = ImpaktfullUiAntDesignTheme.dark();

  void check<T extends Object>(
    String name,
    T Function(ImpaktfullUiTheme theme) get,
    T Function(T theme) copyNone,
    T Function(T theme, T from) copyAll,
    List<Object? Function(T theme)> fields,
  ) {
    test(name, () {
      for (final (a, b) in [
        (get(light), get(other)),
        (get(other), get(light)),
      ]) {
        expect(copyNone(a), a);
        expect(copyNone(a).hashCode, a.hashCode);
        final copy = copyAll(a, b);
        for (final field in fields) {
          expect(field(copy), field(b) ?? field(a));
        }
        if (fields.every((field) => field(b) != null)) {
          expect(copy, b);
          expect(copy.hashCode, b.hashCode);
        }
      }
    });
  }

  check<ImpaktfullUiAssetTheme>(
    'ImpaktfullUiAssetTheme',
    (theme) => theme.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      icons: from.icons,
      images: from.images,
      lotties: from.lotties,
    ),
    [
      (theme) => theme.icons,
      (theme) => theme.images,
      (theme) => theme.lotties,
    ],
  );
  check<ImpaktfullUiIconTheme>(
    'ImpaktfullUiIconTheme',
    (theme) => theme.assets.icons,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      add: from.add,
      arrowLeft: from.arrowLeft,
      arrowRight: from.arrowRight,
      arrowUp: from.arrowUp,
      arrowDown: from.arrowDown,
      backspace: from.backspace,
      check: from.check,
      checkCircle: from.checkCircle,
      chevronDown: from.chevronDown,
      chevronLeft: from.chevronLeft,
      chevronRight: from.chevronRight,
      chevronUp: from.chevronUp,
      circle: from.circle,
      close: from.close,
      closeCircle: from.closeCircle,
      cloudDownload: from.cloudDownload,
      cloudUpload: from.cloudUpload,
      confetti: from.confetti,
      copy: from.copy,
      delete: from.delete,
      dot: from.dot,
      edit: from.edit,
      error: from.error,
      file: from.file,
      home: from.home,
      info: from.info,
      leaf: from.leaf,
      lineVertical: from.lineVertical,
      list: from.list,
      logout: from.logout,
      minus: from.minus,
      moreHorizontal: from.moreHorizontal,
      moreVertical: from.moreVertical,
      passwordHide: from.passwordHide,
      passwordShow: from.passwordShow,
      refresh: from.refresh,
      search: from.search,
      settings: from.settings,
      share: from.share,
      success: from.success,
      user: from.user,
      warning: from.warning,
      wysiwygBold: from.wysiwygBold,
      wysiwygCode: from.wysiwygCode,
      wysiwygCodeBlock: from.wysiwygCodeBlock,
      wysiwygHeader: from.wysiwygHeader,
      wysiwygItalic: from.wysiwygItalic,
      wysiwygLink: from.wysiwygLink,
      wysiwygOrderedList: from.wysiwygOrderedList,
      wysiwygPhoto: from.wysiwygPhoto,
      wysiwygUnorderedList: from.wysiwygUnorderedList,
      wysiwygUnorderedListItem: from.wysiwygUnorderedListItem,
    ),
    [
      (theme) => theme.add,
      (theme) => theme.arrowLeft,
      (theme) => theme.arrowRight,
      (theme) => theme.arrowUp,
      (theme) => theme.arrowDown,
      (theme) => theme.backspace,
      (theme) => theme.check,
      (theme) => theme.checkCircle,
      (theme) => theme.chevronDown,
      (theme) => theme.chevronLeft,
      (theme) => theme.chevronRight,
      (theme) => theme.chevronUp,
      (theme) => theme.circle,
      (theme) => theme.close,
      (theme) => theme.closeCircle,
      (theme) => theme.cloudDownload,
      (theme) => theme.cloudUpload,
      (theme) => theme.confetti,
      (theme) => theme.copy,
      (theme) => theme.delete,
      (theme) => theme.dot,
      (theme) => theme.edit,
      (theme) => theme.error,
      (theme) => theme.file,
      (theme) => theme.home,
      (theme) => theme.info,
      (theme) => theme.leaf,
      (theme) => theme.lineVertical,
      (theme) => theme.list,
      (theme) => theme.logout,
      (theme) => theme.minus,
      (theme) => theme.moreHorizontal,
      (theme) => theme.moreVertical,
      (theme) => theme.passwordHide,
      (theme) => theme.passwordShow,
      (theme) => theme.refresh,
      (theme) => theme.search,
      (theme) => theme.settings,
      (theme) => theme.share,
      (theme) => theme.success,
      (theme) => theme.user,
      (theme) => theme.warning,
      (theme) => theme.wysiwygBold,
      (theme) => theme.wysiwygCode,
      (theme) => theme.wysiwygCodeBlock,
      (theme) => theme.wysiwygHeader,
      (theme) => theme.wysiwygItalic,
      (theme) => theme.wysiwygLink,
      (theme) => theme.wysiwygOrderedList,
      (theme) => theme.wysiwygPhoto,
      (theme) => theme.wysiwygUnorderedList,
      (theme) => theme.wysiwygUnorderedListItem,
    ],
  );
  check<ImpaktfullUiAsset>(
    'ImpaktfullUiAsset',
    (theme) => theme.assets.icons.add,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      matchTextDirection: from.matchTextDirection,
    ),
    [
      (theme) => theme.matchTextDirection,
    ],
  );
  check<ImpaktfullUiImageTheme>(
    'ImpaktfullUiImageTheme',
    (theme) => theme.assets.images,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      logo: from.logo,
      splashLogo: from.splashLogo,
    ),
    [
      (theme) => theme.logo,
      (theme) => theme.splashLogo,
    ],
  );
  check<ImpaktfullUiLottieTheme>(
    'ImpaktfullUiLottieTheme',
    (theme) => theme.assets.lotties,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      loading: from.loading,
    ),
    [
      (theme) => theme.loading,
    ],
  );
  check<ImpaktfullUiColorTheme>(
    'ImpaktfullUiColorTheme',
    (theme) => theme.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      primary: from.primary,
      accent: from.accent,
      secondary: from.secondary,
      tertiary: from.tertiary,
      canvas: from.canvas,
      card: from.card,
      card2: from.card2,
      border: from.border,
      shadow: from.shadow,
      text: from.text,
      textSecondary: from.textSecondary,
      textTertiary: from.textTertiary,
      textOnPrimary: from.textOnPrimary,
      textOnDestructive: from.textOnDestructive,
      textOnAccent: from.textOnAccent,
      textOnSecondary: from.textOnSecondary,
      warning: from.warning,
      error: from.error,
      info: from.info,
      success: from.success,
      destructive: from.destructive,
    ),
    [
      (theme) => theme.primary,
      (theme) => theme.accent,
      (theme) => theme.secondary,
      (theme) => theme.tertiary,
      (theme) => theme.canvas,
      (theme) => theme.card,
      (theme) => theme.card2,
      (theme) => theme.border,
      (theme) => theme.shadow,
      (theme) => theme.text,
      (theme) => theme.textSecondary,
      (theme) => theme.textTertiary,
      (theme) => theme.textOnPrimary,
      (theme) => theme.textOnDestructive,
      (theme) => theme.textOnAccent,
      (theme) => theme.textOnSecondary,
      (theme) => theme.warning,
      (theme) => theme.error,
      (theme) => theme.info,
      (theme) => theme.success,
      (theme) => theme.destructive,
    ],
  );
  check<ImpaktfullUiTextStylesTheme>(
    'ImpaktfullUiTextStylesTheme',
    (theme) => theme.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      onCanvas: from.onCanvas,
      onCanvasAccent: from.onCanvasAccent,
      onCanvasSecondary: from.onCanvasSecondary,
      onCanvasTertiary: from.onCanvasTertiary,
      onCard: from.onCard,
      onCardAccent: from.onCardAccent,
      onCardSecondary: from.onCardSecondary,
      onCardTertiary: from.onCardTertiary,
      onCardDestructive: from.onCardDestructive,
      onPrimary: from.onPrimary,
      onAccent: from.onAccent,
      onSecondary: from.onSecondary,
      onDestructive: from.onDestructive,
    ),
    [
      (theme) => theme.onCanvas,
      (theme) => theme.onCanvasAccent,
      (theme) => theme.onCanvasSecondary,
      (theme) => theme.onCanvasTertiary,
      (theme) => theme.onCard,
      (theme) => theme.onCardAccent,
      (theme) => theme.onCardSecondary,
      (theme) => theme.onCardTertiary,
      (theme) => theme.onCardDestructive,
      (theme) => theme.onPrimary,
      (theme) => theme.onAccent,
      (theme) => theme.onSecondary,
      (theme) => theme.onDestructive,
    ],
  );
  check<ImpaktfullUiTextStyleTheme>(
    'ImpaktfullUiTextStyleTheme',
    (theme) => theme.textStyles.onCanvas,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      display: from.display,
      text: from.text,
    ),
    [
      (theme) => theme.display,
      (theme) => theme.text,
    ],
  );
  check<ImpaktfullUiTextStyleDisplayTheme>(
    'ImpaktfullUiTextStyleDisplayTheme',
    (theme) => theme.textStyles.onCanvas.display,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      extraLarge2: from.extraLarge2,
      extraLarge: from.extraLarge,
      large: from.large,
      medium: from.medium,
      small: from.small,
      extraSmall: from.extraSmall,
    ),
    [
      (theme) => theme.extraLarge2,
      (theme) => theme.extraLarge,
      (theme) => theme.large,
      (theme) => theme.medium,
      (theme) => theme.small,
      (theme) => theme.extraSmall,
    ],
  );
  check<ImpaktfullUiTextStyleTextTheme>(
    'ImpaktfullUiTextStyleTextTheme',
    (theme) => theme.textStyles.onCanvas.text,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      extraLarge: from.extraLarge,
      large: from.large,
      medium: from.medium,
      small: from.small,
      extraSmall: from.extraSmall,
    ),
    [
      (theme) => theme.extraLarge,
      (theme) => theme.large,
      (theme) => theme.medium,
      (theme) => theme.small,
      (theme) => theme.extraSmall,
    ],
  );
  check<ImpaktfullUiDimensTheme>(
    'ImpaktfullUiDimensTheme',
    (theme) => theme.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadiusExtraSmall: from.borderRadiusExtraSmall,
      borderRadiusSmall: from.borderRadiusSmall,
      borderRadius: from.borderRadius,
      borderRadiusLarge: from.borderRadiusLarge,
      borderRadiusExtraLarge: from.borderRadiusExtraLarge,
      borderRadiusCircle: from.borderRadiusCircle,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.borderRadiusExtraSmall,
      (theme) => theme.borderRadiusSmall,
      (theme) => theme.borderRadius,
      (theme) => theme.borderRadiusLarge,
      (theme) => theme.borderRadiusExtraLarge,
      (theme) => theme.borderRadiusCircle,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiSpacingTheme>(
    'ImpaktfullUiSpacingTheme',
    (theme) => theme.dimens.spacing,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      extraSmall: from.extraSmall,
      small: from.small,
      medium: from.medium,
      large: from.large,
      extraLarge: from.extraLarge,
      extraLarge2: from.extraLarge2,
    ),
    [
      (theme) => theme.extraSmall,
      (theme) => theme.small,
      (theme) => theme.medium,
      (theme) => theme.large,
      (theme) => theme.extraLarge,
      (theme) => theme.extraLarge2,
    ],
  );
  check<ImpaktfullUiDurationTheme>(
    'ImpaktfullUiDurationTheme',
    (theme) => theme.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      short: from.short,
      medium: from.medium,
      long: from.long,
    ),
    [
      (theme) => theme.short,
      (theme) => theme.medium,
      (theme) => theme.long,
    ],
  );
  check<ImpaktfullUiShadowsTheme>(
    'ImpaktfullUiShadowsTheme',
    (theme) => theme.shadows,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      extraSmall: from.extraSmall,
      small: from.small,
      medium: from.medium,
      large: from.large,
      extraLarge: from.extraLarge,
    ),
    [
      (theme) => theme.extraSmall,
      (theme) => theme.small,
      (theme) => theme.medium,
      (theme) => theme.large,
      (theme) => theme.extraLarge,
    ],
  );
  check<ImpaktfullUiComponentsTheme>(
    'ImpaktfullUiComponentsTheme',
    (theme) => theme.components,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      accordion: from.accordion,
      actionMenu: from.actionMenu,
      avatar: from.avatar,
      autoComplete: from.autoComplete,
      badge: from.badge,
      barChart: from.barChart,
      bbLicenses: from.bbLicenses,
      bottomActions: from.bottomActions,
      bottomNavigation: from.bottomNavigation,
      bottomNavigationItem: from.bottomNavigationItem,
      bottomSheet: from.bottomSheet,
      breadcrumbs: from.breadcrumbs,
      button: from.button,
      buttonGroup: from.buttonGroup,
      calendar: from.calendar,
      card: from.card,
      carousel: from.carousel,
      chat: from.chat,
      checkbox: from.checkbox,
      checkboxListItem: from.checkboxListItem,
      chip: from.chip,
      cmsHeader: from.cmsHeader,
      colorPicker: from.colorPicker,
      colorInputField: from.colorInputField,
      commandMenu: from.commandMenu,
      confetti: from.confetti,
      dateInputField: from.dateInputField,
      datePicker: from.datePicker,
      dateTimePicker: from.dateTimePicker,
      divider: from.divider,
      dropdown: from.dropdown,
      filePicker: from.filePicker,
      floatingActionButton: from.floatingActionButton,
      fluidPadding: from.fluidPadding,
      gallery: from.gallery,
      gridView: from.gridView,
      horizontalTab: from.horizontalTab,
      horizontalTabs: from.horizontalTabs,
      iconButton: from.iconButton,
      imageCrop: from.imageCrop,
      inputField: from.inputField,
      introduction: from.introduction,
      kbd: from.kbd,
      lineChart: from.lineChart,
      listItem: from.listItem,
      listView: from.listView,
      loadingErrorData: from.loadingErrorData,
      loadingIndicator: from.loadingIndicator,
      markdown: from.markdown,
      menu: from.menu,
      metric: from.metric,
      modal: from.modal,
      navBar: from.navBar,
      networkImage: from.networkImage,
      notification: from.notification,
      notificationBadge: from.notificationBadge,
      numberInput: from.numberInput,
      optionSelector: from.optionSelector,
      pagination: from.pagination,
      passwordStrengthIndicator: from.passwordStrengthIndicator,
      pieChart: from.pieChart,
      pinCode: from.pinCode,
      placeholder: from.placeholder,
      popover: from.popover,
      progressIndicator: from.progressIndicator,
      radioButton: from.radioButton,
      radioButtonListItem: from.radioButtonListItem,
      rangeSlider: from.rangeSlider,
      rating: from.rating,
      refreshIndicator: from.refreshIndicator,
      responsiveLayout: from.responsiveLayout,
      screen: from.screen,
      sectionTitle: from.sectionTitle,
      segmentedControl: from.segmentedControl,
      selectableListItem: from.selectableListItem,
      separatedColumn: from.separatedColumn,
      sidebarNavigation: from.sidebarNavigation,
      sidebarNavigationItem: from.sidebarNavigationItem,
      simpleListItem: from.simpleListItem,
      skeleton: from.skeleton,
      slider: from.slider,
      snackyConfigurator: from.snackyConfigurator,
      stepper: from.stepper,
      switchTheme: from.switchTheme,
      switchListItem: from.switchListItem,
      tabBar: from.tabBar,
      tabBarItem: from.tabBarItem,
      table: from.table,
      tableHeader: from.tableHeader,
      tableHeaderItem: from.tableHeaderItem,
      tableRow: from.tableRow,
      tableRowItem: from.tableRowItem,
      tagInputField: from.tagInputField,
      timePicker: from.timePicker,
      tooltip: from.tooltip,
      touchFeedback: from.touchFeedback,
      unifiedScreenLayout: from.unifiedScreenLayout,
      virtualKeyboard: from.virtualKeyboard,
      wysiwyg: from.wysiwyg,
    ),
    [
      (theme) => theme.accordion,
      (theme) => theme.actionMenu,
      (theme) => theme.avatar,
      (theme) => theme.autoComplete,
      (theme) => theme.badge,
      (theme) => theme.barChart,
      (theme) => theme.bbLicenses,
      (theme) => theme.bottomActions,
      (theme) => theme.bottomNavigation,
      (theme) => theme.bottomNavigationItem,
      (theme) => theme.bottomSheet,
      (theme) => theme.breadcrumbs,
      (theme) => theme.button,
      (theme) => theme.buttonGroup,
      (theme) => theme.calendar,
      (theme) => theme.card,
      (theme) => theme.carousel,
      (theme) => theme.chat,
      (theme) => theme.checkbox,
      (theme) => theme.checkboxListItem,
      (theme) => theme.chip,
      (theme) => theme.cmsHeader,
      (theme) => theme.colorPicker,
      (theme) => theme.colorInputField,
      (theme) => theme.commandMenu,
      (theme) => theme.confetti,
      (theme) => theme.dateInputField,
      (theme) => theme.datePicker,
      (theme) => theme.dateTimePicker,
      (theme) => theme.divider,
      (theme) => theme.dropdown,
      (theme) => theme.filePicker,
      (theme) => theme.floatingActionButton,
      (theme) => theme.fluidPadding,
      (theme) => theme.gallery,
      (theme) => theme.gridView,
      (theme) => theme.horizontalTab,
      (theme) => theme.horizontalTabs,
      (theme) => theme.iconButton,
      (theme) => theme.imageCrop,
      (theme) => theme.inputField,
      (theme) => theme.introduction,
      (theme) => theme.kbd,
      (theme) => theme.lineChart,
      (theme) => theme.listItem,
      (theme) => theme.listView,
      (theme) => theme.loadingErrorData,
      (theme) => theme.loadingIndicator,
      (theme) => theme.markdown,
      (theme) => theme.menu,
      (theme) => theme.metric,
      (theme) => theme.modal,
      (theme) => theme.navBar,
      (theme) => theme.networkImage,
      (theme) => theme.notification,
      (theme) => theme.notificationBadge,
      (theme) => theme.numberInput,
      (theme) => theme.optionSelector,
      (theme) => theme.pagination,
      (theme) => theme.passwordStrengthIndicator,
      (theme) => theme.pieChart,
      (theme) => theme.pinCode,
      (theme) => theme.placeholder,
      (theme) => theme.popover,
      (theme) => theme.progressIndicator,
      (theme) => theme.radioButton,
      (theme) => theme.radioButtonListItem,
      (theme) => theme.rangeSlider,
      (theme) => theme.rating,
      (theme) => theme.refreshIndicator,
      (theme) => theme.responsiveLayout,
      (theme) => theme.screen,
      (theme) => theme.sectionTitle,
      (theme) => theme.segmentedControl,
      (theme) => theme.selectableListItem,
      (theme) => theme.separatedColumn,
      (theme) => theme.sidebarNavigation,
      (theme) => theme.sidebarNavigationItem,
      (theme) => theme.simpleListItem,
      (theme) => theme.skeleton,
      (theme) => theme.slider,
      (theme) => theme.snackyConfigurator,
      (theme) => theme.stepper,
      (theme) => theme.switchTheme,
      (theme) => theme.switchListItem,
      (theme) => theme.tabBar,
      (theme) => theme.tabBarItem,
      (theme) => theme.table,
      (theme) => theme.tableHeader,
      (theme) => theme.tableHeaderItem,
      (theme) => theme.tableRow,
      (theme) => theme.tableRowItem,
      (theme) => theme.tagInputField,
      (theme) => theme.timePicker,
      (theme) => theme.tooltip,
      (theme) => theme.touchFeedback,
      (theme) => theme.unifiedScreenLayout,
      (theme) => theme.virtualKeyboard,
      (theme) => theme.wysiwyg,
    ],
  );
  check<ImpaktfullUiAccordionTheme>(
    'ImpaktfullUiAccordionTheme',
    (theme) => theme.components.accordion,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiAccordionAssetsTheme>(
    'ImpaktfullUiAccordionAssetsTheme',
    (theme) => theme.components.accordion.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      chevronDown: from.chevronDown,
    ),
    [
      (theme) => theme.chevronDown,
    ],
  );
  check<ImpaktfullUiAccordionColorTheme>(
    'ImpaktfullUiAccordionColorTheme',
    (theme) => theme.components.accordion.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiAccordionDimensTheme>(
    'ImpaktfullUiAccordionDimensTheme',
    (theme) => theme.components.accordion.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiAccordionDurationsTheme>(
    'ImpaktfullUiAccordionDurationsTheme',
    (theme) => theme.components.accordion.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      expand: from.expand,
    ),
    [
      (theme) => theme.expand,
    ],
  );
  check<ImpaktfullUiAccordionTextStyleTheme>(
    'ImpaktfullUiAccordionTextStyleTheme',
    (theme) => theme.components.accordion.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiActionMenuTheme>(
    'ImpaktfullUiActionMenuTheme',
    (theme) => theme.components.actionMenu,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
    ),
    [
      (theme) => theme.assets,
    ],
  );
  check<ImpaktfullUiActionMenuAssetsTheme>(
    'ImpaktfullUiActionMenuAssetsTheme',
    (theme) => theme.components.actionMenu.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      more: from.more,
    ),
    [
      (theme) => theme.more,
    ],
  );
  check<ImpaktfullUiAvatarTheme>(
    'ImpaktfullUiAvatarTheme',
    (theme) => theme.components.avatar,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiAvatarAssetsTheme>(
    'ImpaktfullUiAvatarAssetsTheme',
    (theme) => theme.components.avatar.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      placeholder: from.placeholder,
    ),
    [
      (theme) => theme.placeholder,
    ],
  );
  check<ImpaktfullUiAvatarColorTheme>(
    'ImpaktfullUiAvatarColorTheme',
    (theme) => theme.components.avatar.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
      placeholder: from.placeholder,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
      (theme) => theme.placeholder,
    ],
  );
  check<ImpaktfullUiAvatarDimensTheme>(
    'ImpaktfullUiAvatarDimensTheme',
    (theme) => theme.components.avatar.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
    ],
  );
  check<ImpaktfullUiAvatarTextStyleTheme>(
    'ImpaktfullUiAvatarTextStyleTheme',
    (theme) => theme.components.avatar.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiAutoCompleteTheme>(
    'ImpaktfullUiAutoCompleteTheme',
    (theme) => theme.components.autoComplete,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      shadows: from.shadows,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.shadows,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiAutoCompleteAssetsTheme>(
    'ImpaktfullUiAutoCompleteAssetsTheme',
    (theme) => theme.components.autoComplete.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiAutoCompleteColorTheme>(
    'ImpaktfullUiAutoCompleteColorTheme',
    (theme) => theme.components.autoComplete.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      highlightedItem: from.highlightedItem,
    ),
    [
      (theme) => theme.highlightedItem,
    ],
  );
  check<ImpaktfullUiAutoCompleteDimensTheme>(
    'ImpaktfullUiAutoCompleteDimensTheme',
    (theme) => theme.components.autoComplete.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      spacing: from.spacing,
    ),
    [
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiAutoCompleteShadowsTheme>(
    'ImpaktfullUiAutoCompleteShadowsTheme',
    (theme) => theme.components.autoComplete.shadows,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      overlay: from.overlay,
    ),
    [
      (theme) => theme.overlay,
    ],
  );
  check<ImpaktfullUiAutoCompleteTextStyleTheme>(
    'ImpaktfullUiAutoCompleteTextStyleTheme',
    (theme) => theme.components.autoComplete.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiBadgeTheme>(
    'ImpaktfullUiBadgeTheme',
    (theme) => theme.components.badge,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiBadgeAssetsTheme>(
    'ImpaktfullUiBadgeAssetsTheme',
    (theme) => theme.components.badge.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      close: from.close,
    ),
    [
      (theme) => theme.close,
    ],
  );
  check<ImpaktfullUiBadgeColorTheme>(
    'ImpaktfullUiBadgeColorTheme',
    (theme) => theme.components.badge.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      errorBackground: from.errorBackground,
      errorBorder: from.errorBorder,
      errorText: from.errorText,
      neutralBackground: from.neutralBackground,
      neutralBorder: from.neutralBorder,
      neutralText: from.neutralText,
      primaryBackground: from.primaryBackground,
      primaryBorder: from.primaryBorder,
      primaryText: from.primaryText,
      secondaryBackground: from.secondaryBackground,
      secondaryBorder: from.secondaryBorder,
      secondaryText: from.secondaryText,
      successBackground: from.successBackground,
      successBorder: from.successBorder,
      successText: from.successText,
      warningBackground: from.warningBackground,
      warningBorder: from.warningBorder,
      warningText: from.warningText,
    ),
    [
      (theme) => theme.errorBackground,
      (theme) => theme.errorBorder,
      (theme) => theme.errorText,
      (theme) => theme.neutralBackground,
      (theme) => theme.neutralBorder,
      (theme) => theme.neutralText,
      (theme) => theme.primaryBackground,
      (theme) => theme.primaryBorder,
      (theme) => theme.primaryText,
      (theme) => theme.secondaryBackground,
      (theme) => theme.secondaryBorder,
      (theme) => theme.secondaryText,
      (theme) => theme.successBackground,
      (theme) => theme.successBorder,
      (theme) => theme.successText,
      (theme) => theme.warningBackground,
      (theme) => theme.warningBorder,
      (theme) => theme.warningText,
    ],
  );
  check<ImpaktfullUiBadgeDimensTheme>(
    'ImpaktfullUiBadgeDimensTheme',
    (theme) => theme.components.badge.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      closeIconSize: from.closeIconSize,
      closePadding: from.closePadding,
      closeSpacing: from.closeSpacing,
      sizes: from.sizes,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.closeIconSize,
      (theme) => theme.closePadding,
      (theme) => theme.closeSpacing,
      (theme) => theme.sizes,
    ],
  );
  check<ImpaktfullUiBadgeSizesDimensTheme>(
    'ImpaktfullUiBadgeSizesDimensTheme',
    (theme) => theme.components.badge.dimens.sizes,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      large: from.large,
      medium: from.medium,
      small: from.small,
    ),
    [
      (theme) => theme.large,
      (theme) => theme.medium,
      (theme) => theme.small,
    ],
  );
  check<ImpaktfullUiBadgeSizeDimensTheme>(
    'ImpaktfullUiBadgeSizeDimensTheme',
    (theme) => theme.components.badge.dimens.sizes.small,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      horizontalPadding: from.horizontalPadding,
      paddingOffset: from.paddingOffset,
      spacing: from.spacing,
      verticalPadding: from.verticalPadding,
      widgetSize: from.widgetSize,
    ),
    [
      (theme) => theme.horizontalPadding,
      (theme) => theme.paddingOffset,
      (theme) => theme.spacing,
      (theme) => theme.verticalPadding,
      (theme) => theme.widgetSize,
    ],
  );
  check<ImpaktfullUiBadgeTextStyleTheme>(
    'ImpaktfullUiBadgeTextStyleTheme',
    (theme) => theme.components.badge.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      large: from.large,
      medium: from.medium,
      small: from.small,
    ),
    [
      (theme) => theme.large,
      (theme) => theme.medium,
      (theme) => theme.small,
    ],
  );
  check<ImpaktfullUiBarChartTheme>(
    'ImpaktfullUiBarChartTheme',
    (theme) => theme.components.barChart,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      shadows: from.shadows,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.shadows,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiBarChartAssetsTheme>(
    'ImpaktfullUiBarChartAssetsTheme',
    (theme) => theme.components.barChart.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiBarChartColorTheme>(
    'ImpaktfullUiBarChartColorTheme',
    (theme) => theme.components.barChart.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      baseline: from.baseline,
      gridLine: from.gridLine,
      series: from.series,
      tooltipBackground: from.tooltipBackground,
      tooltipBorder: from.tooltipBorder,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.baseline,
      (theme) => theme.gridLine,
      (theme) => theme.series,
      (theme) => theme.tooltipBackground,
      (theme) => theme.tooltipBorder,
    ],
  );
  check<ImpaktfullUiBarChartDimensTheme>(
    'ImpaktfullUiBarChartDimensTheme',
    (theme) => theme.components.barChart.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      axisLabelSpacing: from.axisLabelSpacing,
      barRadius: from.barRadius,
      barSpacing: from.barSpacing,
      baselineWidth: from.baselineWidth,
      categoryGapRatio: from.categoryGapRatio,
      fadedOpacity: from.fadedOpacity,
      gridLineWidth: from.gridLineWidth,
      height: from.height,
      legendDotSize: from.legendDotSize,
      legendDotSpacing: from.legendDotSpacing,
      legendItemSpacing: from.legendItemSpacing,
      legendSpacing: from.legendSpacing,
      maxBarWidth: from.maxBarWidth,
      stackSpacing: from.stackSpacing,
      tooltipBorderRadius: from.tooltipBorderRadius,
      tooltipDotSize: from.tooltipDotSize,
      tooltipPadding: from.tooltipPadding,
      tooltipSpacing: from.tooltipSpacing,
      valueLabelSpacing: from.valueLabelSpacing,
    ),
    [
      (theme) => theme.axisLabelSpacing,
      (theme) => theme.barRadius,
      (theme) => theme.barSpacing,
      (theme) => theme.baselineWidth,
      (theme) => theme.categoryGapRatio,
      (theme) => theme.fadedOpacity,
      (theme) => theme.gridLineWidth,
      (theme) => theme.height,
      (theme) => theme.legendDotSize,
      (theme) => theme.legendDotSpacing,
      (theme) => theme.legendItemSpacing,
      (theme) => theme.legendSpacing,
      (theme) => theme.maxBarWidth,
      (theme) => theme.stackSpacing,
      (theme) => theme.tooltipBorderRadius,
      (theme) => theme.tooltipDotSize,
      (theme) => theme.tooltipPadding,
      (theme) => theme.tooltipSpacing,
      (theme) => theme.valueLabelSpacing,
    ],
  );
  check<ImpaktfullUiBarChartDurationsTheme>(
    'ImpaktfullUiBarChartDurationsTheme',
    (theme) => theme.components.barChart.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      entrance: from.entrance,
    ),
    [
      (theme) => theme.entrance,
    ],
  );
  check<ImpaktfullUiBarChartShadowsTheme>(
    'ImpaktfullUiBarChartShadowsTheme',
    (theme) => theme.components.barChart.shadows,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      tooltip: from.tooltip,
    ),
    [
      (theme) => theme.tooltip,
    ],
  );
  check<ImpaktfullUiBarChartTextStyleTheme>(
    'ImpaktfullUiBarChartTextStyleTheme',
    (theme) => theme.components.barChart.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      axisLabel: from.axisLabel,
      legend: from.legend,
      tooltipLabel: from.tooltipLabel,
      tooltipTitle: from.tooltipTitle,
      tooltipValue: from.tooltipValue,
      valueLabel: from.valueLabel,
    ),
    [
      (theme) => theme.axisLabel,
      (theme) => theme.legend,
      (theme) => theme.tooltipLabel,
      (theme) => theme.tooltipTitle,
      (theme) => theme.tooltipValue,
      (theme) => theme.valueLabel,
    ],
  );
  check<ImpaktfullUiBBLicensesTheme>(
    'ImpaktfullUiBBLicensesTheme',
    (theme) => theme.components.bbLicenses,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      dimens: from.dimens,
    ),
    [
      (theme) => theme.dimens,
    ],
  );
  check<ImpaktfullUiBBLicensesDimensTheme>(
    'ImpaktfullUiBBLicensesDimensTheme',
    (theme) => theme.components.bbLicenses.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      imageHeight: from.imageHeight,
      imageBorderRadius: from.imageBorderRadius,
      imageSpacing: from.imageSpacing,
    ),
    [
      (theme) => theme.imageHeight,
      (theme) => theme.imageBorderRadius,
      (theme) => theme.imageSpacing,
    ],
  );
  check<ImpaktfullUiBottomActionsTheme>(
    'ImpaktfullUiBottomActionsTheme',
    (theme) => theme.components.bottomActions,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      shadows: from.shadows,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.shadows,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiBottomActionsAssetsTheme>(
    'ImpaktfullUiBottomActionsAssetsTheme',
    (theme) => theme.components.bottomActions.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiBottomActionsColorTheme>(
    'ImpaktfullUiBottomActionsColorTheme',
    (theme) => theme.components.bottomActions.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
    ),
    [
      (theme) => theme.background,
    ],
  );
  check<ImpaktfullUiBottomActionsDimensTheme>(
    'ImpaktfullUiBottomActionsDimensTheme',
    (theme) => theme.components.bottomActions.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      padding: from.padding,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.padding,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiBottomActionsShadowsTheme>(
    'ImpaktfullUiBottomActionsShadowsTheme',
    (theme) => theme.components.bottomActions.shadows,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      shadow: from.shadow,
    ),
    [
      (theme) => theme.shadow,
    ],
  );
  check<ImpaktfullUiBottomActionsTextStyleTheme>(
    'ImpaktfullUiBottomActionsTextStyleTheme',
    (theme) => theme.components.bottomActions.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiBottomNavigationTheme>(
    'ImpaktfullUiBottomNavigationTheme',
    (theme) => theme.components.bottomNavigation,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      shadows: from.shadows,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.shadows,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiBottomNavigationAssetsTheme>(
    'ImpaktfullUiBottomNavigationAssetsTheme',
    (theme) => theme.components.bottomNavigation.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      action: from.action,
    ),
    [
      (theme) => theme.action,
    ],
  );
  check<ImpaktfullUiBottomNavigationColorTheme>(
    'ImpaktfullUiBottomNavigationColorTheme',
    (theme) => theme.components.bottomNavigation.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      actionBackground: from.actionBackground,
      actionIcon: from.actionIcon,
      background: from.background,
      border: from.border,
    ),
    [
      (theme) => theme.actionBackground,
      (theme) => theme.actionIcon,
      (theme) => theme.background,
      (theme) => theme.border,
    ],
  );
  check<ImpaktfullUiBottomNavigationDimensTheme>(
    'ImpaktfullUiBottomNavigationDimensTheme',
    (theme) => theme.components.bottomNavigation.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      actionSize: from.actionSize,
      borderWidth: from.borderWidth,
      height: from.height,
    ),
    [
      (theme) => theme.actionSize,
      (theme) => theme.borderWidth,
      (theme) => theme.height,
    ],
  );
  check<ImpaktfullUiBottomNavigationTextStyleTheme>(
    'ImpaktfullUiBottomNavigationTextStyleTheme',
    (theme) => theme.components.bottomNavigation.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiBottomNavigationShadowsTheme>(
    'ImpaktfullUiBottomNavigationShadowsTheme',
    (theme) => theme.components.bottomNavigation.shadows,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      action: from.action,
      background: from.background,
    ),
    [
      (theme) => theme.action,
      (theme) => theme.background,
    ],
  );
  check<ImpaktfullUiBottomNavigationItemTheme>(
    'ImpaktfullUiBottomNavigationItemTheme',
    (theme) => theme.components.bottomNavigationItem,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiBottomNavigationItemColorTheme>(
    'ImpaktfullUiBottomNavigationItemColorTheme',
    (theme) => theme.components.bottomNavigationItem.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      active: from.active,
      badgeActive: from.badgeActive,
      badgeInActive: from.badgeInActive,
      inactive: from.inactive,
      indicator: from.indicator,
      selectedPill: from.selectedPill,
    ),
    [
      (theme) => theme.active,
      (theme) => theme.badgeActive,
      (theme) => theme.badgeInActive,
      (theme) => theme.inactive,
      (theme) => theme.indicator,
      (theme) => theme.selectedPill,
    ],
  );
  check<ImpaktfullUiBottomNavigationItemTextStyleTheme>(
    'ImpaktfullUiBottomNavigationItemTextStyleTheme',
    (theme) => theme.components.bottomNavigationItem.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      activeLabel: from.activeLabel,
      inActiveLabel: from.inActiveLabel,
    ),
    [
      (theme) => theme.activeLabel,
      (theme) => theme.inActiveLabel,
    ],
  );
  check<ImpaktfullUiBottomNavigationItemDimensTheme>(
    'ImpaktfullUiBottomNavigationItemDimensTheme',
    (theme) => theme.components.bottomNavigationItem.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      floatingPadding: from.floatingPadding,
      indicatorBorderRadius: from.indicatorBorderRadius,
      indicatorSize: from.indicatorSize,
      padding: from.padding,
      paddingWithoutTitle: from.paddingWithoutTitle,
      pillBorderRadius: from.pillBorderRadius,
    ),
    [
      (theme) => theme.floatingPadding,
      (theme) => theme.indicatorBorderRadius,
      (theme) => theme.indicatorSize,
      (theme) => theme.padding,
      (theme) => theme.paddingWithoutTitle,
      (theme) => theme.pillBorderRadius,
    ],
  );
  check<ImpaktfullUiBottomNavigationItemAssetsTheme>(
    'ImpaktfullUiBottomNavigationItemAssetsTheme',
    (theme) => theme.components.bottomNavigationItem.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiBottomSheetTheme>(
    'ImpaktfullUiBottomSheetTheme',
    (theme) => theme.components.bottomSheet,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiBottomSheetAssetsTheme>(
    'ImpaktfullUiBottomSheetAssetsTheme',
    (theme) => theme.components.bottomSheet.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      close: from.close,
    ),
    [
      (theme) => theme.close,
    ],
  );
  check<ImpaktfullUiBottomSheetColorTheme>(
    'ImpaktfullUiBottomSheetColorTheme',
    (theme) => theme.components.bottomSheet.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      handle: from.handle,
      icons: from.icons,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.handle,
      (theme) => theme.icons,
    ],
  );
  check<ImpaktfullUiBottomSheetDimensTheme>(
    'ImpaktfullUiBottomSheetDimensTheme',
    (theme) => theme.components.bottomSheet.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      actionSpacing: from.actionSpacing,
      borderRadius: from.borderRadius,
      closeIconButtonPadding: from.closeIconButtonPadding,
      closeIconButtonSize: from.closeIconButtonSize,
      handleBorderRadius: from.handleBorderRadius,
      handleHeight: from.handleHeight,
      handleWidth: from.handleWidth,
      padding: from.padding,
      spacing: from.spacing,
      titleSpacing: from.titleSpacing,
    ),
    [
      (theme) => theme.actionSpacing,
      (theme) => theme.borderRadius,
      (theme) => theme.closeIconButtonPadding,
      (theme) => theme.closeIconButtonSize,
      (theme) => theme.handleBorderRadius,
      (theme) => theme.handleHeight,
      (theme) => theme.handleWidth,
      (theme) => theme.padding,
      (theme) => theme.spacing,
      (theme) => theme.titleSpacing,
    ],
  );
  check<ImpaktfullUiBottomSheetTextStyleTheme>(
    'ImpaktfullUiBottomSheetTextStyleTheme',
    (theme) => theme.components.bottomSheet.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      subtitle: from.subtitle,
      title: from.title,
    ),
    [
      (theme) => theme.subtitle,
      (theme) => theme.title,
    ],
  );
  check<ImpaktfullUiBreadcrumbsTheme>(
    'ImpaktfullUiBreadcrumbsTheme',
    (theme) => theme.components.breadcrumbs,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiBreadcrumbsAssetsTheme>(
    'ImpaktfullUiBreadcrumbsAssetsTheme',
    (theme) => theme.components.breadcrumbs.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      more: from.more,
      separator: from.separator,
    ),
    [
      (theme) => theme.more,
      (theme) => theme.separator,
    ],
  );
  check<ImpaktfullUiBreadcrumbsColorTheme>(
    'ImpaktfullUiBreadcrumbsColorTheme',
    (theme) => theme.components.breadcrumbs.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      current: from.current,
      separator: from.separator,
      text: from.text,
    ),
    [
      (theme) => theme.current,
      (theme) => theme.separator,
      (theme) => theme.text,
    ],
  );
  check<ImpaktfullUiBreadcrumbsDimensTheme>(
    'ImpaktfullUiBreadcrumbsDimensTheme',
    (theme) => theme.components.breadcrumbs.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      iconSize: from.iconSize,
      itemBorderRadius: from.itemBorderRadius,
      itemPadding: from.itemPadding,
      leadingSpacing: from.leadingSpacing,
      runSpacing: from.runSpacing,
      separatorSize: from.separatorSize,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.iconSize,
      (theme) => theme.itemBorderRadius,
      (theme) => theme.itemPadding,
      (theme) => theme.leadingSpacing,
      (theme) => theme.runSpacing,
      (theme) => theme.separatorSize,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiBreadcrumbsTextStyleTheme>(
    'ImpaktfullUiBreadcrumbsTextStyleTheme',
    (theme) => theme.components.breadcrumbs.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      current: from.current,
      item: from.item,
    ),
    [
      (theme) => theme.current,
      (theme) => theme.item,
    ],
  );
  check<ImpaktfullUiButtonTheme>(
    'ImpaktfullUiButtonTheme',
    (theme) => theme.components.button,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      colors: from.colors,
      config: from.config,
      dimens: from.dimens,
      durations: from.durations,
      shadows: from.shadows,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.colors,
      (theme) => theme.config,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.shadows,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiButtonColorTheme>(
    'ImpaktfullUiButtonColorTheme',
    (theme) => theme.components.button.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      destructive: from.destructive,
      destructiveBorder: from.destructiveBorder,
      destructiveDisabled: from.destructiveDisabled,
      destructiveHover: from.destructiveHover,
      destructivePressed: from.destructivePressed,
      primary: from.primary,
      primaryBorder: from.primaryBorder,
      primaryDisabled: from.primaryDisabled,
      primaryHover: from.primaryHover,
      primaryPressed: from.primaryPressed,
      raisedBackground: from.raisedBackground,
      secondary: from.secondary,
      secondaryBorder: from.secondaryBorder,
      secondaryDisabled: from.secondaryDisabled,
      secondaryGrey: from.secondaryGrey,
      secondaryGreyBorder: from.secondaryGreyBorder,
      secondaryGreyDisabled: from.secondaryGreyDisabled,
      secondaryGreyHover: from.secondaryGreyHover,
      secondaryGreyPressed: from.secondaryGreyPressed,
      secondaryHover: from.secondaryHover,
      secondaryPressed: from.secondaryPressed,
      tertiary: from.tertiary,
      tertiaryBorder: from.tertiaryBorder,
      tertiaryDisabled: from.tertiaryDisabled,
      tertiaryHover: from.tertiaryHover,
      tertiaryPressed: from.tertiaryPressed,
    ),
    [
      (theme) => theme.destructive,
      (theme) => theme.destructiveBorder,
      (theme) => theme.destructiveDisabled,
      (theme) => theme.destructiveHover,
      (theme) => theme.destructivePressed,
      (theme) => theme.primary,
      (theme) => theme.primaryBorder,
      (theme) => theme.primaryDisabled,
      (theme) => theme.primaryHover,
      (theme) => theme.primaryPressed,
      (theme) => theme.raisedBackground,
      (theme) => theme.secondary,
      (theme) => theme.secondaryBorder,
      (theme) => theme.secondaryDisabled,
      (theme) => theme.secondaryGrey,
      (theme) => theme.secondaryGreyBorder,
      (theme) => theme.secondaryGreyDisabled,
      (theme) => theme.secondaryGreyHover,
      (theme) => theme.secondaryGreyPressed,
      (theme) => theme.secondaryHover,
      (theme) => theme.secondaryPressed,
      (theme) => theme.tertiary,
      (theme) => theme.tertiaryBorder,
      (theme) => theme.tertiaryDisabled,
      (theme) => theme.tertiaryHover,
      (theme) => theme.tertiaryPressed,
    ],
  );
  check<ImpaktfullUiRaisedButtonColorTheme>(
    'ImpaktfullUiRaisedButtonColorTheme',
    (theme) => theme.components.button.colors.raisedBackground!,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      primary: from.primary,
      secondary: from.secondary,
      destructive: from.destructive,
      destructiveSecondary: from.destructiveSecondary,
    ),
    [
      (theme) => theme.primary,
      (theme) => theme.secondary,
      (theme) => theme.destructive,
      (theme) => theme.destructiveSecondary,
    ],
  );
  check<ImpaktfullUiButtonStateColorTheme>(
    'ImpaktfullUiButtonStateColorTheme',
    (theme) => theme.components.button.colors.primaryHover!,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
      text: from.text,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
      (theme) => theme.text,
    ],
  );
  check<ImpaktfullUiButtonDimensTheme>(
    'ImpaktfullUiButtonDimensTheme',
    (theme) => theme.components.button.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      linkPadding: from.linkPadding,
      sizes: from.sizes,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.linkPadding,
      (theme) => theme.sizes,
    ],
  );
  check<ImpaktfullUiButtonSizesDimensTheme>(
    'ImpaktfullUiButtonSizesDimensTheme',
    (theme) => theme.components.button.dimens.sizes,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      extraLarge: from.extraLarge,
      extraSmall: from.extraSmall,
      large: from.large,
      medium: from.medium,
      small: from.small,
    ),
    [
      (theme) => theme.extraLarge,
      (theme) => theme.extraSmall,
      (theme) => theme.large,
      (theme) => theme.medium,
      (theme) => theme.small,
    ],
  );
  check<ImpaktfullUiButtonSizeDimensTheme>(
    'ImpaktfullUiButtonSizeDimensTheme',
    (theme) => theme.components.button.dimens.sizes.extraSmall,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      height: from.height,
      iconSize: from.iconSize,
      loadingSize: from.loadingSize,
      padding: from.padding,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.height,
      (theme) => theme.iconSize,
      (theme) => theme.loadingSize,
      (theme) => theme.padding,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiButtonDurationsTheme>(
    'ImpaktfullUiButtonDurationsTheme',
    (theme) => theme.components.button.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      loading: from.loading,
      raisedPress: from.raisedPress,
      raisedRelease: from.raisedRelease,
    ),
    [
      (theme) => theme.loading,
      (theme) => theme.raisedPress,
      (theme) => theme.raisedRelease,
    ],
  );
  check<ImpaktfullUiButtonTextStyleTheme>(
    'ImpaktfullUiButtonTextStyleTheme',
    (theme) => theme.components.button.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      primary: from.primary,
      alternative: from.alternative,
      grey: from.grey,
      destructivePrimary: from.destructivePrimary,
      destructiveAlternative: from.destructiveAlternative,
    ),
    [
      (theme) => theme.primary,
      (theme) => theme.alternative,
      (theme) => theme.grey,
      (theme) => theme.destructivePrimary,
      (theme) => theme.destructiveAlternative,
    ],
  );
  check<ImpaktfullUiButtonShadowsTheme>(
    'ImpaktfullUiButtonShadowsTheme',
    (theme) => theme.components.button.shadows!,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      primary: from.primary,
      secondary: from.secondary,
      destructive: from.destructive,
    ),
    [
      (theme) => theme.primary,
      (theme) => theme.secondary,
      (theme) => theme.destructive,
    ],
  );
  check<ImpaktfullUiButtonConfig>(
    'ImpaktfullUiButtonConfig',
    (theme) => theme.components.button.config,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      isRaised: from.isRaised,
      elevation: from.elevation,
      vibrateOnTap: from.vibrateOnTap,
    ),
    [
      (theme) => theme.isRaised,
      (theme) => theme.elevation,
      (theme) => theme.vibrateOnTap,
    ],
  );
  check<ImpaktfullUiButtonGroupTheme>(
    'ImpaktfullUiButtonGroupTheme',
    (theme) => theme.components.buttonGroup,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiButtonGroupAssetsTheme>(
    'ImpaktfullUiButtonGroupAssetsTheme',
    (theme) => theme.components.buttonGroup.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiButtonGroupColorTheme>(
    'ImpaktfullUiButtonGroupColorTheme',
    (theme) => theme.components.buttonGroup.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
      divider: from.divider,
      selected: from.selected,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
      (theme) => theme.divider,
      (theme) => theme.selected,
    ],
  );
  check<ImpaktfullUiButtonGroupDimensTheme>(
    'ImpaktfullUiButtonGroupDimensTheme',
    (theme) => theme.components.buttonGroup.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      dividerWidth: from.dividerWidth,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.dividerWidth,
    ],
  );
  check<ImpaktfullUiButtonGroupTextStyleTheme>(
    'ImpaktfullUiButtonGroupTextStyleTheme',
    (theme) => theme.components.buttonGroup.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiCalendarTheme>(
    'ImpaktfullUiCalendarTheme',
    (theme) => theme.components.calendar,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiCalendarAssetsTheme>(
    'ImpaktfullUiCalendarAssetsTheme',
    (theme) => theme.components.calendar.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      chevronLeft: from.chevronLeft,
      chevronRight: from.chevronRight,
    ),
    [
      (theme) => theme.chevronLeft,
      (theme) => theme.chevronRight,
    ],
  );
  check<ImpaktfullUiCalendarColorTheme>(
    'ImpaktfullUiCalendarColorTheme',
    (theme) => theme.components.calendar.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      divider: from.divider,
      eventBackground: from.eventBackground,
      headerBackground: from.headerBackground,
    ),
    [
      (theme) => theme.divider,
      (theme) => theme.eventBackground,
      (theme) => theme.headerBackground,
    ],
  );
  check<ImpaktfullUiCalendarDimensTheme>(
    'ImpaktfullUiCalendarDimensTheme',
    (theme) => theme.components.calendar.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      dividerHeight: from.dividerHeight,
      eventContentSpacing: from.eventContentSpacing,
      eventPadding: from.eventPadding,
      eventSpacing: from.eventSpacing,
      hourSpacing: from.hourSpacing,
      legendSpacing: from.legendSpacing,
      listEventSpacing: from.listEventSpacing,
      listItemSpacing: from.listItemSpacing,
      listPadding: from.listPadding,
      sectionTitleWidth: from.sectionTitleWidth,
      weekEventMinHeightExtraSmall: from.weekEventMinHeightExtraSmall,
      weekEventMinHeightSmall: from.weekEventMinHeightSmall,
      weekHourHeight: from.weekHourHeight,
    ),
    [
      (theme) => theme.dividerHeight,
      (theme) => theme.eventContentSpacing,
      (theme) => theme.eventPadding,
      (theme) => theme.eventSpacing,
      (theme) => theme.hourSpacing,
      (theme) => theme.legendSpacing,
      (theme) => theme.listEventSpacing,
      (theme) => theme.listItemSpacing,
      (theme) => theme.listPadding,
      (theme) => theme.sectionTitleWidth,
      (theme) => theme.weekEventMinHeightExtraSmall,
      (theme) => theme.weekEventMinHeightSmall,
      (theme) => theme.weekHourHeight,
    ],
  );
  check<ImpaktfullUiCalendarTextStyleTheme>(
    'ImpaktfullUiCalendarTextStyleTheme',
    (theme) => theme.components.calendar.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      dayOfTheWeekTitle: from.dayOfTheWeekTitle,
      dayTitle: from.dayTitle,
      listItemSubtitle: from.listItemSubtitle,
      listItemSubtitleSmall: from.listItemSubtitleSmall,
      listItemTitle: from.listItemTitle,
      listItemTitleSmall: from.listItemTitleSmall,
      sectionSubtitle: from.sectionSubtitle,
      sectionTitle: from.sectionTitle,
    ),
    [
      (theme) => theme.dayOfTheWeekTitle,
      (theme) => theme.dayTitle,
      (theme) => theme.listItemSubtitle,
      (theme) => theme.listItemSubtitleSmall,
      (theme) => theme.listItemTitle,
      (theme) => theme.listItemTitleSmall,
      (theme) => theme.sectionSubtitle,
      (theme) => theme.sectionTitle,
    ],
  );
  check<ImpaktfullUiCardTheme>(
    'ImpaktfullUiCardTheme',
    (theme) => theme.components.card,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      colors: from.colors,
      dimens: from.dimens,
      shadows: from.shadows,
    ),
    [
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.shadows,
    ],
  );
  check<ImpaktfullUiCardColorTheme>(
    'ImpaktfullUiCardColorTheme',
    (theme) => theme.components.card.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
      borderError: from.borderError,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
      (theme) => theme.borderError,
    ],
  );
  check<ImpaktfullUiCardDimensTheme>(
    'ImpaktfullUiCardDimensTheme',
    (theme) => theme.components.card.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      padding: from.padding,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.padding,
    ],
  );
  check<ImpaktfullUiCardShadowsTheme>(
    'ImpaktfullUiCardShadowsTheme',
    (theme) => theme.components.card.shadows,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      card: from.card,
    ),
    [
      (theme) => theme.card,
    ],
  );
  check<ImpaktfullUiCarouselTheme>(
    'ImpaktfullUiCarouselTheme',
    (theme) => theme.components.carousel,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiCarouselAssetsTheme>(
    'ImpaktfullUiCarouselAssetsTheme',
    (theme) => theme.components.carousel.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiCarouselColorTheme>(
    'ImpaktfullUiCarouselColorTheme',
    (theme) => theme.components.carousel.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      activeIndicator: from.activeIndicator,
      inactiveIndicator: from.inactiveIndicator,
      indicatorBorder: from.indicatorBorder,
    ),
    [
      (theme) => theme.activeIndicator,
      (theme) => theme.inactiveIndicator,
      (theme) => theme.indicatorBorder,
    ],
  );
  check<ImpaktfullUiCarouselDimensTheme>(
    'ImpaktfullUiCarouselDimensTheme',
    (theme) => theme.components.carousel.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      indicatorBorderRadius: from.indicatorBorderRadius,
      indicatorPadding: from.indicatorPadding,
      indicatorSize: from.indicatorSize,
      indicatorSpacing: from.indicatorSpacing,
    ),
    [
      (theme) => theme.indicatorBorderRadius,
      (theme) => theme.indicatorPadding,
      (theme) => theme.indicatorSize,
      (theme) => theme.indicatorSpacing,
    ],
  );
  check<ImpaktfullUiCarouselDurationsTheme>(
    'ImpaktfullUiCarouselDurationsTheme',
    (theme) => theme.components.carousel.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      pageTransition: from.pageTransition,
    ),
    [
      (theme) => theme.pageTransition,
    ],
  );
  check<ImpaktfullUiCarouselTextStyleTheme>(
    'ImpaktfullUiCarouselTextStyleTheme',
    (theme) => theme.components.carousel.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiChatTheme>(
    'ImpaktfullUiChatTheme',
    (theme) => theme.components.chat,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiChatAssetsTheme>(
    'ImpaktfullUiChatAssetsTheme',
    (theme) => theme.components.chat.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiChatColorTheme>(
    'ImpaktfullUiChatColorTheme',
    (theme) => theme.components.chat.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      dateLabelBackground: from.dateLabelBackground,
      onlineBadge: from.onlineBadge,
      otherMessageBackground: from.otherMessageBackground,
      otherMessageBorder: from.otherMessageBorder,
      ownMessageBackground: from.ownMessageBackground,
      ownMessageBorder: from.ownMessageBorder,
      typingContainerBackground: from.typingContainerBackground,
      typingContainerDots: from.typingContainerDots,
    ),
    [
      (theme) => theme.dateLabelBackground,
      (theme) => theme.onlineBadge,
      (theme) => theme.otherMessageBackground,
      (theme) => theme.otherMessageBorder,
      (theme) => theme.ownMessageBackground,
      (theme) => theme.ownMessageBorder,
      (theme) => theme.typingContainerBackground,
      (theme) => theme.typingContainerDots,
    ],
  );
  check<ImpaktfullUiChatDimensTheme>(
    'ImpaktfullUiChatDimensTheme',
    (theme) => theme.components.chat.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      contentSpacing: from.contentSpacing,
      dateLabelBorderRadius: from.dateLabelBorderRadius,
      messagePadding: from.messagePadding,
      messageSpacing: from.messageSpacing,
      typingContainerBorderRadius: from.typingContainerBorderRadius,
      typingDotsBorderRadius: from.typingDotsBorderRadius,
    ),
    [
      (theme) => theme.contentSpacing,
      (theme) => theme.dateLabelBorderRadius,
      (theme) => theme.messagePadding,
      (theme) => theme.messageSpacing,
      (theme) => theme.typingContainerBorderRadius,
      (theme) => theme.typingDotsBorderRadius,
    ],
  );
  check<ImpaktfullUiChatDurationsTheme>(
    'ImpaktfullUiChatDurationsTheme',
    (theme) => theme.components.chat.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      typingDot: from.typingDot,
      typingDotDelay: from.typingDotDelay,
    ),
    [
      (theme) => theme.typingDot,
      (theme) => theme.typingDotDelay,
    ],
  );
  check<ImpaktfullUiChatTextStyleTheme>(
    'ImpaktfullUiChatTextStyleTheme',
    (theme) => theme.components.chat.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      dateLabel: from.dateLabel,
      otherMessage: from.otherMessage,
      ownMessage: from.ownMessage,
    ),
    [
      (theme) => theme.dateLabel,
      (theme) => theme.otherMessage,
      (theme) => theme.ownMessage,
    ],
  );
  check<ImpaktfullUiCheckboxTheme>(
    'ImpaktfullUiCheckboxTheme',
    (theme) => theme.components.checkbox,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      assets: from.assets,
    ),
    [
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.assets,
    ],
  );
  check<ImpaktfullUiCheckboxColorTheme>(
    'ImpaktfullUiCheckboxColorTheme',
    (theme) => theme.components.checkbox.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderColor: from.borderColor,
      activeColor: from.activeColor,
      inactiveColor: from.inactiveColor,
      checkMarkColor: from.checkMarkColor,
      backgroundColor: from.backgroundColor,
    ),
    [
      (theme) => theme.borderColor,
      (theme) => theme.activeColor,
      (theme) => theme.inactiveColor,
      (theme) => theme.checkMarkColor,
      (theme) => theme.backgroundColor,
    ],
  );
  check<ImpaktfullUiCheckboxDimensTheme>(
    'ImpaktfullUiCheckboxDimensTheme',
    (theme) => theme.components.checkbox.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      activeBorderWidth: from.activeBorderWidth,
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      iconSize: from.iconSize,
      minTapTargetSize: from.minTapTargetSize,
      size: from.size,
    ),
    [
      (theme) => theme.activeBorderWidth,
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.iconSize,
      (theme) => theme.minTapTargetSize,
      (theme) => theme.size,
    ],
  );
  check<ImpaktfullUiCheckboxDurationsTheme>(
    'ImpaktfullUiCheckboxDurationsTheme',
    (theme) => theme.components.checkbox.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      selected: from.selected,
    ),
    [
      (theme) => theme.selected,
    ],
  );
  check<ImpaktfullUiCheckboxAssetsTheme>(
    'ImpaktfullUiCheckboxAssetsTheme',
    (theme) => theme.components.checkbox.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      check: from.check,
      indeterminate: from.indeterminate,
    ),
    [
      (theme) => theme.check,
      (theme) => theme.indeterminate,
    ],
  );
  check<ImpaktfullUiCheckboxListItemTheme>(
    'ImpaktfullUiCheckboxListItemTheme',
    (theme) => theme.components.checkboxListItem,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiCheckboxListItemAssetsTheme>(
    'ImpaktfullUiCheckboxListItemAssetsTheme',
    (theme) => theme.components.checkboxListItem.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiCheckboxListItemColorTheme>(
    'ImpaktfullUiCheckboxListItemColorTheme',
    (theme) => theme.components.checkboxListItem.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      icons: from.icons,
    ),
    [
      (theme) => theme.icons,
    ],
  );
  check<ImpaktfullUiCheckboxListItemDimensTheme>(
    'ImpaktfullUiCheckboxListItemDimensTheme',
    (theme) => theme.components.checkboxListItem.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiCheckboxListItemTextStyleTheme>(
    'ImpaktfullUiCheckboxListItemTextStyleTheme',
    (theme) => theme.components.checkboxListItem.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiChipTheme>(
    'ImpaktfullUiChipTheme',
    (theme) => theme.components.chip,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiChipAssetsTheme>(
    'ImpaktfullUiChipAssetsTheme',
    (theme) => theme.components.chip.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiChipColorTheme>(
    'ImpaktfullUiChipColorTheme',
    (theme) => theme.components.chip.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      backgroundSelected: from.backgroundSelected,
      border: from.border,
      borderSelected: from.borderSelected,
      text: from.text,
      textSelected: from.textSelected,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.backgroundSelected,
      (theme) => theme.border,
      (theme) => theme.borderSelected,
      (theme) => theme.text,
      (theme) => theme.textSelected,
    ],
  );
  check<ImpaktfullUiChipDimensTheme>(
    'ImpaktfullUiChipDimensTheme',
    (theme) => theme.components.chip.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      disabledOpacity: from.disabledOpacity,
      iconSize: from.iconSize,
      minHeight: from.minHeight,
      minTapTargetSize: from.minTapTargetSize,
      padding: from.padding,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.disabledOpacity,
      (theme) => theme.iconSize,
      (theme) => theme.minHeight,
      (theme) => theme.minTapTargetSize,
      (theme) => theme.padding,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiChipTextStyleTheme>(
    'ImpaktfullUiChipTextStyleTheme',
    (theme) => theme.components.chip.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      title: from.title,
      titleSelected: from.titleSelected,
    ),
    [
      (theme) => theme.title,
      (theme) => theme.titleSelected,
    ],
  );
  check<ImpaktfullUiCmsHeaderTheme>(
    'ImpaktfullUiCmsHeaderTheme',
    (theme) => theme.components.cmsHeader,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      shadows: from.shadows,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.shadows,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiCmsHeaderAssetsTheme>(
    'ImpaktfullUiCmsHeaderAssetsTheme',
    (theme) => theme.components.cmsHeader.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      back: from.back,
      drawerMenu: from.drawerMenu,
    ),
    [
      (theme) => theme.back,
      (theme) => theme.drawerMenu,
    ],
  );
  check<ImpaktfullUiCmsHeaderColorTheme>(
    'ImpaktfullUiCmsHeaderColorTheme',
    (theme) => theme.components.cmsHeader.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
      icons: from.icons,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
      (theme) => theme.icons,
    ],
  );
  check<ImpaktfullUiCmsHeaderDimensTheme>(
    'ImpaktfullUiCmsHeaderDimensTheme',
    (theme) => theme.components.cmsHeader.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderWidth: from.borderWidth,
      minHeight: from.minHeight,
      spacing: from.spacing,
      titleSpacing: from.titleSpacing,
    ),
    [
      (theme) => theme.borderWidth,
      (theme) => theme.minHeight,
      (theme) => theme.spacing,
      (theme) => theme.titleSpacing,
    ],
  );
  check<ImpaktfullUiCmsHeaderShadowsTheme>(
    'ImpaktfullUiCmsHeaderShadowsTheme',
    (theme) => theme.components.cmsHeader.shadows,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
    ),
    [
      (theme) => theme.background,
    ],
  );
  check<ImpaktfullUiCmsHeaderTextStyleTheme>(
    'ImpaktfullUiCmsHeaderTextStyleTheme',
    (theme) => theme.components.cmsHeader.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      subtitle: from.subtitle,
      title: from.title,
    ),
    [
      (theme) => theme.subtitle,
      (theme) => theme.title,
    ],
  );
  check<ImpaktfullUiColorPickerTheme>(
    'ImpaktfullUiColorPickerTheme',
    (theme) => theme.components.colorPicker,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiColorPickerAssetsTheme>(
    'ImpaktfullUiColorPickerAssetsTheme',
    (theme) => theme.components.colorPicker.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiColorPickerColorTheme>(
    'ImpaktfullUiColorPickerColorTheme',
    (theme) => theme.components.colorPicker.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiColorPickerDimensTheme>(
    'ImpaktfullUiColorPickerDimensTheme',
    (theme) => theme.components.colorPicker.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      sectionSpacing: from.sectionSpacing,
      simpleColorPickerItemBorderRadius: from.simpleColorPickerItemBorderRadius,
      simpleColorPickerItemSize: from.simpleColorPickerItemSize,
      sliderHeight: from.sliderHeight,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.sectionSpacing,
      (theme) => theme.simpleColorPickerItemBorderRadius,
      (theme) => theme.simpleColorPickerItemSize,
      (theme) => theme.sliderHeight,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiColorPickerTextStyleTheme>(
    'ImpaktfullUiColorPickerTextStyleTheme',
    (theme) => theme.components.colorPicker.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiColorInputFieldTheme>(
    'ImpaktfullUiColorInputFieldTheme',
    (theme) => theme.components.colorInputField,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiColorInputFieldAssetsTheme>(
    'ImpaktfullUiColorInputFieldAssetsTheme',
    (theme) => theme.components.colorInputField.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiColorInputFieldColorTheme>(
    'ImpaktfullUiColorInputFieldColorTheme',
    (theme) => theme.components.colorInputField.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      border: from.border,
    ),
    [
      (theme) => theme.border,
    ],
  );
  check<ImpaktfullUiColorInputFieldDimensTheme>(
    'ImpaktfullUiColorInputFieldDimensTheme',
    (theme) => theme.components.colorInputField.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      spacing: from.spacing,
      swatchSize: from.swatchSize,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.spacing,
      (theme) => theme.swatchSize,
    ],
  );
  check<ImpaktfullUiColorInputFieldTextStyleTheme>(
    'ImpaktfullUiColorInputFieldTextStyleTheme',
    (theme) => theme.components.colorInputField.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiCommandMenuTheme>(
    'ImpaktfullUiCommandMenuTheme',
    (theme) => theme.components.commandMenu,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
      transition: from.transition,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
      (theme) => theme.transition,
    ],
  );
  check<ImpaktfullUiCommandMenuAssetsTheme>(
    'ImpaktfullUiCommandMenuAssetsTheme',
    (theme) => theme.components.commandMenu.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiCommandMenuColorTheme>(
    'ImpaktfullUiCommandMenuColorTheme',
    (theme) => theme.components.commandMenu.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiCommandMenuDimensTheme>(
    'ImpaktfullUiCommandMenuDimensTheme',
    (theme) => theme.components.commandMenu.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      maxHeight: from.maxHeight,
      spacing: from.spacing,
      windowBorderRadius: from.windowBorderRadius,
    ),
    [
      (theme) => theme.maxHeight,
      (theme) => theme.spacing,
      (theme) => theme.windowBorderRadius,
    ],
  );
  check<ImpaktfullUiCommandMenuTextStyleTheme>(
    'ImpaktfullUiCommandMenuTextStyleTheme',
    (theme) => theme.components.commandMenu.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiCommandMenuDurationsTheme>(
    'ImpaktfullUiCommandMenuDurationsTheme',
    (theme) => theme.components.commandMenu.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      transition: from.transition,
    ),
    [
      (theme) => theme.transition,
    ],
  );
  check<ImpaktfullUiOverlayTransitionTheme>(
    'ImpaktfullUiOverlayTransitionTheme',
    (theme) => theme.components.commandMenu.transition,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      curve: from.curve,
      offset: from.offset,
      reverseCurve: from.reverseCurve,
      scale: from.scale,
    ),
    [
      (theme) => theme.curve,
      (theme) => theme.offset,
      (theme) => theme.reverseCurve,
      (theme) => theme.scale,
    ],
  );
  check<ImpaktfullUiConfettiTheme>(
    'ImpaktfullUiConfettiTheme',
    (theme) => theme.components.confetti,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiConfettiAssetsTheme>(
    'ImpaktfullUiConfettiAssetsTheme',
    (theme) => theme.components.confetti.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      leaf: from.leaf,
    ),
    [
      (theme) => theme.leaf,
    ],
  );
  check<ImpaktfullUiConfettiColorTheme>(
    'ImpaktfullUiConfettiColorTheme',
    (theme) => theme.components.confetti.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      particleColor: from.particleColor,
    ),
    [
      (theme) => theme.particleColor,
    ],
  );
  check<ImpaktfullUiConfettiDimensTheme>(
    'ImpaktfullUiConfettiDimensTheme',
    (theme) => theme.components.confetti.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiConfettiDurationsTheme>(
    'ImpaktfullUiConfettiDurationsTheme',
    (theme) => theme.components.confetti.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      resizeDebounce: from.resizeDebounce,
    ),
    [
      (theme) => theme.resizeDebounce,
    ],
  );
  check<ImpaktfullUiConfettiTextStyleTheme>(
    'ImpaktfullUiConfettiTextStyleTheme',
    (theme) => theme.components.confetti.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiDateInputFieldTheme>(
    'ImpaktfullUiDateInputFieldTheme',
    (theme) => theme.components.dateInputField,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiDateInputFieldAssetsTheme>(
    'ImpaktfullUiDateInputFieldAssetsTheme',
    (theme) => theme.components.dateInputField.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiDateInputFieldColorTheme>(
    'ImpaktfullUiDateInputFieldColorTheme',
    (theme) => theme.components.dateInputField.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
      borderError: from.borderError,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
      (theme) => theme.borderError,
    ],
  );
  check<ImpaktfullUiDateInputFieldDimensTheme>(
    'ImpaktfullUiDateInputFieldDimensTheme',
    (theme) => theme.components.dateInputField.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      contentPadding: from.contentPadding,
      iconSize: from.iconSize,
      minHeight: from.minHeight,
      padding: from.padding,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.contentPadding,
      (theme) => theme.iconSize,
      (theme) => theme.minHeight,
      (theme) => theme.padding,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiDateInputFieldTextStyleTheme>(
    'ImpaktfullUiDateInputFieldTextStyleTheme',
    (theme) => theme.components.dateInputField.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      error: from.error,
      hint: from.hint,
      label: from.label,
      placeholder: from.placeholder,
      text: from.text,
    ),
    [
      (theme) => theme.error,
      (theme) => theme.hint,
      (theme) => theme.label,
      (theme) => theme.placeholder,
      (theme) => theme.text,
    ],
  );
  check<ImpaktfullUiDatePickerTheme>(
    'ImpaktfullUiDatePickerTheme',
    (theme) => theme.components.datePicker,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiDatePickerAssetsTheme>(
    'ImpaktfullUiDatePickerAssetsTheme',
    (theme) => theme.components.datePicker.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      arrowLeft: from.arrowLeft,
      arrowRight: from.arrowRight,
    ),
    [
      (theme) => theme.arrowLeft,
      (theme) => theme.arrowRight,
    ],
  );
  check<ImpaktfullUiDatePickerColorTheme>(
    'ImpaktfullUiDatePickerColorTheme',
    (theme) => theme.components.datePicker.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      inRange: from.inRange,
      selected: from.selected,
    ),
    [
      (theme) => theme.inRange,
      (theme) => theme.selected,
    ],
  );
  check<ImpaktfullUiDatePickerDimensTheme>(
    'ImpaktfullUiDatePickerDimensTheme',
    (theme) => theme.components.datePicker.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderRadiusRangeBetween: from.borderRadiusRangeBetween,
      borderRadiusRangeEnd: from.borderRadiusRangeEnd,
      borderRadiusRangeStart: from.borderRadiusRangeStart,
      contentWidth: from.contentWidth,
      daysHeight: from.daysHeight,
      monthsHeight: from.monthsHeight,
      selectedBorderWidth: from.selectedBorderWidth,
      spacing: from.spacing,
      width: from.width,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderRadiusRangeBetween,
      (theme) => theme.borderRadiusRangeEnd,
      (theme) => theme.borderRadiusRangeStart,
      (theme) => theme.contentWidth,
      (theme) => theme.daysHeight,
      (theme) => theme.monthsHeight,
      (theme) => theme.selectedBorderWidth,
      (theme) => theme.spacing,
      (theme) => theme.width,
    ],
  );
  check<ImpaktfullUiDatePickerTextStyleTheme>(
    'ImpaktfullUiDatePickerTextStyleTheme',
    (theme) => theme.components.datePicker.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      cell: from.cell,
      cellInActive: from.cellInActive,
      cellDisabled: from.cellDisabled,
      cellSelected: from.cellSelected,
      headerTitle: from.headerTitle,
      weekday: from.weekday,
    ),
    [
      (theme) => theme.cell,
      (theme) => theme.cellInActive,
      (theme) => theme.cellDisabled,
      (theme) => theme.cellSelected,
      (theme) => theme.headerTitle,
      (theme) => theme.weekday,
    ],
  );
  check<ImpaktfullUiDateTimePickerTheme>(
    'ImpaktfullUiDateTimePickerTheme',
    (theme) => theme.components.dateTimePicker,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiDateTimePickerAssetsTheme>(
    'ImpaktfullUiDateTimePickerAssetsTheme',
    (theme) => theme.components.dateTimePicker.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiDateTimePickerColorTheme>(
    'ImpaktfullUiDateTimePickerColorTheme',
    (theme) => theme.components.dateTimePicker.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiDateTimePickerDimensTheme>(
    'ImpaktfullUiDateTimePickerDimensTheme',
    (theme) => theme.components.dateTimePicker.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      contentWidth: from.contentWidth,
      spacing: from.spacing,
      width: from.width,
    ),
    [
      (theme) => theme.contentWidth,
      (theme) => theme.spacing,
      (theme) => theme.width,
    ],
  );
  check<ImpaktfullUiDateTimePickerTextStyleTheme>(
    'ImpaktfullUiDateTimePickerTextStyleTheme',
    (theme) => theme.components.dateTimePicker.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiDividerTheme>(
    'ImpaktfullUiDividerTheme',
    (theme) => theme.components.divider,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      colors: from.colors,
      dimens: from.dimens,
    ),
    [
      (theme) => theme.colors,
      (theme) => theme.dimens,
    ],
  );
  check<ImpaktfullUiDividerColorTheme>(
    'ImpaktfullUiDividerColorTheme',
    (theme) => theme.components.divider.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      color: from.color,
    ),
    [
      (theme) => theme.color,
    ],
  );
  check<ImpaktfullUiDividerDimensTheme>(
    'ImpaktfullUiDividerDimensTheme',
    (theme) => theme.components.divider.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      margin: from.margin,
      thickness: from.thickness,
    ),
    [
      (theme) => theme.margin,
      (theme) => theme.thickness,
    ],
  );
  check<ImpaktfullUiDropdownTheme>(
    'ImpaktfullUiDropdownTheme',
    (theme) => theme.components.dropdown,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      shadows: from.shadows,
      transition: from.transition,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.shadows,
      (theme) => theme.transition,
    ],
  );
  check<ImpaktfullUiDropdownColorTheme>(
    'ImpaktfullUiDropdownColorTheme',
    (theme) => theme.components.dropdown.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      menuBackground: from.menuBackground,
      menuBorder: from.menuBorder,
    ),
    [
      (theme) => theme.menuBackground,
      (theme) => theme.menuBorder,
    ],
  );
  check<ImpaktfullUiDropdownShadowsTheme>(
    'ImpaktfullUiDropdownShadowsTheme',
    (theme) => theme.components.dropdown.shadows,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      overlay: from.overlay,
    ),
    [
      (theme) => theme.overlay,
    ],
  );
  check<ImpaktfullUiDropdownDimensTheme>(
    'ImpaktfullUiDropdownDimensTheme',
    (theme) => theme.components.dropdown.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      minWidth: from.minWidth,
      overlayWidth: from.overlayWidth,
      padding: from.padding,
      spacing: from.spacing,
      windowMargin: from.windowMargin,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.minWidth,
      (theme) => theme.overlayWidth,
      (theme) => theme.padding,
      (theme) => theme.spacing,
      (theme) => theme.windowMargin,
    ],
  );
  check<ImpaktfullUiDropdownDurationsTheme>(
    'ImpaktfullUiDropdownDurationsTheme',
    (theme) => theme.components.dropdown.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      overlay: from.overlay,
      overlayReverse: from.overlayReverse,
    ),
    [
      (theme) => theme.overlay,
      (theme) => theme.overlayReverse,
    ],
  );
  check<ImpaktfullUiDropdownAssetsTheme>(
    'ImpaktfullUiDropdownAssetsTheme',
    (theme) => theme.components.dropdown.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      dropDown: from.dropDown,
      dropUp: from.dropUp,
    ),
    [
      (theme) => theme.dropDown,
      (theme) => theme.dropUp,
    ],
  );
  check<ImpaktfullUiFilePickerTheme>(
    'ImpaktfullUiFilePickerTheme',
    (theme) => theme.components.filePicker,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiFilePickerAssetsTheme>(
    'ImpaktfullUiFilePickerAssetsTheme',
    (theme) => theme.components.filePicker.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      delete: from.delete,
      file: from.file,
      upload: from.upload,
    ),
    [
      (theme) => theme.delete,
      (theme) => theme.file,
      (theme) => theme.upload,
    ],
  );
  check<ImpaktfullUiFilePickerColorTheme>(
    'ImpaktfullUiFilePickerColorTheme',
    (theme) => theme.components.filePicker.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
      borderDrop: from.borderDrop,
      borderError: from.borderError,
      icons: from.icons,
      progressIndicator: from.progressIndicator,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
      (theme) => theme.borderDrop,
      (theme) => theme.borderError,
      (theme) => theme.icons,
      (theme) => theme.progressIndicator,
    ],
  );
  check<ImpaktfullUiFilePickerDimensTheme>(
    'ImpaktfullUiFilePickerDimensTheme',
    (theme) => theme.components.filePicker.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      actionSpacing: from.actionSpacing,
      borderRadius: from.borderRadius,
      contentSpacing: from.contentSpacing,
      itemPadding: from.itemPadding,
      padding: from.padding,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.actionSpacing,
      (theme) => theme.borderRadius,
      (theme) => theme.contentSpacing,
      (theme) => theme.itemPadding,
      (theme) => theme.padding,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiFilePickerTextStyleTheme>(
    'ImpaktfullUiFilePickerTextStyleTheme',
    (theme) => theme.components.filePicker.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      subtitle: from.subtitle,
      title: from.title,
    ),
    [
      (theme) => theme.subtitle,
      (theme) => theme.title,
    ],
  );
  check<ImpaktfullUiFloatingActionButtonTheme>(
    'ImpaktfullUiFloatingActionButtonTheme',
    (theme) => theme.components.floatingActionButton,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiFloatingActionButtonAssetsTheme>(
    'ImpaktfullUiFloatingActionButtonAssetsTheme',
    (theme) => theme.components.floatingActionButton.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiFloatingActionButtonColorTheme>(
    'ImpaktfullUiFloatingActionButtonColorTheme',
    (theme) => theme.components.floatingActionButton.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      backgroundDisabled: from.backgroundDisabled,
      icon: from.icon,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.backgroundDisabled,
      (theme) => theme.icon,
    ],
  );
  check<ImpaktfullUiFloatingActionButtonDimensTheme>(
    'ImpaktfullUiFloatingActionButtonDimensTheme',
    (theme) => theme.components.floatingActionButton.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      iconSize: from.iconSize,
      padding: from.padding,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.iconSize,
      (theme) => theme.padding,
    ],
  );
  check<ImpaktfullUiFloatingActionButtonDurationsTheme>(
    'ImpaktfullUiFloatingActionButtonDurationsTheme',
    (theme) => theme.components.floatingActionButton.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      expand: from.expand,
    ),
    [
      (theme) => theme.expand,
    ],
  );
  check<ImpaktfullUiFloatingActionButtonTextStyleTheme>(
    'ImpaktfullUiFloatingActionButtonTextStyleTheme',
    (theme) => theme.components.floatingActionButton.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      label: from.label,
    ),
    [
      (theme) => theme.label,
    ],
  );
  check<ImpaktfullUiFluidPaddingTheme>(
    'ImpaktfullUiFluidPaddingTheme',
    (theme) => theme.components.fluidPadding,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiFluidPaddingAssetsTheme>(
    'ImpaktfullUiFluidPaddingAssetsTheme',
    (theme) => theme.components.fluidPadding.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiFluidPaddingColorTheme>(
    'ImpaktfullUiFluidPaddingColorTheme',
    (theme) => theme.components.fluidPadding.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiFluidPaddingDimensTheme>(
    'ImpaktfullUiFluidPaddingDimensTheme',
    (theme) => theme.components.fluidPadding.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      breakPoints: from.breakPoints,
    ),
    [
      (theme) => theme.breakPoints,
    ],
  );
  check<ImpaktfullUiFluidPaddingTextStyleTheme>(
    'ImpaktfullUiFluidPaddingTextStyleTheme',
    (theme) => theme.components.fluidPadding.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiGalleryTheme>(
    'ImpaktfullUiGalleryTheme',
    (theme) => theme.components.gallery,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiGalleryAssetsTheme>(
    'ImpaktfullUiGalleryAssetsTheme',
    (theme) => theme.components.gallery.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      arrowLeft: from.arrowLeft,
      arrowRight: from.arrowRight,
      close: from.close,
    ),
    [
      (theme) => theme.arrowLeft,
      (theme) => theme.arrowRight,
      (theme) => theme.close,
    ],
  );
  check<ImpaktfullUiGalleryColorTheme>(
    'ImpaktfullUiGalleryColorTheme',
    (theme) => theme.components.gallery.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      iconButtonBackground: from.iconButtonBackground,
      icons: from.icons,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.iconButtonBackground,
      (theme) => theme.icons,
    ],
  );
  check<ImpaktfullUiGalleryDimensTheme>(
    'ImpaktfullUiGalleryDimensTheme',
    (theme) => theme.components.gallery.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      fullScreenActionPadding: from.fullScreenActionPadding,
      fullScreenPadding: from.fullScreenPadding,
      itemBorderRadius: from.itemBorderRadius,
      padding: from.padding,
    ),
    [
      (theme) => theme.fullScreenActionPadding,
      (theme) => theme.fullScreenPadding,
      (theme) => theme.itemBorderRadius,
      (theme) => theme.padding,
    ],
  );
  check<ImpaktfullUiGalleryDurationsTheme>(
    'ImpaktfullUiGalleryDurationsTheme',
    (theme) => theme.components.gallery.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      pageTransition: from.pageTransition,
      zoom: from.zoom,
    ),
    [
      (theme) => theme.pageTransition,
      (theme) => theme.zoom,
    ],
  );
  check<ImpaktfullUiGalleryTextStyleTheme>(
    'ImpaktfullUiGalleryTextStyleTheme',
    (theme) => theme.components.gallery.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      itemDescription: from.itemDescription,
      itemTitle: from.itemTitle,
    ),
    [
      (theme) => theme.itemDescription,
      (theme) => theme.itemTitle,
    ],
  );
  check<ImpaktfullUiGridViewTheme>(
    'ImpaktfullUiGridViewTheme',
    (theme) => theme.components.gridView,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiGridViewAssetsTheme>(
    'ImpaktfullUiGridViewAssetsTheme',
    (theme) => theme.components.gridView.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiGridViewColorTheme>(
    'ImpaktfullUiGridViewColorTheme',
    (theme) => theme.components.gridView.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiGridViewDimensTheme>(
    'ImpaktfullUiGridViewDimensTheme',
    (theme) => theme.components.gridView.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      imageSize: from.imageSize,
    ),
    [
      (theme) => theme.imageSize,
    ],
  );
  check<ImpaktfullUiGridViewTextStyleTheme>(
    'ImpaktfullUiGridViewTextStyleTheme',
    (theme) => theme.components.gridView.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      title: from.title,
    ),
    [
      (theme) => theme.title,
    ],
  );
  check<ImpaktfullUiHorizontalTabTheme>(
    'ImpaktfullUiHorizontalTabTheme',
    (theme) => theme.components.horizontalTab,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiHorizontalTabColorTheme>(
    'ImpaktfullUiHorizontalTabColorTheme',
    (theme) => theme.components.horizontalTab.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      backgroundHoveredTab: from.backgroundHoveredTab,
      backgroundSelectedTab: from.backgroundSelectedTab,
      backgroundUnSelectedTab: from.backgroundUnSelectedTab,
      selectedMarker: from.selectedMarker,
    ),
    [
      (theme) => theme.backgroundHoveredTab,
      (theme) => theme.backgroundSelectedTab,
      (theme) => theme.backgroundUnSelectedTab,
      (theme) => theme.selectedMarker,
    ],
  );
  check<ImpaktfullUiHorizontalTabTextStyleTheme>(
    'ImpaktfullUiHorizontalTabTextStyleTheme',
    (theme) => theme.components.horizontalTab.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      hovered: from.hovered,
      selected: from.selected,
      unselected: from.unselected,
    ),
    [
      (theme) => theme.hovered,
      (theme) => theme.selected,
      (theme) => theme.unselected,
    ],
  );
  check<ImpaktfullUiHorizontalTabDimensTheme>(
    'ImpaktfullUiHorizontalTabDimensTheme',
    (theme) => theme.components.horizontalTab.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      badgeSpacing: from.badgeSpacing,
      borderRadius: from.borderRadius,
      padding: from.padding,
      selectedMarkerBorderRadius: from.selectedMarkerBorderRadius,
      selectedMarkerHeight: from.selectedMarkerHeight,
      selectedMarkerWidth: from.selectedMarkerWidth,
    ),
    [
      (theme) => theme.badgeSpacing,
      (theme) => theme.borderRadius,
      (theme) => theme.padding,
      (theme) => theme.selectedMarkerBorderRadius,
      (theme) => theme.selectedMarkerHeight,
      (theme) => theme.selectedMarkerWidth,
    ],
  );
  check<ImpaktfullUiHorizontalTabsTheme>(
    'ImpaktfullUiHorizontalTabsTheme',
    (theme) => theme.components.horizontalTabs,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      colors: from.colors,
      dimens: from.dimens,
    ),
    [
      (theme) => theme.colors,
      (theme) => theme.dimens,
    ],
  );
  check<ImpaktfullUiHorizontalTabsColorTheme>(
    'ImpaktfullUiHorizontalTabsColorTheme',
    (theme) => theme.components.horizontalTabs.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
    ),
    [
      (theme) => theme.background,
    ],
  );
  check<ImpaktfullUiHorizontalTabsDimensTheme>(
    'ImpaktfullUiHorizontalTabsDimensTheme',
    (theme) => theme.components.horizontalTabs.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      height: from.height,
      margin: from.margin,
      padding: from.padding,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.height,
      (theme) => theme.margin,
      (theme) => theme.padding,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiIconButtonTheme>(
    'ImpaktfullUiIconButtonTheme',
    (theme) => theme.components.iconButton,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
    ],
  );
  check<ImpaktfullUiIconButtonAssetsTheme>(
    'ImpaktfullUiIconButtonAssetsTheme',
    (theme) => theme.components.iconButton.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiIconButtonColorTheme>(
    'ImpaktfullUiIconButtonColorTheme',
    (theme) => theme.components.iconButton.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
      icon: from.icon,
      notificationBadge: from.notificationBadge,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
      (theme) => theme.icon,
      (theme) => theme.notificationBadge,
    ],
  );
  check<ImpaktfullUiIconButtonDimensTheme>(
    'ImpaktfullUiIconButtonDimensTheme',
    (theme) => theme.components.iconButton.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      disabledOpacity: from.disabledOpacity,
      iconSize: from.iconSize,
      notificationBadgeSize: from.notificationBadgeSize,
      padding: from.padding,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.disabledOpacity,
      (theme) => theme.iconSize,
      (theme) => theme.notificationBadgeSize,
      (theme) => theme.padding,
    ],
  );
  check<ImpaktfullUiImageCropTheme>(
    'ImpaktfullUiImageCropTheme',
    (theme) => theme.components.imageCrop,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiImageCropAssetsTheme>(
    'ImpaktfullUiImageCropAssetsTheme',
    (theme) => theme.components.imageCrop.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      delete: from.delete,
    ),
    [
      (theme) => theme.delete,
    ],
  );
  check<ImpaktfullUiImageCropColorTheme>(
    'ImpaktfullUiImageCropColorTheme',
    (theme) => theme.components.imageCrop.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      deleteIcon: from.deleteIcon,
    ),
    [
      (theme) => theme.deleteIcon,
    ],
  );
  check<ImpaktfullUiImageCropDimensTheme>(
    'ImpaktfullUiImageCropDimensTheme',
    (theme) => theme.components.imageCrop.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      actionPadding: from.actionPadding,
      previewSpacing: from.previewSpacing,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.actionPadding,
      (theme) => theme.previewSpacing,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiImageCropDurationsTheme>(
    'ImpaktfullUiImageCropDurationsTheme',
    (theme) => theme.components.imageCrop.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      cropDebounce: from.cropDebounce,
    ),
    [
      (theme) => theme.cropDebounce,
    ],
  );
  check<ImpaktfullUiImageCropTextStyleTheme>(
    'ImpaktfullUiImageCropTextStyleTheme',
    (theme) => theme.components.imageCrop.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiInputFieldTheme>(
    'ImpaktfullUiInputFieldTheme',
    (theme) => theme.components.inputField,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiInputFieldAssetsTheme>(
    'ImpaktfullUiInputFieldAssetsTheme',
    (theme) => theme.components.inputField.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      passwordHide: from.passwordHide,
      passwordShow: from.passwordShow,
    ),
    [
      (theme) => theme.passwordHide,
      (theme) => theme.passwordShow,
    ],
  );
  check<ImpaktfullUiInputFieldColorTheme>(
    'ImpaktfullUiInputFieldColorTheme',
    (theme) => theme.components.inputField.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
      borderError: from.borderError,
      borderFocused: from.borderFocused,
      borderHover: from.borderHover,
      cursor: from.cursor,
      focusRing: from.focusRing,
      selection: from.selection,
      selectionHandle: from.selectionHandle,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
      (theme) => theme.borderError,
      (theme) => theme.borderFocused,
      (theme) => theme.borderHover,
      (theme) => theme.cursor,
      (theme) => theme.focusRing,
      (theme) => theme.selection,
      (theme) => theme.selectionHandle,
    ],
  );
  check<ImpaktfullUiInputFieldDimensTheme>(
    'ImpaktfullUiInputFieldDimensTheme',
    (theme) => theme.components.inputField.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      actionMinHeight: from.actionMinHeight,
      actionPadding: from.actionPadding,
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      contentPadding: from.contentPadding,
      focusRingWidth: from.focusRingWidth,
      iconSize: from.iconSize,
      labelMargin: from.labelMargin,
      labelSpacing: from.labelSpacing,
      minHeight: from.minHeight,
      multilineMinHeight: from.multilineMinHeight,
      padding: from.padding,
      paddingWithActions: from.paddingWithActions,
      readOnlyContentPadding: from.readOnlyContentPadding,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.actionMinHeight,
      (theme) => theme.actionPadding,
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.contentPadding,
      (theme) => theme.focusRingWidth,
      (theme) => theme.iconSize,
      (theme) => theme.labelMargin,
      (theme) => theme.labelSpacing,
      (theme) => theme.minHeight,
      (theme) => theme.multilineMinHeight,
      (theme) => theme.padding,
      (theme) => theme.paddingWithActions,
      (theme) => theme.readOnlyContentPadding,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiInputFieldTextStyleTheme>(
    'ImpaktfullUiInputFieldTextStyleTheme',
    (theme) => theme.components.inputField.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      label: from.label,
      text: from.text,
      placeholder: from.placeholder,
      hint: from.hint,
      error: from.error,
      action: from.action,
    ),
    [
      (theme) => theme.label,
      (theme) => theme.text,
      (theme) => theme.placeholder,
      (theme) => theme.hint,
      (theme) => theme.error,
      (theme) => theme.action,
    ],
  );
  check<ImpaktfullUiIntroductionTheme>(
    'ImpaktfullUiIntroductionTheme',
    (theme) => theme.components.introduction,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiIntroductionAssetsTheme>(
    'ImpaktfullUiIntroductionAssetsTheme',
    (theme) => theme.components.introduction.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiIntroductionColorTheme>(
    'ImpaktfullUiIntroductionColorTheme',
    (theme) => theme.components.introduction.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      asset: from.asset,
    ),
    [
      (theme) => theme.asset,
    ],
  );
  check<ImpaktfullUiIntroductionDimensTheme>(
    'ImpaktfullUiIntroductionDimensTheme',
    (theme) => theme.components.introduction.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      pagePadding: from.pagePadding,
      actionsPadding: from.actionsPadding,
      assetSize: from.assetSize,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.pagePadding,
      (theme) => theme.actionsPadding,
      (theme) => theme.assetSize,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiIntroductionTextStyleTheme>(
    'ImpaktfullUiIntroductionTextStyleTheme',
    (theme) => theme.components.introduction.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      title: from.title,
      subtitle: from.subtitle,
    ),
    [
      (theme) => theme.title,
      (theme) => theme.subtitle,
    ],
  );
  check<ImpaktfullUiKbdTheme>(
    'ImpaktfullUiKbdTheme',
    (theme) => theme.components.kbd,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiKbdAssetsTheme>(
    'ImpaktfullUiKbdAssetsTheme',
    (theme) => theme.components.kbd.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiKbdColorTheme>(
    'ImpaktfullUiKbdColorTheme',
    (theme) => theme.components.kbd.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
      text: from.text,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
      (theme) => theme.text,
    ],
  );
  check<ImpaktfullUiKbdDimensTheme>(
    'ImpaktfullUiKbdDimensTheme',
    (theme) => theme.components.kbd.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      minHeight: from.minHeight,
      minWidth: from.minWidth,
      padding: from.padding,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.minHeight,
      (theme) => theme.minWidth,
      (theme) => theme.padding,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiKbdTextStyleTheme>(
    'ImpaktfullUiKbdTextStyleTheme',
    (theme) => theme.components.kbd.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      key: from.key,
    ),
    [
      (theme) => theme.key,
    ],
  );
  check<ImpaktfullUiLineChartTheme>(
    'ImpaktfullUiLineChartTheme',
    (theme) => theme.components.lineChart,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiLineChartAssetsTheme>(
    'ImpaktfullUiLineChartAssetsTheme',
    (theme) => theme.components.lineChart.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiLineChartColorTheme>(
    'ImpaktfullUiLineChartColorTheme',
    (theme) => theme.components.lineChart.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      backgroundColor: from.backgroundColor,
      lineColor: from.lineColor,
    ),
    [
      (theme) => theme.backgroundColor,
      (theme) => theme.lineColor,
    ],
  );
  check<ImpaktfullUiLineChartDimensTheme>(
    'ImpaktfullUiLineChartDimensTheme',
    (theme) => theme.components.lineChart.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      strokeWidth: from.strokeWidth,
    ),
    [
      (theme) => theme.strokeWidth,
    ],
  );
  check<ImpaktfullUiLineChartTextStyleTheme>(
    'ImpaktfullUiLineChartTextStyleTheme',
    (theme) => theme.components.lineChart.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiListItemTheme>(
    'ImpaktfullUiListItemTheme',
    (theme) => theme.components.listItem,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiListItemAssetsTheme>(
    'ImpaktfullUiListItemAssetsTheme',
    (theme) => theme.components.listItem.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      chevronRight: from.chevronRight,
    ),
    [
      (theme) => theme.chevronRight,
    ],
  );
  check<ImpaktfullUiListItemColorTheme>(
    'ImpaktfullUiListItemColorTheme',
    (theme) => theme.components.listItem.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      danger: from.danger,
      icons: from.icons,
    ),
    [
      (theme) => theme.danger,
      (theme) => theme.icons,
    ],
  );
  check<ImpaktfullUiListItemDimensTheme>(
    'ImpaktfullUiListItemDimensTheme',
    (theme) => theme.components.listItem.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      leadingSize: from.leadingSize,
      trailingSize: from.trailingSize,
    ),
    [
      (theme) => theme.leadingSize,
      (theme) => theme.trailingSize,
    ],
  );
  check<ImpaktfullUiListItemTextStyleTheme>(
    'ImpaktfullUiListItemTextStyleTheme',
    (theme) => theme.components.listItem.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiListViewTheme>(
    'ImpaktfullUiListViewTheme',
    (theme) => theme.components.listView,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiListViewTextStyleTheme>(
    'ImpaktfullUiListViewTextStyleTheme',
    (theme) => theme.components.listView.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      title: from.title,
    ),
    [
      (theme) => theme.title,
    ],
  );
  check<ImpaktfullUiListViewDimensTheme>(
    'ImpaktfullUiListViewDimensTheme',
    (theme) => theme.components.listView.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      imageSize: from.imageSize,
      padding: from.padding,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.imageSize,
      (theme) => theme.padding,
    ],
  );
  check<ImpaktfullUiLoadingErrorDataTheme>(
    'ImpaktfullUiLoadingErrorDataTheme',
    (theme) => theme.components.loadingErrorData,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiLoadingErrorDataAssetsTheme>(
    'ImpaktfullUiLoadingErrorDataAssetsTheme',
    (theme) => theme.components.loadingErrorData.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiLoadingErrorDataColorTheme>(
    'ImpaktfullUiLoadingErrorDataColorTheme',
    (theme) => theme.components.loadingErrorData.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiLoadingErrorDataDimensTheme>(
    'ImpaktfullUiLoadingErrorDataDimensTheme',
    (theme) => theme.components.loadingErrorData.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiLoadingErrorDataTextStyleTheme>(
    'ImpaktfullUiLoadingErrorDataTextStyleTheme',
    (theme) => theme.components.loadingErrorData.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      errorMessage: from.errorMessage,
      errorTitle: from.errorTitle,
      noDataMessage: from.noDataMessage,
      noDataTitle: from.noDataTitle,
    ),
    [
      (theme) => theme.errorMessage,
      (theme) => theme.errorTitle,
      (theme) => theme.noDataMessage,
      (theme) => theme.noDataTitle,
    ],
  );
  check<ImpaktfullUiLoadingIndicatorTheme>(
    'ImpaktfullUiLoadingIndicatorTheme',
    (theme) => theme.components.loadingIndicator,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
    ],
  );
  check<ImpaktfullUiLoadingIndicatorColorTheme>(
    'ImpaktfullUiLoadingIndicatorColorTheme',
    (theme) => theme.components.loadingIndicator.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      color: from.color,
    ),
    [
      (theme) => theme.color,
    ],
  );
  check<ImpaktfullUiLoadingIndicatorDimensTheme>(
    'ImpaktfullUiLoadingIndicatorDimensTheme',
    (theme) => theme.components.loadingIndicator.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      size: from.size,
      strokeWidth: from.strokeWidth,
    ),
    [
      (theme) => theme.size,
      (theme) => theme.strokeWidth,
    ],
  );
  check<ImpaktfullUiLoadingIndicatorAssetsTheme>(
    'ImpaktfullUiLoadingIndicatorAssetsTheme',
    (theme) => theme.components.loadingIndicator.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      lottie: from.lottie,
    ),
    [
      (theme) => theme.lottie,
    ],
  );
  check<ImpaktfullUiMarkdownTheme>(
    'ImpaktfullUiMarkdownTheme',
    (theme) => theme.components.markdown,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiMarkdownAssetsTheme>(
    'ImpaktfullUiMarkdownAssetsTheme',
    (theme) => theme.components.markdown.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      unorderedListBullet: from.unorderedListBullet,
    ),
    [
      (theme) => theme.unorderedListBullet,
    ],
  );
  check<ImpaktfullUiMarkdownColorTheme>(
    'ImpaktfullUiMarkdownColorTheme',
    (theme) => theme.components.markdown.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      code: from.code,
      error: from.error,
    ),
    [
      (theme) => theme.code,
      (theme) => theme.error,
    ],
  );
  check<ImpaktfullUiMarkdownDimensTheme>(
    'ImpaktfullUiMarkdownDimensTheme',
    (theme) => theme.components.markdown.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      code: from.code,
      codePadding: from.codePadding,
    ),
    [
      (theme) => theme.code,
      (theme) => theme.codePadding,
    ],
  );
  check<ImpaktfullUiMarkdownTextStyleTheme>(
    'ImpaktfullUiMarkdownTextStyleTheme',
    (theme) => theme.components.markdown.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      alt: from.alt,
      code: from.code,
      error: from.error,
      h1: from.h1,
      h2: from.h2,
      h3: from.h3,
      h4: from.h4,
      h5: from.h5,
      h6: from.h6,
      link: from.link,
      orderedList: from.orderedList,
      paragraph: from.paragraph,
      unorderedList: from.unorderedList,
    ),
    [
      (theme) => theme.alt,
      (theme) => theme.code,
      (theme) => theme.error,
      (theme) => theme.h1,
      (theme) => theme.h2,
      (theme) => theme.h3,
      (theme) => theme.h4,
      (theme) => theme.h5,
      (theme) => theme.h6,
      (theme) => theme.link,
      (theme) => theme.orderedList,
      (theme) => theme.paragraph,
      (theme) => theme.unorderedList,
    ],
  );
  check<ImpaktfullUiMenuTheme>(
    'ImpaktfullUiMenuTheme',
    (theme) => theme.components.menu,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      shadows: from.shadows,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.shadows,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiMenuColorTheme>(
    'ImpaktfullUiMenuColorTheme',
    (theme) => theme.components.menu.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
      divider: from.divider,
      icon: from.icon,
      iconDestructive: from.iconDestructive,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
      (theme) => theme.divider,
      (theme) => theme.icon,
      (theme) => theme.iconDestructive,
    ],
  );
  check<ImpaktfullUiMenuDimensTheme>(
    'ImpaktfullUiMenuDimensTheme',
    (theme) => theme.components.menu.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      disabledOpacity: from.disabledOpacity,
      dividerMargin: from.dividerMargin,
      dividerThickness: from.dividerThickness,
      itemBorderRadius: from.itemBorderRadius,
      itemPadding: from.itemPadding,
      itemSpacing: from.itemSpacing,
      leadingSize: from.leadingSize,
      maxWidth: from.maxWidth,
      minWidth: from.minWidth,
      padding: from.padding,
      shortcutSpacing: from.shortcutSpacing,
      spacing: from.spacing,
      windowMargin: from.windowMargin,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.disabledOpacity,
      (theme) => theme.dividerMargin,
      (theme) => theme.dividerThickness,
      (theme) => theme.itemBorderRadius,
      (theme) => theme.itemPadding,
      (theme) => theme.itemSpacing,
      (theme) => theme.leadingSize,
      (theme) => theme.maxWidth,
      (theme) => theme.minWidth,
      (theme) => theme.padding,
      (theme) => theme.shortcutSpacing,
      (theme) => theme.spacing,
      (theme) => theme.windowMargin,
    ],
  );
  check<ImpaktfullUiMenuDurationsTheme>(
    'ImpaktfullUiMenuDurationsTheme',
    (theme) => theme.components.menu.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      overlay: from.overlay,
    ),
    [
      (theme) => theme.overlay,
    ],
  );
  check<ImpaktfullUiMenuShadowsTheme>(
    'ImpaktfullUiMenuShadowsTheme',
    (theme) => theme.components.menu.shadows,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      menu: from.menu,
    ),
    [
      (theme) => theme.menu,
    ],
  );
  check<ImpaktfullUiMenuTextStyleTheme>(
    'ImpaktfullUiMenuTextStyleTheme',
    (theme) => theme.components.menu.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      shortcut: from.shortcut,
      title: from.title,
      titleDestructive: from.titleDestructive,
    ),
    [
      (theme) => theme.shortcut,
      (theme) => theme.title,
      (theme) => theme.titleDestructive,
    ],
  );
  check<ImpaktfullUiMetricTheme>(
    'ImpaktfullUiMetricTheme',
    (theme) => theme.components.metric,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiMetricAssetsTheme>(
    'ImpaktfullUiMetricAssetsTheme',
    (theme) => theme.components.metric.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      more: from.more,
    ),
    [
      (theme) => theme.more,
    ],
  );
  check<ImpaktfullUiMetricColorTheme>(
    'ImpaktfullUiMetricColorTheme',
    (theme) => theme.components.metric.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiMetricDimensTheme>(
    'ImpaktfullUiMetricDimensTheme',
    (theme) => theme.components.metric.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      contentSpacing: from.contentSpacing,
      padding: from.padding,
      spacing: from.spacing,
      trendIconSize: from.trendIconSize,
      trendSpacing: from.trendSpacing,
      valueSpacing: from.valueSpacing,
    ),
    [
      (theme) => theme.contentSpacing,
      (theme) => theme.padding,
      (theme) => theme.spacing,
      (theme) => theme.trendIconSize,
      (theme) => theme.trendSpacing,
      (theme) => theme.valueSpacing,
    ],
  );
  check<ImpaktfullUiMetricTextStyleTheme>(
    'ImpaktfullUiMetricTextStyleTheme',
    (theme) => theme.components.metric.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      title: from.title,
      value: from.value,
      value2Branded: from.value2Branded,
      value2Custom: from.value2Custom,
      value2Decline: from.value2Decline,
      value2Growth: from.value2Growth,
      value2Neutral: from.value2Neutral,
    ),
    [
      (theme) => theme.title,
      (theme) => theme.value,
      (theme) => theme.value2Branded,
      (theme) => theme.value2Custom,
      (theme) => theme.value2Decline,
      (theme) => theme.value2Growth,
      (theme) => theme.value2Neutral,
    ],
  );
  check<ImpaktfullUiModalTheme>(
    'ImpaktfullUiModalTheme',
    (theme) => theme.components.modal,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
      transition: from.transition,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
      (theme) => theme.transition,
    ],
  );
  check<ImpaktfullUiModalColorTheme>(
    'ImpaktfullUiModalColorTheme',
    (theme) => theme.components.modal.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      barrier: from.barrier,
      closeIcon: from.closeIcon,
      leadingHeaderIcon: from.leadingHeaderIcon,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.barrier,
      (theme) => theme.closeIcon,
      (theme) => theme.leadingHeaderIcon,
    ],
  );
  check<ImpaktfullUiModalTextStyleTheme>(
    'ImpaktfullUiModalTextStyleTheme',
    (theme) => theme.components.modal.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      content: from.content,
      subtitle: from.subtitle,
      title: from.title,
    ),
    [
      (theme) => theme.content,
      (theme) => theme.subtitle,
      (theme) => theme.title,
    ],
  );
  check<ImpaktfullUiModalDimensTheme>(
    'ImpaktfullUiModalDimensTheme',
    (theme) => theme.components.modal.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      barrierBlurSigma: from.barrierBlurSigma,
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      closeIconButtonPadding: from.closeIconButtonPadding,
      closeIconButtonSize: from.closeIconButtonSize,
      contentPadding: from.contentPadding,
      leadingIconPadding: from.leadingIconPadding,
      padding: from.padding,
      spacing: from.spacing,
      titleSpacing: from.titleSpacing,
    ),
    [
      (theme) => theme.barrierBlurSigma,
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.closeIconButtonPadding,
      (theme) => theme.closeIconButtonSize,
      (theme) => theme.contentPadding,
      (theme) => theme.leadingIconPadding,
      (theme) => theme.padding,
      (theme) => theme.spacing,
      (theme) => theme.titleSpacing,
    ],
  );
  check<ImpaktfullUiModalDurationsTheme>(
    'ImpaktfullUiModalDurationsTheme',
    (theme) => theme.components.modal.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      transition: from.transition,
      transitionReverse: from.transitionReverse,
    ),
    [
      (theme) => theme.transition,
      (theme) => theme.transitionReverse,
    ],
  );
  check<ImpaktfullUiModalAssetsTheme>(
    'ImpaktfullUiModalAssetsTheme',
    (theme) => theme.components.modal.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      close: from.close,
    ),
    [
      (theme) => theme.close,
    ],
  );
  check<ImpaktfullUiNavBarTheme>(
    'ImpaktfullUiNavBarTheme',
    (theme) => theme.components.navBar,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      shadows: from.shadows,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.shadows,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiNavBarAssetsTheme>(
    'ImpaktfullUiNavBarAssetsTheme',
    (theme) => theme.components.navBar.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      back: from.back,
      close: from.close,
      drawerMenu: from.drawerMenu,
    ),
    [
      (theme) => theme.back,
      (theme) => theme.close,
      (theme) => theme.drawerMenu,
    ],
  );
  check<ImpaktfullUiNavBarColorTheme>(
    'ImpaktfullUiNavBarColorTheme',
    (theme) => theme.components.navBar.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
      icons: from.icons,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
      (theme) => theme.icons,
    ],
  );
  check<ImpaktfullUiNavBarDimensTheme>(
    'ImpaktfullUiNavBarDimensTheme',
    (theme) => theme.components.navBar.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      actionSize: from.actionSize,
      borderWidth: from.borderWidth,
      minHeight: from.minHeight,
      sidePadding: from.sidePadding,
      sidePaddingWithActions: from.sidePaddingWithActions,
      spacing: from.spacing,
      verticalPadding: from.verticalPadding,
    ),
    [
      (theme) => theme.actionSize,
      (theme) => theme.borderWidth,
      (theme) => theme.minHeight,
      (theme) => theme.sidePadding,
      (theme) => theme.sidePaddingWithActions,
      (theme) => theme.spacing,
      (theme) => theme.verticalPadding,
    ],
  );
  check<ImpaktfullUiNavBarShadowsTheme>(
    'ImpaktfullUiNavBarShadowsTheme',
    (theme) => theme.components.navBar.shadows,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      shadow: from.shadow,
    ),
    [
      (theme) => theme.shadow,
    ],
  );
  check<ImpaktfullUiNavBarTextStyleTheme>(
    'ImpaktfullUiNavBarTextStyleTheme',
    (theme) => theme.components.navBar.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      subtitle: from.subtitle,
      title: from.title,
    ),
    [
      (theme) => theme.subtitle,
      (theme) => theme.title,
    ],
  );
  check<ImpaktfullUiNetworkImageTheme>(
    'ImpaktfullUiNetworkImageTheme',
    (theme) => theme.components.networkImage,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiNetworkImageAssetsTheme>(
    'ImpaktfullUiNetworkImageAssetsTheme',
    (theme) => theme.components.networkImage.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiNetworkImageColorTheme>(
    'ImpaktfullUiNetworkImageColorTheme',
    (theme) => theme.components.networkImage.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiNetworkImageDimensTheme>(
    'ImpaktfullUiNetworkImageDimensTheme',
    (theme) => theme.components.networkImage.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiNetworkImageTextStyleTheme>(
    'ImpaktfullUiNetworkImageTextStyleTheme',
    (theme) => theme.components.networkImage.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiNotificationTheme>(
    'ImpaktfullUiNotificationTheme',
    (theme) => theme.components.notification,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      shadows: from.shadows,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.shadows,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiNotificationAssetsTheme>(
    'ImpaktfullUiNotificationAssetsTheme',
    (theme) => theme.components.notification.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      branded: from.branded,
      chevronRight: from.chevronRight,
      close: from.close,
      error: from.error,
      info: from.info,
      success: from.success,
      warning: from.warning,
    ),
    [
      (theme) => theme.branded,
      (theme) => theme.chevronRight,
      (theme) => theme.close,
      (theme) => theme.error,
      (theme) => theme.info,
      (theme) => theme.success,
      (theme) => theme.warning,
    ],
  );
  check<ImpaktfullUiNotificationColorTheme>(
    'ImpaktfullUiNotificationColorTheme',
    (theme) => theme.components.notification.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
      branded: from.branded,
      brandedBackground: from.brandedBackground,
      brandedText: from.brandedText,
      error: from.error,
      errorBackground: from.errorBackground,
      errorText: from.errorText,
      info: from.info,
      infoBackground: from.infoBackground,
      infoText: from.infoText,
      matchBorderWithType: from.matchBorderWithType,
      shadow: from.shadow,
      success: from.success,
      successBackground: from.successBackground,
      successText: from.successText,
      warning: from.warning,
      warningBackground: from.warningBackground,
      warningText: from.warningText,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
      (theme) => theme.branded,
      (theme) => theme.brandedBackground,
      (theme) => theme.brandedText,
      (theme) => theme.error,
      (theme) => theme.errorBackground,
      (theme) => theme.errorText,
      (theme) => theme.info,
      (theme) => theme.infoBackground,
      (theme) => theme.infoText,
      (theme) => theme.matchBorderWithType,
      (theme) => theme.shadow,
      (theme) => theme.success,
      (theme) => theme.successBackground,
      (theme) => theme.successText,
      (theme) => theme.warning,
      (theme) => theme.warningBackground,
      (theme) => theme.warningText,
    ],
  );
  check<ImpaktfullUiNotificationDimensTheme>(
    'ImpaktfullUiNotificationDimensTheme',
    (theme) => theme.components.notification.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      actionSpacing: from.actionSpacing,
      alignment: from.alignment,
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      closeIconSize: from.closeIconSize,
      closePadding: from.closePadding,
      contentPadding: from.contentPadding,
      iconSize: from.iconSize,
      leadingPadding: from.leadingPadding,
      spacing: from.spacing,
      titleSpacing: from.titleSpacing,
    ),
    [
      (theme) => theme.actionSpacing,
      (theme) => theme.alignment,
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.closeIconSize,
      (theme) => theme.closePadding,
      (theme) => theme.contentPadding,
      (theme) => theme.iconSize,
      (theme) => theme.leadingPadding,
      (theme) => theme.spacing,
      (theme) => theme.titleSpacing,
    ],
  );
  check<ImpaktfullUiNotificationShadowsTheme>(
    'ImpaktfullUiNotificationShadowsTheme',
    (theme) => theme.components.notification.shadows,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      card: from.card,
    ),
    [
      (theme) => theme.card,
    ],
  );
  check<ImpaktfullUiNotificationTextStyleTheme>(
    'ImpaktfullUiNotificationTextStyleTheme',
    (theme) => theme.components.notification.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      subtitle: from.subtitle,
      title: from.title,
    ),
    [
      (theme) => theme.subtitle,
      (theme) => theme.title,
    ],
  );
  check<ImpaktfullUiNotificationBadgeTheme>(
    'ImpaktfullUiNotificationBadgeTheme',
    (theme) => theme.components.notificationBadge,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiNotificationBadgeAssetsTheme>(
    'ImpaktfullUiNotificationBadgeAssetsTheme',
    (theme) => theme.components.notificationBadge.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiNotificationBadgeColorTheme>(
    'ImpaktfullUiNotificationBadgeColorTheme',
    (theme) => theme.components.notificationBadge.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
    ],
  );
  check<ImpaktfullUiNotificationBadgeDimensTheme>(
    'ImpaktfullUiNotificationBadgeDimensTheme',
    (theme) => theme.components.notificationBadge.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      textPadding: from.textPadding,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.textPadding,
    ],
  );
  check<ImpaktfullUiNotificationBadgeDurationsTheme>(
    'ImpaktfullUiNotificationBadgeDurationsTheme',
    (theme) => theme.components.notificationBadge.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      opacity: from.opacity,
    ),
    [
      (theme) => theme.opacity,
    ],
  );
  check<ImpaktfullUiNotificationBadgeTextStyleTheme>(
    'ImpaktfullUiNotificationBadgeTextStyleTheme',
    (theme) => theme.components.notificationBadge.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      text: from.text,
    ),
    [
      (theme) => theme.text,
    ],
  );
  check<ImpaktfullUiNumberInputTheme>(
    'ImpaktfullUiNumberInputTheme',
    (theme) => theme.components.numberInput,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiNumberInputAssetsTheme>(
    'ImpaktfullUiNumberInputAssetsTheme',
    (theme) => theme.components.numberInput.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      minus: from.minus,
      plus: from.plus,
    ),
    [
      (theme) => theme.minus,
      (theme) => theme.plus,
    ],
  );
  check<ImpaktfullUiNumberInputColorTheme>(
    'ImpaktfullUiNumberInputColorTheme',
    (theme) => theme.components.numberInput.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiNumberInputDimensTheme>(
    'ImpaktfullUiNumberInputDimensTheme',
    (theme) => theme.components.numberInput.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      buttonSpacing: from.buttonSpacing,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.buttonSpacing,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiNumberInputTextStyleTheme>(
    'ImpaktfullUiNumberInputTextStyleTheme',
    (theme) => theme.components.numberInput.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiOptionSelectorTheme>(
    'ImpaktfullUiOptionSelectorTheme',
    (theme) => theme.components.optionSelector,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiOptionSelectorAssetsTheme>(
    'ImpaktfullUiOptionSelectorAssetsTheme',
    (theme) => theme.components.optionSelector.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiOptionSelectorColorTheme>(
    'ImpaktfullUiOptionSelectorColorTheme',
    (theme) => theme.components.optionSelector.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiOptionSelectorDimensTheme>(
    'ImpaktfullUiOptionSelectorDimensTheme',
    (theme) => theme.components.optionSelector.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      maxHeight: from.maxHeight,
    ),
    [
      (theme) => theme.maxHeight,
    ],
  );
  check<ImpaktfullUiOptionSelectorTextStyleTheme>(
    'ImpaktfullUiOptionSelectorTextStyleTheme',
    (theme) => theme.components.optionSelector.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiPaginationTheme>(
    'ImpaktfullUiPaginationTheme',
    (theme) => theme.components.pagination,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiPaginationAssetsTheme>(
    'ImpaktfullUiPaginationAssetsTheme',
    (theme) => theme.components.pagination.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      arrowLeft: from.arrowLeft,
      arrowRight: from.arrowRight,
    ),
    [
      (theme) => theme.arrowLeft,
      (theme) => theme.arrowRight,
    ],
  );
  check<ImpaktfullUiPaginationColorTheme>(
    'ImpaktfullUiPaginationColorTheme',
    (theme) => theme.components.pagination.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiPaginationDimensTheme>(
    'ImpaktfullUiPaginationDimensTheme',
    (theme) => theme.components.pagination.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      spacing: from.spacing,
    ),
    [
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiPaginationTextStyleTheme>(
    'ImpaktfullUiPaginationTextStyleTheme',
    (theme) => theme.components.pagination.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      text: from.text,
    ),
    [
      (theme) => theme.text,
    ],
  );
  check<ImpaktfullUiPasswordStrengthIndicatorTheme>(
    'ImpaktfullUiPasswordStrengthIndicatorTheme',
    (theme) => theme.components.passwordStrengthIndicator,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiPasswordStrengthIndicatorAssetsTheme>(
    'ImpaktfullUiPasswordStrengthIndicatorAssetsTheme',
    (theme) => theme.components.passwordStrengthIndicator.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      leadingRequirement: from.leadingRequirement,
      leadingRequirementIsMet: from.leadingRequirementIsMet,
    ),
    [
      (theme) => theme.leadingRequirement,
      (theme) => theme.leadingRequirementIsMet,
    ],
  );
  check<ImpaktfullUiPasswordStrengthIndicatorColorTheme>(
    'ImpaktfullUiPasswordStrengthIndicatorColorTheme',
    (theme) => theme.components.passwordStrengthIndicator.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      requirementAsset: from.requirementAsset,
      requirementAssetIsMet: from.requirementAssetIsMet,
      strengthIndicatorBackground: from.strengthIndicatorBackground,
      strengthIndicators: from.strengthIndicators,
    ),
    [
      (theme) => theme.requirementAsset,
      (theme) => theme.requirementAssetIsMet,
      (theme) => theme.strengthIndicatorBackground,
      (theme) => theme.strengthIndicators,
    ],
  );
  check<ImpaktfullUiPasswordStrengthIndicatorDimensTheme>(
    'ImpaktfullUiPasswordStrengthIndicatorDimensTheme',
    (theme) => theme.components.passwordStrengthIndicator.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      barHeight: from.barHeight,
      iconSize: from.iconSize,
      requirementSpacing: from.requirementSpacing,
      ruleSpacing: from.ruleSpacing,
      sectionSpacing: from.sectionSpacing,
      spacing: from.spacing,
      strengthIndicatorBorderRadius: from.strengthIndicatorBorderRadius,
    ),
    [
      (theme) => theme.barHeight,
      (theme) => theme.iconSize,
      (theme) => theme.requirementSpacing,
      (theme) => theme.ruleSpacing,
      (theme) => theme.sectionSpacing,
      (theme) => theme.spacing,
      (theme) => theme.strengthIndicatorBorderRadius,
    ],
  );
  check<ImpaktfullUiPasswordStrengthIndicatorDurationsTheme>(
    'ImpaktfullUiPasswordStrengthIndicatorDurationsTheme',
    (theme) => theme.components.passwordStrengthIndicator.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      colorChangeDuration: from.colorChangeDuration,
    ),
    [
      (theme) => theme.colorChangeDuration,
    ],
  );
  check<ImpaktfullUiPasswordStrengthIndicatorTextStyleTheme>(
    'ImpaktfullUiPasswordStrengthIndicatorTextStyleTheme',
    (theme) => theme.components.passwordStrengthIndicator.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      requirement: from.requirement,
      requirementIsMet: from.requirementIsMet,
    ),
    [
      (theme) => theme.requirement,
      (theme) => theme.requirementIsMet,
    ],
  );
  check<ImpaktfullUiPieChartTheme>(
    'ImpaktfullUiPieChartTheme',
    (theme) => theme.components.pieChart,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      shadows: from.shadows,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.shadows,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiPieChartAssetsTheme>(
    'ImpaktfullUiPieChartAssetsTheme',
    (theme) => theme.components.pieChart.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiPieChartColorTheme>(
    'ImpaktfullUiPieChartColorTheme',
    (theme) => theme.components.pieChart.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      emptyTrack: from.emptyTrack,
      series: from.series,
      tooltipBackground: from.tooltipBackground,
      tooltipBorder: from.tooltipBorder,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.emptyTrack,
      (theme) => theme.series,
      (theme) => theme.tooltipBackground,
      (theme) => theme.tooltipBorder,
    ],
  );
  check<ImpaktfullUiPieChartDimensTheme>(
    'ImpaktfullUiPieChartDimensTheme',
    (theme) => theme.components.pieChart.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      fadedOpacity: from.fadedOpacity,
      highlightOffset: from.highlightOffset,
      holeRatio: from.holeRatio,
      legendDotSize: from.legendDotSize,
      legendDotSpacing: from.legendDotSpacing,
      legendItemSpacing: from.legendItemSpacing,
      legendSpacing: from.legendSpacing,
      segmentSpacing: from.segmentSpacing,
      size: from.size,
      tooltipBorderRadius: from.tooltipBorderRadius,
      tooltipDotSize: from.tooltipDotSize,
      tooltipPadding: from.tooltipPadding,
      tooltipSpacing: from.tooltipSpacing,
    ),
    [
      (theme) => theme.fadedOpacity,
      (theme) => theme.highlightOffset,
      (theme) => theme.holeRatio,
      (theme) => theme.legendDotSize,
      (theme) => theme.legendDotSpacing,
      (theme) => theme.legendItemSpacing,
      (theme) => theme.legendSpacing,
      (theme) => theme.segmentSpacing,
      (theme) => theme.size,
      (theme) => theme.tooltipBorderRadius,
      (theme) => theme.tooltipDotSize,
      (theme) => theme.tooltipPadding,
      (theme) => theme.tooltipSpacing,
    ],
  );
  check<ImpaktfullUiPieChartDurationsTheme>(
    'ImpaktfullUiPieChartDurationsTheme',
    (theme) => theme.components.pieChart.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      entrance: from.entrance,
    ),
    [
      (theme) => theme.entrance,
    ],
  );
  check<ImpaktfullUiPieChartShadowsTheme>(
    'ImpaktfullUiPieChartShadowsTheme',
    (theme) => theme.components.pieChart.shadows,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      tooltip: from.tooltip,
    ),
    [
      (theme) => theme.tooltip,
    ],
  );
  check<ImpaktfullUiPieChartTextStyleTheme>(
    'ImpaktfullUiPieChartTextStyleTheme',
    (theme) => theme.components.pieChart.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      centerSubtitle: from.centerSubtitle,
      centerTitle: from.centerTitle,
      legend: from.legend,
      legendValue: from.legendValue,
      tooltipLabel: from.tooltipLabel,
      tooltipTitle: from.tooltipTitle,
      tooltipValue: from.tooltipValue,
    ),
    [
      (theme) => theme.centerSubtitle,
      (theme) => theme.centerTitle,
      (theme) => theme.legend,
      (theme) => theme.legendValue,
      (theme) => theme.tooltipLabel,
      (theme) => theme.tooltipTitle,
      (theme) => theme.tooltipValue,
    ],
  );
  check<ImpaktfullUiPinCodeTheme>(
    'ImpaktfullUiPinCodeTheme',
    (theme) => theme.components.pinCode,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiPinCodeAssetsTheme>(
    'ImpaktfullUiPinCodeAssetsTheme',
    (theme) => theme.components.pinCode.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      backspace: from.backspace,
      check: from.check,
    ),
    [
      (theme) => theme.backspace,
      (theme) => theme.check,
    ],
  );
  check<ImpaktfullUiPinCodeColorTheme>(
    'ImpaktfullUiPinCodeColorTheme',
    (theme) => theme.components.pinCode.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      valueBackground: from.valueBackground,
      valueBackgroundSelected: from.valueBackgroundSelected,
      valueBorder: from.valueBorder,
    ),
    [
      (theme) => theme.valueBackground,
      (theme) => theme.valueBackgroundSelected,
      (theme) => theme.valueBorder,
    ],
  );
  check<ImpaktfullUiPinCodeDimensTheme>(
    'ImpaktfullUiPinCodeDimensTheme',
    (theme) => theme.components.pinCode.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      fieldSpacing: from.fieldSpacing,
      spacing: from.spacing,
      valueBorderRadius: from.valueBorderRadius,
    ),
    [
      (theme) => theme.fieldSpacing,
      (theme) => theme.spacing,
      (theme) => theme.valueBorderRadius,
    ],
  );
  check<ImpaktfullUiPinCodeDurationsTheme>(
    'ImpaktfullUiPinCodeDurationsTheme',
    (theme) => theme.components.pinCode.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      submitOpacity: from.submitOpacity,
    ),
    [
      (theme) => theme.submitOpacity,
    ],
  );
  check<ImpaktfullUiPinCodeTextStyleTheme>(
    'ImpaktfullUiPinCodeTextStyleTheme',
    (theme) => theme.components.pinCode.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiPlaceholderTheme>(
    'ImpaktfullUiPlaceholderTheme',
    (theme) => theme.components.placeholder,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiPlaceholderAssetsTheme>(
    'ImpaktfullUiPlaceholderAssetsTheme',
    (theme) => theme.components.placeholder.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      asset: from.asset,
    ),
    [
      (theme) => theme.asset,
    ],
  );
  check<ImpaktfullUiPlaceholderColorTheme>(
    'ImpaktfullUiPlaceholderColorTheme',
    (theme) => theme.components.placeholder.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiPlaceholderDimensTheme>(
    'ImpaktfullUiPlaceholderDimensTheme',
    (theme) => theme.components.placeholder.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      actionSpacing: from.actionSpacing,
      assetHeight: from.assetHeight,
      assetPlaceholderHeight: from.assetPlaceholderHeight,
      assetWidth: from.assetWidth,
      margin: from.margin,
      spacing: from.spacing,
      titleSpacing: from.titleSpacing,
    ),
    [
      (theme) => theme.actionSpacing,
      (theme) => theme.assetHeight,
      (theme) => theme.assetPlaceholderHeight,
      (theme) => theme.assetWidth,
      (theme) => theme.margin,
      (theme) => theme.spacing,
      (theme) => theme.titleSpacing,
    ],
  );
  check<ImpaktfullUiPlaceholderTextStyleTheme>(
    'ImpaktfullUiPlaceholderTextStyleTheme',
    (theme) => theme.components.placeholder.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      subtitle: from.subtitle,
      title: from.title,
    ),
    [
      (theme) => theme.subtitle,
      (theme) => theme.title,
    ],
  );
  check<ImpaktfullUiPopoverTheme>(
    'ImpaktfullUiPopoverTheme',
    (theme) => theme.components.popover,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      shadows: from.shadows,
    ),
    [
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.shadows,
    ],
  );
  check<ImpaktfullUiPopoverColorTheme>(
    'ImpaktfullUiPopoverColorTheme',
    (theme) => theme.components.popover.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
    ],
  );
  check<ImpaktfullUiPopoverDimensTheme>(
    'ImpaktfullUiPopoverDimensTheme',
    (theme) => theme.components.popover.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      maxWidth: from.maxWidth,
      padding: from.padding,
      spacing: from.spacing,
      windowMargin: from.windowMargin,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.maxWidth,
      (theme) => theme.padding,
      (theme) => theme.spacing,
      (theme) => theme.windowMargin,
    ],
  );
  check<ImpaktfullUiPopoverDurationsTheme>(
    'ImpaktfullUiPopoverDurationsTheme',
    (theme) => theme.components.popover.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      overlay: from.overlay,
    ),
    [
      (theme) => theme.overlay,
    ],
  );
  check<ImpaktfullUiPopoverShadowsTheme>(
    'ImpaktfullUiPopoverShadowsTheme',
    (theme) => theme.components.popover.shadows,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      popover: from.popover,
    ),
    [
      (theme) => theme.popover,
    ],
  );
  check<ImpaktfullUiProgressIndicatorTheme>(
    'ImpaktfullUiProgressIndicatorTheme',
    (theme) => theme.components.progressIndicator,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiProgressIndicatorAssetsTheme>(
    'ImpaktfullUiProgressIndicatorAssetsTheme',
    (theme) => theme.components.progressIndicator.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiProgressIndicatorColorTheme>(
    'ImpaktfullUiProgressIndicatorColorTheme',
    (theme) => theme.components.progressIndicator.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
      foreground: from.foreground,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
      (theme) => theme.foreground,
    ],
  );
  check<ImpaktfullUiProgressIndicatorDimensTheme>(
    'ImpaktfullUiProgressIndicatorDimensTheme',
    (theme) => theme.components.progressIndicator.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      spacing: from.spacing,
      width: from.width,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.spacing,
      (theme) => theme.width,
    ],
  );
  check<ImpaktfullUiProgressIndicatorDurationsTheme>(
    'ImpaktfullUiProgressIndicatorDurationsTheme',
    (theme) => theme.components.progressIndicator.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      progress: from.progress,
    ),
    [
      (theme) => theme.progress,
    ],
  );
  check<ImpaktfullUiProgressIndicatorTextStyleTheme>(
    'ImpaktfullUiProgressIndicatorTextStyleTheme',
    (theme) => theme.components.progressIndicator.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      text: from.text,
    ),
    [
      (theme) => theme.text,
    ],
  );
  check<ImpaktfullUiRadioButtonTheme>(
    'ImpaktfullUiRadioButtonTheme',
    (theme) => theme.components.radioButton,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiRadioButtonAssetsTheme>(
    'ImpaktfullUiRadioButtonAssetsTheme',
    (theme) => theme.components.radioButton.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiRadioButtonColorTheme>(
    'ImpaktfullUiRadioButtonColorTheme',
    (theme) => theme.components.radioButton.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      border: from.border,
      borderSelected: from.borderSelected,
      centerSelectedBackground: from.centerSelectedBackground,
      centerUnSelectedBackground: from.centerUnSelectedBackground,
      selected: from.selected,
      unselected: from.unselected,
    ),
    [
      (theme) => theme.border,
      (theme) => theme.borderSelected,
      (theme) => theme.centerSelectedBackground,
      (theme) => theme.centerUnSelectedBackground,
      (theme) => theme.selected,
      (theme) => theme.unselected,
    ],
  );
  check<ImpaktfullUiRadioButtonDimensTheme>(
    'ImpaktfullUiRadioButtonDimensTheme',
    (theme) => theme.components.radioButton.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      dotInset: from.dotInset,
      minTapTargetSize: from.minTapTargetSize,
      size: from.size,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.dotInset,
      (theme) => theme.minTapTargetSize,
      (theme) => theme.size,
    ],
  );
  check<ImpaktfullUiRadioButtonTextStyleTheme>(
    'ImpaktfullUiRadioButtonTextStyleTheme',
    (theme) => theme.components.radioButton.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiRadioButtonListItemTheme>(
    'ImpaktfullUiRadioButtonListItemTheme',
    (theme) => theme.components.radioButtonListItem,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiRadioButtonListItemAssetsTheme>(
    'ImpaktfullUiRadioButtonListItemAssetsTheme',
    (theme) => theme.components.radioButtonListItem.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiRadioButtonListItemColorTheme>(
    'ImpaktfullUiRadioButtonListItemColorTheme',
    (theme) => theme.components.radioButtonListItem.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      icons: from.icons,
    ),
    [
      (theme) => theme.icons,
    ],
  );
  check<ImpaktfullUiRadioButtonListItemDimensTheme>(
    'ImpaktfullUiRadioButtonListItemDimensTheme',
    (theme) => theme.components.radioButtonListItem.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
    ),
    [
      (theme) => theme.borderRadius,
    ],
  );
  check<ImpaktfullUiRadioButtonListItemTextStyleTheme>(
    'ImpaktfullUiRadioButtonListItemTextStyleTheme',
    (theme) => theme.components.radioButtonListItem.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiRangeSliderTheme>(
    'ImpaktfullUiRangeSliderTheme',
    (theme) => theme.components.rangeSlider,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      shadows: from.shadows,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.shadows,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiRangeSliderAssetsTheme>(
    'ImpaktfullUiRangeSliderAssetsTheme',
    (theme) => theme.components.rangeSlider.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiRangeSliderColorTheme>(
    'ImpaktfullUiRangeSliderColorTheme',
    (theme) => theme.components.rangeSlider.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      activeTrack: from.activeTrack,
      thumb: from.thumb,
      thumbBorder: from.thumbBorder,
      track: from.track,
      trackBorder: from.trackBorder,
    ),
    [
      (theme) => theme.activeTrack,
      (theme) => theme.thumb,
      (theme) => theme.thumbBorder,
      (theme) => theme.track,
      (theme) => theme.trackBorder,
    ],
  );
  check<ImpaktfullUiRangeSliderDimensTheme>(
    'ImpaktfullUiRangeSliderDimensTheme',
    (theme) => theme.components.rangeSlider.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      disabledOpacity: from.disabledOpacity,
      height: from.height,
      thumbBorderRadius: from.thumbBorderRadius,
      thumbBorderWidth: from.thumbBorderWidth,
      thumbSize: from.thumbSize,
      trackBorderRadius: from.trackBorderRadius,
      trackBorderWidth: from.trackBorderWidth,
      trackHeight: from.trackHeight,
    ),
    [
      (theme) => theme.disabledOpacity,
      (theme) => theme.height,
      (theme) => theme.thumbBorderRadius,
      (theme) => theme.thumbBorderWidth,
      (theme) => theme.thumbSize,
      (theme) => theme.trackBorderRadius,
      (theme) => theme.trackBorderWidth,
      (theme) => theme.trackHeight,
    ],
  );
  check<ImpaktfullUiRangeSliderShadowsTheme>(
    'ImpaktfullUiRangeSliderShadowsTheme',
    (theme) => theme.components.rangeSlider.shadows,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      thumb: from.thumb,
    ),
    [
      (theme) => theme.thumb,
    ],
  );
  check<ImpaktfullUiRangeSliderTextStyleTheme>(
    'ImpaktfullUiRangeSliderTextStyleTheme',
    (theme) => theme.components.rangeSlider.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiRatingTheme>(
    'ImpaktfullUiRatingTheme',
    (theme) => theme.components.rating,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiRatingAssetsTheme>(
    'ImpaktfullUiRatingAssetsTheme',
    (theme) => theme.components.rating.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      star: from.star,
    ),
    [
      (theme) => theme.star,
    ],
  );
  check<ImpaktfullUiRatingColorTheme>(
    'ImpaktfullUiRatingColorTheme',
    (theme) => theme.components.rating.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      active: from.active,
      inactive: from.inactive,
    ),
    [
      (theme) => theme.active,
      (theme) => theme.inactive,
    ],
  );
  check<ImpaktfullUiRatingDimensTheme>(
    'ImpaktfullUiRatingDimensTheme',
    (theme) => theme.components.rating.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      focusBorderRadius: from.focusBorderRadius,
      spacing: from.spacing,
      starSizeLarge: from.starSizeLarge,
      starSizeMedium: from.starSizeMedium,
      starSizeSmall: from.starSizeSmall,
    ),
    [
      (theme) => theme.focusBorderRadius,
      (theme) => theme.spacing,
      (theme) => theme.starSizeLarge,
      (theme) => theme.starSizeMedium,
      (theme) => theme.starSizeSmall,
    ],
  );
  check<ImpaktfullUiRatingTextStyleTheme>(
    'ImpaktfullUiRatingTextStyleTheme',
    (theme) => theme.components.rating.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiRefreshIndicatorTheme>(
    'ImpaktfullUiRefreshIndicatorTheme',
    (theme) => theme.components.refreshIndicator,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      colors: from.colors,
    ),
    [
      (theme) => theme.colors,
    ],
  );
  check<ImpaktfullUiRefreshIndicatorColorTheme>(
    'ImpaktfullUiRefreshIndicatorColorTheme',
    (theme) => theme.components.refreshIndicator.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      backgroundColor: from.backgroundColor,
      loadingIndicator: from.loadingIndicator,
    ),
    [
      (theme) => theme.backgroundColor,
      (theme) => theme.loadingIndicator,
    ],
  );
  check<ImpaktfullUiResponsiveLayoutTheme>(
    'ImpaktfullUiResponsiveLayoutTheme',
    (theme) => theme.components.responsiveLayout,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiResponsiveLayoutAssetsTheme>(
    'ImpaktfullUiResponsiveLayoutAssetsTheme',
    (theme) => theme.components.responsiveLayout.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiResponsiveLayoutColorTheme>(
    'ImpaktfullUiResponsiveLayoutColorTheme',
    (theme) => theme.components.responsiveLayout.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiResponsiveLayoutDimensTheme>(
    'ImpaktfullUiResponsiveLayoutDimensTheme',
    (theme) => theme.components.responsiveLayout.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      breakpointExtraLarge: from.breakpointExtraLarge,
      breakpointLarge: from.breakpointLarge,
      breakpointMedium: from.breakpointMedium,
      breakpointSmall: from.breakpointSmall,
    ),
    [
      (theme) => theme.breakpointExtraLarge,
      (theme) => theme.breakpointLarge,
      (theme) => theme.breakpointMedium,
      (theme) => theme.breakpointSmall,
    ],
  );
  check<ImpaktfullUiResponsiveLayoutTextStyleTheme>(
    'ImpaktfullUiResponsiveLayoutTextStyleTheme',
    (theme) => theme.components.responsiveLayout.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiScreenTheme>(
    'ImpaktfullUiScreenTheme',
    (theme) => theme.components.screen,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiScreenAssetsTheme>(
    'ImpaktfullUiScreenAssetsTheme',
    (theme) => theme.components.screen.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiScreenColorTheme>(
    'ImpaktfullUiScreenColorTheme',
    (theme) => theme.components.screen.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
    ),
    [
      (theme) => theme.background,
    ],
  );
  check<ImpaktfullUiScreenDimensTheme>(
    'ImpaktfullUiScreenDimensTheme',
    (theme) => theme.components.screen.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      floatingActionButtonPadding: from.floatingActionButtonPadding,
    ),
    [
      (theme) => theme.floatingActionButtonPadding,
    ],
  );
  check<ImpaktfullUiScreenTextStyleTheme>(
    'ImpaktfullUiScreenTextStyleTheme',
    (theme) => theme.components.screen.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSectionTitleTheme>(
    'ImpaktfullUiSectionTitleTheme',
    (theme) => theme.components.sectionTitle,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiSectionTitleAssetsTheme>(
    'ImpaktfullUiSectionTitleAssetsTheme',
    (theme) => theme.components.sectionTitle.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSectionTitleDimensTheme>(
    'ImpaktfullUiSectionTitleDimensTheme',
    (theme) => theme.components.sectionTitle.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      margin: from.margin,
      marginWithIconButtonActions: from.marginWithIconButtonActions,
      overlineSpacing: from.overlineSpacing,
      spacing: from.spacing,
      subtitleSpacing: from.subtitleSpacing,
    ),
    [
      (theme) => theme.margin,
      (theme) => theme.marginWithIconButtonActions,
      (theme) => theme.overlineSpacing,
      (theme) => theme.spacing,
      (theme) => theme.subtitleSpacing,
    ],
  );
  check<ImpaktfullUiSectionTitleTextStyleTheme>(
    'ImpaktfullUiSectionTitleTextStyleTheme',
    (theme) => theme.components.sectionTitle.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      overline: from.overline,
      subtitle: from.subtitle,
      title: from.title,
    ),
    [
      (theme) => theme.overline,
      (theme) => theme.subtitle,
      (theme) => theme.title,
    ],
  );
  check<ImpaktfullUiSegmentedControlTheme>(
    'ImpaktfullUiSegmentedControlTheme',
    (theme) => theme.components.segmentedControl,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiSegmentedControlAssetsTheme>(
    'ImpaktfullUiSegmentedControlAssetsTheme',
    (theme) => theme.components.segmentedControl.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSegmentedControlColorTheme>(
    'ImpaktfullUiSegmentedControlColorTheme',
    (theme) => theme.components.segmentedControl.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      activeBackground: from.activeBackground,
      activeBorder: from.activeBorder,
      background: from.background,
      border: from.border,
    ),
    [
      (theme) => theme.activeBackground,
      (theme) => theme.activeBorder,
      (theme) => theme.background,
      (theme) => theme.border,
    ],
  );
  check<ImpaktfullUiSegmentedControlDimensTheme>(
    'ImpaktfullUiSegmentedControlDimensTheme',
    (theme) => theme.components.segmentedControl.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      activeBorderRadius: from.activeBorderRadius,
      activeSpacing: from.activeSpacing,
      borderRadius: from.borderRadius,
      height: from.height,
      padding: from.padding,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.activeBorderRadius,
      (theme) => theme.activeSpacing,
      (theme) => theme.borderRadius,
      (theme) => theme.height,
      (theme) => theme.padding,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiSegmentedControlDurationsTheme>(
    'ImpaktfullUiSegmentedControlDurationsTheme',
    (theme) => theme.components.segmentedControl.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      selected: from.selected,
    ),
    [
      (theme) => theme.selected,
    ],
  );
  check<ImpaktfullUiSegmentedControlTextStyleTheme>(
    'ImpaktfullUiSegmentedControlTextStyleTheme',
    (theme) => theme.components.segmentedControl.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      activeLabel: from.activeLabel,
      label: from.label,
    ),
    [
      (theme) => theme.activeLabel,
      (theme) => theme.label,
    ],
  );
  check<ImpaktfullUiSelectableListItemTheme>(
    'ImpaktfullUiSelectableListItemTheme',
    (theme) => theme.components.selectableListItem,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiSelectableListItemAssetsTheme>(
    'ImpaktfullUiSelectableListItemAssetsTheme',
    (theme) => theme.components.selectableListItem.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      check: from.check,
    ),
    [
      (theme) => theme.check,
    ],
  );
  check<ImpaktfullUiSelectableListItemColorTheme>(
    'ImpaktfullUiSelectableListItemColorTheme',
    (theme) => theme.components.selectableListItem.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      icons: from.icons,
      selected: from.selected,
      unselected: from.unselected,
    ),
    [
      (theme) => theme.icons,
      (theme) => theme.selected,
      (theme) => theme.unselected,
    ],
  );
  check<ImpaktfullUiSelectableListItemDimensTheme>(
    'ImpaktfullUiSelectableListItemDimensTheme',
    (theme) => theme.components.selectableListItem.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      leadingHeight: from.leadingHeight,
      leadingWidth: from.leadingWidth,
      trailingHeight: from.trailingHeight,
      trailingWidth: from.trailingWidth,
    ),
    [
      (theme) => theme.leadingHeight,
      (theme) => theme.leadingWidth,
      (theme) => theme.trailingHeight,
      (theme) => theme.trailingWidth,
    ],
  );
  check<ImpaktfullUiSelectableListItemDurationsTheme>(
    'ImpaktfullUiSelectableListItemDurationsTheme',
    (theme) => theme.components.selectableListItem.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      color: from.color,
    ),
    [
      (theme) => theme.color,
    ],
  );
  check<ImpaktfullUiSelectableListItemTextStyleTheme>(
    'ImpaktfullUiSelectableListItemTextStyleTheme',
    (theme) => theme.components.selectableListItem.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSeparatedColumnTheme>(
    'ImpaktfullUiSeparatedColumnTheme',
    (theme) => theme.components.separatedColumn,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiSeparatedColumnAssetsTheme>(
    'ImpaktfullUiSeparatedColumnAssetsTheme',
    (theme) => theme.components.separatedColumn.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSeparatedColumnColorTheme>(
    'ImpaktfullUiSeparatedColumnColorTheme',
    (theme) => theme.components.separatedColumn.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
    ],
  );
  check<ImpaktfullUiSeparatedColumnDimensTheme>(
    'ImpaktfullUiSeparatedColumnDimensTheme',
    (theme) => theme.components.separatedColumn.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      separatorMargin: from.separatorMargin,
      separatorWidth: from.separatorWidth,
      spacing: from.spacing,
      titleMargin: from.titleMargin,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.separatorMargin,
      (theme) => theme.separatorWidth,
      (theme) => theme.spacing,
      (theme) => theme.titleMargin,
    ],
  );
  check<ImpaktfullUiSeparatedColumnTextStyleTheme>(
    'ImpaktfullUiSeparatedColumnTextStyleTheme',
    (theme) => theme.components.separatedColumn.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSidebarNavigationTheme>(
    'ImpaktfullUiSidebarNavigationTheme',
    (theme) => theme.components.sidebarNavigation,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiSidebarNavigationAssetsTheme>(
    'ImpaktfullUiSidebarNavigationAssetsTheme',
    (theme) => theme.components.sidebarNavigation.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSidebarNavigationColorTheme>(
    'ImpaktfullUiSidebarNavigationColorTheme',
    (theme) => theme.components.sidebarNavigation.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      backgroundColor: from.backgroundColor,
      border: from.border,
    ),
    [
      (theme) => theme.backgroundColor,
      (theme) => theme.border,
    ],
  );
  check<ImpaktfullUiSidebarNavigationDimensTheme>(
    'ImpaktfullUiSidebarNavigationDimensTheme',
    (theme) => theme.components.sidebarNavigation.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assetConstraints: from.assetConstraints,
      borderWidth: from.borderWidth,
      padding: from.padding,
      secondaryWidth: from.secondaryWidth,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.assetConstraints,
      (theme) => theme.borderWidth,
      (theme) => theme.padding,
      (theme) => theme.secondaryWidth,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiSidebarNavigationTextStyleTheme>(
    'ImpaktfullUiSidebarNavigationTextStyleTheme',
    (theme) => theme.components.sidebarNavigation.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSidebarNavigationItemTheme>(
    'ImpaktfullUiSidebarNavigationItemTheme',
    (theme) => theme.components.sidebarNavigationItem,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiSidebarNavigationItemAssetsTheme>(
    'ImpaktfullUiSidebarNavigationItemAssetsTheme',
    (theme) => theme.components.sidebarNavigationItem.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      chevronDown: from.chevronDown,
    ),
    [
      (theme) => theme.chevronDown,
    ],
  );
  check<ImpaktfullUiSidebarNavigationItemColorTheme>(
    'ImpaktfullUiSidebarNavigationItemColorTheme',
    (theme) => theme.components.sidebarNavigationItem.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      icons: from.icons,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.icons,
    ],
  );
  check<ImpaktfullUiSidebarNavigationItemDimensTheme>(
    'ImpaktfullUiSidebarNavigationItemDimensTheme',
    (theme) => theme.components.sidebarNavigationItem.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      contentSpacing: from.contentSpacing,
      iconSize: from.iconSize,
      padding: from.padding,
      paddingWithSubItems: from.paddingWithSubItems,
      spacing: from.spacing,
      titlePadding: from.titlePadding,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.contentSpacing,
      (theme) => theme.iconSize,
      (theme) => theme.padding,
      (theme) => theme.paddingWithSubItems,
      (theme) => theme.spacing,
      (theme) => theme.titlePadding,
    ],
  );
  check<ImpaktfullUiSidebarNavigationItemDurationsTheme>(
    'ImpaktfullUiSidebarNavigationItemDurationsTheme',
    (theme) => theme.components.sidebarNavigationItem.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      dropdownRotation: from.dropdownRotation,
    ),
    [
      (theme) => theme.dropdownRotation,
    ],
  );
  check<ImpaktfullUiSidebarNavigationItemTextStyleTheme>(
    'ImpaktfullUiSidebarNavigationItemTextStyleTheme',
    (theme) => theme.components.sidebarNavigationItem.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      title: from.title,
    ),
    [
      (theme) => theme.title,
    ],
  );
  check<ImpaktfullUiSimpleListItemTheme>(
    'ImpaktfullUiSimpleListItemTheme',
    (theme) => theme.components.simpleListItem,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiSimpleListItemAssetsTheme>(
    'ImpaktfullUiSimpleListItemAssetsTheme',
    (theme) => theme.components.simpleListItem.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSimpleListItemColorTheme>(
    'ImpaktfullUiSimpleListItemColorTheme',
    (theme) => theme.components.simpleListItem.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
    ),
    [
      (theme) => theme.background,
    ],
  );
  check<ImpaktfullUiSimpleListItemDimensTheme>(
    'ImpaktfullUiSimpleListItemDimensTheme',
    (theme) => theme.components.simpleListItem.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      crossAxisAlignment: from.crossAxisAlignment,
      padding: from.padding,
      spacing: from.spacing,
      titleSpacing: from.titleSpacing,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.crossAxisAlignment,
      (theme) => theme.padding,
      (theme) => theme.spacing,
      (theme) => theme.titleSpacing,
    ],
  );
  check<ImpaktfullUiSimpleListItemTextStyleTheme>(
    'ImpaktfullUiSimpleListItemTextStyleTheme',
    (theme) => theme.components.simpleListItem.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      subtitle: from.subtitle,
      subtitleDanger: from.subtitleDanger,
      title: from.title,
      titleDanger: from.titleDanger,
    ),
    [
      (theme) => theme.subtitle,
      (theme) => theme.subtitleDanger,
      (theme) => theme.title,
      (theme) => theme.titleDanger,
    ],
  );
  check<ImpaktfullUiSkeletonTheme>(
    'ImpaktfullUiSkeletonTheme',
    (theme) => theme.components.skeleton,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiSkeletonAssetsTheme>(
    'ImpaktfullUiSkeletonAssetsTheme',
    (theme) => theme.components.skeleton.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSkeletonColorTheme>(
    'ImpaktfullUiSkeletonColorTheme',
    (theme) => theme.components.skeleton.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      highlight: from.highlight,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.highlight,
    ],
  );
  check<ImpaktfullUiSkeletonDimensTheme>(
    'ImpaktfullUiSkeletonDimensTheme',
    (theme) => theme.components.skeleton.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
    ),
    [
      (theme) => theme.borderRadius,
    ],
  );
  check<ImpaktfullUiSkeletonDurationsTheme>(
    'ImpaktfullUiSkeletonDurationsTheme',
    (theme) => theme.components.skeleton.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      shimmer: from.shimmer,
    ),
    [
      (theme) => theme.shimmer,
    ],
  );
  check<ImpaktfullUiSkeletonTextStyleTheme>(
    'ImpaktfullUiSkeletonTextStyleTheme',
    (theme) => theme.components.skeleton.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSliderTheme>(
    'ImpaktfullUiSliderTheme',
    (theme) => theme.components.slider,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiSliderAssetsTheme>(
    'ImpaktfullUiSliderAssetsTheme',
    (theme) => theme.components.slider.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSliderColorTheme>(
    'ImpaktfullUiSliderColorTheme',
    (theme) => theme.components.slider.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      activeTrack: from.activeTrack,
      thumb: from.thumb,
      thumbBorder: from.thumbBorder,
      track: from.track,
      trackBorder: from.trackBorder,
    ),
    [
      (theme) => theme.activeTrack,
      (theme) => theme.thumb,
      (theme) => theme.thumbBorder,
      (theme) => theme.track,
      (theme) => theme.trackBorder,
    ],
  );
  check<ImpaktfullUiSliderDimensTheme>(
    'ImpaktfullUiSliderDimensTheme',
    (theme) => theme.components.slider.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      height: from.height,
      legendHeight: from.legendHeight,
      thumbBorderRadius: from.thumbBorderRadius,
      thumbBorderWidth: from.thumbBorderWidth,
      thumbSize: from.thumbSize,
      trackBorderRadius: from.trackBorderRadius,
      trackBorderWidth: from.trackBorderWidth,
      trackHeight: from.trackHeight,
    ),
    [
      (theme) => theme.height,
      (theme) => theme.legendHeight,
      (theme) => theme.thumbBorderRadius,
      (theme) => theme.thumbBorderWidth,
      (theme) => theme.thumbSize,
      (theme) => theme.trackBorderRadius,
      (theme) => theme.trackBorderWidth,
      (theme) => theme.trackHeight,
    ],
  );
  check<ImpaktfullUiSliderTextStyleTheme>(
    'ImpaktfullUiSliderTextStyleTheme',
    (theme) => theme.components.slider.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSnackyConfiguratorTheme>(
    'ImpaktfullUiSnackyConfiguratorTheme',
    (theme) => theme.components.snackyConfigurator,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      snackyBuilder: from.snackyBuilder,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.snackyBuilder,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiSnackyConfiguratorColorTheme>(
    'ImpaktfullUiSnackyConfiguratorColorTheme',
    (theme) => theme.components.snackyConfigurator.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
      brand: from.brand,
      error: from.error,
      info: from.info,
      success: from.success,
      warning: from.warning,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
      (theme) => theme.brand,
      (theme) => theme.error,
      (theme) => theme.info,
      (theme) => theme.success,
      (theme) => theme.warning,
    ],
  );
  check<ImpaktfullUiSnackyConfiguratorTextStyleTheme>(
    'ImpaktfullUiSnackyConfiguratorTextStyleTheme',
    (theme) => theme.components.snackyConfigurator.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSnackyConfiguratorDimensTheme>(
    'ImpaktfullUiSnackyConfiguratorDimensTheme',
    (theme) => theme.components.snackyConfigurator.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      margin: from.margin,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.margin,
    ],
  );
  check<ImpaktfullUiSnackyConfiguratorAssetsTheme>(
    'ImpaktfullUiSnackyConfiguratorAssetsTheme',
    (theme) => theme.components.snackyConfigurator.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      branded: from.branded,
      chevronRight: from.chevronRight,
      close: from.close,
      error: from.error,
      info: from.info,
      success: from.success,
      warning: from.warning,
    ),
    [
      (theme) => theme.branded,
      (theme) => theme.chevronRight,
      (theme) => theme.close,
      (theme) => theme.error,
      (theme) => theme.info,
      (theme) => theme.success,
      (theme) => theme.warning,
    ],
  );
  check<ImpaktfullUiStepperTheme>(
    'ImpaktfullUiStepperTheme',
    (theme) => theme.components.stepper,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiStepperAssetsTheme>(
    'ImpaktfullUiStepperAssetsTheme',
    (theme) => theme.components.stepper.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiStepperColorTheme>(
    'ImpaktfullUiStepperColorTheme',
    (theme) => theme.components.stepper.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      activeStep: from.activeStep,
      assetBackground: from.assetBackground,
      assetBackgroundCompleted: from.assetBackgroundCompleted,
      assetBorder: from.assetBorder,
      assetBorderCompleted: from.assetBorderCompleted,
      assetColor: from.assetColor,
      assetColorCompleted: from.assetColorCompleted,
      inactiveStep: from.inactiveStep,
    ),
    [
      (theme) => theme.activeStep,
      (theme) => theme.assetBackground,
      (theme) => theme.assetBackgroundCompleted,
      (theme) => theme.assetBorder,
      (theme) => theme.assetBorderCompleted,
      (theme) => theme.assetColor,
      (theme) => theme.assetColorCompleted,
      (theme) => theme.inactiveStep,
    ],
  );
  check<ImpaktfullUiStepperDimensTheme>(
    'ImpaktfullUiStepperDimensTheme',
    (theme) => theme.components.stepper.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      height: from.height,
      lineWidth: from.lineWidth,
      padding: from.padding,
      spacing: from.spacing,
      titleSpacing: from.titleSpacing,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.height,
      (theme) => theme.lineWidth,
      (theme) => theme.padding,
      (theme) => theme.spacing,
      (theme) => theme.titleSpacing,
    ],
  );
  check<ImpaktfullUiStepperTextStyleTheme>(
    'ImpaktfullUiStepperTextStyleTheme',
    (theme) => theme.components.stepper.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      subtitle: from.subtitle,
      title: from.title,
    ),
    [
      (theme) => theme.subtitle,
      (theme) => theme.title,
    ],
  );
  check<ImpaktfullUiSwitchTheme>(
    'ImpaktfullUiSwitchTheme',
    (theme) => theme.components.switchTheme,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiSwitchColorTheme>(
    'ImpaktfullUiSwitchColorTheme',
    (theme) => theme.components.switchTheme.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      accessibleActiveIcon: from.accessibleActiveIcon,
      accessibleInactiveIcon: from.accessibleInactiveIcon,
      active: from.active,
      activeBackground: from.activeBackground,
      border: from.border,
      inactive: from.inactive,
      inactiveBackground: from.inactiveBackground,
    ),
    [
      (theme) => theme.accessibleActiveIcon,
      (theme) => theme.accessibleInactiveIcon,
      (theme) => theme.active,
      (theme) => theme.activeBackground,
      (theme) => theme.border,
      (theme) => theme.inactive,
      (theme) => theme.inactiveBackground,
    ],
  );
  check<ImpaktfullUiSwitchTextStyleTheme>(
    'ImpaktfullUiSwitchTextStyleTheme',
    (theme) => theme.components.switchTheme.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSwitchDimensTheme>(
    'ImpaktfullUiSwitchDimensTheme',
    (theme) => theme.components.switchTheme.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      horizontalPadding: from.horizontalPadding,
      iconSize: from.iconSize,
      minTapTargetSize: from.minTapTargetSize,
      thumbBorderRadius: from.thumbBorderRadius,
      thumbSize: from.thumbSize,
      verticalPadding: from.verticalPadding,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.horizontalPadding,
      (theme) => theme.iconSize,
      (theme) => theme.minTapTargetSize,
      (theme) => theme.thumbBorderRadius,
      (theme) => theme.thumbSize,
      (theme) => theme.verticalPadding,
    ],
  );
  check<ImpaktfullUiSwitchDurationsTheme>(
    'ImpaktfullUiSwitchDurationsTheme',
    (theme) => theme.components.switchTheme.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      selected: from.selected,
    ),
    [
      (theme) => theme.selected,
    ],
  );
  check<ImpaktfullUiSwitchAssetsTheme>(
    'ImpaktfullUiSwitchAssetsTheme',
    (theme) => theme.components.switchTheme.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      active: from.active,
      inactive: from.inactive,
    ),
    [
      (theme) => theme.active,
      (theme) => theme.inactive,
    ],
  );
  check<ImpaktfullUiSwitchListItemTheme>(
    'ImpaktfullUiSwitchListItemTheme',
    (theme) => theme.components.switchListItem,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiSwitchListItemAssetsTheme>(
    'ImpaktfullUiSwitchListItemAssetsTheme',
    (theme) => theme.components.switchListItem.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSwitchListItemColorTheme>(
    'ImpaktfullUiSwitchListItemColorTheme',
    (theme) => theme.components.switchListItem.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      icons: from.icons,
    ),
    [
      (theme) => theme.icons,
    ],
  );
  check<ImpaktfullUiSwitchListItemDimensTheme>(
    'ImpaktfullUiSwitchListItemDimensTheme',
    (theme) => theme.components.switchListItem.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiSwitchListItemTextStyleTheme>(
    'ImpaktfullUiSwitchListItemTextStyleTheme',
    (theme) => theme.components.switchListItem.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiTabBarTheme>(
    'ImpaktfullUiTabBarTheme',
    (theme) => theme.components.tabBar,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiTabBarAssetsTheme>(
    'ImpaktfullUiTabBarAssetsTheme',
    (theme) => theme.components.tabBar.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiTabBarColorTheme>(
    'ImpaktfullUiTabBarColorTheme',
    (theme) => theme.components.tabBar.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      divider: from.divider,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.divider,
    ],
  );
  check<ImpaktfullUiTabBarDimensTheme>(
    'ImpaktfullUiTabBarDimensTheme',
    (theme) => theme.components.tabBar.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      dividerHeight: from.dividerHeight,
      expandItems: from.expandItems,
      height: from.height,
      padding: from.padding,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.dividerHeight,
      (theme) => theme.expandItems,
      (theme) => theme.height,
      (theme) => theme.padding,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiTabBarTextStyleTheme>(
    'ImpaktfullUiTabBarTextStyleTheme',
    (theme) => theme.components.tabBar.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiTabBarItemTheme>(
    'ImpaktfullUiTabBarItemTheme',
    (theme) => theme.components.tabBarItem,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiTabBarItemAssetsTheme>(
    'ImpaktfullUiTabBarItemAssetsTheme',
    (theme) => theme.components.tabBarItem.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiTabBarItemColorTheme>(
    'ImpaktfullUiTabBarItemColorTheme',
    (theme) => theme.components.tabBarItem.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      selectedBackground: from.selectedBackground,
      selectedMarker: from.selectedMarker,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.selectedBackground,
      (theme) => theme.selectedMarker,
    ],
  );
  check<ImpaktfullUiTabBarItemDimensTheme>(
    'ImpaktfullUiTabBarItemDimensTheme',
    (theme) => theme.components.tabBarItem.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      padding: from.padding,
      selectedMarkerBorderRadius: from.selectedMarkerBorderRadius,
      selectedMarkerHeight: from.selectedMarkerHeight,
      selectedMarkerWidth: from.selectedMarkerWidth,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.padding,
      (theme) => theme.selectedMarkerBorderRadius,
      (theme) => theme.selectedMarkerHeight,
      (theme) => theme.selectedMarkerWidth,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiTabBarItemDurationsTheme>(
    'ImpaktfullUiTabBarItemDurationsTheme',
    (theme) => theme.components.tabBarItem.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      selected: from.selected,
    ),
    [
      (theme) => theme.selected,
    ],
  );
  check<ImpaktfullUiTabBarItemTextStyleTheme>(
    'ImpaktfullUiTabBarItemTextStyleTheme',
    (theme) => theme.components.tabBarItem.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      label: from.label,
      selectedLabel: from.selectedLabel,
    ),
    [
      (theme) => theme.label,
      (theme) => theme.selectedLabel,
    ],
  );
  check<ImpaktfullUiTableTheme>(
    'ImpaktfullUiTableTheme',
    (theme) => theme.components.table,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      colors: from.colors,
      dimens: from.dimens,
    ),
    [
      (theme) => theme.colors,
      (theme) => theme.dimens,
    ],
  );
  check<ImpaktfullUiTableColorTheme>(
    'ImpaktfullUiTableColorTheme',
    (theme) => theme.components.table.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
      divider: from.divider,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
      (theme) => theme.divider,
    ],
  );
  check<ImpaktfullUiTableDimensTheme>(
    'ImpaktfullUiTableDimensTheme',
    (theme) => theme.components.table.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      minColumnWidth: from.minColumnWidth,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.minColumnWidth,
    ],
  );
  check<ImpaktfullUiTableHeaderTheme>(
    'ImpaktfullUiTableHeaderTheme',
    (theme) => theme.components.tableHeader,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      colors: from.colors,
      dimens: from.dimens,
    ),
    [
      (theme) => theme.colors,
      (theme) => theme.dimens,
    ],
  );
  check<ImpaktfullUiTableHeaderColorTheme>(
    'ImpaktfullUiTableHeaderColorTheme',
    (theme) => theme.components.tableHeader.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      border: from.border,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.border,
    ],
  );
  check<ImpaktfullUiTableHeaderDimensTheme>(
    'ImpaktfullUiTableHeaderDimensTheme',
    (theme) => theme.components.tableHeader.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      borderWidth: from.borderWidth,
      minHeight: from.minHeight,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.borderWidth,
      (theme) => theme.minHeight,
    ],
  );
  check<ImpaktfullUiTableHeaderItemTheme>(
    'ImpaktfullUiTableHeaderItemTheme',
    (theme) => theme.components.tableHeaderItem,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiTableHeaderItemColorTheme>(
    'ImpaktfullUiTableHeaderItemColorTheme',
    (theme) => theme.components.tableHeaderItem.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      sortIcon: from.sortIcon,
    ),
    [
      (theme) => theme.sortIcon,
    ],
  );
  check<ImpaktfullUiTableHeaderItemTextStyleTheme>(
    'ImpaktfullUiTableHeaderItemTextStyleTheme',
    (theme) => theme.components.tableHeaderItem.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      title: from.title,
    ),
    [
      (theme) => theme.title,
    ],
  );
  check<ImpaktfullUiTableHeaderItemDimensTheme>(
    'ImpaktfullUiTableHeaderItemDimensTheme',
    (theme) => theme.components.tableHeaderItem.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      minHeight: from.minHeight,
      padding: from.padding,
      sortIconSize: from.sortIconSize,
      sortIconSpacing: from.sortIconSpacing,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.minHeight,
      (theme) => theme.padding,
      (theme) => theme.sortIconSize,
      (theme) => theme.sortIconSpacing,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiTableRowTheme>(
    'ImpaktfullUiTableRowTheme',
    (theme) => theme.components.tableRow,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiTableRowColorTheme>(
    'ImpaktfullUiTableRowColorTheme',
    (theme) => theme.components.tableRow.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
      backgroundAlternate: from.backgroundAlternate,
      backgroundHover: from.backgroundHover,
      backgroundSelected: from.backgroundSelected,
      border: from.border,
    ),
    [
      (theme) => theme.background,
      (theme) => theme.backgroundAlternate,
      (theme) => theme.backgroundHover,
      (theme) => theme.backgroundSelected,
      (theme) => theme.border,
    ],
  );
  check<ImpaktfullUiTableRowTextStyleTheme>(
    'ImpaktfullUiTableRowTextStyleTheme',
    (theme) => theme.components.tableRow.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiTableRowDimensTheme>(
    'ImpaktfullUiTableRowDimensTheme',
    (theme) => theme.components.tableRow.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderWidth: from.borderWidth,
      minHeight: from.minHeight,
    ),
    [
      (theme) => theme.borderWidth,
      (theme) => theme.minHeight,
    ],
  );
  check<ImpaktfullUiTableRowItemTheme>(
    'ImpaktfullUiTableRowItemTheme',
    (theme) => theme.components.tableRowItem,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiTableRowItemColorTheme>(
    'ImpaktfullUiTableRowItemColorTheme',
    (theme) => theme.components.tableRowItem.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiTableRowItemTextStyleTheme>(
    'ImpaktfullUiTableRowItemTextStyleTheme',
    (theme) => theme.components.tableRowItem.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      subtitle: from.subtitle,
      title: from.title,
    ),
    [
      (theme) => theme.subtitle,
      (theme) => theme.title,
    ],
  );
  check<ImpaktfullUiTableRowItemDimensTheme>(
    'ImpaktfullUiTableRowItemDimensTheme',
    (theme) => theme.components.tableRowItem.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      customPadding: from.customPadding,
      minHeight: from.minHeight,
      padding: from.padding,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.customPadding,
      (theme) => theme.minHeight,
      (theme) => theme.padding,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiTagInputFieldTheme>(
    'ImpaktfullUiTagInputFieldTheme',
    (theme) => theme.components.tagInputField,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiTagInputFieldAssetsTheme>(
    'ImpaktfullUiTagInputFieldAssetsTheme',
    (theme) => theme.components.tagInputField.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      remove: from.remove,
    ),
    [
      (theme) => theme.remove,
    ],
  );
  check<ImpaktfullUiTagInputFieldColorTheme>(
    'ImpaktfullUiTagInputFieldColorTheme',
    (theme) => theme.components.tagInputField.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      remove: from.remove,
      suggestionsBackground: from.suggestionsBackground,
      suggestionsBorder: from.suggestionsBorder,
      tagBackground: from.tagBackground,
      tagBorder: from.tagBorder,
      tagText: from.tagText,
    ),
    [
      (theme) => theme.remove,
      (theme) => theme.suggestionsBackground,
      (theme) => theme.suggestionsBorder,
      (theme) => theme.tagBackground,
      (theme) => theme.tagBorder,
      (theme) => theme.tagText,
    ],
  );
  check<ImpaktfullUiTagInputFieldDimensTheme>(
    'ImpaktfullUiTagInputFieldDimensTheme',
    (theme) => theme.components.tagInputField.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      removeIconSize: from.removeIconSize,
      removePadding: from.removePadding,
      removeSpacing: from.removeSpacing,
      suggestionPadding: from.suggestionPadding,
      suggestionsBorderRadius: from.suggestionsBorderRadius,
      suggestionsBorderWidth: from.suggestionsBorderWidth,
      suggestionsSpacing: from.suggestionsSpacing,
      tagBorderRadius: from.tagBorderRadius,
      tagBorderWidth: from.tagBorderWidth,
      tagPadding: from.tagPadding,
      tagRunSpacing: from.tagRunSpacing,
      tagSpacing: from.tagSpacing,
    ),
    [
      (theme) => theme.removeIconSize,
      (theme) => theme.removePadding,
      (theme) => theme.removeSpacing,
      (theme) => theme.suggestionPadding,
      (theme) => theme.suggestionsBorderRadius,
      (theme) => theme.suggestionsBorderWidth,
      (theme) => theme.suggestionsSpacing,
      (theme) => theme.tagBorderRadius,
      (theme) => theme.tagBorderWidth,
      (theme) => theme.tagPadding,
      (theme) => theme.tagRunSpacing,
      (theme) => theme.tagSpacing,
    ],
  );
  check<ImpaktfullUiTagInputFieldTextStyleTheme>(
    'ImpaktfullUiTagInputFieldTextStyleTheme',
    (theme) => theme.components.tagInputField.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      suggestion: from.suggestion,
      tag: from.tag,
    ),
    [
      (theme) => theme.suggestion,
      (theme) => theme.tag,
    ],
  );
  check<ImpaktfullUiTimePickerTheme>(
    'ImpaktfullUiTimePickerTheme',
    (theme) => theme.components.timePicker,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiTimePickerAssetsTheme>(
    'ImpaktfullUiTimePickerAssetsTheme',
    (theme) => theme.components.timePicker.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiTimePickerColorTheme>(
    'ImpaktfullUiTimePickerColorTheme',
    (theme) => theme.components.timePicker.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiTimePickerDimensTheme>(
    'ImpaktfullUiTimePickerDimensTheme',
    (theme) => theme.components.timePicker.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      fieldSpacing: from.fieldSpacing,
      labelMargin: from.labelMargin,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.fieldSpacing,
      (theme) => theme.labelMargin,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiTimePickerTextStyleTheme>(
    'ImpaktfullUiTimePickerTextStyleTheme',
    (theme) => theme.components.timePicker.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiTooltipTheme>(
    'ImpaktfullUiTooltipTheme',
    (theme) => theme.components.tooltip,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
      transition: from.transition,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
      (theme) => theme.transition,
    ],
  );
  check<ImpaktfullUiTooltipColorTheme>(
    'ImpaktfullUiTooltipColorTheme',
    (theme) => theme.components.tooltip.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      background: from.background,
    ),
    [
      (theme) => theme.background,
    ],
  );
  check<ImpaktfullUiTooltipTextStyleTheme>(
    'ImpaktfullUiTooltipTextStyleTheme',
    (theme) => theme.components.tooltip.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      text: from.text,
    ),
    [
      (theme) => theme.text,
    ],
  );
  check<ImpaktfullUiTooltipDimensTheme>(
    'ImpaktfullUiTooltipDimensTheme',
    (theme) => theme.components.tooltip.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      borderRadius: from.borderRadius,
      margin: from.margin,
      padding: from.padding,
    ),
    [
      (theme) => theme.borderRadius,
      (theme) => theme.margin,
      (theme) => theme.padding,
    ],
  );
  check<ImpaktfullUiTooltipDurationsTheme>(
    'ImpaktfullUiTooltipDurationsTheme',
    (theme) => theme.components.tooltip.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      transition: from.transition,
      transitionReverse: from.transitionReverse,
      wait: from.wait,
    ),
    [
      (theme) => theme.transition,
      (theme) => theme.transitionReverse,
      (theme) => theme.wait,
    ],
  );
  check<ImpaktfullUiTooltipAssetsTheme>(
    'ImpaktfullUiTooltipAssetsTheme',
    (theme) => theme.components.tooltip.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiTouchFeedbackTheme>(
    'ImpaktfullUiTouchFeedbackTheme',
    (theme) => theme.components.touchFeedback,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      colors: from.colors,
      focusRing: from.focusRing,
      motion: from.motion,
      solidColors: from.solidColors,
    ),
    [
      (theme) => theme.colors,
      (theme) => theme.focusRing,
      (theme) => theme.motion,
      (theme) => theme.solidColors,
    ],
  );
  check<ImpaktfullUiTouchFeedbackColorTheme>(
    'ImpaktfullUiTouchFeedbackColorTheme',
    (theme) => theme.components.touchFeedback.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      focus: from.focus,
      highlight: from.highlight,
      hover: from.hover,
      splash: from.splash,
    ),
    [
      (theme) => theme.focus,
      (theme) => theme.highlight,
      (theme) => theme.hover,
      (theme) => theme.splash,
    ],
  );
  check<ImpaktfullUiFocusRingTheme>(
    'ImpaktfullUiFocusRingTheme',
    (theme) => theme.components.touchFeedback.focusRing,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      color: from.color,
      enabled: from.enabled,
      offset: from.offset,
      width: from.width,
    ),
    [
      (theme) => theme.color,
      (theme) => theme.enabled,
      (theme) => theme.offset,
      (theme) => theme.width,
    ],
  );
  check<ImpaktfullUiTouchFeedbackMotionTheme>(
    'ImpaktfullUiTouchFeedbackMotionTheme',
    (theme) => theme.components.touchFeedback.motion,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      curve: from.curve,
      hoverDuration: from.hoverDuration,
      pressDuration: from.pressDuration,
      releaseDuration: from.releaseDuration,
      scale: from.scale,
      surfaceScale: from.surfaceScale,
    ),
    [
      (theme) => theme.curve,
      (theme) => theme.hoverDuration,
      (theme) => theme.pressDuration,
      (theme) => theme.releaseDuration,
      (theme) => theme.scale,
      (theme) => theme.surfaceScale,
    ],
  );
  check<ImpaktfullUiUnifiedScreenLayoutTheme>(
    'ImpaktfullUiUnifiedScreenLayoutTheme',
    (theme) => theme.components.unifiedScreenLayout,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiUnifiedScreenLayoutAssetsTheme>(
    'ImpaktfullUiUnifiedScreenLayoutAssetsTheme',
    (theme) => theme.components.unifiedScreenLayout.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiUnifiedScreenLayoutColorTheme>(
    'ImpaktfullUiUnifiedScreenLayoutColorTheme',
    (theme) => theme.components.unifiedScreenLayout.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiUnifiedScreenLayoutDimensTheme>(
    'ImpaktfullUiUnifiedScreenLayoutDimensTheme',
    (theme) => theme.components.unifiedScreenLayout.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      centerMaxWidth: from.centerMaxWidth,
      centerMinWidth: from.centerMinWidth,
      centerPadding: from.centerPadding,
      centerWidthFactor: from.centerWidthFactor,
    ),
    [
      (theme) => theme.centerMaxWidth,
      (theme) => theme.centerMinWidth,
      (theme) => theme.centerPadding,
      (theme) => theme.centerWidthFactor,
    ],
  );
  check<ImpaktfullUiUnifiedScreenLayoutTextStyleTheme>(
    'ImpaktfullUiUnifiedScreenLayoutTextStyleTheme',
    (theme) => theme.components.unifiedScreenLayout.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiVirtualKeyboardTheme>(
    'ImpaktfullUiVirtualKeyboardTheme',
    (theme) => theme.components.virtualKeyboard,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      durations: from.durations,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.durations,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiVirtualKeyboardAssetsTheme>(
    'ImpaktfullUiVirtualKeyboardAssetsTheme',
    (theme) => theme.components.virtualKeyboard.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      passwordHide: from.passwordHide,
      passwordShow: from.passwordShow,
    ),
    [
      (theme) => theme.passwordHide,
      (theme) => theme.passwordShow,
    ],
  );
  check<ImpaktfullUiVirtualKeyboardColorTheme>(
    'ImpaktfullUiVirtualKeyboardColorTheme',
    (theme) => theme.components.virtualKeyboard.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      cursor: from.cursor,
    ),
    [
      (theme) => theme.cursor,
    ],
  );
  check<ImpaktfullUiVirtualKeyboardDimensTheme>(
    'ImpaktfullUiVirtualKeyboardDimensTheme',
    (theme) => theme.components.virtualKeyboard.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      cursorHeight: from.cursorHeight,
      cursorWidth: from.cursorWidth,
      inputPadding: from.inputPadding,
      keyHeight: from.keyHeight,
      maxWidth: from.maxWidth,
      padding: from.padding,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.cursorHeight,
      (theme) => theme.cursorWidth,
      (theme) => theme.inputPadding,
      (theme) => theme.keyHeight,
      (theme) => theme.maxWidth,
      (theme) => theme.padding,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiVirtualKeyboardDurationsTheme>(
    'ImpaktfullUiVirtualKeyboardDurationsTheme',
    (theme) => theme.components.virtualKeyboard.durations,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      cursorBlink: from.cursorBlink,
      keySlide: from.keySlide,
      repeatDelay: from.repeatDelay,
      repeatInterval: from.repeatInterval,
    ),
    [
      (theme) => theme.cursorBlink,
      (theme) => theme.keySlide,
      (theme) => theme.repeatDelay,
      (theme) => theme.repeatInterval,
    ],
  );
  check<ImpaktfullUiVirtualKeyboardTextStyleTheme>(
    'ImpaktfullUiVirtualKeyboardTextStyleTheme',
    (theme) => theme.components.virtualKeyboard.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      text: from.text,
    ),
    [
      (theme) => theme.text,
    ],
  );
  check<ImpaktfullUiWysiwygTheme>(
    'ImpaktfullUiWysiwygTheme',
    (theme) => theme.components.wysiwyg,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      assets: from.assets,
      colors: from.colors,
      dimens: from.dimens,
      textStyles: from.textStyles,
    ),
    [
      (theme) => theme.assets,
      (theme) => theme.colors,
      (theme) => theme.dimens,
      (theme) => theme.textStyles,
    ],
  );
  check<ImpaktfullUiWysiwygAssetsTheme>(
    'ImpaktfullUiWysiwygAssetsTheme',
    (theme) => theme.components.wysiwyg.assets,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      bold: from.bold,
      code: from.code,
      codeBlock: from.codeBlock,
      header: from.header,
      italic: from.italic,
      link: from.link,
      orderedList: from.orderedList,
      photo: from.photo,
      unorderedList: from.unorderedList,
    ),
    [
      (theme) => theme.bold,
      (theme) => theme.code,
      (theme) => theme.codeBlock,
      (theme) => theme.header,
      (theme) => theme.italic,
      (theme) => theme.link,
      (theme) => theme.orderedList,
      (theme) => theme.photo,
      (theme) => theme.unorderedList,
    ],
  );
  check<ImpaktfullUiWysiwygColorTheme>(
    'ImpaktfullUiWysiwygColorTheme',
    (theme) => theme.components.wysiwyg.colors,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(),
    [],
  );
  check<ImpaktfullUiWysiwygDimensTheme>(
    'ImpaktfullUiWysiwygDimensTheme',
    (theme) => theme.components.wysiwyg.dimens,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      actionsHeight: from.actionsHeight,
      actionsPadding: from.actionsPadding,
      spacing: from.spacing,
    ),
    [
      (theme) => theme.actionsHeight,
      (theme) => theme.actionsPadding,
      (theme) => theme.spacing,
    ],
  );
  check<ImpaktfullUiWysiwygTextStyleTheme>(
    'ImpaktfullUiWysiwygTextStyleTheme',
    (theme) => theme.components.wysiwyg.textStyles,
    (theme) => theme.copyWith(),
    (theme, from) => theme.copyWith(
      previewText: from.previewText,
    ),
    [
      (theme) => theme.previewText,
    ],
  );

  testWidgets('of returns the tokens of the theme of the app', (tester) async {
    late BuildContext context;
    await tester.pumpWidget(
      ImpaktfullUiApp(
        title: 'of',
        showDebugFlag: false,
        impaktfullUiTheme: other,
        home: Builder(
          builder: (value) {
            context = value;
            return const SizedBox();
          },
        ),
      ),
    );
    expect(ImpaktfullUiAccordionTheme.of(context), other.components.accordion);
    expect(
        ImpaktfullUiActionMenuTheme.of(context), other.components.actionMenu);
    expect(ImpaktfullUiAutoCompleteTheme.of(context),
        other.components.autoComplete);
    expect(ImpaktfullUiAvatarTheme.of(context), other.components.avatar);
    expect(
        ImpaktfullUiBBLicensesTheme.of(context), other.components.bbLicenses);
    expect(ImpaktfullUiBadgeTheme.of(context), other.components.badge);
    expect(ImpaktfullUiBarChartTheme.of(context), other.components.barChart);
    expect(ImpaktfullUiBottomActionsTheme.of(context),
        other.components.bottomActions);
    expect(ImpaktfullUiBottomNavigationItemTheme.of(context),
        other.components.bottomNavigationItem);
    expect(ImpaktfullUiBottomNavigationTheme.of(context),
        other.components.bottomNavigation);
    expect(
        ImpaktfullUiBottomSheetTheme.of(context), other.components.bottomSheet);
    expect(
        ImpaktfullUiBreadcrumbsTheme.of(context), other.components.breadcrumbs);
    expect(
        ImpaktfullUiButtonGroupTheme.of(context), other.components.buttonGroup);
    expect(ImpaktfullUiButtonTheme.of(context), other.components.button);
    expect(ImpaktfullUiCalendarTheme.of(context), other.components.calendar);
    expect(ImpaktfullUiCardTheme.of(context), other.components.card);
    expect(ImpaktfullUiCarouselTheme.of(context), other.components.carousel);
    expect(ImpaktfullUiChatTheme.of(context), other.components.chat);
    expect(ImpaktfullUiCheckboxListItemTheme.of(context),
        other.components.checkboxListItem);
    expect(ImpaktfullUiCheckboxTheme.of(context), other.components.checkbox);
    expect(ImpaktfullUiChipTheme.of(context), other.components.chip);
    expect(ImpaktfullUiCmsHeaderTheme.of(context), other.components.cmsHeader);
    expect(ImpaktfullUiColorInputFieldTheme.of(context),
        other.components.colorInputField);
    expect(
        ImpaktfullUiColorPickerTheme.of(context), other.components.colorPicker);
    expect(
        ImpaktfullUiCommandMenuTheme.of(context), other.components.commandMenu);
    expect(ImpaktfullUiConfettiTheme.of(context), other.components.confetti);
    expect(ImpaktfullUiDateInputFieldTheme.of(context),
        other.components.dateInputField);
    expect(
        ImpaktfullUiDatePickerTheme.of(context), other.components.datePicker);
    expect(ImpaktfullUiDateTimePickerTheme.of(context),
        other.components.dateTimePicker);
    expect(ImpaktfullUiDividerTheme.of(context), other.components.divider);
    expect(ImpaktfullUiDropdownTheme.of(context), other.components.dropdown);
    expect(
        ImpaktfullUiFilePickerTheme.of(context), other.components.filePicker);
    expect(ImpaktfullUiFloatingActionButtonTheme.of(context),
        other.components.floatingActionButton);
    expect(ImpaktfullUiFluidPaddingTheme.of(context),
        other.components.fluidPadding);
    expect(ImpaktfullUiGalleryTheme.of(context), other.components.gallery);
    expect(ImpaktfullUiGridViewTheme.of(context), other.components.gridView);
    expect(ImpaktfullUiHorizontalTabTheme.of(context),
        other.components.horizontalTab);
    expect(ImpaktfullUiHorizontalTabsTheme.of(context),
        other.components.horizontalTabs);
    expect(
        ImpaktfullUiIconButtonTheme.of(context), other.components.iconButton);
    expect(ImpaktfullUiImageCropTheme.of(context), other.components.imageCrop);
    expect(
        ImpaktfullUiInputFieldTheme.of(context), other.components.inputField);
    expect(ImpaktfullUiIntroductionTheme.of(context),
        other.components.introduction);
    expect(ImpaktfullUiKbdTheme.of(context), other.components.kbd);
    expect(ImpaktfullUiLineChartTheme.of(context), other.components.lineChart);
    expect(ImpaktfullUiListItemTheme.of(context), other.components.listItem);
    expect(ImpaktfullUiListViewTheme.of(context), other.components.listView);
    expect(ImpaktfullUiLoadingErrorDataTheme.of(context),
        other.components.loadingErrorData);
    expect(ImpaktfullUiLoadingIndicatorTheme.of(context),
        other.components.loadingIndicator);
    expect(ImpaktfullUiMarkdownTheme.of(context), other.components.markdown);
    expect(ImpaktfullUiMenuTheme.of(context), other.components.menu);
    expect(ImpaktfullUiMetricTheme.of(context), other.components.metric);
    expect(ImpaktfullUiModalTheme.of(context), other.components.modal);
    expect(ImpaktfullUiNavBarTheme.of(context), other.components.navBar);
    expect(ImpaktfullUiNetworkImageTheme.of(context),
        other.components.networkImage);
    expect(ImpaktfullUiNotificationBadgeTheme.of(context),
        other.components.notificationBadge);
    expect(ImpaktfullUiNotificationTheme.of(context),
        other.components.notification);
    expect(
        ImpaktfullUiNumberInputTheme.of(context), other.components.numberInput);
    expect(ImpaktfullUiOptionSelectorTheme.of(context),
        other.components.optionSelector);
    expect(
        ImpaktfullUiPaginationTheme.of(context), other.components.pagination);
    expect(ImpaktfullUiPasswordStrengthIndicatorTheme.of(context),
        other.components.passwordStrengthIndicator);
    expect(ImpaktfullUiPieChartTheme.of(context), other.components.pieChart);
    expect(ImpaktfullUiPinCodeTheme.of(context), other.components.pinCode);
    expect(
        ImpaktfullUiPlaceholderTheme.of(context), other.components.placeholder);
    expect(ImpaktfullUiPopoverTheme.of(context), other.components.popover);
    expect(ImpaktfullUiProgressIndicatorTheme.of(context),
        other.components.progressIndicator);
    expect(ImpaktfullUiRadioButtonListItemTheme.of(context),
        other.components.radioButtonListItem);
    expect(
        ImpaktfullUiRadioButtonTheme.of(context), other.components.radioButton);
    expect(
        ImpaktfullUiRangeSliderTheme.of(context), other.components.rangeSlider);
    expect(ImpaktfullUiRatingTheme.of(context), other.components.rating);
    expect(ImpaktfullUiRefreshIndicatorTheme.of(context),
        other.components.refreshIndicator);
    expect(ImpaktfullUiResponsiveLayoutTheme.of(context),
        other.components.responsiveLayout);
    expect(ImpaktfullUiScreenTheme.of(context), other.components.screen);
    expect(ImpaktfullUiSectionTitleTheme.of(context),
        other.components.sectionTitle);
    expect(ImpaktfullUiSegmentedControlTheme.of(context),
        other.components.segmentedControl);
    expect(ImpaktfullUiSelectableListItemTheme.of(context),
        other.components.selectableListItem);
    expect(ImpaktfullUiSeparatedColumnTheme.of(context),
        other.components.separatedColumn);
    expect(ImpaktfullUiSidebarNavigationItemTheme.of(context),
        other.components.sidebarNavigationItem);
    expect(ImpaktfullUiSidebarNavigationTheme.of(context),
        other.components.sidebarNavigation);
    expect(ImpaktfullUiSimpleListItemTheme.of(context),
        other.components.simpleListItem);
    expect(ImpaktfullUiSkeletonTheme.of(context), other.components.skeleton);
    expect(ImpaktfullUiSliderTheme.of(context), other.components.slider);
    expect(ImpaktfullUiSnackyConfiguratorTheme.of(context),
        other.components.snackyConfigurator);
    expect(ImpaktfullUiStepperTheme.of(context), other.components.stepper);
    expect(ImpaktfullUiSwitchListItemTheme.of(context),
        other.components.switchListItem);
    expect(ImpaktfullUiSwitchTheme.of(context), other.components.switchTheme);
    expect(
        ImpaktfullUiTabBarItemTheme.of(context), other.components.tabBarItem);
    expect(ImpaktfullUiTabBarTheme.of(context), other.components.tabBar);
    expect(ImpaktfullUiTableHeaderItemTheme.of(context),
        other.components.tableHeaderItem);
    expect(
        ImpaktfullUiTableHeaderTheme.of(context), other.components.tableHeader);
    expect(ImpaktfullUiTableRowItemTheme.of(context),
        other.components.tableRowItem);
    expect(ImpaktfullUiTableRowTheme.of(context), other.components.tableRow);
    expect(ImpaktfullUiTableTheme.of(context), other.components.table);
    expect(ImpaktfullUiTagInputFieldTheme.of(context),
        other.components.tagInputField);
    expect(
        ImpaktfullUiTimePickerTheme.of(context), other.components.timePicker);
    expect(ImpaktfullUiTooltipTheme.of(context), other.components.tooltip);
    expect(ImpaktfullUiTouchFeedbackTheme.of(context),
        other.components.touchFeedback);
    expect(ImpaktfullUiUnifiedScreenLayoutTheme.of(context),
        other.components.unifiedScreenLayout);
    expect(ImpaktfullUiVirtualKeyboardTheme.of(context),
        other.components.virtualKeyboard);
    expect(ImpaktfullUiWysiwygTheme.of(context), other.components.wysiwyg);
  });
}
