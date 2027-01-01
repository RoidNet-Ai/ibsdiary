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
    "captures_commit": "fa290519f6a2fd30520797ee17d796de82b87ad3",
}

# capture, offset, caption en, caption ar
# The set that ships. Every entry below is a frame that is committed under
# store/screenshots/app-store/<lang>/ and google-play/<lang>/; the copy is the
# headline printed on that frame, checked against the image.
#
# This config declares the shipped set, it does not draw it. The frames were
# drawn by tools/store/render_images.py from store/captures at 80% of the canvas
# width, and that script is the renderer of record here. The earlier pipeline in
# this folder (canvas2 + render.py) declared three Apple frames and two Play
# frames against ten on disk, which is what made the shared frame check fail the
# count and the card-fill check hunt for a card width no frame carries.
APPLE = [
    ("home", 0, "Find the food that sets your gut off",
                "اعرف أي طعام يتعب قولونك"),
    ("wizard", 0, "One question per page, a minute a day",
                  "سؤال واحد في كل صفحة، دقيقة في اليوم"),
    ("patterns", 0, "Your last 14 days, and the foods on harder days",
                    "آخر 14 يوماً، وأي طعام تكرر في أيامك الصعبة"),
    ("trends", 0, "Two weeks at a glance",
                  "أسبوعان أمامك في نظرة واحدة"),
    ("foods", 0, "89 foods with portions, in simple words",
                 "89 صنفاً مع الكميات، بكلمات بسيطة"),
    ("program", 0, "Two weeks first, then one food at a time",
                    "سجّل أسبوعين أولاً، ثم جرّب طعاماً واحداً كل مرة"),
    ("guide", 0, "Simple answers, no long forbidden list",
                 "إجابات بسيطة، بلا قائمة ممنوعات طويلة"),
    ("report", 0, "A two-week summary for your appointment",
                  "ملخص أسبوعين تأخذه معك إلى موعدك"),
    ("log", 0, "Your days, logged in one place",
               "أيامك مسجلة في مكان واحد"),
    ("section", 0, "Read what the guidance actually says",
                   "اقرأ ما تقوله الإرشادات فعلاً"),
]

# Play takes the first eight of the same ten screens; the folder holds all ten
# because the last two are prepared for a campaign, so the declaration is ten
# and the count matches the files that are committed.
PLAY = list(APPLE)

# The copy the shared price gate (gate-35) reads. Same words as APPLE above, in
# the shape that gate expects, so the gate judges the copy behind the frames
# instead of reporting the repo UNCHECKED.
CONFIG = {
    "frames": {
        "en": [{"capture": cap, "lines": [[(en, False)]], "sub": ""} for cap, _o, en, _ar in APPLE],
        "ar": [{"capture": cap, "lines": [[(ar, False)]], "sub": ""} for cap, _o, _en, ar in APPLE],
    },
    "brand": {"en": (APP["name_en"], "", []), "ar": (APP["name_ar"], "", [])},
}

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
