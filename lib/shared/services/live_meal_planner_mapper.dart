import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/ai_remote_datasource.dart';
import '../../core/network/api_client_provider.dart';
import '../../features/meal_logging/data/datasources/meal_remote_datasource.dart';
import '../../features/meal_logging/domain/entities/meal_entry.dart';
import '../../features/meal_logging/presentation/providers/meal_provider.dart';
import '../../features/meal_planner/presentation/providers/recommendation_provider.dart';
import '../../features/progress_tracker/data/progress_remote_datasource.dart';

/// Builds meal-planner UI rows from live `/v1/meals` and `/v1/ai/recommendations` data.
class LiveMealPlannerMapper {
  LiveMealPlannerMapper(this._ref);

  final Ref _ref;

  static const _periods = ['breakfast', 'lunch', 'dinner', 'snack'];
  static const _labels = {
    'breakfast': 'Breakfast',
    'lunch': 'Lunch',
    'dinner': 'Dinner',
    'snack': 'Snack',
  };

  String _dateKey(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  Future<List<Map<String, dynamic>>> getMealsForDate(DateTime date) async {
    final logged = await _fetchLoggedMeals(date);
    final planFoods = await _fetchPlanFoods();

    return _periods.map((period) {
      final periodMeals =
          logged.where((m) => m.mealPeriod.name == period).toList();
      final planned = planFoods
          .where((f) => (f.mealType ?? '').toLowerCase() == period)
          .toList();

      final loggedRows = periodMeals
          .map(
            (m) => {
              'name': m.foodNameSw?.trim().isNotEmpty == true
                  ? m.foodNameSw!
                  : 'Chakula',
              'calories': (m.kcal ?? 0).round(),
            },
          )
          .toList();

      final kcal = periodMeals.fold<double>(0, (s, m) => s + (m.kcal ?? 0));

      return {
        'name': _labels[period]!,
        'calories': kcal > 0
            ? kcal.round().toString()
            : (planned.isNotEmpty ? '—' : '0'),
        'images': <String>[],
        'isLogged': periodMeals.isNotEmpty,
        'hasPlanned': planned.isNotEmpty,
        'loggedMeals': loggedRows,
        'plannedFoods': planned
            .map((f) => f.foodName ?? f.foodId ?? 'Meal')
            .toList(),
      };
    }).toList();
  }

  Future<List<MealEntry>> _fetchLoggedMeals(DateTime date) async {
    try {
      final remote = _ref.read(mealRemoteDataSourceProvider);
      return await remote.getMeals(date: _dateKey(date));
    } catch (_) {
      return [];
    }
  }

  Future<List<MealPlanFoodItem>> _fetchPlanFoods() async {
    try {
      final plans = await _ref.read(mealPlansProvider.future);
      if (plans.isNotEmpty && plans.first.foods.isNotEmpty) {
        return plans.first.foods;
      }
      final current = await _ref.read(currentRecommendationProvider.future);
      return current?.foods ?? [];
    } catch (_) {
      return [];
    }
  }
}

class MealPlannerDailyStats {
  final int calories;
  final int targetCalories;
  final int waterMl;
  final int waterTargetMl;

  const MealPlannerDailyStats({
    required this.calories,
    required this.targetCalories,
    required this.waterMl,
    required this.waterTargetMl,
  });
}

final mealPlannerDailyStatsProvider =
    FutureProvider.family<MealPlannerDailyStats, DateTime>((ref, date) async {
  final dateKey =
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  var calories = 0;
  var targetCalories = 2000;
  try {
    final remote = ref.read(mealRemoteDataSourceProvider);
    final summary = await remote.getDailySummary(date: dateKey);
    calories = summary['calories']?.round() ?? 0;
    targetCalories = 2000;
  } catch (_) {}

  var waterMl = 0;
  var waterTargetMl = 2000;
  try {
    final water = await ProgressRemoteDataSource(ref.read(dioClientProvider))
        .getWaterSummary(date: dateKey);
    waterMl = water.totalMl;
    waterTargetMl = water.targetMl;
  } catch (_) {}

  return MealPlannerDailyStats(
    calories: calories,
    targetCalories: targetCalories,
    waterMl: waterMl,
    waterTargetMl: waterTargetMl,
  );
});
