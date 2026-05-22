import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/section_header.dart';
import '../../../shared/services/unified_meal_service.dart';
import '../widgets/date_picker.dart';
import '../widgets/meal_planner_meal_tile.dart';
import '../widgets/meal_planner_stat_card.dart';

class MealPlannerView extends ConsumerStatefulWidget {
  const MealPlannerView({super.key});

  @override
  ConsumerState<MealPlannerView> createState() => _MealPlannerViewState();
}

class _MealPlannerViewState extends ConsumerState<MealPlannerView> {
  DateTime _selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final mealsAsync = ref.watch(unifiedMealsForDateProvider(_selectedDate));

    return Scaffold(
      backgroundColor:
          AppColors.adaptiveBackground(Theme.of(context).brightness),
      appBar: AppBar(title: const Text('Meal Planner')),
      body: mealsAsync.when(
        loading: () => const Center(child: LoadingIndicator(size: 36)),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (meals) {
          return SingleChildScrollView(
            padding: EdgeInsets.only(bottom: AppSpacing.xxxl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MealPlannerDatePicker(
                  initialDate: _selectedDate,
                  onDateSelected: (date) =>
                      setState(() => _selectedDate = date),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: const StatsRow(),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: SectionHeader(
                    title: 'Meals for ${_formatDate(_selectedDate)}',
                    padding: EdgeInsets.zero,
                  ),
                ),
                ...meals.map((meal) {
                  return MealPlannerMealTile(
                    name: meal['name']?.toString() ?? '',
                    calories: meal['calories']?.toString() ?? '0',
                    images: (meal['images'] as List?)?.cast<String>() ?? [],
                    isLogged: meal['isLogged'] ?? false,
                    hasPlanned: meal['hasPlanned'] ?? false,
                    onAdd: () {},
                    onLog: () {},
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}

class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
      child: Row(
        children: const [
          Expanded(
            child: MealPlannerStatCard(
              title: 'Calories',
              value: '1,800',
              unit: 'kcal',
              icon: Icons.local_fire_department_rounded,
              iconColor: AppColors.carbohydrates,
            ),
          ),
          SizedBox(width: AppSpacing.lg),
          Expanded(
            child: MealPlannerStatCard(
              title: 'Drink Water',
              value: '12',
              unit: 'glass',
              icon: Icons.water_drop_outlined,
              iconColor: AppColors.secondary,
            ),
          ),
        ],
      ),
    );
  }
}
