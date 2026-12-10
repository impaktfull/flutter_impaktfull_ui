import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Where a cabin is: the filter chips of Explore.
enum StaysSetting {
  fjord('Fjord'),
  lakeside('Lakeside'),
  river('River'),
  coast('Coast');

  final String title;

  const StaysSetting(this.title);

  ImpaktfullUiAsset get icon => ImpaktfullUiAsset.icon(switch (this) {
        StaysSetting.fjord => PhosphorIcons.mountains,
        StaysSetting.lakeside => PhosphorIcons.tree,
        StaysSetting.river => PhosphorIcons.waves,
        StaysSetting.coast => PhosphorIcons.sailboat,
      });
}

class StaysHost {
  final String id;
  final String name;
  final String replyTime;

  const StaysHost({
    required this.id,
    required this.name,
    required this.replyTime,
  });

  String get firstName => name.split(' ').first;

  String get initials => [
        for (final part in name.split(' ')) part[0],
      ].join();
}

class StaysReview {
  final String author;
  final String date;
  final double rating;
  final String text;

  const StaysReview({
    required this.author,
    required this.date,
    required this.rating,
    required this.text,
  });
}

class StaysCabin {
  final String id;
  final String name;
  final String place;
  final String country;
  final StaysSetting setting;
  final int pricePerNight;
  final double rating;
  final int reviewCount;
  final int sleeps;
  final int bedrooms;
  final StaysHost host;
  final String summary;
  final List<String> amenities;
  final bool isGuestFavourite;

  /// Varies the artwork of the cabin.
  final int seed;

  const StaysCabin({
    required this.id,
    required this.name,
    required this.place,
    required this.country,
    required this.setting,
    required this.pricePerNight,
    required this.rating,
    required this.reviewCount,
    required this.sleeps,
    required this.bedrooms,
    required this.host,
    required this.summary,
    required this.amenities,
    required this.seed,
    this.isGuestFavourite = false,
  });

  String get location => '$place, $country';
}

class StaysTrip {
  final StaysCabin cabin;
  final DateTime checkIn;
  final DateTime checkOut;
  final int guests;
  final String reference;

  /// The rating the guest gave after the stay, null until rated.
  final double? rating;

  const StaysTrip({
    required this.cabin,
    required this.checkIn,
    required this.checkOut,
    required this.guests,
    required this.reference,
    this.rating,
  });

  int get nights => checkOut.difference(checkIn).inDays;

  StaysTrip copyWith({double? rating}) => StaysTrip(
        cabin: cabin,
        checkIn: checkIn,
        checkOut: checkOut,
        guests: guests,
        reference: reference,
        rating: rating ?? this.rating,
      );
}

class StaysConversation {
  final StaysCabin cabin;

  /// Newest first, the order of `ImpaktfullUiChat`.
  final List<ImpaktfullUiChatItem> messages;
  final int unread;

  const StaysConversation({
    required this.cabin,
    required this.messages,
    this.unread = 0,
  });

  StaysHost get host => cabin.host;

  StaysConversation copyWith({
    List<ImpaktfullUiChatItem>? messages,
    int? unread,
  }) =>
      StaysConversation(
        cabin: cabin,
        messages: messages ?? this.messages,
        unread: unread ?? this.unread,
      );
}

/// The data of Harbor & Pine. "Today" is fixed, so the demo looks the same
/// on every day.
abstract final class StaysData {
  static const companyName = 'Harbor & Pine';
  static const guestId = 'guest';
  static const guestName = 'Noor Vermeulen';
  static const guestEmail = 'noor@vermeulen.be';

  static final today = DateTime(2026, 10, 12);

  static const minPrice = 80.0;
  static const maxPrice = 300.0;

  static const _ingrid = StaysHost(
    id: 'ingrid',
    name: 'Ingrid Solheim',
    replyTime: 'Usually replies within an hour',
  );
  static const _callum = StaysHost(
    id: 'callum',
    name: 'Callum Fraser',
    replyTime: 'Usually replies within a few hours',
  );
  static const _margaux = StaysHost(
    id: 'margaux',
    name: 'Margaux Lambert',
    replyTime: 'Usually replies within an hour',
  );
  static const _aino = StaysHost(
    id: 'aino',
    name: 'Aino Virtanen',
    replyTime: 'Usually replies within a day',
  );

