import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_data.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The conversations with the hosts: a list and the open conversation next
/// to each other on a wide screen, one after the other on a narrow one.
class StaysInboxScreen extends StatelessWidget {
  final bool isWide;
  final List<StaysConversation> conversations;
  final String? selectedCabinId;
  final ValueChanged<String> onConversationSelected;
  final VoidCallback onBackTapped;
  final void Function(String cabinId, ImpaktfullUiChatItem message)
      onMessageSent;

  const StaysInboxScreen({
    required this.isWide,
    required this.conversations,
    required this.selectedCabinId,
    required this.onConversationSelected,
    required this.onBackTapped,
    required this.onMessageSent,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // A wide screen always shows a conversation: the selected one, or the
    // most recent.
    final selectedId = selectedCabinId ??
        (isWide && conversations.isNotEmpty
            ? conversations.first.cabin.id
            : null);
    StaysConversation? selected;
    for (final conversation in conversations) {
      if (conversation.cabin.id == selectedId) selected = conversation;
    }
    final list = _ConversationList(
      conversations: conversations,
      selectedCabinId: isWide ? selectedId : null,
      onConversationSelected: onConversationSelected,
      isWide: isWide,
    );
    if (!isWide) {
      if (selected == null) return list;
      return _StaysConversationView(
        key: ValueKey(selected.cabin.id),
        conversation: selected,
        isWide: false,
        onBackTapped: onBackTapped,
        onMessageSent: (message) => onMessageSent(selected!.cabin.id, message),
      );
    }
    return ImpaktfullUiAutoLayout.horizontal(
      children: [
        SizedBox(width: 300, child: list),
        const ImpaktfullUiDivider(vertical: true),
        Expanded(
          child: selected == null
              ? ImpaktfullUiPlaceholder(
                  asset: ImpaktfullUiAsset.icon(PhosphorIcons.chatsCircle),
                  title: 'No conversations yet',
                  subtitle: 'Message a host from the page of a cabin.',
                )
              : _StaysConversationView(
                  key: ValueKey(selected.cabin.id),
                  conversation: selected,
                  isWide: true,
                  onBackTapped: null,
                  onMessageSent: (message) =>
                      onMessageSent(selected!.cabin.id, message),
                ),
        ),
      ],
    );
  }
}

class _ConversationList extends StatelessWidget {
  final List<StaysConversation> conversations;
  final String? selectedCabinId;
  final ValueChanged<String> onConversationSelected;
  final bool isWide;

  const _ConversationList({
    required this.conversations,
    required this.selectedCabinId,
    required this.onConversationSelected,
    required this.isWide,
  });

  @override
  Widget build(BuildContext context) {
    final unread = conversations.fold(0, (sum, c) => sum + c.unread);
    return ImpaktfullUiListView(
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 12 : 8,
        vertical: isWide ? 24 : 16,
      ),
      spacing: 4,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 0, 8, 12),
          child: ImpaktfullUiSectionTitle(
            title: 'Inbox',
            subtitle: unread == 0 ? 'All caught up' : '$unread unread',
            margin: EdgeInsets.zero,
          ),
        ),
        for (final conversation in conversations) ...[
          _ConversationTile(
            conversation: conversation,
            isSelected: conversation.cabin.id == selectedCabinId,
            onTap: () => onConversationSelected(conversation.cabin.id),
          ),
        ],
      ],
    );
  }
}

class _ConversationTile extends StatelessWidget {
  final StaysConversation conversation;
  final bool isSelected;
  final VoidCallback onTap;

