import 'package:flutter_test/flutter_test.dart';
import 'package:ibsdiary/core/l10n/arabic.dart';
import 'package:ibsdiary/core/l10n/strings.dart';

void main() {
  test('Arabic counts agree with the number', () {
    String day(int n) => countWithUnit(
          n,
          'ar',
          one: 'يوم واحد',
          two: 'يومان',
          few: 'أيام',
          many: 'يومًا',
          singular: 'day',
          plural: 'days',
        );
    expect(day(1), 'يوم واحد');
    expect(day(2), 'يومان');
    expect(day(3), '3 أيام');
    expect(day(10), '10 أيام');
    expect(day(11), '11 يومًا');
    expect(day(14), '14 يومًا');
    expect(day(99), '99 يومًا');
    expect(day(100), '100 يومًا');
  });

  test('Arabic ordinals are words, not digits', () {
    expect(arOrdinal(1), 'الأول');
    expect(arOrdinal(3), 'الثالث');
    expect(arOrdinal(10), 'العاشر');
    expect(arOrdinal(12), 'الثاني عشر');
  });

  test('English counts only need a singular and a plural', () {
    String day(int n) => countWithUnit(
          n,
          'en',
          one: 'يوم واحد',
          two: 'يومان',
          few: 'أيام',
          many: 'يومًا',
          singular: 'day',
          plural: 'days',
        );
    expect(day(1), '1 day');
    expect(day(2), '2 days');
    expect(day(11), '11 days');
  });

  test('the noun after a number agrees with the number', () {
    // The shared chrome wrote "12 تسجيلات", which is the same mistake as
    // "4 يوم": three to ten take the plural, eleven and up the singular.
    expect(entriesCount(1, 'ar'), 'تسجيل واحد');
    expect(entriesCount(2, 'ar'), 'تسجيلان');
    expect(entriesCount(5, 'ar'), '5 تسجيلات');
    expect(entriesCount(10, 'ar'), '10 تسجيلات');
    expect(entriesCount(12, 'ar'), '12 تسجيلاً');
    expect(entriesCount(1, 'en'), '1 entry');
    expect(entriesCount(5, 'en'), '5 entries');

    expect(stepsDone(9, 36, 'ar'), '9 من 36 خطوة مكتملة');
    expect(stepsDone(4, 5, 'ar'), '4 من 5 خطوات مكتملة');
    expect(stepsDone(2, 2, 'ar'), 'اكتملت الخطوتان');
    expect(stepsDone(1, 2, 'ar'), '1 من خطوتين مكتملة');
    expect(stepsDone(1, 1, 'ar'), 'خطوة واحدة مكتملة');
    expect(stepsDone(9, 36, 'en'), '9 of 36 steps completed');
  });

  test('a counted noun is never left in the singular after 3 to 10', () {
    for (var n = 3; n <= 10; n++) {
      expect(entriesCount(n, 'ar'), endsWith('تسجيلات'), reason: '$n');
    }
    for (var n = 11; n <= 99; n++) {
      expect(entriesCount(n, 'ar'), endsWith('تسجيلاً'), reason: '$n');
    }
  });
}
