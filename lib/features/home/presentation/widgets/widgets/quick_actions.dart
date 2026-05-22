import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_radius.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/router/routes.dart';
import '../../../../../core/widgets/section_header.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'Vitendo vya Haraka',
          padding: EdgeInsets.zero,
        ),
        SizedBox(height: AppSpacing.md.h),
        Row(
          children: [
            Expanded(
              child: _QuickActionCard(
                icon: Icons.camera_alt_rounded,
                label: 'Changanua\nMlo',
                color: AppColors.secondary,
                onTap: () => context.push(Routes.plateAnalysis),
              ),
            ),
            SizedBox(width: AppSpacing.md.w),
            Expanded(
              child: _QuickActionCard(
                icon: Icons.chat_bubble_outline_rounded,
                label: 'Muulize\nMsaidizi',
                color: AppColors.primary,
                onTap: () => context.push(Routes.chat),
              ),
            ),
            SizedBox(width: AppSpacing.md.w),
            Expanded(
              child: _QuickActionCard(
                icon: Icons.favorite_rounded,
                label: 'Afya\nBora',
                color: AppColors.accent,
                onTap: () {},
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: AppRadius.mdAll,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.mdAll,
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: AppSpacing.lg.h,
            horizontal: AppSpacing.sm.w,
          ),
          decoration: BoxDecoration(
            borderRadius: AppRadius.mdAll,
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(AppSpacing.md.w),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 24.sp),
              ),
              SizedBox(height: AppSpacing.sm.h),
              Text(
                label,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1.25,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
