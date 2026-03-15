import 'package:flutter/material.dart';
import 'package:new_playoor_database_bloc/view/splash_screen.dart';

import '../theme/app_colors.dart';

class App extends StatelessWidget {
  const App({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Playoor',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.accentGold,
          secondary: AppColors.accentGold,
          background: AppColors.backgroundDark,
          surface: AppColors.surface,
          onPrimary: AppColors.backgroundDark,
          onSecondary: AppColors.textPrimary,
          onBackground: AppColors.textPrimary,
          onSurface: AppColors.textPrimary,
        ),
        scaffoldBackgroundColor: AppColors.backgroundDark,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          scrolledUnderElevation: 0,
          iconTheme: IconThemeData(color: AppColors.textPrimary),
        ),
        iconTheme: const IconThemeData(
          color: AppColors.textPrimary,
        ),
        sliderTheme: SliderThemeData(
          trackHeight: 2.0,
          thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
          activeTrackColor: AppColors.accentGold,
          inactiveTrackColor: AppColors.controlInactive,
          thumbColor: AppColors.accentGold,
          overlayColor: AppColors.accentGold.withOpacity(0.2),
          valueIndicatorColor: AppColors.accentGold,
          showValueIndicator: ShowValueIndicator.never,
        ),
        textTheme: Theme.of(context).textTheme
            .apply(
          bodyColor: AppColors.textPrimary,
          displayColor: AppColors.textPrimary,
        )
            .copyWith(
          titleLarge: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w400,
          ),
          bodyMedium: const TextStyle(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w300,
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
