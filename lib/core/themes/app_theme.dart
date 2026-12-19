import 'package:flutter/material.dart';
import 'package:zekr/core/themes/app_colors.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorSchemeSeed: AppColors.primaryGreen,
    brightness: Brightness.light,
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorSchemeSeed: AppColors.primaryGreen,
    brightness: Brightness.dark,
  );
}
