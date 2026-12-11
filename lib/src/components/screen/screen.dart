import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/auto_layout/auto_layout.dart';
import 'package:impaktfull_ui/src/components/bottom_navigation/bottom_navigation.dart';
import 'package:impaktfull_ui/src/components/bottom_navigation/model/bottom_navigation_scope.dart';
import 'package:impaktfull_ui/src/components/nav_bar/nav_bar.dart';
import 'package:impaktfull_ui/src/components/screen/screen.style.dart';
import 'package:impaktfull_ui/src/components/status_bar/status_bar.dart';
import 'package:impaktfull_ui/src/widget/override_components/overridable_component_builder.dart';

export 'screen.style.dart';

class ImpaktfullUiScreen extends StatefulWidget {
  final String? title;
  final String? subtitle;
  final VoidCallback? onBackTapped;
  final bool centerTitle;
  final bool isFullScreen;
  final bool canPop;
  final VoidCallback? onPopInvoked;
  final Widget? drawer;
  final bool isDrawerEnabled;
  final bool resizeToAvoidBottomInset;
  final Widget child;
  final List<Widget> actions;

  /// Where the [floatingActionButton] is placed.
  ///
  /// Defaults to [AlignmentDirectional.bottomEnd]: the bottom right corner in
  /// a left-to-right layout and the bottom left corner in a right-to-left
  /// layout.
  final AlignmentGeometry floatingActionButtonAlignment;
  final Widget? floatingActionButton;
  final Widget? bottomNavBarChild;
  final Widget? bottomChild;
  final ImpaktfullUiScreenTheme? theme;

  const ImpaktfullUiScreen({
    required this.child,
    this.title,
    this.subtitle,
    this.drawer,
    this.isDrawerEnabled = false,
    this.onBackTapped,
    this.centerTitle = false,
    this.isFullScreen = false,
    this.canPop = true,
    this.resizeToAvoidBottomInset = true,
    this.onPopInvoked,
    this.actions = const [],
    AlignmentGeometry? floatingActionButtonAlignment,
    @Deprecated(
        'Use floatingActionButtonAlignment instead. Will be removed in 1.0.0.')
    Alignment? fabAlignment,
    Widget? floatingActionButton,
    @Deprecated('Use floatingActionButton instead. Will be removed in 1.0.0.')
    Widget? fab,
    this.bottomNavBarChild,
    this.bottomChild,
    this.theme,
    super.key,
  })  : floatingActionButtonAlignment = floatingActionButtonAlignment ??
            fabAlignment ??
            AlignmentDirectional.bottomEnd,
        floatingActionButton = floatingActionButton ?? fab;

  @Deprecated('Use floatingActionButton instead. Will be removed in 1.0.0.')
  Widget? get fab => floatingActionButton;

  @Deprecated(
      'Use floatingActionButtonAlignment instead. Will be removed in 1.0.0.')
  Alignment get fabAlignment =>
      // rtl-ignore: the deprecated getter returns the left-to-right alignment.
      floatingActionButtonAlignment.resolve(TextDirection.ltr);

  static ImpaktfullUiScreenState of(BuildContext context) {
    final result = maybeOf(context);
    assert(result != null, 'No ImpaktfullUiScreen found in context');
    return result!;
  }

  /// The closest [ImpaktfullUiScreenState], or null when [context] is not
  /// inside an [ImpaktfullUiScreen].
  static ImpaktfullUiScreenState? maybeOf(BuildContext context) =>
      context.findAncestorStateOfType<ImpaktfullUiScreenState>();

  @override
  State<ImpaktfullUiScreen> createState() => ImpaktfullUiScreenState();
}

