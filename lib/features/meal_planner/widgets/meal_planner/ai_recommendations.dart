import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lishe_app/features/meal_planner/models/meal.dart';
import 'package:lishe_app/features/meal_planner/presentation/providers/recommendation_provider.dart';
import 'package:lishe_app/features/meal_planner/utils/meal_plan_mapper.dart';

class AIRecommendationsPanel extends ConsumerStatefulWidget {
  final Function(Meal) onMealSelected;

  const AIRecommendationsPanel({
    super.key,
    required this.onMealSelected,
  });

  @override
  ConsumerState<AIRecommendationsPanel> createState() =>
      _AIRecommendationsPanelState();
}

class _AIRecommendationsPanelState extends ConsumerState<AIRecommendationsPanel> {
  @override
  Widget build(BuildContext context) {
    final planAsync = ref.watch(currentRecommendationProvider);
    final generateState = ref.watch(generatePlanNotifierProvider);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'AI-Powered Recommendations',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: generateState.isGenerating
                    ? null
                    : () => ref
                        .read(generatePlanNotifierProvider.notifier)
                        .generate(),
              ),
            ],
          ),
          const SizedBox(height: 8),
          planAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Imeshindwa kupakia mapendekezo: $e'),
            data: (plan) {
              if (generateState.isGenerating) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (plan == null) {
                return Column(
                  children: [
                    const Text('Hakuna mpango wa lishe bado.'),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () => ref
                          .read(generatePlanNotifierProvider.notifier)
                          .generate(),
                      child: const Text('Tengeneza Mpango'),
                    ),
                  ],
                );
              }
              final meals = MealPlanMapper.fromPlan(plan);
              if (meals.isEmpty) {
                return const Text('Mpango hauna vyakula vilivyoorodheshwa.');
              }
              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: meals.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final meal = meals[index];
                  return ListTile(
                    title: Text(meal.name),
                    subtitle: Text(meal.recipe.isNotEmpty
                        ? meal.recipe
                        : meal.mealTypes.join(', ')),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => widget.onMealSelected(meal),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
