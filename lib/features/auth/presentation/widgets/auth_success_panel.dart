import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';

/// Success state panel for forgot-password and similar flows.
class AuthSuccessPanel extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String buttonLabel;
  final VoidCallback onButtonPressed;

  const AuthSuccessPanel({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.buttonLabel,
    required this.onButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    return AppCard(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.xxl.w,
        vertical: AppSpacing.xxxl.h,
      ),
      child: Column(
        children: [
          Container(
            width: 96.w,
            height: 96.w,
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 48.sp, color: AppColors.success),
          ),
          SizedBox(height: AppSpacing.xxl.h),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTypography.sectionTitle(brightness),
          ),
          SizedBox(height: AppSpacing.md.h),
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppTypography.sectionSubtitle(brightness),
          ),
          SizedBox(height: AppSpacing.xxxl.h),
          AppButton(
            text: buttonLabel,
            onPressed: onButtonPressed,
          ),
        ],
      ),
    );
  }
}
