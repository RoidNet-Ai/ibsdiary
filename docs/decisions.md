# Engineering decisions

| Date | Decision | Effect |
|---|---|---|
| 2026-12-18 | The product is the staged low-FODMAP process, not a food database. Food claims stay at group and portion level so every line traces to Monash or NICE. | Guide sections on groups, labels and stages; no invented food scores. |
| 2026-12-18 | The baseline weeks come first in the program and the report compares against them. | Eight-week program starts with two baseline weeks. |
| 2026-12-18 | Bristol stool type is a choice field, because the scale is the clinical vocabulary. | Log field with seven choices, digits written as words in the picker. |
| 2026-12-18 | No account and no cloud: your entries stay on the phone. The app carries one non-personalised banner ad, and the lifetime purchase removes it. | All state in shared_preferences. |
| 2026-12-18 | Nothing is uploaded or signed here. Store copy lives in docs/store-copy.md. | No store artefacts in the repo. 
| 2026-12-19 | A source title is not shown in English inside an Arabic page; the Arabic screens name the body in Arabic, by domain when the source has no Arabic name. | `Source.labelAr`, `sourceLabel()`, used by the guide, the food rows and About. |
| 2026-12-19 | The food list explains why a row has no amount instead of leaving the gap silent: a made-up number is worse than none. | One line at the top of the food list. |
| 2026-12-19 | The 14-day chart's per-column score label must shrink, not wrap; a wrapped label overflowed the chart at 320 dp. | FittedBox with maxLines 1. |
| 2026-12-19 | The language switch was a ListTile trailing widget and crashed the layout at 320 dp; the log dropdown overflowed at text scale 1.3. | Own full-width row; isExpanded. |
| 2026-12-20 | The portion chip sat inside the food's name in a Row, so a wrapped name broke around it: "Spring / onion, green [80 g] / part". | The name is the title on its own and the amount is a chip on the line under it, in both languages. test/foods_row_test.dart checks the chip's top edge is below the name's bottom edge. |
| 2026-12-20 | Every history row carried a visible Delete, on a diary people keep for months: a destructive word in the same place on every row, one mis-tap from losing a day. | Delete sits behind the row's menu and the snackbar offers Undo, which puts the entry back. |
| 2026-12-20 | Dates were printed from storage: "2026-12-18" in history and "18/12" in the pattern list. ISO and day-first are both machine forms, and the purity guard passes them because the digits are Latin in both languages. | Dates are written out: "18 December 2026" and "18 ديسمبر 2026", with a short form in list rows. |
| 2026-12-20 | The food plate was six slices sized by count with nothing naming them, and a pie invites a comparison of areas that nobody can make. | It is a key instead: each group's badge letter, its name and its count, and the counts add up to the number in the card above (test/foods_row_test.dart). |
| 2026-12-20 | The Arabic source line under a food said "هيئة الصحة البريطانية" where the English named the trust and the sheet. Provenance is the one line that must not be weaker in one language. | Both languages name the trust and the sheet, and a test walks every food with an amount and fails if either language is the vaguer statement. |
| 2026-12-20 | Counted nouns were built by string concatenation, so Arabic got "12 تسجيلات" and "4 يوم". The rule is not the English one: 3 to 10 take the plural, 11 and up the singular accusative. | Counts go through countWithUnit / arUnit, and the shared chrome's entry and step counts are built from them. |
| 2026-12-20 | The pattern chart coloured its bars by score band and nothing said what the colours meant. | A one-paragraph key sits under the chart: quieter day, middling day, one of your worse days, no entry. It is a paragraph rather than a row of items so it wraps instead of overflowing at 1.3 text. |
|
