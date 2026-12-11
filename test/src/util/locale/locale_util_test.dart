import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impaktfull_ui/src/util/locale/locale_util.dart';
import 'package:intl/intl.dart';

void main() {
  test('a locale without intl data uses the default intl locale', () {
    expect(ImpaktfullUiLocaleUtil.intlDateLocale(const Locale('xx')), isNull);
    expect(
      ImpaktfullUiLocaleUtil.intlNumberLocale(const Locale('xx')),
      isNull,
    );
    expect(ImpaktfullUiLocaleUtil.intlNumberLocale(const Locale('nl')), 'nl');
  });

  group('an app that sets Intl.defaultLocale to a locale without data', () {
    late String? defaultLocale;

    setUp(() {
      defaultLocale = Intl.defaultLocale;
      Intl.defaultLocale = 'xx_XX';
    });

    tearDown(() => Intl.defaultLocale = defaultLocale);

    Future<BuildContext> pumpUnknownLocale(WidgetTester tester) async {
      late BuildContext context;
      await tester.pumpWidget(
        Localizations(
          locale: const Locale('xx'),
          delegates: const [DefaultWidgetsLocalizations.delegate],
          child: Builder(
            builder: (value) {
              context = value;
              return const SizedBox();
            },
          ),
        ),
      );
      return context;
    }

    testWidgets('numbers fall back to a plain format', (tester) async {
      final context = await pumpUnknownLocale(tester);
      expect(ImpaktfullUiLocaleUtil.formatPercentage(context, 0.5), '50%');
      expect(ImpaktfullUiLocaleUtil.formatCompactNumber(context, 12), '12');
      expect(ImpaktfullUiLocaleUtil.formatCompactNumber(context, 2.5), '2.5');
      expect(ImpaktfullUiLocaleUtil.formatDecimal(context, 1.5), '1.50');
      expect(
        ImpaktfullUiLocaleUtil.formatDecimal(context, 1.5, fractionDigits: 1),
        '1.5',
      );
    });

    testWidgets('dates fall back to the English formats', (tester) async {
      final context = await pumpUnknownLocale(tester);
      expect(
        ImpaktfullUiLocaleUtil.formatMonthYear(context, DateTime(2024, 3, 5)),
        'March 2024',
      );
      expect(
        ImpaktfullUiLocaleUtil.formatWeekdayShort(
            context, DateTime(2024, 3, 5)),
        'Tue',
      );
      expect(ImpaktfullUiLocaleUtil.amPmLabels(context), ['AM', 'PM']);
    });
  });
}
