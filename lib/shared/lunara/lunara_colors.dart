import 'package:flutter/material.dart';

/// Lunara Liquid Glass color palette — directly matching the Stitch design tokens
/// and `01_UI_UX_DESIGN_GUIDE.md`.
class LunaraColors {
  LunaraColors._();

  // Deep Cosmic Backgrounds
  static const Color bgVoid = Color(0xFF07060F);
  static const Color bgMidnight = Color(0xFF120E2B);
  static const Color bgNebula = Color(0xFF241A4F);
  static const Color bgAurora = Color(0xFF3B2A7A);
  static const Color bgDeepCard = Color(0xFF141029);
  static const Color bgFallbackSurface = Color(0xFF181430);

  // Luminous Accents
  static const Color accentGold = Color(0xFFF5D58A);
  static const Color accentGoldLight = Color(0xFFFDE68A);
  static const Color accentGoldDeep = Color(0xFFE6BF68);
  static const Color accentViolet = Color(0xFFA98BFF);
  static const Color accentRose = Color(0xFFFF9EC4);
  static const Color accentCyan = Color(0xFF7FE3F0);
  static const Color accentMint = Color(0xFF9BF0C8);

  // Zodiac Elements
  static const Color elementFire = Color(0xFFFF8A5B);
  static const Color elementEarth = Color(0xFFB9D67A);
  static const Color elementAir = Color(0xFF8FD3FF);
  static const Color elementWater = Color(0xFF9C8CFF);

  // Text Hierarchy
  static const Color textPrimary = Color(0xF5FFFFFF); // 96%
  static const Color textSecondary = Color(0xB3FFFFFF); // 70%
  static const Color textTertiary = Color(0x7AFFFFFF); // 48%
  static const Color textOnGold = Color(0xFF0E0A1E);

  // Glass Tints & Borders
  static const Color glassTintLight = Color(0x1AFFFFFF);
  static const Color glassTintViolet = Color(0x24B9A6FF);
  static const Color glassTintGold = Color(0x1FFFD98A);
  static const Color glassBorder = Color(0x29FFFFFF);
  static const Color glassBorderHighlight = Color(0x73FFFFFF);

  static Color elementColor(String element) {
    switch (element.toLowerCase()) {
      case 'lửa':
      case 'fire':
        return elementFire;
      case 'đất':
      case 'earth':
        return elementEarth;
      case 'khí':
      case 'air':
        return elementAir;
      case 'nước':
      case 'water':
      default:
        return elementWater;
    }
  }
}
