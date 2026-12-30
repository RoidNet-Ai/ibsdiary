# ibsdiary — Competitor, keyword and pricing study

Date accessed: 2026-12-30. App: RoidNet-Ai/ibsdiary (public, verified via GitHub token REST API 2026-12-30), package `com.roidnet.ibsdiary` (verified in `src/android/app/build.gradle.kts` namespace + applicationId).

## Sources and method

- Apple iTunes Search API: `https://itunes.apple.com/search?term=<term>&entity=software&country=us&limit=5` for terms: Cara Care IBS, mySymptoms food diary, Bowelle IBS, Nerva IBS, Monash FODMAP, FODMAP Friendly, poop log bowel diary, IBS diary tracker (accessed 2026-12-30).
- Apple iTunes Lookup API: `https://itunes.apple.com/lookup?id=<id>&entity=software&country=us` per competitor (accessed 2026-12-30). This API exposes download price, rating, rating count, description and languages. It does **not** expose in-app purchase prices, so every IAP price below is either quoted from the app's own description or from a user review and is marked as such; otherwise UNVERIFIED.
- Apple customer reviews RSS: `https://itunes.apple.com/us/rss/customerreviews/id=<id>/sortBy=mostRecent/json` (accessed 2026-12-30). Sample = most recent 50 reviews (fewer where the feed returned fewer). Negative = rating 3 or below. Themes counted within that sample only; not a lifetime statistic.
- Google Play competitor data: UNVERIFIED. There is no public Play API, and the repo workflows in `src/.github/workflows/` (android_release, apk-debug, build, data_safety, emulator-proof, ios-scaffold, screenshots, shared-check) contain no Play competitor-fetching workflow usable read-only. No Play prices, ratings or reviews are claimed in this study.
- Descriptions below are summarized in our own words, not copied. Review fragments quoted are under 15 words each.

## keywords.roidnet.com verdict

No established API access pattern exists locally. Searched 2026-12-30: `~/workspace/custom-skills`, `~/workspace/custom-connectors` (no keywords connector; only cloudflare, github-actions, github-roidnet-projects, openrouter, revenuecat, telegram), `~/MEMORY.md`, `~/AGENTS.md`, `~/memory/topics`, and the skill mirrors under `~/workspace/goals/github-programming-project-access/hidden_files/ekpssprep/src-skills/`. The only mentions are the tool name in three skill lines (flutter-android-store-listing SKILL.md:54, flutter-ios-store-listing SKILL.md:122, rules-mirror/flutter.md:19) saying to use it to pick 10-20 keywords. No endpoint, credential route or API pattern is documented anywhere searched. Per instructions the site was not opened in a browser and its HTML UI was not scraped. Keyword search-volume/difficulty figures are therefore UNVERIFIED; the keyword list below is derived from competitor store titles/descriptions returned by the iTunes API above.

## Competitor table (US App Store, 2026-12-30)

