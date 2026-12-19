import '../../core/state/app_state.dart';

/// One day of the log, reduced to the two numbers the person scored and the
/// food they blamed that day. This is arithmetic over his own record: it says
/// which food was logged on his worse days, never what caused them.
class DayScore {
  const DayScore({
    required this.day,
    required this.score,
    required this.entries,
    required this.foods,
  });

  final DateTime day;

  /// Mean of pain and bloating across the day's entries, on their own scale.
  final double score;

  /// How many entries went into the score, so a single entry is not read as a
  /// whole day.
  final int entries;

  /// The suspect foods logged that day, as he typed them, without duplicates.
  final List<String> foods;
}

/// The last [days] days, newest first, one row per day that has an entry.
List<DayScore> lastDays(
  List<LogEntry> entries, {
  required DateTime now,
  int days = 14,
}) {
  final today = DateTime(now.year, now.month, now.day);
  final start = today.subtract(Duration(days: days - 1));
  final byDay = <String, List<LogEntry>>{};
  for (final entry in entries) {
    final day = DateTime(entry.date.year, entry.date.month, entry.date.day);
    if (day.isBefore(start)) continue;
    if (day.isAfter(today)) continue;
    byDay.putIfAbsent(day.toIso8601String(), () => []).add(entry);
  }
  final out = <DayScore>[];
  byDay.forEach((key, list) {
    final day = DateTime.parse(key);
    var sum = 0.0;
    var counted = 0;
    final foods = <String>[];
    for (final entry in list) {
      final pain = (entry.values['pain'] as num?)?.toDouble();
      final bloating = (entry.values['bloating'] as num?)?.toDouble();
      if (pain != null || bloating != null) {
        sum += ((pain ?? bloating!) + (bloating ?? pain!)) / 2;
        counted++;
      }
      final food = normaliseFood((entry.values['trigger'] as String?) ?? '');
      if (food.isNotEmpty && !foods.contains(food)) foods.add(food);
    }
    out.add(DayScore(
      day: day,
      score: counted == 0 ? 0 : sum / counted,
      entries: list.length,
      foods: foods,
    ));
  });
  out.sort((a, b) => b.day.compareTo(a.day));
  return out;
}

/// A food as it is compared: trimmed, without the case differences that would
/// otherwise split "Onion" and "onion" into two rows.
String normaliseFood(String raw) => raw.trim().replaceAll(RegExp(r'\s+'), ' ');

/// One food, the days it was logged, and the mean score on those days against
/// the mean on the days it was not.
class FoodStat {
  const FoodStat({
    required this.food,
    required this.days,
    required this.meanWith,
    required this.meanWithout,
  });

  final String food;
  final int days;
  final double meanWith;
  final double meanWithout;

  double get difference => meanWith - meanWithout;
}

/// Foods ranked by how much worse the days they were logged on were. A food
/// that appears on one day is a coincidence rather than a pattern, so the
/// caller can raise [minDays].
List<FoodStat> foodStats(List<DayScore> days, {int minDays = 1}) {
  final names = <String>[];
  for (final day in days) {
    for (final food in day.foods) {
      final known = names.any((name) => name.toLowerCase() == food.toLowerCase());
      if (!known) names.add(food);
    }
  }
  final out = <FoodStat>[];
  for (final name in names) {
    final withFood = <double>[];
    final without = <double>[];
    for (final day in days) {
      final has =
          day.foods.any((food) => food.toLowerCase() == name.toLowerCase());
      (has ? withFood : without).add(day.score);
    }
    if (withFood.length < minDays) continue;
    out.add(FoodStat(
      food: name,
      days: withFood.length,
      meanWith: _mean(withFood),
      meanWithout: _mean(without),
    ));
  }
  out.sort((a, b) {
    final byDifference = b.difference.compareTo(a.difference);
    if (byDifference != 0) return byDifference;
    return b.days.compareTo(a.days);
  });
  return out;
}

double _mean(List<double> values) {
  if (values.isEmpty) return 0;
  return values.reduce((a, b) => a + b) / values.length;
}

/// The window as a calendar, oldest first, with null for a day that has no
/// entry, so a bar's position is its date rather than its place in the list.
List<DayScore?> scoreSeries(
  List<DayScore> days, {
  required DateTime now,
  int window = 14,
}) {
  final today = DateTime(now.year, now.month, now.day);
  final byDay = <String, DayScore>{
    for (final day in days) day.day.toIso8601String(): day,
  };
  return [
    for (var back = window - 1; back >= 0; back--)
      byDay[today.subtract(Duration(days: back)).toIso8601String()],
  ];
}
