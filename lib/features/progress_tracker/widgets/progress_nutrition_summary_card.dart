import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import '../models/progress_models.dart';
import 'progress_nutrient_tile.dart';
import 'progress_status_chip.dart';

class ProgressNutritionSummaryCard extends StatelessWidget {
  final NutritionData data;

  const ProgressNutritionSummaryCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final calorieProgress = data.recommendedCalories > 0
        ? (data.weeklyCalories / data.recommendedCalories).clamp(0.0, 1.0)
        : 0.0;
    final percentLabel = (calorieProgress * 100).toInt();

    return AppCard(
      elevation: 0,
      padding: EdgeInsets.all(AppSpacing.xl.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.restaurant_menu_rounded,
                color: AppColors.primary,
                size: 22.sp,
              ),
              SizedBox(width: AppSpacing.sm.w),
              Expanded(
                child: Text(
                  'Muhtasari wa Lishe — Wiki',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              const ProgressStatusChip(label: 'Wiki Hii'),
            ],
          ),
          SizedBox(height: AppSpacing.lg.h),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          data.weeklyCalories.toString(),
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        SizedBox(width: AppSpacing.xs.w),
                        Padding(
                          padding: EdgeInsets.only(bottom: 4.h),
                          child: Text(
                            'kcal/wiki',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.sm.h),
                    Row(
                      children: [
                        Icon(
                          Icons.flag_rounded,
                          size: 14.sp,
                          color: AppColors.textSecondary,
                        ),
                        SizedBox(width: AppSpacing.xs.w),
                        Text(
                          'Lengo: ${data.recommendedCalories} kcal/wiki',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 64.w,
                height: 64.w,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: calorieProgress,
                      strokeWidth: 6,
                      backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(AppColors.primary),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$percentLabel%',
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: AppColors.primary,
                              ),
                        ),
                        Text(
                          'lengo',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.textTertiary,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.lg.h),
          Divider(color: AppColors.border.withValues(alpha: 0.6)),
          SizedBox(height: AppSpacing.lg.h),
          Text(
            'Mgawanyo wa Virutubisho',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          SizedBox(height: AppSpacing.md.h),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ProgressNutrientTile(
                  emoji: '🍞',
                  name: 'Wanga',
                  amount: '${data.carbs.toStringAsFixed(0)}g',
                  status: '✅ Vizuri',
                  statusColor: AppColors.success,
                  percentage: 0.83,
                  backgroundColor: AppColors.accentContainer,
                ),
                SizedBox(width: AppSpacing.sm.w),
                ProgressNutrientTile(
                  emoji: '🍳',
                  name: 'Protini',
                  amount: '${data.protein.toStringAsFixed(0)}g',
                  status: '⚠️ Chini kidogo',
                  statusColor: AppColors.warning,
                  percentage: 0.62,
                  backgroundColor: AppColors.secondary.withValues(alpha: 0.08),
                ),
                SizedBox(width: AppSpacing.sm.w),
                ProgressNutrientTile(
                  emoji: '🥑',
                  name: 'Mafuta',
                  amount: '${data.fats.toStringAsFixed(0)}g',
                  status: '✅ Sawasawa',
                  statusColor: AppColors.success,
                  percentage: 0.78,
                  backgroundColor: AppColors.primaryContainer,
                ),
                SizedBox(width: AppSpacing.sm.w),
                ProgressNutrientTile(
                  emoji: '💧',
                  name: 'Maji',
                  amount: '${data.water}L',
                  status: '🚱 Ongeza maji',
                  statusColor: AppColors.error,
                  percentage: 0.48,
                  backgroundColor: AppColors.secondary.withValues(alpha: 0.08),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
