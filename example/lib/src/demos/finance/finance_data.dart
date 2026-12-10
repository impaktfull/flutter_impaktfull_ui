import 'package:impaktfull_ui/impaktfull_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The categories of a transaction, with their filter chip and icon.
enum FinanceCategory {
  housing('Housing', PhosphorIcons.house),
  groceries('Groceries', PhosphorIcons.shoppingCart),
  dining('Dining out', PhosphorIcons.forkKnife),
  transport('Transport', PhosphorIcons.train),
  shopping('Shopping', PhosphorIcons.bag),
  income('Income', PhosphorIcons.handCoins),
  other('Other', PhosphorIcons.coins);

  final String title;
  final IconData _icon;

  const FinanceCategory(this.title, this._icon);

  ImpaktfullUiAsset get icon => ImpaktfullUiAsset.icon(_icon);
}

enum FinanceTransactionStatus {
  completed('Completed', ImpaktfullUiBadgeType.success),
  pending('Pending', ImpaktfullUiBadgeType.warning),
  declined('Declined', ImpaktfullUiBadgeType.error);

  final String title;
  final ImpaktfullUiBadgeType badgeType;

  const FinanceTransactionStatus(this.title, this.badgeType);
}

/// The period the transactions are shown for.
enum FinancePeriod {
  week('Week', 7),
  month('Month', 30),
  year('Year', 365);

  final String title;

  /// How many days back the period goes.
  final int days;

  const FinancePeriod(this.title, this.days);
}

class FinanceTransaction {
  final String id;
  final String merchant;
  final FinanceCategory category;

  /// The day of the transaction, as it is shown.
  final String date;

  /// Days before today (Monday 30 November), to filter on a period.
  final int daysAgo;

  /// Negative for money that went out.
  final double amount;
  final FinanceTransactionStatus status;
  final String method;

  const FinanceTransaction({
    required this.id,
    required this.merchant,
    required this.category,
    required this.date,
    required this.daysAgo,
    required this.amount,
    required this.method,
    this.status = FinanceTransactionStatus.completed,
  });

  bool get isIncome => amount > 0;
}

class FinanceAccount {
  final String name;
  final String iban;
  final double balance;
  final ImpaktfullUiAsset icon;

  const FinanceAccount({
    required this.name,
    required this.iban,
    required this.balance,
    required this.icon,
  });
}

class FinanceCard {
  final String name;
  final String type;
  final String lastDigits;
  final String expiry;
  final double monthlyLimit;
  final double spentThisMonth;

  const FinanceCard({
    required this.name,
    required this.type,
    required this.lastDigits,
    required this.expiry,
    required this.monthlyLimit,
    required this.spentThisMonth,
  });
}

/// The (made up) data of Lena, a customer of Fernbank. Everything is fixed,
/// so the demo looks the same every day: "today" is Monday 30 November.
abstract final class FinanceData {
  static const bankName = 'Fernbank';
  static const userName = 'Lena Verhoeven';
  static const userFirstName = 'Lena';
  static const userEmail = 'lena@verhoeven.be';
  static const today = 'Monday 30 November';

  static final accounts = [
    FinanceAccount(
      name: 'Everyday',
      iban: 'BE68 5390 0754 4021',
      balance: 4218.36,
      icon: ImpaktfullUiAsset.icon(PhosphorIcons.wallet),
    ),
    FinanceAccount(
      name: 'Rainy day savings',
      iban: 'BE71 0961 2345 6769',
      balance: 12750.00,
      icon: ImpaktfullUiAsset.icon(PhosphorIcons.piggyBank),
    ),
    FinanceAccount(
      name: 'Joint · Home',
      iban: 'BE43 0682 9928 1157',
      balance: 1904.12,
      icon: ImpaktfullUiAsset.icon(PhosphorIcons.house),
    ),
  ];

  static double get totalBalance =>
      accounts.fold(0, (total, account) => total + account.balance);

  static const cards = [
    FinanceCard(
      name: 'Everyday debit',
      type: 'Physical card',
      lastDigits: '4021',
      expiry: '08/29',
      monthlyLimit: 2500,
      spentThisMonth: 1312.40,
    ),
    FinanceCard(
      name: 'Online shopping',
      type: 'Virtual card',
      lastDigits: '7730',
      expiry: '03/28',
      monthlyLimit: 600,
      spentThisMonth: 451.60,
    ),
  ];

  /// The months of the spending chart, the last one is the current month.
  static const spendingMonths = ['Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov'];

  /// What went out per month, in euro.
  static const spendingPerMonth = [
    2140.0,
    2310.0,
    1985.0,
    2045.0,
    1890.0,
    1764.0
  ];

  /// Where the money of November went: at most five slices.
  static const spendingByCategory = [
    (FinanceCategory.housing, 820.0),
    (FinanceCategory.groceries, 412.0),
    (FinanceCategory.transport, 196.0),
    (FinanceCategory.dining, 174.0),
    (FinanceCategory.other, 162.0),
  ];

  static const incomeThisMonth = 3250.0;
  static const spentThisMonth = 1764.0;

