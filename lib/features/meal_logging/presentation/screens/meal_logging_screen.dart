import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/food.dart';
import '../providers/meal_provider.dart';
import '../widgets/food_search_delegate.dart';
import '../widgets/household_unit_picker.dart';
import '../widgets/meal_card.dart';
import '../widgets/meal_logging_form_card.dart';
import '../widgets/meal_logging_food_picker.dart';
import '../widgets/meal_logging_section_label.dart';
import '../widgets/meal_logging_summary_card.dart';
import '../widgets/meal_period_chip.dart';

class MealLoggingScreen extends ConsumerStatefulWidget {
  const MealLoggingScreen({super.key});

  @override
  ConsumerState<MealLoggingScreen> createState() => _MealLoggingScreenState();
}

class _MealLoggingScreenState extends ConsumerState<MealLoggingScreen> {
  Future<void> _pickFood(MealLoggingNotifier notifier) async {
    final selected = await showSearch<Food?>(
      context: context,
      delegate: FoodSearchDelegate(ref),
    );
    if (selected != null) {
      notifier.selectFood(selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(mealLoggingNotifierProvider);
    final notifier = ref.read(mealLoggingNotifierProvider.notifier);
    final todayMealsAsync = ref.watch(todayMealsProvider);

    return Scaffold(
      backgroundColor:
          AppColors.adaptiveBackground(Theme.of(context).brightness),
      appBar: AppBar(
        title: Text(l10n.logMeal),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded),
            tooltip: 'Historia',
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.screenHorizontal.w,
          AppSpacing.lg.h,
          AppSpacing.screenHorizontal.w,
          AppSpacing.huge.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const MealLoggingSummaryCard(),
            SizedBox(height: AppSpacing.xxl.h),
            MealLoggingFormCard(
              title: 'Weka Mlo Mpya',
              children: [
                MealLoggingFoodPicker(
                  selectedFood: state.selectedFood,
                  onTap: () => _pickFood(notifier),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const MealLoggingSectionLabel(label: 'Muda wa Mlo'),
                    Wrap(
                      spacing: AppSpacing.sm.w,
                      runSpacing: AppSpacing.sm.h,
                      children: MealPeriodChip.all.map((data) {
                        return MealPeriodChip(
                          label: data.label,
                          icon: data.icon,
                          isSelected: state.selectedPeriod == data.period,
                          onTap: () => notifier.selectPeriod(data.period),
                        );
                      }).toList(),
                    ),
                  ],
                ),
                if (state.selectedFood != null)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MealLoggingSectionLabel(
                        label: 'Kiasi (${state.selectedFood!.servingUnit})',
                        subtitle:
                            '~${(state.quantity * state.selectedFood!.standardServingSize).toStringAsFixed(0)} gramu',
                      ),
                      HouseholdUnitPicker(
                        unit: state.selectedFood!.servingUnit,
                        value: state.quantity,
                        onChanged: notifier.updateQuantity,
                      ),
                    ],
                  ),
                AppButton(
                  text: l10n.save,
                  onPressed: state.isValid && !state.isSubmitting
                      ? () async {
                          final success = await notifier.submit();
                          if (!mounted) return;
                          if (success) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(l10n.success),
                                backgroundColor: AppColors.success,
                              ),
                            );
                            notifier.reset();
                            ref.invalidate(todayMealsProvider);
                            ref.invalidate(dailyNutritionProvider);
                          } else if (state.errorMessage != null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(state.errorMessage!),
                                backgroundColor: AppColors.error,
                              ),
                            );
                          }
                        }
                      : null,
                  isLoading: state.isSubmitting,
                ),
              ],
            ),
            SizedBox(height: AppSpacing.xxxl.h),
            SectionHeader(
              title: 'Milo ya Leo',
              actionLabel: l10n.seeAll,
              onActionTap: () {},
              padding: EdgeInsets.zero,
            ),
            SizedBox(height: AppSpacing.md.h),
            _buildTodayMealsList(todayMealsAsync),
          ],
        ),
      ),
    );
  }

  Widget _buildTodayMealsList(AsyncValue todayMealsAsync) {
    return todayMealsAsync.when(
      loading: () => const Center(child: LoadingIndicator(size: 32)),
      error: (err, _) => Text('Error: $err'),
      data: (meals) {
        if (meals.isEmpty) {
          return const EmptyState(
            icon: Icons.restaurant_menu_outlined,
            title: 'Bado hujaweka mlo wowote leo',
            message: 'Rekodi mlo wako wa kwanza hapa juu.',
          );
        }

        return Column(
          children: meals
              .map<Widget>((meal) => MealCard(meal: meal))
              .toList(),
        );
      },
    );
  }
}
