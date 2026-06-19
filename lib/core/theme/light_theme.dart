import 'package:flutter/material.dart';
import 'package:lms_user_app/utils/app_colors.dart';

ThemeData light = ThemeData(
  fontFamily: 'Ubuntu',
  primaryColor: AppColors.primary,
  primaryColorLight: AppColors.white,
  primaryColorDark: AppColors.primaryDark,
  secondaryHeaderColor: AppColors.primaryLight,
  disabledColor: const Color(0xFF8797AB),
  scaffoldBackgroundColor: AppColors.white,
  brightness: Brightness.light,
  hintColor: const Color(0xFF999999),
  focusColor: AppColors.primaryLight,
  hoverColor: AppColors.primaryLight,
  shadowColor: Colors.black26,
  cardColor: AppColors.white,
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: AppColors.primary),
  ),
  colorScheme: const ColorScheme.light(
    primary: AppColors.primary,
    onPrimary: AppColors.white,
    secondary: AppColors.primary,
    onSecondary: AppColors.white,
    onSurface: AppColors.black,
    surface: AppColors.white,
    error: Color(0xFFFF6767),
  ),
);
