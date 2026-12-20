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
- entry = تسجيلة (plural تسجيلات)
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

566 pairs were extracted and compared against their English, out of
738 Arabic strings in this repo - about 77%. Everything outside the
pair set was not read at all. Inside it, the strings in the sections above are
the ones that failed a check; the rest passed a comparison against their
English, which is not the same as a full review by a reader.
