# Engineering decisions

| Date | Decision | Effect |
|---|---|---|
| 2026-12-18 | The product is the staged low-FODMAP process, not a food database. Food claims stay at group and portion level so every line traces to Monash or NICE. | Guide sections on groups, labels and stages; no invented food scores. |
| 2026-12-18 | The baseline weeks come first in the programme and the report compares against them. | Eight-week programme starts with two baseline weeks. |
| 2026-12-18 | Bristol stool type is a choice field, because the scale is the clinical vocabulary. | Log field with seven choices, digits written as words in the picker. |
| 2026-12-18 | No account and no cloud: your entries stay on the phone. The app carries one non-personalised banner ad, and the lifetime purchase removes it. | All state in shared_preferences. |
| 2026-12-18 | Nothing is uploaded or signed here. Store copy lives in docs/store-copy.md. | No store artefacts in the repo. |
