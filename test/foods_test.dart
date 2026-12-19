import 'package:flutter_test/flutter_test.dart';
import 'package:ibsdiary/data/app_spec.dart';

void main() {
  test('a food with a portion always names the source it came from', () {
    for (final food in spec.foods) {
      if (!food.hasPortion) continue;
      expect(food.sourceName, isNotEmpty,
          reason: '${food.nameEn} carries a portion with no source');
      expect(food.sourceUrl, startsWith('https://'),
          reason: '${food.nameEn} has a source that is not a link');
      expect(food.portionEn, isNotEmpty,
          reason: '${food.nameEn} has an Arabic portion and no English one');
      expect(food.portionAr, isNotEmpty,
          reason: '${food.nameEn} has an English portion and no Arabic one');
    }
  });

  test('every food is named and described in both languages', () {
    for (final food in spec.foods) {
      expect(food.nameEn.trim(), isNotEmpty);
      expect(food.nameAr.trim(), isNotEmpty);
      expect(food.noteEn.trim().length, greaterThan(12),
          reason: '${food.nameEn} has no real English note');
      expect(food.noteAr.trim().length, greaterThan(12),
          reason: '${food.nameEn} has no real Arabic note');
    }
  });

  test('a note does not carry an amount the source did not give', () {
    // The amount belongs in the portion chip, where it names its source. A
    // quantity word in a note is a portion claim with nothing behind it.
    final quantity = RegExp(
        r'(a large|a small|a little|a generous|a bowl|a glass|a pot|'
        r'a handful|a few slices|plenty|spoonful)',
        caseSensitive: false);
    for (final food in spec.foods) {
      expect(quantity.hasMatch(food.noteEn), isFalse,
          reason: 'note carries a quantity: ${food.nameEn}');
    }
  });

  test('no food name carries a portion in it', () {
    // "Lentils, half a cup" reads as advice in a name, and the number in it
    // was not from any source. The portion belongs in the portion field.
    final banned = RegExp(
        r'(half a cup|quarter cup|two tablespoons|one slice|one stick|'
        r'half a cob|two squares|\bten\b|two$|, small\$|, quarter\$)',
        caseSensitive: false);
    for (final food in spec.foods) {
      expect(banned.hasMatch(food.nameEn), isFalse,
          reason: 'name carries a portion: ${food.nameEn}');
    }
  });
}
