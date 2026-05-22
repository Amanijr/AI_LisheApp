import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import 'meal_planner_status_chip.dart';

/// Meal row for the daily planner list.
class MealPlannerMealTile extends StatelessWidget {
  final String name;
  final String calories;
  final List<String> images;
  final bool isLogged;
  final bool hasPlanned;
  final VoidCallback? onToggle;
  final VoidCallback? onAdd;
  final VoidCallback? onLog;

  const MealPlannerMealTile({
    super.key,
    required this.name,
    required this.calories,
    this.images = const [],
    this.isLogged = false,
    this.hasPlanned = false,
    this.onToggle,
    this.onAdd,
    this.onLog,
  });

  factory MealPlannerMealTile.fromMap(
    Map<String, dynamic> meal, {
    VoidCallback? onToggle,
  }) {
    return MealPlannerMealTile(
      name: meal['name']?.toString() ?? 'Unknown Meal',
      calories: meal['calories']?.toString() ?? '0',
      images: (meal['images'] as List?)?.cast<String>() ?? [],
      isLogged: meal['isLogged'] == true,
      hasPlanned: meal['hasPlanned'] == true,
      onToggle: onToggle,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md.w,
        vertical: AppSpacing.xs.h,
      ),
      child: AppCard(
        elevation: 0,
        onTap: onToggle,
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.lg.w,
          vertical: AppSpacing.lg.h,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: AppSpacing.sm.w,
                    runSpacing: AppSpacing.xs.h,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      if (isLogged)
                        const MealPlannerStatusChip(
                          status: MealPlannerStatus.logged,
                        ),
                      if (hasPlanned && !isLogged)
                        const MealPlannerStatusChip(
                          status: MealPlannerStatus.planned,
                        ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.sm.h),
                  Row(
                    children: [
                      Icon(
                        Icons.local_fire_department_rounded,
                        color: AppColors.carbohydrates,
                        size: 18.sp,
                      ),
                      SizedBox(width: AppSpacing.xs.w),
                      Text(
                        calories,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (images.isNotEmpty) ...[
              Row(
                children: images.take(3).map((img) {
                  return Container(
                    margin: EdgeInsets.only(left: AppSpacing.xs.w),
                    width: 36.w,
                    height: 36.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.border),
                      image: DecorationImage(
                        image: NetworkImage(img),
                        fit: BoxFit.cover,
                        onError: (_, __) {},
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(width: AppSpacing.md.w),
            ],
            _ActionButton(
              isLogged: isLogged,
              onToggle: onToggle,
              onAdd: onAdd,
              onLog: onLog,
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final bool isLogged;
  final VoidCallback? onToggle;
  final VoidCallback? onAdd;
  final VoidCallback? onLog;

  const _ActionButton({
    required this.isLogged,
    this.onToggle,
    this.onAdd,
    this.onLog,
  });

  @override
  Widget build(BuildContext context) {
    VoidCallback? action;
    if (!isLogged && onLog != null) {
      action = onLog;
    } else if (onToggle != null) {
      action = onToggle;
    } else {
      action = onAdd;
    }

    return Material(
      color: isLogged
          ? AppColors.success.withValues(alpha: 0.12)
          : AppColors.primaryContainer,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: action,
        child: SizedBox(
          width: 40.w,
          height: 40.w,
          child: Icon(
            isLogged ? Icons.check_rounded : Icons.add_rounded,
            color: isLogged ? AppColors.success : AppColors.primary,
            size: 22.sp,
          ),
        ),
      ),
    );
  }
}
