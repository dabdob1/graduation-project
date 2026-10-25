import 'package:flutter/material.dart';

import 'app_colors.dart';

// Central place for app-wide text and Material styling.
abstract final class AppTheme {
  static final light = ThemeData(
    useMaterial3: true,
    fontFamily: 'Nunito',
    scaffoldBackgroundColor: AppColors.backgroundBlue,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.backgroundBlue),
  );
}
