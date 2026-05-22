import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_elevation.dart';
import '../constants/app_radius.dart';
import '../constants/app_spacing.dart';
import '../constants/app_typography.dart';
import 'lishe_theme_extension.dart';

/// Shared component style builders — inject into existing screens gradually.
class ComponentStyles {
  ComponentStyles._();

  // ── Input ──────────────────────────────────────────────────────────────────

  static InputDecoration inputDecoration({
    required BuildContext context,
    String? label,
    String? hint,
    Widget? prefixIcon,
    Widget? suffixIcon,
    String? errorText,
    bool enabled = true,
  }) {
    final ext = context.lisheTheme;
    final scheme = Theme.of(context).colorScheme;
    final radius = ext.inputRadius;

    return InputDecoration(
      labelText: label,
      hintText: hint,
      errorText: errorText,
      filled: true,
      fillColor: enabled
          ? scheme.surfaceContainerHighest.withValues(alpha: 0.5)
          : scheme.surfaceContainerHighest.withValues(alpha: 0.25),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md + 2,
      ),
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      labelStyle: AppTypography.textTheme(Theme.of(context).brightness)
          .bodyMedium
          ?.copyWith(color: AppColors.textSecondary),
      hintStyle: AppTypography.textTheme(Theme.of(context).brightness)
          .bodyMedium
          ?.copyWith(color: AppColors.textTertiary),
      border: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(color: AppColors.border, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(color: AppColors.borderFocused, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(color: AppColors.error, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(color: AppColors.error, width: 1.5),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(
          color: AppColors.border.withValues(alpha: 0.5),
        ),
      ),
    );
  }

  // ── Buttons ────────────────────────────────────────────────────────────────

  static ButtonStyle primaryButton({
    required BuildContext context,
    double? width,
    double height = 52,
  }) {
    final ext = context.lisheTheme;
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.textOnPrimary,
      elevation: 0,
      shadowColor: Colors.transparent,
      minimumSize: Size(width ?? double.infinity, height),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
      shape: RoundedRectangleBorder(borderRadius: ext.buttonRadius),
      textStyle: AppTypography.buttonLabel,
    ).copyWith(
      overlayColor: WidgetStateProperty.all(
        Colors.white.withValues(alpha: 0.12),
      ),
    );
  }

  static ButtonStyle secondaryButton({
    required BuildContext context,
    double? width,
    double height = 52,
  }) {
    final ext = context.lisheTheme;
    return OutlinedButton.styleFrom(
      foregroundColor: AppColors.primary,
      side: const BorderSide(color: AppColors.primary, width: 1.5),
      minimumSize: Size(width ?? double.infinity, height),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
      shape: RoundedRectangleBorder(borderRadius: ext.buttonRadius),
      textStyle: AppTypography.buttonLabel.copyWith(color: AppColors.primary),
    );
  }

  static ButtonStyle tonalButton({
    required BuildContext context,
    double? width,
    double height = 48,
  }) {
    final ext = context.lisheTheme;
    return FilledButton.styleFrom(
      backgroundColor: AppColors.primaryContainer,
      foregroundColor: AppColors.onPrimaryContainer,
      elevation: 0,
      minimumSize: Size(width ?? double.infinity, height),
      shape: RoundedRectangleBorder(borderRadius: ext.buttonRadius),
      textStyle: AppTypography.buttonLabel.copyWith(
        color: AppColors.onPrimaryContainer,
        fontSize: 15,
      ),
    );
  }

  static ButtonStyle textButton({required BuildContext context}) {
    return TextButton.styleFrom(
      foregroundColor: AppColors.primary,
      textStyle: AppTypography.buttonLabel.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
    );
  }

  // ── Cards ──────────────────────────────────────────────────────────────────

  static BoxDecoration cardDecoration({
    required BuildContext context,
    Color? color,
    double elevation = AppElevation.sm,
    BorderRadius? borderRadius,
    Gradient? gradient,
    Border? border,
  }) {
    final ext = context.lisheTheme;
    final brightness = Theme.of(context).brightness;
    return BoxDecoration(
      color: gradient == null
          ? (color ?? ext.surfaceElevated)
          : null,
      gradient: gradient,
      borderRadius: borderRadius ?? ext.cardRadius,
      border: border,
      boxShadow: elevation > 0
          ? AppElevation.shadow(elevation, brightness: brightness)
          : null,
    );
  }

  static CardThemeData cardTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return CardThemeData(
      color: isDark ? AppColors.cardBackgroundDark : AppColors.cardBackground,
      elevation: 0,
      shadowColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mdAll,
        side: BorderSide(
          color: isDark ? AppColors.borderDark : AppColors.border,
          width: 0.5,
        ),
      ),
    );
  }
}
