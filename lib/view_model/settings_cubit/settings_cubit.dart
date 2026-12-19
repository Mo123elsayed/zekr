import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zekr/core/constants/app_language.dart';

part 'settings_state.dart';

/// Holds the app settings the user can change from the settings screen:
/// the theme mode and the app language. Both are saved locally so they
/// survive closing the app.
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(SettingsInitial());

  /// the keys used to store the settings in the shared preferences
  static const String _themeModeKey = 'theme_mode';
  static const String _languageKey = 'app_language';

  static const SettingsLoaded _defaults = SettingsLoaded(
    themeMode: ThemeMode.light,
    language: AppLanguage.arabic,
  );

  SettingsLoaded get _current => state is SettingsLoaded
      ? state as SettingsLoaded
      : _defaults;

  /// this method is used to load the saved settings
  /// if there is nothing saved yet the app starts in light mode and in Arabic
  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    emit(
      SettingsLoaded(
        themeMode: _themeModeFromName(prefs.getString(_themeModeKey)),
        language: _languageFromName(prefs.getString(_languageKey)),
      ),
    );
  }

  /// this method is used to change the app theme mode
  /// it emits the new state first so the app changes at once,
  /// then saves the choice in the shared preferences
  Future<void> changeThemeMode(ThemeMode themeMode) async {
    if (themeMode == _current.themeMode) return;
    emit(_current.copyWith(themeMode: themeMode));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeModeKey, themeMode.name);
  }

  /// this method is used to change the app language
  /// it emits the new state first so the app changes at once,
  /// then saves the choice in the shared preferences
  Future<void> changeLanguage(AppLanguage language) async {
    if (language == _current.language) return;
    emit(_current.copyWith(language: language));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, language.name);
  }

  ThemeMode _themeModeFromName(String? name) {
    for (final mode in ThemeMode.values) {
      if (mode.name == name) return mode;
    }
    return _defaults.themeMode;
  }

  AppLanguage _languageFromName(String? name) {
    for (final language in AppLanguage.values) {
      if (language.name == name) return language;
    }
    return _defaults.language;
  }
}
