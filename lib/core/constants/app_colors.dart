import 'package:flutter/material.dart';

/// Central color tokens for the Lishe wellness design system.
class AppColors {
  AppColors._();

  // ── Brand palette ──────────────────────────────────────────────────────────
  static const Color primary = Color(0xFF4CAF50);
  static const Color primaryLight = Color(0xFF81C784);
  static const Color primaryDark = Color(0xFF388E3C);
  static const Color primaryContainer = Color(0xFFE8F5E9);
  static const Color onPrimaryContainer = Color(0xFF1B5E20);

  static const Color secondary = Color(0xFF2196F3);
  static const Color secondaryLight = Color(0xFF64B5F6);
  static const Color secondaryDark = Color(0xFF1976D2);
  static const Color secondaryContainer = Color(0xFFE3F2FD);
  static const Color onSecondaryContainer = Color(0xFF0D47A1);

  static const Color accent = Color(0xFFFFC107);
  static const Color accentLight = Color(0xFFFFD54F);
  static const Color accentDark = Color(0xFFFFA000);
  static const Color accentContainer = Color(0xFFFFF8E1);
  static const Color onAccentContainer = Color(0xFF6D4C00);

  // ── Semantic ───────────────────────────────────────────────────────────────
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFE53935);
  static const Color info = Color(0xFF2196F3);

  // ── Surfaces (light) ───────────────────────────────────────────────────────
  static const Color background = Color(0xFFF7F9F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF0F4F2);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color surfaceTint = Color(0xFFE8F5E9);

  // ── Surfaces (dark) ────────────────────────────────────────────────────────
  static const Color backgroundDark = Color(0xFF121816);
  static const Color surfaceDark = Color(0xFF1C2420);
  static const Color surfaceVariantDark = Color(0xFF263029);
  static const Color cardBackgroundDark = Color(0xFF232B27);

  // ── Text ─────────────────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF1A1F1C);
  static const Color textSecondary = Color(0xFF5F6B65);
  static const Color textTertiary = Color(0xFF8A9690);
  static const Color textDisabled = Color(0xFFB0BAB5);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textPrimaryDark = Color(0xFFE8EDEA);
  static const Color textSecondaryDark = Color(0xFFA8B4AE);

  // ── Borders & dividers ───────────────────────────────────────────────────────
  static const Color border = Color(0xFFE2E8E5);
  static const Color borderFocused = Color(0xFF4CAF50);
  static const Color divider = Color(0xFFEEF2F0);
  static const Color borderDark = Color(0xFF2E3833);

  // ── Food category (nutrition charts) ───────────────────────────────────────
  static const Color carbohydrates = Color(0xFFFFB74D);
  static const Color protein = Color(0xFFEF5350);
  static const Color vegetables = Color(0xFF66BB6A);
  static const Color fruits = Color(0xFFAB47BC);
  static const Color dairy = Color(0xFF42A5F5);
  static const Color fats = Color(0xFFFFA726);

  // ── Gradients (subtle wellness) ────────────────────────────────────────────
  static const List<Color> primaryGradient = [
    Color(0xFF66BB6A),
    Color(0xFF4CAF50),
  ];

  static const List<Color> secondaryGradient = [
    Color(0xFF42A5F5),
    Color(0xFF2196F3),
  ];

  static const List<Color> accentGradient = [
    Color(0xFFFFD54F),
    Color(0xFFFFC107),
  ];

  static const List<Color> heroGradient = [
    Color(0xFFE8F5E9),
    Color(0xFFF7F9F8),
  ];

  static const List<Color> heroGradientDark = [
    Color(0xFF1E2A22),
    Color(0xFF121816),
  ];

  // ── Shadows ──────────────────────────────────────────────────────────────────
  static Color shadowColor([double opacity = 0.06]) =>
      const Color(0xFF1A2E24).withValues(alpha: opacity);

  static List<BoxShadow> softShadow({double elevation = 1}) => [
        BoxShadow(
          color: shadowColor(0.04 + (elevation * 0.02)),
          blurRadius: 8 + (elevation * 4),
          offset: Offset(0, 2 + elevation),
        ),
      ];

  static List<BoxShadow> cardShadowList = softShadow(elevation: 1);

  static BoxShadow cardShadow = cardShadowList.first;

  static BoxShadow buttonShadow = BoxShadow(
    color: primary.withValues(alpha: 0.22),
    blurRadius: 12,
    offset: const Offset(0, 4),
  );

  /// Resolves a token for the current [Brightness].
  static Color adaptiveSurface(Brightness brightness) =>
      brightness == Brightness.dark ? surfaceDark : surface;

  static Color adaptiveBackground(Brightness brightness) =>
      brightness == Brightness.dark ? backgroundDark : background;

  static Color adaptiveTextPrimary(Brightness brightness) =>
      brightness == Brightness.dark ? textPrimaryDark : textPrimary;
}
