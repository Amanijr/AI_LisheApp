import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../domain/entities/food.dart';
import '../providers/meal_provider.dart';

class FoodSearchDelegate extends SearchDelegate<Food?> {
  final WidgetRef ref;
  final String? userZone;

  FoodSearchDelegate(this.ref, {this.userZone});

  @override
  ThemeData appBarTheme(BuildContext context) {
    final theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: theme.appBarTheme.copyWith(
        elevation: 0,
        backgroundColor: AppColors.adaptiveBackground(theme.brightness),
      ),
      inputDecorationTheme: theme.inputDecorationTheme.copyWith(
        hintStyle: theme.textTheme.bodyLarge?.copyWith(
          color: AppColors.textTertiary,
        ),
      ),
    );
  }

  @override
  String get searchFieldLabel => 'Tafuta chakula...';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear_rounded),
          onPressed: () {
            query = '';
            showSuggestions(context);
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back_rounded),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) => _buildFoodList(context);

  @override
  Widget buildSuggestions(BuildContext context) => _buildFoodList(context);

  Widget _buildFoodList(BuildContext context) {
    final foodsAsync = ref.watch(foodItemsProvider(userZone));

    return foodsAsync.when(
      loading: () => const Center(child: LoadingIndicator()),
      error: (err, stack) => Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.xl.w),
          child: Text(
            'Hitilafu: $err',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ),
      data: (foods) {
        final filtered = _filterFoods(foods);

        if (filtered.isEmpty) {
          return const EmptyState(
            icon: Icons.search_off_rounded,
            title: 'Hakuna chakula kilichopatikana',
            message: 'Jaribu neno lingine au angalia muunganisho wako.',
          );
        }

        return ListView.separated(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.sm.h),
          itemCount: filtered.length,
          separatorBuilder: (_, __) => Divider(
            height: 1,
            indent: AppSpacing.screenHorizontal.w + 56.w,
            color: AppColors.border.withValues(alpha: 0.6),
          ),
          itemBuilder: (context, index) {
            final food = filtered[index];
            return _FoodSearchTile(
              food: food,
              onTap: () => close(context, food),
            );
          },
        );
      },
    );
  }

  List<Food> _filterFoods(List<Food> foods) {
    if (query.isEmpty) {
      final zonalFoods = foods.where((f) => f.zone != 'all').toList();
      final otherFoods = foods.where((f) => f.zone == 'all').toList();
      return [...zonalFoods, ...otherFoods];
    }

    final lowerQuery = query.toLowerCase();
    return foods.where((food) {
      return food.nameSw.toLowerCase().contains(lowerQuery) ||
          (food.nameEn?.toLowerCase().contains(lowerQuery) ?? false);
    }).toList();
  }
}

class _FoodSearchTile extends StatelessWidget {
  final Food food;
  final VoidCallback onTap;

  const _FoodSearchTile({
    required this.food,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final categoryColor = _categoryColor(food.category);

    return ListTile(
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppSpacing.screenHorizontal.w,
        vertical: AppSpacing.xs.h,
      ),
      leading: Container(
        width: 48.w,
        height: 48.w,
        decoration: BoxDecoration(
          color: categoryColor.withValues(alpha: 0.12),
          borderRadius: AppRadius.smAll,
        ),
        child: Icon(
          _categoryIcon(food.category),
          color: categoryColor,
        ),
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              food.nameSw,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          if (food.zone != 'all')
            Container(
              margin: EdgeInsets.only(left: AppSpacing.sm.w),
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.sm.w,
                vertical: AppSpacing.xs.h / 2,
              ),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: AppRadius.pillAll,
              ),
              child: Text(
                'Eneo lako',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.onPrimaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
        ],
      ),
      subtitle: food.nameEn != null && food.nameEn!.isNotEmpty
          ? Text(
              food.nameEn!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            )
          : null,
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            '${food.caloriesPer100g.toStringAsFixed(0)} kcal',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          Text(
            '${food.standardServingSize.toStringAsFixed(0)}g/${food.servingUnit}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textTertiary,
                ),
          ),
        ],
      ),
      onTap: onTap,
    );
  }

  Color _categoryColor(String category) {
    switch (category) {
      case 'carbohydrates':
        return AppColors.carbohydrates;
      case 'protein':
        return AppColors.protein;
      case 'vegetables':
        return AppColors.vegetables;
      case 'fruits':
        return AppColors.fruits;
      case 'dairy':
        return AppColors.dairy;
      case 'fats':
        return AppColors.fats;
      default:
        return AppColors.textSecondary;
    }
  }

  IconData _categoryIcon(String category) {
    switch (category) {
      case 'carbohydrates':
        return Icons.grain_rounded;
      case 'protein':
        return Icons.egg_alt_rounded;
      case 'vegetables':
        return Icons.eco_rounded;
      case 'fruits':
        return Icons.nutrition_rounded;
      case 'dairy':
        return Icons.water_drop_rounded;
      case 'fats':
        return Icons.opacity_rounded;
      default:
        return Icons.restaurant_rounded;
    }
  }
}
