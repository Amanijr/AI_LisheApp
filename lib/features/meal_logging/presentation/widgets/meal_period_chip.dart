import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_animations.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../domain/entities/meal_entry.dart';

class MealPeriodChipData {
  final MealPeriod period;
  final String label;
  final IconData icon;

  const MealPeriodChipData({
    required this.period,
    required this.label,
    required this.icon,
  });
}

/// Meal period selector chip (breakfast, lunch, etc.).
class MealPeriodChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const MealPeriodChip({
    super.key,
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  static List<MealPeriodChipData> get all => const [
        MealPeriodChipData(
          period: MealPeriod.breakfast,
          label: 'Asubuhi',
          icon: Icons.wb_sunny_rounded,
        ),
        MealPeriodChipData(
          period: MealPeriod.lunch,
          label: 'Mchana',
          icon: Icons.wb_sunny_outlined,
        ),
        MealPeriodChipData(
          period: MealPeriod.dinner,
          label: 'Jioni',
          icon: Icons.nights_stay_rounded,
        ),
        MealPeriodChipData(
          period: MealPeriod.snack,
          label: 'Kitafunio',
          icon: Icons.cookie_rounded,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.primaryContainer : AppColors.surface,
      borderRadius: AppRadius.pillAll,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.pillAll,
        child: AnimatedContainer(
          duration: AppAnimations.fast,
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg.w,
            vertical: AppSpacing.sm.h,
          ),
          decoration: BoxDecoration(
            borderRadius: AppRadius.pillAll,
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.border,
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 18.sp,
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
              ),
              SizedBox(width: AppSpacing.xs.w),
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: isSelected
                          ? AppColors.onPrimaryContainer
                          : AppColors.textSecondary,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w500,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