  static const cabins = [
    StaysCabin(
      id: 'fjordlys',
      name: 'Fjordlys',
      place: 'Balestrand',
      country: 'Norway',
      setting: StaysSetting.fjord,
      pricePerNight: 212,
      rating: 4.92,
      reviewCount: 148,
      sleeps: 4,
      bedrooms: 2,
      host: _ingrid,
      isGuestFavourite: true,
      seed: 1,
      summary: 'A timber cabin on a rock above the Sognefjord, with a '
          'wood-fired sauna on the water and a rowing boat for the calm '
          'mornings. The ferry to Fjærland leaves ten minutes away.',
      amenities: [
        'Wood-fired sauna',
        'Private jetty',
        'Rowing boat',
        'Wood stove',
        'Fast wifi',
        'Self check-in',
      ],
    ),
    StaysCabin(
      id: 'loch-eilt-bothy',
      name: 'Loch Eilt Bothy',
      place: 'Lochaber',
      country: 'Scotland',
      setting: StaysSetting.lakeside,
      pricePerNight: 146,
      rating: 4.81,
      reviewCount: 203,
      sleeps: 2,
      bedrooms: 1,
      host: _callum,
      seed: 2,
      summary: 'A restored stone bothy on the shore of Loch Eilt, with the '
          'steam train passing twice a day. No neighbours, a peat fire and '
          'the darkest skies of the Highlands.',
      amenities: [
        'Peat fire',
        'Pet friendly',
        'Lochside fire pit',
        'Walking boots dryer',
        'Self check-in',
      ],
    ),
    StaysCabin(
      id: 'cabane-du-heron',
      name: 'La Cabane du Héron',
      place: 'Bouillon',
      country: 'Belgium',
      setting: StaysSetting.river,
      pricePerNight: 128,
      rating: 4.77,
      reviewCount: 96,
      sleeps: 4,
      bedrooms: 2,
      host: _margaux,
      seed: 3,
      summary: 'On stilts above a bend of the Semois, deep in the Ardennes. '
          'Kayaks at the door, a cedar hot tub on the deck and the castle '
          'of Bouillon a short walk upstream.',
      amenities: [
        'Cedar hot tub',
        'Two kayaks',
        'Pet friendly',
        'Wood stove',
        'Breakfast basket',
      ],
    ),
    StaysCabin(
      id: 'saimaa-shore-house',
      name: 'Saimaa Shore House',
      place: 'Puumala',
      country: 'Finland',
      setting: StaysSetting.lakeside,
      pricePerNight: 238,
      rating: 4.95,
      reviewCount: 61,
      sleeps: 6,
      bedrooms: 3,
      host: _aino,
      isGuestFavourite: true,
      seed: 4,
      summary: 'A pine house on its own island in Lake Saimaa, reached by a '
          'footbridge. A smoke sauna, a swimming ladder into the lake and a '
          'long table for slow dinners.',
      amenities: [
        'Smoke sauna',
        'Own island',
        'Rowing boat',
        'Fast wifi',
        'Wood stove',
        'Dishwasher',
      ],
    ),
    StaysCabin(
      id: 'hardanger-treehouse',
      name: 'Hardanger Treehouse',
      place: 'Ulvik',
      country: 'Norway',
      setting: StaysSetting.fjord,
      pricePerNight: 264,
      rating: 4.88,
      reviewCount: 112,
      sleeps: 2,
      bedrooms: 1,
      host: _ingrid,
      seed: 5,
      summary: 'Eight metres up in the orchards of Ulvik, with a glass wall '
          'onto the Hardangerfjord. Cider from the farm below is in the '
          'fridge when you arrive.',
      amenities: [
        'Fjord view',
        'Outdoor bath',
        'Farm cider',
        'Self check-in',
      ],
    ),
    StaysCabin(
      id: 'lough-hyne-cottage',
      name: 'Lough Hyne Cottage',
      place: 'West Cork',
      country: 'Ireland',
      setting: StaysSetting.coast,
      pricePerNight: 158,
      rating: 4.73,
      reviewCount: 187,
      sleeps: 4,
      bedrooms: 2,
      host: _callum,
      seed: 6,
      summary: 'A whitewashed cottage on the saltwater lake of Lough Hyne. '
          'Night kayaking among the glowing plankton, and a pub with live '
          'music in Baltimore.',
      amenities: [
        'Sea kayaks',
        'Pet friendly',
        'Wood stove',
        'Garden',
      ],
    ),
    StaysCabin(
      id: 'semois-loop-cabin',
      name: 'Semois Loop Cabin',
      place: 'Frahan',
      country: 'Belgium',
      setting: StaysSetting.river,
      pricePerNight: 104,
      rating: 4.69,
      reviewCount: 240,
      sleeps: 2,
      bedrooms: 1,
      host: _margaux,
      seed: 7,
      summary: 'A small wooden cabin inside the famous loop of the Semois, '
          'with the Tombeau du Géant viewpoint an hour up the hill.',
      amenities: [
        'River access',
        'Fire pit',
        'Bikes',
        'Self check-in',
      ],
    ),
    StaysCabin(
      id: 'inverie-boathouse',
      name: 'Inverie Boathouse',
      place: 'Knoydart',
      country: 'Scotland',
      setting: StaysSetting.coast,
      pricePerNight: 192,
      rating: 4.9,
      reviewCount: 54,
      sleeps: 3,
      bedrooms: 1,
      host: _callum,
      isGuestFavourite: true,
      seed: 8,
      summary: 'A converted boathouse on the only road-less peninsula of '
          'mainland Britain. You arrive by ferry from Mallaig; the most '
          'remote pub of the country is next door.',
      amenities: [
        'Sea view',
        'Wood stove',
        'Ferry pick-up',
        'Fast wifi',
      ],
    ),
  ];

