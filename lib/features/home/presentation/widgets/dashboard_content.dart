import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lishe_app/features/meal_logging/domain/entities/meal_entry.dart';
import 'package:lishe_app/features/weight_tracking/domain/entities/weight_entry.dart'
    show WeightEntry;
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/lishe_theme_extension.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../meal_logging/presentation/providers/meal_provider.dart';
import '../../../weight_tracking/presentation/providers/weight_provider.dart';
import 'dashboard_section_card.dart';
import 'nutrition_macro_ring.dart';
import 'widgets/quick_actions.dart';
import 'widgets/welcome_card.dart';

class DashboardContent extends ConsumerWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authNotifierProvider.select((state) => state.user));
    final nutritionAsync = ref.watch(dailyNutritionProvider);
    final bmiAsync = ref.watch(bmiProvider);
    final weightEntriesAsync = ref.watch(weightEntriesProvider);
    final ext = context.lisheTheme;

    return Container(
      color: AppColors.adaptiveBackground(Theme.of(context).brightness),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.screenHorizontal.w,
          AppSpacing.lg.h,
          AppSpacing.screenHorizontal.w,
          AppSpacing.huge.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            WelcomeCard(user: user),
            SizedBox(height: AppSpacing.xxl.h),
            const QuickActions(),
            SizedBox(height: AppSpacing.xxl.h),
            _buildNutritionSummary(context, nutritionAsync),
            SizedBox(height: AppSpacing.xxl.h),
            _buildWeightCard(context, bmiAsync, weightEntriesAsync),
            SizedBox(height: AppSpacing.xxl.h),
            _buildFoodGuide(context),
            SizedBox(height: AppSpacing.xxl.h),
            _buildDailyTip(context, ext),
            SizedBox(height: AppSpacing.xxl.h),
            _buildRecentMeals(context, ref),
          ],
        ),
      ),
    );
  }

  Widget _buildNutritionSummary(
    BuildContext context,
    AsyncValue<Map<String, double>> asyncValue,
  ) {
    return DashboardSectionCard(
      title: 'Lishe ya Leo',
      actionLabel: 'Ona Milo',
      onAction: () => context.push(Routes.mealLogging),
      child: asyncValue.when(
        loading: () => const Center(child: LoadingIndicator(size: 32)),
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
    );
  }

  Widget _buildWeightCard(
    BuildContext context,
    AsyncValue<double?> bmiAsync,
    AsyncValue<List<WeightEntry>> weightEntriesAsync,
  ) {
    return DashboardSectionCard(
      title: 'Uzito na BMI',
      actionLabel: 'Ona Zaidi',
      onAction: () => context.push(Routes.weightProgress),
      child: weightEntriesAsync.when(
        loading: () => const Center(child: LoadingIndicator(size: 32)),
        error: (err, _) => Text('Error: $err'),
        data: (entries) {
          final currentWeight =
              entries.isNotEmpty ? entries.last.weight : 0.0;
          final previousWeight =
              entries.length > 1 ? entries[entries.length - 2].weight : null;
          final change =
              previousWeight != null ? currentWeight - previousWeight : 0.0;

          return Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Text(
                      currentWeight > 0
                          ? '${currentWeight.toStringAsFixed(1)} kg'
                          : '-- kg',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    SizedBox(height: AppSpacing.xs.h),
                    Text(
                      'Uzito wa Sasa',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                    if (change != 0)
                      Text(
                        '${change > 0 ? '+' : ''}${change.toStringAsFixed(1)} kg',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: change > 0
                                  ? AppColors.error
                                  : AppColors.success,
                            ),
                      ),
                  ],
                ),
              ),
              Container(
                width: 1,
                height: 48.h,
                color: AppColors.divider,
              ),
              Expanded(
                child: bmiAsync.when(
                  loading: () => const LoadingIndicator(size: 24),
                  error: (_, __) => const Text('--'),
                  data: (bmi) {
                    if (bmi == null) {
                      return Text(
                        'Weka urefu\nkwenye wasifu',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                      );
                    }
                    return Column(
                      children: [
                        Text(
                          bmi.toStringAsFixed(1),
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        Text(
                          _getBMICategory(bmi),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFoodGuide(BuildContext context) {
    return DashboardSectionCard(
      title: 'Mwongozo wa Chakula',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: AppRadius.mdAll,
            child: AspectRatio(
              aspectRatio: 4 / 3,
              child: Image.asset(
                'assets/images/lishe.jpg',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: AppColors.surfaceVariant,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.image_not_supported_outlined,
                          size: 48.sp,
                          color: AppColors.textTertiary,
                        ),
                        SizedBox(height: AppSpacing.sm.h),
                        Text(
                          'Mwongozo wa chakula\nhaujapatikana',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: AppSpacing.md.h),
          Text(
            'Mwongozo wa chakula bora kulingana na vikundi vya chakula vya Tanzania',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyTip(BuildContext context, LisheThemeExtension ext) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primaryContainer,
            ext.heroGradient.last,
          ],
        ),
        borderRadius: AppRadius.mdAll,
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.15),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(AppSpacing.md.w),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.lightbulb_outline_rounded,
              color: AppColors.primary,
              size: 24.sp,
            ),
          ),
          SizedBox(width: AppSpacing.md.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Kidokezo cha Siku',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                SizedBox(height: AppSpacing.xs.h),
                Text(
                  'Ongeza mboga za majani kama mchicha au sukuma wiki katika mlo wako kwa afya bora na kinga.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentMeals(BuildContext context, WidgetRef ref) {
    final todayMealsAsync = ref.watch(todayMealsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'Milo ya Hivi Karibuni',
          padding: EdgeInsets.zero,
        ),
        SizedBox(height: AppSpacing.md.h),
        todayMealsAsync.when(
          loading: () => const Center(child: LoadingIndicator(size: 32)),
          error: (err, _) => Text('Error: $err'),
          data: (meals) {
            if (meals.isEmpty) {
              return EmptyState(
                icon: Icons.restaurant_menu_outlined,
                title: 'Bado hujaweka mlo wowote leo',
                message: 'Gusa Weka Mlo ili kuanza kufuatilia lishe yako.',
              );
            }

            return AppCard(
              elevation: 0,
              padding: EdgeInsets.zero,
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: meals.length > 3 ? 3 : meals.length,
                separatorBuilder: (_, __) => Divider(
                  height: 1,
                  color: AppColors.divider,
                ),
                itemBuilder: (context, index) {
                  return _RecentMealItem(meal: meals[index]);
                },
              ),
            );
          },
        ),
      ],
    );
  }

  String _getBMICategory(double bmi) {
    if (bmi < 18.5) return 'Upungufu';
    if (bmi < 25) return 'Kawaida';
    if (bmi < 30) return 'Kupita Kiasi';
    return 'Unene';
  }
}

class _RecentMealItem extends StatelessWidget {
  final MealEntry meal;

  const _RecentMealItem({required this.meal});

  @override
  Widget build(BuildContext context) {
    final foodLabel = meal.foodNameSw?.trim().isNotEmpty == true
        ? meal.foodNameSw!
        : 'Chakula';

    return ListTile(
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppSpacing.lg.w,
        vertical: AppSpacing.xs.h,
      ),
      leading: CircleAvatar(
        backgroundColor: _getPeriodColor(meal.mealPeriod).withValues(alpha: 0.12),
        child: Icon(
          _getPeriodIcon(meal.mealPeriod),
          color: _getPeriodColor(meal.mealPeriod),
          size: 20.sp,
        ),
      ),
      title: Text(foodLabel),
      subtitle: Text(
        '${meal.quantity} ${meal.unit}',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
      ),
      trailing: Text(
        '${meal.loggedAt.hour}:${meal.loggedAt.minute.toString().padLeft(2, '0')}',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.textTertiary,
            ),
      ),
    );
  }

  IconData _getPeriodIcon(MealPeriod period) {
    switch (period) {
      case MealPeriod.breakfast:
        return Icons.wb_sunny_rounded;
      case MealPeriod.lunch:
        return Icons.wb_sunny_outlined;
      case MealPeriod.dinner:
        return Icons.nights_stay_rounded;
      case MealPeriod.snack:
        return Icons.cookie_rounded;
    }
  }

  Color _getPeriodColor(MealPeriod period) {
    switch (period) {
      case MealPeriod.breakfast:
        return AppColors.carbohydrates;
      case MealPeriod.lunch:
        return AppColors.primary;
      case MealPeriod.dinner:
        return AppColors.secondary;
      case MealPeriod.snack:
        return AppColors.fruits;
    }
  }
}
