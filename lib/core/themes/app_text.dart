import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zekr/core/themes/app_colors.dart';

class AppText {
  static TextStyle serifText20Green = TextStyle(
    color: AppColors.secondaryGreen,
    fontSize: 20.sp,
    fontFamily: 'DMSerifText',
  );
  static TextStyle cairo25BoldGreen = TextStyle(
    fontSize: 25.sp,
    fontFamily: 'Cairo',
    fontWeight: FontWeight.bold,
  );
  static TextStyle cairo15Bold = TextStyle(
    fontFamily: 'Cairo',
    fontSize: 15.sp,
    fontWeight: FontWeight.bold,
  );
}
