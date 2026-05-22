import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../controllers/onboarding_controller.dart';
import '../widgets/onboarding_footer.dart';
import '../widgets/onboarding_selection_card.dart';
import '../widgets/onboarding_step_page.dart';
import '../widgets/onboarding_steps.dart';

class DietTypePage extends ConsumerStatefulWidget {
  const DietTypePage({super.key});

  @override
  ConsumerState<DietTypePage> createState() => _DietTypePageState();
}

class _DietTypePageState extends ConsumerState<DietTypePage> {
  final List<String> _selectedDietTypes = [];

  final List<Map<String, dynamic>> _dietTypeOptions = [
    {'value': 'Everything (no restrictions)', 'icon': '🍽️'},
    {'value': 'Vegetarian', 'icon': '🥗'},
    {'value': 'Vegan', 'icon': '🌱'},
    {'value': 'Halal', 'icon': '🥩'},
    {'value': 'Low Carb', 'icon': '🥦'},
    {'value': 'High Protein', 'icon': '💪'},
  ];

  bool get _isValid => _selectedDietTypes.isNotEmpty;

  @override
  void initState() {
    super.initState();
    final state = ref.read(onboardingControllerProvider);
    if (state.dietTypes.isNotEmpty) {
      _selectedDietTypes.addAll(state.dietTypes);
    }
  }

  void _toggleDiet(String value) {
    setState(() {
      if (value == 'Everything (no restrictions)') {
        _selectedDietTypes
          ..clear()
          ..add(value);
      } else {
        _selectedDietTypes.remove('Everything (no restrictions)');
        if (_selectedDietTypes.contains(value)) {
          _selectedDietTypes.remove(value);
        } else {
          _selectedDietTypes.add(value);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingStepPage(
      step: OnboardingSteps.dietType,
      title: 'Diet preferences',
      subtitle: 'Select all that apply to your eating style',
      body: Column(
        children: _dietTypeOptions.map((option) {
          final value = option['value'] as String;
          return OnboardingSelectionCard(
            emoji: option['icon'] as String,
            title: value,
            description: 'Tap to select',
            isSelected: _selectedDietTypes.contains(value),
            onTap: () => _toggleDiet(value),
          );
        }).toList(),
      ),
      footer: OnboardingFooter(
        enabled: _isValid,
        disabledLabel: 'Select at least one option',
        onPressed: !_isValid
            ? null
            : () {
                HapticFeedback.mediumImpact();
                ref.read(onboardingControllerProvider.notifier).setDietaryInfo(
                      dietTypes: _selectedDietTypes,
                    );
                context.pushNamed('allergiesStep');
              },
      ),
    );
  }
}
