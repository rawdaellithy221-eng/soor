import 'package:flutter/material.dart';

import 'colors/app_colors.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,

    scaffoldBackgroundColor: AppColors.background,

    colorScheme: ColorScheme.dark(
      surface: AppColors.background,
      primary: AppColors.inputBackground,
    ),

    canvasColor: AppColors.background,
  );
}