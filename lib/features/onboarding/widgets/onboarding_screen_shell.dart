import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/lishe_theme_extension.dart';
import '../../../core/widgets/animated_page_wrapper.dart';

/// Shared onboarding layout with wellness gradient and scroll body.
class OnboardingScreenShell extends StatelessWidget {
  final Widget body;
  final Widget? header;
  final Widget? footer;
  final bool useGradient;

  const OnboardingScreenShell({
    super.key,
    required this.body,
    this.header,
    this.footer,
    this.useGradient = true,
  });

  @override
  Widget build(BuildContext context) {
    final ext = context.lisheTheme;

    return Scaffold(
      backgroundColor: AppColors.adaptiveBackground(Theme.of(context).brightness),
      body: AnimatedPageWrapper(
        child: Column(
          children: [
            if (useGradient)
              SizedBox(
                height: 120.h,
                width: double.infinity,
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
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal.w,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (header != null) ...[
                      SizedBox(height: AppSpacing.lg.h),
                      header!,
                      SizedBox(height: AppSpacing.xxl.h),
                    ],
                    body,
                    SizedBox(height: AppSpacing.xxl.h),
                  ],
                ),
              ),
            ),
            if (footer != null) footer!,
          ],
        ),
      ),
    );
  }
}
