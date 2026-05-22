import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../controllers/onboarding_controller.dart';
import '../widgets/onboarding_footer.dart';
import '../widgets/onboarding_selection_card.dart';
import '../widgets/onboarding_step_page.dart';
import '../widgets/onboarding_steps.dart';

class GoalSelectionPage extends ConsumerStatefulWidget {
  const GoalSelectionPage({super.key});

  @override
  ConsumerState<GoalSelectionPage> createState() => _GoalSelectionPageState();
}

class _GoalSelectionPageState extends ConsumerState<GoalSelectionPage> {
  String? _selectedGoal;

  final List<Map<String, dynamic>> _goals = [
    {
      'icon': '✅',
      'title': 'Lose weight',
      'description': 'Healthy, sustainable weight loss plan',
      'emoji': '🏃‍♀️',
    },
    {
      'icon': '🥗',
      'title': 'Eat healthier',
      'description': 'Balanced nutrition for overall wellness',
      'emoji': '🥦',
    },
    {
      'icon': '❤️',
      'title': 'Manage health',
      'subtitle': 'e.g. diabetes',
      'description': 'Specialized diets for health conditions',
      'emoji': '⚕️',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return OnboardingStepPage(
      step: OnboardingSteps.goal,
      title: "What's your main goal?",
      subtitle: "We'll customize your experience based on this",
      body: Column(
        children: _goals.map((goal) {
          final title = goal['title'] as String;
          return OnboardingSelectionCard(
            emoji: goal['icon'] as String,
            title: title,
            subtitle: goal['subtitle'] as String?,
            description: goal['description'] as String,
            isSelected: _selectedGoal == title,
            onTap: () => setState(() => _selectedGoal = title),
          );
        }).toList(),
      ),
      footer: OnboardingFooter(
        enabled: _selectedGoal != null,
        disabledLabel: 'Select a goal to continue',
        onPressed: _selectedGoal == null
            ? null
            : () {
                HapticFeedback.mediumImpact();
                ref
                    .read(onboardingControllerProvider.notifier)
                    .setGoals([_selectedGoal!]);
                context.pushNamed('activityLevelStep');
              },
      ),
    );
  }
}
