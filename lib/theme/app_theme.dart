import 'package:flutter/material.dart';

/// Central design tokens for the app.
///
/// The palette refines the original red -> deep-purple gradient
/// (`0xFFB81736` -> `0xFF281537`) into a reusable system so every
/// screen stays consistent.
abstract final class AppColors {
  /// Primary brand red (top of the gradient).
  static const Color primary = Color(0xFFB81736);

  /// Lighter red used for highlights / shadow glow.
  static const Color primaryLight = Color(0xFFE5486B);

  /// Deep plum (bottom of the gradient).
  static const Color deep = Color(0xFF281537);

  /// Slightly lighter plum for dark surfaces (calculator keys, etc.).
  static const Color deepLight = Color(0xFF38204D);

  /// Main text colour on light backgrounds.
  static const Color ink = Color(0xFF1D1B20);

  /// Secondary / muted text colour on light backgrounds.
  static const Color muted = Color(0xFF7A7380);

  /// Fill for text fields on white sheets.
  static const Color inputFill = Color(0xFFF4F1F6);

  /// Hairline border colour on light backgrounds.
  static const Color border = Color(0xFFE9E2EE);

  static const Color white = Colors.white;
  static const Color white70 = Color(0xB3FFFFFF);
  static const Color white24 = Color(0x3DFFFFFF);

  /// The signature brand gradient (diagonal, top-start -> bottom-end).
  static const LinearGradient gradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, deep],
  );

  /// Vertical variant used for headers / buttons.
  static const LinearGradient gradientVertical = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primary, deep],
  );
}

/// Spacing scale (multiples of 4).
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

/// Corner-radius scale.
abstract final class AppRadius {
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double sheet = 32;

  static BorderRadius get button => BorderRadius.circular(md);
  static BorderRadius get card => BorderRadius.circular(lg);
  static BorderRadius get sheetTop => const BorderRadius.only(
        topLeft: Radius.circular(sheet),
        topRight: Radius.circular(sheet),
      );
}

/// Soft coloured shadow used under gradient buttons / cards.
List<BoxShadow> get primaryShadow => [
      BoxShadow(
        // ignore: deprecated_member_use
        color: AppColors.primary.withOpacity(0.35),
        blurRadius: 16,
        offset: const Offset(0, 8),
      ),
    ];

ThemeData buildAppTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    primary: AppColors.primary,
    secondary: AppColors.deep,
    surface: AppColors.white,
  );

  return ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.white,
    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: AppColors.ink,
        height: 1.2,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.ink,
      ),
      bodyMedium: TextStyle(fontSize: 15, color: AppColors.ink, height: 1.4),
      bodySmall: TextStyle(fontSize: 13, color: AppColors.muted, height: 1.4),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      foregroundColor: AppColors.white,
      centerTitle: true,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        minimumSize: const Size.fromHeight(56),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.white,
        side: const BorderSide(color: AppColors.white70),
        minimumSize: const Size.fromHeight(56),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.inputFill,
      labelStyle: const TextStyle(color: AppColors.muted, fontSize: 15),
      hintStyle: const TextStyle(color: AppColors.muted, fontSize: 15),
      prefixIconColor: AppColors.muted,
      suffixIconColor: AppColors.muted,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
      ),
    ),
    dividerTheme: const DividerThemeData(color: AppColors.border, thickness: 1),
  );
}
