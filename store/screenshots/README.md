# IBS Food & Symptom Diary: store screenshots

The first set is here: one frame per language, from the patterns screen.

`test/store_shots_test.dart` writes four captures: home and patterns, in both
languages. Home is not a shipped frame - its card prints the app's own name
directly under a header that already prints it, which is the repetition every
set in the fleet avoids by shipping an inner screen. Patterns is that inner
screen: the fourteen-day chart, its legend and the foods logged on the worse
days, with no name repeated.

## What the next run needs

More of the same: the report, one food group with its state changed, and the
programme, in both languages. The capture test already boots the app, scrolls to
a tile and writes PNGs; each new screen is another tile and another shot.

## Rebuilding

```
flutter test test/store_shots_test.dart        # captures (needs Flutter, or the CI workflow)
cd store/screenshots/tools && python3 render.py --out ../..
```

`render.py` refuses to render when `captures_commit` does not name a commit
whose captures match the files on disk, so a set cannot certify a tree nobody
named.
