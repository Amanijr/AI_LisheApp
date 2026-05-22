import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../controllers/onboarding_controller.dart';
import '../widgets/onboarding_check_card.dart';
import '../widgets/onboarding_footer.dart';
import '../widgets/onboarding_info_tip.dart';
import '../widgets/onboarding_step_page.dart';
import '../widgets/onboarding_steps.dart';

class PreferredFoodsPage extends ConsumerStatefulWidget {
  const PreferredFoodsPage({super.key});

  @override
  ConsumerState<PreferredFoodsPage> createState() => _PreferredFoodsPageState();
}

class _PreferredFoodsPageState extends ConsumerState<PreferredFoodsPage> {
  final List<String> _selectedFoods = [];

  final List<Map<String, dynamic>> _foodCategories = [
    {
      'value': 'Fruits',
      'icon': '🍎',
      'description': 'Apples, bananas, berries, etc.',
    },
    {
      'value': 'Vegetables',
      'icon': '🥦',
      'description': 'Broccoli, spinach, carrots, etc.',
    },
    {
      'value': 'Grains',
      'icon': '🌾',
      'description': 'Rice, quinoa, oats, etc.',
    },
    {
      'value': 'Protein',
      'icon': '🥩',
      'description': 'Meat, fish, tofu, beans, etc.',
    },
    {
      'value': 'Dairy',
      'icon': '🧀',
      'description': 'Cheese, yogurt, milk, etc.',
    },
    {
      'value': 'Herbs & Spices',
      'icon': '🌿',
      'description': 'Basil, thyme, pepper, etc.',
    },
    {
      'value': 'Nuts & Seeds',
      'icon': '🥜',
      'description': 'Almonds, chia seeds, etc.',
    },
    {
      'value': 'Seafood',
      'icon': '🐟',
      'description': 'Fish, shrimp, mussels, etc.',
    },
    {
      'value': 'Healthy Snacks',
      'icon': '🥗',
      'description': 'Granola, hummus, etc.',
    },
  ];

  bool get _canContinue => _selectedFoods.length >= 3;

  @override
  void initState() {
    super.initState();
    final state = ref.read(onboardingControllerProvider);
    if (state.preferredFoods.isNotEmpty) {
      _selectedFoods.addAll(state.preferredFoods);
    }
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingStepPage(
      step: OnboardingSteps.preferredFoods,
      title: 'Preferred foods',
      subtitle: 'Pick at least 3 food categories you enjoy',
      body: Column(
        children: [
          ..._foodCategories.map((food) {
            final value = food['value'] as String;
            final isSelected = _selectedFoods.contains(value);
            return OnboardingCheckCard(
              emoji: food['icon'] as String,
              title: value,
              description: food['description'] as String,
              isSelected: isSelected,
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _selectedFoods.remove(value);
                  } else {
                    _selectedFoods.add(value);
                  }
                });
              },
            );
          }),
          OnboardingInfoTip(
            message: _canContinue
                ? '${_selectedFoods.length} categories selected — you can continue.'
                : 'Select ${3 - _selectedFoods.length} more to continue.',
            icon: Icons.restaurant_rounded,
          ),
        ],
      ),
      footer: OnboardingFooter(
        enabled: _canContinue,
        enabledLabel: 'Complete Setup',
        disabledLabel: 'Select at least 3 categories',
        trailingIcon: Icons.check_circle_outline_rounded,
        onPressed: !_canContinue
            ? null
            : () {
                HapticFeedback.mediumImpact();
                ref.read(onboardingControllerProvider.notifier).setDietaryInfo(
                      preferredFoods: _selectedFoods,
                    );
                context.pushNamed('onboardingComplete');
              },
      ),
    );
  }
}
