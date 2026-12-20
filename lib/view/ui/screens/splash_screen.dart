import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zekr/core/helpers/extensions.dart';
import 'package:zekr/core/routing/routes.dart';
import 'package:zekr/core/themes/app_colors.dart';

/// The first screen of the app, built to match the splash screen of the
/// "Islamic Azkar App UI" design: a deep green screen with a damask texture,
/// the basmala, the crescent and book mark, the app name and a small rosette
/// divider under it.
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
          /// the damask texture of the design, tiled behind everything
          Positioned.fill(
            child: Image.asset(
              'assets/imgs/pngs/splash_pattern.png',
              repeat: ImageRepeat.repeat,
              fit: BoxFit.none,
              scale: 4,
            ),
          ),

          /// the design gets a little darker towards the bottom of the screen
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x00000000), Color(0x1A000000)],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Column(
              children: [
                /// the content sits a little above the middle, like the design
                const Spacer(flex: 107),
                Image.asset(
                  'assets/imgs/pngs/splash_basmala.png',
                  width: 188.5.w,
                ),
                SizedBox(height: 66.h),
                Image.asset('assets/imgs/pngs/splash_icon.png', width: 158.5.w),
                SizedBox(height: 38.h),
                Text(
                  'Azkar App',
                  style: TextStyle(
                    fontFamily: 'DMSerifText',
                    fontSize: 40.5.sp,
                    color: Colors.white,
                    height: 1,
                  ),
                ),
                SizedBox(height: 6.h),
                Image.asset(
                  'assets/imgs/pngs/splash_divider.png',
                  width: 94.75.w,
                ),
                const Spacer(flex: 162),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
