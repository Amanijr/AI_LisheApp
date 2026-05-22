import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/theme/lishe_theme_extension.dart';
import '../../../core/widgets/animated_page_wrapper.dart';
import '../../../core/widgets/loading_indicator.dart';

class OnboardingCompletePage extends ConsumerStatefulWidget {
  const OnboardingCompletePage({super.key});

  @override
  ConsumerState<OnboardingCompletePage> createState() =>
      _OnboardingCompletePageState();
}

class _OnboardingCompletePageState extends ConsumerState<OnboardingCompletePage> {
  Timer? _redirectTimer;

  @override
  void initState() {
    super.initState();
    _redirectTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) context.go('/home');
    });
  }

  @override
  void dispose() {
    _redirectTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final ext = context.lisheTheme;

    return Scaffold(
      body: AnimatedPageWrapper(
        child: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: ext.heroGradient,
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(AppSpacing.xxxl.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Lottie.asset(
                        'assets/animations/success.json',
                        width: 200.w,
                        height: 200.w,
                        repeat: false,
                      ),
                      SizedBox(height: AppSpacing.xxxl.h),
                      Text(
                        "You're all set!",
                        textAlign: TextAlign.center,
                        style: AppTypography.sectionTitle(brightness)
                            .copyWith(fontSize: 26.sp),
                      )
                          .animate()
                          .fadeIn(duration: 500.ms)
                          .slideY(begin: 0.15, end: 0),
                      SizedBox(height: AppSpacing.lg.h),
                      Text(
                        "Your healthy journey is about to begin. We've saved your preferences to customize your experience.",
                        textAlign: TextAlign.center,
                        style: AppTypography.sectionSubtitle(brightness),
                      )
                          .animate()
                          .fadeIn(duration: 500.ms, delay: 200.ms)
                          .slideY(begin: 0.1, end: 0),
                      SizedBox(height: AppSpacing.huge.h),
                      Text(
                        'Redirecting to your dashboard...',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textTertiary,
                              fontStyle: FontStyle.italic,
                            ),
                      ).animate().fadeIn(delay: 400.ms),
                      SizedBox(height: AppSpacing.xxl.h),
                      const LoadingIndicator(size: 32),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
