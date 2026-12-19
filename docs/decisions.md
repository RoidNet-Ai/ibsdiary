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
|