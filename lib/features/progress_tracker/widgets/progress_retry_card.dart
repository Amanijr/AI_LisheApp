import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';

class ProgressRetryCard extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ProgressRetryCard({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      elevation: 0,
      color: AppColors.error.withValues(alpha: 0.08),
      padding: EdgeInsets.all(AppSpacing.xl.w),
      child: Column(
        children: [
          Icon(
            Icons.error_outline_rounded,
            color: AppColors.error,
            size: 40.sp,
          ),
          SizedBox(height: AppSpacing.md.h),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.error,
                ),
          ),
          SizedBox(height: AppSpacing.lg.h),
          AppButton(
            text: 'Jaribu tena',
            onPressed: onRetry,
            width: 160.w,
          ),
        ],
      ),
    );
  }
}
