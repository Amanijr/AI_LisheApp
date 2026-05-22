import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_typography.dart';

/// Branded hero block for auth flows.
class AuthBrandHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final double iconSize;
  final double ringSize;

  const AuthBrandHeader({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.iconSize = 40,
    this.ringSize = 88,
  });

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    return Column(
      children: [
        Container(
          width: ringSize.w,
          height: ringSize.w,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primaryContainer,
                AppColors.primary.withValues(alpha: 0.12),
              ],
            ),
            shape: BoxShape.circle,
            boxShadow: AppColors.softShadow(elevation: 0.5),
          ),
          child: Icon(
            icon,
            size: iconSize.sp,
            color: AppColors.primary,
          ),
        ),
        SizedBox(height: AppSpacing.lg.h),
        Text(
          title,
          style: AppTypography.sectionTitle(brightness).copyWith(
            fontSize: 28.sp,
            color: AppColors.primary,
          ),
        ),
        SizedBox(height: AppSpacing.sm.h),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: AppTypography.sectionSubtitle(brightness).copyWith(
            fontSize: 15.sp,
          ),
        ),
      ],
    );
  }
}
