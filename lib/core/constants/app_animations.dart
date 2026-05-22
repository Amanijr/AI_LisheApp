import 'package:flutter/animation.dart';

/// Animation timing and curves — subtle premium motion.
class AppAnimations {
  AppAnimations._();

  // Durations
  static const Duration instant = Duration(milliseconds: 100);
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 450);
  static const Duration page = Duration(milliseconds: 350);
  static const Duration stagger = Duration(milliseconds: 50);

  // Curves
  static const Curve standard = Curves.easeInOutCubic;
  static const Curve enter = Curves.easeOutCubic;
  static const Curve exit = Curves.easeInCubic;
  static const Curve emphasized = Curves.easeOutQuart;
  static const Curve bounce = Curves.elasticOut;

  // Stagger helpers
  static Duration staggerDelay(int index) =>
      Duration(milliseconds: stagger.inMilliseconds * index);
}