  const _ConversationTile({
    required this.conversation,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final last =
        conversation.messages.isEmpty ? null : conversation.messages.first;
    final isUnread = conversation.unread > 0;
    final preview = last == null
        ? 'Start the conversation'
        : last.senderId == StaysData.guestId
            ? 'You: ${last.message}'
            : last.message ?? '';
    return Semantics(
      selected: isSelected,
      label: isUnread ? '${conversation.unread} unread' : null,
      child: ImpaktfullUiTouchFeedback(
        onTap: onTap,
        color: isSelected ? theme.colors.card2 : null,
        borderRadius: theme.dimens.borderRadius,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: ImpaktfullUiAutoLayout.horizontal(
            spacing: 12,
            children: [
              StaysInitialsAvatar(
                  name: conversation.host.name,
                  initials: conversation.host.initials),
              Expanded(
                child: ImpaktfullUiAutoLayout.vertical(
                  spacing: 2,
                  children: [
                    ImpaktfullUiAutoLayout.horizontal(
                      spacing: 8,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            conversation.host.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style:
                                theme.textStyles.onCanvas.text.small.copyWith(
                              fontWeight:
                                  isUnread ? FontWeight.w600 : FontWeight.w500,
                            ),
                          ),
                        ),
                        if (last != null) ...[
                          Text(
                            StaysData.formatDate(last.timestamp),
                            style: theme
                                .textStyles.onCanvasTertiary.text.extraSmall,
                          ),
                        ],
                      ],
                    ),
                    Text(
                      conversation.cabin.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textStyles.onCanvasTertiary.text.extraSmall,
                    ),
                    ImpaktfullUiAutoLayout.horizontal(
                      spacing: 8,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            preview,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: isUnread
                                ? theme.textStyles.onCanvas.text.small
                                : theme.textStyles.onCanvasSecondary.text.small,
                          ),
                        ),
                        if (isUnread) ...[
                          ExcludeSemantics(
                            child: ImpaktfullUiBadge(
                              type: ImpaktfullUiBadgeType.primary,
                              title: '${conversation.unread}',
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StaysConversationView extends StatefulWidget {
  final StaysConversation conversation;
  final bool isWide;
  final VoidCallback? onBackTapped;
  final ValueChanged<ImpaktfullUiChatItem> onMessageSent;

  const _StaysConversationView({
    required this.conversation,
    required this.isWide,
    required this.onBackTapped,
    required this.onMessageSent,
    super.key,
  });

  @override
  State<_StaysConversationView> createState() => _StaysConversationViewState();
}

class _StaysConversationViewState extends State<_StaysConversationView> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  var _draft = '';

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final conversation = widget.conversation;
    final host = conversation.host;
    final onBackTapped = widget.onBackTapped;
    return ImpaktfullUiAutoLayout.vertical(
      children: [
        ColoredBox(
          color: theme.colors.card,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: widget.isWide ? 24 : 8,
              vertical: 12,
            ),
            child: ImpaktfullUiAutoLayout.horizontal(
              spacing: 12,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (onBackTapped != null) ...[
                  ImpaktfullUiIconButton(
                    asset: ImpaktfullUiAsset.icon(
                      PhosphorIcons.arrowLeft,
                      matchTextDirection: true,
                    ),
                    tooltip: 'Back to the inbox',
                    onTap: onBackTapped,
                  ),
                ],
                StaysInitialsAvatar(name: host.name, initials: host.initials),
                Expanded(
                  child: ImpaktfullUiAutoLayout.vertical(
                    spacing: 2,
                    children: [
                      Text(
                        host.name,
                        style: theme.textStyles.onCard.text.medium
                            .copyWith(fontWeight: FontWeight.w500),
                      ),
                      Text(
                        '${conversation.cabin.name} · ${host.replyTime}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textStyles.onCardTertiary.text.small,
                      ),
                    ],
                  ),
                ),
                ImpaktfullUiIconButton(
                  asset: ImpaktfullUiAsset.icon(PhosphorIcons.phone),
                  tooltip: 'Call ${host.firstName}',
                  onTap: () => ImpaktfullUiNotification.show(
                    context: context,
                    title: 'Calls open 24 hours before check-in',
                    subtitle: 'Until then, ${host.firstName} answers here.',
                    type: ImpaktfullUiNotificationType.info,
                  ),
                ),
              ],
            ),
          ),
        ),
        const ImpaktfullUiDivider(),
        Expanded(
          child: conversation.messages.isEmpty
              ? ImpaktfullUiPlaceholder(
                  asset: ImpaktfullUiAsset.icon(PhosphorIcons.chatCircle),
                  title: 'Say hello to ${host.firstName}',
                  subtitle: 'Ask about the cabin, the area or your arrival. '
                      '${host.replyTime}.',
                )
              : ImpaktfullUiChat(
                  items: conversation.messages,
                  padding: EdgeInsets.all(widget.isWide ? 24 : 16),
                  senderConfig: ImpaktfullUiChatSenderConfig.oneToOne(
                    me: const ImpaktfullUiChatSender(
                      id: StaysData.guestId,
                      name: StaysData.guestName,
                    ),
                    other: ImpaktfullUiChatSender(
                      id: host.id,
                      name: host.name,
                    ),
                  ),
                ),
        ),
        const ImpaktfullUiDivider(),
        ColoredBox(
          color: theme.colors.card,
          child: Padding(
            padding: EdgeInsets.all(widget.isWide ? 16 : 12),
            child: ImpaktfullUiAutoLayout.vertical(
              spacing: 8,
              children: [
                ImpaktfullUiAutoLayout.horizontal(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ImpaktfullUiInputField(
                        value: _draft,
                        controller: _controller,
                        focusNode: _focusNode,
                        placeholder: 'Message ${host.firstName}',
                        textInputAction: TextInputAction.send,
                        onChanged: (value) => setState(() => _draft = value),
                        onSubmitted: (_) => _send(),
                      ),
                    ),
                    ImpaktfullUiIconButton(
                      asset: ImpaktfullUiAsset.icon(
                        PhosphorIcons.paperPlaneRight,
                        matchTextDirection: true,
                      ),
                      tooltip: 'Send',
                      onTap: _send,
                    ),
                  ],
                ),
                if (widget.isWide) ...[
                  ImpaktfullUiAutoLayout.horizontal(
                    spacing: 6,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const ImpaktfullUiKbd(keys: ['Enter']),
                      Text(
                        'to send',
                        style: theme.textStyles.onCardTertiary.text.extraSmall,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _send() {
    final text = _draft.trim();
    if (text.isEmpty) {
      _focusNode.requestFocus();
      return;
    }
    widget.onMessageSent(
      ImpaktfullUiChatItem(
        senderId: StaysData.guestId,
        // Right after the last message: the demo has a fixed "today".
        timestamp: _nextTimestamp(),
        message: text,
        status: ImpaktfullUiChatStatus.sent,
      ),
    );
    _controller.clear();
    setState(() => _draft = '');
    _focusNode.requestFocus();
  }

  DateTime _nextTimestamp() {
    final messages = widget.conversation.messages;
    final today = StaysData.today.add(const Duration(hours: 10));
    if (messages.isEmpty || messages.first.timestamp.isBefore(today)) {
      return today;
    }
    return messages.first.timestamp.add(const Duration(minutes: 1));
  }
}
