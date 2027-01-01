# -*- coding: utf-8 -*-
"""The IBS Diary store set, frame by frame.

Every frame is a real capture from store/captures, written by the app's own
widget test (test/store_shots_test.dart). Nothing here draws an app screen: a
missing capture stops the build.

The palette is the app's own: the seed colour from lib/data/app_spec.dart and
the scaffold colour from lib/core/theme/app_theme.dart. The accent is that seed
darkened, not a colour chosen here, because the theme derives its accent from
the same seed through Material's colour scheme.
"""

APP = {
    "name_en": "IBS Food & Symptom Diary",
    "name_ar": "سجل القولون العصبي والطعام",
    "palette": dict(primary="#2F5D8C", paper="#F7F8FA", accent="#1F4568", ink="#14181C"),
    "motif": "checklist",
    "captures_dir": "store/captures",
    "captures_commit": "e045bc2",
}

# capture, offset, caption en, caption ar
APPLE = [
    # Home is not a shipped frame: its card prints the app name directly under a
    # header that already prints it. Patterns carries the promise and repeats
    # nothing. The tiles frame is home scrolled to the log list, which is the
    # second screen a person actually uses.
    ("home", 145, "Two weeks of baseline, then one food group at a time",
                "أسبوعان من الأساس، ثم مجموعة طعام واحدة في كل مرة"),
    ("tiles", 0, "Your days, logged in one place",
                 "أيامك مسجلة في مكان واحد"),
    ("patterns", 0, "The last fourteen days, and the foods behind the worst of them",
                    "آخر أربعة عشر يوماً، والأطعمة وراء أسوأ أيامها"),
]

PLAY = [s for s in APPLE if s[0] != 'home']

SEARCH = {
    "capture": "tiles",
    "claim_en": "Find the food that sets your gut off",
    "claim_ar": "اعرف الطعام الذي يزعج قولونك",
    "phone_top": 1080,
    "headline_size": 124,
    # Apple's search-ad creative is its own size: 1290x2796, while the
    # app-store frames are drawn at whatever canvas the profile names.
    "size": (1290, 2796),
}

FEATURE = {
    "capture": "patterns",
    "promise_en": "A staged low-FODMAP diary: two weeks of baseline, then one food group at a time",
    "promise_ar": "سجل فودماب تدريجي: أسبوعان أساس، ثم مجموعة طعام واحدة في كل مرة",
}

# Derived crop offsets, one per frame per store per language.
#
# The card's top and bottom edges must both land in a blank band of that
# language's capture: an offset that ends English cleanly can end Arabic
# inside a row, because the rows are a different height. Each value below
# was computed from the capture's own ink profile, and a frame with no
# blank band to land in is refused rather than nudged to the least-bad row.
OFFSETS = {
    ("apple", "patterns", "ar"): 38,
    ("apple", "patterns", "en"): 1,
    # Play frames take the capture drawn at Play's own surface, which is the
    # frame's shape already: nothing is cropped off it.
    ("play", "patterns", "ar"): 0,
    ("play", "patterns", "en"): 0,
    # iPad: the blank band above each frame's first heading, measured on the tablet
    # capture and then halved, because an offset in this app is a CSS shift in
    # logical px inside a screen drawn 1032 logical wide from a 2064 px capture -
    # one logical px is two capture rows, and the first numbers cut twice as deep
    # as intended and sliced the card under the app bar.
    ("ipad", "home", "en"): 95,
    ("ipad", "home", "ar"): 97,
    ("ipad", "tiles", "en"): 107,
    ("ipad", "tiles", "ar"): 110,
    ("ipad", "patterns", "en"): 105,
    ("ipad", "patterns", "ar"): 90,
}

# The unit every offset above is measured in. Two apps, two units, one name:
#
#   capture_row  the frame crops the capture with PIL, so the number is a row of
#                the capture as it was written (2064 rows wide on a tablet), and
#                it is used as measured.
#   logical_px   the card shifts the screen in CSS inside a scaled layout, so the
#                number is a logical pixel of the profile's screen width and is
#                half a capture row at ratio 2.0.
#
# This is not a style question. kneerehab's offsets were written as logical px
# from the ibsdiary habit, and a tablet frame opened 45 rows above its band, so
# the crop sliced the app bar in one language and sat in the gap in the other.
# render.py applies the offset the way this says; checks/shot_units.py in
# roidnet-workflows fails an app whose declaration and mechanism disagree.
OFFSET_UNIT = "logical_px"

# Per-frame bottom crop (row in the capture) and the row the pad reaches, measured
# against each frame's own visible line: min(card cap, canvas height - card top).
BOTTOMS = {
    ('apple', 'home', 'en'): (1961, 2460),
    ('apple', 'tiles', 'en'): (2140, 2315),
    ('apple', 'patterns', 'en'): (2126, 2316),
    ('apple', 'home', 'ar'): (1970, 2460),
    ('apple', 'tiles', 'ar'): (2140, 2315),
    ('apple', 'patterns', 'ar'): (2159, 2353),
    ('play', 'tiles', 'en'): (1475, 1664),
    ('play', 'patterns', 'en'): (1475, 1664),
    ('play', 'tiles', 'ar'): (1489, 1664),
    ('play', 'patterns', 'ar'): (1487, 1664),
    ('ipad', 'home', 'en'): (2353, 2530),
    ('ipad', 'tiles', 'en'): (2367, 2542),
    ('ipad', 'patterns', 'en'): (2365, 2540),
    ('ipad', 'home', 'ar'): (2357, 2532),
    ('ipad', 'tiles', 'ar'): (2295, 2545),
    ('ipad', 'patterns', 'ar'): (2350, 2525),
}

# Read by the shared price gate (gate-35): the real frame copy, derived
# from APPLE above so the gate checks the words the frames actually carry.
CONFIG = {"search": {"en": SEARCH["claim_en"], "ar": SEARCH["claim_ar"]}, "frames": {
    "en": [{"lines": [[(c[2], False)]], "sub": ""} for c in APPLE],
    "ar": [{"lines": [[(c[3], False)]], "sub": ""} for c in APPLE],
}}
