import 'package:flutter/material.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/core/theme/app_size.dart';

// Centralize typography and Material component styles for a consistent interface.
class AppTheme {
  // Use the same uppercase brand treatment on the authentication screens.
  static const TextStyle brandLabel = TextStyle(
    color: AppColors.primary,
    fontWeight: FontWeight.w700,
    letterSpacing: AppSize.sizeDouble3,
  );

  // Seed Material defaults, then override the colors and components used by Zeptra.
  static final ThemeData light = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      secondary: AppColors.secondary,
      tertiary: AppColors.accent,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
      onSurfaceVariant: AppColors.textSecondary,
      outline: AppColors.border,
    ),
    scaffoldBackgroundColor: AppColors.background,
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: AppColors.textPrimary,
        fontSize: AppSize.sizeDouble32,
        fontWeight: FontWeight.w700,
      ),
      bodyLarge: TextStyle(
        color: AppColors.textPrimary,
        fontSize: AppSize.sizeDouble16,
      ),
      titleLarge: TextStyle(
        color: AppColors.textPrimary,
        fontSize: AppSize.sizeDouble22,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: TextStyle(
        color: AppColors.textPrimary,
        fontSize: AppSize.sizeDouble16,
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: TextStyle(
        color: AppColors.textSecondary,
        fontSize: AppSize.sizeDouble16,
        height: AppSize.bodyLineHeight,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.textPrimary,
      surfaceTintColor: AppColors.background,
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSize.sizeDouble20),
        side: const BorderSide(color: AppColors.border),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.primaryLight,
      side: BorderSide.none,
      labelStyle: const TextStyle(
        color: AppColors.primary,
        fontSize: AppSize.sizeDouble14,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSize.sizeDouble10),
      ),
    ),
    // Share field spacing, borders, and backgrounds across forms.
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      contentPadding: const EdgeInsets.all(AppPadding.padding18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSize.sizeDouble14),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSize.sizeDouble14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
    ),
    // Give primary actions a consistent height, shape, and label style.
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        minimumSize: const Size.fromHeight(AppSize.sizeDouble56),
        textStyle: const TextStyle(
          fontSize: AppSize.sizeDouble16,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.sizeDouble14),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary,
        textStyle: const TextStyle(
          fontSize: AppSize.sizeDouble16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}
