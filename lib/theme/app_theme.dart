import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Central place for all colors, text styles and spacing constants.
/// Edit the colors below to re-skin the whole app in one place.
class AppColors {
  static const Color background = Color(0xFF060B14);
  static const Color surface = Color(0xFF0E1622);
  static const Color surfaceLight = Color(0xFF16212F);
  static const Color primary = Color(0xFF22E5FF); // hologram cyan
  static const Color secondary = Color(0xFF6C63FF); // violet-blue accent
  static const Color wine = Color(0xFF8C2F45); // pulled from the character's shirt
  static const Color textPrimary = Color(0xFFEAF3FA);
  static const Color textSecondary = Color(0xFF87A0B5);
  static const Color danger = Color(0xFFFF5C7A);
  static const Color border = Color(0xFF1C2A3A);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF060B14), Color(0xFF0A1930), Color(0xFF060B14)],
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [primary, secondary],
  );

  static const LinearGradient wineGradient = LinearGradient(
    colors: [wine, secondary],
  );
}

class AppText {
  static TextStyle get display => GoogleFonts.spaceGrotesk(
        fontSize: 56,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        height: 1.05,
      );

  static TextStyle get h1 => GoogleFonts.spaceGrotesk(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      );

  static TextStyle get h2 => GoogleFonts.spaceGrotesk(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      );

  static TextStyle get body => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.6,
      );

  static TextStyle get mono => GoogleFonts.jetBrainsMono(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: AppColors.primary,
      );

  static TextStyle get label => GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.textSecondary,
        letterSpacing: 1.4,
      );
}

class AppBreakpoints {
  static const double mobile = 700;
  static const double tablet = 1000;
  static bool isMobile(double w) => w < mobile;
  static bool isTablet(double w) => w >= mobile && w < tablet;
  static bool isDesktop(double w) => w >= tablet;
}

class AppSpacing {
  static double pageHPadding(double width) {
    if (AppBreakpoints.isMobile(width)) return 20;
    if (AppBreakpoints.isTablet(width)) return 48;
    return (width - 1100).clamp(0, 400) / 2 + 48;
  }
}
