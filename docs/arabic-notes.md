# Arabic notes - IBS Food & Symptom Diary

Read this before adding or changing an Arabic string in this app.

## What an audit found (19-20 December 2026)

Strings changed: 14 - 8 wrong word, 3 wrong name, 3 polish. A wrong word says something the English
does not. A wrong name is the same thing under two different words in one app.
Polish is grammar, agreement or case; it is not a defect and is counted apart.

## The words this app turns on

Use these, and only these, for the thing named. A second name for the same
thing teaches the reader the app does not know what it is talking about.

- record = السجل
- entry = تسجيل (plural تسجيلات) — changed 2026-12-30, تسجيلة sounded translated
- log (verb) = سجّل
- the sheet / the source = المصدر (ورقة هيئة الصحة البريطانية on first mention)
- stage = المرحلة
- portion = الحصة
- food group = المجموعة

## How the audit was done, and what it did not do

Every UI string, screen title, button, label and short body was read against
its English source. For long body text the pass was structural - numbers
present in the English and missing in the Arabic, sentence counts differing by
two or more, English negation with no Arabic negation - which catches dropped
content and inverted negatives but CANNOT catch a wrong word inside an
otherwise well-formed sentence. Do not read that pass as "the bodies were
read".

## Open items
None left open. The blood-in-stool red flags now say اطلب فحصه ("have it
looked at"), not افحصه ("examine it yourself"), in both places.

## How much was looked at

566 pairs were extracted into the review set, out of 738 Arabic strings
in this repo - about 77%. The pair set was checked by rule - garbled words,
Latin letters inside Arabic, the same thing called two names - and every string
that failed a check was read against its English before it changed; those are
the ones in the sections above. The rest of the pair set, and every string
outside it, was not read by a reader.

## Second audit, 21 December 2026: read both languages, not one against the other

The first pass compared Arabic to English and said plainly it could not catch a
wrong word inside a well-formed sentence. This pass read the two languages side
by side, as two tellings of one thing, and also checked the facts against the
source sheet. Everything user-facing in `lib/` was read: 454 named pairs in
`app_spec.dart`, the 30 positional `PlanStep` pairs, the 7 Bristol `Choice`
triples, the 78 shared chrome keys in `strings.dart`, and the 95 inline
`lang == 'ar' ? ... : ...` strings in the screens.

Tally: 18 strings changed. 15 were defects, 3 were polish.
By language: 14 Arabic defects and 1 English defect (which took two strings,
because the Arabic carried the same wrong count).

By shape:

- wrong word for the thing: 3 (spelt named as whole wheat, lumpy named as
  irregular, Trends named as direction)
- the app's own second name for a thing it names elsewhere: 4 (food group,
  the diary, the verdict, the restriction phase)
- a sentence with no predicate or object: 2
- a dropped qualifier or a wrong count: 3
- the wrong noun for what just happened: 1
- the wrong person addressed: 1 (a feminine imperative in an app that
  addresses a man, `feminine: false`)
- grammar: 1
- polish: 3 (word order, an ambiguity with Monday, one clinical term)

The three that mattered most:

1. `noteAr` for wheat bread, app_spec line 69. English: "the bread the sheet
   lists as suitable is 100% spelt sourdough". Arabic said
   "خبز مخمّر من دقيق الحنطة الكامل" - sourdough made of whole wheat flour,
   which is on the avoid list in the same sentence. The source sheet
   (NHS Gloucestershire, "100% spelt sourdough is low FODMAP") is the ground
   for the correction, not the English sentence alone.
2. `deleted` in `strings.dart`. English: "Entry deleted." Arabic said
   "حُذف السجل" - the record was deleted. One entry gone, and the screen tells
   the reader the log is gone.
3. Bristol type 2 in the stool picker. English "lumpy", Arabic "غير منتظم"
   (irregular). The picker is a clinical vocabulary; it was recording a
   different stool form from the one chosen.

The English defect was a count: "Keep the other two meals simple ... so one
restaurant meal is not stacked on top of three others." Fixed to "the other
two", and the Arabic mirror with it.

The amounts were checked against the sheet rather than against the Arabic, and
they hold: vegetables marked with an asterisk are "<2tbs/day" and every one of
them carries "under 2 tbsp a day" in both languages; avocado "<¼", balsamic
"1tbs only", milk "¼ cup (50ml)", yoghurt "2tbs", chocolate "30g", grapes 6,
strawberries 5, blueberries 20, raisins 1tbs. No amount was changed.

Two of the eighteen sit on a screen this app does not offer: `hasTrends` is
false and no `trendTitle` is set, so the Trends tile and `TrendsPage` are
unreachable here. The feminine imperative and the "direction" title are
corrected anyway, because the screen is shared and the next app that turns it
on inherits them. The same is true of the unused Sounds label.

What was not read: the screens were not rendered and looked at, so a string
that fits its meaning but overflows its box was not caught here. Store copy,
the README and the docs were not read for meaning. The counting helpers
(`countWithUnit`, `arUnit`, `arabicDayCount`) were read as code and are covered
by tests, not exercised for every number in every screen.

## Third look, 24 December 2026: verification, not a new audit

The two audits above stand. This pass asked whether the app on disk today is the
app they describe, and read the highest-stakes text again rather than trusting
the tally.

- No Arabic content commit since 21 December. The only commit since is an art
  manifest (498f2c7, 23 Dec), so the audited state is the shipped state.
- The three named fixes are still in the tree: Bristol type 2 is «متكتل», not
  «غير منتظم»; the deleted-entry message is «حُذفت التسجيلة», not the record;
  both blood-in-stool strings say «اطلب فحصه».
- Read side by side again, both languages: the red-flag block (blood in stool,
  unintended weight loss, fever/anaemia/family history, the prompt-review line
  for weight loss with a change in bowel habit), the coeliac blood-test warning,
  and the amount and portion text for pulses, lactose, fructose, chocolate and
  the test-food gaps. No defect found. The masculine imperatives are correct
  here - this app addresses a man (`feminine: false`).
- Defects found this pass: 0.

Still not done, and unchanged from the notes above: the screens have not been
rendered and looked at, and store copy, the README and the docs have not been
read for meaning.

## Fourth pass, 30 December 2026: natural Arabic rewrite (1.1.1)

Muhammad's APK test: the Arabic read as literal translation. Every Arabic
string was rewritten as original natural Arabic (see
`docs/arabic-copy-review.md` for counts and examples). Language names in the
picker must never wrap («العربية» / "English" one line, check as overlay).
