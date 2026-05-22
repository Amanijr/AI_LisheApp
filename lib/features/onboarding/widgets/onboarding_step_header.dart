import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_typography.dart';
import 'onboarding_steps.dart';

/// Back control, progress bar, title, and subtitle for step screens.
class OnboardingStepHeader extends StatelessWidget {
  final int step;
  final String title;
  final String subtitle;
  final VoidCallback? onBack;

  const OnboardingStepHeader({
    super.key,
    required this.step,
    required this.title,
    required this.subtitle,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    return Column(
      children: [
        Row(
          children: [
            Material(
              color: AppColors.surfaceVariant,
              shape: RoundedRectangleBorder(borderRadius: AppRadius.smAll),
              child: InkWell(
                onTap: onBack ?? () => Navigator.of(context).maybePop(),
                borderRadius: AppRadius.smAll,
                child: const Padding(
                  padding: EdgeInsets.all(10),
                  child: Icon(
                    Icons.arrow_back_rounded,
                    size: 20,
                    color: AppColors.adaptiveTextPrimary(brightness),
                  ),
                ),
              ),
            ),
            SizedBox(width: AppSpacing.lg.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    OnboardingSteps.label(step),
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                  SizedBox(height: AppSpacing.xs.h),
                  ClipRRect(
                    borderRadius: AppRadius.pillAll,
                    child: LinearProgressIndicator(
                      value: OnboardingSteps.progress(step),
                      backgroundColor: AppColors.divider,
                      color: AppColors.primary,
                      minHeight: 5,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 44.w),
          ],
        ),
        SizedBox(height: AppSpacing.xxxl.h),
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppTypography.sectionTitle(brightness).copyWith(fontSize: 22.sp),
        ),
        SizedBox(height: AppSpacing.sm.h),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: AppTypography.sectionSubtitle(brightness),
        ),
      ],
    );
  }
}
