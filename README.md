# ibsdiary

IBS food and symptom diary with a staged low-FODMAP program, Bristol stool log and a two-week baseline you can take to a dietitian.

- Package: `com.roidnet.ibsdiary`
- Name: IBS Food & Symptom Diary / سجل القولون العصبي والطعام
- Content: guide entries in English and Arabic, a staged low-FODMAP program, 7 log fields (pain, bloating, Bristol stool type, suspect food, sleep, water, stress).
- Languages: English and Arabic, full RTL, Latin digits.
- Storage: entries stay on device (shared_preferences), no account. The free version shows non-personalised AdMob ads and Pro purchases run through RevenueCat; both use the internet. No analytics SDK, no tracking.

## Checks

```
flutter pub get
flutter analyze
flutter test
```

`test/owner_rules_guard_test.dart` is the fleet guard. `test/foods_row_test.dart` holds the food row, the group key and the no-amount rule; `test/history_test.dart` the dated history and the delete-behind-a-menu rule; `test/portion_source_test.dart` the provenance parity; `test/patterns_key_test.dart` the chart key. `test/content_test.dart` fails when a section or entry is thin, when Arabic is missing, or when the sources and disclaimer are not there.

## Sources

- NICE CG61: Irritable bowel syndrome in adults: https://www.nice.org.uk/guidance/cg61
- Monash University FODMAP program: https://www.monashfodmap.com/
- NHS: Irritable bowel syndrome: https://www.nhs.uk/conditions/irritable-bowel-syndrome-ibs/
- Bristol stool form scale (NHS description): https://www.nhs.uk/conditions/constipation/
- NHS Gloucestershire Hospitals: The low FODMAP diet: https://www.gloshospitals.nhs.uk/media/documents/FODMAP_dietsheet_for_website_Jan2022_update.pdf

## Status

Version 1.1.2+4 prepared for store submission. Store copy is in `docs/store-copy.md`, declarations in `docs/declarations.md`, upload workflows in `.github/workflows/play_publish.yml` and `.github/workflows/ios_publish.yml`.
