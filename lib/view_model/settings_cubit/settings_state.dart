part of 'settings_cubit.dart';

sealed class SettingsState extends Equatable {
  const SettingsState();

  @override
  List<Object> get props => [];
}

final class SettingsInitial extends SettingsState {}

/// The settings the user picked, loaded from the local storage.
final class SettingsLoaded extends SettingsState {
  final ThemeMode themeMode;
  final AppLanguage language;

  const SettingsLoaded({required this.themeMode, required this.language});

  SettingsLoaded copyWith({ThemeMode? themeMode, AppLanguage? language}) {
    return SettingsLoaded(
      themeMode: themeMode ?? this.themeMode,
      language: language ?? this.language,
    );
  }

  @override
  List<Object> get props => [themeMode, language];
}
