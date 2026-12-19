import 'package:flutter_test/flutter_test.dart';
import 'package:ibsdiary/core/state/app_state.dart';
import 'package:ibsdiary/features/patterns/patterns.dart';

LogEntry entry(DateTime at, {int? pain, int? bloating, String? food}) => LogEntry(
      date: at,
      values: {
        'pain': ?pain,
        'bloating': ?bloating,
        'trigger': ?food,
      },
    );

void main() {
  test('a day scores the mean of pain and bloating, not the sum', () {
    final now = DateTime(2026, 5, 10, 12);
    final days = lastDays([
      entry(DateTime(2026, 5, 10, 8), pain: 8, bloating: 6, food: 'Onion'),
    ], now: now);
    expect(days.length, 1);
    expect(days.single.score, 7);
    expect(days.single.foods, ['Onion']);
  });

  test('two entries on one day are one day, averaged', () {
    final now = DateTime(2026, 5, 10, 20);
    final days = lastDays([
      entry(DateTime(2026, 5, 10, 8), pain: 4, bloating: 4),
      entry(DateTime(2026, 5, 10, 18), pain: 8, bloating: 8),
    ], now: now);
    expect(days.length, 1);
    expect(days.single.score, 6);
    expect(days.single.entries, 2);
  });

  test('days older than the window are left out', () {
    final now = DateTime(2026, 5, 20, 12);
    final days = lastDays([
      entry(DateTime(2026, 5, 20, 8), pain: 2, bloating: 2),
      entry(DateTime(2026, 4, 1, 8), pain: 9, bloating: 9),
    ], now: now, days: 14);
    expect(days.length, 1);
    expect(days.single.score, 2);
  });

  test('a food logged on worse days ranks above one on better days', () {
    final now = DateTime(2026, 5, 10, 20);
    final days = lastDays([
      entry(DateTime(2026, 5, 10, 8), pain: 9, bloating: 9, food: 'Milk'),
      entry(DateTime(2026, 5, 9, 8), pain: 8, bloating: 8, food: 'Milk'),
      entry(DateTime(2026, 5, 8, 8), pain: 1, bloating: 1, food: 'Rice'),
      entry(DateTime(2026, 5, 7, 8), pain: 2, bloating: 2, food: 'Rice'),
    ], now: now);
    final stats = foodStats(days);
    expect(stats.first.food, 'Milk');
    expect(stats.first.days, 2);
    expect(stats.first.meanWith, 8.5);
    expect(stats.first.meanWithout, 1.5);
    expect(stats.first.difference, 7);
    expect(stats.last.food, 'Rice');
  });

  test('the same food typed in another case is one food', () {
    final now = DateTime(2026, 5, 10, 20);
    final days = lastDays([
      entry(DateTime(2026, 5, 10, 8), pain: 6, bloating: 6, food: 'Onion'),
      entry(DateTime(2026, 5, 9, 8), pain: 4, bloating: 4, food: ' onion '),
    ], now: now);
    final stats = foodStats(days);
    expect(stats.length, 1);
    expect(stats.single.days, 2);
    expect(stats.single.meanWith, 5);
  });

  test('a day with no food logged still counts towards the baseline', () {
    final now = DateTime(2026, 5, 10, 20);
    final days = lastDays([
      entry(DateTime(2026, 5, 10, 8), pain: 9, bloating: 9, food: 'Milk'),
      entry(DateTime(2026, 5, 9, 8), pain: 1, bloating: 1),
    ], now: now);
    final stats = foodStats(days);
    expect(stats.single.food, 'Milk');
    expect(stats.single.meanWith, 9);
    expect(stats.single.meanWithout, 1);
  });

  test('minDays hides a food seen only once', () {
    final now = DateTime(2026, 5, 10, 20);
    final days = lastDays([
      entry(DateTime(2026, 5, 10, 8), pain: 9, bloating: 9, food: 'Milk'),
      entry(DateTime(2026, 5, 9, 8), pain: 1, bloating: 1, food: 'Rice'),
    ], now: now);
    expect(foodStats(days, minDays: 2), isEmpty);
    expect(foodStats(days, minDays: 1).length, 2);
  });
}
