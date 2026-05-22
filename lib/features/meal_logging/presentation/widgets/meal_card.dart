import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/meal_entry.dart';
import 'meal_period_chip.dart';

class MealCard extends StatelessWidget {
  final MealEntry meal;

  const MealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    final displayName = meal.foodNameSw?.trim();
    if (displayName == null || displayName.isEmpty) {
      return AppCard(
        margin: EdgeInsets.only(bottom: AppSpacing.md.h),
        elevation: 0,
        padding: EdgeInsets.all(AppSpacing.lg.w),
        child: Text(
          'Chakula hakipatikani',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      );
    }

    final calories = meal.kcal ?? 0;
    final periodData =
        MealPeriodChip.all.firstWhere((d) => d.period == meal.mealPeriod);

    return AppCard(
      margin: EdgeInsets.only(bottom: AppSpacing.md.h),
      elevation: 0,
      padding: EdgeInsets.all(AppSpacing.lg.w),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(AppSpacing.md.w),
            decoration: BoxDecoration(
              color: _periodTint(meal.mealPeriod),
              borderRadius: AppRadius.smAll,
            ),
            child: Icon(
              periodData.icon,
              color: _periodAccent(meal.mealPeriod),
              size: 22.sp,
            ),
          ),
          SizedBox(width: AppSpacing.md.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  displayName,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                SizedBox(height: AppSpacing.xs.h),
                Text(
                  '${meal.quantity.toStringAsFixed(0)} ${meal.unit} · ${calories.toStringAsFixed(0)} kcal',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ],
            ),
          ),
          Text(
            _formatTime(meal.loggedAt),
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.textTertiary,
                ),
          ),
        ],
      ),
    );
  }

  Color _periodTint(MealPeriod period) {
    return _periodAccent(period).withValues(alpha: 0.12);
  }

  Color _periodAccent(MealPeriod period) {
    switch (period) {
      case MealPeriod.breakfast:
        return AppColors.accent;
      case MealPeriod.lunch:
        return AppColors.primary;
      case MealPeriod.dinner:
        return AppColors.secondary;
      case MealPeriod.snack:
        return AppColors.protein;
    }
  }

  String _formatTime(DateTime time) {
    return '${time.hour}:${time.minute.toString().padLeft(2, '0')}';
  }
}
