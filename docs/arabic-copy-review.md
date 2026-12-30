# Arabic copy review — 1.1.1 (2026-12-30)

Muhammad's APK test feedback: the Arabic read as literal translation. He asked
for Arabic written the way people actually speak and understand at first read:
clear common phrases, simple warm fusha close to people, short sentences, no
calques, no stiff formal phrasing, no declarative filler.

## Scope and counts

Every Arabic string in the app was reviewed and rewritten where it sounded
translated:

- `lib/data/app_spec.dart`: 404 of 516 Arabic strings changed (tagline, intro,
  Pro/sheet/report titles, all food names/notes/portions/sources, guide
  sections, program weeks/steps, log fields, red flags, disclaimer). Kept 112
  that were already natural (app name, single food names, short correct
  titles, Bristol options, exact portions).
- `lib/core/l10n/strings.dart`: 46 Arabic values changed.
- Onboarding (`lib/app.dart`), home, log wizard, foods, patterns, trends,
  report, signature board, session, paywall/discount, settings: about 70
  strings changed.
- Arabic store listing (`docs/store-copy.md`): subtitle, short description,
  full description and promotional text rewritten.
- Arabic screenshot/feature/search headline texts in `store/screenshots/**`:
  10 files updated.
- Total: more than 520 Arabic strings changed. English unchanged.
- No notifications exist in this app, so there was no notification copy.
- Latin digits everywhere; no diagnosis/treatment claims; the medical
  disclaimer is clear and natural; FODMAP, fructans and GOS are explained in
  plain words at first use.

Terminology now: entry = تسجيل (not تسجيلة), appointment sheet = ورقة الطبيب,
patterns subtitle speaks of «أيامك الصعبة» (not «أيامك الأسوأ»).

## Before / after examples

1. «اعرف الطعام الذي يزعج قولونك، تغيير واحد في كل مرة» →
   «اعرف أيّ طعام يزعج قولونك، بتغيير واحد كل مرة»
2. «ما لغتك؟» → «اختر لغتك»
3. «أين أنت الآن؟» / «جديد، أبدأ التسجيل» / «في مرحلة التقييد» →
   «في أي مرحلة أنت؟» / «أبدأ من الصفر» / «أخفف أطعمة معينة»
4. «أطعمة أيامك الأسوأ» → «ما الذي يزعجك؟»
5. «آخر أسبوعين بلمحة» → «أعراضك في آخر أسبوعين»
6. «89 طعاماً وكمياته» → «89 صنفاً والكمية المناسبة»
7. «مراحل الفودماب خطوة خطوة» → «مراحل الفودماب بالترتيب»
8. «افتح ورقة الموعد مرة واحدة» → «جرّب ورقة الطبيب مرة»
9. «شاهد فيديو قصيراً وتفتح ورقة الموعد ليوم كامل. سجلك يبقى مجانياً في كل حال.» →
   «شاهد فيديو قصيراً وستفتح لك ورقة الطبيب ليوم كامل. ويبقى سجلك مجانياً دائماً.»
10. «عالي الفركتان، والمصدر يضعه في قائمة التجنب» →
    «في البصل فركتان كثير، وهو نوع من الألياف القابلة للتخمر، فالأفضل تبعد عنه في هذه المرحلة حسب ورقة النظام»
11. «من البقوليات، والمصدر يذكر البقوليات في قائمة التجنب. أما تحمّلك لها فسجلك هو الذي يجيب.» →
    «العدس من البقوليات، وورقة النظام تذكر البقوليات ضمن ما تتركه في مرحلة التخفيف. هل تتحمّله أنت؟ سجلّك هو الذي سيخبرك.»
12. «حُذفت التسجيلة.» → «تم حذف التسجيل.»
13. «يعمل دون إنترنت. بلا حساب وبلا سحابة» →
    «يعمل بدون إنترنت وبدون حساب. تسجيلاتك تبقى على هاتفك فقط.»
14. «سجل مبني على منهج الفودماب التدريجي: أسبوعان من التسجيل الصادق» →
    «الفودماب أنواع من السكريات والألياف القابلة للتخمر قد تزعج القولون. هنا تسجّل أسبوعين وأنت تأكل كالعادة»
15. Screenshot headline «آخر أربعة عشر يوماً، والأطعمة وراء أسوأ أيامها» →
    «آخر أسبوعين أمامك، وأي طعام تكرر في أيامك الصعبة»

## Layout fixes in the same build

- Language picker: «العربية» and "English" no longer wrap when selected
  (check is an overlay badge; label is one line with scale-down). Guarded by
  `test/language_picker_test.dart` at 360dp, text scale 1.3, both states.
- Home doors: no ellipsis truncation, titles/subtitles wrap in full, taller
  cards, top padding so cards are not clipped under the header.
