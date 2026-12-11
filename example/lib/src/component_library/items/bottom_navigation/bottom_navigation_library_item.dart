import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/component_library/items/bottom_navigation/bottom_navigation_library_variant.dart';
import 'package:impaktfull_ui_example/src/component_library/items/bottom_navigation/bottom_navigation_styles_library_variant.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_inputs.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/inputs/component_library_boolean_input.dart';
import 'package:impaktfull_ui_example/src/component_library/inputs/component_library_enum_input.dart';
import 'package:impaktfull_ui_example/src/component_library/inputs/component_library_int_input.dart';

class BottomNavigationLibraryItem extends ComponentLibraryItem {
  const BottomNavigationLibraryItem();

  @override
  String get title => 'ImpaktfullUiBottomNavigation';

  @override
  List<ComponentLibraryVariant> getComponentVariants() {
    return [
      const BottomNavigationLibraryVariant(),
      const BottomNavigationStylesLibraryVariant(),
    ];
  }
}

class BottomNavigationLibraryInputs extends ComponentLibraryInputs {
  final selectedIndex = ComponentLibraryIntInput(
    'Selectred Index',
    initialValue: 0,
  );
  @override
  List<ComponentLibraryInputItem> buildInputItems() => [
        selectedIndex,
      ];
}

class BottomNavigationStylesLibraryInputs
    extends BottomNavigationLibraryInputs {
  final style = ComponentLibraryEnumInput<BottomNavigationLibraryStyle>(
    'Style',
    options: BottomNavigationLibraryStyle.values,
    initialValue: BottomNavigationLibraryStyle.floating,
  );
  final showAction = ComponentLibraryBoolInput(
    'Action button',
    initialValue: true,
  );
  final actionPosition =
      ComponentLibraryEnumInput<ImpaktfullUiBottomNavigationActionPosition>(
    'Action position',
    options: ImpaktfullUiBottomNavigationActionPosition.values,
    initialValue: ImpaktfullUiBottomNavigationActionPosition.center,
  );

  @override
  List<ComponentLibraryInputItem> buildInputItems() => [
        ...super.buildInputItems(),
        style,
        showAction,
        actionPosition,
      ];
}

/// Which theme the styles variant gives the bar.
enum BottomNavigationLibraryStyle {
  /// `ImpaktfullUiBottomNavigationTheme`, the theme of the app.
  classic,

  /// `ImpaktfullUiFloatingBottomNavigationTheme.fromTheme`.
  floating,

  /// `ImpaktfullUiBottomNavigationTheme.adaptive`: floating on iOS.
  adaptive,
}
