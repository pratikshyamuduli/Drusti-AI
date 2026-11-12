import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const deepOcean = Color(0xFF0B2838);
  static const emerald = Color(0xFF10B981);
  static const turquoise = Color(0xFF14B8A6);
  static const cyan = Color(0xFF22D3EE);
  static const iceMint = Color(0xFFCCFBF1);

  static const lightBackground = Color(0xFFF7FAFC);
  static const darkBackground = Color(0xFF071E2B);

  // Red is reserved for genuine warnings and alerts.
  static const alert = Color(0xFFDC3545);
}

class AppTheme {
  AppTheme._();

  static ThemeData get light => _build(Brightness.light);

  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.turquoise,
          brightness: brightness,
        ).copyWith(
          primary: isDark ? AppColors.cyan : AppColors.deepOcean,
          secondary: AppColors.turquoise,
          tertiary: AppColors.emerald,
          error: AppColors.alert,
          surface: isDark ? const Color(0xFF102F40) : Colors.white,
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: isDark
          ? AppColors.darkBackground
          : AppColors.lightBackground,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: isDark
            ? AppColors.darkBackground
            : AppColors.lightBackground,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    );
  }
}
