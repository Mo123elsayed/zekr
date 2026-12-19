import 'package:flutter/material.dart';

/// The languages the app can run in.
enum AppLanguage { arabic, english }

extension AppLanguageX on AppLanguage {
  /// The locale code used by [Locale] and stored in shared preferences.
  String get code => this == AppLanguage.arabic ? 'ar' : 'en';

  bool get isArabic => this == AppLanguage.arabic;

  TextDirection get direction => isArabic ? TextDirection.rtl : TextDirection.ltr;
}
