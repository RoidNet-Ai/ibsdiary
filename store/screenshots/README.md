# IBS Food & Symptom Diary: store screenshots

The renderer and its config are here; **no frame is shipped yet**.

The only capture this repo has is `store/captures/home.png` (and its Arabic
twin), written by `test/store_shots_test.dart`. Rendered into a frame, the home
screen prints the app's own name inside the card, directly under the frame's
header that already prints it, which is the repetition the other apps' sets
avoid by shipping an inner screen instead of home. So the config exists to make
the next capture run cheap, not because there is a set to upload.

## What the next run needs

Captures of screens that do not restate the app name: the pattern list, the
report, and one food group with its state changed, in both languages. The
capture test already boots the app and writes PNGs; it needs those routes.

## Rebuilding

```
flutter test test/store_shots_test.dart        # captures (needs Flutter, or the CI workflow)
cd store/screenshots/tools && python3 render.py --out ../..
```

`render.py` refuses to render when `captures_commit` does not name a commit
whose captures match the files on disk, so a set cannot certify a tree nobody
named.
