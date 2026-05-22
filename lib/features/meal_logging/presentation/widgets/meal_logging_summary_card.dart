import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../home/presentation/widgets/nutrition_macro_ring.dart';
import '../providers/meal_provider.dart';

/// Today's nutrition summary for the logging screen header.
class MealLoggingSummaryCard extends ConsumerWidget {
  const MealLoggingSummaryCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nutritionAsync = ref.watch(dailyNutritionProvider);

    return AppCard(
      elevation: 0,
      padding: EdgeInsets.all(AppSpacing.xl.w),
      child: Column(
        children: [
          Text(
            'Muhtasari wa Leo',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          SizedBox(height: AppSpacing.lg.h),
          nutritionAsync.when(
            loading: () => const LoadingIndicator(size: 32),
            error: (err, _) => Text('Error: $err'),
            data: (summary) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  NutritionMacroRing(
                    label: 'Kalori',
                    current: summary['calories'] ?? 0,
                    target: 2000,
                    unit: 'kcal',
                    color: AppColors.carbohydrates,
                  ),
                  NutritionMacroRing(
                    label: 'Protini',
                    current: summary['protein'] ?? 0,
                    target: 50,
                    unit: 'g',
                    color: AppColors.protein,
                  ),
                  NutritionMacroRing(
                    label: 'Wanga',
                    current: summary['carbs'] ?? 0,
                    target: 250,
                    unit: 'g',
                    color: AppColors.vegetables,
                  ),
                  NutritionMacroRing(
                    label: 'Mafuta',
                    current: summary['fat'] ?? 0,
                    target: 65,
                    unit: 'g',
                    color: AppColors.fats,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
