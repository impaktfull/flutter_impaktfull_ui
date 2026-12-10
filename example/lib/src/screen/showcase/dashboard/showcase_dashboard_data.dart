import 'dart:math';

import 'package:impaktfull_ui/impaktfull_ui.dart';

/// The sample data of the dashboard showcase: Brewline, a (made up) webshop
/// that sells coffee subscriptions.
enum ShowcaseDashboardRange {
  week('7 days'),
  month('30 days'),
  year('12 months');

  final String title;

  const ShowcaseDashboardRange(this.title);
}

class ShowcaseDashboardKpi {
  final String title;
  final String value;
  final String trend;
  final bool isTrendUp;
  final bool isGood;

  const ShowcaseDashboardKpi({
    required this.title,
    required this.value,
    required this.trend,
    required this.isTrendUp,
    required this.isGood,
  });
}

class ShowcaseDashboardPlan {
  final String name;
  final int subscribers;
  final double share;

  const ShowcaseDashboardPlan({
    required this.name,
    required this.subscribers,
    required this.share,
  });
}

/// Only the statuses that need attention get a colour: a calm table reads
/// faster than one where every row shouts.
enum ShowcaseDashboardOrderStatus {
  paid('Paid', ImpaktfullUiBadgeType.neutral),
  pending('Pending', ImpaktfullUiBadgeType.warning),
  refunded('Refunded', ImpaktfullUiBadgeType.neutral),
  failed('Failed', ImpaktfullUiBadgeType.error);

  final String title;
  final ImpaktfullUiBadgeType badgeType;

  const ShowcaseDashboardOrderStatus(this.title, this.badgeType);
}

class ShowcaseDashboardOrder {
  final String id;
  final String customer;
  final String email;
  final String plan;
  final String date;
  final String amount;
  final ShowcaseDashboardOrderStatus status;

  const ShowcaseDashboardOrder({
    required this.id,
    required this.customer,
    required this.email,
    required this.plan,
    required this.date,
    required this.amount,
    required this.status,
  });
}

class ShowcaseDashboardData {
  const ShowcaseDashboardData._();

  static const companyName = 'Brewline';
  static const userName = 'Sofie Janssens';
  static const userEmail = 'sofie@brewline.coffee';

  static List<ShowcaseDashboardKpi> kpis(ShowcaseDashboardRange range) =>
      switch (range) {
        ShowcaseDashboardRange.week => const [
            ShowcaseDashboardKpi(
              title: 'Revenue',
              value: '€11,480',
              trend: '4.2%',
              isTrendUp: true,
              isGood: true,
            ),
            ShowcaseDashboardKpi(
              title: 'New subscribers',
              value: '86',
              trend: '12.0%',
              isTrendUp: true,
              isGood: true,
            ),
            ShowcaseDashboardKpi(
              title: 'Orders',
              value: '342',
              trend: '6.5%',
              isTrendUp: true,
              isGood: true,
            ),
            ShowcaseDashboardKpi(
              title: 'Churn rate',
              value: '1.9%',
              trend: '0.3 pt',
              isTrendUp: false,
              isGood: true,
            ),
          ],
        ShowcaseDashboardRange.month => const [
            ShowcaseDashboardKpi(
              title: 'Revenue',
              value: '€48,210',
              trend: '12.4%',
              isTrendUp: true,
              isGood: true,
            ),
            ShowcaseDashboardKpi(
              title: 'New subscribers',
              value: '312',
              trend: '8.1%',
              isTrendUp: true,
              isGood: true,
            ),
            ShowcaseDashboardKpi(
              title: 'Orders',
              value: '1,406',
              trend: '9.7%',
              isTrendUp: true,
              isGood: true,
            ),
            ShowcaseDashboardKpi(
              title: 'Churn rate',
              value: '2.1%',
              trend: '0.2 pt',
              isTrendUp: true,
              isGood: false,
            ),
          ],
        ShowcaseDashboardRange.year => const [
            ShowcaseDashboardKpi(
              title: 'Revenue',
              value: '€512,940',
              trend: '31.6%',
              isTrendUp: true,
              isGood: true,
            ),
            ShowcaseDashboardKpi(
              title: 'New subscribers',
              value: '3,870',
              trend: '22.4%',
              isTrendUp: true,
              isGood: true,
            ),
            ShowcaseDashboardKpi(
              title: 'Orders',
              value: '16,212',
              trend: '18.9%',
              isTrendUp: true,
              isGood: true,
            ),
            ShowcaseDashboardKpi(
              title: 'Churn rate',
              value: '2.4%',
              trend: '0.6 pt',
              isTrendUp: false,
              isGood: true,
            ),
          ],
      };