| App (trackId) | Developer | Rating / count | Download price | Subscription / IAP evidence | Core features (per its description) | Languages |
|---|---|---|---|---|---|---|
| Cara Care: IBS, FODMAP Tracker (1133687886) | HiDoc Technologies GmbH | 4.78 / 4,679 | Free | 12-week program with dietitian chat described; IAP prices UNVERIFIED (not in API). Note: version 5.4.5 dated 2020-10-27 in API — looks stale/unmaintained on iOS | Food, poop, symptom, stress, medication, period, sleep tracking; best/worst day food comparison; doctor data sharing; low-FODMAP recipes; Apple Health sync | 28 incl. AR, EN |
| mySymptoms Food Diary & IBS (405231632) | SkyGazer Labs Ltd | 4.60 / 4,076 | Free | Description: 7-day free trial, then 1/6/12-month subscription; amounts UNVERIFIED | 1M+ food search + barcode; symptoms with intensity/duration; Bristol bowel log; sleep/stress/period/medication; pattern insights with confidence level after ~28 days logging; ingredient-level analysis | EN only |
| Bowelle - The IBS tracker (1436064640) | Bowelle AB | 4.74 / 2,260 | Free | Subscription exists (review complaints, see below); amounts UNVERIFIED | Food, feelings, water, stress, bowel movements, notes, custom fields; on-device AI meal photo recognition; charts, daily averages (7/14/30 days), history filters, email export for doctor; Apple Health | 13, no AR |
| Nerva: Gut-Brain Program (1467398796) | Mindset Health Pty Ltd | 4.68 / 15,654 | Free | Description: 7-day free trial then paid plan, amount not stated. Review-reported (UNVERIFIED officially): "$200" per year, "$150/3 months" (reviews 2026-10-07, 2026-12-26) | Gut-brain hypnotherapy-style daily sessions program, not a diary; AI-tailored coaching; claims Monash RCT support | EN only |
| Monash FODMAP Diet (586149216) | Monash University | 4.19 / 2,606 | $7.99 upfront | Paid download; further IAP/subscription UNVERIFIED (one review claims a monthly subscription, 2026-11-26 — UNVERIFIED) | Traffic-light FODMAP food guide (hundreds of foods), certified products, 70+ recipes, shopping list, diary for food/symptoms/bowel/stress, reintroduction guidance | 7, no AR |
| FODMAP Friendly (1020195379) | Fodmap Friendly Pty Ltd | 3.22 / 60 | Free | Paid features exist (review-reported "$2.99", 2025-07-10; recipe-maker paywall complaint 2025-08-12); official amounts UNVERIFIED | Lab-tested food list with pass/fail and max serve, recipe maker with stacking, certified products by country, 200+ recipes, meal plans, dietitian finder | EN only |
| Poo Keeper ◎ Log bowels & IBS (857575652) | Just2us Pte Ltd | 4.55 / 666 | Free | Paid items exist per old reviews; amounts UNVERIFIED | Stool photo with timer, 7 stool types, speed/amount, reminders, PDF/HTML export for doctor, widget, hide photos | 13, no AR |
| Poop Tracker & Map: Poopie (1622572894) | Poopie Kft | 4.80 / 1,233 | Free | "Poopie Premium" (no ads, insights, AI photo analysis) per description; amounts UNVERIFIED | Bowel log with calendar/stats/streaks, toilet map + ratings, social feed/friends, mini game; explicitly not medical | 7, no AR |

Existence check: all seven named competitors exist on the US App Store. "Pooplog" as a brand was not found as a leading result; the bowel-diary category is represented by Poo Keeper and Poopie above (a small "Bowel Movement & Poo Tracker", 136 ratings, also appeared). Adjacent large FODMAP lookup apps also surfaced (Fast FODMAP Lookup 4.74/21,407; Low FODMAP diet A to Z 4.75/9,296) — food-lookup, not diaries, so not tabled in depth.

## Repeated negative-review complaints (recent-50 sample per app, 2026-12-30)

Negative share of sample: Cara 16/50, mySymptoms 11/50, Bowelle 7/50, Nerva 23/50, Monash 41/50, FODMAP Friendly 26/37, Poo Keeper 19/50, Poopie 15/33.

