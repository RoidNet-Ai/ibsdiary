import 'package:flutter/foundation.dart';

/// What this app sells (competitor study docs/competitor-study.md, prices
/// checked 2026-12-30): weekly 2.99, monthly 5.99, yearly 29.99 and
/// lifetime 44.99, with a real discount offer (yearly 19.99, lifetime
/// 34.99) shown when the first paywall is closed. Same ids on Google
/// Play, Apple (behind the bundle prefix) and RevenueCat, entitlement
/// `pro`, offerings `default` and `discount`.
///
/// The free diary is generous on purpose: unlimited logging, history,
/// food guide, program, basic patterns and the two-week summary stay
/// free forever, and a person's own entries are never locked. Pro
/// removes every ad and opens the appointment sheet and deeper pattern
/// detail.
///
/// The RevenueCat public SDK key arrives at build time
/// (`RC_ANDROID_KEY` / `RC_IOS_KEY`). An empty key leaves billing
/// unconfigured and fails closed: the free app runs, Pro stays locked,
/// and the paywall says so instead of inventing a price.
class IapConfig {
  IapConfig._();

  static const String entitlementId = 'pro';
  static const String defaultOfferingId = 'default';
  static const String discountOfferingId = 'discount';

  static const String weekly = 'pro_weekly';
  static const String monthly = 'pro_monthly';
  static const String yearly = 'pro_yearly';
  static const String lifetime = 'pro_lifetime';
  static const String yearlyDiscount = 'pro_yearly_discount';
  static const String lifetimeDiscount = 'pro_lifetime_discount';

  static const List<String> productIds = [weekly, monthly, yearly, lifetime];
  static const List<String> discountProductIds = [
    yearlyDiscount,
    lifetimeDiscount,
  ];
  static const List<String> allProductIds = [
    weekly,
    monthly,
    yearly,
    lifetime,
    yearlyDiscount,
    lifetimeDiscount,
  ];

  static const String _androidKey = String.fromEnvironment('RC_ANDROID_KEY');
  static const String _iosKey = String.fromEnvironment('RC_IOS_KEY');

  static String get revenueCatApiKey =>
      (defaultTargetPlatform == TargetPlatform.iOS ? _iosKey : _androidKey)
          .trim();

  static bool get isConfigured => !kIsWeb && revenueCatApiKey.isNotEmpty;
}
