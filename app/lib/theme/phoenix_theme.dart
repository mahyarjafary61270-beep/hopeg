import 'package:flutter/material.dart';

/// Fiery Phoenix — Glassmorphic Gaming Design System
/// Created for Phoenix VPN by Mahyar.
class PhoenixColors {
  PhoenixColors._();

  // Deep obsidian background layers
  static const Color background = Color(0xFF07060A);
  static const Color surface = Color(0xFF110D10);
  static const Color surfaceGlass = Color(0x66181214);
  static const Color surfaceGlassLight = Color(0x28FF7A2F);

  // Fiery Phoenix neon accents
  static const Color fireOrange = Color(0xFFFF6B1A);
  static const Color crimson = Color(0xFFE62E2D);
  static const Color gold = Color(0xFFFFB830);
  static const Color ember = Color(0xFFFF4500);

  // Status colors
  static const Color connected = Color(0xFF22E58B);
  static const Color connecting = Color(0xFFFFB830);
  static const Color disconnected = Color(0xFFFF6B1A);
  static const Color danger = Color(0xFFFF3B4E);

  // Typography
  static const Color textPrimary = Color(0xFFFDF6F0);
  static const Color textSecondary = Color(0xFFAFA29C);
  static const Color textMuted = Color(0xFF6E625E);

  // Borders
  static const Color borderSubtle = Color(0x26FFFFFF);
  static const Color borderGlow = Color(0x66FF6B1A);

  static const LinearGradient phoenixGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gold, fireOrange, crimson],
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF0C0708),
      Color(0xFF07060A),
      Color(0xFF12080A),
    ],
  );
}

class PhoenixTheme {
  PhoenixTheme._();

  static ThemeData build({required bool isPersian}) {
    final fontFamily = isPersian ? 'Vazirmatn' : 'Inter';

    final base = ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      scaffoldBackgroundColor: PhoenixColors.background,
      fontFamily: fontFamily,
      colorScheme: const ColorScheme.dark(
        primary: PhoenixColors.fireOrange,
        secondary: PhoenixColors.gold,
        tertiary: PhoenixColors.crimson,
        surface: PhoenixColors.surface,
        error: PhoenixColors.danger,
        onPrimary: Color(0xFF0E0806),
        onSurface: PhoenixColors.textPrimary,
      ),
    );

    return base.copyWith(
      textTheme: base.textTheme.apply(
        bodyColor: PhoenixColors.textPrimary,
        displayColor: PhoenixColors.textPrimary,
      ),
      cardTheme: CardThemeData(
        color: PhoenixColors.surfaceGlass,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: PhoenixColors.borderSubtle, width: 1),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      dividerTheme: const DividerThemeData(
        color: PhoenixColors.borderSubtle,
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: const Color(0xE6181214),
        contentTextStyle: const TextStyle(color: PhoenixColors.textPrimary),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: PhoenixColors.borderGlow, width: 1),
        ),
      ),
    );
  }
}
