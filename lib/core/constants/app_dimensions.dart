import 'app_radius.dart';
import 'app_spacing.dart';

/// Legacy dimension constants — prefer [AppSpacing] and [AppRadius] for new code.
class AppDimensions {
  // Padding (mirrors AppSpacing for backward compatibility)
  static const double paddingExtraSmall = AppSpacing.xs;
  static const double paddingSmall = AppSpacing.sm;
  static const double paddingMedium = AppSpacing.lg;
  static const double paddingLarge = AppSpacing.xxl;
  static const double paddingExtraLarge = AppSpacing.xxxl;

  // Margin
  static const double marginSmall = 8.0;
  static const double marginMedium = 16.0;
  static const double marginLarge = 24.0;

  // Border Radius (mirrors AppRadius)
  static const double radiusSmall = AppRadius.radiusSmall;
  static const double radiusMedium = AppRadius.radiusMedium;
  static const double radiusLarge = AppRadius.radiusLarge;
  static const double radiusExtraLarge = AppRadius.radiusExtraLarge;
  static const double radiusCircle = AppRadius.radiusCircle;

  // Elevation
  static const double elevationNone = 0.0;
  static const double elevationSmall = 2.0;
  static const double elevationMedium = 4.0;
  static const double elevationLarge = 8.0;

  // Icon Sizes
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
  static const double iconExtraLarge = 48.0;

  // Button Sizes
  static const double buttonHeight = 56.0;
  static const double buttonHeightSmall = 40.0;
  static const double buttonWidthMin = 120.0;

  // Avatar Sizes
  static const double avatarSmall = 32.0;
  static const double avatarMedium = 48.0;
  static const double avatarLarge = 64.0;
  static const double avatarExtraLarge = 96.0;

  // Card Sizes
  static const double cardElevation = 2.0;

  // App Bar
  static const double appBarHeight = 56.0;

  // Bottom Navigation Bar
  static const double bottomNavBarHeight = 64.0;

  // Text Field
  static const double textFieldHeight = 56.0;
}
