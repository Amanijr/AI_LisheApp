import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Soft elevation system — minimal shadow, premium wellness depth.
class AppElevation {
  AppElevation._();

  static const double none = 0;
  static const double xs = 1;
  static const double sm = 2;
  static const double md = 4;
  static const double lg = 8;

  static List<BoxShadow> shadow(double level, {Brightness? brightness}) {
    final isDark = brightness == Brightness.dark;
    if (level <= none) return [];

    return [
      BoxShadow(
        color: isDark
            ? Colors.black.withValues(alpha: 0.35)
            : AppColors.shadowColor(0.04 + level * 0.015),
        blurRadius: 4 + level * 3,
        offset: Offset(0, 1 + level),
        spreadRadius: isDark ? 0 : -0.5,
      ),
    ];
  }

  static BoxDecoration surfaceDecoration({
    required Color color,
    double elevation = sm,
    BorderRadius? borderRadius,
    Border? border,
    Brightness brightness = Brightness.light,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: borderRadius ?? BorderRadius.circular(16),
      border: border ??
          (elevation == none
              ? Border.all(
                  color: brightness == Brightness.dark
                      ? AppColors.borderDark
                      : AppColors.border,
                  width: 1,
                )
              : null),
      boxShadow: shadow(elevation, brightness: brightness),
    );
  }
}
