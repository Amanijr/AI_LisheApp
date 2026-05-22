import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_typography.dart';

/// Labeled form block (emoji + label + field) for numeric / text steps.
class OnboardingFormSection extends StatelessWidget {
  final String emoji;
  final String label;
  final Widget child;

  const OnboardingFormSection({
    super.key,
    required this.emoji,
    required this.label,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(emoji, style: TextStyle(fontSize: 20.sp)),
            SizedBox(width: AppSpacing.sm.w),
            Text(
              label,
              style: AppTypography.sectionTitle(brightness).copyWith(
                fontSize: 16.sp,
              ),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.sm.h),
        child,
      ],
    );
  }
}
