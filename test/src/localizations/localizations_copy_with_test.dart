import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/localization/localization_configurator.dart';

// Every localizations class: `copyWith` without arguments keeps every text,
// every parameter of `copyWith` sets its own text, `ImpaktfullUiLocalizations`
// passes each of them to the app, and the `of` of every class returns the one
// of the app.

void main() {
  String accessibilityNotificationCount(int count) =>
      'custom notificationCount';
  String accessibilityNotificationText(String text) =>
      'custom notificationText';
  String accessibilityStepLabel(int step, int amountOfSteps) =>
      'custom stepLabel';
  String accessibilityLineChartSummary(int amountOfLines, int amountOfPoints) =>
      'custom lineChartSummary';
  String accessibilitySlideLabel(int slide, int amountOfSlides) =>
      'custom slideLabel';
  final accessibility = const ImpaktfullUiAccessibilityLocalizations().copyWith(
    loading: 'custom loading',
    progress: 'custom progress',
    notificationCount: accessibilityNotificationCount,
    notificationText: accessibilityNotificationText,
    newNotification: 'custom newNotification',
    stepLabel: accessibilityStepLabel,
    stepCompleted: 'custom stepCompleted',
    stepCurrent: 'custom stepCurrent',
    lineChartSummary: accessibilityLineChartSummary,
    slideLabel: accessibilitySlideLabel,
    remove: 'custom remove',
    commandMenu: 'custom commandMenu',
    close: 'custom close',
    moreOptions: 'custom moreOptions',
    showPassword: 'custom showPassword',
    hidePassword: 'custom hidePassword',
    backToEditing: 'custom backToEditing',
    reset: 'custom reset',
    unavailableDate: 'custom unavailableDate',
    add: 'custom add',
  );
  test('ImpaktfullUiAccessibilityLocalizations.copyWith', () {
    const defaults = ImpaktfullUiAccessibilityLocalizations();
    final kept = defaults.copyWith();
    expect(kept.loading, defaults.loading);
    expect(kept.progress, defaults.progress);
    expect(kept.notificationCount, defaults.notificationCount);
    expect(kept.notificationText, defaults.notificationText);
    expect(kept.newNotification, defaults.newNotification);
    expect(kept.stepLabel, defaults.stepLabel);
    expect(kept.stepCompleted, defaults.stepCompleted);
    expect(kept.stepCurrent, defaults.stepCurrent);
    expect(kept.lineChartSummary, defaults.lineChartSummary);
    expect(kept.slideLabel, defaults.slideLabel);
    expect(kept.remove, defaults.remove);
    expect(kept.commandMenu, defaults.commandMenu);
    expect(kept.close, defaults.close);
    expect(kept.moreOptions, defaults.moreOptions);
    expect(kept.showPassword, defaults.showPassword);
    expect(kept.hidePassword, defaults.hidePassword);
    expect(kept.backToEditing, defaults.backToEditing);
    expect(kept.reset, defaults.reset);
    expect(kept.unavailableDate, defaults.unavailableDate);
    expect(kept.add, defaults.add);
    final copy = accessibility;
    expect(copy.loading, 'custom loading');
    expect(copy.progress, 'custom progress');
    expect(copy.notificationCount, same(accessibilityNotificationCount));
    expect(copy.notificationText, same(accessibilityNotificationText));
    expect(copy.newNotification, 'custom newNotification');
    expect(copy.stepLabel, same(accessibilityStepLabel));
    expect(copy.stepCompleted, 'custom stepCompleted');
    expect(copy.stepCurrent, 'custom stepCurrent');
    expect(copy.lineChartSummary, same(accessibilityLineChartSummary));
    expect(copy.slideLabel, same(accessibilitySlideLabel));
    expect(copy.remove, 'custom remove');
    expect(copy.commandMenu, 'custom commandMenu');
    expect(copy.close, 'custom close');
    expect(copy.moreOptions, 'custom moreOptions');
    expect(copy.showPassword, 'custom showPassword');
    expect(copy.hidePassword, 'custom hidePassword');
    expect(copy.backToEditing, 'custom backToEditing');
    expect(copy.reset, 'custom reset');
    expect(copy.unavailableDate, 'custom unavailableDate');
    expect(copy.add, 'custom add');
  });
  String barChartBarLabel(String category, String series, String value) =>
      'custom barLabel';
  String barChartSummary(int amountOfSeries, int amountOfCategories) =>
      'custom summary';
  final barChart = const ImpaktfullUiBarChartLocalizations().copyWith(
    barLabel: barChartBarLabel,
    summary: barChartSummary,
  );
  test('ImpaktfullUiBarChartLocalizations.copyWith', () {
    const defaults = ImpaktfullUiBarChartLocalizations();
    final kept = defaults.copyWith();
    expect(kept.barLabel, defaults.barLabel);
    expect(kept.summary, defaults.summary);
    final copy = barChart;
    expect(copy.barLabel, same(barChartBarLabel));
    expect(copy.summary, same(barChartSummary));
  });

  final breadcrumbs = const ImpaktfullUiBreadcrumbsLocalizations().copyWith(
    breadcrumbs: 'custom breadcrumbs',
    currentPage: 'custom currentPage',
    showAll: 'custom showAll',
  );
  test('ImpaktfullUiBreadcrumbsLocalizations.copyWith', () {
    const defaults = ImpaktfullUiBreadcrumbsLocalizations();
    final kept = defaults.copyWith();
    expect(kept.breadcrumbs, defaults.breadcrumbs);
    expect(kept.currentPage, defaults.currentPage);
    expect(kept.showAll, defaults.showAll);
    final copy = breadcrumbs;
    expect(copy.breadcrumbs, 'custom breadcrumbs');
    expect(copy.currentPage, 'custom currentPage');
    expect(copy.showAll, 'custom showAll');
  });

  final bbForgetPassword =
      const ImpaktfullUiBBForgetPasswordLocalizations().copyWith(
    title: 'custom title',
    subtitle: 'custom subtitle',
    emailInputLabel: 'custom emailInputLabel',
    emailInputPlaceholder: 'custom emailInputPlaceholder',
    resetPasswordBtn: 'custom resetPasswordBtn',
    backToLoginBtn: 'custom backToLoginBtn',
  );
  test('ImpaktfullUiBBForgetPasswordLocalizations.copyWith', () {
    const defaults = ImpaktfullUiBBForgetPasswordLocalizations();
    final kept = defaults.copyWith();
    expect(kept.title, defaults.title);
    expect(kept.subtitle, defaults.subtitle);
    expect(kept.emailInputLabel, defaults.emailInputLabel);
    expect(kept.emailInputPlaceholder, defaults.emailInputPlaceholder);
    expect(kept.resetPasswordBtn, defaults.resetPasswordBtn);
    expect(kept.backToLoginBtn, defaults.backToLoginBtn);
    final copy = bbForgetPassword;
    expect(copy.title, 'custom title');
    expect(copy.subtitle, 'custom subtitle');
    expect(copy.emailInputLabel, 'custom emailInputLabel');
    expect(copy.emailInputPlaceholder, 'custom emailInputPlaceholder');
    expect(copy.resetPasswordBtn, 'custom resetPasswordBtn');
    expect(copy.backToLoginBtn, 'custom backToLoginBtn');
  });

  final bbLicenses = const ImpaktfullUiBBLicensesLocalizations().copyWith(
    title: 'custom title',
    searchTooltip: 'custom searchTooltip',
    searchPlaceholder: 'custom searchPlaceholder',
    noLicensesFound: 'custom noLicensesFound',
  );
  test('ImpaktfullUiBBLicensesLocalizations.copyWith', () {
    const defaults = ImpaktfullUiBBLicensesLocalizations();
    final kept = defaults.copyWith();
    expect(kept.title, defaults.title);
    expect(kept.searchTooltip, defaults.searchTooltip);
    expect(kept.searchPlaceholder, defaults.searchPlaceholder);
    expect(kept.noLicensesFound, defaults.noLicensesFound);
    final copy = bbLicenses;
    expect(copy.title, 'custom title');
    expect(copy.searchTooltip, 'custom searchTooltip');
    expect(copy.searchPlaceholder, 'custom searchPlaceholder');
    expect(copy.noLicensesFound, 'custom noLicensesFound');
  });

  final bbLogin = const ImpaktfullUiBBLoginLocalizations().copyWith(
    title: 'custom title',
    subtitle: 'custom subtitle',
    emailInputLabel: 'custom emailInputLabel',
    emailInputPlaceholder: 'custom emailInputPlaceholder',
    passwordInputLabel: 'custom passwordInputLabel',
    passwordInputPlaceholder: 'custom passwordInputPlaceholder',
    loginBtn: 'custom loginBtn',
    createNewAccountBtn: 'custom createNewAccountBtn',
  );
  test('ImpaktfullUiBBLoginLocalizations.copyWith', () {
    const defaults = ImpaktfullUiBBLoginLocalizations();
    final kept = defaults.copyWith();
    expect(kept.title, defaults.title);
    expect(kept.subtitle, defaults.subtitle);
    expect(kept.emailInputLabel, defaults.emailInputLabel);
    expect(kept.emailInputPlaceholder, defaults.emailInputPlaceholder);
    expect(kept.passwordInputLabel, defaults.passwordInputLabel);
    expect(kept.passwordInputPlaceholder, defaults.passwordInputPlaceholder);
    expect(kept.loginBtn, defaults.loginBtn);
    expect(kept.createNewAccountBtn, defaults.createNewAccountBtn);
    final copy = bbLogin;
    expect(copy.title, 'custom title');
    expect(copy.subtitle, 'custom subtitle');
    expect(copy.emailInputLabel, 'custom emailInputLabel');
    expect(copy.emailInputPlaceholder, 'custom emailInputPlaceholder');
    expect(copy.passwordInputLabel, 'custom passwordInputLabel');
    expect(copy.passwordInputPlaceholder, 'custom passwordInputPlaceholder');
    expect(copy.loginBtn, 'custom loginBtn');
    expect(copy.createNewAccountBtn, 'custom createNewAccountBtn');
  });

  final bbNotFound = const ImpaktfullUiBBNotFoundLocalizations().copyWith(
    title: 'custom title',
    subtitle: 'custom subtitle',
  );
  test('ImpaktfullUiBBNotFoundLocalizations.copyWith', () {
    const defaults = ImpaktfullUiBBNotFoundLocalizations();
    final kept = defaults.copyWith();
    expect(kept.title, defaults.title);
    expect(kept.subtitle, defaults.subtitle);
    final copy = bbNotFound;
    expect(copy.title, 'custom title');
    expect(copy.subtitle, 'custom subtitle');
  });

  final bbRegister = const ImpaktfullUiBBRegisterLocalizations().copyWith(
    title: 'custom title',
    subtitle: 'custom subtitle',
    emailInputLabel: 'custom emailInputLabel',
    emailInputPlaceholder: 'custom emailInputPlaceholder',
    passwordInputLabel: 'custom passwordInputLabel',
    passwordInputPlaceholder: 'custom passwordInputPlaceholder',
    registerBtn: 'custom registerBtn',
    backToLoginBtn: 'custom backToLoginBtn',
  );
  test('ImpaktfullUiBBRegisterLocalizations.copyWith', () {
    const defaults = ImpaktfullUiBBRegisterLocalizations();
    final kept = defaults.copyWith();
    expect(kept.title, defaults.title);
    expect(kept.subtitle, defaults.subtitle);
    expect(kept.emailInputLabel, defaults.emailInputLabel);
    expect(kept.emailInputPlaceholder, defaults.emailInputPlaceholder);
    expect(kept.passwordInputLabel, defaults.passwordInputLabel);
    expect(kept.passwordInputPlaceholder, defaults.passwordInputPlaceholder);
    expect(kept.registerBtn, defaults.registerBtn);
    expect(kept.backToLoginBtn, defaults.backToLoginBtn);
    final copy = bbRegister;
    expect(copy.title, 'custom title');
    expect(copy.subtitle, 'custom subtitle');
    expect(copy.emailInputLabel, 'custom emailInputLabel');
    expect(copy.emailInputPlaceholder, 'custom emailInputPlaceholder');
    expect(copy.passwordInputLabel, 'custom passwordInputLabel');
    expect(copy.passwordInputPlaceholder, 'custom passwordInputPlaceholder');
    expect(copy.registerBtn, 'custom registerBtn');
    expect(copy.backToLoginBtn, 'custom backToLoginBtn');
  });

  final bbVerifyRegisterCode =
      const ImpaktfullUiBBVerifyRegisterCodeLocalizations().copyWith(
    title: 'custom title',
    subtitle: 'custom subtitle',
    codeInputLabel: 'custom codeInputLabel',
    codeInputPlaceholder: 'custom codeInputPlaceholder',
    verifyBtn: 'custom verifyBtn',
    backBtn: 'custom backBtn',
  );
  test('ImpaktfullUiBBVerifyRegisterCodeLocalizations.copyWith', () {
    const defaults = ImpaktfullUiBBVerifyRegisterCodeLocalizations();
    final kept = defaults.copyWith();
    expect(kept.title, defaults.title);
    expect(kept.subtitle, defaults.subtitle);
    expect(kept.codeInputLabel, defaults.codeInputLabel);
    expect(kept.codeInputPlaceholder, defaults.codeInputPlaceholder);
    expect(kept.verifyBtn, defaults.verifyBtn);
    expect(kept.backBtn, defaults.backBtn);
    final copy = bbVerifyRegisterCode;
    expect(copy.title, 'custom title');
    expect(copy.subtitle, 'custom subtitle');
    expect(copy.codeInputLabel, 'custom codeInputLabel');
    expect(copy.codeInputPlaceholder, 'custom codeInputPlaceholder');
    expect(copy.verifyBtn, 'custom verifyBtn');
    expect(copy.backBtn, 'custom backBtn');
  });
  String calendarMultiDayProgress(int day, int amountOfDays) =>
      'custom multiDayProgress';
  final calendar = const ImpaktfullUiCalendarLocalizations().copyWith(
    todayBtn: 'custom todayBtn',
    allDay: 'custom allDay',
    multiDayProgress: calendarMultiDayProgress,
    noEventsFound: 'custom noEventsFound',
    previousWeek: 'custom previousWeek',
    nextWeek: 'custom nextWeek',
  );
  test('ImpaktfullUiCalendarLocalizations.copyWith', () {
    const defaults = ImpaktfullUiCalendarLocalizations();
    final kept = defaults.copyWith();
    expect(kept.todayBtn, defaults.todayBtn);
    expect(kept.allDay, defaults.allDay);
    expect(kept.multiDayProgress, defaults.multiDayProgress);
    expect(kept.noEventsFound, defaults.noEventsFound);
    expect(kept.previousWeek, defaults.previousWeek);
    expect(kept.nextWeek, defaults.nextWeek);
    final copy = calendar;
    expect(copy.todayBtn, 'custom todayBtn');
    expect(copy.allDay, 'custom allDay');
    expect(copy.multiDayProgress, same(calendarMultiDayProgress));
    expect(copy.noEventsFound, 'custom noEventsFound');
    expect(copy.previousWeek, 'custom previousWeek');
    expect(copy.nextWeek, 'custom nextWeek');
  });
  String chatTypingLabel(String? senderName) => 'custom typingLabel';
  final chat = const ImpaktfullUiChatLocalizations().copyWith(
    typingLabel: chatTypingLabel,
  );
  test('ImpaktfullUiChatLocalizations.copyWith', () {
    const defaults = ImpaktfullUiChatLocalizations();
    final kept = defaults.copyWith();
    expect(kept.typingLabel, defaults.typingLabel);
    final copy = chat;
    expect(copy.typingLabel, same(chatTypingLabel));
  });

  final cmsHeader = const ImpaktfullUiCmsHeaderLocalizations().copyWith(
    backTooltip: 'custom backTooltip',
    drawerOpenTooltip: 'custom drawerOpenTooltip',
    drawerCloseTooltip: 'custom drawerCloseTooltip',
  );
  test('ImpaktfullUiCmsHeaderLocalizations.copyWith', () {
    const defaults = ImpaktfullUiCmsHeaderLocalizations();
    final kept = defaults.copyWith();
    expect(kept.backTooltip, defaults.backTooltip);
    expect(kept.drawerOpenTooltip, defaults.drawerOpenTooltip);
    expect(kept.drawerCloseTooltip, defaults.drawerCloseTooltip);
    final copy = cmsHeader;
    expect(copy.backTooltip, 'custom backTooltip');
    expect(copy.drawerOpenTooltip, 'custom drawerOpenTooltip');
    expect(copy.drawerCloseTooltip, 'custom drawerCloseTooltip');
  });

  final colorInputField =
      const ImpaktfullUiColorInputFieldLocalizations().copyWith(
    colorPickerTitle: 'custom colorPickerTitle',
  );
  test('ImpaktfullUiColorInputFieldLocalizations.copyWith', () {
    const defaults = ImpaktfullUiColorInputFieldLocalizations();
    final kept = defaults.copyWith();
    expect(kept.colorPickerTitle, defaults.colorPickerTitle);
    final copy = colorInputField;
    expect(copy.colorPickerTitle, 'custom colorPickerTitle');
  });

  final datePicker = const ImpaktfullUiDatePickerLocalizations().copyWith(
    selectYearTitle: 'custom selectYearTitle',
    cancelBtn: 'custom cancelBtn',
    applyBtn: 'custom applyBtn',
    noDays: 'custom noDays',
  );
  test('ImpaktfullUiDatePickerLocalizations.copyWith', () {
    const defaults = ImpaktfullUiDatePickerLocalizations();
    final kept = defaults.copyWith();
    expect(kept.selectYearTitle, defaults.selectYearTitle);
    expect(kept.cancelBtn, defaults.cancelBtn);
    expect(kept.applyBtn, defaults.applyBtn);
    expect(kept.noDays, defaults.noDays);
    final copy = datePicker;
    expect(copy.selectYearTitle, 'custom selectYearTitle');
    expect(copy.cancelBtn, 'custom cancelBtn');
    expect(copy.applyBtn, 'custom applyBtn');
    expect(copy.noDays, 'custom noDays');
  });

  final dateTimePicker =
      const ImpaktfullUiDateTimePickerLocalizations().copyWith(
    cancelBtn: 'custom cancelBtn',
    applyBtn: 'custom applyBtn',
  );
  test('ImpaktfullUiDateTimePickerLocalizations.copyWith', () {
    const defaults = ImpaktfullUiDateTimePickerLocalizations();
    final kept = defaults.copyWith();
    expect(kept.cancelBtn, defaults.cancelBtn);
    expect(kept.applyBtn, defaults.applyBtn);
    final copy = dateTimePicker;
    expect(copy.cancelBtn, 'custom cancelBtn');
    expect(copy.applyBtn, 'custom applyBtn');
  });

  final filePicker = const ImpaktfullUiFilePickerLocalizations().copyWith(
    uploadFailed: 'custom uploadFailed',
    retryBtn: 'custom retryBtn',
    deleteFile: 'custom deleteFile',
  );
  test('ImpaktfullUiFilePickerLocalizations.copyWith', () {
    const defaults = ImpaktfullUiFilePickerLocalizations();
    final kept = defaults.copyWith();
    expect(kept.uploadFailed, defaults.uploadFailed);
    expect(kept.retryBtn, defaults.retryBtn);
    expect(kept.deleteFile, defaults.deleteFile);
    final copy = filePicker;
    expect(copy.uploadFailed, 'custom uploadFailed');
    expect(copy.retryBtn, 'custom retryBtn');
    expect(copy.deleteFile, 'custom deleteFile');
  });

  final gallery = const ImpaktfullUiGalleryLocalizations().copyWith(
    closeFullscreenTooltip: 'custom closeFullscreenTooltip',
    previousTooltip: 'custom previousTooltip',
    nextTooltip: 'custom nextTooltip',
  );
  test('ImpaktfullUiGalleryLocalizations.copyWith', () {
    const defaults = ImpaktfullUiGalleryLocalizations();
    final kept = defaults.copyWith();
    expect(kept.closeFullscreenTooltip, defaults.closeFullscreenTooltip);
    expect(kept.previousTooltip, defaults.previousTooltip);
    expect(kept.nextTooltip, defaults.nextTooltip);
    final copy = gallery;
    expect(copy.closeFullscreenTooltip, 'custom closeFullscreenTooltip');
    expect(copy.previousTooltip, 'custom previousTooltip');
    expect(copy.nextTooltip, 'custom nextTooltip');
  });

  final gridView = const ImpaktfullUiGridViewLocalizations().copyWith(
    refreshBtnLabel: 'custom refreshBtnLabel',
  );
  test('ImpaktfullUiGridViewLocalizations.copyWith', () {
    const defaults = ImpaktfullUiGridViewLocalizations();
    final kept = defaults.copyWith();
    expect(kept.refreshBtnLabel, defaults.refreshBtnLabel);
    final copy = gridView;
    expect(copy.refreshBtnLabel, 'custom refreshBtnLabel');
  });

  final introduction = const ImpaktfullUiIntroductionLocalizations().copyWith(
    nextBtn: 'custom nextBtn',
    skipBtn: 'custom skipBtn',
    doneBtn: 'custom doneBtn',
  );
  test('ImpaktfullUiIntroductionLocalizations.copyWith', () {
    const defaults = ImpaktfullUiIntroductionLocalizations();
    final kept = defaults.copyWith();
    expect(kept.nextBtn, defaults.nextBtn);
    expect(kept.skipBtn, defaults.skipBtn);
    expect(kept.doneBtn, defaults.doneBtn);
    final copy = introduction;
    expect(copy.nextBtn, 'custom nextBtn');
    expect(copy.skipBtn, 'custom skipBtn');
    expect(copy.doneBtn, 'custom doneBtn');
  });
  String kbdShortcutLabel(List<String> keys) => 'custom shortcutLabel';
  final kbd = const ImpaktfullUiKbdLocalizations().copyWith(
    alt: 'custom alt',
    arrowDown: 'custom arrowDown',
    arrowLeft: 'custom arrowLeft',
    arrowRight: 'custom arrowRight',
    arrowUp: 'custom arrowUp',
    backspace: 'custom backspace',
    command: 'custom command',
    control: 'custom control',
    controlKey: 'custom controlKey',
    delete: 'custom delete',
    deleteKey: 'custom deleteKey',
    enter: 'custom enter',
    escape: 'custom escape',
    escapeKey: 'custom escapeKey',
    meta: 'custom meta',
    option: 'custom option',
    shortcutLabel: kbdShortcutLabel,
    shift: 'custom shift',
    space: 'custom space',
    tab: 'custom tab',
  );
  test('ImpaktfullUiKbdLocalizations.copyWith', () {
    const defaults = ImpaktfullUiKbdLocalizations();
    final kept = defaults.copyWith();
    expect(kept.alt, defaults.alt);
    expect(kept.arrowDown, defaults.arrowDown);
    expect(kept.arrowLeft, defaults.arrowLeft);
    expect(kept.arrowRight, defaults.arrowRight);
    expect(kept.arrowUp, defaults.arrowUp);
    expect(kept.backspace, defaults.backspace);
    expect(kept.command, defaults.command);
    expect(kept.control, defaults.control);
    expect(kept.controlKey, defaults.controlKey);
    expect(kept.delete, defaults.delete);
    expect(kept.deleteKey, defaults.deleteKey);
    expect(kept.enter, defaults.enter);
    expect(kept.escape, defaults.escape);
    expect(kept.escapeKey, defaults.escapeKey);
    expect(kept.meta, defaults.meta);
    expect(kept.option, defaults.option);
    expect(kept.shortcutLabel, defaults.shortcutLabel);
    expect(kept.shift, defaults.shift);
    expect(kept.space, defaults.space);
    expect(kept.tab, defaults.tab);
    final copy = kbd;
    expect(copy.alt, 'custom alt');
    expect(copy.arrowDown, 'custom arrowDown');
    expect(copy.arrowLeft, 'custom arrowLeft');
    expect(copy.arrowRight, 'custom arrowRight');
    expect(copy.arrowUp, 'custom arrowUp');
    expect(copy.backspace, 'custom backspace');
    expect(copy.command, 'custom command');
    expect(copy.control, 'custom control');
    expect(copy.controlKey, 'custom controlKey');
    expect(copy.delete, 'custom delete');
    expect(copy.deleteKey, 'custom deleteKey');
    expect(copy.enter, 'custom enter');
    expect(copy.escape, 'custom escape');
    expect(copy.escapeKey, 'custom escapeKey');
    expect(copy.meta, 'custom meta');
    expect(copy.option, 'custom option');
    expect(copy.shortcutLabel, same(kbdShortcutLabel));
    expect(copy.shift, 'custom shift');
    expect(copy.space, 'custom space');
    expect(copy.tab, 'custom tab');
  });

  final listView = const ImpaktfullUiListViewLocalizations().copyWith(
    refreshBtnLabel: 'custom refreshBtnLabel',
  );
  test('ImpaktfullUiListViewLocalizations.copyWith', () {
    const defaults = ImpaktfullUiListViewLocalizations();
    final kept = defaults.copyWith();
    expect(kept.refreshBtnLabel, defaults.refreshBtnLabel);
    final copy = listView;
    expect(copy.refreshBtnLabel, 'custom refreshBtnLabel');
  });
  String masterDetailBreadcrumb(String? title, String subtitle) =>
      'custom breadcrumb';
  final masterDetail = const ImpaktfullUiMasterDetailLocalizations().copyWith(
    breadcrumb: masterDetailBreadcrumb,
  );
  test('ImpaktfullUiMasterDetailLocalizations.copyWith', () {
    const defaults = ImpaktfullUiMasterDetailLocalizations();
    final kept = defaults.copyWith();
    expect(kept.breadcrumb, defaults.breadcrumb);
    final copy = masterDetail;
    expect(copy.breadcrumb, same(masterDetailBreadcrumb));
  });

  final menu = const ImpaktfullUiMenuLocalizations().copyWith(
    moreOptions: 'custom moreOptions',
    showMenu: 'custom showMenu',
  );
  test('ImpaktfullUiMenuLocalizations.copyWith', () {
    const defaults = ImpaktfullUiMenuLocalizations();
    final kept = defaults.copyWith();
    expect(kept.moreOptions, defaults.moreOptions);
    expect(kept.showMenu, defaults.showMenu);
    final copy = menu;
    expect(copy.moreOptions, 'custom moreOptions');
    expect(copy.showMenu, 'custom showMenu');
  });

  final navBar = const ImpaktfullUiNavBarLocalizations().copyWith(
    backTooltip: 'custom backTooltip',
    closeTooltip: 'custom closeTooltip',
    drawerOpenTooltip: 'custom drawerOpenTooltip',
    drawerCloseTooltip: 'custom drawerCloseTooltip',
  );
  test('ImpaktfullUiNavBarLocalizations.copyWith', () {
    const defaults = ImpaktfullUiNavBarLocalizations();
    final kept = defaults.copyWith();
    expect(kept.backTooltip, defaults.backTooltip);
    expect(kept.closeTooltip, defaults.closeTooltip);
    expect(kept.drawerOpenTooltip, defaults.drawerOpenTooltip);
    expect(kept.drawerCloseTooltip, defaults.drawerCloseTooltip);
    final copy = navBar;
    expect(copy.backTooltip, 'custom backTooltip');
    expect(copy.closeTooltip, 'custom closeTooltip');
    expect(copy.drawerOpenTooltip, 'custom drawerOpenTooltip');
    expect(copy.drawerCloseTooltip, 'custom drawerCloseTooltip');
  });

  final optionSelector =
      const ImpaktfullUiOptionSelectorLocalizations().copyWith(
    noOptions: 'custom noOptions',
  );
  test('ImpaktfullUiOptionSelectorLocalizations.copyWith', () {
    const defaults = ImpaktfullUiOptionSelectorLocalizations();
    final kept = defaults.copyWith();
    expect(kept.noOptions, defaults.noOptions);
    final copy = optionSelector;
    expect(copy.noOptions, 'custom noOptions');
  });
  String paginationPageLabel(int page, int amountOfPages) => 'custom pageLabel';
  final pagination = const ImpaktfullUiPaginationLocalizations().copyWith(
    pageLabel: paginationPageLabel,
    previousPage: 'custom previousPage',
    nextPage: 'custom nextPage',
  );
  test('ImpaktfullUiPaginationLocalizations.copyWith', () {
    const defaults = ImpaktfullUiPaginationLocalizations();
    final kept = defaults.copyWith();
    expect(kept.pageLabel, defaults.pageLabel);
    expect(kept.previousPage, defaults.previousPage);
    expect(kept.nextPage, defaults.nextPage);
    final copy = pagination;
    expect(copy.pageLabel, same(paginationPageLabel));
    expect(copy.previousPage, 'custom previousPage');
    expect(copy.nextPage, 'custom nextPage');
  });
  String pieChartSummary(int amountOfSegments) => 'custom summary';
  final pieChart = const ImpaktfullUiPieChartLocalizations().copyWith(
    summary: pieChartSummary,
  );
  test('ImpaktfullUiPieChartLocalizations.copyWith', () {
    const defaults = ImpaktfullUiPieChartLocalizations();
    final kept = defaults.copyWith();
    expect(kept.summary, defaults.summary);
    final copy = pieChart;
    expect(copy.summary, same(pieChartSummary));
  });
  String rangeSliderEndThumbLabel(String? label) => 'custom endThumbLabel';
  String rangeSliderStartThumbLabel(String? label) => 'custom startThumbLabel';
  final rangeSlider = const ImpaktfullUiRangeSliderLocalizations().copyWith(
    endThumbLabel: rangeSliderEndThumbLabel,
    startThumbLabel: rangeSliderStartThumbLabel,
  );
  test('ImpaktfullUiRangeSliderLocalizations.copyWith', () {
    const defaults = ImpaktfullUiRangeSliderLocalizations();
    final kept = defaults.copyWith();
    expect(kept.endThumbLabel, defaults.endThumbLabel);
    expect(kept.startThumbLabel, defaults.startThumbLabel);
    final copy = rangeSlider;
    expect(copy.endThumbLabel, same(rangeSliderEndThumbLabel));
    expect(copy.startThumbLabel, same(rangeSliderStartThumbLabel));
  });
  String ratingValueLabel(String value, int max) => 'custom valueLabel';
  final rating = const ImpaktfullUiRatingLocalizations().copyWith(
    valueLabel: ratingValueLabel,
  );
  test('ImpaktfullUiRatingLocalizations.copyWith', () {
    const defaults = ImpaktfullUiRatingLocalizations();
    final kept = defaults.copyWith();
    expect(kept.valueLabel, defaults.valueLabel);
    final copy = rating;
    expect(copy.valueLabel, same(ratingValueLabel));
  });
  String tagInputFieldRemoveTag(String tag) => 'custom removeTag';
  final tagInputField = const ImpaktfullUiTagInputFieldLocalizations().copyWith(
    removeTag: tagInputFieldRemoveTag,
  );
  test('ImpaktfullUiTagInputFieldLocalizations.copyWith', () {
    const defaults = ImpaktfullUiTagInputFieldLocalizations();
    final kept = defaults.copyWith();
    expect(kept.removeTag, defaults.removeTag);
    final copy = tagInputField;
    expect(copy.removeTag, same(tagInputFieldRemoveTag));
  });

  final wysiwyg = const ImpaktfullUiWysiwygLocalizations().copyWith(
    editorBtn: 'custom editorBtn',
    previewBtn: 'custom previewBtn',
    notYetSupportedTitle: 'custom notYetSupportedTitle',
    orderedListNotYetSupported: 'custom orderedListNotYetSupported',
    headerTooltip: 'custom headerTooltip',
    boldTooltip: 'custom boldTooltip',
    italicTooltip: 'custom italicTooltip',
    unorderedListTooltip: 'custom unorderedListTooltip',
    orderedListTooltip: 'custom orderedListTooltip',
    linkTooltip: 'custom linkTooltip',
    codeTooltip: 'custom codeTooltip',
    codeBlockTooltip: 'custom codeBlockTooltip',
    photoTooltip: 'custom photoTooltip',
  );
  test('ImpaktfullUiWysiwygLocalizations.copyWith', () {
    const defaults = ImpaktfullUiWysiwygLocalizations();
    final kept = defaults.copyWith();
    expect(kept.editorBtn, defaults.editorBtn);
    expect(kept.previewBtn, defaults.previewBtn);
    expect(kept.notYetSupportedTitle, defaults.notYetSupportedTitle);
    expect(
        kept.orderedListNotYetSupported, defaults.orderedListNotYetSupported);
    expect(kept.headerTooltip, defaults.headerTooltip);
    expect(kept.boldTooltip, defaults.boldTooltip);
    expect(kept.italicTooltip, defaults.italicTooltip);
    expect(kept.unorderedListTooltip, defaults.unorderedListTooltip);
    expect(kept.orderedListTooltip, defaults.orderedListTooltip);
    expect(kept.linkTooltip, defaults.linkTooltip);
    expect(kept.codeTooltip, defaults.codeTooltip);
    expect(kept.codeBlockTooltip, defaults.codeBlockTooltip);
    expect(kept.photoTooltip, defaults.photoTooltip);
    final copy = wysiwyg;
    expect(copy.editorBtn, 'custom editorBtn');
    expect(copy.previewBtn, 'custom previewBtn');
    expect(copy.notYetSupportedTitle, 'custom notYetSupportedTitle');
    expect(
        copy.orderedListNotYetSupported, 'custom orderedListNotYetSupported');
    expect(copy.headerTooltip, 'custom headerTooltip');
    expect(copy.boldTooltip, 'custom boldTooltip');
    expect(copy.italicTooltip, 'custom italicTooltip');
    expect(copy.unorderedListTooltip, 'custom unorderedListTooltip');
    expect(copy.orderedListTooltip, 'custom orderedListTooltip');
    expect(copy.linkTooltip, 'custom linkTooltip');
    expect(copy.codeTooltip, 'custom codeTooltip');
    expect(copy.codeBlockTooltip, 'custom codeBlockTooltip');
    expect(copy.photoTooltip, 'custom photoTooltip');
  });

  final localizations = const ImpaktfullUiLocalizations().copyWith(
    accessibility: accessibility,
    barChart: barChart,
    breadcrumbs: breadcrumbs,
    bbForgetPassword: bbForgetPassword,
    bbLicenses: bbLicenses,
    bbLogin: bbLogin,
    bbNotFound: bbNotFound,
    bbRegister: bbRegister,
    bbVerifyRegisterCode: bbVerifyRegisterCode,
    calendar: calendar,
    chat: chat,
    cmsHeader: cmsHeader,
    colorInputField: colorInputField,
    datePicker: datePicker,
    dateTimePicker: dateTimePicker,
    filePicker: filePicker,
    gallery: gallery,
    gridView: gridView,
    introduction: introduction,
    kbd: kbd,
    listView: listView,
    masterDetail: masterDetail,
    menu: menu,
    navBar: navBar,
    optionSelector: optionSelector,
    pagination: pagination,
    pieChart: pieChart,
    rangeSlider: rangeSlider,
    rating: rating,
    tagInputField: tagInputField,
    wysiwyg: wysiwyg,
  );

  test('ImpaktfullUiLocalizations.copyWith', () {
    const defaults = ImpaktfullUiLocalizations();
    final kept = defaults.copyWith();
    expect(kept.accessibility, same(defaults.accessibility));
    expect(localizations.accessibility, same(accessibility));
    expect(kept.barChart, same(defaults.barChart));
    expect(localizations.barChart, same(barChart));
    expect(kept.breadcrumbs, same(defaults.breadcrumbs));
    expect(localizations.breadcrumbs, same(breadcrumbs));
    expect(kept.bbForgetPassword, same(defaults.bbForgetPassword));
    expect(localizations.bbForgetPassword, same(bbForgetPassword));
    expect(kept.bbLicenses, same(defaults.bbLicenses));
    expect(localizations.bbLicenses, same(bbLicenses));
    expect(kept.bbLogin, same(defaults.bbLogin));
    expect(localizations.bbLogin, same(bbLogin));
    expect(kept.bbNotFound, same(defaults.bbNotFound));
    expect(localizations.bbNotFound, same(bbNotFound));
    expect(kept.bbRegister, same(defaults.bbRegister));
    expect(localizations.bbRegister, same(bbRegister));
    expect(kept.bbVerifyRegisterCode, same(defaults.bbVerifyRegisterCode));
    expect(localizations.bbVerifyRegisterCode, same(bbVerifyRegisterCode));
    expect(kept.calendar, same(defaults.calendar));
    expect(localizations.calendar, same(calendar));
    expect(kept.chat, same(defaults.chat));
    expect(localizations.chat, same(chat));
    expect(kept.cmsHeader, same(defaults.cmsHeader));
    expect(localizations.cmsHeader, same(cmsHeader));
    expect(kept.colorInputField, same(defaults.colorInputField));
    expect(localizations.colorInputField, same(colorInputField));
    expect(kept.datePicker, same(defaults.datePicker));
    expect(localizations.datePicker, same(datePicker));
    expect(kept.dateTimePicker, same(defaults.dateTimePicker));
    expect(localizations.dateTimePicker, same(dateTimePicker));
    expect(kept.filePicker, same(defaults.filePicker));
    expect(localizations.filePicker, same(filePicker));
    expect(kept.gallery, same(defaults.gallery));
    expect(localizations.gallery, same(gallery));
    expect(kept.gridView, same(defaults.gridView));
    expect(localizations.gridView, same(gridView));
    expect(kept.introduction, same(defaults.introduction));
    expect(localizations.introduction, same(introduction));
    expect(kept.kbd, same(defaults.kbd));
    expect(localizations.kbd, same(kbd));
    expect(kept.listView, same(defaults.listView));
    expect(localizations.listView, same(listView));
    expect(kept.masterDetail, same(defaults.masterDetail));
    expect(localizations.masterDetail, same(masterDetail));
    expect(kept.menu, same(defaults.menu));
    expect(localizations.menu, same(menu));
    expect(kept.navBar, same(defaults.navBar));
    expect(localizations.navBar, same(navBar));
    expect(kept.optionSelector, same(defaults.optionSelector));
    expect(localizations.optionSelector, same(optionSelector));
    expect(kept.pagination, same(defaults.pagination));
    expect(localizations.pagination, same(pagination));
    expect(kept.pieChart, same(defaults.pieChart));
    expect(localizations.pieChart, same(pieChart));
    expect(kept.rangeSlider, same(defaults.rangeSlider));
    expect(localizations.rangeSlider, same(rangeSlider));
    expect(kept.rating, same(defaults.rating));
    expect(localizations.rating, same(rating));
    expect(kept.tagInputField, same(defaults.tagInputField));
    expect(localizations.tagInputField, same(tagInputField));
    expect(kept.wysiwyg, same(defaults.wysiwyg));
    expect(localizations.wysiwyg, same(wysiwyg));
  });

  testWidgets('of returns the localizations of the app', (tester) async {
    late BuildContext context;
    await tester.pumpWidget(
      ImpaktfullUiApp(
        title: 'of',
        showDebugFlag: false,
        localizations: localizations,
        home: Builder(
          builder: (value) {
            context = value;
            return const SizedBox();
          },
        ),
      ),
    );
    expect(ImpaktfullUiLocalizationConfigurator.of(context).localizations,
        same(localizations));
    expect(ImpaktfullUiLocalizations.ofApp(context), same(localizations));
    expect(ImpaktfullUiAccessibilityLocalizations.of(context),
        same(accessibility));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiAccessibilityLocalizations>(
            context),
        same(accessibility));
    expect(ImpaktfullUiBarChartLocalizations.of(context), same(barChart));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiBarChartLocalizations>(
            context),
        same(barChart));
    expect(ImpaktfullUiBreadcrumbsLocalizations.of(context), same(breadcrumbs));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiBreadcrumbsLocalizations>(
            context),
        same(breadcrumbs));
    expect(ImpaktfullUiBBForgetPasswordLocalizations.of(context),
        same(bbForgetPassword));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiBBForgetPasswordLocalizations>(
            context),
        same(bbForgetPassword));
    expect(ImpaktfullUiBBLicensesLocalizations.of(context), same(bbLicenses));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiBBLicensesLocalizations>(
            context),
        same(bbLicenses));
    expect(ImpaktfullUiBBLoginLocalizations.of(context), same(bbLogin));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiBBLoginLocalizations>(context),
        same(bbLogin));
    expect(ImpaktfullUiBBNotFoundLocalizations.of(context), same(bbNotFound));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiBBNotFoundLocalizations>(
            context),
        same(bbNotFound));
    expect(ImpaktfullUiBBRegisterLocalizations.of(context), same(bbRegister));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiBBRegisterLocalizations>(
            context),
        same(bbRegister));
    expect(
        ImpaktfullUiLocalizations.of<
            ImpaktfullUiBBVerifyRegisterCodeLocalizations>(context),
        same(bbVerifyRegisterCode));
    expect(ImpaktfullUiBBVerifyRegisterCodeLocalizations.of(context),
        same(bbVerifyRegisterCode));
    expect(ImpaktfullUiCalendarLocalizations.of(context), same(calendar));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiCalendarLocalizations>(
            context),
        same(calendar));
    expect(ImpaktfullUiChatLocalizations.of(context), same(chat));
    expect(ImpaktfullUiLocalizations.of<ImpaktfullUiChatLocalizations>(context),
        same(chat));
    expect(ImpaktfullUiCmsHeaderLocalizations.of(context), same(cmsHeader));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiCmsHeaderLocalizations>(
            context),
        same(cmsHeader));
    expect(ImpaktfullUiColorInputFieldLocalizations.of(context),
        same(colorInputField));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiColorInputFieldLocalizations>(
            context),
        same(colorInputField));
    expect(ImpaktfullUiDatePickerLocalizations.of(context), same(datePicker));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiDatePickerLocalizations>(
            context),
        same(datePicker));
    expect(ImpaktfullUiDateTimePickerLocalizations.of(context),
        same(dateTimePicker));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiDateTimePickerLocalizations>(
            context),
        same(dateTimePicker));
    expect(ImpaktfullUiFilePickerLocalizations.of(context), same(filePicker));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiFilePickerLocalizations>(
            context),
        same(filePicker));
    expect(ImpaktfullUiGalleryLocalizations.of(context), same(gallery));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiGalleryLocalizations>(context),
        same(gallery));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiGridViewLocalizations>(
            context),
        same(gridView));
    expect(
        ImpaktfullUiIntroductionLocalizations.of(context), same(introduction));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiIntroductionLocalizations>(
            context),
        same(introduction));
    expect(ImpaktfullUiKbdLocalizations.of(context), same(kbd));
    expect(ImpaktfullUiLocalizations.of<ImpaktfullUiKbdLocalizations>(context),
        same(kbd));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiListViewLocalizations>(
            context),
        same(listView));
    expect(
        ImpaktfullUiMasterDetailLocalizations.of(context), same(masterDetail));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiMasterDetailLocalizations>(
            context),
        same(masterDetail));
    expect(ImpaktfullUiMenuLocalizations.of(context), same(menu));
    expect(ImpaktfullUiLocalizations.of<ImpaktfullUiMenuLocalizations>(context),
        same(menu));
    expect(ImpaktfullUiNavBarLocalizations.of(context), same(navBar));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiNavBarLocalizations>(context),
        same(navBar));
    expect(ImpaktfullUiOptionSelectorLocalizations.of(context),
        same(optionSelector));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiOptionSelectorLocalizations>(
            context),
        same(optionSelector));
    expect(ImpaktfullUiPaginationLocalizations.of(context), same(pagination));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiPaginationLocalizations>(
            context),
        same(pagination));
    expect(ImpaktfullUiPieChartLocalizations.of(context), same(pieChart));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiPieChartLocalizations>(
            context),
        same(pieChart));
    expect(ImpaktfullUiRangeSliderLocalizations.of(context), same(rangeSlider));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiRangeSliderLocalizations>(
            context),
        same(rangeSlider));
    expect(ImpaktfullUiRatingLocalizations.of(context), same(rating));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiRatingLocalizations>(context),
        same(rating));
    expect(ImpaktfullUiTagInputFieldLocalizations.of(context),
        same(tagInputField));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiTagInputFieldLocalizations>(
            context),
        same(tagInputField));
    expect(ImpaktfullUiWysiwygLocalizations.of(context), same(wysiwyg));
    expect(
        ImpaktfullUiLocalizations.of<ImpaktfullUiWysiwygLocalizations>(context),
        same(wysiwyg));
  });
}
