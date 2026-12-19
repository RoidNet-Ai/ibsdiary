# Store screenshots: IBS Food & Symptom Diary

Every frame here is the app's own widget tree at phone size, captured by
`test/store_shots_test.dart` from a seeded diary, and placed inside a frame with
a caption. Nothing is drawn into the image: if a capture is missing the build
stops and names the file.

## The font rule

Read the theme's `fontFamily` and `fontFamilyFallback` first, then load the real
faces under those exact names.

`app_theme.dart` asks for no Latin family, so Latin falls to Roboto, and it asks
for `Noto Sans Arabic` and `Noto Naskh Arabic` for Arabic. The capture test
therefore loads the real faces from `store/fonts` under those names, through
`File` and `FontLoader`. Loading a face under its own name instead is silently
useless: Flutter keeps the family the theme asked for and falls back to boxes.

A capture taken without the right faces invents defects. An overflow measured
with box glyphs is not evidence of an overflow in the app, and must not be filed
as one. Two frames of this app were nearly shipped on a 116px "overflow" that
turned out to be boxes standing in for Arabic.

## Build

```
flutter test test/store_shots_test.dart          # captures into store/captures
cd store/screenshots/tools && python3 render.py --out "$PWD/.."
```

`--out ../..` writes nowhere useful; use `--out "$PWD/.."`, which lands in
`store/screenshots/`.

## What a frame must show

- Both languages, every frame looked at before it ships. Arabic is where the
  defects are: direction, chevrons, progress bars, and Latin words that should
  not be on the screen.
- Nothing painted. No price, no "free", no invented rating or badge.
- A frame starts and ends in a blank band, never inside a card and never with a
  half word at the edge. The card's own height is the fifth value in
  `set_config.py`; `fit.py` reads a capture and reports the gaps between cards
  so the height can be fitted to one instead of guessed.
- The set shows what the app does better than the alternatives: the log history
  rather than an empty form, the guide rather than the paywall sheet.

## Files

| File | What it is |
|------|------------|
| `tools/render.py` | Entry point. Builds every frame and the two graphics. |
| `tools/set_config.py` | The set: app name, palette, and one line per frame: capture, scroll offset per language, caption per language, and optionally the card height per language. Offsets are measured on this app's captures (1170 wide, three device pixels to the point), never copied from another app. |
| `tools/canvas2.py` | The frame: gradient, brand line, caption, phone card, both store profiles. Every layout number lives in `PROFILES`. |
| `tools/framelib.py` | Palette maths, the motif set, and the Arabic font faces. |
| `tools/fit.py` | Reads a capture and prints the blank bands between cards, so a frame can end in one. |
| `store/fonts/` | The real faces, loaded under the names the theme asks for. |
