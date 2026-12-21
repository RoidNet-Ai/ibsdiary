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
    "captures_commit": "e4c99e9",
}

# capture, offset, caption en, caption ar
APPLE = [
    ("home", 0, "The food groups you are testing, one at a time",
                 "مجموعات الطعام التي تختبرها، واحدة في كل مرة"),
]

PLAY = APPLE[:1]

SEARCH = {
    "capture": "home",
    "claim_en": "Find the food that sets your gut off",
    "claim_ar": "اعرف الطعام الذي يزعج قولونك",
    "phone_top": 1080,
    "headline_size": 124,
}

FEATURE = {
    "capture": "home",
    "promise_en": "A staged low-FODMAP diary: two weeks of baseline, then one food group at a time",
    "promise_ar": "سجل فودماب تدريجي: أسبوعان أساس، ثم مجموعة طعام واحدة في كل مرة",
}
