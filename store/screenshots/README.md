# IBS Food & Symptom Diary: store screenshots (final set 2026-12-30)

Real seeded captures from test/store_shots_test.dart (14 diary days,
captures run in CI), rendered by tools/store/render_images.py.
Headlines centered, Almarai Arabic, Latin digits, no price/free/discount
wording, no phone, no RoidNet.

- app-store/{en,ar}/01-10.png: 1320x2868 (Apple iPhone)
- ipad/{en,ar}/01-10.png: 2064x2752 (Apple iPad 13)
- header/{en,ar}/header.png: 3840x1646
- search-ads/{en,ar}/search.png: 3840x2560
- google-play/{en,ar}/01-10.png: 1080x1920 (upload 01-08, 09-10 prepared)
- graphics/{en,ar}/feature.png: 1024x500, graphics/icon-512.png: 512x512

Screens: home, wizard, patterns, trends, foods, program, guide, report,
log, guide section. Rebuild: dispatch screenshots.yml, download artifact
into store/captures, then python3 tools/store/render_images.py.

## The Play frames use the Play capture

`google-play/{en,ar}` is composed from `store/captures/<screen>_play.png`
(1080x1920), not from the iPhone capture. `framed()` fills a card by scaling the
capture to cover it and cropping the overflow off the bottom, and a 1170x2532
iPhone capture is 453 rows taller than a 864x1535 Play card can hold. On the
wizard that cut took the pinned Next row with it, so frame 02 showed a question,
a slider and no way forward. The Play capture is already the card's shape, so the
whole screen lands in the card: frame 02 now ends on the app's own Next / التالي
row in both languages. Re-rendered 2026-01-01; the Apple and iPad frames are
untouched by the change.

The iPad set has the same shape of cut and is NOT fixed here: a 2064x2752 tablet
capture covers a 1651x2087 card at 0.8, which drops the bottom 115 card rows, and
the wizard's Next row is in them. Closing it means matching the iPad card's
aspect to the capture (a card 1565 wide instead of 1651), which is a change to
every iPad frame and not one to make inside a Play fix.
