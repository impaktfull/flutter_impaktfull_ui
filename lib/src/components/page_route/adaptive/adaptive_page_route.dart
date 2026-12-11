import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/src/components/page_route/desktop_page_route.dart';
import 'package:impaktfull_ui/src/util/device_util/device_util.dart';

class ImpaktfullUiAdaptivePageRoute {
  // The class only has static members: this constructor is never called.
  ImpaktfullUiAdaptivePageRoute._(); // coverage:ignore-line

  static PageRoute<T> create<T>({
    required WidgetBuilder builder,
    RouteSettings? settings,
    bool fullscreenDialog = false,
  }) {
    if (DeviceUtil.isDesktop()) {
      return ImpaktfullUiDesktopPageRoute<T>(
        builder: builder,
        settings: settings,
        fullscreenDialog: fullscreenDialog,
      );
    } else {
      return MaterialPageRoute<T>(
        builder: builder,
        settings: settings,
        fullscreenDialog: fullscreenDialog,
      );
    }
  }
}
