import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/router/routes.dart';
import '../../../core/services/lazy_loading_service.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/section_header.dart';
import '../../../shared/services/live_meal_planner_mapper.dart';
import '../../../shared/services/unified_meal_service.dart';
import '../widgets/date_picker.dart';
import '../widgets/meal_planner_meal_tile.dart';
import '../widgets/meal_planner_stat_card.dart';

/// Optimized meal planner view with lazy loading and caching.
class OptimizedMealPlannerView extends ConsumerStatefulWidget {
  const OptimizedMealPlannerView({super.key});

  @override
  ConsumerState<OptimizedMealPlannerView> createState() =>
      _OptimizedMealPlannerViewState();
}

class _OptimizedMealPlannerViewState
    extends ConsumerState<OptimizedMealPlannerView>
    with AutomaticKeepAliveClientMixin {
  DateTime _selectedDate = DateTime.now();
  bool _isInitialized = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _initializeView();
  }

  Future<void> _initializeView() async {
    final lazyLoadingService = LazyLoadingService();
    await lazyLoadingService.loadFeature('meal_planner');

    if (mounted) {
      setState(() => _isInitialized = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    if (!_isInitialized) {
      return Scaffold(
        backgroundColor:
            AppColors.adaptiveBackground(Theme.of(context).brightness),
        body: const Center(child: LoadingIndicator(size: 36)),
      );
    }

    return Scaffold(
      backgroundColor:
          AppColors.adaptiveBackground(Theme.of(context).brightness),
      appBar: AppBar(
        title: const Text('Meal Planner'),
        centerTitle: false,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addMeal,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add meal'),
      ),
      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: _refreshData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.only(bottom: AppSpacing.huge.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: AppSpacing.sm.h),
              MealPlannerDatePicker(
                initialDate: _selectedDate,
                onDateSelected: (date) => setState(() => _selectedDate = date),
              ),
              SizedBox(height: AppSpacing.lg.h),
              _buildStatsRow(),
              SizedBox(height: AppSpacing.lg.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w),
                child: SectionHeader(
                  title: 'Meals for ${_formatDate(_selectedDate)}',
                  padding: EdgeInsets.zero,
                ),
              ),
              SizedBox(height: AppSpacing.sm.h),
              _buildMealsList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatsRow() {
    final statsAsync = ref.watch(mealPlannerDailyStatsProvider(_selectedDate));

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w),
      child: statsAsync.when(
        loading: () => Row(
          children: [
            Expanded(child: MealPlannerStatCard(
              title: 'Calories',
              value: '—',
              unit: 'kcal',
              icon: Icons.local_fire_department_rounded,
              iconColor: AppColors.carbohydrates,
            )),
            SizedBox(width: AppSpacing.lg.w),
            Expanded(child: MealPlannerStatCard(
              title: 'Drink Water',
              value: '—',
              unit: 'ml',
              icon: Icons.water_drop_outlined,
              iconColor: AppColors.secondary,
            )),
          ],
        ),
        error: (_, __) => Row(
          children: [
            Expanded(child: MealPlannerStatCard(
              title: 'Calories',
              value: '0',
              unit: 'kcal',
              icon: Icons.local_fire_department_rounded,
              iconColor: AppColors.carbohydrates,
            )),
            SizedBox(width: AppSpacing.lg.w),
            Expanded(child: MealPlannerStatCard(
              title: 'Drink Water',
              value: '0',
              unit: 'ml',
              icon: Icons.water_drop_outlined,
              iconColor: AppColors.secondary,
            )),
          ],
        ),
        data: (stats) {
          final glasses = (stats.waterMl / 250).round();
          final targetGlasses = (stats.waterTargetMl / 250).ceil();
          return Row(
            children: [
              Expanded(
                child: MealPlannerStatCard(
                  title: 'Calories',
                  value: stats.calories.toString(),
                  unit: 'kcal',
                  icon: Icons.local_fire_department_rounded,
                  iconColor: AppColors.carbohydrates,
                ),
              ),
              SizedBox(width: AppSpacing.lg.w),
              Expanded(
                child: MealPlannerStatCard(
                  title: 'Drink Water',
                  value: '$glasses/$targetGlasses',
                  unit: 'glasses',
                  icon: Icons.water_drop_outlined,
                  iconColor: AppColors.secondary,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMealsList() {
    return Consumer(
      builder: (context, ref, child) {
        final mealsAsync =
            ref.watch(unifiedMealsForDateProvider(_selectedDate));

        return mealsAsync.when(
          loading: () => Padding(
            padding: EdgeInsets.all(AppSpacing.xxxl.w),
            child: const Center(child: LoadingIndicator(size: 32)),
          ),
          error: (error, stack) => Padding(
            padding: EdgeInsets.all(AppSpacing.lg.w),
            child: EmptyState(
              icon: Icons.error_outline_rounded,
              title: 'Error loading meals',
              message: error.toString(),
              actionLabel: 'Retry',
              onAction: _refreshData,
            ),
          ),
          data: (meals) => _buildMealsContent(meals),
        );
      },
    );
  }

  Widget _buildMealsContent(List<Map<String, dynamic>> meals) {
    if (meals.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg.w),
        child: EmptyState(
          icon: Icons.restaurant_menu_rounded,
          title: 'No meals planned for this day',
          message: 'Plan your meals or log what you eat to stay on track.',
          actionLabel: 'Add Meal',
          onAction: _addMeal,
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: meals.length,
      itemBuilder: (context, index) {
        final meal = meals[index];
        return MealPlannerMealTile.fromMap(
          meal,
          onToggle: () => _toggleMealStatus(meal),
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  Future<void> _refreshData() async {
    ref.invalidate(unifiedMealsForDateProvider(_selectedDate));
    ref.invalidate(mealPlannerDailyStatsProvider(_selectedDate));
  }

  void _addMeal() {
    context.push(Routes.mealLogging).then((_) {
      if (mounted) _refreshData();
    });
  }

  void _toggleMealStatus(Map<String, dynamic> meal) {
    final mealService = ref.read(unifiedMealServiceProvider);
    final mealName = meal['name'] as String;
    final isCurrentlyLogged = meal['isLogged'] == true;

    mealService.updateMealStatus(
      _selectedDate,
      mealName,
      isLogged: !isCurrentlyLogged,
    );

    ref.invalidate(unifiedMealsForDateProvider(_selectedDate));
  }
}
