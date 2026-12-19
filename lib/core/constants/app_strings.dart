import 'package:zekr/core/constants/app_language.dart';

/// The texts of the settings screen in both languages.
/// The rest of the app is still written in Arabic only.
class AppStrings {
  final AppLanguage language;

  const AppStrings(this.language);

  bool get _isArabic => language.isArabic;

  String get settings => _isArabic ? 'الإعدادات' : 'Settings';
  String get preferences => _isArabic ? 'التفضيلات' : 'PREFERENCES';

  String get languageTitle => _isArabic ? 'اللغة' : 'Language';
  String get languageSubtitle =>
      _isArabic ? 'اختر لغة التطبيق' : 'Choose the app language';
  String get chooseLanguage => _isArabic ? 'اختر اللغة' : 'Choose language';

  String get themeTitle => _isArabic ? 'المظهر' : 'Appearance';
  String get themeSubtitle =>
      _isArabic ? 'اختر مظهر التطبيق' : 'Choose the app theme';
  String get chooseTheme => _isArabic ? 'اختر المظهر' : 'Choose the app theme';

  String get arabic => _isArabic ? 'العربية' : 'Arabic';
  String get english => _isArabic ? 'الإنجليزية' : 'English';
  String get light => _isArabic ? 'فاتح' : 'Light';
  String get dark => _isArabic ? 'داكن' : 'Dark';
}
