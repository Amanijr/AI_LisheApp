import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/onboarding_controller.dart';
import '../widgets/onboarding_check_card.dart';
import '../widgets/onboarding_footer.dart';
import '../widgets/onboarding_selection_card.dart';
import '../widgets/onboarding_step_page.dart';
import '../widgets/onboarding_steps.dart';

class AllergiesPage extends ConsumerStatefulWidget {
  const AllergiesPage({super.key});

  @override
  ConsumerState<AllergiesPage> createState() => _AllergiesPageState();
}

class _AllergiesPageState extends ConsumerState<AllergiesPage> {
  final List<String> _selectedAllergies = [];

  final List<Map<String, dynamic>> _allergyOptions = [
    {'value': 'Nuts', 'icon': '🥜', 'description': 'Peanuts, tree nuts, etc.'},
    {'value': 'Eggs', 'icon': '🥚', 'description': 'All egg products'},
    {'value': 'Dairy', 'icon': '🥛', 'description': 'Milk, cheese, yogurt'},
    {'value': 'Seafood', 'icon': '🦐', 'description': 'Fish, shellfish'},
    {
      'value': 'Wheat/Gluten',
      'icon': '🌾',
      'description': 'Bread, pasta, cereals',
    },
    {'value': 'Soy', 'icon': '🫘', 'description': 'Soy sauce, tofu, edamame'},
  ];

  @override
  void initState() {
    super.initState();
    final state = ref.read(onboardingControllerProvider);
    if (state.allergies.isNotEmpty) {
      _selectedAllergies.addAll(state.allergies);
    }
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingStepPage(
      step: OnboardingSteps.allergies,
      title: 'Food Allergies',
      subtitle: 'Select any allergies or intolerances you have',
      body: Column(
        children: [
          OnboardingSelectionCard(
            emoji: '✅',
            title: 'No allergies or intolerances',
            description: 'I can eat everything',
            isSelected: _selectedAllergies.isEmpty,
            onTap: () => setState(() => _selectedAllergies.clear()),
          ),
          ..._allergyOptions.map((allergy) {
            final value = allergy['value'] as String;
            final isSelected = _selectedAllergies.contains(value);
            return OnboardingCheckCard(
              emoji: allergy['icon'] as String,
              title: value,
              description: allergy['description'] as String,
              isSelected: isSelected,
              selectedAccent: AppColors.warning,
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _selectedAllergies.remove(value);
                  } else {
                    _selectedAllergies.add(value);
                  }
                });
              },
            );
          }),
        ],
      ),
      footer: OnboardingFooter(
        enabled: true,
        enabledLabel: 'Continue',
        onPressed: () {
          HapticFeedback.mediumImpact();
          ref.read(onboardingControllerProvider.notifier).setDietaryInfo(
                allergies: _selectedAllergies,
              );
          context.pushNamed('preferredFoodsStep');
        },
      ),
    );
  }
}
