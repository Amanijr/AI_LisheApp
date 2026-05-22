import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';

enum MealPlannerStatus { logged, planned }

/// Small badge for logged vs planned meals.
class MealPlannerStatusChip extends StatelessWidget {
  final MealPlannerStatus status;

  const MealPlannerStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final isLogged = status == MealPlannerStatus.logged;
    final color = isLogged ? AppColors.success : AppColors.secondary;
    final label = isLogged ? 'Logged' : 'Planned';

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.sm.w,
        vertical: AppSpacing.xs.h,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: AppRadius.pillAll,
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
