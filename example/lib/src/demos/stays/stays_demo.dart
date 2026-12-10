import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_cabin_screen.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_data.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_explore_screen.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_inbox_screen.dart';
import 'package:impaktfull_ui_example/src/demos/stays/stays_trips_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

enum StaysSection {
  explore('Explore'),
  trips('Trips'),
  inbox('Inbox');

  final String title;

  const StaysSection(this.title);

  ImpaktfullUiAsset icon({bool selected = false}) =>
      ImpaktfullUiAsset.icon(switch (this) {
        StaysSection.explore =>
          selected ? PhosphorIcons.compassFill : PhosphorIcons.compass,
        StaysSection.trips =>
          selected ? PhosphorIcons.suitcaseFill : PhosphorIcons.suitcase,
        StaysSection.inbox =>
          selected ? PhosphorIcons.chatsCircleFill : PhosphorIcons.chatsCircle,
      });
}

/// Harbor & Pine, boutique cabins by the water: explore and book a cabin,
/// look back on your trips and review them, and chat with your hosts. A
/// sidebar on a wide screen, a bottom navigation on a narrow one.
class StaysDemo extends StatefulWidget {
  const StaysDemo({super.key});

  /// The width from which the demo has a sidebar.
  static const wideBreakpoint = 900.0;

  @override
  State<StaysDemo> createState() => _StaysDemoState();
}

class _StaysDemoState extends State<StaysDemo> {
  var _section = StaysSection.explore;
  StaysCabin? _cabin;
  final _trips = StaysData.trips();
  final _conversations = StaysData.conversations();
  String? _conversationCabinId;

  int get _unread => _conversations.fold(0, (sum, c) => sum + c.unread);

