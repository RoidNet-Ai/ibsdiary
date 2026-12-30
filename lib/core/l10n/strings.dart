
import '../../data/app_spec.dart';
import 'arabic.dart';
import 'digits.dart';

/// UI chrome strings. Content lives in data/content.dart; this file only holds
/// the labels the screens share. Every key must exist in both languages, and
/// the content test enforces that.
/// UI chrome strings. Content lives in data/content.dart; this file only holds
/// the labels the screens share. Every key must exist in both languages, and
/// the content test enforces that.
const Map<String, Map<String, String>> uiStrings = {
  'app_language': {'en': 'Language', 'ar': 'اللغة'},
  'english': {'en': 'English', 'ar': 'الإنجليزية'},
  'arabic': {'en': 'Arabic', 'ar': 'العربية'},
  'home': {'en': 'Home', 'ar': 'الرئيسية'},
  'today': {'en': 'Today', 'ar': 'اليوم'},
  'programme': {'en': 'Program', 'ar': 'البرنامج'},
  'log': {'en': 'Log', 'ar': 'السجل'},
  'guide': {'en': 'Guide', 'ar': 'الدليل'},
  'settings': {'en': 'Settings', 'ar': 'الإعدادات'},
  'about': {'en': 'About and sources', 'ar': 'عن التطبيق والمصادر'},
  'sources': {'en': 'Sources', 'ar': 'المصادر'},
  'disclaimer': {'en': 'Important', 'ar': 'تنبيه مهم'},
  'start_here': {'en': 'Start here', 'ar': 'ابدأ من هنا'},
  'your_progress': {'en': 'Your progress', 'ar': 'تقدمك'},
  'example_title': {'en': 'This is an example', 'ar': 'هذا مجرد مثال'},
  'example_body': {
    'en': 'The screen is showing sample entries so you can see how it works. They are not your records and nothing was saved.',
    'ar': 'هذه تسجيلات تجريبية لترى كيف يعمل التطبيق. ليست تسجيلاتك، ولم يُحفظ منها شيء.',
  },
  'example_clear': {'en': 'Clear the example', 'ar': 'احذف المثال'},
  'week_n': {'en': 'Week', 'ar': 'الأسبوع'},
  'day_n': {'en': 'Day', 'ar': 'اليوم'},
  'mark_done': {'en': 'Mark done', 'ar': 'تم'},
  'done': {'en': 'Done', 'ar': 'اكتمل'},
  'not_started': {'en': 'Not started', 'ar': 'لم تبدأ بعد'},
  'add_entry': {'en': 'Add entry', 'ar': 'تسجيل جديد'},
  'save': {'en': 'Save', 'ar': 'حفظ'},
  'cancel': {'en': 'Cancel', 'ar': 'إلغاء'},
  'delete': {'en': 'Delete', 'ar': 'حذف'},
  'history': {'en': 'History', 'ar': 'السجل'},
  'no_entries': {'en': 'Nothing recorded yet.', 'ar': 'لا تسجيلات بعد.'},
  'stats': {'en': 'Summary', 'ar': 'الملخص'},
  'share_report': {'en': 'Share summary', 'ar': 'مشاركة الملخص'},
  'reset': {'en': 'Reset all data', 'ar': 'حذف كل البيانات'},
  'reset_confirm': {
    'en': 'Delete every entry and all progress on this device?',
    'ar': 'هل تريد حذف كل تسجيلاتك وتقدمك من هذا الجهاز؟'
  },
  'reset_done': {'en': 'All data deleted.', 'ar': 'تم حذف كل البيانات.'},
  'offline_note': {
    'en': 'Your entries stay on this phone and no account is needed. Ads and purchases use the internet.',
    'ar': 'تسجيلاتك تبقى على هاتفك، ولا تحتاج إلى حساب. الإعلانات والمشتريات تحتاج إلى إنترنت.'
  },
  'open_source': {'en': 'Open source', 'ar': 'عرض المصدر'},
  'entries': {'en': 'entries', 'ar': 'تسجيلات'},
  // A section's rows are list items, not logged records. The two are different
  // words in Arabic - تسجيلات for what the diary holds, عناصر for what a list
  // holds - and a guide section is the second.
  'items': {'en': 'items', 'ar': 'عناصر'},
  'completed': {'en': 'completed', 'ar': 'مكتمل'},
  'read_more': {'en': 'Read more', 'ar': 'اقرأ المزيد'},
  'read_less': {'en': 'Read less', 'ar': 'إخفاء'},
  'search': {'en': 'Search', 'ar': 'بحث'},
  'nothing_found': {'en': 'Nothing matches that search.', 'ar': 'لا توجد نتائج مطابقة لبحثك.'},
  'step': {'en': 'Step', 'ar': 'الخطوة'},
  'notes': {'en': 'Notes', 'ar': 'ملاحظات'},
  'optional': {'en': 'optional', 'ar': 'اختياري'},
  'required': {'en': 'required', 'ar': 'مطلوب'},
  'saved': {'en': 'Saved.', 'ar': 'تم الحفظ.'},
  'red_flags': {'en': 'When to get help now', 'ar': 'متى تذهب إلى الطبيب فوراً'},
  'quick_actions': {'en': 'Quick actions', 'ar': 'كل الأقسام'},
  'week_of': {'en': 'Week of', 'ar': 'أسبوع'},
  'streak': {'en': 'Days recorded', 'ar': 'أيام سجّلت فيها'},
  'contact': {'en': 'Contact the developer', 'ar': 'تواصل معنا'},
  'understood': {'en': 'I understand', 'ar': 'حسناً، فهمت'},
  'average': {'en': 'average', 'ar': 'المعدل'},
  'steps_word': {'en': 'steps', 'ar': 'خطوة'},
  'pick_date': {'en': 'Set the start date', 'ar': 'اختر تاريخ البداية'},
  'of_word': {'en': 'of', 'ar': 'من'},
  'pro_title': {'en': 'Pro', 'ar': 'برو'},
  'pro_body': {
    'en': 'No ads, deeper patterns, and the appointment sheet.',
    'ar': 'بدون إعلانات، وتحليل أعمق لأنماطك، وورقة جاهزة للطبيب.'
  },
  'pro_no_ads': {'en': 'No ads anywhere in the app', 'ar': 'بدون إعلانات في كل التطبيق'},
  'pro_sheet': {
    'en': 'The appointment sheet: your record on one page',
    'ar': 'ورقة الطبيب: كل سجلك في صفحة واحدة'
  },
  'pro_open': {'en': 'See what Pro adds', 'ar': 'شاهد مزايا برو'},
  'pro_active': {'en': 'Pro is on', 'ar': 'اشتراك برو مفعّل'},
  'pro_restore': {'en': 'Restore a purchase', 'ar': 'استعادة الشراء'},
  'pro_unavailable': {
    'en': 'Buying is not available in this build yet. Everything you have logged still works, and nothing is charged.',
    'ar': 'الشراء غير متاح في هذه النسخة حالياً. تسجيلاتك تعمل كالمعتاد، ولن يُخصم منك شيء.'
  },
  'pro_thanks': {'en': 'Pro is on. Thank you.', 'ar': 'تم تفعيل برو، شكراً لك.'},
  'not_now': {'en': 'Not now', 'ar': 'لاحقاً'},
  'sheet_title': {'en': 'Appointment sheet', 'ar': 'ورقة الطبيب'},
  'sheet_tile_body': {
    'en': 'Your record gathered into one page to read out or hand over',
    'ar': 'كل تسجيلاتك في صفحة واحدة تعرضها على الطبيب'
  },
  'sheet_prepared': {'en': 'Prepared', 'ar': 'تاريخ الإعداد'},
  'sheet_medicines': {'en': 'Medicines and their rules', 'ar': 'أدويتي وطريقة أخذها'},
  'sheet_record': {'en': 'Record', 'ar': 'السجل'},
  'sheet_ask': {'en': 'Worth raising in the appointment', 'ar': 'أسئلة أريد طرحها على الطبيب'},
  // The Arabic said the sheet's name again under the app bar that already
  // carries it: "ورقة الموعد" over "ورقة الموعد جزء من برو". The English reads
  // as a sentence because it has an article to lean on; Arabic does not, so
  // the name repeated verbatim. "هذه الورقة" points at it instead of naming it
  // a second time, and still says which sheet is meant. test/label_doubling_
  // test.dart fails on the old wording.
  'sheet_locked_title': {
    'en': 'The appointment sheet is part of Pro',
    'ar': 'هذه الورقة جزء من برو'
  },
  'sheet_locked_body': {
    'en': 'Everything you have logged stays free and stays on this phone. The sheet takes that record and lays it out for a consultation: dates, values, medicines and the questions worth asking.',
    'ar': 'تسجيلاتك تبقى مجانية وعلى هاتفك. هذه الورقة تجمعها في صفحة مرتبة للطبيب: التواريخ والأدوية والأسئلة التي تريد طرحها.'
  },
  'ads_note': {
    'en': 'The free version shows one banner ad. It is non-personalised: no profile, no tracking, and nothing you log is sent with it.',
    'ar': 'في النسخة المجانية يظهر إعلان واحد أسفل الشاشة. الإعلان غير مخصص لك، ولا نرسل معه أي شيء من تسجيلاتك.'
  },
  'deleted': {'en': 'Entry deleted.', 'ar': 'تم حذف التسجيل.'},
  'undo': {'en': 'Undo', 'ar': 'تراجع'},

  'edit': {'en': 'Edit', 'ar': 'تعديل'},
  'next': {'en': 'Next', 'ar': 'التالي'},
  'back': {'en': 'Back', 'ar': 'رجوع'},
  'skip': {'en': 'Skip', 'ar': 'تخطي'},
  'start': {'en': 'Start', 'ar': 'ابدأ'},
  'log_today': {'en': 'Log today', 'ar': 'سجّل يومك'},
  'patterns': {'en': 'Patterns', 'ar': 'الأنماط'},
  'trends': {'en': 'Trends', 'ar': 'تطور الأعراض'},
  'foods': {'en': 'Foods', 'ar': 'الأطعمة'},
  'more': {'en': 'More', 'ar': 'المزيد'},
  'rate_app': {'en': 'Rate the app', 'ar': 'قيّم التطبيق'},
  'privacy': {'en': 'Privacy Policy', 'ar': 'سياسة الخصوصية'},
  'terms': {'en': 'Terms of Use', 'ar': 'شروط الاستخدام'},
  'support_email': {'en': 'Email support', 'ar': 'راسلنا بالبريد'},
  'whatsapp': {'en': 'WhatsApp', 'ar': 'واتساب'},
  'exit_notice': {'en': 'Press back again to exit', 'ar': 'اضغط مرة ثانية للخروج'},
  'delete_entry_q': {'en': 'Delete this entry?', 'ar': 'هل تريد حذف هذا التسجيل؟'},
  'rewarded_title': {'en': 'Open the appointment sheet once', 'ar': 'جرّب ورقة الطبيب مرة'},
  'rewarded_body': {
    'en': 'Watch a short video and the appointment sheet opens for a day. Your diary stays free either way.',
    'ar': 'شاهد فيديو قصيراً وستفتح لك ورقة الطبيب ليوم كامل. ويبقى سجلك مجانياً دائماً.'
  },
  'rewarded_watch': {'en': 'Watch video', 'ar': 'مشاهدة الفيديو'},
  'rewarded_failed': {
    'en': 'The video is not ready yet. Try again in a little while.',
    'ar': 'الفيديو غير جاهز الآن، حاول مرة أخرى بعد قليل.'
  },
  'free_forever': {
    'en': 'Free forever: unlimited diary, history, food guide, program and basic patterns. Your entries are never locked.',
    'ar': 'يبقى مجانياً دائماً: تسجيل بلا حدود، وسجلّك كامل، ودليل الأطعمة والبرنامج والأنماط الأساسية. تسجيلاتك لن تُقفل أبداً.'
  },
};

