import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/auto_complete/widget/auto_complete_overlay.dart';
import 'package:material_ui/material_ui.dart';

import '../../../util/test_util.dart';

void main() {
  const countries = ['Belgium', 'Bulgaria', 'France'];
  const debounce = Duration(milliseconds: 300);

  /// Waits for the post frame search and the debounce of the overlay.
  Future<void> waitForSearch(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(debounce);
    await tester.pump();
  }

  Finder overlayFinder() =>
      find.byType(ImpaktfullUiAutoCompleteOverlay<String>);

  Widget buildSut({
    Alignment alignment = Alignment.topCenter,
    FutureOr<List<String>> Function(String query)? onSearchChanged,
    void Function(String item, ImpaktfullUiAutoCompleteController controller)?
        onItemSelected,
  }) =>
      Align(
        alignment: alignment,
        child: SizedBox(
          width: 400,
          child: ImpaktfullUiAutoComplete<String>(
            placeholder: 'Search',
            noDataLabel: 'No results',
            onItemSelected: onItemSelected,
            onSearchChanged: onSearchChanged ??
                (query) => countries
                    .where((country) =>
                        country.toLowerCase().contains(query.toLowerCase()))
                    .toList(),
            itemBuilder: (context, item, index, controller) =>
                ImpaktfullUiSimpleListItem(title: item, onTap: () {}),
          ),
        ),
      );

  testWidgets('the overlay tells which item is highlighted', (tester) async {
    await pumpComponent(tester, buildSut());
    await tester.enterText(find.byType(TextField), 'b');
    await waitForSearch(tester);
    final state = tester.state<ImpaktfullUiAutoCompleteOverlayState<String>>(
      overlayFinder(),
    );
    expect(state.highlightedIndex, isNull);
    expect(state.hasHighlightedItem, isFalse);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(state.highlightedIndex, 0);
    expect(state.highlightedItem, 'Belgium');
  });

  testWidgets('enter of the numeric keypad selects the highlighted item',
      (tester) async {
    final selected = <String>[];
    await pumpComponent(
      tester,
      buildSut(
        onItemSelected: (item, controller) {
          selected.add(item);
          controller.close(clear: true);
        },
      ),
    );
    await tester.enterText(find.byType(TextField), 'b');
    await waitForSearch(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.numpadEnter);
    await tester.pump();
    expect(selected, ['Belgium']);
    expect(overlayFinder(), findsNothing);
  });

  testWidgets('another key is left to the input field', (tester) async {
    await pumpComponent(tester, buildSut());
    await tester.enterText(find.byType(TextField), 'b');
    await waitForSearch(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    final state = tester.state<ImpaktfullUiAutoCompleteOverlayState<String>>(
      overlayFinder(),
    );
    expect(state.highlightedIndex, 0);
    expect(overlayFinder(), findsOneWidget);
  });

  testWidgets('a field at the bottom of the screen shows the items above it',
      (tester) async {
    await pumpComponent(tester, buildSut(alignment: Alignment.bottomCenter));
    await tester.enterText(find.byType(TextField), 'b');
    await waitForSearch(tester);
    final overlay = tester.widget<ImpaktfullUiAutoCompleteOverlay<String>>(
      overlayFinder(),
    );
    expect(overlay.isShownAboveInputField, isTrue);
    expect(
      tester.getRect(overlayFinder()).bottom,
      lessThanOrEqualTo(tester.getRect(find.byType(TextField)).top),
    );
  });

  testWidgets('a search that fails shows no items and stops loading',
      (tester) async {
    var searches = 0;
    await pumpComponent(
      tester,
      buildSut(
        onSearchChanged: (query) {
          searches++;
          throw StateError('offline');
        },
      ),
    );
    await tester.enterText(find.byType(TextField), 'b');
    await waitForSearch(tester);
    final state = tester.state<ImpaktfullUiAutoCompleteOverlayState<String>>(
      overlayFinder(),
    );
    expect(state.isLoading, isFalse);
    expect(find.text('No results'), findsOneWidget);
    expect(searches, 1);
    expect(tester.takeException(), isNull);
  });
}
