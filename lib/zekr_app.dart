import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zekr/core/constants/app_language.dart';
import 'package:zekr/core/routing/app_router.dart';
import 'package:zekr/core/routing/routes.dart';
import 'package:zekr/core/themes/app_theme.dart';
import 'package:zekr/view_model/settings_cubit/settings_cubit.dart';

class ZekrApp extends StatelessWidget {
  const ZekrApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppRouter appRouter = AppRouter();

    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      child: BlocProvider(
        create: (context) => SettingsCubit()..loadSettings(),
        child: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, state) {
            /// the settings are loaded after the first frame,
            /// until then the app runs with the default light theme and Arabic
            final settings = state is SettingsLoaded
                ? state
                : const SettingsLoaded(
                    themeMode: ThemeMode.light,
                    language: AppLanguage.arabic,
                  );

            return MaterialApp(
               localizationsDelegates: const [
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: const [
      Locale('ar'),
      Locale('en'),
    ],
              debugShowCheckedModeBanner: false,
              title: 'Zekr App',
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: settings.themeMode,
              locale: Locale(settings.language.code),
              initialRoute: Routes.splash,
              onGenerateRoute: appRouter.generateRoute,
              builder: (context, child) => Directionality(
                textDirection: settings.language.direction,
                child: child ?? const SizedBox.shrink(),
              ),
            );
          },
        ),
      ),
    );
  }
}
