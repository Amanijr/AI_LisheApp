import '../../../core/network/ai_remote_datasource.dart';
import '../models/meal.dart';

class MealPlanMapper {
  MealPlanMapper._();

  static List<Meal> fromPlan(MealPlanModel plan) {
    if (plan.foods.isEmpty && plan.mealDetails != null) {
      return [
        Meal(
          id: plan.planId ?? 'plan',
          name: plan.planTitle ?? 'Mpango wa Lishe',
          calories: 0,
          protein: 0,
          carbs: 0,
          fat: 0,
          recipe: plan.mealDetails ?? '',
          mealTypes: const ['lunch'],
        ),
      ];
    }

    return plan.foods.map((item) {
      final type = (item.mealType ?? 'lunch').toLowerCase();
      return Meal(
        id: item.foodId ?? item.itemId ?? type,
        name: item.foodName ?? 'Chakula',
        calories: 0,
        protein: 0,
        carbs: 0,
        fat: 0,
        recipe: item.notes ?? plan.dietarySuggestions ?? '',
        mealTypes: [type],
        servingSize: item.servingSize.round(),
      );
    }).toList();
  }
}
