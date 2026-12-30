/// Central app configuration. Every app-wide value flows through here.
class AppConfig {
  AppConfig._();

  static const String packageName = 'com.roidnet.ibsdiary';
  static const String packageSuffix = 'ibsdiary';
  static const String appNameEn = 'IBS Food & Symptom Diary';
  static const String appNameAr = 'سجل القولون العصبي والطعام';
  static const String developerName = 'RoidNet';

  /// Health and wellbeing app: the disclaimer is on the About screen and in
  /// the store listing, and no screen makes a diagnostic or treatment claim.
  static const bool isHealthApp = true;

  static String get website => 'https://roidnet.com/?utm_source=$packageSuffix';
  static String get privacyPolicyUrl =>
      'https://roidnet.com/links/app-privacy.html?utm_source=$packageSuffix';
  static String get termsOfUseUrl =>
      'https://roidnet.com/links/app-terms.html?utm_source=$packageSuffix';
  static String get ourAppsUrl =>
      'https://roidnet.com/links/apps.html?utm_source=$packageSuffix';

  /// Contact by market (owner rule 2026-12-18). Arabic UI: a WhatsApp
  /// button only, with the approved development-services message; the
  /// number is never displayed as text. English UI: a support-email
  /// button first; WhatsApp stays secondary in settings with an
  /// app-support message, never selling development services.
  static const String whatsappNumber = '963933025098';
  static const String supportEmail = 'info@roidnet.com';
  static String get whatsapp => 'https://wa.me/$whatsappNumber';

  static String getWhatsappUrl(String languageCode) {
    final isArabic = languageCode == 'ar';
    final appName = isArabic ? appNameAr : appNameEn;
    final message = isArabic
        ? 'السلام عليكم، أنا قادم من تطبيق $appName وأرغب في الاستفسار عن خدمات تطوير التطبيقات مخصصة.'
        : 'Hello, I need help with the $appName app.';
    return 'https://wa.me/$whatsappNumber?text=${Uri.encodeComponent(message)}';
  }

  static String getSupportEmailUrl(String languageCode) {
    final subject = languageCode == 'ar'
        ? 'مساعدة في تطبيق $appNameAr'
        : 'Help with $appNameEn';
    return 'mailto:$supportEmail?subject=${Uri.encodeComponent(subject)}';
  }
}
