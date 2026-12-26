# Frame reads

One line per committed frame: path, who read it, the date, a one-word verdict, and the reason
where the verdict is not clean. A frame with no line here is UNREAD, not passed.

Verdicts: **clean** (both bands whole: the card's first row of text is whole and its
last row is whole with the surface closing), **continuing** (both bands whole, the
surface running past the bottom edge - a legitimate end, rule 15), **sliced** (a row,
glyph or control with its bottom taken off - a defect), **unread**.

Coverage: the two bands named in the `read` column, cut from the committed png and shown as a
crop scaled to 860px wide (0.65x for a phone frame, 0.42x for iPad) - enough to see a glyph or a
control with its edge taken off, not a 1:1 pixel read. The
band between them was not read frame by frame; it is app content between the composer's
headline and the card's last row, and the gate measures its size. A frame is clean *of
the bands read*, which is what the column is for, so a later reader can audit the claim
rather than trust it.
is whole and the surface runs past the edge - a legitimate end, rule 15), **sliced** (a row,
glyph or control with its bottom taken off - a defect), **unread**.

| frame | reader | date | read | verdict | note |
|---|---|---|---|---|---|
| app-store/ar/01.png | Instinct Agent | 2026-12-26 | card top 200px + card bottom 170px | clean | card closes below an empty panel |
| app-store/ar/02.png | Instinct Agent | 2026-12-26 | card top 200px + card bottom 170px | clean | Guide row whole, card closes |
| app-store/ar/03.png | Instinct Agent | 2026-12-26 | card top 200px + card bottom 170px | clean | two log rows whole, card closes |
| app-store/en/01.png | Instinct Agent | 2026-12-26 | card top 200px + card bottom 170px | clean | card closes below an empty panel |
| app-store/en/02.png | Instinct Agent | 2026-12-26 | card top 200px + card bottom 170px | clean | Guide row whole with chevron, card closes |
| app-store/en/03.png | Instinct Agent | 2026-12-26 | card top 200px + card bottom 170px | clean | 22 Dec / 21 Dec rows whole, card closes |
| google-play/ar/01.png | Instinct Agent | 2026-12-26 | card top 200px + card bottom 170px | clean | progress panel whole, panel closes |
| google-play/ar/02.png | Instinct Agent | 2026-12-26 | card top 200px + card bottom 170px | continuing | 'سُجل في يوم واحد' whole; next card opens below the cut |
| google-play/en/01.png | Instinct Agent | 2026-12-26 | card top 200px + card bottom 170px | clean | empty panel closes |
| google-play/en/02.png | Instinct Agent | 2026-12-26 | card top 200px + card bottom 170px | continuing | 'Milk with 7.5' whole; card continues past the edge |
| ipad/ar/01.png | Instinct Agent | 2026-12-26 | card top 200px + card bottom 170px | continuing | 'البرنامج' and 'إجراءات سريعة' whole; panel continues |
| ipad/ar/02.png | Instinct Agent | 2026-12-26 | card top 200px + card bottom 170px | clean | 'المراحل الثلاث' whole, card closes |
| ipad/ar/03.png | Instinct Agent | 2026-12-26 | card top 200px + card bottom 170px | clean | card closes |
| ipad/en/01.png | Instinct Agent | 2026-12-26 | card top 200px + card bottom 170px | continuing | 'Program' and 'Quick actions' whole; panel continues |
| ipad/en/02.png | Instinct Agent | 2026-12-26 | card top 200px + card bottom 170px | continuing | '6 items' and 'The groups that cause most trouble' whole; panel continues |
| ipad/en/03.png | Instinct Agent | 2026-12-26 | card top 200px + card bottom 170px | clean | card closes |

16 frames: 11 clean, 5 continuing, 0 sliced, 0 unread.
