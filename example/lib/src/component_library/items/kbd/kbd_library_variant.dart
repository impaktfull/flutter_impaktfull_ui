import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/component_library/config/component_library_item.dart';
import 'package:impaktfull_ui_example/src/component_library/items/kbd/kbd_library_item.dart';
import 'package:impaktfull_ui_example/src/widget/component/components_library_variant_descriptor.dart';

class KbdLibraryVariant
    extends ComponentLibraryVariant<KbdLibraryPrimaryInputs> {
  const KbdLibraryVariant();

  @override
  String get title => 'Default';

  @override
  List<Widget> build(BuildContext context, KbdLibraryPrimaryInputs inputs) {
    final keys = (inputs.keys.value ?? '')
        .split('+')
        .map((key) => key.trim())
        .where((key) => key.isNotEmpty)
        .toList();
    return [
      ComponentsLibraryVariantDescriptor(
        title: 'Keys',
        child: ImpaktfullUiKbd(keys: keys.isEmpty ? const ['K'] : keys),
      ),
      const ComponentsLibraryVariantDescriptor(
        title: 'From a shortcut (symbols on Apple platforms)',
        child: ImpaktfullUiKbd.shortcut(
          SingleActivator(LogicalKeyboardKey.keyS, control: true, shift: true),
        ),
      ),
      const ComponentsLibraryVariantDescriptor(
        title: 'Special keys',
        child: ImpaktfullUiKbd.shortcut(
          SingleActivator(LogicalKeyboardKey.arrowUp, alt: true),
        ),
      ),
    ];
  }

  @override
  KbdLibraryPrimaryInputs inputs() => KbdLibraryPrimaryInputs();
}

class KbdLibraryPrimaryInputs extends KbdLibraryInputs {}
