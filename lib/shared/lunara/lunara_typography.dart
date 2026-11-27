import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'lunara_colors.dart';

/// Typography system for Lunara:
/// - Display / Serif: Cormorant Garamond (full Vietnamese support)
/// - Body / UI Sans: Be Vietnam Pro (optimized for Vietnamese diacritics)
class LunaraTypography {
  LunaraTypography._();

  static TextStyle displayLarge({
    Color color = LunaraColors.textPrimary,
    double fontSize = 36,
    FontWeight fontWeight = FontWeight.w500,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.cormorantGaramond(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height ?? 1.15,
      letterSpacing: letterSpacing ?? 0.5,
    );
  }

  static TextStyle displayMedium({
    Color color = LunaraColors.textPrimary,
    double fontSize = 28,
    FontWeight fontWeight = FontWeight.w600,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.cormorantGaramond(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height ?? 1.2,
      letterSpacing: letterSpacing ?? 0.2,
    );
  }

  static TextStyle displaySmall({
    Color color = LunaraColors.textPrimary,
    double fontSize = 22,
    FontWeight fontWeight = FontWeight.w600,
    double? height,
  }) {
    return GoogleFonts.cormorantGaramond(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height ?? 1.25,
    );
  }

  static TextStyle serifItalic({
    Color color = LunaraColors.accentGold,
    double fontSize = 14,
  }) {
    return GoogleFonts.cormorantGaramond(
      color: color,
      fontSize: fontSize,
      fontStyle: FontStyle.italic,
      fontWeight: FontWeight.w500,
      height: 1.4,
    );
  }

  static TextStyle title({
    Color color = LunaraColors.textPrimary,
    double fontSize = 18,
    FontWeight fontWeight = FontWeight.w600,
  }) {
    return GoogleFonts.beVietnamPro(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: 1.35,
    );
  }

  static TextStyle body({
    Color color = LunaraColors.textSecondary,
    double fontSize = 14.5,
    FontWeight fontWeight = FontWeight.w400,
    double? height,
  }) {
    return GoogleFonts.beVietnamPro(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height ?? 1.55,
    );
  }

  static TextStyle label({
    Color color = LunaraColors.textPrimary,
    double fontSize = 13.5,
    FontWeight fontWeight = FontWeight.w500,
    double? letterSpacing,
  }) {
    return GoogleFonts.beVietnamPro(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: 1.3,
    );
  }

  static TextStyle caption({
    Color color = LunaraColors.textTertiary,
    double fontSize = 12,
    FontWeight fontWeight = FontWeight.w400,
    double? letterSpacing,
  }) {
    return GoogleFonts.beVietnamPro(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: 1.35,
    );
  }
}