/// The voice of the app comes from the spec, not from a startup call, so a
/// screen rendered in isolation (a capture, a test) cannot fall back to the
/// masculine chrome. An app that says ابدئي in a paragraph and ابدأ on the
/// button reads as two authors.
String t(String key, String lang) {
  if (lang == 'ar' && spec.feminine) {
    // The feminine twins live in the app's spec, not in the shared table: a
    // table every app carries should hold no register that only two of them use.
    final local = spec.strings['${key}_f'];
    if (local != null && local.length > 1 && local[1].isNotEmpty) return local[1];
    final gendered = uiStrings['${key}_f'];
    if (gendered != null) return gendered['ar'] ?? key;
  }
  final row = uiStrings[key];
  if (row == null) return key;
  return row[lang] ?? row['en'] ?? key;
}

// ---- kept from this app's own copy: declarations the engine does not have ----

/// "5 entries" / "5 تسجيلات" / "12 تسجيلاً". A counted noun agrees with the
/// number, and the Arabic rule is not the English one: 3 to 10 take the plural,
/// 11 and up the singular accusative. "12 تسجيلات" reads as a machine
/// translation to anyone who speaks Arabic.
String entriesCount(int n, String lang) => countWithUnit(
      n,
      lang,
      one: 'تسجيل واحد',
      two: 'تسجيلان',
      few: 'تسجيلات',
      many: 'تسجيلاً',
      singular: 'entry',
      plural: 'entries',
    );

