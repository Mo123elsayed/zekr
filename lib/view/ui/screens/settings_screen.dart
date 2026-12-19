import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zekr/core/constants/app_language.dart';
import 'package:zekr/core/constants/app_strings.dart';
import 'package:zekr/view_model/settings_cubit/settings_cubit.dart';

/// The settings screen: the app language and the app theme.
/// Both are picked from a bottom sheet, not from a plain button,
/// and both change the app at once through [SettingsCubit].
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        final settings = state is SettingsLoaded
            ? state
            : const SettingsLoaded(
                themeMode: ThemeMode.light,
                language: AppLanguage.arabic,
              );
        final strings = AppStrings(settings.language);
        final colorScheme = Theme.of(context).colorScheme;

        return Scaffold(
          body: SafeArea(
            child: ListView(
              padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 24.h),
              children: [
                Text(
                  strings.settings,
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                    color: colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: 24.h),
                Text(
                  strings.preferences,
                  style: TextStyle(
                    fontSize: 12.sp,
                    letterSpacing: 1,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: 10.h),
                _SettingsTile(
                  icon: Icons.translate_rounded,
                  title: strings.languageTitle,
                  subtitle: strings.languageSubtitle,
                  value: settings.language.isArabic
                      ? strings.arabic
                      : strings.english,
                  onTap: () => _showLanguageSheet(
                    context,
                    strings,
                    settings.language,
                  ),
                ),
                SizedBox(height: 12.h),
                _SettingsTile(
                  icon: settings.themeMode == ThemeMode.dark
                      ? Icons.dark_mode_rounded
                      : Icons.light_mode_rounded,
                  title: strings.themeTitle,
                  subtitle: strings.themeSubtitle,
                  value: settings.themeMode == ThemeMode.dark
                      ? strings.dark
                      : strings.light,
                  onTap: () =>
                      _showThemeSheet(context, strings, settings.themeMode),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// opens the bottom sheet that lets the user pick the app language
  Future<void> _showLanguageSheet(
    BuildContext context,
    AppStrings strings,
    AppLanguage current,
  ) async {
    final settingsCubit = context.read<SettingsCubit>();

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return _SheetContainer(
          title: strings.chooseLanguage,
          children: [
            _SheetOption(
              label: strings.arabic,
              selected: current == AppLanguage.arabic,
              onTap: () {
                settingsCubit.changeLanguage(AppLanguage.arabic);
                Navigator.of(sheetContext).pop();
              },
            ),
            _SheetOption(
              label: strings.english,
              selected: current == AppLanguage.english,
              onTap: () {
                settingsCubit.changeLanguage(AppLanguage.english);
                Navigator.of(sheetContext).pop();
              },
            ),
          ],
        );
      },
    );
  }

  /// opens the bottom sheet that lets the user pick the app theme
  Future<void> _showThemeSheet(
    BuildContext context,
    AppStrings strings,
    ThemeMode current,
  ) async {
    final settingsCubit = context.read<SettingsCubit>();

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return _SheetContainer(
          title: strings.chooseTheme,
          children: [
            _SheetOption(
              label: strings.light,
              icon: Icons.light_mode_rounded,
              selected: current == ThemeMode.light,
              onTap: () {
                settingsCubit.changeThemeMode(ThemeMode.light);
                Navigator.of(sheetContext).pop();
              },
            ),
            _SheetOption(
              label: strings.dark,
              icon: Icons.dark_mode_rounded,
              selected: current == ThemeMode.dark,
              onTap: () {
                settingsCubit.changeThemeMode(ThemeMode.dark);
                Navigator.of(sheetContext).pop();
              },
            ),
          ],
        );
      },
    );
  }
}

/// One row of the settings list: an icon, a title, a subtitle and the
/// current value next to an arrow that says the row opens something.
class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String value;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Material(
      color: theme.cardColor,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(16.r),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
          child: Row(
            children: [
              Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colorScheme.primary.withAlpha(30),
                ),
                child: Icon(icon, size: 20.sp, color: colorScheme.primary),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Cairo',
                        color: colorScheme.onSurface,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontFamily: 'Cairo',
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Cairo',
                  color: colorScheme.primary,
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14.sp,
                color: colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The rounded container of the bottom sheets.
class _SheetContainer extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SheetContainer({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          SizedBox(height: 18.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
              color: colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 10.h),
          ...children,
        ],
      ),
    );
  }
}

/// One choice inside a bottom sheet, marked when it is the current one.
class _SheetOption extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;

  const _SheetOption({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: selected
          ? colorScheme.primary.withAlpha(20)
          : Colors.transparent,
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
          child: Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 20.sp, color: colorScheme.primary),
                SizedBox(width: 10.w),
              ],
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontFamily: 'Cairo',
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              if (selected)
                Icon(
                  Icons.check_circle_rounded,
                  size: 20.sp,
                  color: colorScheme.primary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
