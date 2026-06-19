import 'package:flutter/material.dart';
import 'package:lms_user_app/utils/app_colors.dart';

ThemeData dark = ThemeData(
  fontFamily: 'Ubuntu',
  primaryColor: AppColors.primary,
  primaryColorLight: AppColors.white,
  primaryColorDark: AppColors.black,
  secondaryHeaderColor: AppColors.primaryLight,
  disabledColor: const Color(0xFF8797AB),
  scaffoldBackgroundColor: AppColors.black,
  brightness: Brightness.dark,
  hintColor: const Color(0xFF999999),
  focusColor: const Color(0xFF1A1A1A),
  hoverColor: AppColors.primaryTransparent,
  shadowColor: const Color(0x33FFFFFF),
  cardColor: const Color(0xFF121212),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: AppColors.white),
  ),
  colorScheme: const ColorScheme.dark(
    primary: AppColors.primary,
    onPrimary: AppColors.white,
    secondary: AppColors.primary,
    onSecondary: AppColors.white,
    onSurface: AppColors.white,
    surface: Color(0xFF121212),
    error: Color(0xFFdd3135),
  ),
);
