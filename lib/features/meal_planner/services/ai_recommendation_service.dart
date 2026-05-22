import '../../../core/network/ai_remote_datasource.dart';
import '../models/meal.dart';
import '../utils/meal_plan_mapper.dart';

class AIRecommendationService {
  final AiRemoteDataSource? _remote;

  AIRecommendationService({AiRemoteDataSource? remote}) : _remote = remote;

  Future<List<Meal>> getRecommendations({
    required Map<String, dynamic> preferences,
    required Map<String, dynamic> healthMetrics,
    required List<String> dietaryRestrictions,
  }) async {
    if (_remote == null) return [];

    try {
      final existing = await _remote!.getRecommendations();
      if (existing != null && existing.foods.isNotEmpty) {
        return MealPlanMapper.fromPlan(existing);
      }
      final generated = await _remote!.generatePlan();
      return MealPlanMapper.fromPlan(generated);
    } catch (_) {
      return [];
    }
  }
}