/// "6 items" / "6 عناصر" - a list's rows, not the diary's records. A section of
/// the guide holds items; the log holds entries, and Arabic uses a different
/// word for each (عناصر against تسجيلات).
String itemsCount(int n, String lang) => countWithUnit(
      n,
      lang,
      one: 'عنصر واحد',
      two: 'عنصران',
      few: 'عناصر',
      many: 'عنصراً',
      singular: 'item',
      plural: 'items',
    );

/// "9 of 36 steps completed" / "9 من 36 خطوة مكتملة".
String stepsDone(int done, int total, String lang) {
  if (lang == 'ar') {
    // Under three the dual and the singular carry the number themselves, and
    // "2 من 2 خطوتين" is not how it is said.
    if (total == 1) return done == 1 ? 'خطوة واحدة مكتملة' : 'خطوة واحدة، لم تكتمل';
    if (total == 2) {
      return done == 2 ? 'اكتملت الخطوتان' : '${lat(done)} من خطوتين مكتملة';
    }
    final unit = arUnit(total,
        one: 'خطوة', two: 'خطوتين', few: 'خطوات', many: 'خطوة');
    return '${lat(done)} من ${lat(total)} $unit مكتملة';
  }
  if (total == 1) return done == 1 ? 'the only step is done' : '1 step, not done';
  return '${lat(done)} of ${lat(total)} steps completed';
}
