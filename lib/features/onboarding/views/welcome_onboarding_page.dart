import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/theme/lishe_theme_extension.dart';
import '../../../core/widgets/animated_page_wrapper.dart';
import '../../../core/widgets/app_button.dart';

class WelcomeOnboardingPage extends StatelessWidget {
  const WelcomeOnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ext = context.lisheTheme;
    final brightness = Theme.of(context).brightness;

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
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal.w,
                  vertical: AppSpacing.screenVertical.h,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Spacer(flex: 1),
                    Text(
                      'Welcome to Lishe!',
                      textAlign: TextAlign.center,
                      style: AppTypography.sectionTitle(brightness).copyWith(
                        fontSize: 28.sp,
                        color: AppColors.primary,
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 200.ms)
                        .slideY(begin: 0.15, end: 0, curve: Curves.easeOutCubic),
                    SizedBox(height: AppSpacing.lg.h),
                    Text(
                      "Let's personalize your healthy journey",
                      textAlign: TextAlign.center,
                      style: AppTypography.sectionSubtitle(brightness)
                          .copyWith(fontSize: 16.sp),
                    )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 350.ms)
                        .slideY(begin: 0.1, end: 0),
                    const Spacer(flex: 1),
                    Center(
                      child: Container(
                        padding: EdgeInsets.all(AppSpacing.xxl.w),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          shape: BoxShape.circle,
                          boxShadow: AppColors.softShadow(elevation: 1),
                        ),
                        child: Image.asset(
                          'assets/images/logo.png',
                          height: 160.h,
                          errorBuilder: (_, __, ___) => Icon(
                            Icons.eco_rounded,
                            size: 80.sp,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 700.ms, delay: 450.ms)
                        .scale(
                          begin: const Offset(0.92, 0.92),
                          end: const Offset(1, 1),
                          curve: Curves.easeOutCubic,
                        ),
                    const Spacer(flex: 2),
                    _FeatureRow(
                      icon: Icons.restaurant_menu_rounded,
                      text: 'Personalized meal plans',
                      delayMs: 550,
                    ),
                    SizedBox(height: AppSpacing.lg.h),
                    _FeatureRow(
                      icon: Icons.monitor_heart_outlined,
                      text: 'Track your progress',
                      delayMs: 650,
                    ),
                    SizedBox(height: AppSpacing.lg.h),
                    _FeatureRow(
                      icon: Icons.health_and_safety_outlined,
                      text: 'Expert nutrition advice',
                      delayMs: 750,
                    ),
                    const Spacer(flex: 2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _PageDot(active: true),
                        _PageDot(active: false),
                        _PageDot(active: false),
                      ],
                    ).animate().fadeIn(delay: 800.ms),
                    SizedBox(height: AppSpacing.xl.h),
                    AppButton(
                      text: 'Get Started',
                      icon: Icons.arrow_forward_rounded,
                      onPressed: () {
                        HapticFeedback.mediumImpact();
                        context.pushNamed('goalSelection');
                      },
                    ).animate().fadeIn(delay: 850.ms).slideY(begin: 0.1, end: 0),
                    SizedBox(height: AppSpacing.md.h),
                    Center(
                      child: TextButton(
                        onPressed: () => context.go('/home'),
                        child: Text(
                          'Skip for now',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ),
                    ).animate().fadeIn(delay: 950.ms),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final int delayMs;

  const _FeatureRow({
    required this.icon,
    required this.text,
    required this.delayMs,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(AppSpacing.md.w),
          decoration: BoxDecoration(
            color: AppColors.primaryContainer,
            borderRadius: AppRadius.smAll,
          ),
          child: Icon(icon, color: AppColors.primary, size: 24.sp),
        ),
        SizedBox(width: AppSpacing.lg.w),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
      ],
    )
        .animate()
        .fadeIn(duration: 500.ms, delay: delayMs.ms)
        .slideX(begin: 0.08, end: 0, curve: Curves.easeOutCubic);
  }
}

class _PageDot extends StatelessWidget {
  final bool active;
  const _PageDot({required this.active});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppSpacing.xs.w),
      height: 8,
      width: active ? 24 : 8,
      decoration: BoxDecoration(
        color: active ? AppColors.primary : AppColors.border,
        borderRadius: AppRadius.pillAll,
      ),
    );
  }
}