  static const transactions = [
    FinanceTransaction(
      id: 'TX-24117',
      merchant: 'Bakkerij Mertens',
      category: FinanceCategory.groceries,
      date: 'Today, 08:12',
      daysAgo: 0,
      amount: -7.40,
      method: 'Debit •• 4021',
      status: FinanceTransactionStatus.pending,
    ),
    FinanceTransaction(
      id: 'TX-24116',
      merchant: 'Northline Rail',
      category: FinanceCategory.transport,
      date: 'Sun 29 Nov',
      daysAgo: 1,
      amount: -38.60,
      method: 'Debit •• 4021',
    ),
    FinanceTransaction(
      id: 'TX-24115',
      merchant: 'Brasserie Ondine',
      category: FinanceCategory.dining,
      date: 'Sat 28 Nov',
      daysAgo: 2,
      amount: -86.50,
      method: 'Debit •• 4021',
    ),
    FinanceTransaction(
      id: 'TX-24114',
      merchant: 'Atelier Noor',
      category: FinanceCategory.shopping,
      date: 'Fri 27 Nov',
      daysAgo: 3,
      amount: -129.00,
      method: 'Virtual •• 7730',
    ),
    FinanceTransaction(
      id: 'TX-24113',
      merchant: 'Marché Verde',
      category: FinanceCategory.groceries,
      date: 'Thu 26 Nov',
      daysAgo: 4,
      amount: -64.35,
      method: 'Debit •• 4021',
    ),
    FinanceTransaction(
      id: 'TX-24112',
      merchant: 'Kiosk Lumen',
      category: FinanceCategory.other,
      date: 'Wed 25 Nov',
      daysAgo: 5,
      amount: -12.00,
      method: 'Virtual •• 7730',
      status: FinanceTransactionStatus.declined,
    ),
    FinanceTransaction(
      id: 'TX-24111',
      merchant: 'Salary · Lumio BV',
      category: FinanceCategory.income,
      date: 'Wed 25 Nov',
      daysAgo: 5,
      amount: 3250.00,
      method: 'Transfer',
    ),
    FinanceTransaction(
      id: 'TX-24110',
      merchant: 'Velo Stad bike share',
      category: FinanceCategory.transport,
      date: 'Mon 23 Nov',
      daysAgo: 7,
      amount: -4.50,
      method: 'Debit •• 4021',
    ),
    FinanceTransaction(
      id: 'TX-24109',
      merchant: 'Café Lumière',
      category: FinanceCategory.dining,
      date: 'Fri 20 Nov',
      daysAgo: 10,
      amount: -18.20,
      method: 'Debit •• 4021',
    ),
    FinanceTransaction(
      id: 'TX-24108',
      merchant: 'Stroom Energy',
      category: FinanceCategory.housing,
      date: 'Wed 18 Nov',
      daysAgo: 12,
      amount: -132.00,
      method: 'Direct debit',
    ),
    FinanceTransaction(
      id: 'TX-24107',
      merchant: 'Refund · Atelier Noor',
      category: FinanceCategory.income,
      date: 'Tue 17 Nov',
      daysAgo: 13,
      amount: 49.00,
      method: 'Virtual •• 7730',
    ),
    FinanceTransaction(
      id: 'TX-24106',
      merchant: 'Marché Verde',
      category: FinanceCategory.groceries,
      date: 'Sat 14 Nov',
      daysAgo: 16,
      amount: -92.10,
      method: 'Debit •• 4021',
    ),
    FinanceTransaction(
      id: 'TX-24105',
      merchant: 'Spotlight Music',
      category: FinanceCategory.other,
      date: 'Thu 12 Nov',
      daysAgo: 18,
      amount: -10.99,
      method: 'Virtual •• 7730',
    ),
    FinanceTransaction(
      id: 'TX-24104',
      merchant: 'Parking Centrum',
      category: FinanceCategory.transport,
      date: 'Tue 10 Nov',
      daysAgo: 20,
      amount: -14.00,
      method: 'Debit •• 4021',
    ),
    FinanceTransaction(
      id: 'TX-24103',
      merchant: 'Rent · Kade 14',
      category: FinanceCategory.housing,
      date: 'Sun 1 Nov',
      daysAgo: 29,
      amount: -688.00,
      method: 'Standing order',
    ),
    FinanceTransaction(
      id: 'TX-24021',
      merchant: 'Salary · Lumio BV',
      category: FinanceCategory.income,
      date: 'Sun 25 Oct',
      daysAgo: 36,
      amount: 3250.00,
      method: 'Transfer',
    ),
    FinanceTransaction(
      id: 'TX-24014',
      merchant: 'Pharma Hof',
      category: FinanceCategory.other,
      date: 'Mon 19 Oct',
      daysAgo: 42,
      amount: -23.80,
      method: 'Debit •• 4021',
    ),
    FinanceTransaction(
      id: 'TX-23902',
      merchant: 'Rent · Kade 14',
      category: FinanceCategory.housing,
      date: 'Thu 1 Oct',
      daysAgo: 60,
      amount: -688.00,
      method: 'Standing order',
    ),
  ];

  /// The people Lena sent money to before.
  static const recentPayees = ['Noor Haddad', 'Milan De Smet', 'Ines Peeters'];
}

/// `€1,234.50`, with a thousands separator and two decimals.
String formatEuro(double value, {bool withSign = false}) {
  final totalCents = (value.abs() * 100).round();
  final whole = totalCents ~/ 100;
  final cents = totalCents % 100;
  final digits = whole.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
    buffer.write(digits[i]);
  }
  final amount = '€$buffer.${cents.toString().padLeft(2, '0')}';
  if (!withSign) return value < 0 ? '−$amount' : amount;
  // The sign shows the direction, not only the colour.
  return value < 0 ? '−$amount' : '+$amount';
}

/// `€1.2K` for the axis of a chart.
String formatEuroShort(double value) {
  if (value.abs() >= 1000) {
    return '€${(value / 1000).toStringAsFixed(1)}K';
  }
  return '€${value.round()}';
}