  static StaysCabin cabinById(String id) =>
      cabins.firstWhere((cabin) => cabin.id == id);

  static const reviews = [
    StaysReview(
      author: 'Lotte',
      date: 'September 2026',
      rating: 5,
      text: 'We watched porpoises from the sauna. Ingrid left fresh bread '
          'and a hand-drawn map of the best walks.',
    ),
    StaysReview(
      author: 'James',
      date: 'August 2026',
      rating: 4.5,
      text: 'Spotless, quiet and exactly like the photos. The road up is '
          'steep, a small car is easier.',
    ),
    StaysReview(
      author: 'Sanne',
      date: 'July 2026',
      rating: 5,
      text: 'The best night of sleep in years. We are already planning to '
          'come back in winter for the northern lights.',
    ),
  ];

  /// The share of the reviews per star, from 5 down to 1.
  static const ratingDistribution = [0.86, 0.1, 0.03, 0.01, 0.0];

  static const requestSuggestions = [
    'Early check-in',
    'Late check-out',
    'Firewood',
    'Baby cot',
    'Kayak',
    'Breakfast basket',
    'Dog bed',
    'Airport transfer',
  ];

  static List<StaysTrip> trips() => [
        StaysTrip(
          cabin: cabinById('saimaa-shore-house'),
          checkIn: DateTime(2026, 10, 24),
          checkOut: DateTime(2026, 10, 28),
          guests: 4,
          reference: 'HP-48213',
        ),
        StaysTrip(
          cabin: cabinById('loch-eilt-bothy'),
          checkIn: DateTime(2026, 12, 27),
          checkOut: DateTime(2027, 1, 2),
          guests: 2,
          reference: 'HP-50177',
        ),
        StaysTrip(
          cabin: cabinById('cabane-du-heron'),
          checkIn: DateTime(2026, 8, 14),
          checkOut: DateTime(2026, 8, 17),
          guests: 3,
          reference: 'HP-44902',
        ),
        StaysTrip(
          cabin: cabinById('fjordlys'),
          checkIn: DateTime(2026, 6, 2),
          checkOut: DateTime(2026, 6, 7),
          guests: 2,
          reference: 'HP-41356',
          rating: 5,
        ),
      ];

  static List<StaysConversation> conversations() => [
        StaysConversation(
          cabin: cabinById('saimaa-shore-house'),
          unread: 2,
          messages: [
            _message(
                'aino',
                10,
                9,
                42,
                'The boat has a new engine this year, so you can reach the '
                    'village shop in ten minutes.'),
            _message(
                'aino',
                10,
                9,
                41,
                'Hei Noor! The key is in the lockbox by the footbridge, the '
                    'code follows the day before you arrive.'),
            _message(
                guestId,
                10,
                8,
                18,
                'Hi Aino, we land in Helsinki at 13:40 on the 24th. Is a '
                'check-in around 18:00 fine?'),
          ],
        ),
        StaysConversation(
          cabin: cabinById('loch-eilt-bothy'),
          messages: [
            _message(guestId, 9, 20, 30,
                'Perfect, thank you. We will bring our own walking boots.'),
            _message(
                'callum',
                9,
                20,
                12,
                'Of course, dogs are welcome. There is a towel for muddy paws '
                    'by the door.'),
            _message(guestId, 9, 19, 55,
                'Hello Callum, can we bring our dog Moss for New Year?'),
          ],
        ),
        StaysConversation(
          cabin: cabinById('cabane-du-heron'),
          messages: [
            _message(
                'margaux',
                8,
                18,
                11,
                'Merci pour votre avis, Noor! The herons will be waiting for '
                    'you next summer.'),
            _message(guestId, 8, 17, 10,
                'We left the key in the box. Thank you for a lovely stay!'),
          ],
        ),
      ];

  static ImpaktfullUiChatItem _message(
    String senderId,
    int month,
    int day,
    int minute,
    String message,
  ) =>
      ImpaktfullUiChatItem(
        senderId: senderId,
        timestamp: DateTime(2026, month, day, 9 + minute % 9, minute),
        message: message,
        status: senderId == guestId ? ImpaktfullUiChatStatus.received : null,
      );

  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static String formatDate(DateTime date) => '${_months[date.month - 1]} '
      '${date.day}';

  static String formatRange(DateTime start, DateTime end) {
    if (start.month == end.month && start.year == end.year) {
      return '${formatDate(start)} – ${end.day}';
    }
    return '${formatDate(start)} – ${formatDate(end)}';
  }

  static String formatRating(double rating) =>
      rating.toStringAsFixed(2).replaceFirst(RegExp(r'0$'), '');

  static String formatPrice(num price) {
    final digits = price.round().toString();
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
      buffer.write(digits[i]);
    }
    return '€$buffer';
  }
}