  /// The revenue in euro per day (week and month) or per month (year).
  static List<double> revenue(ShowcaseDashboardRange range) {
    switch (range) {
      case ShowcaseDashboardRange.week:
        return const [1420, 1385, 1510, 1630, 1890, 2105, 1540];
      case ShowcaseDashboardRange.month:
        // A steady growth with a peak every weekend.
        return [
          for (var day = 0; day < 30; day++)
            1240 +
                day * 14 +
                sin(day / 7 * 2 * pi) * 180 +
                (day % 7 == 5 ? 260 : 0),
        ];
      case ShowcaseDashboardRange.year:
        return const [
          31200,
          32900,
          35400,
          37100,
          38800,
          36900,
          35200,
          39800,
          44100,
          47600,
          50730,
          63210,
        ];
    }
  }

  /// The labels below the revenue chart, spread evenly over its width.
  static List<String> revenueLabels(ShowcaseDashboardRange range) =>
      switch (range) {
        ShowcaseDashboardRange.week => const [
            'Thu',
            'Fri',
            'Sat',
            'Sun',
            'Mon',
            'Tue',
            'Wed',
          ],
        ShowcaseDashboardRange.month => const [
            'Nov 11',
            'Nov 18',
            'Nov 25',
            'Dec 2',
            'Dec 9',
          ],
        ShowcaseDashboardRange.year => const [
            'Jan',
            'Mar',
            'May',
            'Jul',
            'Sep',
            'Nov',
          ],
      };

  static const plans = [
    ShowcaseDashboardPlan(
        name: 'Daily Espresso', subscribers: 1624, share: 0.42),
    ShowcaseDashboardPlan(
        name: 'Filter Lovers', subscribers: 1198, share: 0.31),
    ShowcaseDashboardPlan(
        name: 'Decaf Evenings', subscribers: 581, share: 0.15),
    ShowcaseDashboardPlan(name: 'Office Pack', subscribers: 467, share: 0.12),
  ];

  static const orders = [
    ShowcaseDashboardOrder(
      id: '#BR-10482',
      customer: 'Emma Peeters',
      email: 'emma.peeters@mail.be',
      plan: 'Daily Espresso',
      date: 'Today, 09:41',
      amount: '€24.00',
      status: ShowcaseDashboardOrderStatus.paid,
    ),
    ShowcaseDashboardOrder(
      id: '#BR-10481',
      customer: 'Lucas Maes',
      email: 'lucas@studiomaes.be',
      plan: 'Office Pack',
      date: 'Today, 08:15',
      amount: '€129.00',
      status: ShowcaseDashboardOrderStatus.paid,
    ),
    ShowcaseDashboardOrder(
      id: '#BR-10480',
      customer: 'Noor El Amrani',
      email: 'noor.elamrani@mail.com',
      plan: 'Filter Lovers',
      date: 'Yesterday, 21:03',
      amount: '€19.50',
      status: ShowcaseDashboardOrderStatus.pending,
    ),
    ShowcaseDashboardOrder(
      id: '#BR-10479',
      customer: 'Liam De Smet',
      email: 'liam.desmet@mail.be',
      plan: 'Decaf Evenings',
      date: 'Yesterday, 17:48',
      amount: '€17.00',
      status: ShowcaseDashboardOrderStatus.refunded,
    ),
    ShowcaseDashboardOrder(
      id: '#BR-10478',
      customer: 'Olivia Claes',
      email: 'olivia.claes@mail.be',
      plan: 'Daily Espresso',
      date: 'Dec 8, 14:22',
      amount: '€24.00',
      status: ShowcaseDashboardOrderStatus.paid,
    ),
    ShowcaseDashboardOrder(
      id: '#BR-10477',
      customer: 'Arthur Jacobs',
      email: 'arthur@jacobsbakery.be',
      plan: 'Office Pack',
      date: 'Dec 8, 10:05',
      amount: '€129.00',
      status: ShowcaseDashboardOrderStatus.failed,
    ),
    ShowcaseDashboardOrder(
      id: '#BR-10476',
      customer: 'Mila Wouters',
      email: 'mila.wouters@mail.com',
      plan: 'Filter Lovers',
      date: 'Dec 7, 19:37',
      amount: '€19.50',
      status: ShowcaseDashboardOrderStatus.paid,
    ),
    ShowcaseDashboardOrder(
      id: '#BR-10475',
      customer: 'Jules Mertens',
      email: 'jules.mertens@mail.be',
      plan: 'Daily Espresso',
      date: 'Dec 7, 07:58',
      amount: '€24.00',
      status: ShowcaseDashboardOrderStatus.paid,
    ),
  ];
}