class ImpaktfullUiScreenState extends State<ImpaktfullUiScreen> {
  final _scaffoldState = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return ImpaktfullUiOverridableComponentBuilder(
      component: widget,
      overrideComponentTheme: widget.theme,
      builder: (context, componentTheme) {
        final hasNavbar = widget.onBackTapped != null ||
            widget.title != null ||
            widget.subtitle != null ||
            widget.actions.isNotEmpty ||
            widget.bottomNavBarChild != null;
        final bottomChild = widget.bottomChild;
        // A floating bottom navigation floats over the content: the content
        // runs on under it, with the space the bar covers as its bottom
        // padding.
        final floatingBar = bottomChild is ImpaktfullUiBottomNavigation &&
                bottomChild.isFloating(context)
            ? bottomChild
            : null;
        final floatingSpace = floatingBar?.floatingSpace(context) ?? 0;
        final hasBottomChild = bottomChild != null && floatingBar == null;
        Widget buildContent(BuildContext context) => SizedBox(
              width: double.infinity,
              child: MediaQuery.removePadding(
                context: context,
                removeTop: hasNavbar,
                removeBottom: hasBottomChild,
                child: Builder(
                  builder: (context) => Stack(
                    alignment: widget.floatingActionButtonAlignment,
                    children: [
                      Positioned.fill(
                        child: SizedBox(
                          child: widget.child,
                        ),
                      ),
                      if (widget.floatingActionButton != null) ...[
                        Padding(
                          padding: componentTheme
                              .dimens.floatingActionButtonPadding
                              .add(MediaQuery.paddingOf(context)),
                          child: widget.floatingActionButton!,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            );
        return PopScope(
          onPopInvokedWithResult: (didPop, result) =>
              widget.onPopInvoked?.call(),
          canPop: widget.canPop,
          child: ClipRect(
            child: GestureDetector(
              excludeFromSemantics: true,
              onTap: () => FocusScope.of(context).unfocus(),
              child: ImpaktfullUiStatusBar.onBackgroundColor(
                backgroundColor: hasNavbar
                    ? ImpaktfullUiNavBarTheme.of(context).colors.background
                    : componentTheme.colors.background,
                child: Scaffold(
                  key: _scaffoldState,
                  backgroundColor: componentTheme.colors.background,
                  resizeToAvoidBottomInset: widget.resizeToAvoidBottomInset,
                  drawer: widget.drawer == null
                      ? null
                      : ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.sizeOf(context).width - 64,
                          ),
                          child: widget.drawer,
                        ),
                  body: ImpaktfullUiAutoLayout.vertical(
                    children: [
                      if (hasNavbar) ...[
                        ImpaktfullUiNavBar(
                          onBackTapped: widget.drawer == null
                              ? widget.onBackTapped
                              : null,
                          onDrawerTapped:
                              widget.drawer == null && !widget.isDrawerEnabled
                                  ? null
                                  : openDrawer,
                          isDrawerOpen: _isDrawerOpen(context),
                          centerTitle: widget.centerTitle,
                          isFullScreen: widget.isFullScreen,
                          title: widget.title,
                          subtitle: widget.subtitle,
                          actions: widget.actions,
                          bottomChild: widget.bottomNavBarChild,
                        ),
                      ],
                      Expanded(
                        child: floatingBar == null
                            ? buildContent(context)
                            : Stack(
                                children: [
                                  Positioned.fill(
                                    child: MediaQuery(
                                      data: MediaQuery.of(context).copyWith(
                                        padding: MediaQuery.paddingOf(context)
                                            .copyWith(
                                          bottom: floatingSpace,
                                        ),
                                      ),
                                      child: BottomNavigationFloatingInsetScope(
                                        inset: floatingSpace,
                                        child: Builder(builder: buildContent),
                                      ),
                                    ),
                                  ),
                                  PositionedDirectional(
                                    start: 0,
                                    end: 0,
                                    bottom: 0,
                                    child: MediaQuery.removePadding(
                                      context: context,
                                      removeTop: hasNavbar,
                                      child: floatingBar,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                      if (widget.bottomChild != null &&
                          floatingBar == null) ...[
                        MediaQuery.removePadding(
                          context: context,
                          removeTop: hasNavbar,
                          child: widget.bottomChild!,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  bool get isDrawerOpen {
    final state = _scaffoldState.currentState;
    if (state == null) return false;
    return state.isDrawerOpen;
  }

  bool get isDrawerClosed {
    final state = _scaffoldState.currentState;
    if (state == null) return true;
    return !state.isDrawerOpen;
  }

  void openDrawer() => _getScaffoldState()?.openDrawer();

  void closeDrawer() => _getScaffoldState()?.closeDrawer();

  ScaffoldState? _getScaffoldState() {
    if (_scaffoldState.currentState?.widget.drawer != null) {
      return _scaffoldState.currentState;
    }
    final context = _scaffoldState.currentContext;
    if (context == null) return null;
    final state = _findDrawer(context);
    if (state == null) return null;
    return state._getScaffoldState();
  }

  ImpaktfullUiScreenState? _findDrawer(BuildContext context) {
    final state = context.findAncestorStateOfType<ImpaktfullUiScreenState>();
    if (state == null) return null;
    if (state.widget.drawer == null) {
      final parentContext =
          context.findAncestorStateOfType<ImpaktfullUiScreenState>()?.context;
      if (parentContext == null) return null;
      return _findDrawer(parentContext);
    }
    return state;
  }

  bool _isDrawerOpen(BuildContext context) {
    var isDrawerOpen = _scaffoldState.currentState?.isDrawerOpen;
    isDrawerOpen ??= Scaffold.maybeOf(context)?.isDrawerOpen;
    return isDrawerOpen ?? false;
  }
}
