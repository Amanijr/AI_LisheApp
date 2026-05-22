import 'package:flutter/material.dart';
import '../constants/app_animations.dart';

/// Premium page transition helpers — use with Navigator or custom routes.
class PageTransitions {
  PageTransitions._();

  static Widget fadeSlideTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child, {
    Offset beginOffset = const Offset(0, 0.04),
  }) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: AppAnimations.enter,
      reverseCurve: AppAnimations.exit,
    );
    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: Tween<Offset>(begin: beginOffset, end: Offset.zero)
            .animate(curved),
        child: child,
      ),
    );
  }

  static Route<T> fadeSlideRoute<T>({
    required Widget page,
    RouteSettings? settings,
    Offset beginOffset = const Offset(0, 0.04),
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      transitionDuration: AppAnimations.page,
      reverseTransitionDuration: AppAnimations.fast,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return fadeSlideTransition(
          context,
          animation,
          secondaryAnimation,
          child,
          beginOffset: beginOffset,
        );
      },
    );
  }

  static Route<T> fadeRoute<T>({
    required Widget page,
    RouteSettings? settings,
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      transitionDuration: AppAnimations.normal,
      reverseTransitionDuration: AppAnimations.fast,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: AppAnimations.standard,
          ),
          child: child,
        );
      },
    );
  }

  /// Material 3 page transitions theme for [MaterialApp].
  static PageTransitionsTheme get pageTransitionsTheme => PageTransitionsTheme(
        builders: {
          TargetPlatform.android: _WellnessPageTransitionsBuilder(),
          TargetPlatform.iOS: _WellnessPageTransitionsBuilder(),
          TargetPlatform.macOS: _WellnessPageTransitionsBuilder(),
          TargetPlatform.linux: _WellnessPageTransitionsBuilder(),
          TargetPlatform.windows: _WellnessPageTransitionsBuilder(),
        },
      );
}

class _WellnessPageTransitionsBuilder extends PageTransitionsBuilder {
  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (route.fullscreenDialog) {
      return PageTransitions.fadeSlideTransition(
        context,
        animation,
        secondaryAnimation,
        child,
        beginOffset: const Offset(0, 0.08),
      );
    }
    return PageTransitions.fadeSlideTransition(
      context,
      animation,
      secondaryAnimation,
      child,
    );
  }
}
