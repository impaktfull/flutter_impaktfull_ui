import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui/src/components/chat/widget/chat_list_typing_container.dart';
import 'package:material_ui/material_ui.dart';

import '../_data_display_test_helpers.dart';

void main() {
  group('ImpaktfullUiChatSenderConfig', () {
    // Built at runtime, like the senders of an app.
    final ids = ['me', 'jane', 'john'];
    final me = ImpaktfullUiChatSender(id: ids[0], name: 'Me');
    final jane = ImpaktfullUiChatSender(id: ids[1], name: 'Jane');
    final john = ImpaktfullUiChatSender(id: ids[2], isOnline: true);

    test('a group chat finds every sender by id', () {
      final config = ImpaktfullUiChatSenderConfig(me: me, others: [jane, john]);
      expect(config.isGroupChat, isTrue);
      expect(config.isOneToOne, isFalse);
      expect(config.getById('me'), me);
      expect(config.getById('john'), john);
      expect(config.getById('unknown'), isNull);
      expect(config.getById(null), isNull);
    });

    test('a one to one chat finds the other sender', () {
      final config = ImpaktfullUiChatSenderConfig.oneToOne(me: me, other: jane);
      expect(config.isOneToOne, isTrue);
      expect(config.getById('jane'), jane);
      expect(config.getById('john'), isNull);
    });
  });

  testWidgets('listens to a new typing stream passed by the parent',
      (tester) async {
    const me = ImpaktfullUiChatSender(id: 'me');
    const jane = ImpaktfullUiChatSender(id: 'jane');
    const config = ImpaktfullUiChatSenderConfig.oneToOne(me: me, other: jane);
    final first = StreamController<List<String>>();
    final second = StreamController<List<String>>();
    addTearDown(first.close);
    addTearDown(second.close);
    final items = [
      ImpaktfullUiChatItem(
          senderId: 'jane', message: 'Hi', timestamp: fixedDate),
    ];
    Widget chat(Stream<List<String>> typing) => ImpaktfullUiChat(
          items: items,
          senderIdsTypingStream: typing,
          senderConfig: config,
        );
    Finder dots() => find.byType(ImpaktfullUiChatListTypingContainer);

    await pumpSized(tester, chat(first.stream), settle: false);
    first.add(['jane']);
    await tester.pump();
    await tester.pump();
    expect(dots(), findsOneWidget);

    await pumpSized(tester, chat(second.stream), settle: false);
    await tester.pump();
    // The typing senders of the old stream are gone.
    expect(dots(), findsNothing);

    // The old stream is not listened to anymore.
    first.add(['jane']);
    await tester.pump();
    await tester.pump();
    expect(dots(), findsNothing);

    second.add(['jane']);
    await tester.pump();
    await tester.pump();
    expect(dots(), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the typing dots stop and start with reduce motion',
      (tester) async {
    final theme = ImpaktfullUiTheme.getDefault().components.chat;
    Widget typing({required bool reduceMotion}) => Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              disableAnimations: reduceMotion,
            ),
            child: Center(
              child: ImpaktfullUiChatListTypingContainer(
                sendersTyping: const [ImpaktfullUiChatSender(id: 'jane')],
                theme: theme,
              ),
            ),
          ),
        );
    List<double> offsets() => tester
        .widgetList<Transform>(find.descendant(
          of: find.byType(ImpaktfullUiChatListTypingContainer),
          matching: find.byType(Transform),
        ))
        .map((transform) => transform.transform.getTranslation().y)
        .toList();

    await pumpSized(tester, typing(reduceMotion: false), settle: false);
    // The first dot starts after a timer without delay, its first frame is
    // the start of the animation.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
    expect(offsets().first, isNot(0));

    await pumpSized(tester, typing(reduceMotion: true), settle: false);
    await tester.pump(const Duration(milliseconds: 100));
    expect(offsets(), [0, 0, 0]);
    expect(tester.binding.hasScheduledFrame, isFalse);

    await pumpSized(tester, typing(reduceMotion: false), settle: false);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
    expect(offsets().every((offset) => offset != 0), isTrue);

    await tester.pumpWidget(const SizedBox());
  });
}