  @override
  Widget build(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= StaysDemo.wideBreakpoint;
    final content = ColoredBox(
      color: theme.colors.canvas,
      child: _buildSection(context, isWide: isWide),
    );
    if (!isWide) {
      return ImpaktfullUiScreen(
        child: ImpaktfullUiAutoLayout.vertical(
          children: [
            Expanded(child: content),
            ImpaktfullUiBottomNavigation(
              items: [
                for (final section in StaysSection.values) ...[
                  ImpaktfullUiBottomNavigationItem(
                    asset: section.icon(),
                    selectedAsset: section.icon(selected: true),
                    title: section.title,
                    isSelected: _section == section,
                    badgeShow: section == StaysSection.inbox && _unread > 0,
                    badgeText: section == StaysSection.inbox && _unread > 0
                        ? '$_unread'
                        : null,
                    onTap: () => _onSectionTapped(section),
                  ),
                ],
              ],
            ),
          ],
        ),
      );
    }
    return ImpaktfullUiScreen(
      child: ImpaktfullUiAutoLayout.horizontal(
        children: [
          _buildSidebar(context),
          const ImpaktfullUiDivider(vertical: true),
          Expanded(child: content),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, {required bool isWide}) {
    switch (_section) {
      case StaysSection.explore:
        final cabin = _cabin;
        if (cabin != null) {
          return StaysCabinScreen(
            key: ValueKey(cabin.id),
            cabin: cabin,
            isWide: isWide,
            onBackTapped: () => setState(() => _cabin = null),
            onMessageHostTapped: () => _openConversation(cabin),
            onReserved: _onReserved,
          );
        }
        return StaysExploreScreen(
          isWide: isWide,
          onCabinTapped: (cabin) => setState(() => _cabin = cabin),
        );
      case StaysSection.trips:
        return StaysTripsScreen(
          isWide: isWide,
          trips: _trips,
          today: StaysData.today,
          onTripRated: _onTripRated,
          onMessageHostTapped: (trip) => _openConversation(trip.cabin),
          onExploreTapped: () => _onSectionTapped(StaysSection.explore),
        );
      case StaysSection.inbox:
        return StaysInboxScreen(
          isWide: isWide,
          conversations: _conversations,
          selectedCabinId: _conversationCabinId,
          onConversationSelected: _onConversationSelected,
          onBackTapped: () => setState(() => _conversationCabinId = null),
          onMessageSent: _onMessageSent,
        );
    }
  }

  Widget _buildSidebar(BuildContext context) {
    final theme = ImpaktfullUiTheme.of(context);
    return ImpaktfullUiSidebarNavigation(
      width: 232,
      header: ImpaktfullUiAutoLayout.horizontal(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImpaktfullUiContainer(
            color: theme.colors.primary,
            borderRadius: theme.dimens.borderRadiusSmall,
            padding: const EdgeInsets.all(8),
            child: ImpaktfullUiAssetWidget(
              asset: ImpaktfullUiAsset.icon(PhosphorIcons.treeEvergreen),
              color: theme.colors.textOnPrimary,
              size: 20,
            ),
          ),
          Expanded(
            child: Text(
              StaysData.companyName,
              style: theme.textStyles.onCard.text.large
                  .copyWith(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
      items: [
        for (final section in StaysSection.values) ...[
          ImpaktfullUiSidebarNavigationItem(
            leading: section.icon(selected: _section == section),
            title: section == StaysSection.inbox && _unread > 0
                ? '${section.title} ($_unread)'
                : section.title,
            isSelected: _section == section,
            onTap: () => _onSectionTapped(section),
          ),
        ],
      ],
      footerItems: [
        ImpaktfullUiSidebarNavigationItem(
          leading: ImpaktfullUiAsset.icon(PhosphorIcons.lifebuoy),
          title: 'Help centre',
          onTap: () => ImpaktfullUiNotification.show(
            context: context,
            title: 'We are here for you',
            subtitle: 'Call +32 2 808 41 20, day and night, during a stay.',
            type: ImpaktfullUiNotificationType.info,
          ),
        ),
      ],
      footer: ImpaktfullUiSimpleListItem(
        leadingWidgetBuilder: (context) => ImpaktfullUiContainer(
          width: 36,
          height: 36,
          color: theme.colors.card2,
          borderRadius: theme.dimens.borderRadiusCircle,
          child: Center(
            child: Text(
              'NV',
              style: theme.textStyles.onCard.text.extraSmall
                  .copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ),
        title: StaysData.guestName,
        subtitle: StaysData.guestEmail,
      ),
    );
  }

  void _onSectionTapped(StaysSection section) => setState(() {
        if (section == _section) {
          // A second tap goes back to the start of the section.
          _cabin = null;
          _conversationCabinId = null;
        }
        _section = section;
      });

  void _openConversation(StaysCabin cabin) => setState(() {
        if (!_conversations.any((c) => c.cabin.id == cabin.id)) {
          _conversations.insert(
            0,
            StaysConversation(cabin: cabin, messages: const []),
          );
        }
        _section = StaysSection.inbox;
        _selectConversation(cabin.id);
      });

  void _onConversationSelected(String cabinId) =>
      setState(() => _selectConversation(cabinId));

  void _selectConversation(String cabinId) {
    _conversationCabinId = cabinId;
    final index = _conversations.indexWhere((c) => c.cabin.id == cabinId);
    if (index != -1) {
      _conversations[index] = _conversations[index].copyWith(unread: 0);
    }
  }

  void _onMessageSent(String cabinId, ImpaktfullUiChatItem message) =>
      setState(() {
        final index = _conversations.indexWhere((c) => c.cabin.id == cabinId);
        if (index == -1) return;
        final conversation = _conversations[index];
        _conversations[index] = conversation.copyWith(
          messages: [message, ...conversation.messages],
        );
      });

  void _onTripRated(StaysTrip trip, double rating) => setState(() {
        final index = _trips.indexOf(trip);
        if (index == -1) return;
        _trips[index] = trip.copyWith(rating: rating);
      });

  void _onReserved(StaysTrip trip) => setState(() {
        _trips.insert(0, trip);
        _cabin = null;
        _section = StaysSection.trips;
      });
}
