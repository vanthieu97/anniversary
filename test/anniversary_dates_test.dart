import 'package:flutter_test/flutter_test.dart';
import 'package:ky_niem/src/anniversary_dates.dart';

void main() {
  test('the start date counts as day 1 and the anniversary is today', () {
    final count = countAnniversary(const Ymd(2020, 1, 1), const Ymd(2020, 1, 1));

    expect(count.dayNumber, 1);
    expect(count.daysUntilNext, 0);
    expect(count.yearsDone, 0);
  });

  test('one leap year later is a full year and day 367', () {
    final count = countAnniversary(const Ymd(2020, 1, 1), const Ymd(2021, 1, 1));

    expect(count.daysUntilNext, 0);
    expect(count.yearsDone, 1);
    expect(count.dayNumber, 367);
  });

  test('29 February lands on 28 February in a common year', () {
    final hit = anniversaryOnYear(2, 29, 2021);

    expect(hit.shifted, isTrue);
    expect(hit.date, const Ymd(2021, 2, 28));
    final count = countAnniversary(const Ymd(2020, 2, 29), const Ymd(2021, 2, 28));
    expect(count.daysUntilNext, 0);
    expect(count.yearsDone, 1);
  });

  test('a future date has not started', () {
    final count = countAnniversary(const Ymd(2026, 12, 1), const Ymd(2026, 11, 27));

    expect(count.dayNumber, isNull);
    expect(count.daysUntilNext, 4);
    expect(count.yearsDone, 0);
    expect(cycleProgress(count), isNull);
  });

  test('after this year has passed, the next date is next year', () {
    final count = countAnniversary(const Ymd(2020, 3, 1), const Ymd(2026, 11, 27));

    expect(count.next, const Ymd(2027, 3, 1));
    expect(count.yearsDone, 6);
    expect(count.dayNumber, isNotNull);
  });

  test('an impossible calendar day is rejected', () {
    expect(parseIsoDate('2021-02-29'), isNull);
    expect(parseIsoDate('1899-01-01'), isNull);
    expect(parseIsoDate('2020-02-29'), const Ymd(2020, 2, 29));
  });

  test('counts group thousands with dots', () {
    expect(formatCount(1000), '1.000');
    expect(formatCount(12), '12');
  });
}
