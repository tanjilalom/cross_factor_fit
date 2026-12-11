import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
import 'app_typography.dart';

class AppTheme {
  static ThemeData get darkTheme {
    final display = GoogleFonts.barlowCondensed(fontWeight: FontWeight.w700);
    return ThemeData(
      brightness: Brightness.dark,
      textTheme:
          GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme).copyWith(
        headlineLarge: display.copyWith(fontSize: 34, height: 38 / 34),
        headlineMedium: display.copyWith(fontSize: 28, height: 34 / 28),
        headlineSmall: display.copyWith(fontSize: 24, height: 30 / 24),
        titleLarge: display.copyWith(fontSize: 20, height: 26 / 20),
      ),
      primaryTextTheme:
          GoogleFonts.outfitTextTheme(ThemeData.dark().primaryTextTheme),
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.silverPrimary,
      canvasColor: AppColors.background,
      cardColor: AppColors.surfaceCard,
      dividerColor: AppColors.border,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.silverPrimary,
        onPrimary: Colors.black,
        secondary: AppColors.silverAccent,
        onSecondary: Colors.black,
        surface: AppColors.surfaceCard,
        onSurface: AppColors.textPrimary,
        error: Color(0xFFCF6679),
        onError: Colors.black,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
          side: const BorderSide(color: AppColors.borderSubtle, width: 1.0),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.silverPrimary,
          foregroundColor: Colors.black,
          minimumSize: const Size(48, 56), // Also supports buttons inside rows.
          textStyle: AppTypography.buttonLabel,
          shape: const StadiumBorder(), // Silver pill-shaped buttons
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.silverPrimary,
          minimumSize: const Size(48, 56),
          side: const BorderSide(color: AppColors.silverDark, width: 1.5),
          shape: const StadiumBorder(),
          textStyle: AppTypography.buttonLabel
              .copyWith(color: AppColors.silverPrimary),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.background,
        selectedItemColor: AppColors.silverPrimary,
        unselectedItemColor: AppColors.silverDark,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
    );
  }
}
