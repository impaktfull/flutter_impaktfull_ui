import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';

// ImpaktfullUiComponentsTheme can be created without the component themes
// that were added after it was published: they default to the theme of
// `ImpaktfullUiTheme.getDefault()` or to the fallback of the component.
void main() {
  final defaults = ImpaktfullUiTheme.getDefault().components;

  ImpaktfullUiComponentsTheme withoutOptionalThemes() =>
      ImpaktfullUiComponentsTheme(
        accordion: defaults.accordion,
        avatar: defaults.avatar,
        autoComplete: defaults.autoComplete,
        badge: defaults.badge,
        bbLicenses: defaults.bbLicenses,
        bottomActions: defaults.bottomActions,
        bottomNavigation: defaults.bottomNavigation,
        bottomNavigationItem: defaults.bottomNavigationItem,
        bottomSheet: defaults.bottomSheet,
        button: defaults.button,
        calendar: defaults.calendar,
        card: defaults.card,
        chat: defaults.chat,
        checkbox: defaults.checkbox,
        cmsHeader: defaults.cmsHeader,
        colorPicker: defaults.colorPicker,
        colorInputField: defaults.colorInputField,
        commandMenu: defaults.commandMenu,
        confetti: defaults.confetti,
        dateInputField: defaults.dateInputField,
        datePicker: defaults.datePicker,
        dateTimePicker: defaults.dateTimePicker,
        divider: defaults.divider,
        dropdown: defaults.dropdown,
        filePicker: defaults.filePicker,
        floatingActionButton: defaults.floatingActionButton,
        fluidPadding: defaults.fluidPadding,
        gridView: defaults.gridView,
        gallery: defaults.gallery,
        horizontalTab: defaults.horizontalTab,
        horizontalTabs: defaults.horizontalTabs,
        imageCrop: defaults.imageCrop,
        inputField: defaults.inputField,
        introduction: defaults.introduction,
        lineChart: defaults.lineChart,
        listItem: defaults.listItem,
        listView: defaults.listView,
        loadingErrorData: defaults.loadingErrorData,
        loadingIndicator: defaults.loadingIndicator,
        markdown: defaults.markdown,
        metric: defaults.metric,
        modal: defaults.modal,
        navBar: defaults.navBar,
        networkImage: defaults.networkImage,
        notification: defaults.notification,
        notificationBadge: defaults.notificationBadge,
        numberInput: defaults.numberInput,
        optionSelector: defaults.optionSelector,
        pagination: defaults.pagination,
        passwordStrengthIndicator: defaults.passwordStrengthIndicator,
        pinCode: defaults.pinCode,
        placeholder: defaults.placeholder,
        progressIndicator: defaults.progressIndicator,
        radioButton: defaults.radioButton,
        radioButtonListItem: defaults.radioButtonListItem,
        refreshIndicator: defaults.refreshIndicator,
        responsiveLayout: defaults.responsiveLayout,
        screen: defaults.screen,
        sectionTitle: defaults.sectionTitle,
        segmentedControl: defaults.segmentedControl,
        selectableListItem: defaults.selectableListItem,
        separatedColumn: defaults.separatedColumn,
        sidebarNavigation: defaults.sidebarNavigation,
        sidebarNavigationItem: defaults.sidebarNavigationItem,
        simpleListItem: defaults.simpleListItem,
        skeleton: defaults.skeleton,
        slider: defaults.slider,
        snackyConfigurator: defaults.snackyConfigurator,
        stepper: defaults.stepper,
        switchTheme: defaults.switchTheme,
        switchListItem: defaults.switchListItem,
        tabBar: defaults.tabBar,
        tabBarItem: defaults.tabBarItem,
        table: defaults.table,
        tableHeader: defaults.tableHeader,
        tableHeaderItem: defaults.tableHeaderItem,
        tableRow: defaults.tableRow,
        tableRowItem: defaults.tableRowItem,
        timePicker: defaults.timePicker,
        tooltip: defaults.tooltip,
        unifiedScreenLayout: defaults.unifiedScreenLayout,
        virtualKeyboard: defaults.virtualKeyboard,
        wysiwyg: defaults.wysiwyg,
        carousel: defaults.carousel,
        checkboxListItem: defaults.checkboxListItem,
      );

  test('the optional component themes default to those of getDefault', () {
    final components = withoutOptionalThemes();
    expect(components.actionMenu, defaults.actionMenu);
    expect(components.barChart, defaults.barChart);
    expect(components.menu, defaults.menu);
    expect(components.pieChart, defaults.pieChart);
    expect(components.popover, defaults.popover);
  });

  test('the other optional component themes default to their fallback', () {
    final components = withoutOptionalThemes();
    expect(components.breadcrumbs, ImpaktfullUiBreadcrumbsTheme.fallback);
    expect(components.buttonGroup, ImpaktfullUiButtonGroupTheme.fallback);
    expect(components.chip, ImpaktfullUiChipTheme.fallback);
    expect(components.iconButton, ImpaktfullUiIconButtonTheme.fallback);
    expect(components.kbd, ImpaktfullUiKbdTheme.fallback);
    expect(components.rangeSlider, ImpaktfullUiRangeSliderTheme.fallback);
    expect(components.rating, ImpaktfullUiRatingTheme.fallback);
    expect(components.tagInputField, ImpaktfullUiTagInputFieldTheme.fallback);
    expect(components.touchFeedback, ImpaktfullUiTouchFeedbackTheme.fallback);
  });

  test('the given component themes are kept', () {
    final components = withoutOptionalThemes();
    expect(components.button, same(defaults.button));
    expect(components.carousel, same(defaults.carousel));
    expect(components.checkboxListItem, same(defaults.checkboxListItem));
  });
}
