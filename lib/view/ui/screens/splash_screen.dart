import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zekr/core/helpers/extensions.dart';
import 'package:zekr/core/routing/routes.dart';
import 'package:zekr/core/themes/app_colors.dart';

/// The first screen of the app, built to match the splash screen of the
/// "Azkar App – UI" design: a dark green background with a subtle star
/// pattern, the basmala, the crescent and book mark, the app name and a
/// small divider under it.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    /// the splash stays for a moment and then opens the home screen
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      context.pushReplacementNamed(Routes.home);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBackground,
      body: Stack(
        children: [
          /// the star pattern of the design, tiled behind everything
          Positioned.fill(
            child: Image.asset(
              'assets/imgs/pngs/splash_pattern.png',
              repeat: ImageRepeat.repeat,
              scale: 3,
            ),
          ),
          Positioned.fill(
            child: Column(
              children: [
                /// the content sits a little above the middle, like the design
                const Spacer(flex: 100),
                Image.asset(
                  'assets/imgs/pngs/splash_basmala.png',
                  width: 262.w,
                ),
                SizedBox(height: 78.h),
                Image.asset('assets/imgs/pngs/splash_icon.png', width: 101.w),
                SizedBox(height: 73.h),
                Text(
                  'Azkar App',
                  style: TextStyle(
                    fontFamily: 'DMSerifText',
                    fontSize: 39.sp,
                    color: Colors.white,
                    height: 1,
                  ),
                ),
                SizedBox(height: 19.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 70.w),
                  child: Row(
                    children: [
                      const Expanded(child: _DividerLine()),
                      SizedBox(width: 24.w),
                      Container(
                        width: 5.w,
                        height: 5.w,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 24.w),
                      const Expanded(child: _DividerLine()),
                    ],
                  ),
                ),
                const Spacer(flex: 146),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A thin white line, the two halves of the divider under the app name.
class _DividerLine extends StatelessWidget {
  const _DividerLine();

  @override
  Widget build(BuildContext context) {
    return Container(height: 1, color: Colors.white12);
  }
}
