# Frame reads

One line per committed frame: path, who read it, the date, a one-word verdict, and the reason
where the verdict is not clean. A frame with no line here is UNREAD, not passed.

Verdicts: **clean** (the last row is whole and the surface closes), **continuing** (the last row
is whole and the surface runs past the edge - a legitimate end, rule 15), **sliced** (a row,
glyph or control with its bottom taken off - a defect), **unread**.

| frame | reader | date | verdict | note |
|---|---|---|---|---|
| app-store/ar/01.png | Instinct Agent | 2026-12-26 | clean | card closes below an empty panel |
| app-store/ar/02.png | Instinct Agent | 2026-12-26 | clean | Guide row whole, card closes |
| app-store/ar/03.png | Instinct Agent | 2026-12-26 | clean | two log rows whole, card closes |
| app-store/en/01.png | Instinct Agent | 2026-12-26 | clean | card closes below an empty panel |
| app-store/en/02.png | Instinct Agent | 2026-12-26 | clean | Guide row whole with chevron, card closes |
| app-store/en/03.png | Instinct Agent | 2026-12-26 | clean | 22 Dec / 21 Dec rows whole, card closes |
| google-play/ar/01.png | Instinct Agent | 2026-12-26 | clean | progress panel whole, panel closes |
| google-play/ar/02.png | Instinct Agent | 2026-12-26 | continuing | 'سُجل في يوم واحد' whole; next card opens below the cut |
| google-play/en/01.png | Instinct Agent | 2026-12-26 | clean | empty panel closes |
| google-play/en/02.png | Instinct Agent | 2026-12-26 | continuing | 'Milk with 7.5' whole; card continues past the edge |
| ipad/ar/01.png | Instinct Agent | 2026-12-26 | continuing | 'البرنامج' and 'إجراءات سريعة' whole; panel continues |
| ipad/ar/02.png | Instinct Agent | 2026-12-26 | clean | 'المراحل الثلاث' whole, card closes |
| ipad/ar/03.png | Instinct Agent | 2026-12-26 | clean | card closes |
| ipad/en/01.png | Instinct Agent | 2026-12-26 | continuing | 'Program' and 'Quick actions' whole; panel continues |
| ipad/en/02.png | Instinct Agent | 2026-12-26 | continuing | '6 items' and 'The groups that cause most trouble' whole; panel continues |
| ipad/en/03.png | Instinct Agent | 2026-12-26 | clean | card closes |

16 frames: 11 clean, 5 continuing, 0 sliced, 0 unread.
