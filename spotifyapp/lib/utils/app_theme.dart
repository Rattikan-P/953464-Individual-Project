// utils/app_theme.dart
// ── Theme + Breakpoint Utilities ──────────────────────────────────────────
// P'tao Concept: MediaQuery + LayoutBuilder สำหรับ Responsive Design

import 'package:flutter/material.dart';

// ── Color Palette ──────────────────────────────────────────────────────────
class SpotifyColors {
  static const background   = Color(0xFF121212);
  static const surface      = Color(0xFF1E1E1E);
  static const surfaceHigh  = Color(0xFF282828);
  static const surfaceCard  = Color(0xFF2A2A2A);
  static const primary      = Color(0xFF1DB954); // Spotify Green
  static const primaryDark  = Color(0xFF158A3E);
  static const textPrimary  = Color(0xFFFFFFFF);
  static const textSecondary= Color(0xFFB3B3B3);
  static const textMuted    = Color(0xFF6A6A6A);
  static const accent       = Color(0xFF7C4DFF); // lavender purple
  static const accentAmber  = Color(0xFFFFB347);
  static const divider      = Color(0xFF333333);
}

// ── Typography ──────────────────────────────────────────────────────────────
class SpotifyText {
  static const displayLarge = TextStyle(
    fontSize: 28, fontWeight: FontWeight.w800,
    color: SpotifyColors.textPrimary, letterSpacing: -0.5,
  );
  static const displayMedium = TextStyle(
    fontSize: 22, fontWeight: FontWeight.w700,
    color: SpotifyColors.textPrimary, letterSpacing: -0.3,
  );
  static const titleLarge = TextStyle(
    fontSize: 18, fontWeight: FontWeight.w700,
    color: SpotifyColors.textPrimary,
  );
  static const titleMedium = TextStyle(
    fontSize: 16, fontWeight: FontWeight.w600,
    color: SpotifyColors.textPrimary,
  );
  static const bodyMedium = TextStyle(
    fontSize: 14, fontWeight: FontWeight.w400,
    color: SpotifyColors.textSecondary,
  );
  static const bodySmall = TextStyle(
    fontSize: 12, fontWeight: FontWeight.w400,
    color: SpotifyColors.textMuted,
  );
  static const labelGreen = TextStyle(
    fontSize: 13, fontWeight: FontWeight.w600,
    color: SpotifyColors.primary,
  );
}

// ── Breakpoints ─────────────────────────────────────────────────────────────
// P'tao Concept: ใช้ breakpoint เพื่อแบ่ง layout ตามขนาดหน้าจอ
class Breakpoints {
  static const double mobile = 600;   // < 600  = Mobile
  static const double tablet = 900;   // < 900  = Tablet
  // >= 900 = Web/Desktop

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < mobile;

  static bool isTablet(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return w >= mobile && w < tablet;
  }

  static bool isWeb(BuildContext context) =>
      MediaQuery.of(context).size.width >= tablet;
}

// ── App Theme ────────────────────────────────────────────────────────────────
ThemeData buildSpotifyTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: SpotifyColors.background,
    colorScheme: const ColorScheme.dark(
      primary: SpotifyColors.primary,
      surface: SpotifyColors.surface,
    ),
    fontFamily: 'sans-serif',
    tabBarTheme: const TabBarThemeData(
      labelColor: SpotifyColors.textPrimary,
      unselectedLabelColor: SpotifyColors.textSecondary,
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(
          color: SpotifyColors.primary,
          width: 2.5,
        ),
      ),
      labelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
      unselectedLabelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: SpotifyColors.textPrimary),
    ),
  );
}