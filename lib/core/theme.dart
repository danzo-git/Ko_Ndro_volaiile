import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  // ── Palette KONDRO VOLAILLE ──────────────────────────────────
  static const Color primaryGreen  = Color(0xFF2E7D32); // vert foncé (boutons, AppBar)
  static const Color midGreen      = Color(0xFF4CAF50); // vert moyen (accents)
  static const Color accentOrange  = Color(0xFFFF8B35); // orange chaud (badges, highlights)
  static const Color backgroundLight = Color(0xFFF5F5F5);
  static const Color cardWhite     = Color(0xFFFFFFFF);
  static const Color textPrimary   = Color(0xFF222222);
  static const Color textSecondary = Color(0xFF757575);
  static const Color dividerColor  = Color(0xFFE0E0E0);
  static const Color errorRed      = Color(0xFFD32F2F);

  static ThemeData get lightTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryGreen,
        primary: primaryGreen,
        secondary: accentOrange,
        surface: backgroundLight,
        error: errorRed,
      ),
      useMaterial3: true,
      scaffoldBackgroundColor: backgroundLight,

      // Typographie Inter (sobre, lisible, professionnel)
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.inter(color: textPrimary, fontWeight: FontWeight.w700),
        titleLarge:   GoogleFonts.inter(color: textPrimary, fontWeight: FontWeight.w600, fontSize: 20),
        titleMedium:  GoogleFonts.inter(color: textPrimary, fontWeight: FontWeight.w600, fontSize: 16),
        bodyLarge:    GoogleFonts.inter(color: textPrimary, fontSize: 15),
        bodyMedium:   GoogleFonts.inter(color: textPrimary, fontSize: 13),
        bodySmall:    GoogleFonts.inter(color: textSecondary, fontSize: 12),
        labelLarge:   GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15),
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.inter(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      // Cards avec ombre légère
      cardTheme: CardThemeData(
        elevation: 2,
        color: cardWhite,
        shadowColor: Colors.black.withValues(alpha: 0.08),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),

      // Boutons principaux — vert foncé
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
          textStyle: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),

      // Boutons outline — vert
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryGreen,
          side: const BorderSide(color: primaryGreen, width: 1.5),
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),

      // Champs de saisie
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: GoogleFonts.inter(color: Colors.grey.shade400, fontSize: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: primaryGreen, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: errorRed),
        ),
      ),

      // BottomNavBar
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: primaryGreen.withValues(alpha: 0.12),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: primaryGreen);
          }
          return IconThemeData(color: Colors.grey.shade500);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return GoogleFonts.inter(color: primaryGreen, fontWeight: FontWeight.w600, fontSize: 11);
          }
          return GoogleFonts.inter(color: Colors.grey.shade500, fontSize: 11);
        }),
      ),

      // Transitions de page douces
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: FadeUpwardsPageTransitionsBuilder(),
        },
      ),

      dividerColor: dividerColor,
      dividerTheme: const DividerThemeData(space: 0, thickness: 1),
    );
  }
}
