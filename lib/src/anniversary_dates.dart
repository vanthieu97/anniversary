class Ymd {
  const Ymd(this.y, this.m, this.d);

  final int y;
  final int m;
  final int d;

  @override
  bool operator ==(Object other) {
    return other is Ymd && other.y == y && other.m == m && other.d == d;
  }

  @override
  int get hashCode => Object.hash(y, m, d);
}

class YearHit {
  const YearHit(this.date, this.shifted);

  final Ymd date;
  final bool shifted;
}

class AnniversaryCount {
  const AnniversaryCount({
    required this.start,
    required this.today,
    required this.elapsedDays,
    required this.dayNumber,
    required this.next,
    required this.daysUntilNext,
    required this.yearsDone,
  });

  final Ymd start;
  final Ymd today;
  final int elapsedDays;
  final int? dayNumber;
  final Ymd next;
  final int daysUntilNext;
  final int yearsDone;
}

class AnniversaryEntry {
  const AnniversaryEntry({
    required this.id,
    required this.name,
    required this.date,
    required this.icon,
  });

  final String id;
  final String name;
  final String date;
  final String icon;
}

Ymd todayInVietnam(DateTime now) {
  final vietnam = now.toUtc().add(const Duration(hours: 7));
  return Ymd(vietnam.year, vietnam.month, vietnam.day);
}

Ymd? parseIsoDate(String value) {
  final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(value.trim());
  if (match == null) {
    return null;
  }
  final y = int.parse(match.group(1)!);
  final m = int.parse(match.group(2)!);
  final d = int.parse(match.group(3)!);
  if (y < 1900 || y > 2100) {
    return null;
  }
  final probe = DateTime.utc(y, m, d);
  if (probe.year != y || probe.month != m || probe.day != d) {
    return null;
  }
  return Ymd(y, m, d);
}

String toIsoDate(Ymd date) {
  final month = date.m.toString().padLeft(2, '0');
  final day = date.d.toString().padLeft(2, '0');
  return '${date.y}-$month-$day';
}

String formatDay(Ymd date) {
  final day = date.d.toString().padLeft(2, '0');
  final month = date.m.toString().padLeft(2, '0');
  return '$day/$month/${date.y}';
}

bool isLeapYear(int year) {
  return (year % 4 == 0 && year % 100 != 0) || year % 400 == 0;
}

int daysBetween(Ymd from, Ymd to) {
  final start = DateTime.utc(from.y, from.m, from.d);
  final end = DateTime.utc(to.y, to.m, to.d);
  return end.difference(start).inDays;
}

YearHit anniversaryOnYear(int month, int day, int year) {
  if (month == 2 && day == 29 && !isLeapYear(year)) {
    return YearHit(Ymd(year, 2, 28), true);
  }
  return YearHit(Ymd(year, month, day), false);
}

AnniversaryCount countAnniversary(Ymd start, Ymd today) {
  final elapsedDays = daysBetween(start, today);
  final dayNumber = elapsedDays >= 0 ? elapsedDays + 1 : null;
  final thisYearHit = anniversaryOnYear(start.m, start.d, today.y);
  final daysUntilThisYear = daysBetween(today, thisYearHit.date);
  final nextHit = elapsedDays < 0
      ? YearHit(start, false)
      : daysUntilThisYear >= 0
      ? thisYearHit
      : anniversaryOnYear(start.m, start.d, today.y + 1);
  final daysUntilNext = daysBetween(today, nextHit.date);
  final yearsReachedOnNext = nextHit.date.y - start.y;
  return AnniversaryCount(
    start: start,
    today: today,
    elapsedDays: elapsedDays,
    dayNumber: dayNumber,
    next: nextHit.date,
    daysUntilNext: daysUntilNext,
    yearsDone: elapsedDays < 0
        ? 0
        : daysUntilNext == 0
        ? yearsReachedOnNext
        : yearsReachedOnNext - 1,
  );
}

double? cycleProgress(AnniversaryCount count) {
  if (count.dayNumber == null) {
    return null;
  }
  final previous = anniversaryOnYear(
    count.start.m,
    count.start.d,
    count.next.y - 1,
  ).date;
  final total = daysBetween(previous, count.next);
  if (total <= 0) {
    return null;
  }
  return (1 - count.daysUntilNext / total).clamp(0, 1).toDouble();
}

String formatCount(int value) {
  final negative = value < 0;
  final text = value.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < text.length; i++) {
    if (i > 0 && (text.length - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(text[i]);
  }
  return negative ? '-$buffer' : buffer.toString();
}
