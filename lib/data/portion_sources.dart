/// Where a portion came from, named in full in both languages.
///
/// On a health app the line about provenance is the one line that must not be
/// weaker in one language than the other: "the British health authority" is not
/// the same statement as "NHS Gloucestershire Hospitals: the low FODMAP diet",
/// and a reader of the Arabic page cannot check a source that was not named.
library;

const _arabic = <String, String>{
  'NHS Gloucestershire Hospitals: The low FODMAP diet':
      'مستشفيات غلوسترشير التابعة لهيئة الصحة البريطانية: ورقة النظام الغذائي منخفض الفودماب',
};

/// The source of a food's portion, in the language of the page. A name with no
/// Arabic entry falls back to the English one, which is worse to read but is
/// still the source: it never becomes a vaguer claim in translation.
String portionSourceLabel(String name, String lang) {
  if (lang != 'ar') return name;
  final arabic = _arabic[name];
  return arabic ?? name;
}
