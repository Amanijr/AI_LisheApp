import 'package:flutter/material.dart';

/// Border radius tokens — rounded modern wellness surfaces.
class AppRadius {
  AppRadius._();

  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 28;
  static const double pill = 999;

  static BorderRadius get xsAll => BorderRadius.circular(xs);
  static BorderRadius get smAll => BorderRadius.circular(sm);
  static BorderRadius get mdAll => BorderRadius.circular(md);
  static BorderRadius get lgAll => BorderRadius.circular(lg);
  static BorderRadius get xlAll => BorderRadius.circular(xl);
  static BorderRadius get pillAll => BorderRadius.circular(pill);

  static BorderRadius topSheet = const BorderRadius.vertical(
    top: Radius.circular(xl),
  );

  static BorderRadius bottomNav = const BorderRadius.vertical(
    top: Radius.circular(lg),
  );

  // Legacy aliases (AppDimensions compatibility)
  static const double radiusSmall = xs;
  static const double radiusMedium = sm;
  static const double radiusLarge = md;
  static const double radiusExtraLarge = xl;
  static const double radiusCircle = pill;
}
