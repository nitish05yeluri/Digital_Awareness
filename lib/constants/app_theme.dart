import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Kisan Mitra — Theme Configuration
/// Light theme optimised for outdoor use (high contrast, minimal glare).
/// Swaps typography between Poppins (English) and Material Black (Telugu).
class AppTheme {
  AppTheme._();

  // ── Core colour scheme ─────────────────────────────────────────────────
  static const ColorScheme _colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary:          AppColors.primary,
    onPrimary:        AppColors.textOnPrimary,
    primaryContainer: Color(0xFFB8DFB8),
    onPrimaryContainer: Color(0xFF002200),
    secondary:        AppColors.secondary,
    onSecondary:      AppColors.textOnPrimary,
    secondaryContainer: Color(0xFFFFDDB0),
    onSecondaryContainer: Color(0xFF2B1700),
    error:            AppColors.error,
    onError:          Colors.white,
    errorContainer:   Color(0xFFFFDAD6),
    onErrorContainer: Color(0xFF410002),
    surface:          AppColors.surface,
    onSurface:        AppColors.textPrimary,
    surfaceContainerHighest: AppColors.background,
    onSurfaceVariant: AppColors.textSecondary,
    outline:          AppColors.border,
    shadow:           AppColors.cardShadow,
    inverseSurface:   Color(0xFF2D2D2D),
    onInverseSurface: Colors.white,
    inversePrimary:   Color(0xFF8FC98F),
    scrim:            Colors.black54,
  );

  // ── English theme (Poppins) ────────────────────────────────────────────
  static ThemeData englishTheme() => _buildTheme(
    textTheme: GoogleFonts.poppinsTextTheme(_baseTextTheme()),
  );

  // ── Telugu theme (Material 2021 Black) ────────────────────────────────
  static ThemeData teluguTheme() => _buildTheme(
    textTheme: Typography.material2021().black.copyWith(
      displayLarge:   const TextStyle(fontSize: 57, fontWeight: FontWeight.w400, color: AppColors.textPrimary),
      displayMedium:  const TextStyle(fontSize: 45, fontWeight: FontWeight.w400, color: AppColors.textPrimary),
      displaySmall:   const TextStyle(fontSize: 36, fontWeight: FontWeight.w400, color: AppColors.textPrimary),
      headlineLarge:  const TextStyle(fontSize: 32, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
      headlineMedium: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
      headlineSmall:  const TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
      titleLarge:     const TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
      titleMedium:    const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
      titleSmall:     const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textSecondary),
      bodyLarge:      const TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.textPrimary),
      bodyMedium:     const TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.textPrimary),
      bodySmall:      const TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.textSecondary),
      labelLarge:     const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
      labelMedium:    const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textSecondary),
      labelSmall:     const TextStyle(fontSize: 11, fontWeight: FontWeight.w400, color: AppColors.textSecondary),
    ),
  );

  // ── Shared builder ─────────────────────────────────────────────────────
  static ThemeData _buildTheme({required TextTheme textTheme}) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: _colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      textTheme: textTheme,

      // AppBar — flat, green, white text
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.appBarBg,
        foregroundColor: AppColors.appBarFg,
        centerTitle: false,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColors.appBarFg,
        ),
        iconTheme: const IconThemeData(color: AppColors.appBarFg),
      ),

      // Buttons — rounded corners (r=12), green fill
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textOnPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          elevation: 0,
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
        ),
      ),

      // Input fields — green focus border
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        hintStyle: const TextStyle(color: AppColors.textHint),
      ),

      // Cards
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 2,
        shadowColor: AppColors.cardShadow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: EdgeInsets.zero,
      ),

      // Bottom Navigation Bar
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.navBarBg,
        selectedItemColor: AppColors.navActive,
        unselectedItemColor: AppColors.navInactive,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        selectedLabelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        unselectedLabelStyle: TextStyle(fontSize: 12),
      ),

      // Divider
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
      ),

      // FloatingActionButton
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 4,
      ),

      // Chips
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surface,
        selectedColor: const Color(0xFFB8DFB8),
        labelStyle: const TextStyle(color: AppColors.textPrimary, fontSize: 13),
        side: const BorderSide(color: AppColors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  // ── Base text theme (shared colour values) ────────────────────────────
  static TextTheme _baseTextTheme() {
    return const TextTheme(
      displayLarge:   TextStyle(color: AppColors.textPrimary),
      displayMedium:  TextStyle(color: AppColors.textPrimary),
      displaySmall:   TextStyle(color: AppColors.textPrimary),
      headlineLarge:  TextStyle(color: AppColors.textPrimary),
      headlineMedium: TextStyle(color: AppColors.textPrimary),
      headlineSmall:  TextStyle(color: AppColors.textPrimary),
      titleLarge:     TextStyle(color: AppColors.textPrimary),
      titleMedium:    TextStyle(color: AppColors.textPrimary),
      titleSmall:     TextStyle(color: AppColors.textSecondary),
      bodyLarge:      TextStyle(color: AppColors.textPrimary),
      bodyMedium:     TextStyle(color: AppColors.textPrimary),
      bodySmall:      TextStyle(color: AppColors.textSecondary),
      labelLarge:     TextStyle(color: AppColors.textPrimary),
      labelMedium:    TextStyle(color: AppColors.textSecondary),
      labelSmall:     TextStyle(color: AppColors.textSecondary),
    );
  }
}