1. **Paywall blocks the basic diary / subscription-only, no free tier, no one-time option** — the single most repeated theme. mySymptoms: at least 5 of its 11 negatives say a subscription is required even to add diary events ("Completely unusable without" paying, 2026-10-28; "No long term free option", 2026-04-17; wants one-time purchase, 2026-07-18). Bowelle: "Not worth the price", subscription discovered too late (2026-06-20). Poopie: "Too Many Things Behind a Paywall", wants one-time fee (2025-07-01). FODMAP Friendly: undisclosed paywall for recipe maker (2025-08-12), payment demanded to see new items (2024-09-25).
2. **Price seen as unreasonable for what it is** — Nerva dominates: repeated "$200" complaints ("Not worth $200", 2026-12-26; "Nothing in here is worth $200", 2026-09-25; "Overpriced", 2026-09-27). Monash: "Waste of $8" (2026-11-16), paid then confusing (2026-10-23).
3. **Bugs, crashes, broken login/account creation** — Cara: crashes on adding entries (2026-05-19), stuck at login (2026-02-22), date one day behind (2026-02-25), summary averages not updating (2026-09-05), cannot download PDF (2026-06-22). mySymptoms: crash on account creation (2026-10-05), username-selection loop (2026-03-11, 2026-04-10). Bowelle: shuts down mid-entry (2026-03-21). FODMAP Friendly: cannot sign up / city not recognized (2026-03-02), email rejected (2025-10-05). Nerva: broken address autocomplete (2026-12-27).
4. **Forced account + too much personal info before any value** — FODMAP Friendly repeatedly (2025-11-08, 2024-12-07: city/ZIP demanded, account mandatory). Cara login wall above.
5. **Ads make logging unusable** — Poopie: at least 6 negatives about ads, incl. ad required to save a log ("watch an ad just to save your entry", 2025-08-02; ads "make it unusable", 2025-10-25). Poo Keeper: loud/forced video ads (2024-06-27, 2019-12-24, older but repeated).
6. **Insights/charts too weak or unexplained** — Bowelle: graph skips no-movement days (2026-07-27), "Too pretty to be useful", no axis labels (2026-01-26), expected more intelligence from reports (2026-02-03), no progress/updates (2026-06-15). Cara: symptom score unexplained, no FAQ (2025-12-01); FAQ link dead (2026-06-05). Poo Keeper: no guidance on solving problems, no Apple Health sync (2025-05-07, 2020-01-19).
7. **Food database gaps / fully manual entry** — Monash: food list too basic, missing common items (2026-11-16), "completely manual", no autocorrect (2026-11-20), products unavailable locally (2026-11-03), few recipes (2026-12-12). FODMAP Friendly: routinely eaten foods missing, needs a second app (2026-10-14).
8. **Data loss / export failure** — Poo Keeper: 7.5 years of history gone on new phone (2024-09-20). Cara: PDF download fails (2026-06-22), support sent raw PDF instead of fixing (2026-07-05).
9. **Daily re-entry friction** — Cara: medication must be re-entered every day, no recurring option (2026-06-05). Poo Keeper: cannot back-date an entry's day/time (2019-06-11).
10. **Language gaps** — only Cara lists Arabic among the eight; mySymptoms, Nerva and FODMAP Friendly are English-only; Bowelle, Monash, Poo Keeper, Poopie have no Arabic (API language lists, 2026-12-30). No review needed: this is a structural gap for AR users.

## Keywords (10-20, EN + AR)

Source: competitor titles/descriptions from the iTunes API above (terms they rank/title with). Search volume and difficulty UNVERIFIED (no keywords-tool API access, see verdict).

EN: IBS diary, IBS tracker, food diary IBS, symptom diary, FODMAP tracker, low FODMAP diary, bowel diary, poop tracker, Bristol stool log, gut health diary, food symptom tracker, IBS food journal, bloating tracker, trigger food diary.
AR: مفكرة القولون العصبي, يوميات القولون, تتبع أعراض القولون, مفكرة الطعام والأعراض, حمية فودماب, يوميات الهضم, تتبع حركة الأمعاء, مقياس بريستول, محفزات القولون, تقرير للطبيب.

## Recommended pricing (best value, not cheapest)

Evidence anchors: Monash charges $7.99 upfront for a food guide + basic diary; Nerva is review-reported at about $200/year (UNVERIFIED officially) and draws the harshest price complaints; mySymptoms and Bowelle are subscription-gated with amounts UNVERIFIED but repeated "not worth it / no free tier / want one-time" complaints; FODMAP Friendly review-reported $2.99 unlock. Our app is a diary + patterns + clinic report (no dietitian chat, no hypnotherapy program), so it must price far below Nerva and offer the one-time option rivals refuse.

- Weekly: $2.99
- Monthly: $5.99
- Yearly: $29.99 (about $2.50/month)
- Discount yearly (paywall-close offer): $19.99
- Lifetime: $44.99

