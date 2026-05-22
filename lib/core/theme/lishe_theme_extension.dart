import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Extended theme tokens accessible via [Theme.of(context).extension].
class LisheThemeExtension extends ThemeExtension<LisheThemeExtension> {
  final List<Color> primaryGradient;
  final List<Color> heroGradient;
  final Color surfaceElevated;
  final Color surfaceMuted;
  final Color chipBackground;
  final Color navBarBackground;
  final List<BoxShadow> cardShadow;
  final List<BoxShadow> buttonShadow;
  final BorderRadius cardRadius;
  final BorderRadius buttonRadius;
  final BorderRadius inputRadius;

  const LisheThemeExtension({
    required this.primaryGradient,
    required this.heroGradient,
    required this.surfaceElevated,
    required this.surfaceMuted,
    required this.chipBackground,
    required this.navBarBackground,
    required this.cardShadow,
    required this.buttonShadow,
    required this.cardRadius,
    required this.buttonRadius,
    required this.inputRadius,
  });

  static LisheThemeExtension light = LisheThemeExtension(
    primaryGradient: AppColors.primaryGradient,
    heroGradient: AppColors.heroGradient,
    surfaceElevated: AppColors.surface,
    surfaceMuted: AppColors.surfaceVariant,
    chipBackground: AppColors.primaryContainer,
    navBarBackground: AppColors.surface,
    cardShadow: AppColors.softShadow(),
    buttonShadow: [AppColors.buttonShadow],
    cardRadius: BorderRadius.circular(16),
    buttonRadius: BorderRadius.circular(14),
    inputRadius: BorderRadius.circular(14),
  );

  static LisheThemeExtension dark = LisheThemeExtension(
    primaryGradient: const [Color(0xFF66BB6A), Color(0xFF43A047)],
    heroGradient: AppColors.heroGradientDark,
    surfaceElevated: AppColors.surfaceDark,
    surfaceMuted: AppColors.surfaceVariantDark,
    chipBackground: const Color(0xFF2A3D30),
    navBarBackground: AppColors.surfaceDark,
    cardShadow: AppColors.softShadow(elevation: 2),
    buttonShadow: [
      BoxShadow(
        color: AppColors.primary.withValues(alpha: 0.18),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
    cardRadius: BorderRadius.circular(16),
    buttonRadius: BorderRadius.circular(14),
    inputRadius: BorderRadius.circular(14),
  );

  @override
  LisheThemeExtension copyWith({
    List<Color>? primaryGradient,
    List<Color>? heroGradient,
    Color? surfaceElevated,
    Color? surfaceMuted,
    Color? chipBackground,
    Color? navBarBackground,
    List<BoxShadow>? cardShadow,
    List<BoxShadow>? buttonShadow,
    BorderRadius? cardRadius,
    BorderRadius? buttonRadius,
    BorderRadius? inputRadius,
  }) {
    return LisheThemeExtension(
      primaryGradient: primaryGradient ?? this.primaryGradient,
      heroGradient: heroGradient ?? this.heroGradient,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      surfaceMuted: surfaceMuted ?? this.surfaceMuted,
      chipBackground: chipBackground ?? this.chipBackground,
      navBarBackground: navBarBackground ?? this.navBarBackground,
      cardShadow: cardShadow ?? this.cardShadow,
      buttonShadow: buttonShadow ?? this.buttonShadow,
      cardRadius: cardRadius ?? this.cardRadius,
      buttonRadius: buttonRadius ?? this.buttonRadius,
      inputRadius: inputRadius ?? this.inputRadius,
    );
  }

  @override
  LisheThemeExtension lerp(ThemeExtension<LisheThemeExtension>? other, double t) {
    if (other is! LisheThemeExtension) return this;
    return LisheThemeExtension(
      primaryGradient: _lerpColorList(primaryGradient, other.primaryGradient, t),
      heroGradient: _lerpColorList(heroGradient, other.heroGradient, t),
      surfaceElevated:
          Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      surfaceMuted: Color.lerp(surfaceMuted, other.surfaceMuted, t)!,
      chipBackground: Color.lerp(chipBackground, other.chipBackground, t)!,
      navBarBackground:
          Color.lerp(navBarBackground, other.navBarBackground, t)!,
      cardShadow: cardShadow,
      buttonShadow: buttonShadow,
      cardRadius: cardRadius,
      buttonRadius: buttonRadius,
      inputRadius: inputRadius,
    );
  }

  static List<Color> _lerpColorList(List<Color> a, List<Color> b, double t) {
    return List.generate(a.length, (i) => Color.lerp(a[i], b[i], t)!);
  }
}

extension LisheThemeContext on BuildContext {
  LisheThemeExtension get lisheTheme =>
      Theme.of(this).extension<LisheThemeExtension>() ?? LisheThemeExtension.light;
}
