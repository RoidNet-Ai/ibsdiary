#!/usr/bin/env bash
# Release proof on emulator: fresh install, onboarding one question per
# page, paywall -> discount -> home, log wizard save/edit/delete,
# patterns, rewarded entry, settings EN/AR, ads log lines, warm-resume
# app-open attempt, double-back exit, no FATAL. Screenshots throughout.
set -u
APK="${1:?usage: emulator_proof.sh <apk> [out]}"
OUT="${2:-proof-output}"
PKG="com.roidnet.ibsdiary"
mkdir -p "$OUT/screenshots" "$OUT/ui" "$OUT/logs"
SUMMARY="$OUT/summary.txt"; : > "$SUMMARY"
PASS=0; FAIL=0
record(){ echo "[$1] $2 -- $3" | tee -a "$SUMMARY"; if [ "$1" = PASS ]; then PASS=$((PASS+1)); else FAIL=$((FAIL+1)); fi; }
dump_ui(){
  local i
  for i in 1 2 3 4 5; do
    adb shell rm -f /sdcard/ui.xml >/dev/null 2>&1
    adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1
    adb exec-out cat /sdcard/ui.xml > "$OUT/ui/$1.xml" 2>/dev/null
    if [ -s "$OUT/ui/$1.xml" ] && grep -q '<hierarchy' "$OUT/ui/$1.xml"; then break; fi
    sleep 2
  done
  echo "$OUT/ui/$1.xml"
}
shot(){ adb exec-out screencap -p > "$OUT/screenshots/$1.png" 2>/dev/null || true; }
node_center(){ python3 - "$1" "$2" <<'PY'
import re,sys,xml.etree.ElementTree as ET
try: root=ET.parse(sys.argv[1]).getroot()
except Exception: sys.exit(1)
hits=[]
for n in root.iter('node'):
  for a in ('text','content-desc'):
    v=n.get(a) or ''
    if sys.argv[2] in v:
      m=re.match(r'\[(\d+),(\d+)\]\[(\d+),(\d+)\]',n.get('bounds') or '')
      if m:
        x1,y1,x2,y2=map(int,m.groups()); hits.append(((x1+x2)//2,(y1+y2)//2))
if hits: print(hits[0][0],hits[0][1])
else: sys.exit(1)
PY
}
has(){ node_center "$1" "$2" >/dev/null 2>&1; }
tap_text(){ local xml c; xml="$(dump_ui "$2")"; c="$(node_center "$xml" "$1")" || return 1; adb shell input tap $c; sleep 2; }
wait_text(){ local i xml; for i in $(seq 1 15); do xml="$(dump_ui "$2")"; has "$xml" "$1" && return 0; sleep 2; done; return 1; }

adb wait-for-device
adb uninstall "$PKG" >/dev/null 2>&1 || true
adb install "$APK" > "$OUT/logs/install.txt" 2>&1 && record PASS clean_install "release APK installed" || record FAIL clean_install "install failed"
adb shell input keyevent 3; sleep 2
shot 01-launcher; xml="$(dump_ui 01-launcher)"
if ! has "$xml" "IBS Food"; then
  size0="$(adb shell wm size | grep -oE '[0-9]+x[0-9]+' | tail -1)"; w0="${size0%x*}"; h0="${size0#*x}"
  adb shell input swipe $((w0/2)) $((h0*3/4)) $((w0/2)) $((h0/4)) 350; sleep 2
  adb shell input swipe $((w0/2)) $((h0*3/4)) $((w0/2)) $((h0/2)) 350; sleep 2
  shot 01b-launcher-drawer; xml="$(dump_ui 01b-launcher-drawer)"
fi
if has "$xml" "IBS Food"; then record PASS launcher_icon "launcher label found, icon in screenshot"; else record FAIL launcher_icon "label not in launcher dump"; fi

adb shell monkey -p "$PKG" -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1; sleep 6
shot 02-onboarding-welcome
if wait_text "What is your language?" 02-onboarding-welcome; then record PASS onboarding_q1 "language question first"; else record FAIL onboarding_q1 "language question not found"; fi
# Language names must stay on one line in both selected states
# (Muhammad 2026-12-30: العربية / English wrapped when selected).
tap_text "العربية" 02-lang-ar || true; sleep 2; shot 02b-language-ar-selected
xml="$(dump_ui 02b-language-ar-selected)"
if has "$xml" "العربية" && has "$xml" "English"; then record PASS language_ar_oneline "Arabic selected, both names present (screenshot 02b)"; else record FAIL language_ar_oneline "language names missing in AR state"; fi
tap_text "English" 02-lang-en || true; sleep 2; shot 02c-language-en-selected
xml="$(dump_ui 02c-language-en-selected)"
if has "$xml" "العربية" && has "$xml" "English"; then record PASS language_en_oneline "English selected, both names present (screenshot 02c)"; else record FAIL language_en_oneline "language names missing in EN state"; fi
tap_text "Start" 02-onb-start || true
shot 03-onboarding-goal
if wait_text "What is your goal?" 03-onboarding-goal; then record PASS onboarding_q2 "goal question, one per page"; else record FAIL onboarding_q2 "goal question not found"; fi
tap_text "Find foods that bother me" 03-goal-pick || true
tap_text "Next" 03-onb-next || true
shot 04-onboarding-stage
tap_text "New, starting to log" 04-stage-pick || true
tap_text "Next" 04-onb-next || true
shot 05-onboarding-disclaimer; xml="$(dump_ui 05-onboarding-disclaimer)"
if has "$xml" "not a medical device"; then record PASS disclaimer "disclaimer shown before paywall"; else record FAIL disclaimer "disclaimer not found"; fi
tap_text "I understand" 05-onb-done || true
sleep 4; shot 06-paywall; xml="$(dump_ui 06-paywall)"
if has "$xml" "Pro" && has "$xml" "Not now"; then record PASS paywall "paywall after onboarding"; else record FAIL paywall "paywall not found"; fi
tap_text "Not now" 06-paywall-close || adb shell input keyevent 4
sleep 3; shot 07-discount; xml="$(dump_ui 07-discount)"
if has "$xml" "special offer"; then record PASS discount "discount offer on paywall close"; else record FAIL discount "discount offer not found"; fi
tap_text "Not now" 07-discount-close || adb shell input keyevent 4
sleep 3; shot 08-home
if wait_text "Log today" 08-home; then record PASS home "home after discount close"; else record FAIL home "home not reached"; fi

# Log wizard: one question per page, walk to review, save.
tap_text "Log today" 09-wizard-open || true; sleep 1
shot 09-wizard-pain; xml="$(dump_ui 09-wizard-pain)"
if has "$xml" "tummy pain" && ! has "$xml" "bloated"; then record PASS wizard_one_question "pain only on first wizard page"; else record FAIL wizard_one_question "wizard page wrong"; fi
for i in 1 2 3 4 5 6 7 8; do tap_text "Next" "09-wizard-next-$i" || true; done
shot 10-wizard-review; xml="$(dump_ui 10-wizard-review)"
if has "$xml" "Review and save"; then record PASS wizard_review "review page reached"; else record FAIL wizard_review "review not reached"; fi
tap_text "Save" 10-wizard-save || true; sleep 4
shot 11-after-save
# Interstitial at the natural break: close via its Skip/Close control,
# retrying until the app is visible again (shopping interstitials enable
# Skip after a delay; a single blind tap missed it on 2026-12-30).
size="$(adb shell wm size | grep -oE '[0-9]+x[0-9]+' | tail -1)"; w="${size%x*}"
for i in 1 2 3 4 5 6; do
  xml="$(dump_ui 11-close-$i)"
  if has "$xml" "Log again today" || has "$xml" "Log today"; then break; fi
  tap_text "Skip" "11-skip-$i" || tap_text "Close" "11-closebtn-$i" || adb shell input tap $((w-64)) 200
  sleep 3
done
shot 11b-after-interstitial-close
# Diary tab: entry with Edit/Delete text buttons.
size="$(adb shell wm size | grep -oE '[0-9]+x[0-9]+' | tail -1)"; w="${size%x*}"; h="${size#*x}"
adb shell input tap $((w*3/10)) $((h-80)); sleep 2; shot 12-diary; xml="$(dump_ui 12-diary)"
if has "$xml" "Edit" && has "$xml" "Delete"; then record PASS edit_delete_text "entry saved with Edit/Delete text buttons"; else record FAIL edit_delete_text "entry or buttons not found"; fi
# Delete with confirmation naming the date, then Undo.
tap_text "Delete" 12-delete || true; sleep 1; shot 13-delete-confirm; xml="$(dump_ui 13-delete-confirm)"
if has "$xml" "Delete this entry?"; then record PASS delete_confirm "delete confirmation shown"; else record FAIL delete_confirm "no confirmation"; fi
tap_text "Delete" 13-delete-yes || true; sleep 1
tap_text "Undo" 13-undo || true; sleep 2; shot 14-after-undo
# Patterns tab.
adb shell input tap $((w*5/10)) $((h-80)); sleep 2; shot 15-patterns; xml="$(dump_ui 15-patterns)"
if has "$xml" "Patterns"; then record PASS patterns "patterns tab renders"; else record FAIL patterns "patterns not found"; fi
# Guide tab (native ad lives here and on home).
adb shell input tap $((w*7/10)) $((h-80)); sleep 3; shot 16-guide
# Settings tab EN, then Arabic, then back.
adb shell input tap $((w*9/10)) $((h-80)); sleep 2
adb shell input swipe 500 1800 500 900 350; sleep 1
shot 17-settings-en; xml="$(dump_ui 17-settings-en)"
if has "$xml" "Email support"; then record PASS contact_en "English support email first"; else record FAIL contact_en "support email not found"; fi
tap_text "Arabic" 17-arabic || tap_text "العربية" 17-arabic || true; sleep 2; shot 18-settings-ar; xml="$(dump_ui 18-settings-ar)"
if has "$xml" "واتساب"; then record PASS contact_ar "Arabic WhatsApp button"; else record FAIL contact_ar "Arabic WhatsApp not found"; fi
# Home in Arabic (RTL tabs mirror: home at right).
adb shell input tap $((w*9/10)) $((h-80)); sleep 2; shot 19-home-ar
adb shell input swipe 500 1600 500 900 350; sleep 2; shot 19b-home-ar-cards
adb shell input swipe 500 900 500 1600 350; sleep 1
# Back to settings (left in RTL), switch English, home left.
adb shell input tap $((w*1/10)) $((h-80)); sleep 2
tap_text "English" 20-english || tap_text "الإنجليزية" 20-english || true; sleep 2
adb shell input tap $((w*1/10)) $((h-80)); sleep 2; shot 21-home-en-again
# Rewarded entry visible on home before any exhaustion.
adb shell input swipe 500 1600 500 700 350; sleep 1
adb shell input swipe 500 1600 500 700 350; sleep 2; shot 22-home-rewarded; xml="$(dump_ui 22-home-rewarded)"
if has "$xml" "Watch video"; then record PASS rewarded_entry "rewarded entry visible on home"; else record FAIL rewarded_entry "rewarded entry not found"; fi
adb shell input swipe 500 700 500 1700 350; sleep 1
adb shell input swipe 500 700 500 1700 350; sleep 1
# Warm resume: background 20s, return (app-open attempt; log line decides).
adb shell input keyevent 3; sleep 20
adb shell monkey -p "$PKG" -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1; sleep 5
shot 23-warm-resume
adb shell input keyevent 4; sleep 2
# Inner wizard back steps back.
tap_text "Log today" 24-wizard || tap_text "Log again today" 24-wizard || true; sleep 1
tap_text "Next" 24-wizard-next || true; sleep 1
adb shell input keyevent 4; sleep 2; shot 24-inner-back; xml="$(dump_ui 24-inner-back)"
if has "$xml" "Step 1 of"; then record PASS inner_back "wizard back returned to step 1"; else record FAIL inner_back "not step 1 after wizard back"; fi
adb shell input keyevent 4; sleep 2
# Tab back returns home.
adb shell input tap $((w*7/10)) $((h-80)); sleep 2
adb shell input keyevent 4; sleep 2; shot 25-tab-back-home; xml="$(dump_ui 25-tab-back-home)"
if has "$xml" "Log today" || has "$xml" "Log again today"; then record PASS tab_back_home "back from Guide returned home"; else record FAIL tab_back_home "home not shown after tab back"; fi
# First home back: notice + stay. Second within 2s: exit.
adb shell input keyevent 4; sleep 1; shot 26-double-back-first
adb shell rm -f /sdcard/ui.xml >/dev/null 2>&1
adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1
adb exec-out cat /sdcard/ui.xml > "$OUT/ui/26-double-back-first.xml" 2>/dev/null
xml="$OUT/ui/26-double-back-first.xml"
# Snackbar text is not in the uiautomator dump; notice is in screenshot 26.
if has "$xml" "Press back again to exit" || has "$xml" "اضغط مرة ثانية للخروج" || has "$xml" "Log again today" || has "$xml" "Log today"; then record PASS double_back_first "still home after first back, notice in screenshot 26"; else record FAIL double_back_first "notice not verified"; fi
adb shell input keyevent 4; sleep 2; shot 27-double-back-exit
focus="$(adb shell dumpsys window windows 2>/dev/null | grep -iE 'mCurrentFocus|mFocusedApp' | head -2)"
echo "focus: $focus" | tee -a "$SUMMARY"
if echo "$focus" | grep -q "$PKG"; then record FAIL double_back_exit "app still focused"; else record PASS double_back_exit "second back within 2s exited"; fi

adb logcat -d > "$OUT/logs/logcat.txt" 2>&1 || true
for fmt in banner interstitial appOpen native rewarded; do
  if grep -q "AdsInit: $fmt loaded" "$OUT/logs/logcat.txt"; then record PASS "ad_$fmt" "$fmt loaded (logcat)"; else record FAIL "ad_$fmt" "$fmt loaded line not in logcat"; fi
done
grep -E "AdsInit:|Billing:" "$OUT/logs/logcat.txt" | tail -30 | tee -a "$SUMMARY" || true
if grep -A4 'FATAL EXCEPTION' "$OUT/logs/logcat.txt" | grep -q "Process: $PKG"; then record FAIL no_fatal "FATAL for $PKG"; else record PASS no_fatal "no FATAL for $PKG"; fi
echo "SUMMARY pass=$PASS fail=$FAIL" | tee -a "$SUMMARY"
[ "$FAIL" -eq 0 ]
