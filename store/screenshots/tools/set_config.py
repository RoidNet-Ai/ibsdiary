# -*- coding: utf-8 -*-
"""The IBS Food & Symptom Diary store set, frame by frame.

Every frame is a real capture from store/captures, written by the app's own
widget test (test/store_shots_test.dart). Nothing here draws an app screen: if a
capture is missing the frame cannot be built.

`offset` moves the capture up inside the card, in capture pixels (the captures
are 1170 wide, three device pixels to the logical point). Each number below was
measured on this app's own captures, never copied from another app's set.
"""

APP = {
    "name_en": "IBS Food & Symptom Diary",
    "name_ar": "سجل القولون العصبي والطعام",
    "palette": dict(primary="#2F5D8C", paper="#F7F8FA", accent="#1B7A4B", ink="#1A1A18"),
    "motif": "chart",
    "captures_dir": "store/captures",
    "captures_commit": None,
}

# capture, offset (en, ar), caption en, caption ar
APPLE = [
    # The app bar is cropped off: the frame already prints the app's name, and
    # the tagline under it is the promise the board keeps.
    # The card stops in the blank band under the board, so the frame ends on a
    # whole card instead of slicing the week card through its second line.
    ("board", (180, 180), "Six FODMAP groups, a verdict on each, tested in order",
                          "ست مجموعات فودماب، حكم لكل واحدة، تُختبر بالترتيب", 1700),
    ("home_week", (175, 175), "Week two of the baseline, with the steps already behind you",
                            "الأسبوع الثاني من الأساس، وخطواته المنجزة خلفك"),
    ("log", (273, 294), "Pain, bloating and Bristol type, one day at a time",
                      "الألم والانتفاخ وشكل بريستول، يوماً بيوم", (2065, 2000)),
    ("patterns", (175, 175), "The foods that keep turning up on your worse days",
                           "الأطعمة التي تتكرر في أيامك الأسوأ", (2002, 1927)),
    ("report", (175, 175), "A two-week baseline you can hand to a dietitian",
                         "أساس أسبوعين تأخذه إلى أخصائي التغذية"),
    ("program", (175, 175), "The staged programme, week by week, nothing skipped",
                          "البرنامج المرحلي أسبوعاً بأسبوع، دون تخطي خطوة"),
    # The filter chips scroll sideways under the app bar: a frame that showed
    # them would end on a chip sliced by the card's edge, so the frame starts in
    # the blank band below them, at the plate's top edge.
    ("foods", (495, 498), "Every food in its FODMAP group, with the portion it stops at",
                        "كل طعام في مجموعته، مع الكمية التي يتوقف عندها", (1862, 1951)),
    ("guide", (175, 175), "What to eat this week, in the order that works",
                       "ماذا تأكل هذا الأسبوع، بالترتيب الذي ينفع"),
]

PLAY = APPLE[:4]

SEARCH = {
    "capture": "board",
    "claim_en": "Six groups, a verdict on each",
    "claim_ar": "ست مجموعات، وحكم لكل واحدة",
    "phone_top": 1080,
    "headline_size": 124,
}

FEATURE = {
    "capture": "board",
    "promise_en": "Track the food, the symptom and the stool type, then test one FODMAP group at a time.",
    "promise_ar": "سجّل الطعام والعرض وشكل البراز، ثم اختبر مجموعة فودماب واحدة في كل مرة.",
}
