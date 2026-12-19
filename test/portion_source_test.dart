import 'package:flutter_test/flutter_test.dart';

import 'package:ibsdiary/data/app_spec.dart';
import 'package:ibsdiary/data/portion_sources.dart';

void main() {
  test('every amount names the same source in both languages', () {
    final withPortion = spec.foods.where((food) => food.hasPortion).toList();
    expect(withPortion, isNotEmpty);
    for (final food in withPortion) {
      final en = portionSourceLabel(food.sourceName, 'en');
      final ar = portionSourceLabel(food.sourceName, 'ar');
      // The line about provenance is the one line that must not be weaker in
      // one language than the other. Both must name the trust and the sheet.
      expect(en, contains('Gloucestershire'), reason: food.nameEn);
      expect(en, contains('FODMAP'), reason: food.nameEn);
      expect(ar, contains('غلوسترشير'), reason: food.nameEn);
      expect(ar, contains('فودماب'), reason: food.nameEn);
      // And neither language may be the vaguer statement: no bare "the NHS".
      expect(ar.trim(), isNot('هيئة الصحة البريطانية'), reason: food.nameEn);
    }
  });

  test('the amount and its source travel together', () {
    for (final food in spec.foods) {
      if (!food.hasPortion) {
        expect(food.sourceName, isEmpty,
            reason: '${food.nameEn} names a source with no amount');
        continue;
      }
      expect(food.sourceName, isNotEmpty, reason: food.nameEn);
      expect(food.sourceUrl, startsWith('https://'), reason: food.nameEn);
      expect(food.portionEn.trim(), isNotEmpty, reason: food.nameEn);
      expect(food.portionAr.trim(), isNotEmpty, reason: food.nameEn);
    }
  });
}
