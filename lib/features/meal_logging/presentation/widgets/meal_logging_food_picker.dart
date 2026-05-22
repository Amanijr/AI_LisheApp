import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/component_styles.dart';
import '../../domain/entities/food.dart';

/// Tappable field that opens food search.
class MealLoggingFoodPicker extends StatelessWidget {
  final Food? selectedFood;
  final VoidCallback onTap;

  const MealLoggingFoodPicker({
    super.key,
    required this.selectedFood,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: AppRadius.smAll,
            child: InputDecorator(
              decoration: ComponentStyles.inputDecoration(
                context: context,
                label: 'Chakula',
                hint: 'Tafuta chakula...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
              ),
              child: Text(
                selectedFood?.nameSw ?? 'Tafuta chakula...',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: selectedFood != null
                          ? Theme.of(context).colorScheme.onSurface
                          : AppColors.textTertiary,
                    ),
              ),
            ),
          ),
        ),
        if (selectedFood != null) ...[
          SizedBox(height: AppSpacing.sm.h),
          Text(
            '${selectedFood!.caloriesPer100g.toStringAsFixed(0)} kcal / 100g',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ],
      ],
    );
  }
}
