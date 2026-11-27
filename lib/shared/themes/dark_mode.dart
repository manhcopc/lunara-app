import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../lunara/lunara_colors.dart';

ThemeData darkMode = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  scaffoldBackgroundColor: LunaraColors.bgVoid,
  colorScheme: const ColorScheme.dark(
    primary: LunaraColors.accentGold,
    onPrimary: LunaraColors.textOnGold,
    secondary: LunaraColors.accentViolet,
    onSecondary: Colors.white,
    surface: LunaraColors.bgMidnight,
    onSurface: LunaraColors.textPrimary,
    surfaceContainerHighest: LunaraColors.bgDeepCard,
    error: LunaraColors.accentRose,
    onError: Colors.white,
    outline: LunaraColors.glassBorder,
  ),
  textTheme: GoogleFonts.beVietnamProTextTheme(ThemeData.dark().textTheme).apply(
    bodyColor: LunaraColors.textPrimary,
    displayColor: LunaraColors.textPrimary,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    foregroundColor: LunaraColors.textPrimary,
    elevation: 0,
  ),
  dividerColor: LunaraColors.glassBorder,
);
