import '../models/progress_models.dart';
import 'progress_api_models.dart';

/// Converts aligned `/v1/progress/*` DTOs into UI [ProgressData] / [NutritionData].
class ProgressApiMapper {
  ProgressApiMapper._();

  static ProgressData toProgressData({
    required ProgressSummaryDto summary,
    required CalorieBalanceReportDto calories,
    required List<DailyValueDto> proteinTrend,
    required List<BmiRecordDto> bmiHistory,
    required double adherence,
  }) {
    return ProgressData(
      calorieData: calories.dailyBalances
          .map(
            (d) => ProgressDataPoint(date: d.date, value: d.consumed),
          )
          .toList(),
      proteinData: proteinTrend
          .map((d) => ProgressDataPoint(date: d.date, value: d.value))
          .toList(),
      weightData: bmiHistory
          .map((b) => ProgressDataPoint(date: b.date, value: b.weightKg))
          .toList(),
      weeklyMealsLogged: calories.daysTracked,
      weeklyProtein: proteinTrend.fold<double>(0, (sum, d) => sum + d.value),
      weeklyProgress: adherence.clamp(0.0, 1.0),
      lastUpdated: DateTime.now(),
      streak: summary.streakDays,
      goalProgress: adherence.clamp(0.0, 1.0),
    );
  }

  static NutritionData toNutritionData({
    required CalorieBalanceReportDto calories,
    WaterSummaryDto? water,
    double adherence = 0,
  }) {
    final consumed = calories.dailyBalances.fold<double>(
      0,
      (sum, d) => sum + d.consumed,
    );
    final target = calories.dailyBalances.fold<double>(
      0,
      (sum, d) => sum + d.target,
    );
    final weeklyCalories = consumed.round();
    final recommended = target > 0 ? target.round() : 14000;

    return NutritionData(
      proteinPercentage: 20,
      carbsPercentage: 50,
      fatsPercentage: 30,
      fiberPercentage: 10,
      vitaminsPercentage: (adherence * 100).clamp(0, 100),
      weeklyCalories: weeklyCalories,
      recommendedCalories: recommended,
      carbs: weeklyCalories * 0.5,
      protein: weeklyCalories * 0.2,
      fats: weeklyCalories * 0.3,
      water: (water?.totalMl ?? 0) / 1000.0,
      nutritionScore: (adherence * 10).round().clamp(0, 10),
    );
  }
}
