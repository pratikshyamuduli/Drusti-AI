import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand colours (unchanged).
  static const deepOcean = Color(0xFF0B2838);
  static const emerald = Color(0xFF10B981);
  static const turquoise = Color(0xFF14B8A6);
  static const cyan = Color(0xFF22D3EE);
  static const iceMint = Color(0xFFCCFBF1);

  // Backgrounds now match DESIGN_SYSTEM.md.
  static const lightBackground = Color(0xFFF4FAFA);
  static const darkBackground = Color(0xFF071D29);

  // Red is reserved for genuine warnings and alerts.
  static const alert = Color(0xFFDC2626);
}

/// Risk colours from DESIGN_SYSTEM.md. Always pair with a label and icon.
class RiskColors {
  RiskColors._();

  static const high = Color(0xFFDC2626);
  static const medium = Color(0xFFD97706);
  static const low = Color(0xFF059669);
  static const unableToAssess = Color(0xFF64748B);
}

/// Exact Light / Dark tokens from DESIGN_SYSTEM.md.
class AppPalette {
  const AppPalette({
    required this.background,
    required this.card,
    required this.elevated,
    required this.heading,
    required this.secondaryText,
    required this.primaryButton,
    required this.onPrimaryButton,
    required this.secondaryButton,
    required this.onSecondaryButton,
    required this.accent,
    required this.border,
    required this.inputBackground,
    required this.focus,
  });

  final Color background;
  final Color card;
  final Color elevated;
  final Color heading;
  final Color secondaryText;
  final Color primaryButton;
  final Color onPrimaryButton;
  final Color secondaryButton;
  final Color onSecondaryButton;
  final Color accent; // icons and active navigation
  final Color border;
  final Color inputBackground;
  final Color focus;

  static const light = AppPalette(
    background: Color(0xFFF4FAFA),
    card: Color(0xFFFFFFFF),
    elevated: Color(0xFFFFFFFF),
    heading: Color(0xFF0B2838),
    secondaryText: Color(0xFF476572),
    primaryButton: Color(0xFF0F766E),
    onPrimaryButton: Color(0xFFFFFFFF),
    secondaryButton: Color(0xFFCCFBF1),
    onSecondaryButton: Color(0xFF0B544E),
    accent: Color(0xFF0F766E),
    border: Color(0xFFD8E8E8),
    inputBackground: Color(0xFFFFFFFF),
    focus: Color(0xFF087E8B),
  );

  static const dark = AppPalette(
    background: Color(0xFF071D29),
    card: Color(0xFF123544),
    elevated: Color(0xFF184454),
    heading: Color(0xFFF1FAFB),
    secondaryText: Color(0xFFB5D5DB),
    primaryButton: Color(0xFF14B8A6),
    onPrimaryButton: Color(0xFF062D30),
    secondaryButton: Color(0xFF174950),
    onSecondaryButton: Color(0xFFCCFBF1),
    accent: Color(0xFF5EEAD4),
    border: Color(0xFF315460),
    inputBackground: Color(0xFF123544),
    focus: Color(0xFF22D3EE),
  );

  static AppPalette of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}

class AppTheme {
  AppTheme._();

  static ThemeData get light => _build(Brightness.light);

  static ThemeData get dark => _build(Brightness.dark);

  static OutlineInputBorder _outline(Color color, [double width = 1]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final p = isDark ? AppPalette.dark : AppPalette.light;

    // Error text on the dark background needs a lighter red to reach 4.5:1.
    final errorColor = isDark
        ? const Color(0xFFF87171)
        : const Color(0xFFDC2626);

    final scheme = ColorScheme(
      brightness: brightness,
      primary: p.primaryButton,
      onPrimary: p.onPrimaryButton,
      primaryContainer: p.secondaryButton,
      onPrimaryContainer: p.onSecondaryButton,
      secondary: p.accent,
      onSecondary: isDark ? p.onPrimaryButton : Colors.white,
      secondaryContainer: p.secondaryButton,
      onSecondaryContainer: p.onSecondaryButton,
      tertiary: AppColors.emerald,
      onTertiary: AppColors.deepOcean,
      error: errorColor,
      onError: isDark ? const Color(0xFF450A0A) : Colors.white,
      surface: p.card,
      onSurface: p.heading,
      onSurfaceVariant: p.secondaryText,
      outline: p.border,
      outlineVariant: p.border,
      surfaceTint: Colors.transparent,
      surfaceContainerLowest: p.background,
      surfaceContainerLow: p.card,
      surfaceContainer: p.card,
      surfaceContainerHigh: p.elevated,
      surfaceContainerHighest: p.elevated,
      inverseSurface: p.heading,
      onInverseSurface: p.background,
      inversePrimary: p.accent,
    );

    final base = ThemeData(brightness: brightness, useMaterial3: true);

    final textTheme = base.textTheme
        .apply(
          bodyColor: p.heading,
          displayColor: p.heading,
          fontFamilyFallback: const ['Noto Sans Oriya'],
        )
        .copyWith(
          headlineMedium: base.textTheme.headlineMedium?.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            height: 1.2,
            color: p.heading,
          ),
          headlineSmall: base.textTheme.headlineSmall?.copyWith(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: p.heading,
          ),
          titleLarge: base.textTheme.titleLarge?.copyWith(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: p.heading,
          ),
          titleMedium: base.textTheme.titleMedium?.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: p.heading,
          ),
          bodyLarge: base.textTheme.bodyLarge?.copyWith(
            fontSize: 16,
            color: p.heading,
          ),
          bodyMedium: base.textTheme.bodyMedium?.copyWith(
            fontSize: 16,
            color: p.heading,
          ),
          bodySmall: base.textTheme.bodySmall?.copyWith(
            fontSize: 14,
            color: p.secondaryText,
          ),
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: p.background,
      textTheme: textTheme,
      iconTheme: IconThemeData(color: p.accent),
      dividerTheme: DividerThemeData(color: p.border, thickness: 1),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: p.primaryButton,
      ),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: p.background,
        foregroundColor: p.heading,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: p.accent),
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: p.heading,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.inputBackground,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: _outline(p.border),
        enabledBorder: _outline(p.border),
        disabledBorder: _outline(p.border),
        focusedBorder: _outline(p.focus, 2),
        errorBorder: _outline(errorColor),
        focusedErrorBorder: _outline(errorColor, 2),
        labelStyle: TextStyle(color: p.secondaryText),
        hintStyle: TextStyle(color: p.secondaryText),
        helperStyle: TextStyle(color: p.secondaryText, fontSize: 14),
        prefixIconColor: p.accent,
        suffixIconColor: p.accent,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: p.primaryButton,
          foregroundColor: p.onPrimaryButton,
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.accent,
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          side: BorderSide(color: p.accent),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.accent,
          minimumSize: const Size(48, 48),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? p.secondaryButton
                : p.card,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? p.onSecondaryButton
                : p.heading,
          ),
          side: WidgetStatePropertyAll(
            BorderSide(color: p.accent.withValues(alpha: 0.5)),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: p.card,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: p.border),
        ),
      ),
      listTileTheme: ListTileThemeData(iconColor: p.accent),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: p.card,
        surfaceTintColor: Colors.transparent,
        indicatorColor: p.secondaryButton,
        elevation: 0,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? p.accent
                : p.secondaryText,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontSize: 12,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
            color: states.contains(WidgetState.selected)
                ? p.heading
                : p.secondaryText,
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: p.elevated,
        contentTextStyle: TextStyle(color: p.heading, fontSize: 14),
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: p.border),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: p.elevated,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
