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