Justification: yearly is roughly one tenth of Nerva's review-reported price and includes the diary Nerva lacks; lifetime answers the repeated one-time-purchase demand (mySymptoms, Bowelle, Poopie reviewers) at about 1.5x yearly, still far below one year of Nerva; monthly/weekly stay in impulse range for a health diary while the free tier (below) carries daily logging, so paying buys patterns/report depth, not basic use. All competitor IAP amounts except Monash's $7.99 download remain UNVERIFIED, so re-check live store IAP prices before finalizing; do not claim "cheaper than X" in listings for any UNVERIFIED price.

## Gap-by-gap: how our app beats each complaint

Our shape: one-question-per-page AR+EN diary, generous free tier, Bristol log, food/symptom patterns, clinic report.

1. Paywall blocks basics → core diary (food, symptoms, Bristol, notes) is free and unlimited in the free tier; paywall only gates deeper patterns, long-range history views and the full clinic report. Nobody is locked out of logging (vs mySymptoms/Bowelle/Poopie/FODMAP Friendly complaints).
2. Unreasonable price → pricing above, with a real lifetime option and a real discount-yearly on paywall close; prices shown plainly before any trial starts.
3. Bugs/login walls → no account required to start logging (local-first diary); one question per page keeps each step simple and testable; date handling and back-dating covered by tests before release.
4. Forced personal info → no city/ZIP/account gate; optional profile only, explained in simple language.
5. Ads blocking logging → ads never gate saving an entry; no ad on the logging path's save action; Pro removes all ads (house rule). This directly beats Poopie/Poo Keeper's top complaint.
6. Weak/unexplained insights → patterns page states each finding in one plain sentence with the days behind it (e.g. food X on worse days), charts include no-movement days and labeled axes, and every score is explained on the same screen (vs Bowelle graphs, Cara symptom score).
7. Food database gaps/manual entry → fast entry with favorites/recents and one-tap repeat meals, Arabic + English food names, free-text always allowed; we do not promise a lab-tested database we do not have (honest vs Monash/FODMAP Friendly gaps).
8. Data loss/export failure → the two-week summary and the appointment sheet are copyable plain text on one page, so the record can leave the app any time; entries stay on the phone with no account to lose (vs Poo Keeper loss, Cara PDF failure).
9. Daily re-entry friction → one question per page with big tap targets and suspect-food chips, so a day takes about a minute; every entry stays editable and deletable with clear text buttons.
10. Language → full Arabic RTL + English from day one; only Cara among rivals lists Arabic, and its iOS build looks stale (2020). Arabic IBS diary is effectively unserved by the named competitors.

## UNVERIFIED summary

- keywords.roidnet.com volumes/difficulty: UNVERIFIED (no API pattern found; not browsed/scraped).
- All competitor IAP/subscription amounts except Monash $7.99 download: UNVERIFIED (iTunes API does not expose them; Nerva $200/$150 and FODMAP Friendly $2.99 are review-reported only).
- All Google Play competitor prices/ratings/reviews: UNVERIFIED (no public API, no usable repo workflow).
- Cara Care current maintenance state beyond the API's 2020 version date: UNVERIFIED.

## What shipped in 1.1.0 against these gaps

- One-question-per-page log wizard (pain, bloating, Bristol stool with
  drawn shapes, suspect food chips, sleep, water, stress, note, review)
  and one-question onboarding, AR+EN, Latin digits.
- Generous free tier: unlimited diary and history, 90-food guide,
  program, basic patterns/trends and the two-week summary free forever;
  entries are never locked. Pro removes ads and opens the appointment
  sheet and deeper patterns; a rewarded video opens the sheet for a day.
- Prices set from this study: weekly 2.99, monthly 5.99, yearly 29.99,
  lifetime 44.99, discount offer yearly 19.99 / lifetime 34.99.
- No account, no login wall, entries stay on the phone.
- Tracking and insights only: no diagnosis, no treatment claims, clear
  disclaimer in onboarding, About and listings.
