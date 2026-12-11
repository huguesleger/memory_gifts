import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';

class AppTheme {
  static final ThemeData defaultTheme = _build();

  static ThemeData _build() {
    final ThemeData base = ThemeData.light();
    final RoundedRectangleBorder pillShape =
        RoundedRectangleBorder(borderRadius: AppRadius.pillBorder);
    const EdgeInsets buttonPadding =
        EdgeInsets.symmetric(horizontal: 28, vertical: 18);

    return base.copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.violet600,
        primary: AppColors.violet600,
        secondary: AppColors.apricot,
        surface: AppColors.white,
        onSurface: AppColors.ink,
      ),
      scaffoldBackgroundColor: AppColors.violet50,
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: AppColors.ink,
        displayColor: AppColors.ink,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.violet600,
          foregroundColor: AppColors.white,
          padding: buttonPadding,
          textStyle: AppTypo.button,
          shape: pillShape,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.violet100,
          foregroundColor: AppColors.violet700,
          elevation: 0,
          padding: buttonPadding,
          textStyle: AppTypo.button,
          shape: pillShape,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.cardBorder),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.white,
        border: OutlineInputBorder(
          borderRadius: AppRadius.cardBorder,
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
