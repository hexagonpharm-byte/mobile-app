import 'package:flutter/material.dart';

import 'app_colors.dart';

ThemeData buildAppTheme() {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.amber).copyWith(
      primary: AppColors.charcoal,
      onPrimary: AppColors.warmWhite,
      secondary: AppColors.amber,
      onSecondary: AppColors.charcoal,
      surface: AppColors.warmWhite,
      onSurface: AppColors.charcoal,
    ),
    scaffoldBackgroundColor: AppColors.warmWhite,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.white,
      surfaceTintColor: AppColors.white,
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: AppColors.white,
      indicatorColor: AppColors.amber,
    ),
  );
}
